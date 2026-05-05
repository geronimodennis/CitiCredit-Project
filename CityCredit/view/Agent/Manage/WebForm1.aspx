<%@ Page language="c#"%>
<%@ Import Namespace="System.Net" %>

<%@ Import Namespace="System.IO" %>
<script runat="server" lang="c#">   

private void Page_Load(object sender, System.EventArgs e)
{
//Retrieve URL from user input box
if(Page.IsPostBack)
litHTMLfromScrapedPage.Text = GetHtmlPage( tbURL.Text );
}
public String GetHtmlPage(string strURL)
{
// the html retrieved from the page
String strResult;
HttpWebResponse objResponse;
WebRequest objRequest = System.Net.HttpWebRequest.Create(strURL);
objResponse = (HttpWebResponse)objRequest.GetResponse();
// the using keyword will automatically dispose the object 
// once complete
using (StreamReader sr = 
new StreamReader(objResponse.GetResponseStream()))
{
strResult = sr.ReadToEnd();
// Close and clean up the StreamReader
sr.Close();
}
DAL.common.DataAccessHelper da = new DAL.common.DataAccessHelper();
return strResult;
}

</script>
<HTML>
    <HEAD>
        <title>Page Scrape in C# - CSharpFriends</title>
    </HEAD>
    <body>
        <form id="Form1" runat="server">
            <p>Enter the URL to the page you want to scrape (include the http://)</p> <asp:TextBox ID="tbURL" Runat="server" /><asp:Button ID="btnSumbit" Text="Go!" Runat="server" /> <br>
        <br>
            <asp:Literal ID="litHTMLfromScrapedPage" Runat="server" />
        </form>
    </body>
</HTML>