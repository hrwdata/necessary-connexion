import NecessaryConnexion.SectionVII.Observation

namespace NecessaryConnexion.SectionVII

universe u v

/-- Subject-side expectations induced by observed regularities. -/
structure HumeSubject (Event : Type u) where
  expects : Event -> Event -> Prop

/-- Appearance of `A` carries thought to `B`. -/
def HabitTransition
    {Event : Type u}
    (S : HumeSubject Event)
    (A B : Event) : Prop :=
  S.expects A B

/-- Hume's first definition of cause: object-side regularity. -/
def Cause1
    {Event : Type u}
    {Token : Type v}
    (O : Observation Event Token)
    (A B : Event) : Prop :=
  ConstantConjunction O A B

/-- Hume's second definition of cause: succession plus subject expectation. -/
def Cause2
    {Event : Type u}
    {Token : Type v}
    (S : HumeSubject Event)
    (O : Observation Event Token)
    (A B : Event) : Prop :=
  SingleSuccession O A B ∧ HabitTransition S A B

/-- Necessary connexion is regularity plus habit, not hidden object-side glue. -/
def NecessaryConnexion
    {Event : Type u}
    {Token : Type v}
    (S : HumeSubject Event)
    (O : Observation Event Token)
    (A B : Event) : Prop :=
  ConstantConjunction O A B ∧ HabitTransition S A B

end NecessaryConnexion.SectionVII
