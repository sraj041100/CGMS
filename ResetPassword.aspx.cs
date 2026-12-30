using System;
using System.Data.SqlClient;
using System.Web;

// Checks the temporary password from ForgetPassword.aspx and saves the new one.
public partial class ResetPassword : System.Web.UI.Page
{
    const int MaxWrongTries = 5;

    ConnectionClass cc = new ConnectionClass();

    protected void Page_Load(object sender, EventArgs e)
    {
        Response.Cache.SetCacheability(HttpCacheability.NoCache);
        Response.Cache.SetNoStore();
        if (!IsPostBack && Session["reset_temp"] == null)
        {
            Response.Redirect("ForgetPassword.aspx", false);
        }
    }

    protected void btnsave_Click(object sender, EventArgs e)
    {
        if (Session["reset_temp"] == null || DateTime.UtcNow > (DateTime)Session["reset_expires"])
        {
            ClearReset();
            Message("Temporary password has expired. Please get a new one.", "ForgetPassword.aspx");
            return;
        }

        if (txttemp.Text.Trim().ToUpperInvariant() != Session["reset_temp"].ToString())
        {
            int wrong = (int)Session["reset_wrong"] + 1;
            Session["reset_wrong"] = wrong;
            if (wrong >= MaxWrongTries)
            {
                ClearReset();
                Message("Too many wrong tries. Please get a new temporary password.", "ForgetPassword.aspx");
                return;
            }
            Message("Incorrect temporary password.", "");
            return;
        }

        string password = txtnewpassword.Text;
        if (password.Length < 8 || password.Length > 50)
        {
            Message("New password must be 8 to 50 characters.", "");
            return;
        }
        if (password != password.Trim())   // the login page removes these spaces
        {
            Message("Password cannot start or end with a space.", "");
            return;
        }
        if (password != txtconfirmpassword.Text)
        {
            Message("New Password and Confirm Password must be the same.", "");
            return;
        }

        try
        {
            if (!SavePassword(Session["reset_id"], password))
            {
                Message("Password was not changed. Please try again.", "");
                return;
            }
            Session.Clear();
            Message("Password changed. Please log in with your new password.", "Default.aspx");
        }
        catch (Exception ex)
        {
            System.Diagnostics.Trace.TraceError(ex.ToString());
            Message("Something Went Wrong.", "");
        }
    }

    // Saved the same way Default.aspx.cs checks it. If you hash passwords later, change both.
    bool SavePassword(object id, string password)
    {
        using (SqlCommand cmd = new SqlCommand("update Login set Password = @pass where ID = @id and Status = '1'", cc.con))
        {
            cmd.Parameters.AddWithValue("@pass", password);
            cmd.Parameters.AddWithValue("@id", id);
            cc.con.Open();
            try { return cmd.ExecuteNonQuery() == 1; }
            finally { cc.con.Close(); }
        }
    }

    void ClearReset()
    {
        Session.Remove("reset_id");
        Session.Remove("reset_temp");
        Session.Remove("reset_expires");
        Session.Remove("reset_wrong");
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
