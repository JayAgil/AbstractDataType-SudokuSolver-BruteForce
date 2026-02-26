-- bibliothèques d'entrée sortie
with Ada.Text_IO;         use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;
-- TAD
with TAD_Coordonnee;   use TAD_Coordonnee;
with TAD_ensemble;     use TAD_ensemble;
with TAD_grilleSudoku; use TAD_grilleSudoku;
with affichage;        use affichage;
-- Résolutions de sudoku
with affichage;     use affichage;
with resolutions;   use resolutions;
with remplirGrille; use remplirGrille;

package body Tests_Resolutions is

   -------------------------------
   -- tests resolution grille 1 --
   -------------------------------

   function test_Resolution_Grille_1 return Boolean is
      g      : Type_Grille;
      trouve : Boolean;
      cpt : integer :=0;
   begin
      g := grille1TresTresFacileDuNouvelAn2018;
      resoudreSudokuBruteforce (g, cpt);
      return True;
   exception
      when others =>
         return False;
   end test_Resolution_Grille_1;

   -------------------------------
   -- tests resolution grille 2 --
   -------------------------------
   function test_Resolution_Grille_2 return Boolean is
      g      : Type_Grille;
      cpt : integer :=0;
      trouve : Boolean;
   begin
      g := grille2TresTresFacile;
      resoudreSudokuBruteforce (g, cpt);
      return True;
   exception
      when others =>
         return False;
   end test_Resolution_Grille_2;

   -------------------------------
   -- tests resolution grille 3 --
   -------------------------------
   function test_Resolution_Grille_3 return Boolean is
      g      : Type_Grille;
      trouve : Boolean;
      cpt : integer :=0;
   begin
      g := grille3TresFacile;
      resoudreSudokuBruteforce (g, cpt);
      return True;
   exception
      when others =>
         return False;
   end test_Resolution_Grille_3;

   -------------------------------
   -- tests resolution grille 4 --
   -------------------------------
   function test_Resolution_Grille_4 return Boolean is
      g      : Type_Grille;
      trouve : Boolean;
      cpt : integer :=0;
   begin
      g := grille4Facile;
      resoudreSudokuBruteforce (g, cpt);
      return True;
   exception
      when others =>
         return False;
   end test_Resolution_Grille_4;

   -------------------------------
   -- tests resolution grille 5 --
   -------------------------------
   function test_Resolution_Grille_5 return Boolean is
      g      : Type_Grille;
      trouve : Boolean;
      cpt : integer :=0;
  begin
      g := grille5Facile;
      resoudreSudokuBruteforce (g, cpt);
      return True;
   exception
      when others =>
         return False;
   end test_Resolution_Grille_5;

   -------------------------------
   -- tests resolution grille 6 --
   -------------------------------
   function test_Resolution_Grille_6 return Boolean is
      g      : Type_Grille;
      trouve : Boolean;
       cpt : integer :=0;
  begin
      g := grille6Moyen;
      resoudreSudokuBruteforce (g, cpt);
      return True;
   exception
      when others =>
         return False;
   end test_Resolution_Grille_6;

   -------------------------------
   -- tests resolution grille 7 --
   -------------------------------
   function test_Resolution_Grille_7 return Boolean is
      g      : Type_Grille;
      trouve : Boolean;
       cpt : integer :=0;
   begin
      g := grille7Difficile;
       resoudreSudokuBruteforce (g, cpt);
      return True;
   exception
      when others =>
         return False;
   end test_Resolution_Grille_7;

   -------------------------------
   -- tests resolution grille 8 --
   -------------------------------
   function test_Resolution_Grille_8 return Boolean is
      g      : Type_Grille;
      trouve : Boolean;
      cpt : integer :=0;
   begin
      g := grille8Difficile;
      resoudreSudokuBruteforce (g, cpt);
      return True;
   exception
      when others =>
         return False;
   end test_Resolution_Grille_8;

   -------------------------------
   -- tests resolution grille 9 --
   -------------------------------
   function test_Resolution_Grille_9 return Boolean is
      g      : Type_Grille;
      cpt : integer :=0;
      trouve : Boolean;
   begin
      g := grille9TresDifficile;
      resoudreSudokuBruteforce (g, cpt);
      return True;
   exception
      when others =>
         return False;
   end test_Resolution_Grille_9;

end Tests_Resolutions;
