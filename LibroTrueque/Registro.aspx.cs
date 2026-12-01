using System;
using System.Data.SqlClient;
using System.Web.UI;
using LibroTrueque.Datos;

namespace LibroTrueque
{
    public partial class Registro : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UsuarioId"] != null)
            {
                Response.Redirect("Catalogo.aspx");
            }
        }

        protected void btnRegistrar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            // reviso que el correo no este registrado
            SqlCommand buscar = new SqlCommand("SELECT COUNT(*) FROM Usuarios WHERE Correo = @correo");
            buscar.Parameters.AddWithValue("@correo", txtCorreo.Text.Trim());
            int existe = (int)Db.Valor(buscar);
            if (existe > 0)
            {
                lblMensaje.Text = "Ya hay una cuenta con ese correo.";
                return;
            }

            // guardo el usuario y SCOPE_IDENTITY me da el id nuevo
            SqlCommand cmd = new SqlCommand(
                "INSERT INTO Usuarios (Nombre, Correo, Telefono, Contrasena) VALUES (@nombre, @correo, @telefono, @clave); " +
                "SELECT SCOPE_IDENTITY();");
            cmd.Parameters.AddWithValue("@nombre", txtNombre.Text.Trim());
            cmd.Parameters.AddWithValue("@correo", txtCorreo.Text.Trim());
            cmd.Parameters.AddWithValue("@telefono", txtTelefono.Text.Trim());
            cmd.Parameters.AddWithValue("@clave", Seguridad.CifrarClave(txtClave.Text));
            int nuevoId = Convert.ToInt32(Db.Valor(cmd));

            // lo dejo logueado de una vez
            Session["UsuarioId"] = nuevoId;
            Session["Nombre"] = txtNombre.Text.Trim();
            Response.Redirect("MisLibros.aspx");
        }
    }
}
