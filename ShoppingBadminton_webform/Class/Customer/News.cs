using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace ShoppingBadminton_webform.Class.Customer
{
    public class News
    {
        public int NewsId { get; set; }
        public string Type { get; set; }
        public string Title { get; set; }
        public string Thumbnail { get; set; }
        public string Content { get; set; }
        public DateTime CreatedAt { get; set; }
    }
}