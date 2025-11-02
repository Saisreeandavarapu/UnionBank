using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace UnionBank_UB_.Models
{
    public class DepartmentDetails_Models
    {
        public int Id { get; set; }
        public string DepartmentName { get; set; }
        public string DepartmentLocation { get; set; }
        public string CreatedBy { get; set; }
        public DateTime IssueDate { get; set; }
    }
}