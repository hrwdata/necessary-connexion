import NecessaryConnexion.SectionVII.PositiveArgument

namespace NecessaryConnexion.SectionVII

universe u v

/--
Interpretive bridge: repeated regularity is taken to produce the relevant
habitual transition in a subject. This is intentionally an axiom rather than a
theorem of the core relational vocabulary.
-/
axiom habit_of_constant_conjunction
    {Event : Type u}
    {Token : Type v}
    (S : HumeSubject Event)
    (O : Observation Event Token)
    (A B : Event) :
    ConstantConjunction O A B -> HabitTransition S A B

theorem necessary_connexion_of_constant_conjunction
    {Event : Type u}
    {Token : Type v}
    (S : HumeSubject Event)
    (O : Observation Event Token)
    (A B : Event)
    (h : ConstantConjunction O A B) :
    NecessaryConnexion S O A B :=
  necessary_connexion_of_constant_and_habit
    S O A B h (habit_of_constant_conjunction S O A B h)

end NecessaryConnexion.SectionVII
