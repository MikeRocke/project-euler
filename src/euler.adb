with Ada.Text_IO;
with Puzzles;

procedure Euler is
   Result : Long_Long_Integer;
begin
   Ada.Text_IO.Put_Line ("Test");
   Ada.Text_IO.Put_Line ("hello!");
   Result := Puzzles.Puzzle1 (1000);
   Ada.Text_IO.Put_Line (Long_Long_Integer'Image (Result));
   Result := Puzzles.Puzzle2 (4_000_000);
   Ada.Text_IO.Put_Line (Long_Long_Integer'Image (Result));

end Euler;
