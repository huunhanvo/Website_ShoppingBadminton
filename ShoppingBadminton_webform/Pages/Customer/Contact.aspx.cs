using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShoppingBadminton_webform.Pages.Customer
{
    public partial class Contact : System.Web.UI.Page
    {
        MyDataBaseShoppingBadmintonDataContext db = new MyDataBaseShoppingBadmintonDataContext();  
        public static contact infoContact = new contact();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadData();
            }
        }
        void LoadData()
        {
            var data = from q in db.contacts select q;
            if (data != null && data.Count() > 0)
            {
                infoContact = data.First();
            }
        }
        protected void Contact_Click(object sender, EventArgs e)
        {
            contact infoLienHe = new contact();
            infoLienHe.name = txtName.Text;
            infoLienHe.email = txtEmail.Text;
            infoLienHe.phone = txtSDT.Text;
            infoLienHe.message = txtContent.Text;
            infoLienHe.created_at = DateTime.Now;

            db.contacts.InsertOnSubmit(infoLienHe);
            db.SubmitChanges();
            // Hiển thị thông báo và tải lại trang
            txtName.Text = "";
            txtEmail.Text = "";
            txtSDT.Text = "";
            txtContent.Text = "";

            ClientScript.RegisterStartupScript(this.GetType(), "orderSuccess", "alert('Bạn gửi tin nhắn thành công!'); window.location.reload();", true);
        }
    }
}