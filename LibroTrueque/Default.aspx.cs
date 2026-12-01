using System;
using System.Web.UI;

namespace LibroTrueque
{
    // la pagina de inicio solo manda al catalogo o al login
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UsuarioId"] != null)
                Response.Redirect("Catalogo.aspx");
            else
                Response.Redirect("Login.aspx");
        }
    }
}
