with AUnit.Assertions; use AUnit.Assertions;
with Puzzles;          use Puzzles;

package body Puzzle_Tests is
   generic
      type T is private;
   procedure Assert_Equals (Actual : T; Expected : T);

   procedure Assert_Equals (Actual : T; Expected : T) is
   begin
      Assert
        (Actual = Expected,
         "Expecting " & Expected'Image & " to equal " & Actual'Image);
   end Assert_Equals;

   procedure Assert_Equals_LLI is new Assert_Equals (T => Long_Long_Integer);
   procedure Assert_Equals_Natural is new Assert_Equals (T => Natural);

   procedure Register_Tests (T : in out Puzzle_Test) is
      use AUnit.Test_Cases.Registration;
   begin
      Register_Routine (T, Test_Puzzle1'Access, "Puzzle 1 Test");
      Register_Routine (T, Test_Puzzle2'Access, "Puzzle 2 Test");
      Register_Routine (T, Test_Puzzle3'Access, "Puzzle 3 Test");
      Register_Routine (T, Test_Puzzle4'Access, "Puzzle 4 Test");
      -- Register_Routine (T, Test_Puzzle5'Access, "Puzzle 5 Test");
      Register_Routine (T, Test_Puzzle6'Access, "Puzzle 6 Test");
   end Register_Tests;

   function Name (T : Puzzle_Test) return Message_String is
   begin
      return Format ("Puzzle Tests!");
   end Name;

   procedure Test_Puzzle1 (T : in out Test_Cases.Test_Case'Class) is
   begin
      Assert
        (Puzzle1 (10) = 23,
         "Checking Multiples of 3 and 5 for values under 10");
   end Test_Puzzle1;

   procedure Test_Puzzle2 (T : in out Test_Cases.Test_Case'Class) is
   begin
      Assert_Equals_LLI (Puzzle2 (5), 2);
      Assert_Equals_LLI (Puzzle2 (100), 44);
   end Test_Puzzle2;

   procedure Test_Puzzle3 (T : in out Test_Cases.Test_Case'Class) is
   begin
      Assert_Equals_LLI (Puzzle3 (13195), 29);
      Assert_Equals_LLI (Puzzle3 (600851475143), 6857);
   end Test_Puzzle3;

   procedure Test_Puzzle4 (T : in out Test_Cases.Test_Case'Class) is
   begin
      Assert_Equals_Natural (Puzzle4 (2), 9009);
      Assert_Equals_Natural (Puzzle4 (3), 906609);
   end Test_Puzzle4;

   procedure Test_Puzzle5 (T : in out Test_Cases.Test_Case'Class) is
   begin
      Assert_Equals_Natural (Puzzle5 (10), 2520);
      Assert_Equals_Natural (Puzzle5 (20), 232792560);
   end;

   procedure Test_Puzzle6 (T : in out Test_Cases.Test_Case'Class) is
   begin
      Assert_Equals_LLI (Puzzle6(10), 2640);
      Assert_Equals_LLI (Puzzle6(100), 2640);
   end;
end Puzzle_Tests;
