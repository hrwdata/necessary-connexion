import NecessaryConnexion.SectionVII.PositiveArgument

namespace NecessaryConnexion.Examples.VolitionIdea

open NecessaryConnexion.SectionVII

/-- A volition to summon an idea and the appearance of that idea. -/
inductive Event where
  | willRecall
  | ideaOccurs
  deriving DecidableEq, Repr

/-- One successful recollection and one failed attempt. -/
inductive Token where
  | will1
  | idea1
  | will2
  deriving DecidableEq, Repr

def occurs : Token -> Event -> Prop
  | .will1, .willRecall => True
  | .idea1, .ideaOccurs => True
  | .will2, .willRecall => True
  | _, _ => False

def before : Token -> Token -> Prop
  | .will1, .idea1 => True
  | _, _ => False

def observation : Observation Event Token where
  occurs := occurs
  before := before

theorem singleSuccession :
    SingleSuccession observation Event.willRecall Event.ideaOccurs := by
  refine ⟨Token.will1, Token.idea1, ?_, ?_⟩
  · trivial
  · constructor
    · trivial
    · trivial

theorem notConstantConjunction :
    ¬ ConstantConjunction observation Event.willRecall Event.ideaOccurs := by
  intro h
  have hWill2 := h Token.will2 (by trivial)
  rcases hWill2 with ⟨b, hbOccurs, hbBefore⟩
  cases b with
  | will1 => cases hbOccurs
  | idea1 => cases hbBefore
  | will2 => cases hbOccurs

def untrainedSubject : HumeSubject Event where
  expects := fun _ _ => False

theorem noNecessaryConnexion :
    ¬ NecessaryConnexion untrainedSubject observation Event.willRecall Event.ideaOccurs := by
  intro h
  exact notConstantConjunction h.left

end NecessaryConnexion.Examples.VolitionIdea
