namespace elms.srv;
using { elms.db as mydb} from '../db/schema';
service myapi {
    entity User as projection on mydb.User;
    entity leaveBalance as projection on mydb.leaveBalance;
    entity LeaveRequest as projection on mydb.LeaveRequest;
    entity LeaveInfo as projection on mydb.LeaveInfo;
    entity Employee as projection on mydb.Employee;
    function getLeaveBalance(EmpId: String) returns String;
    function getEmployeeDetails(EmpId:String) returns String;
    action Login(userName:String,password:String) returns String;
    action ApplyLeave(data : LeaveRequest) returns String;
}
 