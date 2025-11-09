<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="ECommerce_App.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.4.1/dist/css/bootstrap.min.css" integrity="sha384-Vkoo8x4CGsO3+Hhxv8T/Q5PaXtkKtu6ug5TOeNV6gBiFeWPGFN9MuhOf23Q9Ifjh" crossorigin="anonymous"/>
    <script src="https://code.jquery.com/jquery-3.4.1.slim.min.js" integrity="sha384-J6qa4849blE2+poT4WnyKhv5vZF5SrPo0iEjwBvKU7imGFAV0wwj1yYfoRSJoZ+n" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.0/dist/umd/popper.min.js" integrity="sha384-Q6E9RHvbIyZFJoft+2mJbHaEWldlvI9IOYy5n3zV9zzTtmI3UksdQRVvoxMfooAo" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.4.1/dist/js/bootstrap.min.js" integrity="sha384-wfSDF2E50Y2D1uUdj0O3uMBJnjuUD4Ih7YwaYd1iqfktj0Uod8GCExl3Og8ifwB6" crossorigin="anonymous"></script>
</head>
<body>
    <form id="form1" runat="server">
        <div style="padding:20px;border:5px solid green;width:25%;position:absolute;left:40%">
  <div class="form-group">
    <label for="exampleInputEmail1">Email address</label>
      <asp:TextBox class="form-control" ID="TextBox1" runat="server" placeholder="Enter Email ID"></asp:TextBox>
  </div>

  <div class="form-group">
    <label for="exampleInputEmail1">Password</label>
      <asp:TextBox class="form-control" ID="TextBox2" runat="server" placeholder="Enter Password" TextMode="Password"></asp:TextBox>
  </div>

            <asp:Button ID="Button1" runat="server" class="btn btn-success" style="width:100%" Text="Login" OnClick="Button1_Click" /><br />
            <a href="#" data-toggle="modal" data-target="#exampleModal" style ="background:none;color:green;border:none;position:relative;left:100px;top:10px;text-decoration:underline;outline:none">Create New Account </a>

        </div>


<!-- Modal -->
<div class="modal fade" id="exampleModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="exampleModalLabel">Sign Up Page</h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>

      <div class="modal-body">

       <div>
<div class="form-group">
  <label for="exampleInputEmail1">Username</label>
    <asp:TextBox class="form-control" ID="TextBox3" runat="server" placeholder="Enter Username"></asp:TextBox>
</div>

<div class="form-group">
  <label for="exampleInputEmail1">Email ID</label>
    <asp:TextBox class="form-control" ID="TextBox4" runat="server" placeholder="Enter Email ID"></asp:TextBox>
</div>

           <div class="form-group">
              <label for="exampleInputEmail1">Password</label>
              <asp:TextBox class="form-control" ID="TextBox5" runat="server" placeholder="Enter Password" TextMode="Password"></asp:TextBox>
           </div>

           <div class="form-group">
             <label for="exampleInputEmail1">Profile</label>
               <asp:FileUpload class="form-control" ID="FileUpload1" runat="server" />
           </div>

          <asp:Button ID="Button2" runat="server" class="btn btn-success" style="width:100%" Text="Sign Up" OnClick="Button2_Click" /><br />

      </div>


      </div>

    </div>
  </div>
    </div>
    </form>
</body>
</html>
