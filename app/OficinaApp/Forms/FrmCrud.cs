using System;
using System.Data;
using System.Windows.Forms;
using MySql.Data.MySqlClient;

namespace OficinaApp.Forms {
    public class FrmCrud : Form {
        private readonly string tabela;
        private MySqlConnection con;
        private MySqlDataAdapter da;
        private DataTable dt;
        private readonly DataGridView grid = new DataGridView {
            Dock = DockStyle.Fill,
            AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.AllCells
        };

        public FrmCrud(string tabela) {
            this.tabela = tabela;
            Text = "Cadastro: " + tabela;
            Width = 1000; Height = 550;

            var barra = new FlowLayoutPanel { Dock = DockStyle.Top, Height = 40 };
            barra.Controls.Add(Botao("Salvar", Salvar));
            barra.Controls.Add(Botao("Excluir", Excluir));
            barra.Controls.Add(Botao("Recarregar", Carregar));
            barra.Controls.Add(Botao("Exportar Excel", () => Exportador.Excel(dt, tabela)));
            barra.Controls.Add(Botao("Exportar PDF", () => Exportador.Pdf(dt, tabela)));

            Controls.Add(grid);
            Controls.Add(barra);
            Carregar();
        }

        private Button Botao(string texto, Action acao) {
            var b = new Button { Text = texto, Width = 110, Height = 30 };
            b.Click += (s, e) => acao();
            return b;
        }

        private void Carregar() {
            try {
                con?.Dispose();
                con = Db.Abrir();
                da = new MySqlDataAdapter($"SELECT * FROM `{tabela}`", con);
                new MySqlCommandBuilder(da); // gera INSERT/UPDATE/DELETE automaticamente
                dt = new DataTable();
                da.Fill(dt);
                grid.DataSource = dt;
            }
            catch (Exception ex) { MessageBox.Show("Erro ao carregar: " + ex.Message); }
        }

        private void Salvar() {
            try {
                grid.EndEdit();
                da.Update(dt);
                MessageBox.Show("Alterações salvas!");
                Carregar();
            }
            catch (Exception ex) {
                dt.RejectChanges();
                MessageBox.Show("Erro ao salvar: " + ex.Message);
            }
        }

        private void Excluir() {
            if (grid.CurrentRow == null || grid.CurrentRow.IsNewRow) return;
            if (MessageBox.Show("Excluir o registro selecionado?", "Confirmar",
                MessageBoxButtons.YesNo) == DialogResult.Yes) {
                grid.Rows.Remove(grid.CurrentRow);
                Salvar();
            }
        }

        protected override void OnFormClosed(FormClosedEventArgs e) {
            con?.Dispose();
            base.OnFormClosed(e);
        }
    }
}
