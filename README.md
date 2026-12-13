# paradigms

Programming paradigms practice project.

## Running

| Language | File | Run |
|---|---|---|
| Pascal | `.pas` | `fpc prog.pas && ./prog` |
| Fortran | `.f90` | `gfortran prog.f90 -o prog && ./prog` |
| Prolog | `.pl` | `swipl prog.pl` (then type queries) |
| Mercury | `.m` | `mmc --make prog && ./prog` |
| Haskell | `.hs` | `runghc prog.hs` (or `ghci prog.hs`) |
| Lisp | `.lisp` | `sbcl --script prog.lisp` |
| Swift | `.swift` | `swift prog.swift` |
| JavaScript | `.js` | `node prog.js` |
| JavaScript (page) | `.html` | `xdg-open prog.html` |
| Visual Basic | `.vb` | `dotnet new console -lang VB -o prog && cd prog && dotnet run` |
| Ada | `.adb` | `gnatmake prog.adb && ./prog` |
| Python | `.py` | `python3 prog.py` |

Mercury: the name after `:- module` must match the file name.
