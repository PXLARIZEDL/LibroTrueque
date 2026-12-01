using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace LibroTrueque.Datos
{
    // aqui esta la conexion a la base para no repetirla en cada pagina
    public static class Db
    {
        // la cadena de conexion esta en el Web.config
        static string cadena = ConfigurationManager.ConnectionStrings["LibroTrueque"].ConnectionString;

        // para los SELECT, devuelve una tabla con las filas
        public static DataTable Consultar(SqlCommand comando)
        {
            using (SqlConnection conexion = new SqlConnection(cadena))
            {
                comando.Connection = conexion;
                SqlDataAdapter adaptador = new SqlDataAdapter(comando);
                DataTable tabla = new DataTable();
                adaptador.Fill(tabla);
                return tabla;
            }
        }

        // para INSERT, UPDATE y DELETE
        public static int Ejecutar(SqlCommand comando)
        {
            using (SqlConnection conexion = new SqlConnection(cadena))
            {
                comando.Connection = conexion;
                conexion.Open();
                return comando.ExecuteNonQuery();
            }
        }

        // cuando solo necesito un valor, ej un COUNT
        public static object Valor(SqlCommand comando)
        {
            using (SqlConnection conexion = new SqlConnection(cadena))
            {
                comando.Connection = conexion;
                conexion.Open();
                return comando.ExecuteScalar();
            }
        }

        // la uso para la transaccion de aceptar intercambio
        public static SqlConnection NuevaConexion()
        {
            return new SqlConnection(cadena);
        }
    }
}
