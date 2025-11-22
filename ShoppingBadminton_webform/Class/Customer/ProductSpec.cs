using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace ShoppingBadminton_webform.Class.Customer
{
    public class ProductSpec
    {
        public int SpecId { get; set; }
        public int ProductId { get; set; }
        public string SpecName { get; set; }
        public string SpecValue { get; set; }
    }
}