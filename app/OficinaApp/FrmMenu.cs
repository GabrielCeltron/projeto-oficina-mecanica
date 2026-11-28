using System;
using System.Data;
using System.Windows.Forms;
using OficinaApp.Forms;

namespace OficinaApp {
    public partial class FrmMenu : Form {
        public FrmMenu() {
            InitializeComponent();
            Text = "Oficina Piracicaba - Menu Principal";
            IsMdiContainer = true;
            WindowState = FormWindowState.Maximized;

            var menu = new MenuStrip();
            var cadastros = new ToolStripMenuItem("Cadastros");

            try {
                var tabelas = Db.Consultar(
                    "SELECT table_name FROM information_schema.tables " +
                    "WHERE table_schema = DATABASE() AND table_type = 'BASE TABLE' " +
                    "ORDER BY table_name");

                foreach (DataRow r in tabelas.Rows) {
                    string t = r[0].ToString();
                    cadastros.DropDownItems.Add(t, null, (s, e) => Abrir(new FrmCrud(t)));
                }
            }
            catch (Exception ex) {
                MessageBox.Show("Erro ao conectar: " + ex.Message);
            }

            menu.Items.Add(cadastros);
            menu.Items.Add(new ToolStripMenuItem("Consultas", null, (s, e) => Abrir(new FrmConsultas())));
            menu.Items.Add(new ToolStripMenuItem("Sair", null, (s, e) => Close()));

            MainMenuStrip = menu;
            Controls.Add(menu);
        }

        private void Abrir(Form f) {
            f.MdiParent = this;
            f.Show();
        }
    }
}
