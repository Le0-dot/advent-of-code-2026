Parse ← ⊙∩⋕ °$"Seed: _\nPassword start: _\nPassword length: _"

# ? N Prev 
Step ← ˜⊂⇌⊸⊏ -1˙(+⇡)

# ? Seed Length
Password ← ⋅⊙◌ ⍢(+1⟜Step|>⧻◌) 1

Solve ← ˜↙˜↘Password ⊙⊃(+|-1 ⊙∘) Parse

$ Seed: abcde
$ Password start: 60
$ Password length: 8
⍤⤙≍ {"abcde" 60 8} {Parse}

⍤⤙≍ "abcdea" Step 1 "abcde"
⍤⤙≍ "abcdeacb" Step 2 "abcdea"
⍤⤙≍ "abcdeacbedc" Step 3 "abcdeacb"
⍤⤙≍ "abcdeacbedccaed" Step 4 "abcdeacbedc"
⍤⤙≍ "abcdeacbedccaedebcae" Step 5 "abcdeacbedccaed"

⍤⤙≍ "abcde" Password "abcde" 0
⍤⤙≍ "abcde" Password "abcde" 1
⍤⤙≍ "abcde" Password "abcde" 2
⍤⤙≍ "abcde" Password "abcde" 3
⍤⤙≍ "abcde" Password "abcde" 4
⍤⤙≍ "abcde" Password "abcde" 5
⍤⤙≍ "abcdea" Password "abcde" 6
⍤⤙≍ "abcdeacb" Password "abcde" 7
⍤⤙≍ "abcdeacb" Password "abcde" 8
⍤⤙≍ "abcdeacbedc" Password "abcde" 9
⍤⤙≍ "abcdeacbedc" Password "abcde" 10
⍤⤙≍ "abcdeacbedc" Password "abcde" 11
⍤⤙≍ "abcdeacbedccaed" Password "abcde" 12
⍤⤙≍ "abcdeacbedccaed" Password "abcde" 13
⍤⤙≍ "abcdeacbedccaed" Password "abcde" 14
⍤⤙≍ "abcdeacbedccaed" Password "abcde" 15

$ Seed: abcde
$ Password start: 60
$ Password length: 8
⍤⤙≍ "dceacbed" Solve

Solve
