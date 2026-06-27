with Puzzles;
with My_Suite;
with Ada.Text_IO;
with AUnit.Assertions;
with AUnit.Run;
with AUnit.Reporter.Text;

procedure Tests is
   N        : Long_Long_Integer := Puzzles.Puzzle0 (3);
   procedure Run is new AUnit.Run.Test_Runner (My_Suite.Suite);
   Reporter : AUnit.Reporter.Text.Text_Reporter;
begin
   Ada.Text_IO.Put_Line ("test me!");
   Ada.Text_IO.Put_Line (N'Image);
   Run (Reporter);

   AUnit.Assertions.Assert (N = 35, "Something broke!");
end Tests;
