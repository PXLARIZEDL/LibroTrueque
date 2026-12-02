<%@ Page Title="Libros que necesito · LibroTrueque" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Necesito.aspx.cs" Inherits="LibroTrueque.Necesito" %>

<asp:Content ID="Contenido" ContentPlaceHolderID="Principal" runat="server">
    <h1>Libros que necesito</h1>
    <asp:Label ID="lblMensaje" runat="server" CssClass="mensaje" />

    <%-- cuadro con borde gris con el formulario --%>
    <section class="caja">
        <h2>Agregar un libro que busco</h2>
        <div class="formulario">
            <div class="campo">
                <asp:Label runat="server" AssociatedControlID="txtTitulo" Text="Título" />
                <asp:TextBox ID="txtTitulo" runat="server" MaxLength="150" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtTitulo"
                    ErrorMessage="Escribe el título." CssClass="error" Display="Dynamic" />
            </div>
            <div class="campo">
                <asp:Label runat="server" AssociatedControlID="txtMateria" Text="Materia" />
                <asp:TextBox ID="txtMateria" runat="server" MaxLength="60" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtMateria"
                    ErrorMessage="Escribe la materia." CssClass="error" Display="Dynamic" />
            </div>
            <div class="campo">
                <%-- lista para seleccionar el grado --%>
                <asp:Label runat="server" AssociatedControlID="ddlGrado" Text="Grado" />
                <asp:DropDownList ID="ddlGrado" runat="server" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="ddlGrado" InitialValue=""
                    ErrorMessage="Elige el grado." CssClass="error" Display="Dynamic" />
            </div>
        </div>
        <asp:Button ID="btnAgregar" runat="server" Text="Agregar" CssClass="boton" OnClick="btnAgregar_Click" />
    </section>

    <section>
        <h2>Mi lista</h2>
        <%-- tabla con mi lista, cada fila tiene su enlace azul Eliminar --%>
        <div class="tabla">
            <asp:GridView ID="gvNecesito" runat="server" AutoGenerateColumns="false" GridLines="None"
                EmptyDataText="Todavía no has anotado libros que necesitas." OnRowCommand="gvNecesito_RowCommand">
                <Columns>
                    <asp:BoundField DataField="Titulo" HeaderText="Título" />
                    <asp:BoundField DataField="Materia" HeaderText="Materia" />
                    <asp:BoundField DataField="Grado" HeaderText="Grado" />
                    <asp:TemplateField HeaderText="Acciones">
                        <ItemTemplate>
                            <asp:LinkButton runat="server" Text="Eliminar" CommandName="Eliminar"
                                CommandArgument='<%# Eval("Id") %>' CausesValidation="false" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </section>
</asp:Content>
