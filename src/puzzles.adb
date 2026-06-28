with Ada.Text_IO; use Ada.Text_IO;
package body Puzzles is

   function Puzzle0 (N : Long_Long_Integer) return Long_Long_Integer is
   begin
      return N * (4 * N ** 2 - 1) / 3;
   end Puzzle0;

   function Puzzle1 (N : Long_Long_Integer) return Long_Long_Integer is
      M : Long_Long_Integer;
   begin
      M := N - 1;
      return 3 * Sum (M / 3) + 5 * Sum (M / 5) - 15 * Sum (M / 15);
   end Puzzle1;

   function Puzzle2 (N : Integer) return Long_Long_Integer is
      F1   : Long_Long_Integer := 1;
      F2   : Long_Long_Integer := 1;
      Next : Long_Long_Integer := 0;
      Sum  : Long_Long_Integer := 0;
   begin
      while F2 < Long_Long_Integer (N) loop
         if (F2 mod 2) = 0 then
            Sum := Sum + F2;
         end if;
         Next := F1 + F2;
         F1 := F2;
         F2 := Next;
      end loop;
      return Sum;
   end Puzzle2;

   function Puzzle3 (N : Long_Long_Integer) return Long_Long_Integer is
      Answer : Long_Long_Integer := N;
      Divisor : Long_Long_Integer := 2;
   begin
      -- for Divisor in 2 .. N loop
      while Divisor < Answer loop
         while Answer mod Divisor = 0 loop
            Answer := Answer / Divisor;
         end loop;
         Divisor := Divisor + 1;
      end loop;
      return Answer;
   end Puzzle3;

   function Sum (N : Long_Long_Integer) return Long_Long_Integer is
   begin
      return (N * (N + 1)) / 2;
   end Sum;

end Puzzles;
