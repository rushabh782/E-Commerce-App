<%@ Page Title="" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="ECommerce_App.Cart" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <br />
    <br />
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" BackColor="White" BorderColor="#336666" BorderStyle="Double" BorderWidth="3px" CellPadding="4" GridLines="Horizontal" Height="252px" Width="1241px">
        <Columns>
            <asp:TemplateField HeaderText="Image">
                <ItemTemplate>
                    <asp:Image ID="Image1" Height="50" Width="50" ImageUrl='<%#Eval("pic") %>' runat="server" />
                </ItemTemplate>
                <HeaderStyle HorizontalAlign="Center" />
            </asp:TemplateField>

            <asp:TemplateField HeaderText="P_ID">
                <ItemTemplate>
                    <asp:Label ID="Label7"  runat="server" Text='<%#Eval("pid") %>'></asp:Label>
                </ItemTemplate>
                <HeaderStyle HorizontalAlign="Center" />
            </asp:TemplateField>

            <asp:TemplateField HeaderText="P_Name">
                <ItemTemplate>
                    <asp:Label ID="Label1"  runat="server" Text='<%#Eval("pname") %>'></asp:Label>
                </ItemTemplate>
                <HeaderStyle HorizontalAlign="Center" />
            </asp:TemplateField>

            <asp:TemplateField HeaderText="P_Category">
                <ItemTemplate>
                    <asp:Label ID="Label2" runat="server" Text='<%#Eval("pcat") %>'></asp:Label>
                </ItemTemplate>
                <HeaderStyle HorizontalAlign="Center" />
            </asp:TemplateField>

            <asp:TemplateField HeaderText="P_Price">
                <ItemTemplate>
                    <asp:Label ID="Label3" runat="server" Text='<%#Eval("perprice") %>'></asp:Label>
                </ItemTemplate>
                <HeaderStyle HorizontalAlign="Center" />
            </asp:TemplateField>

          <asp:TemplateField HeaderText="P_Quantity">
            <ItemTemplate>
                <asp:Label ID="Label4" runat="server" Text='<%#Eval("qty") %>'></asp:Label>
            </ItemTemplate>
              <HeaderStyle HorizontalAlign="Center" />
        </asp:TemplateField>

         <asp:TemplateField HeaderText="Total Price">
                <ItemTemplate>
                    <asp:Label ID="Label5" runat="server" Text='<%#Eval("price") %>'></asp:Label>
                </ItemTemplate>
                <HeaderStyle HorizontalAlign="Center" />
        </asp:TemplateField>

         <asp:TemplateField HeaderText="Date">
            <ItemTemplate>
                <asp:Label ID="Label6" runat="server" Text='<%#Eval("dt") %>'></asp:Label>
            </ItemTemplate>
             <HeaderStyle HorizontalAlign="Center" />
        </asp:TemplateField>

        </Columns>
        <FooterStyle BackColor="White" ForeColor="#333333" />
        <HeaderStyle BackColor="#336666" Font-Bold="True" ForeColor="White" />
        <PagerStyle BackColor="#336666" ForeColor="White" HorizontalAlign="Center" />
        <RowStyle BackColor="White" ForeColor="#333333" />
        <SelectedRowStyle BackColor="#339966" Font-Bold="True" ForeColor="White" />
        <SortedAscendingCellStyle BackColor="#F7F7F7" />
        <SortedAscendingHeaderStyle BackColor="#487575" />
        <SortedDescendingCellStyle BackColor="#E5E5E5" />
        <SortedDescendingHeaderStyle BackColor="#275353" />
    </asp:GridView>
    <br />

    &emsp;&emsp;<a href="AllProducts.aspx"><button type="button" class="btn btn-danger"><i class="fa fa-arrow-left" style="color:white;font-size:20px"></i>Continue Shopping</button></a>
    &emsp;&emsp;<a href="PlaceOrder.aspx"><button type="button" class="btn btn-success">Place Order<i class="fa fa-arrow-right" style="color:white;font-size:20px"></i></button></a>

    
    &emsp;&emsp;
    <br />

</asp:Content>
