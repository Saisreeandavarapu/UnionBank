using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace UnionBank_UB_.Models
{
    public class MsagRecords_Model
    {
        public int Id { get; set; }
        public string EmployeeId { get; set; }
        public string Password { get; set; }
        public string Name { get; set; }
        public string MobileNumber { get; set; }
        public string Designation { get; set; }
        public string Region { get; set; }
        public string Gender { get; set; }
        public string Branch { get; set; }
        public DateTime CreatedDate { get; set; }
        public string CreatedBy { get; set; }
        public string Message {  get; set; }
        public string FromNumber { get; set; }
    }
}