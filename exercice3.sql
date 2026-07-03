DECLARE 
	v_nb NUMBER := 0;
	v_texte VARCHAR2(100) :='';
BEGIN 
	FOR i in 1..10 LOOP 
		v_nb :=v_nb + i;
		IF i = 1 THEN 
			v_texte:=i;
		ELSE
			v_texte :=v_texte||'+'||i;
		END IF ;
	END LOOP;
	DBMS_OUTPUT.PUT_LINE('La somme de ' ||v_texte ||'='||v_nb);
END;
/