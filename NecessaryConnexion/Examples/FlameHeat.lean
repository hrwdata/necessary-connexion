import NecessaryConnexion.SectionVII.PositiveArgument

namespace NecessaryConnexion.Examples.FlameHeat

open NecessaryConnexion.SectionVII

inductive Event where
  | flame
  | heat
  deriving DecidableEq, Repr

inductive Token where
  | flame1
  | heat1
  | flame2
  | heat2
  deriving DecidableEq, Repr

def occurs : Token -> Event -> Prop
  | .flame1, .flame => True
  | .heat1, .heat => True
  | .flame2, .flame => True
  | .heat2, .heat => True
  | _, _ => False

def before : Token -> Token -> Prop
  | .flame1, .heat1 => True
  | .flame2, .heat2 => True
  | _, _ => False

def observation : Observation Event Token where
  occurs := occurs
  before := before

def subject : HumeSubject Event where
  expects := fun A B => A = Event.flame ∧ B = Event.heat

theorem singleSuccession :
    SingleSuccession observation Event.flame Event.heat := by
  refine ⟨Token.flame1, Token.heat1, ?_, ?_⟩
  · trivial
  · constructor
    · trivial
    · trivial

theorem constantConjunction :
    ConstantConjunction observation Event.flame Event.heat := by
  intro a hOccurs
  cases a with
  | flame1 =>
      exact ⟨Token.heat1, by trivial, by trivial⟩
  | heat1 =>
      cases hOccurs
  | flame2 =>
      exact ⟨Token.heat2, by trivial, by trivial⟩
  | heat2 =>
      cases hOccurs

theorem habitTransition :
    HabitTransition subject Event.flame Event.heat := by
  exact And.intro rfl rfl

theorem cause1 :
    Cause1 observation Event.flame Event.heat :=
  cause1_of_constant observation Event.flame Event.heat constantConjunction

theorem cause2 :
    Cause2 subject observation Event.flame Event.heat :=
  cause2_of_succession_and_habit
    subject observation Event.flame Event.heat singleSuccession habitTransition

theorem necessaryConnexion :
    NecessaryConnexion subject observation Event.flame Event.heat :=
  necessary_connexion_of_constant_and_habit
    subject observation Event.flame Event.heat constantConjunction habitTransition

end NecessaryConnexion.Examples.FlameHeat
