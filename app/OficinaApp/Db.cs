using System.Configuration;
using System.Data;
using MySql.Data.MySqlClient;

namespace OficinaApp {
    public static class Db {
        private static readonly string Conn =
            ConfigurationManager.ConnectionStrings["oficina"].ConnectionString;

        public static MySqlConnection Abrir() {
            var c = new MySqlConnection(Conn);
            c.Open();
            return c;
        }

        public static DataTable Consultar(string sql, params MySqlParameter[] p) {
            using (var c = Abrir())
            using (var cmd = new MySqlCommand(sql, c)) {
                cmd.Parameters.AddRange(p);
                var dt = new DataTable();
                new MySqlDataAdapter(cmd).Fill(dt);
                return dt;
            }
        }

        public static int Executar(string sql, params MySqlParameter[] p) {
            using (var c = Abrir())
            using (var cmd = new MySqlCommand(sql, c)) {
                cmd.Parameters.AddRange(p);
                return cmd.ExecuteNonQuery();
            }
        }
    }
}
