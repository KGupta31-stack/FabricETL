-- Auto Generated (Do not modify) 75BE78E15F8AEABD7177D08705090D5DB68B0ECD8A0DB8EE275EC269544820DA
CREATE       VIEW [mis].[v_get_utilization]
AS SELECT a.empno AS new_emp_id,
    b.empno AS old_emp_id,
    a.baseempno,
    a.empname AS new_emp_name,
    b.empname AS old_emp_name,
    a.doj AS new_doj,
    b.doj AS old_doj,
    a.ipms_allocation_from_date AS new_allocation_start_date,
    b.ipms_allocation_from_date AS old_allocation_start_date,
    a.vbu AS new_vbu,
    b.vbu AS old_vbu,
    a.trainee_category
    FROM gold.t_dim_employee a
    JOIN gold.t_dim_employee b ON b.empno = a.prev_employee_code  and a.effective_flag =  b.effective_flag
    WHERE a.effective_flag = 'Y'
 
    union  
   
    SELECT a.empno AS new_emp_id,
    b.empno AS old_emp_id,
    a.baseempno,
    a.empname AS new_emp_name,
    b.empname AS old_emp_name,
    a.doj AS new_doj,
    b.doj AS old_doj,
    a.ipms_allocation_from_date AS new_allocation_start_date,
    b.ipms_allocation_from_date AS old_allocation_start_date,
    a.vbu AS new_vbu,
    b.vbu AS old_vbu,
    a.trainee_category
    FROM gold.t_dim_employee a
    JOIN gold.t_dim_employee b ON b.empno = a.prev_empno and a.effective_flag =  b.effective_flag
    WHERE a.effective_flag = 'Y'