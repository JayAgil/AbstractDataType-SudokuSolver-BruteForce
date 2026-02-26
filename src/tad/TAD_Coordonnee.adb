pragma Ada_2012;
package body TAD_Coordonnee is

   function construireCoordonnees
     (ligne : Integer; colonne : Integer) return Type_Coordonnee is
   c : Type_Coordonnee;
   begin
      c.ligne:=ligne;
      c.colonne:= colonne;
      return c;
   end construireCoordonnees;
   function obtenirLigne (c : Type_Coordonnee) return Integer is
   begin
      return c.ligne;
   end obtenirLigne;

   function obtenirColonne (c : Type_Coordonnee) return Integer is
   begin
      return c.colonne;
    end obtenirColonne;
    
   function obtenirCarre (c : Type_Coordonnee) return Integer is
      numCarre:Integer;
      l:Integer;
      col:Integer;
   begin
      l:=obtenirLigne(c);
      col:=obtenirColonne(c);
      numCarre:=(3*((l-1) / 3)) + ((col-1) / 3) + 1;
      return numCarre;
   end obtenirCarre;

function obtenirCoordonneeCarre
     (numCarre : Integer) return Type_Coordonnee is
      c:Type_Coordonnee;
      l:Integer;
      col:Integer;
   begin
     CASE numCarre IS
      WHEN 1|2|3 => l:=1;
      WHEN 4|5|6 => l:=4;
      WHEN OTHERS => l:=7;
      END CASE;
      CASE numCarre IS
      WHEN 1|4|7 => col:=1;
      WHEN 2|5|8 => col:=4;
      WHEN OTHERS => col:=7;
      END CASE;
      c:=construireCoordonnees(l,col);
      return c;
   end obtenirCoordonneeCarre;
      
      
      
      

end TAD_Coordonnee;
