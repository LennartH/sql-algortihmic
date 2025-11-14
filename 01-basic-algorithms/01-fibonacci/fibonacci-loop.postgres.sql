CREATE OR REPLACE FUNCTION fibonacci(length INTEGER DEFAULT 10)
RETURNS TABLE(counter INTEGER, value BIGINT) AS $$
DECLARE
    previous_value BIGINT;
    next_value BIGINT := 1;
BEGIN
    counter := 1;
    value := 0;
    RETURN NEXT;
    
    FOR i IN 2..length LOOP
        previous_value := value;

        counter := i;
        value := next_value;
        RETURN NEXT;
        
        next_value := previous_value + value;
    END LOOP;
END;
$$ LANGUAGE plpgsql;

SELECT * FROM fibonacci();