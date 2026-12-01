using System;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using LibroTrueque.Datos;

namespace LibroTrueque
{
    // la lista de libros que el padre esta buscando
    public partial class Necesito : Page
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
                Listas.LlenarGrados(ddlGrado, "Elige el grado");
                CargarLista();
            }
        }

        void CargarLista()
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM LibrosNecesitados WHERE UsuarioId = @usuario ORDER BY Titulo");
            cmd.Parameters.AddWithValue("@usuario", usuarioId);
            gvNecesito.DataSource = Db.Consultar(cmd);
            gvNecesito.DataBind();
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            SqlCommand cmd = new SqlCommand("INSERT INTO LibrosNecesitados (UsuarioId, Titulo, Materia, Grado) " +
                                            "VALUES (@usuario, @titulo, @materia, @grado)");
            cmd.Parameters.AddWithValue("@usuario", usuarioId);
            cmd.Parameters.AddWithValue("@titulo", txtTitulo.Text.Trim());
            cmd.Parameters.AddWithValue("@materia", txtMateria.Text.Trim());
            cmd.Parameters.AddWithValue("@grado", ddlGrado.SelectedValue);
            Db.Ejecutar(cmd);

            lblMensaje.Text = "Libro agregado a tu lista.";
            txtTitulo.Text = "";
            txtMateria.Text = "";
            ddlGrado.SelectedIndex = 0;
            CargarLista();
        }

        protected void gvNecesito_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Eliminar")
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM LibrosNecesitados WHERE Id = @id AND UsuarioId = @usuario");
                cmd.Parameters.AddWithValue("@id", e.CommandArgument.ToString());
                cmd.Parameters.AddWithValue("@usuario", usuarioId);
                Db.Ejecutar(cmd);

                lblMensaje.Text = "Libro quitado de tu lista.";
                CargarLista();
            }
        }
    }
}
