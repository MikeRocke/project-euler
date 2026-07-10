package Puzzles is
   function Puzzle0 (N : Long_Long_Integer) return Long_Long_Integer;
   function Puzzle1 (N : Long_Long_Integer) return Long_Long_Integer;
   function Puzzle2 (N : Integer) return Long_Long_Integer;
   function Puzzle3 (N : Long_Long_Integer) return Long_Long_Integer;
   function Puzzle4 (N : Natural) return Natural;
   function Puzzle5 (N : Natural) return Natural;
   function Puzzle6 (N: Long_Long_Integer) return Long_Long_Integer;
private
   function Sum (N : Long_Long_Integer) return Long_Long_Integer;
   function Sum_Squares (N : Natural) return Long_Long_Integer;
   function Is_Palindrome (N : Natural) return Boolean;
end Puzzles;
