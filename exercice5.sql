PROMPT 'Veuillez saisir un entier '
ACCEPT v_user;
DECLARE 
	v_user NUMBER :=&v_user ; 
BEGIN 
	FOR i IN 1..v_user LOOP 
		DBMS_OUTPUT.PUT_LINE(v_user||'*'||i||'='||v_user*i);
	END LOOP ;
END;
/