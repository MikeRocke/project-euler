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
      Answer  : Long_Long_Integer := N;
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

   function Puzzle4 (N : Natural) return Natural is
      Max_N  : Natural := 10 ** N;
      Min_N  : Natural := 10 ** (N - 1);
      Result : Natural := 0;
   begin
      for I in reverse Min_N .. Max_N loop
         for J in reverse Min_N .. Max_N loop
            if Is_Palindrome (I * J) and then (I * J) > Result then
               Result := I * J;
            end if;
         end loop;
      end loop;
      return Result;
   end Puzzle4;

   function Puzzle5 (N : Natural) return Natural is
      Result : Natural := N;
      Found  : Boolean := False;
   begin
      while not Found loop
         Result := Result + 1;
         Found := True;
         for K in 1 .. N loop
            Found := Found and ((Result mod K) = 0);
         end loop;
      end loop;
      return Result;
   end Puzzle5;

   function Puzzle6 (N : Long_Long_Integer) return Long_Long_Integer is
      Sum_N : constant Long_Long_Integer := Sum (N);
   begin
      return (Sum_N ** 2) - Sum_Squares (Natural (N));
   end Puzzle6;

   function Is_Palindrome (N : Natural) return Boolean is
      Original_N : Natural := N;
      Reversed   : Natural := 0;
      Remainder  : Natural;
   begin
      while Original_N > 0 loop
         Remainder := Original_N mod 10;
         Reversed := (Reversed * 10) + Remainder;
         Original_N := Original_N / 10;
      end loop;
      return N = Reversed;
   end Is_Palindrome;

   function Sum (N : Long_Long_Integer) return Long_Long_Integer is
   begin
      return (N * (N + 1)) / 2;
   end Sum;

   function Sum_Squares (N : Natural) return Long_Long_Integer is
   begin
      return Long_Long_Integer (N * (N + 1) * (2 * N + 1)) / 6;
   end Sum_Squares;

end Puzzles;
