namespace hr;

using { cuid, managed } from '@sap/cds/common';

entity LeaveRequests : cuid, managed {
  employeeId     : String(20);
  employeeName   : String(60);
  leaveType      : String(20);  
  fromDate       : Date;
  toDate         : Date;
  status         : String(12);   
  managerComment : String(200);

  Days : Composition of many LeaveDays
           on Days.request = $self;
}

entity LeaveDays : cuid, managed {
  request : Association to LeaveRequests;
  day     : Date;
  hours   : Decimal(4,1);
  reason  : String(120);
}
