<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ForgetPassword.aspx.cs" Inherits="ForgetPassword" %>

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

    <!-- Temporary password popup -->
    <style>
        .temp-overlay { position: fixed; top: 0; right: 0; bottom: 0; left: 0; z-index: 100000; background: rgba(0, 0, 0, .5); padding: 20px; }
        .temp-popup { background: #fff; border-radius: 12px; max-width: 440px; margin: 0 auto; padding: 24px; box-shadow: 0 10px 30px rgba(0, 0, 0, .3); }
        .temp-popup h3 { font-size: 20px; font-weight: 700; color: #14133b; margin: 0 0 6px; }
        .temp-popup p { font-size: 14px; line-height: 1.5; color: #555; margin: 0 0 14px; }
        .temp-row { display: flex; gap: 8px; margin-bottom: 14px; }
        .temp-row input { flex: 1; min-width: 0; height: 46px; border: 1px solid #dfe4ec; border-radius: 6px; text-align: center; font-size: 20px; font-weight: 700; letter-spacing: 2px; color: #14133b; }
        .temp-row button { min-width: 100px; }
    </style>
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
                            <h2 class="fxt-page-title">Forgot Password</h2>
                            <p class="fxt-description">Enter your User ID and registered email.</p>
                            <div class="form-group">
                                <asp:Label runat="server" AssociatedControlID="txtuserid" CssClass="fxt-label" Text="User ID"></asp:Label>
                                <asp:TextBox runat="server" ID="txtuserid" MaxLength="50" CssClass="form-control" placeholder="Enter your user id"></asp:TextBox>
                            </div>
                            <div class="form-group">
                                <asp:Label runat="server" AssociatedControlID="txtemail" CssClass="fxt-label" Text="Email"></asp:Label>
                                <asp:TextBox runat="server" ID="txtemail" MaxLength="100" CssClass="form-control" placeholder="Enter your registered email"></asp:TextBox>
                            </div>
                            <div class="form-group mb-3">
                                <asp:Button runat="server" ID="btnsubmit" Text="Get Temporary Password" CssClass="btn w-100 btn-outline-danger" OnClick="btnsubmit_Click" />
                            </div>
                            <div class="form-group">
                                <a href="Default.aspx" class="fxt-switcher-text">Back to Log In</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Temporary password popup -->
        <asp:Panel runat="server" ID="pnltemp" Visible="false" EnableViewState="false" CssClass="temp-overlay">
            <div class="temp-popup" role="dialog" aria-modal="true" aria-labelledby="temptitle">
                <h3 id="temptitle">Your Temporary Password</h3>
                <p>Copy it and paste it on the next page. It works for 10 minutes.</p>
                <div class="temp-row">
                    <asp:TextBox runat="server" ID="txttemp" ReadOnly="true" EnableViewState="false" aria-label="Temporary password"></asp:TextBox>
                    <button type="button" id="btncopy" class="btn btn-danger">Copy</button>
                </div>
                <a href="ResetPassword.aspx" class="btn w-100 btn-outline-danger">Next</a>
            </div>
            <script>
                (function () {
                    var box = document.getElementById("<%=txttemp.ClientID %>");
                    var btn = document.getElementById("btncopy");
                    function done(ok) { btn.textContent = ok ? "Copied!" : "Press Ctrl+C"; }
                    function oldCopy() {   // for http:// sites, where the newer way is blocked
                        box.focus();
                        box.select();
                        box.setSelectionRange(0, box.value.length);
                        var ok = false;
                        try { ok = document.execCommand("copy"); } catch (e) { }
                        done(ok);
                    }
                    btn.addEventListener("click", function () {
                        if (navigator.clipboard && window.isSecureContext) {
                            navigator.clipboard.writeText(box.value).then(function () { done(true); }, oldCopy);
                        } else {
                            oldCopy();
                        }
                    });
                    box.addEventListener("click", function () { box.select(); });
                    btn.focus();
                })();
            </script>
        </asp:Panel>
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
