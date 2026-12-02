using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using LibroTrueque.Datos;

namespace LibroTrueque
{
    // propuestas que recibi (aceptar o rechazar) y las que envie
    public partial class MisIntercambios : Page
    {
        int usuarioId;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UsuarioId"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            usuarioId = (int)Session["UsuarioId"];

            if (!IsPostBack)
            {
                CargarIntercambios();
            }
        }

        void CargarIntercambios()
        {
            // recibidas: el libro que piden es mio. LS = libro solicitado, LO = libro ofrecido
            // el telefono solo sale si ya se acepto
            SqlCommand recibidas = new SqlCommand(
                "SELECT I.Id, I.Fecha, I.Estado, LS.Titulo AS LibroMio, LO.Titulo AS LibroOfrecido, U.Nombre AS OtroPadre, " +
                "CASE WHEN I.Estado = 'Aceptado' THEN U.Telefono END AS TelefonoOtro " +
                "FROM Intercambios I " +
                "INNER JOIN Libros LS ON LS.Id = I.LibroSolicitadoId " +
                "INNER JOIN Libros LO ON LO.Id = I.LibroOfrecidoId " +
                "INNER JOIN Usuarios U ON U.Id = I.SolicitanteId " +
                "WHERE LS.UsuarioId = @usuario ORDER BY I.Fecha DESC");
            recibidas.Parameters.AddWithValue("@usuario", usuarioId);
            gvRecibidas.DataSource = Db.Consultar(recibidas);
            gvRecibidas.DataBind();

            // enviadas: las que hice yo, el otro padre es el dueño del libro que pedi
            SqlCommand enviadas = new SqlCommand(
                "SELECT I.Id, I.Fecha, I.Estado, LS.Titulo AS LibroPedido, LO.Titulo AS LibroMio, U.Nombre AS OtroPadre, " +
                "CASE WHEN I.Estado = 'Aceptado' THEN U.Telefono END AS TelefonoOtro " +
                "FROM Intercambios I " +
                "INNER JOIN Libros LS ON LS.Id = I.LibroSolicitadoId " +
                "INNER JOIN Libros LO ON LO.Id = I.LibroOfrecidoId " +
                "INNER JOIN Usuarios U ON U.Id = LS.UsuarioId " +
                "WHERE I.SolicitanteId = @usuario ORDER BY I.Fecha DESC");
            enviadas.Parameters.AddWithValue("@usuario", usuarioId);
            gvEnviadas.DataSource = Db.Consultar(enviadas);
            gvEnviadas.DataBind();
        }

        protected void gvRecibidas_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            string intercambioId = e.CommandArgument.ToString();

            if (e.CommandName == "Aceptar")
            {
                Aceptar(intercambioId);
            }
            else if (e.CommandName == "Rechazar")
            {
                // solo puedo rechazar las que piden un libro mio
                SqlCommand cmd = new SqlCommand("UPDATE Intercambios SET Estado = 'Rechazado' WHERE Id = @id AND Estado = 'Pendiente' " +
                                                "AND LibroSolicitadoId IN (SELECT Id FROM Libros WHERE UsuarioId = @usuario)");
                cmd.Parameters.AddWithValue("@id", intercambioId);
                cmd.Parameters.AddWithValue("@usuario", usuarioId);
                Db.Ejecutar(cmd);
                lblMensaje.Text = "Propuesta rechazada.";
            }

            CargarIntercambios();
        }

        void Aceptar(string intercambioId)
        {
            // busco los dos libros, la propuesta tiene que estar pendiente, ser para mi y los libros disponibles
            SqlCommand buscar = new SqlCommand(
                "SELECT I.LibroSolicitadoId, I.LibroOfrecidoId FROM Intercambios I " +
                "INNER JOIN Libros LS ON LS.Id = I.LibroSolicitadoId " +
                "INNER JOIN Libros LO ON LO.Id = I.LibroOfrecidoId " +
                "WHERE I.Id = @id AND I.Estado = 'Pendiente' AND LS.UsuarioId = @usuario " +
                "AND LS.Disponible = 1 AND LO.Disponible = 1");
            buscar.Parameters.AddWithValue("@id", intercambioId);
            buscar.Parameters.AddWithValue("@usuario", usuarioId);
            DataTable tabla = Db.Consultar(buscar);

            if (tabla.Rows.Count == 0)
            {
                lblMensaje.Text = "Esa propuesta ya no se puede aceptar.";
                return;
            }
            int pedido = (int)tabla.Rows[0]["LibroSolicitadoId"];
            int ofrecido = (int)tabla.Rows[0]["LibroOfrecidoId"];

            // uso una transaccion para que se hagan los 2 cambios o ninguno
            using (SqlConnection conexion = Db.NuevaConexion())
            {
                conexion.Open();
                SqlTransaction transaccion = conexion.BeginTransaction();
                try
                {
                    // 1. la propuesta pasa a aceptada
                    SqlCommand cmd1 = new SqlCommand("UPDATE Intercambios SET Estado = 'Aceptado' WHERE Id = @id", conexion, transaccion);
                    cmd1.Parameters.AddWithValue("@id", intercambioId);
                    cmd1.ExecuteNonQuery();

                    // 2. los dos libros quedan intercambiados
                    SqlCommand cmd2 = new SqlCommand("UPDATE Libros SET Disponible = 0 WHERE Id = @pedido OR Id = @ofrecido", conexion, transaccion);
                    cmd2.Parameters.AddWithValue("@pedido", pedido);
                    cmd2.Parameters.AddWithValue("@ofrecido", ofrecido);
                    cmd2.ExecuteNonQuery();

                    transaccion.Commit();
                    lblMensaje.Text = "Intercambio aceptado. Ya puedes ver el teléfono del otro padre.";
                }
                catch
                {
                    // si algo falla se deshace todo
                    transaccion.Rollback();
                    lblMensaje.Text = "No se pudo aceptar el intercambio.";
                }
            }
        }
    }
}
