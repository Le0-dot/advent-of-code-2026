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
  Press ← ⍣(
    +⊓(°Append|×10)
  | × °Multiply
  | ⌊÷ °Divide
  | ⍜⊥₁₀(⍜˜▽◌ ⟜= ⍣(¤0 °[]|∘)) ⊃(⋅⋅∘|⊙⊙◌) °Replace
  | °⊥₁₀⊥₈ °Octal
  | ⌊÷10 °Backspace
  )
└─╴

Parse        ← ⊜(□Button)⊸≠@ 
Combinations ← ♭₂ ˙⊞⊂₃ ⇡⧻
Execute      ← ∧(Button.Press °□) ⊙0 ⊏
Solve        ← /+◴ ≡Execute ⊃Combinations¤ Parse

⍤⤙≍ (Button.Append 9) Button "[9]"
⍤⤙≍ (Button.Multiply 9) Button "[*9]"
⍤⤙≍ (Button.Divide 2) Button "[/2]"
⍤⤙≍ (Button.Replace 1 9) Button "[1->9]"
⍤⤙≍ Button.Octal Button "[oct]"
⍤⤙≍ Button.Backspace Button "[bksp]"

Parse "[9] [*9] [/2] [1->9] [oct] [bksp]"
{(Button.Append 9) (Button.Multiply 9) (Button.Divide 2) (Button.Replace 1 9) Button.Octal Button.Backspace}
⍤⤙≍

⍤⤙≍ 5 Button.Press Button.Append 5 0
⍤⤙≍ 15 Button.Press Button.Append 5 1

⍤⤙≍ 0 Button.Press Button.Multiply 5 0
⍤⤙≍ 5 Button.Press Button.Multiply 5 1

⍤⤙≍ 0 Button.Press Button.Divide 5 0
⍤⤙≍ 1 Button.Press Button.Divide 5 5
⍤⤙≍ 1 Button.Press Button.Divide 5 9

⍤⤙≍ 0 Button.Press Button.Replace 1 5 0
⍤⤙≍ 505 Button.Press Button.Replace 1 5 101
⍤⤙≍ 5 Button.Press Button.Replace 0 5 0
⍤⤙≍ 151 Button.Press Button.Replace 0 5 101

⍤⤙≍ 0 Button.Press Button.Octal 0
⍤⤙≍ 173 Button.Press Button.Octal 123

⍤⤙≍ 0 Button.Press Button.Backspace 0
⍤⤙≍ 12 Button.Press Button.Backspace 123

⍤⤙≍ 4268 Solve "[9] [*9] [/2] [1->9] [oct] [bksp]"

Solve
