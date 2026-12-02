<%@ Page Title="Catálogo · LibroTrueque" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Catalogo.aspx.cs" Inherits="LibroTrueque.Catalogo" %>

<asp:Content ID="Contenido" ContentPlaceHolderID="Principal" runat="server">
    <h1>Catálogo</h1>
    <p>Libros que otros padres tienen disponibles para intercambiar.</p>

    <%-- buscador: caja de titulo, lista de grado y boton azul en una fila --%>
    <div class="buscador">
        <div class="campo">
            <asp:Label runat="server" AssociatedControlID="txtBuscar" Text="Título" />
            <asp:TextBox ID="txtBuscar" runat="server" placeholder="Ej.: Matemática" MaxLength="150" />
        </div>
        <div class="campo">
            <asp:Label runat="server" AssociatedControlID="ddlGrado" Text="Grado" />
            <asp:DropDownList ID="ddlGrado" runat="server" />
        </div>
        <asp:Button ID="btnBuscar" runat="server" Text="Buscar" CssClass="boton" OnClick="btnBuscar_Click" />
    </div>

    <%-- las tarjetas en cuadricula, se ponen en columnas segun el ancho --%>
    <div class="tarjetas">
        <%-- el repeater repite la tarjeta por cada libro --%>
        <asp:Repeater ID="rpLibros" runat="server">
            <ItemTemplate>
                <article class="tarjeta">
                    <h2><%# Eval("Titulo") %></h2>
                    <p><%# Eval("Materia") %> · <%# Eval("Grado") %></p>
                    <p>Editorial <%# Eval("Editorial") %> · Estado: <%# Eval("EstadoFisico") %></p>
                    <p class="dueno">Lo tiene: <%# Eval("Dueno") %></p>
                    <%-- boton azul que abre Proponer con el id del libro --%>
                    <a class="boton" href='Proponer.aspx?id=<%# Eval("Id") %>'>Proponer intercambio</a>
                </article>
            </ItemTemplate>
        </asp:Repeater>
    </div>
</asp:Content>
