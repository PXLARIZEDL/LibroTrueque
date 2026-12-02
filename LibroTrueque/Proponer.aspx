<%@ Page Title="Proponer intercambio · LibroTrueque" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Proponer.aspx.cs" Inherits="LibroTrueque.Proponer" %>

<asp:Content ID="Contenido" ContentPlaceHolderID="Principal" runat="server">
    <h1>Proponer intercambio</h1>
    <asp:Label ID="lblMensaje" runat="server" CssClass="mensaje-error" />

    <%-- cuadro con el libro que quiero y la lista de mis libros --%>
    <asp:Panel ID="pnlPropuesta" runat="server" CssClass="caja angosta">
        <p>Quieres este libro:</p>
        <article class="tarjeta">
            <h2><asp:Label ID="lblTitulo" runat="server" /></h2>
            <p><asp:Label ID="lblDetalle" runat="server" /></p>
            <p class="dueno">Lo tiene: <asp:Label ID="lblDueno" runat="server" /></p>
        </article>

        <div class="campo">
            <%-- lista para seleccionar cual libro mio ofrezco --%>
            <asp:Label runat="server" AssociatedControlID="ddlMiLibro" Text="¿Cuál de tus libros ofreces a cambio?" />
            <asp:DropDownList ID="ddlMiLibro" runat="server" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="ddlMiLibro" InitialValue=""
                ErrorMessage="Elige uno de tus libros." CssClass="error" Display="Dynamic" />
        </div>

        <asp:Button ID="btnEnviar" runat="server" Text="Enviar propuesta" CssClass="boton" OnClick="btnEnviar_Click" />
        <a href="Catalogo.aspx">Volver al catálogo</a>
    </asp:Panel>

    <%-- sale cuando no tengo libros para ofrecer --%>
    <asp:Panel ID="pnlSinLibros" runat="server" CssClass="caja angosta" Visible="false">
        <p>Para proponer un intercambio primero tienes que agregar un libro tuyo.</p>
        <a class="boton" href="MisLibros.aspx">Ir a Mis libros</a>
    </asp:Panel>
</asp:Content>
