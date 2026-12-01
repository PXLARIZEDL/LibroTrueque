using System;
using System.Web.UI;

namespace LibroTrueque
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // el menu solo sale si hay alguien logueado
            if (Session["UsuarioId"] != null)
            {
                phMenu.Visible = true;
                lblNombre.Text = "Hola, " + Session["Nombre"];
            }
            else
            {
                phMenu.Visible = false;
            }
        }

        // cerrar sesion
        protected void btnSalir_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Login.aspx");
        }
    }
}
