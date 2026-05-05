<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    CodeBehind="Default.aspx.cs" Inherits="CitiCredit._Default" %>

<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
    <link href="view/Styles/landlord.css" rel="stylesheet" type="text/css" />
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">   
   <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>    
    <asp:UpdatePanel ID="updError" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <asp:Label ID="lblErrorMessage" runat="server" Text="" Font-Bold="True" Font-Size="Medium" Font-Italic="True" EnableViewState="False" ForeColor="#990000">
            </asp:Label>
        </ContentTemplate>
    </asp:UpdatePanel>  
    <br />
    <div class="wholePortion">
        <div class="leftPortion">
            <div id="menu2">
                <ul>
                    <!-- CSS Tabs -->
                    <li><asp:HyperLink ID="lnkAddProperty" runat="server" NavigateUrl="~/view/Landlord/AddProperty.aspx">Add Property</asp:HyperLink></li>
                    <li><asp:HyperLink ID="lnkOrderCreditReportIndividual" runat="server" NavigateUrl="~/view/Landlord/OrderCreditReport.aspx">Order Credit Report (Individual)</asp:HyperLink></li>
                    <li><asp:HyperLink ID="lnkOrderCreditReportGroup" runat="server" NavigateUrl="~/view/Landlord/OrderCreditReportGroup.aspx">Order Credit Report (Group)</asp:HyperLink></li>
                    <li><asp:HyperLink ID="lnkEditOrder" runat="server" NavigateUrl="~/view/Landlord/EditOrder.aspx">Edit Order</asp:HyperLink></li>
                    <li><asp:HyperLink ID="lnkEditProperty" runat="server" NavigateUrl="~/view/Landlord/EditProperty.aspx">Edit Property</asp:HyperLink></li>
                    <li><asp:HyperLink ID="lnkEditProfile" runat="server" NavigateUrl="~/view/Landlord/EditProfile.aspx">Edit Profile</asp:HyperLink></li>
                </ul>
           </div>
        </div>
        <div class="rightPortion">                 
            <h1> Put Product Information For Landlord in this space ---</h1>
            <h2>--- With Images and Animation Effects ---</h2>
            <h4>Use username mar and password mariano1! to log in.</h4>
            <br />
            <ul id="portfolio">
                <li>
                    <a href="http://www.citicredit.net/"> <img src="view/images/image1.jpg" style="border:0 none;" height="300px" width="700px" alt="1st Pic" /> </a> 
                </li> 
                <li>
                    <a href="http://www.citicredittest.somee.com/"> <img src="view/images/image2.jpg" style="border:0 none;" height="300px" width="700px" alt="2nd Pic" /> </a> 
                </li>
                <li>
                    <a href="http://www.credasys.com/"> <img src="view/images/image3.jpg" style="border:0 none;" height="300px" width="700px" alt="3rd Pic" /> </a> 
                </li>
                <li>
                    <a href="http://www.citicredittest.somee.com/"> <img src="view/images/image4.jpg" style="border:0 none;" height="300px" width="700px" alt="4th Pic" /> </a> 
                </li>
            </ul>  
        </div>   
   </div>
</asp:Content>


















































































