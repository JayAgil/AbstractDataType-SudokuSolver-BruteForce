with Ada.Text_IO; use Ada.Text_IO;

package body TAD_grilleSudoku is

   function construireGrille return Type_Grille is
      nouvelle_grille : Type_Grille;
   begin
      for x in 1 .. 9 loop
         for y in 1 .. 9 loop
            nouvelle_grille(x, y) := 0;
         end loop;
      end loop;
      return nouvelle_grille;
   end construireGrille;
   
   function caseVide(g : in Type_Grille; C : in Type_Coordonnee) return Boolean is
   begin
      return g(obtenirLigne(C), obtenirColonne(C)) = 0;
   end caseVide;

   function obtenirChiffre(g : in Type_Grille; c : in Type_Coordonnee) return Integer is
   begin
      if caseVide(g, c) then
         raise OBTENIR_CHIFFRE_NUL;
      end if;
      return g(obtenirLigne(C), obtenirColonne(C));
   end obtenirChiffre;
   
   function nombreChiffres(g : in Type_Grille) return Integer is
      compteur : Integer := 0;
   begin
      for x in 1 .. 9 loop
         for y in 1 .. 9 loop
            if not caseVide(g, construireCoordonnees(x, y)) then
               compteur := compteur + 1;
            end if;
         end loop;
      end loop;
      return compteur;
   end nombreChiffres;

   procedure fixerChiffre(g : in out Type_Grille; c : in Type_Coordonnee; v : in Integer; cpt : in out Integer) is
   begin
      cpt := cpt + 1;
      if not caseVide(g, C) then
         raise FIXER_CHIFFRE_NON_NUL;
      end if;
      g(obtenirLigne(c), obtenirColonne(c)) := v;
   end fixerChiffre;

   procedure viderCase (g : in out Type_Grille; c : in out Type_Coordonnee) is 
   begin
      if g(obtenirLigne(C), obtenirColonne(C)) = 0 then
         raise VIDER_CASE_VIDE;
      end if;
      g(obtenirLigne(C), obtenirColonne(C)) := 0;
   end viderCase;

   function estRemplie(g : in Type_Grille) return Boolean is
   begin
      for x in 1 .. 9 loop
         for y in 1 .. 9 loop
            if caseVide(g, construireCoordonnees(x, y)) then
               return False;
            end if;
         end loop;
      end loop;
      return True;
   end estRemplie;

   function obtenirChiffresDUneLigne (g: in Type_Grille; numLigne : in Integer) return Type_Ensemble is 
      e : Type_Ensemble;
      c : Type_Coordonnee;
   begin
      e := construireEnsemble;
      for i in 1 .. 9 loop
         c := construireCoordonnees(numLigne, i);
         if not caseVide(g, c) then
            ajouterChiffre(e, obtenirChiffre(g, c));
         end if;
      end loop;
      return e;
   end obtenirChiffresDUneLigne;

   function obtenirChiffresDUneColonne(g: in Type_Grille; numColonne : in Integer) return Type_Ensemble is
      e : Type_Ensemble;
      c : Type_Coordonnee;
   begin
      e := construireEnsemble;
      for i in 1 .. 9 loop
         c := construireCoordonnees(i, numColonne);
         if not caseVide(g, c) then
            ajouterChiffre(e, obtenirChiffre(g, c));
         end if;
      end loop;
      return e;
   end obtenirChiffresDUneColonne;

   function obtenirChiffresDUnCarre(g: in Type_Grille; numCarre : in Integer) return Type_Ensemble is
      c : Type_Coordonnee;
      e : Type_Ensemble;
   begin
      e := construireEnsemble;
      c := obtenirCoordonneeCarre(numCarre);
      for i in obtenirLigne(c) .. obtenirLigne(c) + 2 loop
         for j in obtenirColonne(c) .. obtenirColonne(c) + 2 loop
            if not caseVide(g, construireCoordonnees(i, j)) then
               ajouterChiffre(e, obtenirChiffre(g, construireCoordonnees(i, j)));
            end if;
         end loop;
      end loop;
      return e;
   end obtenirChiffresDUnCarre;
end TAD_grilleSudoku;
