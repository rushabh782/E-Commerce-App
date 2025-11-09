<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AddProducts.aspx.cs" Inherits="ECommerce_App.AddProducts" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    Add Product Title
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <h1 style="text-align:center;color:purple;padding:5px;border:2px solid purple;font-style:italic;">Add Products</h1>
    <br /><br />
    <div style="width:30%;padding:40px;border:5px solid purple;position:relative;left:35%">

   <div class="form-group">
    <label for="exampleInputEmail1">Product Name</label>
      <asp:TextBox class="form-control" ID="TextBox1"  runat="server" placeholder="Enter Product Name"></asp:TextBox>
  </div>

    <div class="form-group">
    <label for="exampleInputEmail1">Product Category</label>
        <asp:DropDownList class="form-control" ID="DropDownList1" runat="server">
            <asp:ListItem>Electronics</asp:ListItem>
            <asp:ListItem>Foods</asp:ListItem>
            <asp:ListItem>Clothes</asp:ListItem>
            <asp:ListItem>Others</asp:ListItem>
        </asp:DropDownList>
  </div>

      <div class="form-group">
  <label for="exampleInputEmail1">Product Price</label>
    <asp:TextBox class="form-control" ID="TextBox2"  runat="server" placeholder="Enter Product Price"></asp:TextBox>
</div>

      <div class="form-group">
  <label for="exampleInputEmail1">Product Pic</label>
          <asp:FileUpload class="form-control" ID="FileUpload1" runat="server" />
</div>

        <asp:Button class="btn btn-info" ID="Button1" runat="server" Text="ADD" OnClick="Button1_Click" />
        </div>


</asp:Content>
