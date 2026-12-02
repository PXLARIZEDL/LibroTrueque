<%@ Page Title="Iniciar sesión · LibroTrueque" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="LibroTrueque.Login" %>

<asp:Content ID="Contenido" ContentPlaceHolderID="Principal" runat="server">
    <%-- cuadro estrecho y centrado con el formulario --%>
    <section class="caja angosta">
        <h1>Iniciar sesión</h1>
        <p>Intercambia los libros escolares que ya no usas por los que necesitas.</p>

        <%-- aqui sale en rojo si el correo o la clave estan mal --%>
        <asp:Label ID="lblMensaje" runat="server" CssClass="mensaje-error" />

        <div class="campo">
            <asp:Label runat="server" AssociatedControlID="txtCorreo" Text="Correo" />
            <asp:TextBox ID="txtCorreo" runat="server" TextMode="Email" MaxLength="100" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtCorreo"
                ErrorMessage="Escribe tu correo." CssClass="error" Display="Dynamic" />
        </div>

        <div class="campo">
            <asp:Label runat="server" AssociatedControlID="txtClave" Text="Contraseña" />
            <asp:TextBox ID="txtClave" runat="server" TextMode="Password" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtClave"
                ErrorMessage="Escribe tu contraseña." CssClass="error" Display="Dynamic" />
        </div>

        <%-- boton azul, al darle clic corre btnEntrar_Click --%>
        <asp:Button ID="btnEntrar" runat="server" Text="Entrar" CssClass="boton" OnClick="btnEntrar_Click" />

        <p>¿No tienes cuenta? <a href="Registro.aspx">Regístrate aquí</a></p>
    </section>
</asp:Content>
