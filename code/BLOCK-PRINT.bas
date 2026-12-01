* BLOCK-PRINT
* Each glyph has seven rows of five columns.
* A # marks a position to fill with the input character.

CommandLine = @SENTENCE
FirstSpace = INDEX(CommandLine, " ", 1)
Banner = ""
IF FirstSpace > 0 THEN
   Banner = TRIM(CommandLine[FirstSpace + 1, LEN(CommandLine) - FirstSpace])
END

ToPrinter = 0
IF Banner <> "" THEN
   LastWord = FIELD(Banner, " ", DCOUNT(Banner, " "))
   IF UPCASE(LastWord) = "(P" THEN
      ToPrinter = 1
      IF LEN(Banner) > 2 THEN
         Banner = TRIMB(Banner[1, LEN(Banner) - 2])
      END ELSE
         Banner = ""
      END
   END
END

IF Banner = "" THEN
   CRT "Usage: BLOCK-PRINT text [(P]"
   STOP
END

DIM Glyph(26)
Alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"

Glyph(1)  = ".###./#...#/#...#/#####/#...#/#...#/#...#"
Glyph(2)  = "####./#...#/#...#/####./#...#/#...#/####."
Glyph(3)  = ".####/#..../#..../#..../#..../#..../.####"
Glyph(4)  = "####./#...#/#...#/#...#/#...#/#...#/####."
Glyph(5)  = "#####/#..../#..../####./#..../#..../#####"
Glyph(6)  = "#####/#..../#..../####./#..../#..../#...."
Glyph(7)  = ".####/#..../#..../#.###/#...#/#...#/.###."
Glyph(8)  = "#...#/#...#/#...#/#####/#...#/#...#/#...#"
Glyph(9)  = "#####/..#../..#../..#../..#../..#../#####"
Glyph(10) = "..###/...#./...#./...#./...#./#..#./.##.."
Glyph(11) = "#...#/#..#./#.#../##.../#.#../#..#./#...#"
Glyph(12) = "#..../#..../#..../#..../#..../#..../#####"
Glyph(13) = "#...#/##.##/#.#.#/#...#/#...#/#...#/#...#"
Glyph(14) = "#...#/##..#/##..#/#.#.#/#..##/#..##/#...#"
Glyph(15) = ".###./#...#/#...#/#...#/#...#/#...#/.###."
Glyph(16) = "####./#...#/#...#/####./#..../#..../#...."
Glyph(17) = ".###./#...#/#...#/#...#/#.#.#/#..#./.##.#"
Glyph(18) = "####./#...#/#...#/####./#.#../#..#./#...#"
Glyph(19) = ".####/#..../#..../.###./....#/....#/####."
Glyph(20) = "#####/..#../..#../..#../..#../..#../..#.."
Glyph(21) = "#...#/#...#/#...#/#...#/#...#/#...#/.###."
Glyph(22) = "#...#/#...#/#...#/#...#/#...#/.#.#./..#.."
Glyph(23) = "#...#/#...#/#...#/#...#/#.#.#/##.##/#...#"
Glyph(24) = "#...#/#...#/.#.#./..#../.#.#./#...#/#...#"
Glyph(25) = "#...#/#...#/.#.#./..#../..#../..#../..#.."
Glyph(26) = "#####/....#/...#./..#../.#.../#..../#####"

IF ToPrinter THEN
   PRINTER ON
END

FOR RowNo = 1 TO 7
   OutputLine = ""
   FOR CharNo = 1 TO LEN(Banner)
      Ink = Banner[CharNo, 1]
      LetterNo = INDEX(Alphabet, OCONV(Ink, "MCU"), 1)
      IF LetterNo > 0 AND Ink <> " " THEN
         Mask = FIELD(Glyph(LetterNo), "/", RowNo)
         FOR ColNo = 1 TO 5
            IF Mask[ColNo, 1] = "#" THEN
               OutputLine = OutputLine : Ink
            END ELSE
               OutputLine = OutputLine : " "
            END
         NEXT ColNo
      END ELSE
         IF RowNo = 7 THEN
            OutputLine = OutputLine : "  " : Ink : "  "
         END ELSE
            OutputLine = OutputLine : "     "
         END
      END
      OutputLine = OutputLine : " "
   NEXT CharNo
   IF ToPrinter THEN
      PRINT OutputLine
   END ELSE
      CRT OutputLine
   END
NEXT RowNo

IF ToPrinter THEN
   PRINTER CLOSE
   PRINTER OFF
END

END