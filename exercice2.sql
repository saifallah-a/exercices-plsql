BEGIN 
	FOR i in 1..100 LOOP 
		IF MOD(i,2)= 0 THEN 
			DBMS_OUTPUT.PUT_LINE(i||' est pair');
		END IF ;
	END LOOP ;
END;
/