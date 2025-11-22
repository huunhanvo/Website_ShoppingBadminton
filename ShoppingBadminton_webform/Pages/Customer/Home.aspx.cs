using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using ShoppingBadminton_webform.Class.Customer;
namespace ShoppingBadminton_webform.Pages.Customer
{
    public partial class Home : System.Web.UI.Page
    {

        MyDataBaseShoppingBadmintonDataContext db = new MyDataBaseShoppingBadmintonDataContext();
        public List<product> listProductsNew = new List<product>();
        public List<product> listProductsBanner = new List<product>();
        public List<category> listCategories = new List<category>();
        public List<news> listNews = new List<news>();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {
                    loadDataAllHome();
                }
                catch (Exception ex)
                {
                    // Ghi lại lỗi (có thể thay bằng hệ thống log phù hợp của bạn) SAU NÀY SẼ THAY CHỖ NÀY THÀNH 1 TRANG ERROR
                    Console.WriteLine("Lỗi khi tải danh mục: " + ex.Message);
                }
            }
        }
        void loadDataAllHome()
        {
            var dataProductsNew = from p in db.products
                                  where p.status == "new"
                                  select p;
            var dataProductsBanner = from b in db.products
                                     where b.is_bestseller == true
                                     select b;
            var dataCategories = from c in db.categories
                                 select c;
            var dataNews = from n in db.news
                           select n;

            if (dataProductsNew.Any()) // Sử dụng Any() để dễ đọc hơn, do chỉ kiểm tra sự tồn tại của phần tử thì nên dùng any sẽ tối ưu code hơn thay vì dùng count() > 0
            {
                listProductsNew = dataProductsNew.ToList();
            }
            if (dataProductsBanner.Any())
            {
                listProductsBanner = dataProductsBanner.ToList();
            }
            if (dataCategories.Any())
            {
                listCategories = dataCategories.ToList();
            }
            if (dataNews.Any())
            {
                listNews = dataNews.ToList();
            }

        }
    }
}