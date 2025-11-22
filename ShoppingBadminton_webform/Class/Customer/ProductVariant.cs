using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace ShoppingBadminton_webform.Class.Customer
{
    public class ProductVariant
    {
        public int VariantId { get; set; }
        public int ProductId { get; set; }
        public int? ColorId { get; set; }
        public int? SizeId { get; set; }
        public int Stock { get; set; }
        public string Sku { get; set; }
    }
}