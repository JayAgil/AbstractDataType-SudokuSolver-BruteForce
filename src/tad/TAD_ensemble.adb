package body TAD_ensemble is

   
    function construireEnsemble return Type_Ensemble is
        result : Type_Ensemble := (others => False);
    begin
        return result;
    end construireEnsemble;

    function ensembleVide (e : in Type_Ensemble) return Boolean is
    begin 
        for i in 1 .. 9 loop
            if e(i) then 
                return False;
            end if;
        end loop;
        return True;
    end ensembleVide;

    function appartientChiffre (e : in Type_Ensemble; v :    Integer) return Boolean is
    begin
        if v < 1 or v > 9 then 
            raise Constraint_Error;
        end if;
        return e(v);
    end appartientChiffre;

    function nombreChiffres (e : in Type_Ensemble) return Integer is
        nombre : integer := 0;
    begin
        for i in 1..9 loop
            if e(i) then
                nombre:=nombre+1;
            end if;
        end loop;
        return nombre;
    end nombreChiffres;

    procedure ajouterChiffre (e : in out Type_Ensemble; v : in Integer) is 
    begin
        if e(v) then
            raise APPARTIENT_ENSEMBLE;
        end if;
        if not e(v) then
            e(v) := True;
        end if;
    end ajouterChiffre;

    procedure retirerChiffre (e : in out Type_Ensemble; v : in Integer) is
    begin
        if not e(v) then
            raise NON_APPARTIENT_ENSEMBLE;
        end if;
        if e(v)then
            e(v) := False;
        end if;
    end retirerChiffre;
    
    function obtenirChiffreSuivant(e : in Type_Ensemble; v : in Integer) return Integer is
        i : Integer := 1;
    begin
        while v + i < 10 loop
            if e(v + i) then
                return v + i;
            end if;
            i := i + 1;
        end loop;
        return 0;
    end obtenirChiffreSuivant;

end TAD_ensemble;
