Parse ← /◇⊂ ⊜(□≡⊂ ⊓(¤⋕|⊜⋕⊸≠@,) °$"_-_") ⊸≠@\n

# Vertices ? Edges
Corners ← ▽=2 ˙⊜⊃⧻⊢ ⍆♭

# Edges ? Edge Vertices
Neighbors ← ⊡⊚⊸≡(⨬∘¬ ⊸/↥ =) ¤

# Vertices ? Start End Edges
Path ← ⊢path(
  Neighbors ⊙⋅∘
| ≍
)

# Corners ? Vertices
AlignedCorners ← (
  ⟜(√⧻◴♭)              # Vertices EdgeCount ? Vertices
  °⊟₄ ⊸Corners         # C1 C2 C3 C4 Vertices ? Vertices
  =⧻Path⊃(⊙⊙⋅⋅⊙∘|⊙⊙⊙∘) # IsAlight C1 C2 C3 C4 ? C1 C2 C3 C4 Vertices EdgeCount
  ⨬[⊃(⊙⋅⊙◌|⋅⊙⋅∘)]⊟₄    # Corners ? IsAlight C1 C2 C3 C4
)

Middle ← ⊡⌊÷2⊸⧻

Solve ← Middle Path ∩Middle ⊸∩⌟Path°⊟₄ ⊸AlignedCorners Parse

$ 7-8
$ 6-9,8
$ 1-4,6
$ 5-7,6,2
$ 9-2,4
$ 3-1
$ 8-3
⍤⤙≍ [7_8 6_9 6_8 1_4 1_6 5_7 5_6 5_2 9_2 9_4 3_1 8_3] Parse

⍤⤙≍ 2_3_4_7 Corners [7_8 6_9 6_8 1_4 1_6 5_7 5_6 5_2 9_2 9_4 3_1 8_3]

⍤⤙≍ 1_9 Neighbors 4 [7_8 6_9 6_8 1_4 1_6 5_7 5_6 5_2 9_2 9_4 3_1 8_3]
⍤⤙≍ 9_8_1_5 Neighbors 6 [7_8 6_9 6_8 1_4 1_6 5_7 5_6 5_2 9_2 9_4 3_1 8_3]

⍤⤙≍ 4_9_2 Path 4 2 [7_8 6_9 6_8 1_4 1_6 5_7 5_6 5_2 9_2 9_4 3_1 8_3]
⍤⤙≍ 3_8_7 Path 3 7 [7_8 6_9 6_8 1_4 1_6 5_7 5_6 5_2 9_2 9_4 3_1 8_3]
⍤⤙≍ 4_1_6_8_7 Path 4 7 [7_8 6_9 6_8 1_4 1_6 5_7 5_6 5_2 9_2 9_4 3_1 8_3]
⍤⤙≍ 2_5_7_8_3 Path 2 3 [7_8 6_9 6_8 1_4 1_6 5_7 5_6 5_2 9_2 9_4 3_1 8_3]

⍤⤙≍ 2_4_3_7 AlignedCorners [7_8 6_9 6_8 1_4 1_6 5_7 5_6 5_2 9_2 9_4 3_1 8_3]

⍤⤙≍ 2 Middle 1_2_3

$ 7-8
$ 6-9,8
$ 1-4,6
$ 5-7,6,2
$ 9-2,4
$ 3-1
$ 8-3
⍤⤙≍ 6 Solve

Solve
