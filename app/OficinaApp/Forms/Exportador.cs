using System;
using System.Data;
using System.IO;
using System.Windows.Forms;
using ClosedXML.Excel;
using iText = iTextSharp.text;
using iTextSharp.text.pdf;

namespace OficinaApp {
    public static class Exportador {
        private static string Arquivo(DataTable dt, string filtro, string nome) {
            if (dt == null || dt.Rows.Count == 0) { MessageBox.Show("Nada para exportar."); return null; }
            using (var sfd = new SaveFileDialog { Filter = filtro, FileName = nome })
                return sfd.ShowDialog() == DialogResult.OK ? sfd.FileName : null;
        }

        public static void Excel(DataTable dt, string titulo) {
            var c = Arquivo(dt, "Excel|*.xlsx", titulo + ".xlsx");
            if (c == null) return;
            try {
                using (var wb = new XLWorkbook()) {
                    wb.Worksheets.Add(dt, "Dados").Columns().AdjustToContents();
                    wb.SaveAs(c);
                }
                MessageBox.Show("Excel gerado!");
            }
            catch (Exception ex) { MessageBox.Show("Erro: " + ex.Message); }
        }

        public static void Pdf(DataTable dt, string titulo) {
            var c = Arquivo(dt, "PDF|*.pdf", titulo + ".pdf");
            if (c == null) return;
            try {
                var doc = new iText.Document(iText.PageSize.A4.Rotate(), 20, 20, 20, 20);
                using (var fs = new FileStream(c, FileMode.Create)) {
                    PdfWriter.GetInstance(doc, fs);
                    doc.Open();
                    doc.Add(new iText.Paragraph(titulo + "\n\n"));
                    var t = new PdfPTable(dt.Columns.Count) { WidthPercentage = 100 };
                    var b = iText.FontFactory.GetFont(iText.FontFactory.HELVETICA_BOLD, 9);
                    var n = iText.FontFactory.GetFont(iText.FontFactory.HELVETICA, 9);
                    foreach (DataColumn col in dt.Columns) t.AddCell(new PdfPCell(new iText.Phrase(col.ColumnName, b)));
                    foreach (DataRow r in dt.Rows)
                        foreach (var v in r.ItemArray) t.AddCell(new iText.Phrase(v?.ToString(), n));
                    doc.Add(t);
                    doc.Close();
                }
                MessageBox.Show("PDF gerado!");
            }
            catch (Exception ex) { MessageBox.Show("Erro: " + ex.Message); }
        }
    }
}
