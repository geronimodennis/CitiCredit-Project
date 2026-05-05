<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="ApplicationTenant.ascx.cs" Inherits="testWSDL_smartmove.Controls.ApplicationTenant" Debug="true" %>


<style type="text/css">
    td
    {
        vertical-align: top;
        text-align: left;
    }
    input
    {
        /*border:1px solid blue;*/
    }
    .calendarsetup
    {
        margin-left:10px;
        z-index:1;
    }
    .newShowdTD
    {
        background-color:#FFFFCC;
    }
    </style>

    <script type="text/ecmascript">
        var panetdiv;
        var objCalendar
        function setParent(obj) {
            panetdiv = obj;
        }

        function initobjCalendar(obj) {
            objCalendar = obj;
            alert(objCalendar.id);
        }
        
        function onDateTextFocus(obj) {

            var chld = obj.childNodes;
            for (var i = 0; i < chld.length; i++) {
                if (chld[i].id == "divCelendar") {
                    objCalendar = chld[i];
                }
            }

            objCalendar.style.offsetTop = obj.style.offsetTop;
            objCalendar.style.offsetLeft = obj.style.offsetLeft + 10;
            objCalendar.style.visibility = "visible";


        }

        function onDateTextLostFocus() {
            /*var objCalendar;
            var chld = obj.childNodes;
            for (var i = 0; i < chld.length; i++) {
                if (chld[i].id == "divCelendar") {
                    objCalendar = chld[i];  
                }
            }*/

            objCalendar.style.visibility = "hidden";
        } 
</script>

        
        <table>
            <tr>
                <td>
                    Last Name</td>
                <td>
                    Last Name</td>
                <td id="td_dob1" runat="server" class="newShowdTD">
                    <strong>Date of Birth</strong> <span class="red">*</span></td>
                <td>
                    Email Address</td>
                <td>
                    Applicant Role</td>
                <td>
                    Package Selected</td>
                <td>
                    Amount</td>
                <td class="style1">
                    &nbsp;</td>
            </tr>
            <tr>
                <td>
                    <asp:TextBox ID="txtfirstname" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:TextBox ID="txtlastname" runat="server"></asp:TextBox>
                </td>
                <td id="td_dob2" runat="server" class="newShowdTD">
                <div style=" position:inherit" onmousemove="onDateTextFocus(this)" onmouseover="onDateTextFocus(this)" onmouseout="onDateTextLostFocus()"  >
                    <asp:TextBox ID="txtdatedob" runat="server" onblur="onDateTextLostFocus()"  ></asp:TextBox>
                    <div id="divCelendar" style=" position:absolute; visibility:hidden" class="calendarsetup">
                        <asp:Calendar ID="calendardob" runat="server" 
                            BackColor="#FFFFCC" BorderColor="#FFCC66" BorderWidth="1px" 
                            DayNameFormat="Shortest" Font-Names="Verdana" Font-Size="8pt" 
                            ForeColor="#663399" Height="200px" ShowGridLines="false" Width="220px" 
                            onselectionchanged="calendardob_SelectionChanged" >
                            <DayHeaderStyle BackColor="#FFCC66" Font-Bold="True" Height="1px" />
                            <NextPrevStyle Font-Size="9pt" ForeColor="#FFFFCC" />
                            <OtherMonthDayStyle ForeColor="#CC9966" />
                            <SelectedDayStyle BackColor="#CCCCFF" Font-Bold="True" />
                            <SelectorStyle BackColor="#FFCC66" />
                            <TitleStyle BackColor="#990000" Font-Bold="True" Font-Size="9pt" 
                                ForeColor="#FFFFCC" />
                            <TodayDayStyle BackColor="#FFCC66" ForeColor="White" />
                        </asp:Calendar>
                    </div>
                </div>
                </td>
                <td>
                    <asp:TextBox ID="txtemailaddress1" runat="server"></asp:TextBox>
                    <br />
                    <asp:TextBox ID="txtemailaddress2" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:Panel ID="Panel1" runat="server">
                        <asp:RadioButton ID="rndApplicantRole1" runat="server" Checked="True" 
                            Text="Tenant" GroupName="applicantrole" />
                        <asp:RadioButton ID="rndApplicantRole2" runat="server" Text="Cosigner" GroupName="applicantrole"/>
                    </asp:Panel>
                </td>
                <td>
                    <asp:Panel ID="Panel2" runat="server">
                        <asp:CheckBox ID="chckPackage1" runat="server" AutoPostBack="true" 
                            OnCheckedChanged="chckPackage_CheckedChanged" Text="Credit eport" />
                        <br />
                        <asp:CheckBox ID="chckPackage2" runat="server" AutoPostBack="true" 
                            oncheckedchanged="chckPackage_CheckedChanged" Text="Criminal Record" />
                        <br />
                        <asp:CheckBox ID="chckPackage3" runat="server" AutoPostBack="true" 
                            oncheckedchanged="chckPackage_CheckedChanged" Text="Eviction Record" />
                    </asp:Panel>
                </td>
                <td>
                    $
                    <asp:Label ID="lblpackageamount" runat="server" Text="0.00"></asp:Label>
                    <asp:Panel ID="panLoading" runat="server" Height="29px">
                        &nbsp;<asp:Image ID="Image1" runat="server" Height="24px" ImageAlign="Middle" 
                            ImageUrl="~/App_LocalResources/loading.gif" Width="39px" />
                    </asp:Panel>
                </td>
                <td class="style1">
                    <asp:Button ID="cmddelete" runat="server" Text="Delete" 
                        onclick="cmddelete_Click" />
                </td>
            </tr>
        </table>
