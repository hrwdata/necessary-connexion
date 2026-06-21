import NecessaryConnexion.SectionVII.PositiveArgument

namespace NecessaryConnexion.Examples.Billiards

open NecessaryConnexion.SectionVII

/-- One impact event-type and one motion event-type. -/
inductive Event where
  | impact
  | motion
  deriving DecidableEq, Repr

/-- Two impacts are observed, but only the first is followed by motion. -/
inductive Token where
  | impact1
  | motion1
  | impact2
  deriving DecidableEq, Repr

def occurs : Token -> Event -> Prop
  | .impact1, .impact => True
  | .motion1, .motion => True
  | .impact2, .impact => True
  | _, _ => False

def before : Token -> Token -> Prop
  | .impact1, .motion1 => True
  | _, _ => False

def observation : Observation Event Token where
  occurs := occurs
  before := before

theorem singleSuccession :
    SingleSuccession observation Event.impact Event.motion := by
  refine ⟨Token.impact1, Token.motion1, ?_, ?_⟩
  · trivial
  · constructor
    · trivial
    · trivial

theorem notConstantConjunction :
    ¬ ConstantConjunction observation Event.impact Event.motion := by
  intro h
  have hImpact2 := h Token.impact2 (by trivial)
  rcases hImpact2 with ⟨b, hbOccurs, hbBefore⟩
  cases b with
  | impact1 => cases hbOccurs
  | motion1 => cases hbBefore
  | impact2 => cases hbOccurs

/-- A subject with no acquired expectation in the single-case model. -/
def untrainedSubject : HumeSubject Event where
  expects := fun _ _ => False

theorem noHabitTransition :
    ¬ HabitTransition untrainedSubject Event.impact Event.motion := by
  intro h
  exact h

theorem noNecessaryConnexion :
    ¬ NecessaryConnexion untrainedSubject observation Event.impact Event.motion := by
  intro h
  exact notConstantConjunction h.left

end NecessaryConnexion.Examples.Billiards
