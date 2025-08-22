CREATE OR REPLACE FUNCTION camel(input_row anyelement)
RETURNS jsonb
LANGUAGE plpgsql
AS $$
DECLARE
    result jsonb := '{}';
    rec record;
    camel_key text;
BEGIN
    FOR rec IN 
        SELECT key, value 
        FROM jsonb_each(to_jsonb(input_row))
    LOOP
        -- Convert snake_case or space-separated words to camelCase
        camel_key := lower(substring(rec.key, 1, 1)) || 
                    substring(
                        regexp_replace(
                            initcap(
                                regexp_replace(rec.key, '[_\s]+', ' ', 'g')
                            ), 
                            '\s', 
                            '', 
                            'g'
                        ), 
                        2
                    );
        
        result := result || jsonb_build_object(camel_key, rec.value);
    END LOOP;
    
    RETURN result;
END;
$$;

-- Create updated_at trigger function
CREATE OR REPLACE FUNCTION trigger_set_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;