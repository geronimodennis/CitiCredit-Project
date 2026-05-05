<%@ Page Title="Registration" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    CodeBehind="Register.aspx.cs" Inherits="CitiCredit.Account.Register" %>

<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
     <link href="../Styles/register.css" rel="stylesheet" type="text/css" />
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
<div id="content">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>    
    <asp:UpdatePanel ID="updError" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <asp:Label ID="lblErrorMessage" runat="server" Text="" Font-Bold="True" Font-Size="Medium" Font-Italic="True" EnableViewState="False" ForeColor="#990000">
            </asp:Label>
        </ContentTemplate>
    </asp:UpdatePanel>  
    <br />

    <asp:CreateUserWizard ID="RegisterUser" runat="server" EnableViewState="false" OnCreatingUser="RegisterUser_CreatingUser" OnCreatedUser="RegisterUser_CreatedUser">
        <LayoutTemplate>
            <asp:PlaceHolder ID="wizardStepPlaceholder" runat="server"></asp:PlaceHolder>
            <asp:PlaceHolder ID="navigationPlaceholder" runat="server"></asp:PlaceHolder>
        </LayoutTemplate>
        <WizardSteps>
            <asp:CreateUserWizardStep ID="RegisterUserWizardStep" runat="server">
                <ContentTemplate>
                    <h2 style="width:900px; margin:0px auto; text-align:center;">
                        Create a New Account
                    </h2>
                    <p style="width:900px; margin:0px auto; text-align:center;">
                       (Passwords are required to be a minimum of <%= Membership.MinRequiredPasswordLength %> characters long including one number and one symbol).
                    </p>                  
                    <span class="failureNotification">
                        <asp:Literal ID="ErrorMessage" runat="server"></asp:Literal>
                    </span>
                    <asp:ValidationSummary ID="RegisterUserValidationSummary" runat="server" CssClass="failureNotification" 
                         ValidationGroup="RegisterUserValidationGroup"/>
                    <br />
                    <fieldset class="titleFieldset">
                        <legend>Personal Information</legend>
                        <div style="width:100%; float:left;">
                            <div style="width:25%; float:left;">
                                First Name:<span class="red">*</span><br />
                                <asp:TextBox ID="txtFirstName" runat="server" CssClass="txtBackGround"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdtxtFirstName" runat="server" ControlToValidate="txtFirstName" 
                                     CssClass="failureNotification" ErrorMessage="First name is required." ToolTip="First name is required." 
                                     ValidationGroup="RegisterUserValidationGroup">*</asp:RequiredFieldValidator>                                     
                            </div>                                
                            <div style="width:25%; float:left;">
                                Last Name:<span class="red">*</span><br />
                                <asp:TextBox ID="txtLastName" runat="server" CssClass="txtBackGround"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdtxtLastName" runat="server" ControlToValidate="txtLastName" 
                                     CssClass="failureNotification" ErrorMessage="Last name is required." ToolTip="Last name is required." 
                                     ValidationGroup="RegisterUserValidationGroup">*</asp:RequiredFieldValidator>                
                            </div>                                
                            <div style="width:25%; float:left;">
                                Phone:<span class="red">*</span><br />
                                <asp:TextBox ID="txtPhone" runat="server" CssClass="txtBackGround"></asp:TextBox>
                                <asp:RegularExpressionValidator id="rqdtxtPhone" runat="server" ControlToValidate="txtPhone" 
                                    CssClass="failureNotification" ErrorMessage="Please enter a default 10 digit contact number (e.g. 111-111-1111)." ToolTip="Please enter a default 10 digit contact number (e.g. 111-111-1111)." 
                                    ValidationGroup="RegisterUserValidationGroup" ValidationExpression="((\(\d{3}\) ?)|(\d{3}-))?\d{3}-\d{4}">*</asp:RegularExpressionValidator>
                                <br />(e.g. 111-111-1111)
                            </div>                               
                            <div style="width:25%; float:left;">
                                Ext:<br /><asp:TextBox ID="txtExt" runat="server"></asp:TextBox>
                            </div>
                        </div>  
                        <div class="titleFieldset">
                            <div style="width:25%; float:left;">
                                Street Address:<span class="red">*</span><br />
                                <asp:TextBox ID="txtStreet" runat="server" CssClass="txtBackGround"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdtxtStreet" runat="server" ControlToValidate="txtStreet" 
                                     CssClass="failureNotification" ErrorMessage="Street address is required." ToolTip="Street address is required." 
                                     ValidationGroup="RegisterUserValidationGroup">*</asp:RequiredFieldValidator>              
                            </div>                                
                            <div style="width:25%; float:left;">
                                City:<span class="red">*</span><br />
                                <asp:TextBox ID="txtCity" runat="server" CssClass="txtBackGround"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdtxtCity" runat="server" ControlToValidate="txtCity" 
                                    CssClass="failureNotification" ErrorMessage="City is required." ToolTip="City is required." 
                                    ValidationGroup="RegisterUserValidationGroup">*</asp:RequiredFieldValidator>          
                            </div>                                
                            <div style="width:25%; float:left;">
                                State:<span class="red">*</span><br />
                                <asp:TextBox ID="txtState" runat="server" CssClass="txtBackGround"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdtxtState" runat="server" ControlToValidate="txtState" 
                                    CssClass="failureNotification" ErrorMessage="State is required." ToolTip="State is required." 
                                    ValidationGroup="RegisterUserValidationGroup">*</asp:RequiredFieldValidator>       
                            </div>                               
                            <div style="width:25%; float:left;">
                                Zip Code:<span class="red">*</span><br />
                                <asp:TextBox ID="txtZipCode" runat="server" CssClass="txtBackGround"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdtxtZipCode" runat="server" ControlToValidate="txtZipCode" 
                                    CssClass="failureNotification" ErrorMessage="Zip code is required." ToolTip="Zip code is required." 
                                    ValidationGroup="RegisterUserValidationGroup">*</asp:RequiredFieldValidator>       
                            </div>
                        </div>                                                
                    </fieldset>
                    <br />
                    <fieldset class="titleFieldset">
                        <legend>Account Information</legend>
                        <div style="width:100%; float:left;">
                            <div style="width:25%; float:left;">
                                Username:<span class="red">*</span><br />
                                <asp:TextBox ID="UserName" runat="server" CssClass="txtBackGround"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdUserName" runat="server" ControlToValidate="UserName" 
                                    CssClass="failureNotification" ErrorMessage="User name is required." ToolTip="User name is required." 
                                    ValidationGroup="RegisterUserValidationGroup">*</asp:RequiredFieldValidator>       
                            </div>                                
                            <div style="width:25%; float:left;">
                                Email Address:<span class="red">*</span><br />
                                <asp:TextBox ID="EMail" runat="server" CssClass="txtBackGround"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdEMail" runat="server" ControlToValidate="EMail" 
                                    CssClass="failureNotification" ErrorMessage="User name is required." ToolTip="User name is required." 
                                    ValidationGroup="RegisterUserValidationGroup">*</asp:RequiredFieldValidator>       
                            </div>                                
                            <div style="width:25%; float:left;">
                                Password:<span class="red">*</span><br />
                                <asp:TextBox ID="Password" runat="server" CssClass="txtBackGround" TextMode="Password"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdPassword" runat="server" ControlToValidate="Password" 
                                    CssClass="failureNotification" ErrorMessage="Password is required." ToolTip="Password is required." 
                                    ValidationGroup="RegisterUserValidationGroup">*</asp:RequiredFieldValidator>   
                            </div>                               
                            <div style="width:25%; float:left;">
                                Confirm Password:<span class="red">*</span><br />
                                <asp:TextBox ID="ConfirmPassword" runat="server" CssClass="txtBackGround" TextMode="Password"></asp:TextBox>
                            </div>
                        </div>                                      
                    </fieldset>
                    <br />
                    <fieldset class="titleFieldset">
                        <legend>Billing Information</legend>
                        <div style="width:100%; float:left;">
                            <div style="width:40%; float:left;">
                                Credit Card Acct#:<span class="red">*</span><br />
                                <asp:TextBox ID="txtCreditCardAcct" runat="server" CssClass="txtBackGround" Columns="40"></asp:TextBox>                                
                                <asp:RequiredFieldValidator ID="rqdtxtCreditCardAcct" runat="server" ControlToValidate="txtCreditCardAcct" 
                                    CssClass="failureNotification" ErrorMessage="Credit card account no. is required." ToolTip="Credit card account no. is required." 
                                    ValidationGroup="RegisterUserValidationGroup">*</asp:RequiredFieldValidator>
                                <br />16 digits beginning with the number 4 or 5   
                            </div>                                
                            <div style="width:30%; float:left;">
                                Expiry Date:<span class="red">*</span><br />
                                <asp:TextBox ID="txtExpDate" runat="server" CssClass="txtBackGround"></asp:TextBox>                               
                                <asp:RequiredFieldValidator ID="rqdtxtExpDate" runat="server" ControlToValidate="txtExpDate" 
                                    CssClass="failureNotification" ErrorMessage="Expiry date is required." ToolTip="Expiry date is required." 
                                    ValidationGroup="RegisterUserValidationGroup">*</asp:RequiredFieldValidator>
                                <br />No dash, slash or space <br />(mmyy)   
                            </div>                                
                            <div style="width:30%; float:left;">
                                CW:<span class="red">*</span><br />
                                <asp:TextBox ID="txtCW" runat="server" CssClass="txtBackGround"></asp:TextBox>                                
                                <asp:RequiredFieldValidator ID="rqdtxtCW" runat="server" ControlToValidate="txtCW" 
                                    CssClass="failureNotification" ErrorMessage="CW is required." ToolTip="CW is required." 
                                    ValidationGroup="RegisterUserValidationGroup">*</asp:RequiredFieldValidator> 
                                <br />3 digits on back of card  
                            </div>                      
                        </div>  
                            <div style="width:100%; float:left;">
                            <div style="width:40%; float:left;">
                                Billing Address:<span class="red">*</span><br />
                                <asp:TextBox ID="txtBillingAddress" runat="server" CssClass="txtBackGround"></asp:TextBox>                                
                                <asp:RequiredFieldValidator ID="rqdtxtBillingAddress" runat="server" ControlToValidate="txtBillingAddress" 
                                    CssClass="failureNotification" ErrorMessage="Billing address is required." ToolTip="Billing address is required." 
                                    ValidationGroup="RegisterUserValidationGroup">*</asp:RequiredFieldValidator>
                                <br />Street Address or PO Box    
                            </div>                                
                            <div style="width:20%; float:left;">
                                <br /><asp:TextBox ID="txtBillingCity" runat="server"></asp:TextBox><br />City
                            </div>                                
                            <div style="width:20%; float:left;">
                                <br /><asp:TextBox ID="txtBillingState" runat="server"></asp:TextBox><br />State
                            </div>
                            <div style="width:20%; float:left;">
                                <br /><asp:TextBox ID="txtBillingZipCode" runat="server"></asp:TextBox><br />Zip Code
                            </div>                                            
                        </div>                                                
                    </fieldset>
                    <br />
                    <fieldset class="titleFieldset">
                        <legend>Terms of Service</legend>
                        <asp:TextBox ID="txtTerms" runat="server" Text="Put wordings here ---" TextMode="MultiLine" EnableViewState="False" Columns="100" ReadOnly="True"></asp:TextBox>
                    </fieldset>
                    <br />                    
                    <p class="submitButton">
                        <asp:ImageButton ID="CreateUserButton" runat="server" CommandName="MoveNext" ImageUrl="~/viewview/Images/employmentsignupbar.jpg" 
                            ValidationGroup="RegisterUserValidationGroup" AlternateText="Sign Up" Height="50" Width="200" ToolTip="Click to sign up." />
                    </p>                    
                </ContentTemplate>
                <CustomNavigationTemplate>
                </CustomNavigationTemplate>
            </asp:CreateUserWizardStep>
        </WizardSteps>
    </asp:CreateUserWizard>

</div>
</asp:Content>
