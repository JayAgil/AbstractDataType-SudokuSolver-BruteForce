package body TAD_CasPossible is

    function construireCasPossible (c : Type_Coordonnee; v : Integer)
                                    return type_CasPossible is

    cas : type_CasPossible;

begin
    cas.caseGrille := c;
    cas.valeurPossible := v;
    return cas;
end construireCasPossible;

    function obtenirCoordonne (cp : Type_CasPossible) return Type_Coordonnee is

    begin
        return cp.caseGrille;
    end obtenirCoordonne;

    function obtenirValeur (cp : Type_CasPossible) return Integer is

    begin
        return cp.valeurPossible;
    end obtenirValeur;

end TAD_CasPossible;
