using System;
using System.Data;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Web;
using System.Web.Caching;

// Checks the User ID and email, then shows a temporary password.
// The old password keeps working until a new one is saved in ResetPassword.aspx.
public partial class ForgetPassword : System.Web.UI.Page
{
    const int MaxTriesPerHour = 10;   // tries allowed per User ID

    ConnectionClass cc = new ConnectionClass();

    protected void Page_Load(object sender, EventArgs e)
    {
        Response.Cache.SetCacheability(HttpCacheability.NoCache);
        Response.Cache.SetNoStore();
    }

    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        string userid = txtuserid.Text.Trim();
        string email = txtemail.Text.Trim();
        if (userid == "" || email == "")
        {
            Message("Please enter your User ID and Email.", "");
            return;
        }
        if (TooManyTries(userid))
        {
            Message("Too many tries. Please try again after an hour.", "");
            return;
        }

        try
        {
            DataRow user = FindUser(userid, email);
            if (user == null)
            {
                Message("Incorrect User ID or Email.", "");
                return;
            }

            // Demo accounts are shared on the login page, so their passwords must not change
            if (user["UserID"].ToString().Trim().StartsWith("demo_", StringComparison.OrdinalIgnoreCase))
            {
                Message("Password reset is not available for demo accounts.", "");
                return;
            }

            string temp = NewTempPassword();
            Session["reset_id"] = user["ID"];
            Session["reset_temp"] = temp;
            Session["reset_expires"] = DateTime.UtcNow.AddMinutes(10);
            Session["reset_wrong"] = 0;
            txttemp.Text = temp;
            pnltemp.Visible = true;   // popup with a Copy button
        }
        catch (Exception ex)
        {
            System.Diagnostics.Trace.TraceError(ex.ToString());
            Message("Something Went Wrong.", "");
        }
    }

    DataRow FindUser(string userid, string email)
    {
        using (SqlCommand cmd = new SqlCommand("select ID, UserID from Login where UserID = @user and Email = @email and Status = '1'", cc.con))
        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
        {
            cmd.Parameters.AddWithValue("@user", userid);
            cmd.Parameters.AddWithValue("@email", email);
            DataTable dt = new DataTable();
            da.Fill(dt);
            return dt.Rows.Count == 1 ? dt.Rows[0] : null;
        }
    }

    static string NewTempPassword()
    {
        // 32 letters and numbers, without look-alikes such as 0/O and 1/I
        const string letters = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
        byte[] bytes = new byte[8];
        using (RandomNumberGenerator rng = RandomNumberGenerator.Create())
        {
            rng.GetBytes(bytes);
        }
        string temp = "";
        foreach (byte b in bytes)
        {
            temp += letters[b % letters.Length];
        }
        return temp;
    }

    static bool TooManyTries(string userid)
    {
        int[] count = new int[1];
        int[] existing = HttpRuntime.Cache.Add("reset_tries_" + userid.ToLowerInvariant(), count, null,
            DateTime.UtcNow.AddHours(1), Cache.NoSlidingExpiration, CacheItemPriority.NotRemovable, null) as int[];
        return System.Threading.Interlocked.Increment(ref (existing ?? count)[0]) > MaxTriesPerHour;
    }

    void Message(string message, string url)
    {
        string script = "alert('" + HttpUtility.JavaScriptStringEncode(message) + "');";
        if (url != "")
        {
            script += "window.location.href='" + url + "';";
        }
        ClientScript.RegisterStartupScript(GetType(), "alert", script, true);
    }
}
