using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace UnionBank_UB_.Models
{
    public class BranchDetails_Models
    {
        public int Id {  get; set; }
        public string BranchName { get; set; }
        public string BranchLocation { get; set; }
        public string CreatedBy {  get; set; }
        public DateTime IssueDate {  get; set; }
    }
}