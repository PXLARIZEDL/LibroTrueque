using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using LibroTrueque.Datos;

namespace LibroTrueque
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // si ya entro no tiene que loguearse otra vez
            if (Session["UsuarioId"] != null)
            {
                Response.Redirect("Catalogo.aspx");
            }
        }

        protected void btnEntrar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            // busco el usuario con ese correo y la clave cifrada
            SqlCommand cmd = new SqlCommand("SELECT Id, Nombre FROM Usuarios WHERE Correo = @correo AND Contrasena = @clave");
            cmd.Parameters.AddWithValue("@correo", txtCorreo.Text.Trim());
            cmd.Parameters.AddWithValue("@clave", Seguridad.CifrarClave(txtClave.Text));
            DataTable tabla = Db.Consultar(cmd);

            if (tabla.Rows.Count == 0)
            {
                lblMensaje.Text = "El correo o la contraseña no son correctos.";
                return;
            }

            // guardo en la sesion quien entro
            Session["UsuarioId"] = tabla.Rows[0]["Id"];
            Session["Nombre"] = tabla.Rows[0]["Nombre"];
            Response.Redirect("Catalogo.aspx");
        }
    }
}
