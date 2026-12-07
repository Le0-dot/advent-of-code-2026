┌─╴Button
  |Append {A}
  |Multiply {A}
  |Divide {A}
  |Replace {A B}
  |Octal
  |Backspace

  New ← ⍣(
    Octal °"[oct]"
  | Backspace °"[bksp]"
  | Multiply ⋕°$"[*_]"
  | Divide ⋕°$"[/_]"
  | Replace ∩⋕°$"[_->_]"
  | Append ⋕°$"[_]"
  )

  # State ? Button State 
  Press ← ⨬(⋅∘|⊙◌)⊸<10000⊸⍣(
    +⊓(°Append|×10)
  | × °Multiply
  | ⌊÷ °Divide
  | ⍜⊥₁₀(⍜˜▽◌ ⟜= ⍣(¤0 °[]|∘)) ⊃(⋅⋅∘|⊙⊙◌) °Replace
  | °⊥₁₀⊥₈ °Octal
  | ⌊÷10 °Backspace
  )°□
└─╴

Parse ← ⊜(□Button)⊸≠@ 

# New ? Buttons States
Descend ← ▽¬⊸∊ ⊃(⋅∘|◴♭⊞Button.Press)

# Buttons New Old ? Buttons New Old
Step ← ⊃⟜Descend(⋅∘) ⊙⊂

Solve ← /+ ⋅◌ ⍢Step(>0⧻◌) ⊙([0][]) Parse

⍤⤙≍ (Button.Append 9) Button "[9]"
⍤⤙≍ (Button.Multiply 9) Button "[*9]"
⍤⤙≍ (Button.Divide 2) Button "[/2]"
⍤⤙≍ (Button.Replace 1 9) Button "[1->9]"
⍤⤙≍ Button.Octal Button "[oct]"
⍤⤙≍ Button.Backspace Button "[bksp]"

Parse "[9] [*9] [/2] [1->9] [oct] [bksp]"
{(Button.Append 9) (Button.Multiply 9) (Button.Divide 2) (Button.Replace 1 9) Button.Octal Button.Backspace}
⍤⤙≍

[0]
{(Button.Append 9) (Button.Multiply 9) (Button.Divide 2) (Button.Replace 1 9) Button.Octal Button.Backspace}
⍤⤙≍ [9] Descend

⍤⤙≍ 5 Button.Press Button.Append 5 0
⍤⤙≍ 15 Button.Press Button.Append 5 1
⍤⤙≍ 1111 Button.Press Button.Append 5 1111

⍤⤙≍ 0 Button.Press Button.Multiply 5 0
⍤⤙≍ 5 Button.Press Button.Multiply 5 1
⍤⤙≍ 5000 Button.Press Button.Multiply 2 5000

⍤⤙≍ 0 Button.Press Button.Divide 5 0
⍤⤙≍ 1 Button.Press Button.Divide 5 5
⍤⤙≍ 1 Button.Press Button.Divide 5 9

⍤⤙≍ 0 Button.Press Button.Replace 1 5 0
⍤⤙≍ 505 Button.Press Button.Replace 1 5 101
⍤⤙≍ 5 Button.Press Button.Replace 0 5 0
⍤⤙≍ 151 Button.Press Button.Replace 0 5 101

⍤⤙≍ 0 Button.Press Button.Octal 0
⍤⤙≍ 173 Button.Press Button.Octal 123
⍤⤙≍ 9999 Button.Press Button.Octal 9999

⍤⤙≍ 0 Button.Press Button.Backspace 0
⍤⤙≍ 12 Button.Press Button.Backspace 123

⍤⤙≍ 35332647 Solve "[9] [*9] [/2] [1->9] [oct] [bksp]"

# Solve
