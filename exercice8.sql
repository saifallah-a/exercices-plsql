DECLARE 
	v_old_salary EMPLOYEES.SALARY%TYPE; 
BEGIN 
	SELECT SALARY 
	INTO v_old_salary
	FROM EMPLOYEES 
	WHERE EMPLOYEE_ID = 199;
	IF (v_old_salary<500) THEN 
		DBMS_OUTPUT.PUT_LINE('le nouveau salaire est '|| v_old_salary *1.1);
	ELSIF (v_old_salary<900) THEN 
		DBMS_OUTPUT.PUT_LINE('le nouveau salaire est '|| v_old_salary *1.05);
	ELSE 
		DBMS_OUTPUT.PUT_LINE('le nouveau salaire est '|| v_old_salary *1.02);
	END IF;
END;
/