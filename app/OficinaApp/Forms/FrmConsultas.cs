using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Windows.Forms;
using ClosedXML.Excel;
using Pdf = iTextSharp.text;
using iTextSharp.text.pdf;

namespace OficinaApp.Forms {
    public class FrmConsultas : Form {
        // Nome da consulta -> SQL
        private readonly Dictionary<string, string> consultas = new Dictionary<string, string> {
            // 1. Qual o faturamento de cada mês, separando mão de obra de peça?
            ["01 - Faturamento mensal (mão de obra x peças)"] = @"
        SELECT mes, SUM(mao_obra) AS mao_obra, SUM(pecas) AS pecas, SUM(mao_obra + pecas) AS total
        FROM (
            SELECT DATE_FORMAT(o.data_fechamento,'%Y-%m') AS mes,
                   s.horas_trabalhadas * s.valor_hora_praticado AS mao_obra, 0 AS pecas
            FROM os_servico s JOIN ordem_servico o ON o.id_os = s.id_os
            WHERE o.status = 'Concluida'
            UNION ALL
            SELECT DATE_FORMAT(o.data_fechamento,'%Y-%m'),
                   0, p.quantidade * p.valor_unitario_praticado
            FROM os_peca p JOIN ordem_servico o ON o.id_os = p.id_os
            WHERE o.status = 'Concluida'
        ) t
        GROUP BY mes ORDER BY mes",

            // 2. Quais veículos voltaram à oficina mais de três vezes no ano?
            ["02 - Veículos com mais de 3 visitas no ano"] = @"
        SELECT v.placa, v.modelo, YEAR(o.data_abertura) AS ano, COUNT(*) AS visitas
        FROM ordem_servico o JOIN veiculo v ON v.id_veiculo = o.id_veiculo
        GROUP BY v.id_veiculo, v.placa, v.modelo, YEAR(o.data_abertura)
        HAVING COUNT(*) > 3",

            // 3. Quais peças estão abaixo do estoque mínimo?
            ["03 - Peças abaixo do estoque mínimo"] = @"
        SELECT p.nome, p.codigo_fabricante, p.qtd_estoque, p.estoque_minimo, f.razao_social AS fornecedor
        FROM peca p JOIN fornecedor f ON f.id_fornecedor = p.id_fornecedor
        WHERE p.qtd_estoque < p.estoque_minimo",

            // 4. Qual mecânico lançou mais horas no mês?
            ["04 - Mecânico com mais horas por mês"] = @"
        SELECT mes, nome, horas FROM (
            SELECT DATE_FORMAT(o.data_abertura,'%Y-%m') AS mes, m.nome,
                   SUM(s.horas_trabalhadas) AS horas,
                   RANK() OVER (PARTITION BY DATE_FORMAT(o.data_abertura,'%Y-%m')
                                ORDER BY SUM(s.horas_trabalhadas) DESC) AS r
            FROM os_servico s
            JOIN ordem_servico o ON o.id_os = s.id_os
            JOIN mecanico m ON m.id_mecanico = s.id_mecanico
            GROUP BY DATE_FORMAT(o.data_abertura,'%Y-%m'), m.id_mecanico, m.nome
        ) x WHERE r = 1 ORDER BY mes",

            // 5. Quais ordens de serviço estão abertas há mais de 15 dias?
            ["05 - OS abertas há mais de 15 dias"] = @"
        SELECT o.id_os, o.data_abertura, DATEDIFF(CURDATE(), o.data_abertura) AS dias,
               o.status, v.placa, c.nome_razao AS cliente
        FROM ordem_servico o
        JOIN veiculo v ON v.id_veiculo = o.id_veiculo
        JOIN cliente c ON c.id_cliente = o.id_cliente_solicitante
        WHERE o.status IN ('Aberta','Em Execucao')
          AND o.data_abertura < CURDATE() - INTERVAL 15 DAY",

            // 6. Quais clientes nunca abriram uma OS?
            ["06 - Clientes sem OS"] = @"
        SELECT c.id_cliente, c.nome_razao, c.email
        FROM cliente c LEFT JOIN ordem_servico o ON o.id_cliente_solicitante = c.id_cliente
        WHERE o.id_os IS NULL",

            // 7. Quais peças nunca foram usadas em nenhuma OS?
            ["07 - Peças nunca utilizadas"] = @"
        SELECT p.nome, p.codigo_fabricante, p.qtd_estoque
        FROM peca p
        WHERE NOT EXISTS (SELECT 1 FROM os_peca op WHERE op.id_peca = p.id_peca)",

            // 8. Histórico de cada veículo: quem solicitou cada OS x dono atual
            ["08 - Histórico do veículo (solicitante x dono atual)"] = @"
        SELECT v.placa, o.id_os, o.data_abertura,
               cs.nome_razao AS solicitante, ca.nome_razao AS dono_atual
        FROM ordem_servico o
        JOIN veiculo v  ON v.id_veiculo = o.id_veiculo
        JOIN cliente cs ON cs.id_cliente = o.id_cliente_solicitante
        JOIN cliente ca ON ca.id_cliente = v.id_cliente_atual
        ORDER BY v.placa, o.data_abertura",

            // 9. Qual o valor total de cada OS?
            ["09 - Valor total por OS"] = @"
        SELECT o.id_os, o.status,
          COALESCE((SELECT SUM(horas_trabalhadas*valor_hora_praticado) FROM os_servico s WHERE s.id_os=o.id_os),0) AS mao_obra,
          COALESCE((SELECT SUM(quantidade*valor_unitario_praticado) FROM os_peca p WHERE p.id_os=o.id_os),0) AS pecas
        FROM ordem_servico o ORDER BY o.id_os",

            // 10. Qual o lucro de mão de obra gerado por cada mecânico?
            ["10 - Lucro de mão de obra por mecânico"] = @"
        SELECT m.nome, SUM(s.horas_trabalhadas) AS horas,
               SUM(s.horas_trabalhadas * (s.valor_hora_praticado - m.valor_hora_custo)) AS lucro
        FROM os_servico s JOIN mecanico m ON m.id_mecanico = s.id_mecanico
        GROUP BY m.id_mecanico, m.nome ORDER BY lucro DESC",
        };


        private readonly ComboBox cbo = new ComboBox { Width = 350, DropDownStyle = ComboBoxStyle.DropDownList };
        private readonly DataGridView grid = new DataGridView {
            Dock = DockStyle.Fill,
            ReadOnly = true,
            AllowUserToAddRows = false,
            AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.AllCells
        };
        private DataTable dt;

        public FrmConsultas() {
            Text = "Consultas"; Width = 1000; Height = 550;
            foreach (var k in consultas.Keys) cbo.Items.Add(k);

            var barra = new FlowLayoutPanel { Dock = DockStyle.Top, Height = 40 };
            barra.Controls.Add(cbo);
            barra.Controls.Add(Botao("Executar", Executar));
            barra.Controls.Add(Botao("Exportar Excel", ExportarExcel));
            barra.Controls.Add(Botao("Exportar PDF", ExportarPdf));

            Controls.Add(grid);
            Controls.Add(barra);
        }

        private Button Botao(string t, Action a) {
            var b = new Button { Text = t, Width = 120, Height = 30 };
            b.Click += (s, e) => a();
            return b;
        }

        private void Executar() {
            if (cbo.SelectedItem == null) { MessageBox.Show("Selecione uma consulta."); return; }
            try {
                dt = Db.Consultar(consultas[cbo.SelectedItem.ToString()]);
                grid.DataSource = dt;
            }
            catch (Exception ex) { MessageBox.Show("Erro: " + ex.Message); }
        }

        private string EscolherArquivo(string filtro, string ext) {
            if (dt == null || dt.Rows.Count == 0) { MessageBox.Show("Execute uma consulta primeiro."); return null; }
            using (var sfd = new SaveFileDialog { Filter = filtro, FileName = "consulta." + ext })
                return sfd.ShowDialog() == DialogResult.OK ? sfd.FileName : null;
        }

        private void ExportarExcel() {
            var caminho = EscolherArquivo("Excel|*.xlsx", "xlsx");
            if (caminho == null) return;
            try {
                using (var wb = new XLWorkbook()) {
                    wb.Worksheets.Add(dt, "Consulta").Columns().AdjustToContents();
                    wb.SaveAs(caminho);
                }
                MessageBox.Show("Excel gerado!");
            }
            catch (Exception ex) { MessageBox.Show("Erro: " + ex.Message); }
        }

        private void ExportarPdf() {
            var caminho = EscolherArquivo("PDF|*.pdf", "pdf");
            if (caminho == null) return;
            try {
                var doc = new Pdf.Document(Pdf.PageSize.A4.Rotate(), 20, 20, 20, 20);
                using (var fs = new FileStream(caminho, FileMode.Create)) {
                    PdfWriter.GetInstance(doc, fs);
                    doc.Open();
                    doc.Add(new Pdf.Paragraph(cbo.SelectedItem.ToString() + "\n\n"));

                    var tabela = new PdfPTable(dt.Columns.Count) { WidthPercentage = 100 };
                    var negrito = Pdf.FontFactory.GetFont(Pdf.FontFactory.HELVETICA_BOLD, 9);
                    var normal = Pdf.FontFactory.GetFont(Pdf.FontFactory.HELVETICA, 9);

                    foreach (DataColumn c in dt.Columns)
                        tabela.AddCell(new PdfPCell(new Pdf.Phrase(c.ColumnName, negrito)));
                    foreach (DataRow r in dt.Rows)
                        foreach (var v in r.ItemArray)
                            tabela.AddCell(new Pdf.Phrase(v?.ToString(), normal));

                    doc.Add(tabela);
                    doc.Close();
                }
                MessageBox.Show("PDF gerado!");
            }
            catch (Exception ex) { MessageBox.Show("Erro: " + ex.Message); }
        }
    }
}
