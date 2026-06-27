with Puzzle_Tests;

package body My_Suite is
   use AUnit.Test_Suites;

   Result   : aliased Test_Suite;
   Puzzle_T : aliased Puzzle_Tests.Puzzle_Test;

   function Suite return AUnit.Test_Suites.Access_Test_Suite is
   begin
      Add_Test (Result'Access, Puzzle_T'Access);
      return Result'Access;
   end Suite;
end My_Suite;
