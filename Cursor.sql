DROP PROCEDURE IF EXISTS pCursor;

DELIMITER //

CREATE PROCEDURE pCursor () 
BEGIN
    DECLARE done     INT           DEFAULT FALSE;   
    DECLARE v_nombre VARCHAR(30)   DEFAULT '';
    DECLARE v_salario DECIMAL(8,2) DEFAULT 0;
    
    DECLARE cur CURSOR FOR SELECT nombre,salario FROM empleados;
    
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done=TRUE;
    
    OPEN cur;
    
       leer_loop: LOOP
            FETCH cur INTO v_nombre,v_salario;
            IF done=TRUE THEN
               LEAVE leer_loop;
			END IF;
            SELECT v_nombre AS nombre, v_salario AS salario;
	  END LOOP leer_loop;
         
	CLOSE cur;
    
END//

DELIMITER ;

CALL pCursor();