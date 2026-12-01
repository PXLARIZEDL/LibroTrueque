using System.Web.UI.WebControls;

namespace LibroTrueque.Datos
{
    public static class Listas
    {
        // los grados, asi todos se escriben igual y la busqueda funciona
        public static string[] Grados =
        {
            "1ro de primaria", "2do de primaria", "3ro de primaria",
            "4to de primaria", "5to de primaria", "6to de primaria",
            "1ro de secundaria", "2do de secundaria", "3ro de secundaria",
            "4to de secundaria", "5to de secundaria", "6to de secundaria"
        };

        // llena el dropdown de grados, la primera opcion va vacia
        public static void LlenarGrados(DropDownList lista, string primeraOpcion)
        {
            lista.Items.Clear();
            lista.Items.Add(new ListItem(primeraOpcion, ""));
            foreach (string grado in Grados)
            {
                lista.Items.Add(grado);
            }
        }
    }
}
