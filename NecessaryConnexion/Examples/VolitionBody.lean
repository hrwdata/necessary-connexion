import NecessaryConnexion.SectionVII.PositiveArgument

namespace NecessaryConnexion.Examples.VolitionBody

open NecessaryConnexion.SectionVII

/-- A volition to move a limb and the ensuing bodily motion. -/
inductive Event where
  | willMoveArm
  | armMoves
  deriving DecidableEq, Repr

/-- One successful volition and one failed command, modeling Hume's palsy case. -/
inductive Token where
  | will1
  | motion1
  | will2
  deriving DecidableEq, Repr

def occurs : Token -> Event -> Prop
  | .will1, .willMoveArm => True
  | .motion1, .armMoves => True
  | .will2, .willMoveArm => True
  | _, _ => False

def before : Token -> Token -> Prop
  | .will1, .motion1 => True
  | _, _ => False

def observation : Observation Event Token where
  occurs := occurs
  before := before

theorem singleSuccession :
    SingleSuccession observation Event.willMoveArm Event.armMoves := by
  refine ⟨Token.will1, Token.motion1, ?_, ?_⟩
  · trivial
  · constructor
    · trivial
    · trivial

theorem notConstantConjunction :
    ¬ ConstantConjunction observation Event.willMoveArm Event.armMoves := by
  intro h
  have hWill2 := h Token.will2 (by trivial)
  rcases hWill2 with ⟨b, hbOccurs, hbBefore⟩
  cases b with
  | will1 => cases hbOccurs
  | motion1 => cases hbBefore
  | will2 => cases hbOccurs

theorem failedCommand :
    ¬ ∃ b : Token, observation.occurs b Event.armMoves ∧ observation.before Token.will2 b := by
  intro h
  rcases h with ⟨b, hbOccurs, hbBefore⟩
  cases b with
  | will1 => cases hbOccurs
  | motion1 => cases hbBefore
  | will2 => cases hbOccurs

def untrainedSubject : HumeSubject Event where
  expects := fun _ _ => False

theorem noNecessaryConnexion :
    ¬ NecessaryConnexion untrainedSubject observation Event.willMoveArm Event.armMoves := by
  intro h
  exact notConstantConjunction h.left

end NecessaryConnexion.Examples.VolitionBody
