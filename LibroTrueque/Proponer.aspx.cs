using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using LibroTrueque.Datos;

namespace LibroTrueque
{
    // se abre desde el catalogo asi: Proponer.aspx?id=5 (5 es el libro que quiero)
    public partial class Proponer : Page
    {
        int usuarioId;
        int libroPedidoId;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UsuarioId"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            usuarioId = (int)Session["UsuarioId"];

            // si el id no es un numero vuelvo al catalogo
            if (!int.TryParse(Request.QueryString["id"], out libroPedidoId))
            {
                Response.Redirect("Catalogo.aspx");
            }

            if (!IsPostBack)
            {
                CargarDatos();
            }
        }

        void CargarDatos()
        {
            // el libro tiene que estar disponible y ser de otro padre
            SqlCommand cmd = new SqlCommand("SELECT L.*, U.Nombre FROM Libros L INNER JOIN Usuarios U ON U.Id = L.UsuarioId " +
                                            "WHERE L.Id = @id AND L.Disponible = 1 AND L.UsuarioId <> @usuario");
            cmd.Parameters.AddWithValue("@id", libroPedidoId);
            cmd.Parameters.AddWithValue("@usuario", usuarioId);
            DataTable libro = Db.Consultar(cmd);

            if (libro.Rows.Count == 0)
            {
                pnlPropuesta.Visible = false;
                lblMensaje.Text = "Ese libro ya no está disponible.";
                return;
            }

            DataRow fila = libro.Rows[0];
            lblTitulo.Text = fila["Titulo"].ToString();
            lblDetalle.Text = fila["Materia"] + " · " + fila["Grado"] + " · Estado: " + fila["EstadoFisico"];
            lblDueno.Text = fila["Nombre"].ToString();

            // mis libros disponibles para ofrecer
            SqlCommand misLibros = new SqlCommand("SELECT Id, Titulo FROM Libros WHERE UsuarioId = @usuario AND Disponible = 1 ORDER BY Titulo");
            misLibros.Parameters.AddWithValue("@usuario", usuarioId);
            DataTable tabla = Db.Consultar(misLibros);

            // si no tengo libros no puedo ofrecer nada
            if (tabla.Rows.Count == 0)
            {
                pnlPropuesta.Visible = false;
                pnlSinLibros.Visible = true;
                return;
            }

            ddlMiLibro.DataSource = tabla;
            ddlMiLibro.DataTextField = "Titulo"; // lo que se ve
            ddlMiLibro.DataValueField = "Id";    // lo que se guarda
            ddlMiLibro.DataBind();
            ddlMiLibro.Items.Insert(0, new ListItem("Elige un libro", ""));
        }

        protected void btnEnviar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            SqlCommand cmd = new SqlCommand("INSERT INTO Intercambios (LibroSolicitadoId, LibroOfrecidoId, SolicitanteId, Estado) " +
                                            "VALUES (@pedido, @ofrecido, @usuario, 'Pendiente')");
            cmd.Parameters.AddWithValue("@pedido", libroPedidoId);
            cmd.Parameters.AddWithValue("@ofrecido", ddlMiLibro.SelectedValue);
            cmd.Parameters.AddWithValue("@usuario", usuarioId);
            Db.Ejecutar(cmd);

            Response.Redirect("MisIntercambios.aspx");
        }
    }
}
