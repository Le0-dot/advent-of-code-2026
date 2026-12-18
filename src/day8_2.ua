Parse ← ⊙∩⋕ °$"Seed: _\nPassword start: _\nPassword length: _"

# ? InitialLength Position 
DetermineStep ← ⌈÷2-1√+1×8-
# ? Step InitialLength
LengthAt ← +÷2×⊸+1
# ? InitialLength Position
PreviousShift ← +⟜(⌵-LengthAt)◡DetermineStep
# ? InitialLength Position
ShiftInSeed ← ◌ ⍢(⟜PreviousShift|>)

Solve ← (
  Parse
  ⊙⊙⇡
  ⟜⊓(¤⧻)(++100000000000000)
  ⊙≡ShiftInSeed
  ⊙(-1)
  ˜⊏
)

$ Seed: abcde
$ Password start: 60
$ Password length: 8
⍤⤙≍ {"abcde" 60 8} {Parse}

⍤⤙≍ [1 2 2 3 3 3 4 4 4 4] ≡DetermineStep ¤5 +5⇡₁10
⍤⤙≍ +5[1 3 6 10 15 21 28 36 45 55] ≡LengthAt ⇡₁10 ¤5
⍤⤙≍ 16 PreviousShift 5 66
⍤⤙≍ 5 ShiftInSeed 5 66

$ Seed: abcde
$ Password start: 60
$ Password length: 8
⍤⤙≍ "edebcaac" Solve

Solve
