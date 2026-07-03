SET SERVEROUTPUT ON;

DECLARE 
    TYPE E IS RECORD(
        Numero   EMPLOYEES.EMPLOYEE_ID%TYPE,
        nom      EMPLOYEES.LAST_NAME%TYPE,
        salaire  EMPLOYEES.SALARY%TYPE
    );
    v_employee E;
BEGIN
    SELECT EMPLOYEE_ID, LAST_NAME, SALARY
    INTO v_employee.Numero, v_employee.nom, v_employee.salaire
    FROM EMPLOYEES
    WHERE LAST_NAME = 'Abel';
    DBMS_OUTPUT.PUT_LINE('ID : ' || v_employee.Numero);
    DBMS_OUTPUT.PUT_LINE('Nom : ' || v_employee.nom);
    DBMS_OUTPUT.PUT_LINE('Salaire : ' || v_employee.salaire);
END;
/
