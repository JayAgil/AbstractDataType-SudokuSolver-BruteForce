with affichage; use affichage;
with resolutions;
with TAD_Coordonnee;   use TAD_Coordonnee;
with TAD_ensemble;     use TAD_ensemble;
with TAD_grilleSudoku; use TAD_grilleSudoku;
with Pile_CasPossibles;use Pile_CasPossibles;
with TAD_CasPossible;  use TAD_CasPossible;
with Ada.Text_IO;      use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;
package body resolutions is

   function estChiffreValable(g : in Type_Grille; v : Integer; c : Type_Coordonnee) return Boolean is
   begin
      if caseVide(g, c) then
         raise CASE_NON_VIDE;
      end if;
      return appartientChiffre (obtenirSolutionsPossibles(g, c), v);
   end estChiffreValable;

   function obtenirSolutionsPossibles(g : in Type_Grille; c : in Type_Coordonnee) return Type_Ensemble is
      valeursPrisesLigne : Type_Ensemble := construireEnsemble;
      valeursPrisesColonne : Type_Ensemble := construireEnsemble;
      valeursPrisesCarre : Type_Ensemble := construireEnsemble;
      solutions : Type_Ensemble := construireEnsemble;
    begin
      if not caseVide (g, c) then
         raise CASE_NON_VIDE;
      end if;
      valeursPrisesLigne := obtenirChiffresDUneLigne (g, obtenirLigne(c));
      valeursPrisesColonne := obtenirChiffresDUneColonne (g, obtenirColonne(c));
      valeursPrisesCarre := obtenirChiffresDUnCarre (g, obtenirCarre(c));
      for i in 1 .. 9 loop
         if not appartientChiffre(valeursPrisesLigne, i) and not appartientChiffre(valeursPrisesColonne, i) and not appartientChiffre(valeursPrisesCarre, i) then
            ajouterChiffre(solutions, i);
         end if;
      end loop;

      return solutions;
   end obtenirSolutionsPossibles;

   function rechercherSolutionUniqueDansEnsemble(resultats : in Type_Ensemble) return Integer is
   begin
      if nombreChiffres(resultats) > 1 then
         raise PLUS_DE_UN_CHIFFRE;
      end if;
      if ensembleVide(resultats) then
         raise ENSEMBLE_VIDE;
      end if;
      for i in 1 .. 9 loop
         if appartientChiffre(resultats, i) then
            return i;
         end if;
      end loop;
      return 0;
   end rechercherSolutionUniqueDansEnsemble;

   procedure resoudreSudokuNaive(g : in out Type_Grille; trouve : out Boolean ; cpt : out Integer) is
      changement : Boolean := True;
      solutions : Type_Ensemble := construireEnsemble;
      coordonnee : Type_Coordonnee;
   begin
      cpt := 0;
      while changement loop
         changement := False;
         for numLigne in 1 .. 9 loop
            for numColonne in 1 .. 9 loop
               coordonnee := construireCoordonnees(numLigne, numColonne);
               if caseVide(g, coordonnee) then
                  solutions := obtenirSolutionsPossibles(g, coordonnee);
                  if nombreChiffres(solutions) = 1 then
                     changement := True;
                     fixerChiffre (g, coordonnee, rechercherSolutionUniqueDansEnsemble(solutions), cpt);
                  end if;
               end if;
            end loop;
         end loop;
      end loop;
      trouve := estRemplie(g);
   end resoudreSudokuNaive;

   procedure mergeGrille(g : in out Type_Grille; pile : in out Type_Pile) is
      caseActuelle : type_CasPossible;
      cpt : Integer := 0;
   begin
      while not estVide(pile) loop
         caseActuelle := dernier(pile);
         pile := depiler(pile);
         fixerChiffre(g, obtenirCoordonne(caseActuelle), obtenirValeur(caseActuelle), cpt);
      end loop;
   end mergeGrille;
   
   procedure resoudreSudokuBruteforce(g : in out Type_Grille; cpt : out Integer) is
      solutions : Type_Ensemble := construireEnsemble;
      coordonnee, coordonneeDernierCas, coordonneeTemp : Type_Coordonnee;
      pile : Type_Pile := construirePile;
      trouve : Boolean;
      solutionPossible : Integer;
      numLigne, numColonne : Integer := 1;
      dernierCas : Type_CasPossible;
      vide : Boolean;
      gCopy : Type_Grille;
   begin
      cpt := 0;
      resoudreSudokuNaive (g, trouve, cpt);
      gCopy := g;

      while numLigne <= 9  loop
         while numColonne <= 9 loop
            coordonnee := construireCoordonnees(numLigne, numColonne);

            if caseVide(g, coordonnee) then
               vide := estVide(pile);
               if not vide and then 
                  (obtenirLigne(obtenirCoordonne(dernier(pile))) = obtenirLigne(coordonnee) and 
                  obtenirColonne(obtenirCoordonne(dernier(pile))) = obtenirColonne(coordonnee)) then
                  dernierCas := dernier(pile);
                  fixerChiffre(g, coordonnee, obtenirValeur(dernierCas), cpt);
                  pile := depiler(pile);
                  numColonne := numColonne + 1;
               else
                  solutions := obtenirSolutionsPossibles(g, coordonnee);

                  if nombreChiffres(solutions) > 0 then
                     for i in 1 .. 9 loop
                        if appartientChiffre (solutions, i) then
                           pile := empiler(pile, construireCasPossible(coordonnee, i));
                        end if;
                     end loop;

                     dernierCas := dernier(pile);
                     pile := depiler(pile);
                     coordonnee := obtenirCoordonne(dernierCas);
                     solutionPossible := obtenirValeur(dernierCas);
                     fixerChiffre(g, coordonnee, solutionPossible, cpt);
                     numColonne := numColonne + 1;
                  else
                     dernierCas := dernier(pile);
                     coordonneeDernierCas := obtenirCoordonne(dernierCas);
                     dernierCas := dernier(pile);
                     coordonneeTemp := coordonneeDernierCas;
                     while obtenirColonne(coordonneeTemp) < obtenirColonne (coordonnee) or obtenirLigne (coordonneeTemp) < obtenirLigne(coordonnee) loop
                        if not caseVide(gCopy, coordonneeTemp) then
                           viderCase (g, coordonneeTemp);
                           fixerChiffre (g, coordonneeTemp, obtenirChiffre(gCopy, coordonneeTemp), cpt);
                        else
                           if not caseVide(g, coordonneeTemp) then
                              viderCase (g, coordonneeTemp);
                           end if;
                        end if;
                        if obtenirColonne(coordonneeTemp) = 9 then
                           coordonneeTemp := construireCoordonnees(obtenirLigne(coordonneeTemp) + 1, 1);
                        else
                           coordonneeTemp := construireCoordonnees(obtenirLigne(coordonneeTemp), obtenirColonne(coordonneeTemp) + 1);
                        end if;
                     end loop;
                     numColonne := obtenirColonne(coordonneeDernierCas);
                     numLigne := obtenirLigne(coordonneeDernierCas);
                  end if;
               end if;
            else
               numColonne := numColonne + 1;
            end if;
         end loop;
         numColonne := 1;
         numLigne := numLigne + 1;
      end loop;
   end resoudreSudokuBruteforce;

   

end resolutions;
