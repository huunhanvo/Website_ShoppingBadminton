using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace ShoppingBadminton_webform.Class.Customer
{
    public class UserAddress
    {
        public int AddressId { get; set; }
        public int UserId { get; set; }
        public string FullName { get; set; }
        public string Phone { get; set; }
        public string Address { get; set; }
        public string City { get; set; }
        public string District { get; set; }
        public bool IsDefault { get; set; }
    }
}