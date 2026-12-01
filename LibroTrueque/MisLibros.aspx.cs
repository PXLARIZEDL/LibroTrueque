using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using LibroTrueque.Datos;

namespace LibroTrueque
{
    // agregar, ver, editar y eliminar mis libros
    public partial class MisLibros : Page
    {
        int usuarioId;

        protected void Page_Load(object sender, EventArgs e)
        {
            // si no hay sesion lo mando al login
            if (Session["UsuarioId"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            usuarioId = (int)Session["UsuarioId"];

            if (!IsPostBack)
            {
                Listas.LlenarGrados(ddlGrado, "Elige el grado");
                CargarLibros();
            }
        }

        void CargarLibros()
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM Libros WHERE UsuarioId = @usuario ORDER BY Titulo");
            cmd.Parameters.AddWithValue("@usuario", usuarioId);
            gvLibros.DataSource = Db.Consultar(cmd);
            gvLibros.DataBind();
        }

        // el mismo boton sirve para agregar y para guardar cambios
        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            SqlCommand cmd;
            if (hfLibroId.Value == "")
            {
                cmd = new SqlCommand("INSERT INTO Libros (UsuarioId, Titulo, Materia, Grado, Editorial, EstadoFisico) " +
                                     "VALUES (@usuario, @titulo, @materia, @grado, @editorial, @estado)");
                lblMensaje.Text = "Libro agregado.";
            }
            else
            {
                // con el UsuarioId nadie puede editar un libro que no es suyo
                cmd = new SqlCommand("UPDATE Libros SET Titulo = @titulo, Materia = @materia, Grado = @grado, " +
                                     "Editorial = @editorial, EstadoFisico = @estado WHERE Id = @id AND UsuarioId = @usuario");
                cmd.Parameters.AddWithValue("@id", hfLibroId.Value);
                lblMensaje.Text = "Cambios guardados.";
            }
            cmd.Parameters.AddWithValue("@usuario", usuarioId);
            cmd.Parameters.AddWithValue("@titulo", txtTitulo.Text.Trim());
            cmd.Parameters.AddWithValue("@materia", txtMateria.Text.Trim());
            cmd.Parameters.AddWithValue("@grado", ddlGrado.SelectedValue);
            cmd.Parameters.AddWithValue("@editorial", txtEditorial.Text.Trim());
            cmd.Parameters.AddWithValue("@estado", ddlEstado.SelectedValue);
            Db.Ejecutar(cmd);

            LimpiarFormulario();
            CargarLibros();
        }

        protected void btnCancelar_Click(object sender, EventArgs e)
        {
            LimpiarFormulario();
        }

        // cuando le dan a Editar o Eliminar en la tabla
        protected void gvLibros_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            string libroId = e.CommandArgument.ToString();

            if (e.CommandName == "Editar")
            {
                SqlCommand cmd = new SqlCommand("SELECT * FROM Libros WHERE Id = @id AND UsuarioId = @usuario");
                cmd.Parameters.AddWithValue("@id", libroId);
                cmd.Parameters.AddWithValue("@usuario", usuarioId);
                DataTable tabla = Db.Consultar(cmd);
                if (tabla.Rows.Count == 0) return;

                // paso los datos al formulario de arriba
                DataRow fila = tabla.Rows[0];
                txtTitulo.Text = fila["Titulo"].ToString();
                txtMateria.Text = fila["Materia"].ToString();
                ddlGrado.SelectedValue = fila["Grado"].ToString();
                txtEditorial.Text = fila["Editorial"].ToString();
                ddlEstado.SelectedValue = fila["EstadoFisico"].ToString();

                hfLibroId.Value = libroId;
                lblTituloFormulario.Text = "Editar libro";
                btnGuardar.Text = "Guardar cambios";
                btnCancelar.Visible = true;
                lblMensaje.Text = "";
            }
            else if (e.CommandName == "Eliminar")
            {
                // primero borro las propuestas donde sale el libro y despues el libro
                SqlCommand borrarPropuestas = new SqlCommand(
                    "DELETE FROM Intercambios WHERE (LibroSolicitadoId = @id OR LibroOfrecidoId = @id) AND Estado <> 'Aceptado' " +
                    "AND @id IN (SELECT Id FROM Libros WHERE UsuarioId = @usuario AND Disponible = 1)");
                borrarPropuestas.Parameters.AddWithValue("@id", libroId);
                borrarPropuestas.Parameters.AddWithValue("@usuario", usuarioId);
                Db.Ejecutar(borrarPropuestas);

                // un libro ya intercambiado no se borra
                SqlCommand borrarLibro = new SqlCommand("DELETE FROM Libros WHERE Id = @id AND UsuarioId = @usuario AND Disponible = 1");
                borrarLibro.Parameters.AddWithValue("@id", libroId);
                borrarLibro.Parameters.AddWithValue("@usuario", usuarioId);
                Db.Ejecutar(borrarLibro);

                lblMensaje.Text = "Libro eliminado.";
                LimpiarFormulario();
                CargarLibros();
            }
        }

        // deja el formulario vacio
        void LimpiarFormulario()
        {
            hfLibroId.Value = "";
            txtTitulo.Text = "";
            txtMateria.Text = "";
            ddlGrado.SelectedIndex = 0;
            txtEditorial.Text = "";
            ddlEstado.SelectedIndex = 0;
            lblTituloFormulario.Text = "Agregar un libro";
            btnGuardar.Text = "Agregar libro";
            btnCancelar.Visible = false;
        }
    }
}
