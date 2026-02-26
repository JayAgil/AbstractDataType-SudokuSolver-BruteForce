pragma Ada_2012;
package body TAD_Pile is

   --------------------
   -- construirePile --
   --------------------

   function construirePile return Type_Pile is
   pile: Type_Pile;
   begin
      return pile;
   end construirePile;

   -------------
   -- estVide --
   -------------

   function estVide (pile : in Type_Pile) return Boolean is
   begin
      return pile.nb_elements=0;
   end estVide;

   -------------
   -- dernier --
   -------------

   function dernier (pile : in Type_Pile) return T is
      n : Type_Pile;
   begin
      n := pile;
      if estVide(n) then
         raise PILE_VIDE;
      end if;
      return n.elements(n.nb_elements);
   end dernier;

   -------------
   -- empiler --
   -------------

   function empiler (pile : in Type_Pile; e : in T) return Type_Pile is
      n : Type_Pile;
   begin
      n := pile;
      if n.nb_elements  = TAILLE_MAX then
         raise PILE_PLEINE;
      end if;
      n.elements(n.nb_elements + 1) := e;
      n.nb_elements := n.nb_elements + 1;
      return n;
   end empiler;

   -------------
   -- depiler --
   -------------

   function depiler (pile : in Type_Pile) return Type_Pile is
      n : Type_Pile;
   begin
      n := pile;
      if estVide(n) then
         raise PILE_VIDE;
      end if;
      n.nb_elements := n.nb_elements - 1;
      return n;
   end depiler;

end TAD_Pile;
