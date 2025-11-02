using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace UnionBank_UB_.Models
{
    public class EventDetails_Model
    {
        public int Id { get; set; }
        public DateTime EventDate { get; set; }
        public string EventMessage { get; set; }
        public DateTime DispatchedDate { get; set; }
        public string Branch { get; set; }
        public string CreatedBy { get; set; }
        public DateTime CreatedDate { get; set; }
        public string Status { get; set; }


    }
}