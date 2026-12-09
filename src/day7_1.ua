┌─╴Instruction
  |Exact {X Y}
  |Relative {X Y C}
  |Between {C₁ C₂}

  New ← ⍣(
    ⊙(Exact∩⋕) °$"_ is at _,_"
  | ⊙(Relative∩⋕) °$"_ is _,_ from _"
  | ⊙Between °$"_ is between _ and _"
  )

  Required ← ⍣(
    {} ⋅◌ °Exact
  | ¤□ Relative.C
  | ⊂∩□ °Between
  )

  # Coordinates ? Instruction CoordinateMap
  Resolve ← ⍣(
    ⊙◌⊂ °Exact
  | +⊓⊂(get□) °Relative
  | ÷2+ ∩⌟get °Between
  )
└─╴

Parse ← ∧insert ⊙⊙[] ⊜(∩□Instruction)⊸≠@\n
# Required ? Start Instructions
PostTraversal ← ◴◌⍢(⊂⊃(Instruction.Required°□get ⊙⋅◌|⋅⊙◌|⊂⊙⋅∘) ⊃⊢(↘1)|≠0⧻) ¤□ ⊙{}
# Coordinates ? Required Instructions
ResolveLast ← ⊣∧(insert⟜⊸(Instruction.Resolve°□get)) ⊙¤ ⊙⊙[]
Solve       ← $"_,_" °⊟ ResolveLast ⊸(PostTraversal "SHOVEL") Parse

$ A is at 10606,13707
$ B is +17,-161 from A
$ C is -91,+60 from D
$ E is at 10379,13888
$ G is +0,-0 from H
$ SHOVEL is between F and C
$ F is at 9960,13817
$ D is between E and B
map {"A" "B" "C" "E" "G" "SHOVEL" "F" "D"} Instruction!{
  Exact 10606 13707
  Relative 17 ¯161 "A"
  Relative ¯91 60 "D"
  Exact 10379 13888
  Relative 0 ¯0 "H"
  Between "F" "C"
  Exact 9960 13817
  Between "E" "B"
}
⍤⤙≍ ⊙Parse

⍤⤙≍ {} Instruction!(Required Exact 10606 13707)
⍤⤙≍ {"A"} Instruction!(Required Relative 17 ¯161 "A")
⍤⤙≍ {"F" "C"} Instruction!(Required Between "F" "C")

⍤⤙≍ [10606 13707] Instruction!(Resolve Exact 10606 13707 map {} {})
⍤⤙≍ [10623 13546] Instruction!(Resolve Relative 17 ¯161 "A" map {"A"} [[10606 13707]])
⍤⤙≍ [10614.5 13626.5] Instruction!(Resolve Between "A" "B" map {"A" "B"} [[10606 13707] [10623 13546]])

map {"A" "B" "C" "E" "G" "SHOVEL" "F" "D"} Instruction!{
  Exact 10606 13707
  Relative 17 ¯161 "A"
  Relative ¯91 60 "D"
  Exact 10379 13888
  Relative 0 ¯0 "H"
  Between "F" "C"
  Exact 9960 13817
  Between "E" "B"
}
⍤⤙≍ {"A" "B" "E" "D" "C" "F" "SHOVEL"} PostTraversal "SHOVEL"

map {"A" "B" "C" "E" "G" "SHOVEL" "F" "D"} Instruction!{
  Exact 10606 13707
  Relative 17 ¯161 "A"
  Relative ¯91 60 "D"
  Exact 10379 13888
  Relative 0 ¯0 "H"
  Between "F" "C"
  Exact 9960 13817
  Between "E" "B"
}
⍤⤙≍ [10185 13797] ResolveLast {"A" "B" "E" "D" "C" "F" "SHOVEL"}

$ A is at 10606,13707
$ B is +17,-161 from A
$ C is -91,+60 from D
$ E is at 10379,13888
$ G is +0,-0 from H
$ SHOVEL is between F and C
$ F is at 9960,13817
$ D is between E and B
⍤⤙≍ "10185,13797" Solve

Solve
