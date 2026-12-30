<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ResetPassword.aspx.cs" Inherits="ResetPassword" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>CGMS</title>
    <meta http-equiv="x-ua-compatible" content="ie=edge" />
    <meta name="description" content="" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <!-- Favicon -->
    <link rel="shortcut icon" type="image/x-icon" href="img/c2.png" />
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="design/css/bootstrap.min.css" />
    <!-- Fontawesome CSS -->
    <link rel="stylesheet" href="design/css/fontawesome-all.min.css" />
    <!-- Flaticon CSS -->
    <link rel="stylesheet" href="design/font/flaticon.css" />
    <!-- Google Web Fonts -->
    <link href="design/css.css?family=Roboto:300,400,500,700&display=swap" rel="stylesheet" />
    <!-- Custom CSS -->
    <link rel="stylesheet" href="design/style.css" />

</head>
<body>
    <form id="form1" runat="server">
        <div id="preloader" class="preloader">
            <div class='inner'>
                <div class='line1'></div>
                <div class='line2'></div>
                <div class='line3'></div>
            </div>
        </div>
        <section class="fxt-template-animation fxt-template-layout33">
            <div class="fxt-content-wrap">
                <div class="fxt-heading-content">
                    <div class="fxt-inner-wrap fxt-transformX-R-50 fxt-transition-delay-3">
                        <div class="fxt-transformX-R-50 fxt-transition-delay-10">
                            <a href="#" class="fxt-logo">
                                <img src="design/img/c2.png" alt="Logo"/></a>
                        </div>
                        <div class="fxt-transformX-R-50 fxt-transition-delay-10">
                            <div class="fxt-middle-content">
                                <div class="fxt-sub-title">Welcome to</div>
                                <h1 class="fxt-main-title">Grievance Management System</h1>
                                <p class="fxt-description">Your Problems needs a solution.</p>
                            </div>
                        </div>
                        
                    </div>
                </div>
                <div class="fxt-form-content">
                    <div class="fxt-main-form">
                        <div class="fxt-inner-wrap fxt-opacity fxt-transition-delay-13">
                            <h2 class="fxt-page-title">Reset Password</h2>
                            <p class="fxt-description">Enter the temporary password, then choose a new password.</p>
                            <div class="form-group">
                                <asp:Label runat="server" AssociatedControlID="txttemp" CssClass="fxt-label" Text="Temporary Password"></asp:Label>
                                <asp:TextBox runat="server" ID="txttemp" MaxLength="8" autocomplete="off" CssClass="form-control" placeholder="Enter temporary password"></asp:TextBox>
                            </div>
                            <div class="form-group">
                                <asp:Label runat="server" AssociatedControlID="txtnewpassword" CssClass="fxt-label" Text="New Password"></asp:Label>
                                <asp:TextBox runat="server" ID="txtnewpassword" TextMode="Password" MaxLength="50" autocomplete="new-password" ValidateRequestMode="Disabled" CssClass="form-control" placeholder="At least 8 characters"></asp:TextBox>
                            </div>
                            <div class="form-group">
                                <asp:Label runat="server" AssociatedControlID="txtconfirmpassword" CssClass="fxt-label" Text="Confirm Password"></asp:Label>
                                <asp:TextBox runat="server" ID="txtconfirmpassword" TextMode="Password" MaxLength="50" autocomplete="new-password" ValidateRequestMode="Disabled" CssClass="form-control" placeholder="Enter new password again"></asp:TextBox>
                            </div>
                            <div class="form-group mb-3">
                                <asp:Button runat="server" ID="btnsave" Text="Change Password" CssClass="btn w-100 btn-outline-danger" OnClick="btnsave_Click" />
                            </div>
                            <div class="form-group">
                                <a href="Default.aspx" class="fxt-switcher-text">Back to Log In</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </form>

    <!-- jquery-->
    <script src="design/js/jquery.min.js"></script>
    <!-- Bootstrap js -->
    <script src="design/js/bootstrap.min.js"></script>
    <!-- Imagesloaded js -->
    <script src="design/js/imagesloaded.pkgd.min.js"></script>
    <!-- Validator js -->
    <script src="design/js/validator.min.js"></script>
    <!-- Custom Js -->
    <script src="design/js/main.js"></script>
</body>
</html>
