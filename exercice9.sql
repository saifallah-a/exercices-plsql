DECLARE 
	v_salaire EMPLOYEES.SALARY%TYPE;
	v_commission EMPLOYEES.COMMISSION_PCT%TYPE;
	v_date EMPLOYEES.HIRE_DATE%TYPE;
BEGIN 
	SELECT MAX(SALARY)
	INTO v_salaire
	FROM EMPLOYEES ;

	SELECT COMMISSION_PCT, HIRE_DATE
	INTO v_commission, v_date 
	FROM EMPLOYEES
	WHERE SALARY =v_salaire;
END;
/
/* EN utilisant une requete imbriquées 
DECLARE 
    v_date_embauche EMPLOYEES.HIRE_DATE%TYPE;
    v_commission EMPLOYEES.COMMISSION_PCT%TYPE;
BEGIN 
    -- Tout le travail est fait en une seule requête grâce à l'imbrication
    SELECT HIRE_DATE, COMMISSION_PCT
    INTO v_date_embauche, v_commission
    FROM EMPLOYEES 
    WHERE SALARY = (SELECT MAX(SALARY) FROM EMPLOYEES); 
    
    -- L'utilisation de NVL permet d'afficher '0' si l'employé n'a pas de commission
    DBMS_OUTPUT.PUT_LINE('La commission est ' || NVL(TO_CHAR(v_commission), '0') || ' et la date d''embauche est ' || v_date_embauche);
END;
/
*/ 