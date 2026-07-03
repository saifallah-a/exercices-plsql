DECLARE 
	v_nb_employees NUMBER ;
	v_capacite_max CONSTANT NUMBER :=20;
BEGIN 
	SELECT COUNT(*)
	INTO v_nb_employees 
	FROM EMPLOYEES 
	WHERE DEPARTMENT _id =110;
	DBMS_OUTPUT.PUT_LINE('Le nombre d''employes dans le department 110 est de :'||v_nb_employees);
	IF v_nb_employees<v_capacite_max THEN 
		DBMS_PUTPUT.PUT_LINE('Ce départment a des postes vacants.');
		DBMS_OUTPUT.PUT_LINE('Nombre de postes encore disponibles:'||(v_capcite_max - v_nb_employees));
	ELSE 
		DBMS_OUTPUT.PUT_LINE('Ce départment n''a plus aucun poste vacant (capacité maximale de 20 atteint ).');
END IF ;
END;
/