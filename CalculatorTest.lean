
def add (x y : Int) : Int :=
  -- Something much more complicated in practice...
  x + y

def checkAddTestCase (testCase: String) : Except String Unit :=
  match testCase.splitOn "," |>.map (·.trimAscii) |>.map (·.toNat!) with
  | [a, b, expected] =>
    if add a b == expected then .ok ()
    else .error s!"Failed: {a} + {b} != {expected}"
  | _ => .error "Couldn't parse!"

#eval do
  let contents ← IO.FS.readFile "AdditionTestData.txt"
  let lines := contents.splitOn "\n" |>.filter (· ≠ "")
  for line in lines do
    match checkAddTestCase line with
    | .ok () => pure ()
    | .error e => throw (IO.userError e)
