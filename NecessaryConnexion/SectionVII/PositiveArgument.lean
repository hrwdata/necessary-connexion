import NecessaryConnexion.SectionVII.CauseDefinitions

namespace NecessaryConnexion.SectionVII

universe u v

theorem cause1_of_constant
    {Event : Type u}
    {Token : Type v}
    (O : Observation Event Token)
    (A B : Event)
    (h : ConstantConjunction O A B) :
    Cause1 O A B :=
  h

theorem cause2_of_succession_and_habit
    {Event : Type u}
    {Token : Type v}
    (S : HumeSubject Event)
    (O : Observation Event Token)
    (A B : Event)
    (hSuccession : SingleSuccession O A B)
    (hHabit : HabitTransition S A B) :
    Cause2 S O A B :=
  And.intro hSuccession hHabit

theorem necessary_connexion_of_constant_and_habit
    {Event : Type u}
    {Token : Type v}
    (S : HumeSubject Event)
    (O : Observation Event Token)
    (A B : Event)
    (hConstant : ConstantConjunction O A B)
    (hHabit : HabitTransition S A B) :
    NecessaryConnexion S O A B :=
  And.intro hConstant hHabit

theorem cause1_of_necessary_connexion
    {Event : Type u}
    {Token : Type v}
    (S : HumeSubject Event)
    (O : Observation Event Token)
    (A B : Event)
    (h : NecessaryConnexion S O A B) :
    Cause1 O A B :=
  h.left

end NecessaryConnexion.SectionVII
