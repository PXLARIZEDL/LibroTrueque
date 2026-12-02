using System;
using System.Data.SqlClient;
using System.Web.UI;
using LibroTrueque.Datos;

namespace LibroTrueque
{
    // libros disponibles de los otros padres, se puede buscar por titulo o grado
    public partial class Catalogo : Page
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
                Listas.LlenarGrados(ddlGrado, "Todos los grados");
                Buscar();
            }
        }

        protected void btnBuscar_Click(object sender, EventArgs e)
        {
            Buscar();
        }

        void Buscar()
        {
            // solo los disponibles y que no son mios
            string sql = "SELECT L.Id, L.Titulo, L.Materia, L.Grado, L.Editorial, L.EstadoFisico, U.Nombre AS Dueno " +
                         "FROM Libros L INNER JOIN Usuarios U ON U.Id = L.UsuarioId " +
                         "WHERE L.Disponible = 1 AND L.UsuarioId <> @usuario";
            SqlCommand cmd = new SqlCommand();
            cmd.Parameters.AddWithValue("@usuario", usuarioId);

            // los filtros solo se agregan si escribio algo
            if (txtBuscar.Text.Trim() != "")
            {
                sql += " AND L.Titulo LIKE @titulo";
                cmd.Parameters.AddWithValue("@titulo", "%" + txtBuscar.Text.Trim() + "%");
            }
            if (ddlGrado.SelectedValue != "")
            {
                sql += " AND L.Grado = @grado";
                cmd.Parameters.AddWithValue("@grado", ddlGrado.SelectedValue);
            }
            cmd.CommandText = sql + " ORDER BY L.Titulo";

            rpLibros.DataSource = Db.Consultar(cmd);
            rpLibros.DataBind();
        }
    }
}
