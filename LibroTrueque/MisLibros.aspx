<%@ Page Title="Mis libros · LibroTrueque" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MisLibros.aspx.cs" Inherits="LibroTrueque.MisLibros" %>

<asp:Content ID="Contenido" ContentPlaceHolderID="Principal" runat="server">
    <h1>Mis libros disponibles</h1>
    <%-- aviso en verde, ej. "Libro agregado" --%>
    <asp:Label ID="lblMensaje" runat="server" CssClass="mensaje" />

    <%-- cuadro con borde gris arriba con el formulario --%>
    <section class="caja">
        <h2><asp:Label ID="lblTituloFormulario" runat="server" Text="Agregar un libro" /></h2>
        <%-- aqui guardo el id del libro que estoy editando, vacio = nuevo --%>
        <asp:HiddenField ID="hfLibroId" runat="server" />

        <%-- los campos en columnas --%>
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
                <%-- lista para seleccionar el grado, se llena desde Listas.cs --%>
                <asp:Label runat="server" AssociatedControlID="ddlGrado" Text="Grado" />
                <asp:DropDownList ID="ddlGrado" runat="server" />

                <asp:RequiredFieldValidator runat="server" ControlToValidate="ddlGrado" InitialValue=""
                    ErrorMessage="Elige el grado." CssClass="error" Display="Dynamic" />
            </div>
            <div class="campo">
                <asp:Label runat="server" AssociatedControlID="txtEditorial" Text="Editorial" />
                <asp:TextBox ID="txtEditorial" runat="server" MaxLength="80" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEditorial"
                    ErrorMessage="Escribe la editorial." CssClass="error" Display="Dynamic" />
            </div>
            <div class="campo">
                <%-- lista para seleccionar el estado: nuevo, bueno o usado --%>
                <asp:Label runat="server" AssociatedControlID="ddlEstado" Text="Estado del libro" />
                <asp:DropDownList ID="ddlEstado" runat="server">
                    <asp:ListItem Text="Elige el estado" Value="" />
                    <asp:ListItem>Nuevo</asp:ListItem>
                    <asp:ListItem>Bueno</asp:ListItem>
                    <asp:ListItem>Usado</asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator runat="server" ControlToValidate="ddlEstado" InitialValue=""
                    ErrorMessage="Elige el estado." CssClass="error" Display="Dynamic" />
            </div>
        </div>

        <%-- boton azul para agregar o guardar, el gris de cancelar solo sale al editar --%>
        <asp:Button ID="btnGuardar" runat="server" Text="Agregar libro" CssClass="boton" OnClick="btnGuardar_Click" />
        <asp:Button ID="btnCancelar" runat="server" Text="Cancelar" CssClass="boton secundario"
            CausesValidation="false" Visible="false" OnClick="btnCancelar_Click" />
    </section>

    <section>
        <h2>Mis libros</h2>
        <%-- tabla con la fila de arriba gris, en el celular se mueve de lado --%>
        <div class="tabla">
            <asp:GridView ID="gvLibros" runat="server" AutoGenerateColumns="false" GridLines="None"
                EmptyDataText="Todavía no has agregado libros." OnRowCommand="gvLibros_RowCommand">
                <Columns>
                    <asp:BoundField DataField="Titulo" HeaderText="Título" />
                    <asp:BoundField DataField="Materia" HeaderText="Materia" />
                    <asp:BoundField DataField="Grado" HeaderText="Grado" />
                    <asp:BoundField DataField="Editorial" HeaderText="Editorial" />
                    <asp:BoundField DataField="EstadoFisico" HeaderText="Estado" />
                    <asp:TemplateField HeaderText="Situación">
                        <ItemTemplate><%# (bool)Eval("Disponible") ? "Disponible" : "Intercambiado" %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Acciones">
                        <ItemTemplate>
                            <%-- si ya se intercambio no se puede editar ni borrar --%>
                            <asp:LinkButton runat="server" Text="Editar" CommandName="Editar"
                                CommandArgument='<%# Eval("Id") %>' CausesValidation="false"
                                Visible='<%# (bool)Eval("Disponible") %>' />
                            <asp:LinkButton runat="server" Text="Eliminar" CommandName="Eliminar"
                                CommandArgument='<%# Eval("Id") %>' CausesValidation="false"
                                Visible='<%# (bool)Eval("Disponible") %>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </section>
</asp:Content>
