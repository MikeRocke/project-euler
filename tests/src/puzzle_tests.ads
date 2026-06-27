with AUnit;            use AUnit;
with AUnit.Test_Cases; use AUnit.Test_Cases;

------------------
-- Puzzle_Tests --
------------------

package Puzzle_Tests is
   type Puzzle_Test is new Test_Cases.Test_Case with null record;
   procedure Register_Tests (T : in out Puzzle_Test);
   function Name (T : Puzzle_Test) return Message_String;

   procedure Test_Puzzle0 (T : in out Test_Cases.Test_Case'Class);
end Puzzle_Tests;
