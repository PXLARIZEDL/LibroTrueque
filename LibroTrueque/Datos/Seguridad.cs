using System.Security.Cryptography;
using System.Text;

namespace LibroTrueque.Datos
{
    public static class Seguridad
    {
        // cifra la contraseña con SHA-256 para no guardarla tal cual en la base
        public static string CifrarClave(string clave)
        {
            SHA256 sha = SHA256.Create();
            byte[] bytes = sha.ComputeHash(Encoding.UTF8.GetBytes(clave));
            string resultado = "";
            foreach (byte b in bytes)
            {
                resultado += b.ToString("X2"); // cada byte en hexadecimal
            }
            return resultado;
        }
    }
}
