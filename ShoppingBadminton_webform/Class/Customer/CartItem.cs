using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace ShoppingBadminton_webform.Class.Customer
{
    public class CartItem
    {
        public int CartItemId { get; set; }
        public int UserId { get; set; }
        public int VariantId { get; set; }
        public int Quantity { get; set; }
    }

}