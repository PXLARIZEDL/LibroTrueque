<%@ Page Title="Registro · LibroTrueque" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Registro.aspx.cs" Inherits="LibroTrueque.Registro" %>

<asp:Content ID="Contenido" ContentPlaceHolderID="Principal" runat="server">
    <section class="caja angosta">
        <h1>Crear cuenta</h1>

        <asp:Label ID="lblMensaje" runat="server" CssClass="mensaje-error" />

        <%-- cada campo tiene su validador, el error sale en letras rojas debajo de la caja --%>
        <div class="campo">
            <asp:Label runat="server" AssociatedControlID="txtNombre" Text="Nombre completo" />
            <asp:TextBox ID="txtNombre" runat="server" MaxLength="100" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtNombre"
                ErrorMessage="Escribe tu nombre." CssClass="error" Display="Dynamic" />
        </div>

        <div class="campo">
            <asp:Label runat="server" AssociatedControlID="txtCorreo" Text="Correo" />
            <asp:TextBox ID="txtCorreo" runat="server" TextMode="Email" MaxLength="100" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtCorreo"
                ErrorMessage="Escribe tu correo." CssClass="error" Display="Dynamic" />
            <asp:RegularExpressionValidator runat="server" ControlToValidate="txtCorreo"
                ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                ErrorMessage="Escribe un correo válido, por ejemplo nombre@gmail.com." CssClass="error" Display="Dynamic" />
        </div>

        <div class="campo">
            <asp:Label runat="server" AssociatedControlID="txtTelefono" Text="Teléfono (809-555-1234)" />
            <asp:TextBox ID="txtTelefono" runat="server" TextMode="Phone" MaxLength="12" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtTelefono"
                ErrorMessage="Escribe tu teléfono." CssClass="error" Display="Dynamic" />
            <%-- telefono de RD: 809, 829 o 849 --%>
            <asp:RegularExpressionValidator runat="server" ControlToValidate="txtTelefono"
                ValidationExpression="^(809|829|849)-?\d{3}-?\d{4}$"
                ErrorMessage="El teléfono debe empezar con 809, 829 u 849 y tener 10 dígitos." CssClass="error" Display="Dynamic" />
        </div>

        <div class="campo">
            <asp:Label runat="server" AssociatedControlID="txtClave" Text="Contraseña" />
            <asp:TextBox ID="txtClave" runat="server" TextMode="Password" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtClave"
                ErrorMessage="Escribe una contraseña." CssClass="error" Display="Dynamic" />
            <asp:RegularExpressionValidator runat="server" ControlToValidate="txtClave"
                ValidationExpression="^.{6,}$"
                ErrorMessage="La contraseña debe tener al menos 6 caracteres." CssClass="error" Display="Dynamic" />
        </div>

        <div class="campo">
            <asp:Label runat="server" AssociatedControlID="txtConfirmar" Text="Repite la contraseña" />
            <asp:TextBox ID="txtConfirmar" runat="server" TextMode="Password" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtConfirmar"
                ErrorMessage="Repite la contraseña." CssClass="error" Display="Dynamic" />
            <%-- compara las dos contraseñas --%>
            <asp:CompareValidator runat="server" ControlToValidate="txtConfirmar" ControlToCompare="txtClave"
                ErrorMessage="Las dos contraseñas no son iguales." CssClass="error" Display="Dynamic" />
        </div>

        <%-- boton azul, si todo esta bien corre btnRegistrar_Click --%>
        <asp:Button ID="btnRegistrar" runat="server" Text="Crear cuenta" CssClass="boton" OnClick="btnRegistrar_Click" />

        <p>¿Ya tienes cuenta? <a href="Login.aspx">Inicia sesión</a></p>
    </section>
</asp:Content>
