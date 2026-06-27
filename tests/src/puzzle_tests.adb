with AUnit.Assertions; use AUnit.Assertions;
with Puzzles;          use Puzzles;

package body Puzzle_Tests is

   procedure Register_Tests (T : in out Puzzle_Test) is
      use AUnit.Test_Cases.Registration;
   begin
      Register_Routine (T, Test_Puzzle0'Access, "Puzzle 0 Test");
   end Register_Tests;

   function Name (T : Puzzle_Test) return Message_String is
   begin
      return Format ("Puzzle Tests!");
   end Name;

   procedure Test_Puzzle0 (T : in out Test_Cases.Test_Case'Class) is
   begin
      Assert
        (Puzzle1 (10) = 23,
         "Checking Multiples of 3 and 5 for values under 10");
   end Test_Puzzle0;
end Puzzle_Tests;
