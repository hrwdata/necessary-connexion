namespace NecessaryConnexion.SectionVII

/-- A named impression used for the copy-principle layer. -/
structure Impression where
  name : String

/-- A named idea whose legitimacy depends on some prior impression. -/
structure Idea where
  name : String

/-- A model of the copy principle kept abstract rather than hard-coded. -/
structure CopyModel where
  copiedFrom : Idea -> Impression -> Prop

/-- An idea is legitimate when it can be traced to some impression. -/
def LegitimateIdea (M : CopyModel) (I : Idea) : Prop :=
  ∃ J : Impression, M.copiedFrom I J

end NecessaryConnexion.SectionVII
