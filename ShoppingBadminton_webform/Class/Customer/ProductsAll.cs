using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace ShoppingBadminton_webform.Class.Customer
{
	public class ProductsAll
	{
		public int Product_ID { get; set; }
        public int Category_ID { get; set; }
        public int Brand_ID { get; set; }
        public string Product_Name { get; set; }
        public string Product_Description { get; set; }
        public decimal Product_OldPrice { get; set; }
        public decimal Products_NewPrice { get; set; }
        public string Product_Status { get; set; }
        public bool Product_BestSeller { get; set; }
        public DateTime Product_CreatedAt { get; set; }

    }
}