<%@ Page Title="Mis intercambios · LibroTrueque" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MisIntercambios.aspx.cs" Inherits="LibroTrueque.MisIntercambios" %>

<asp:Content ID="Contenido" ContentPlaceHolderID="Principal" runat="server">
    <h1>Mis intercambios</h1>
    <%-- aviso en verde cuando acepto o rechazo --%>
    <asp:Label ID="lblMensaje" runat="server" CssClass="mensaje" />

    <section>
        <h2>Propuestas que recibí</h2>
        <div class="tabla">
            <asp:GridView ID="gvRecibidas" runat="server" AutoGenerateColumns="false" GridLines="None"
                EmptyDataText="Nadie te ha propuesto un intercambio todavía." OnRowCommand="gvRecibidas_RowCommand">
                <Columns>
                    <asp:BoundField DataField="Fecha" HeaderText="Fecha" DataFormatString="{0:dd/MM/yyyy}" />
                    <asp:BoundField DataField="LibroMio" HeaderText="Te piden" />
                    <asp:BoundField DataField="LibroOfrecido" HeaderText="Te ofrecen" />
                    <asp:BoundField DataField="OtroPadre" HeaderText="Padre" />
                    <asp:BoundField DataField="Estado" HeaderText="Estado" />
                    <%-- el telefono llega vacio hasta que se acepta --%>
                    <asp:BoundField DataField="TelefonoOtro" HeaderText="Teléfono" NullDisplayText="Se ve al aceptar" />
                    <%-- enlaces azules Aceptar y Rechazar, solo salen si esta pendiente --%>
                    <asp:TemplateField HeaderText="Acciones">
                        <ItemTemplate>
                            <asp:LinkButton runat="server" Text="Aceptar" CommandName="Aceptar"
                                CommandArgument='<%# Eval("Id") %>' CausesValidation="false"
                                Visible='<%# Eval("Estado").ToString() == "Pendiente" %>' />
                            <asp:LinkButton runat="server" Text="Rechazar" CommandName="Rechazar"
                                CommandArgument='<%# Eval("Id") %>' CausesValidation="false"
                                Visible='<%# Eval("Estado").ToString() == "Pendiente" %>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </section>

    <section>
        <h2>Propuestas que envié</h2>
        <div class="tabla">
            <asp:GridView ID="gvEnviadas" runat="server" AutoGenerateColumns="false" GridLines="None"
                EmptyDataText="No has enviado propuestas. Búscalas en el catálogo.">
                <Columns>
                    <asp:BoundField DataField="Fecha" HeaderText="Fecha" DataFormatString="{0:dd/MM/yyyy}" />
                    <asp:BoundField DataField="LibroPedido" HeaderText="Pediste" />
                    <asp:BoundField DataField="LibroMio" HeaderText="Ofreciste" />
                    <asp:BoundField DataField="OtroPadre" HeaderText="Padre" />
                    <asp:BoundField DataField="Estado" HeaderText="Estado" />
                    <asp:BoundField DataField="TelefonoOtro" HeaderText="Teléfono" NullDisplayText="Se ve al aceptar" />
                </Columns>
            </asp:GridView>
        </div>
    </section>
</asp:Content>
