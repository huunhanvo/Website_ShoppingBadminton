using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.InteropServices;
using System.Web;
using System.Web.Http.Tracing;
using System.Web.UI;
using System.Web.UI.WebControls;
using ShoppingBadminton_webform.Pages.Customer;
namespace ShoppingBadminton_webform.MasterPages
{
    public partial class Customer : System.Web.UI.MasterPage
    {
        MyDataBaseShoppingBadmintonDataContext db = new MyDataBaseShoppingBadmintonDataContext();
        public static List<category> listCategories = new List<category>();
        public static List<brand> listBrand = new List<brand>();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {
                    LoadCategories();
                }
                catch (Exception ex)
                {
                    // Ghi lại lỗi (có thể thay bằng hệ thống log phù hợp của bạn) SAU NÀY SẼ THAY CHỖ NÀY THÀNH 1 TRANG ERROR
                    Console.WriteLine("Lỗi khi tải danh mục: " + ex.Message);
                }
            }
        }

        void LoadCategories()
        {
            try
            {
                var dataCategories = from c in db.categories
                                     select c;
                var dataBrand = from b in db.brands
                                select b;

                if (dataCategories != null && dataCategories.Any()) // Sử dụng Any() để dễ đọc hơn, do chỉ kiểm tra sự tồn tại của phần tử thì nên dùng any sẽ tối ưu code hơn thay vì dùng count() > 0
                {
                    listCategories = dataCategories.ToList();
                }

                if (dataBrand != null && dataBrand.Any())
                {
                    listBrand = dataBrand.ToList();
                }
            }
            catch (Exception ex)
            {
                // Ghi lại lỗi (có thể thay bằng hệ thống log phù hợp của bạn)  SAU NÀY SẼ THAY CHỖ NÀY THÀNH 1 TRANG ERROR
                Console.WriteLine("Lỗi khi lấy dữ liệu: " + ex.Message);
            }
        }
    }
}