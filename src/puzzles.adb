with Ada.Numerics; use Ada.Numerics;
with Ada.Numerics.Elementary_Functions; use Ada.Numerics.Elementary_Functions;

package body Puzzles is

   function Puzzle0 (N : Long_Long_Integer) return Long_Long_Integer is
   begin
      return N * (4 * N**2 - 1) / 3;
   end Puzzle0;

   function Puzzle1 (N : Long_Long_Integer) return Long_Long_Integer is
      M : Long_Long_Integer;
   begin
      M := N - 1;
      return 3 * Sum (M / 3) + 5 * Sum (M / 5) - 15 * Sum (M / 15);
   end Puzzle1;
   
   function Puzzle2 (N : Integer) return Long_Long_Integer is
      Root_Five : Float := Sqrt (5.0);
      Half : Float := 0.5;
      Phi : Float := Half * (1.0 + Root_Five);
      Psi : Float := Half * (1.0 - Root_Five);
   begin 
      return Long_Long_Integer((Phi**N - Psi**N) / Root_Five);
   end Puzzle2;


   function Sum (N : Long_Long_Integer) return Long_Long_Integer is
   begin
      return (N * (N + 1)) / 2;
   end Sum;

end Puzzles;
