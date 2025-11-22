using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace ShoppingBadminton_webform.Class.Customer
{
    public class Statistic
    {
        public int StatId { get; set; }
        public DateTime Date { get; set; }
        public decimal DailySales { get; set; }
        public int TotalOrders { get; set; }
        public int ProductViews { get; set; }
        public int NewUsers { get; set; }
    }
}