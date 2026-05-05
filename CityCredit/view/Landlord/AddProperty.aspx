<%@ Page Title="Add Property" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="AddProperty.aspx.cs" Inherits="CitiCredit.Landlord.AddProperty" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link href="../Styles/landlord.css" rel="stylesheet" type="text/css" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>    
    <asp:UpdatePanel ID="updError" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <asp:Label ID="lblErrorMessage" runat="server" Text="" Font-Bold="True" Font-Size="Medium" Font-Italic="True" EnableViewState="False" ForeColor="#990000">
            </asp:Label>
        </ContentTemplate>
    </asp:UpdatePanel>   

    <div class="wholePortion">        
        <div class="leftPortion">
            <div id="menu2">
                <ul>
                    <!-- CSS Tabs -->
                    <li><asp:HyperLink ID="lnkAddProperty" runat="server" NavigateUrl="/Landlord/AddProperty.aspx">Add Property</asp:HyperLink></li>
                    <li><asp:HyperLink ID="lnkOrderCreditReportIndividual" runat="server" NavigateUrl="~/view/Landlord/OrderCreditReport.aspx">Order Credit Report (Individual)</asp:HyperLink></li>
                    <li><asp:HyperLink ID="lnkOrderCreditReportGroup" runat="server" NavigateUrl="~/view/Landlord/OrderCreditReportGroup.aspx">Order Credit Report (Group)</asp:HyperLink></li>
                    <li><asp:HyperLink ID="lnkEditOrder" runat="server" NavigateUrl="~/view/Landlord/EditOrder.aspx">Edit Order</asp:HyperLink></li>
                    <li><asp:HyperLink ID="lnkEditProperty" runat="server" NavigateUrl="~/view/Landlord/EditProperty.aspx">Edit Property</asp:HyperLink></li>
                    <li><asp:HyperLink ID="lnkEditProfile" runat="server" NavigateUrl="~/view/Landlord/EditProfile.aspx">Edit Profile</asp:HyperLink></li>
                </ul>
           </div>
        </div>
        <div class="rightPortion">
            <h1 style="color:Green; font-size:Large; text-align:center;">Add Property</h1>
            <span class="failureNotification">
                <asp:Literal ID="ErrorMessage" runat="server"></asp:Literal>
            </span>
            <asp:ValidationSummary ID="RegisterUserValidationSummary" runat="server" CssClass="failureNotification" 
                ValidationGroup="RegisterUserValidationGroup"/>
            <asp:SqlDataSource ID="sqlAddProperty" runat="server" 
                ConnectionString="<%$ ConnectionStrings:mainconnection %>"               
                InsertCommand="INSERT INTO Property 
                                 (PropertyName, PhoneNo, Ext, StreetAddress, City, State, ZipCode, Date, Answer1A, Answer1B, Answer1C,
                                 Answer2A, Answer2B, Answer2C, Answer3A, Answer3B, Answer3C, Answer4A, Answer4B, Answer4C, Answer5A, Answer5B, Answer5C, isActive, UserId)
                               VALUES(@PropertyName, @PhoneNo, @Ext, @StreetAddress, @City, @State, @ZipCode, GETDATE(), @Answer1A, @Answer1B, @Answer1C,
                                 @Answer2A, @Answer2B, @Answer2C, @Answer3A, @Answer3B, @Answer3C, @Answer4A, @Answer4B, @Answer4C, @Answer5A, @Answer5B, @Answer5C, 1, @UserId);
                                 SELECT @PropertyId = SCOPE_IDENTITY()" 
                oninserted="sqlAddProperty_Inserted" 
                >
                <InsertParameters>
                    <asp:Parameter Name="PropertyId" Direction="Output" Type="Int32" />
                </InsertParameters>
            </asp:SqlDataSource>            
            <asp:FormView ID="fmvAddProperty" runat="server" DefaultMode="Insert" 
                EnableViewState="False" DataSourceID="sqlAddProperty"                               
                oniteminserted="fmvAddProperty_ItemInserted" 
                oniteminserting="fmvAddProperty_ItemInserting" 
                onpageindexchanging="fmvAddProperty_PageIndexChanging">
                <InsertItemTemplate>
                <fieldset>
                <legend>Property Information</legend>
                    <div style="width:100%; float:left;">
                        <div style="width:40%; float:left;">
                            Property Name:<span class="red">*</span><br />
                            <asp:TextBox ID="txtPropertyName" runat="server" Columns="40" Text='<%# Bind("PropertyName") %>'></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rqdPropertyName" runat="server" ControlToValidate="txtPropertyName" 
                                CssClass="failureNotification" ErrorMessage="Property name is required." ToolTip="Property name is required."
                                 ValidationGroup="RegisterUserValidationGroup">*
                            </asp:RequiredFieldValidator>  
                        </div>
                        <div style="width:30%; float:left;">
                            Phone:<span class="red">*</span><br />
                            <asp:TextBox ID="txtPhoneNo1" runat="server" MaxLength="3" Columns="3"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rqdtxtPhoneNo1" runat="server" ControlToValidate="txtPhoneNo1" 
                                CssClass="failureNotification" ErrorMessage="1st 3 Digits of Phone number is required." ToolTip="1st 3 Digits of Phone number is required."
                                 ValidationGroup="RegisterUserValidationGroup" Display="None">
                            </asp:RequiredFieldValidator>- 
                            <asp:TextBox ID="txtPhoneNo2" runat="server" MaxLength="3" Columns="3"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rqdtxtPhoneNo2" runat="server" ControlToValidate="txtPhoneNo2" 
                                CssClass="failureNotification" ErrorMessage="Next 3 Digits of Phone number is required." ToolTip="Next 3 Digits of Phone number is required."
                                 ValidationGroup="RegisterUserValidationGroup" Display="None">
                            </asp:RequiredFieldValidator>- 
                            <asp:TextBox ID="txtPhoneNo3" runat="server" MaxLength="4" Columns="4"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rqdtxtPhoneNo3" runat="server" ControlToValidate="txtPhoneNo3" 
                                CssClass="failureNotification" ErrorMessage="Last 4 Digits of Phone number is required." ToolTip="Last 4 Digits of Phone number is required."
                                 ValidationGroup="RegisterUserValidationGroup" Display="None">
                            </asp:RequiredFieldValidator> 
                            <br />(e.g. xxx-xxx-xxxx)                   
                        </div>
                        <div style="width:5%; float:left;">
                            Ext:<br />
                            <asp:TextBox ID="txtExt" runat="server" Columns="4" Text='<%# Bind("Ext") %>'></asp:TextBox>
                        </div>
                    </div>
                    <div style="width:100%; float:left;">
                        <div style="width:40%; float:left;">
                            Address:<span class="red">*</span><br />
                            <asp:TextBox ID="txtAddress" runat="server" Columns="40" Text='<%# Bind("StreetAddress") %>'></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rqdAddress" runat="server" ControlToValidate="txtAddress" 
                                CssClass="failureNotification" ErrorMessage="Address is required." ToolTip="Address is required."
                                 ValidationGroup="RegisterUserValidationGroup">*
                            </asp:RequiredFieldValidator>  
                        </div>
                        <div style="width:20%; float:left;">
                            City:<span class="red">*</span><br />
                            <asp:TextBox ID="txtCity" runat="server" Text='<%# Bind("City") %>'></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rqdCity" runat="server" ControlToValidate="txtCity" 
                                CssClass="failureNotification" ErrorMessage="City is required." ToolTip="City is required."
                                 ValidationGroup="RegisterUserValidationGroup" Display="None">
                            </asp:RequiredFieldValidator>  
                        </div>
                        <div style="width:20%; float:left;">
                            State:<span class="red">*</span><br />
                            <asp:TextBox ID="txtState" runat="server" Text='<%# Bind("State") %>'></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rqdState" runat="server" ControlToValidate="txtState" 
                                CssClass="failureNotification" ErrorMessage="State is required." ToolTip="State is required."
                                 ValidationGroup="RegisterUserValidationGroup" Display="None">
                            </asp:RequiredFieldValidator>  
                        </div>
                        <div style="width:5%; float:left;">
                            Zip:<span class="red">*</span><br />
                            <asp:TextBox ID="txtZip" runat="server" Columns="5" Text='<%# Bind("ZipCode") %>'></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rqZip" runat="server" ControlToValidate="txtZip" 
                                CssClass="failureNotification" ErrorMessage="Zip code is required." ToolTip="Zip code is required."
                                 ValidationGroup="RegisterUserValidationGroup" Display="None">
                            </asp:RequiredFieldValidator>  
                        </div>
                    </div>
                    <div style="width:100%; float:left;">
                    </div>                        
                </fieldset>
                <fieldset>
                <legend>Property Details</legend>
                    <div class="question">
                        1. How would you rate this property?
                    </div>
                    <div style="width:100%; float:left;">
                        <div style="width:33%; float:left; background-color:#DAEABE;">
                            <asp:RadioButton ID="radQuestion1A" runat="server" GroupName="Question1" Text="High-end property" EnableViewState="False" Checked='<%# Bind("Answer1A") %>'/>
                        </div>
                        <div style="width:33%; float:left; background-color:#E6F1D4">
                            <asp:RadioButton ID="radQuestion1B" runat="server" GroupName="Question1" Text="Moderate property" EnableViewState="False" Checked='<%# Bind("Answer1B") %>'/>
                        </div>     
                        <div style="width:33%; float:left; background-color:#EEF5E2">
                            <asp:RadioButton ID="radQuestion1C" runat="server" GroupName="Question1" Text="Low-end property" EnableViewState="False" Checked='<%# Bind("Answer1C") %>'/>
                        </div>          
                    </div>
                    <div class="question">
                        2. How much higher do you expect a tenant's income to be versus the proposed rent?
                    </div>
                    <div style="width:100%; float:left; font-size:small;">
                        <div style="width:33%; float:left; background-color:#DAEABE;">
                            <asp:RadioButton ID="radQuestion2A" runat="server" GroupName="Question2" Text="Significantly higher income" EnableViewState="False" Checked='<%# Bind("Answer2A") %>'/>
                        </div>
                        <div style="width:33%; float:left; background-color:#E6F1D4">
                            <asp:RadioButton ID="radQuestion2B" runat="server" GroupName="Question2" Text="Somewhat higher income" EnableViewState="False" Checked='<%# Bind("Answer2B") %>'/>
                        </div>     
                        <div style="width:33%; float:left; background-color:#EEF5E2">
                            <asp:RadioButton ID="radQuestion2C" runat="server" GroupName="Question2" Text="Just above the rent" EnableViewState="False" Checked='<%# Bind("Answer2C") %>'/>
                        </div>     
                    </div>
                    <div class="question">
                        3. How much income do you expect potential tenants to make in the area where this property is located?
                    </div>
                    <div style="width:100%; float:left;">
                        <div style="width:33%; float:left; background-color:#DAEABE;">
                            <asp:RadioButton ID="radQuestion3A" runat="server" GroupName="Question3" Text="Above average income" EnableViewState="False" Checked='<%# Bind("Answer3A") %>'/>
                        </div>
                        <div style="width:33%; float:left; background-color:#E6F1D4">
                            <asp:RadioButton ID="radQuestion3B" runat="server" GroupName="Question3" Text="Average income" EnableViewState="False" Checked='<%# Bind("Answer3B") %>'/>
                        </div>     
                        <div style="width:33%; float:left; background-color:#EEF5E2">
                            <asp:RadioButton ID="radQuestion3C" runat="server" GroupName="Question3" Text="Below average income" EnableViewState="False" Checked='<%# Bind("Answer3C") %>'/>
                        </div>     
                    </div>
                    <div class="question">
                        4. How does your proposed rent compare against similar properties in the area?
                    </div>
                    <div style="width:100%; float:left;">
                        <div style="width:33%; float:left; background-color:#DAEABE;">
                            <asp:RadioButton ID="radQuestion4AC" runat="server" GroupName="Question4" Text="Above average rent" EnableViewState="False" Checked='<%# Bind("Answer4A") %>'/>
                        </div>
                        <div style="width:33%; float:left; background-color:#E6F1D4">
                            <asp:RadioButton ID="radQuestion4B" runat="server" GroupName="Question4" Text="Average rent" EnableViewState="False" Checked='<%# Bind("Answer4B") %>'/>
                        </div>     
                        <div style="width:33%; float:left; background-color:#EEF5E2">
                            <asp:RadioButton ID="radQuestion4C" runat="server" GroupName="Question4" Text="Below average rent" EnableViewState="False" Checked='<%# Bind("Answer4C") %>'/>
                        </div>     
                    </div>
                    <div class="question">
                        5. Do you expect many people to apply for this property?
                    </div>
                    <div style="width:100%; float:left;">
                        <div style="width:33%; float:left; background-color:#DAEABE;">
                            <asp:RadioButton ID="radQuestion5A" runat="server" GroupName="Question5" Text="I expect many applicants" EnableViewState="False" Checked='<%# Bind("Answer5A") %>'/>
                        </div>
                        <div style="width:33%; float:left; background-color:#E6F1D4">
                            <asp:RadioButton ID="radQuestion5B" runat="server" GroupName="Question5" Text="I expect a steady number" EnableViewState="False" Checked='<%# Bind("Answer5B") %>'/>
                        </div>     
                        <div style="width:33%; float:left; background-color:#EEF5E2">
                            <asp:RadioButton ID="radQuestion5C" runat="server" GroupName="Question5" Text="I expect a few applicants" EnableViewState="False" Checked='<%# Bind("Answer5C") %>'/>
                        </div>     
                    </div>
                </fieldset>                        
                    <div style="width:100%; float:left; text-align:center">
                        <asp:Button id="InsertButton" text=" Save " commandname="Insert" runat="server" EnableViewState="False" CssClass="button" />&nbsp;&nbsp;&nbsp;
                        <asp:Button id="CancelButton" text="Cancel" commandname="Cancel" runat="server" EnableViewState="False" CssClass="button" />
                    </div>
                </InsertItemTemplate>   
            </asp:FormView>                    
        </div>
   </div>
   <br />
   <br />
   <br />
</asp:Content>
