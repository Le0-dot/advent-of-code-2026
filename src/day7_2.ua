┌─╴Instruction
  |Exact {C X Y}
  |Relative {C X Y R}
  |Between {C B₁ B₂}

  New ← ⍣(
    Exact ⊙∩⋕ °$"_ is at _,_"
  | Relative ⊙∩⋕ °$"_ is _,_ from _"
  | Between °$"_ is between _ and _"
  )

  Points ← ⍣(
    {⊙⋅◌} °Exact
  | {⊙⋅⋅∘} °Relative
  | {°Between}
  )

  LHS ↚ ⍣(
    ≡◇≍¤ Exact.C
  | -∩⌟(≡◇≍¤)⊃Relative.R Relative.C
  | +-×2 ∩₃⌟(≡◇≍¤) °Between
  )
  RHS ↚ ℂ⍣(
    ⊃Exact.Y Exact.X
  | ⊃Relative.Y Relative.X
  | 0 0 ◌
  )

  # Instruction Columns
  Row ← ⊂⊃(LHS|RHS)
└─╴

Parse ← ⊜(□Instruction)⊸≠@\n

# ? A B
SetIntersection ← ▽⊸≡∊ ¤

# ? B A
SetDifference ← ▽¬⊸≡∊ ¤

# ? Instructions Start
RequiredMask ← (
  ⊓⍚Instruction.Points(¤□) ⊙⊙[]
  ¤⤚(
    ⍢(⊙(⊃↙↘1)
      ◡≡(≠0⧻◇SetIntersection⊙¤)
      ⊃(▽¬
      | ⊂ ▽¬⤚≡≍ ◴/◇⊂ ▽
      | ⊂⋅⋅⊙⋅∘
      )
    | ≠0⋅⧻
    )
    ⋅⋅∘
  )
  ≡(≠0⧻◇SetIntersection)
)

EchelonFormColumns ← ◴⍆∧(⊂◇Instruction.Points) ⊙{}
# ? Instructions Columns
EchelonForm ← ≡◇Instruction.Row ⊙¤

# Gauss-Jordan elimination with a row pointer: a column with no usable pivot
# (free variable) is skipped and does not consume a row.
# Helpers take: c r M (c on top) where c = column, r = next pivot row, M = matrix.
GJCol   ← ⊡⊃(∘|⋅⋅⍉)         # column c
GJMask  ← ≥⊃(⋅∘|⋅⋅(⇡⧻))     # rows >= r
GJMags  ← ×⊃(⌵GJCol|GJMask) # |column c| below the pointer
GJP     ← ⊢⍖GJMags          # best pivot row
GJFound ← >1e¯9/↥GJMags     # any usable pivot?
GJIsR   ← =⊃(⋅∘|⋅⋅(⇡⧻))     # mask of row r
GJRow   ← ⊡⊃(⋅∘|⋅⋅∘)        # row r
GJPivot ← ⊡⊃(∘|GJRow)       # M[r][c]
GJSwap  ← ⍜⊏⇌ ⊃(⊟⊃(⋅∘|GJP)|⋅⋅∘)
GJNorm  ← ÷⊃(+1×⊃(-1 GJPivot|GJIsR)|⋅⋅∘)
GJElim  ← -⊃(⊞×⊃(×⊃(¬GJIsR|GJCol)|GJRow)|⋅⋅∘)
GJDo    ← ⊃(+1⋅∘|⋅⋅∘) ⊃(∘|⋅∘|GJElim) ⊃(∘|⋅∘|GJNorm) ⊃(∘|⋅∘|GJSwap)
GJSkip  ← ⊃(⋅∘|⋅⋅∘)
GJStep  ← ⨬(GJSkip|GJDo) ⊃(GJFound|∘|⋅∘|⋅⋅∘)
# ? EchelonForm
GaussianJordanElimination ← ◌∧GJStep ⊃(⇡-1⧻⊢|0|∘)

Solve ← (
  ◡˜RequiredMask ⊙Parse
  ⊃(⋅⊙◌|⟜EchelonFormColumns ▽ ⊙⋅∘)
  ⊓⌟(≡◇≍ ¤)(GaussianJordanElimination EchelonForm)
  ˜$"_,_" °ℂ⊣⊡⊃(⊢⊚=1⊡⊙⍉⊢⊚|⋅∘)
)

$ A is at 10606,13707
$ B is +17,-161 from A
$ C is -91,+60 from D
$ E is at 10379,13888
$ G is +0,-0 from H
$ SHOVEL is between F and C
$ F is at 9960,13817
$ D is between E and B
Solve "SHOVEL"
⍤⤙≍ "13797,10185"

$ A is at 10606,13707
$ B is +17,-161 from A
$ C is -91,+60 from D
$ E is at 10379,13888
$ G is +0,-0 from H
$ SHOVEL is between F and C
$ F is at 9960,13817
$ D is between E and B
Parse
⍤⤙≍ Instruction!{
  Exact "A" 10606 13707
  Relative "B" 17 ¯161 "A"
  Relative "C" ¯91 60 "D"
  Exact "E" 10379 13888
  Relative "G" 0 ¯0 "H"
  Between "SHOVEL" "F" "C"
  Exact "F" 9960 13817
  Between "D" "E" "B"
}

⍤⤙≍ {"A"} Instruction!(Points Exact) "A" 10606 13707
⍤⤙≍ {"B" "A"} Instruction!(Points Relative) "B" 17 ¯161 "A"
⍤⤙≍ {"SHOVEL" "F" "C"} Instruction!(Points Between) "SHOVEL" "F" "C"

⍤⤙≍ [1 0 0 0 ℂ 13707 10606] Instruction!(Row Exact) "A" 10606 13707 {"A" "B" "C" "D"}
⍤⤙≍ [¯1 1 0 0 ℂ ¯161 17] Instruction!(Row Relative) "B" 17 ¯161 "A" {"A" "B" "C" "D"}
⍤⤙≍ [1 1 ¯2 0 ℂ 0 0] Instruction!(Row Between) "C" "A" "B" {"A" "B" "C" "D"}

{"A" "B" "C"}
Instruction!{
  Exact "A" 10606 13707
  Relative "B" 17 ¯161 "A"
  Between "C" "A" "B"
}
⍤⤙≍ [[1 0 0 ℂ13707 10606] [¯1 1 0 ℂ ¯161 17] [1 1 ¯2 ℂ 0 0]] EchelonForm

⍤⤙≍ [1_0_0_5 0_1_0_3 0_0_1_¯2] GaussianJordanElimination [1_1_1_6 0_2_5_¯4 2_5_¯1_27]

Solve "X"
