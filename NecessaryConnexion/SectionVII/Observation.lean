namespace NecessaryConnexion.SectionVII

universe u v

/-- Observed tokens, their event-types, and a precedence relation. -/
structure Observation (Event : Type u) (Token : Type v) where
  occurs : Token -> Event -> Prop
  before : Token -> Token -> Prop

/-- A single observed instance of an `A` token before a `B` token. -/
def SingleSuccession
    {Event : Type u}
    {Token : Type v}
    (O : Observation Event Token)
    (A B : Event) : Prop :=
  ∃ a b : Token, O.occurs a A ∧ O.occurs b B ∧ O.before a b

/-- Every observed `A` token is followed by some observed `B` token. -/
def AlwaysFollowedBy
    {Event : Type u}
    {Token : Type v}
    (O : Observation Event Token)
    (A B : Event) : Prop :=
  ∀ a : Token, O.occurs a A -> ∃ b : Token, O.occurs b B ∧ O.before a b

/-- Minimal object-side regularity for Hume's first definition of cause. -/
def ConstantConjunction
    {Event : Type u}
    {Token : Type v}
    (O : Observation Event Token)
    (A B : Event) : Prop :=
  AlwaysFollowedBy O A B

end NecessaryConnexion.SectionVII
