using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShoppingBadminton_webform.Pages.Customer
{
    public partial class NewsDetail : System.Web.UI.Page
    {
        MyDataBaseShoppingBadmintonDataContext db = new MyDataBaseShoppingBadmintonDataContext();
        public static news infoNews  = new news();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {
                    loadDataNews();
                }
                catch (Exception ex)
                {
                    // Ghi lại lỗi (có thể thay bằng hệ thống log phù hợp của bạn) SAU NÀY SẼ THAY CHỖ NÀY THÀNH 1 TRANG ERROR
                    Console.WriteLine("Lỗi khi tải danh mục: " + ex.Message);
                }
            }
        }
        void loadDataNews() 
        {
            if (Request.QueryString["IDNews"] != "")
            {
                long idNewsSelect = Convert.ToInt64(Request.QueryString["IDNews"]);
                var dataNews = from q in db.news
                               where q.news_id == idNewsSelect
                               select q;

                if (dataNews.Any())
                {
                    infoNews = dataNews.First();
                }
            }
        }
    }
}