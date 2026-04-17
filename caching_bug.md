### Prerequisites

* [X] Check that your issue is not already filed:
      https://github.com/leanprover/lean4/issues
* [X] Reduce the issue to a minimal, self-contained, reproducible test case.
      Avoid dependencies to Mathlib or Batteries.
* [ ] Test your test case against the latest nightly release, for example on
      https://live.lean-lang.org/#project=lean-nightly
      (You can also use the settings there to switch to “Lean nightly”)

### Description

[Clear and concise description of the issue]

### Context

[Broader context that the issue occurred in. If there was any prior discussion on [the Lean Zulip](https://leanprover.zulipchat.com), link it here as well.]

### Steps to Reproduce

1. Create a file called `CalculatorTest.lean` containing:

```lean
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
```

2. Create a file called `
3.

**Expected behavior:** [Clear and concise description of what you expect to happen]

**Actual behavior:** [Clear and concise description of what actually happens]

### Versions

[Output of `#version` or `#eval Lean.versionString`]
[OS version, if not using live.lean-lang.org.]

### Additional Information

[Additional information, configuration or data that might be necessary to reproduce the issue]

### Impact

Add :+1: to [issues you consider important](https://github.com/leanprover/lean4/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc). If others are impacted by this issue, please ask them to add :+1: to it.
