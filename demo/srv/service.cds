using { hr as my } from '../db/schema';

service LeaveService @(requires:'authenticated-user'){
  @(odata.draft.enabled)
  entity LeaveRequests as projection on my.LeaveRequests;
  entity LeaveDays as projection on my.LeaveDays;

}
