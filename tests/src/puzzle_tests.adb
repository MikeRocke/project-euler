with AUnit.Assertions; use AUnit.Assertions;
with Puzzles;          use Puzzles;

package body Puzzle_Tests is

   procedure Register_Tests (T : in out Puzzle_Test) is
      use AUnit.Test_Cases.Registration;
   begin
      Register_Routine (T, Test_Puzzle1'Access, "Puzzle 1 Test");
      Register_Routine (T, Test_Puzzle2'Access, "Puzzle 2 Test");
   end Register_Tests;

   procedure Test_Puzzle2 (T : in out Test_Cases.Test_Case'Class) is
   begin
      Assert (Puzzle2 (5) = 2, "Sum the even fibonacci < 5 is 2");
      Assert (Puzzle2 (100) = 44, "Sum the even fibonacci < 100 is 44");
   end Test_Puzzle2;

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
end Puzzle_Tests;
