import NecessaryConnexion.Examples.Billiards

namespace NecessaryConnexion.SectionVII

theorem singleSuccession_weaker_than_constantConjunction :
    ∃ (Event : Type) (Token : Type) (O : Observation Event Token) (A B : Event),
      SingleSuccession O A B ∧ ¬ ConstantConjunction O A B := by
  refine
    ⟨NecessaryConnexion.Examples.Billiards.Event,
      NecessaryConnexion.Examples.Billiards.Token,
      NecessaryConnexion.Examples.Billiards.observation,
      NecessaryConnexion.Examples.Billiards.Event.impact,
      NecessaryConnexion.Examples.Billiards.Event.motion,
      ?_⟩
  exact
    ⟨NecessaryConnexion.Examples.Billiards.singleSuccession,
      NecessaryConnexion.Examples.Billiards.notConstantConjunction⟩

end NecessaryConnexion.SectionVII
