import NecessaryConnexion.SectionVII.PositiveArgument

namespace NecessaryConnexion.Examples.VibrationSound

open NecessaryConnexion.SectionVII

/-- The string-vibration example attached to Hume's second definition of cause. -/
inductive Event where
  | vibration
  | sound
  deriving DecidableEq, Repr

inductive Token where
  | vibration1
  | sound1
  | vibration2
  | sound2
  deriving DecidableEq, Repr

def occurs : Token -> Event -> Prop
  | .vibration1, .vibration => True
  | .sound1, .sound => True
  | .vibration2, .vibration => True
  | .sound2, .sound => True
  | _, _ => False

def before : Token -> Token -> Prop
  | .vibration1, .sound1 => True
  | .vibration2, .sound2 => True
  | _, _ => False

def observation : Observation Event Token where
  occurs := occurs
  before := before

def subject : HumeSubject Event where
  expects := fun A B => A = Event.vibration ∧ B = Event.sound

theorem singleSuccession :
    SingleSuccession observation Event.vibration Event.sound := by
  refine ⟨Token.vibration1, Token.sound1, ?_, ?_⟩
  · trivial
  · constructor
    · trivial
    · trivial

theorem constantConjunction :
    ConstantConjunction observation Event.vibration Event.sound := by
  intro a hOccurs
  cases a with
  | vibration1 =>
      exact ⟨Token.sound1, by trivial, by trivial⟩
  | sound1 =>
      cases hOccurs
  | vibration2 =>
      exact ⟨Token.sound2, by trivial, by trivial⟩
  | sound2 =>
      cases hOccurs

theorem habitTransition :
    HabitTransition subject Event.vibration Event.sound := by
  exact And.intro rfl rfl

theorem cause1 :
    Cause1 observation Event.vibration Event.sound :=
  cause1_of_constant observation Event.vibration Event.sound constantConjunction

theorem cause2 :
    Cause2 subject observation Event.vibration Event.sound :=
  cause2_of_succession_and_habit
    subject observation Event.vibration Event.sound singleSuccession habitTransition

theorem necessaryConnexion :
    NecessaryConnexion subject observation Event.vibration Event.sound :=
  necessary_connexion_of_constant_and_habit
    subject observation Event.vibration Event.sound constantConjunction habitTransition

end NecessaryConnexion.Examples.VibrationSound
