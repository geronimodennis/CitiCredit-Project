<%@ Page Language="C#" EnableEventValidation ="false" AutoEventWireup="true" CodeBehind="ManageApplicantAccount.aspx.cs" Inherits="CitiCredit.view.Agent.Manage.ManageApplicantAccount" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .creatinSMAccoun
        {
            background-color: #FFFF99;
        }
        html {x
	        height: 100%;
        }
        body {
	        margin: 0;
	        padding: 0;
	        height: 100%;
        }
        .content 
        {
            border:0px;
            position:fixed;
	        background: #EEE;
	        border-left: 1px solid #000;
	        border-right: 1px solid #000;
	        padding: 0 20px 0 20px;
	        margin: auto;
	        font: 1.5em arial, verdana, sans-serif;
	        width: 960px;
	        height: 100%;
        }
    </style>
    <script type="text/ecmascript">
        function getContentFromIframe(iFrameName) {
            var myIFrame = document.getElementById(iFrameName);
            alert("start");
            var i = 0;
            for (i = 0; i < 10; i++) {
                alert("start1" + content);
                var content = myIFrame.contentWindow.document.getElementById[i].toLocaleString;   //.body.innerHTML;
                //alert("content: " + content);
            }
            //content = "The inside of my frame has now changed";
            //myIFrame.contentWindcontentcontentcontentow.document.body.innerHTML = content;
        }

        function onSelectButton(url) {
            //var str = document.getElementById("TextBox1").value;
            //alert(url);

            var H = (0.8*screen.height);
            var W = (0.8*screen.width);

            var Y = (screen.height / 2) - (H / 2);
            var X = (screen.width / 2) - (W / 2);
            var myWin = window.open(url, "Register Applicant", 'height=' + H + ',width=' + W + ',top=' + Y + ',left=' + X + ',location=no,directories=no,status=no,menubar=no');
            myWin.focus();
            return false;
        }

    </script>
</head>
<body >
    <form id="form1" runat="server">
    <div>
        <asp:GridView ID="grdApplicant" runat="server" 
            onrowcommand="grdApplicant_RowCommand1" >
            <Columns>
                <asp:CommandField ButtonType="Button" ShowSelectButton="True" 
                    SelectText="Create SM Account" />
                <asp:ButtonField ButtonType="Button"
                    CommandName="tagascreated" Text="Tag As Created"  />
            </Columns>
        </asp:GridView>
    </div>
    </form>
</body>
</html>
