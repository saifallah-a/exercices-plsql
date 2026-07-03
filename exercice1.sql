PROMPT 'Veuillez saisir un entier '
ACCEPT v_saisie ; 
DECLARE
	v_saisie NUMBER ;
	
BEGIN  
	v_saisie :=&v_saisie; 
	IF MOD(v_saisie,2)= 0 THEN 
		DBMS_OUTPUT.PUT_LINE(v_saisie||' est pair');
	ELSE 
		DBMS_OUTPUT.PUT_LINE(v_saisie||' est impair');
	END IF;
END;
/