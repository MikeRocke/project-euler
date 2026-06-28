with Puzzles;
with My_Suite;
with Ada.Text_IO;
with AUnit.Assertions;
with AUnit.Run;
with AUnit.Reporter.Text;

procedure Tests is
   procedure Run is new AUnit.Run.Test_Runner (My_Suite.Suite);
   Reporter : AUnit.Reporter.Text.Text_Reporter;
begin
   Run (Reporter);
end Tests;
