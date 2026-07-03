DECLARE 
	v_nb NUMBER :=1;
	v_texte VARCHAR2(100) := '';
BEGIN 
	FOR i IN 1..10 LOOP 
		v_nb :=v_nb* i;
		IF i = 1 THEN 
			v_texte :=i;
		ELSE 
			v_texte := v_texte ||'*'||i;
		END IF ;
	END LOOP;
	DBMS_OUTPUT.PUT_LINE('le produit des 10 premier entiers '||v_texte||' est '||v_nb);
END;
/