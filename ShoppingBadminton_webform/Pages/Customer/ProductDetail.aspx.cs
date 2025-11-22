using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShoppingBadminton_webform.Pages.Customer
{
    public partial class ProductDetail : System.Web.UI.Page
    {
        MyDataBaseShoppingBadmintonDataContext db = new MyDataBaseShoppingBadmintonDataContext();
        public static product infoProduct = new product();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {
                    loadDataProduct();
                }
                catch (Exception ex)
                {
                    // Ghi lại lỗi (có thể thay bằng hệ thống log phù hợp của bạn) SAU NÀY SẼ THAY CHỖ NÀY THÀNH 1 TRANG ERROR
                    Console.WriteLine("Lỗi khi tải danh mục: " + ex.Message);
                }
            }
        }
        void loadDataProduct() 
        {
            if (Request.QueryString["IDProduct"] != "")
            {
                long idSPSelect = Convert.ToInt64(Request.QueryString["IDProduct"]);
                var dataProduct =   from q in db.products
                                    where q.product_id == idSPSelect
                                    select q;

                if (dataProduct.Any())
                {
                    infoProduct = dataProduct.First();
                }
            }
        }
    }
}