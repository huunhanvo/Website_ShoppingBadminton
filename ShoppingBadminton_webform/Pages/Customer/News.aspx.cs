using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShoppingBadminton_webform.Pages.Customer
{
    public partial class News : System.Web.UI.Page
    {
        MyDataBaseShoppingBadmintonDataContext db = new MyDataBaseShoppingBadmintonDataContext();
        public List<news> listNews = new List<news>();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {
                    loadDataAllNews();
                }
                catch (Exception ex)
                {
                    // Ghi lại lỗi (có thể thay bằng hệ thống log phù hợp của bạn) SAU NÀY SẼ THAY CHỖ NÀY THÀNH 1 TRANG ERROR
                    Console.WriteLine("Lỗi khi tải danh mục: " + ex.Message);
                }
            }
        }
        void loadDataAllNews()
        {
            var dataNews = from n in db.news
                           select n;
            if (dataNews.Any())
            {
                listNews = dataNews.ToList();
            }
        }
    }
}