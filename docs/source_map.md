# Source Map

This table maps the implemented Lean declarations to the argumentative structure
of Section VII, paragraphs 48-61, in `docs/orig/enquiry-human-understanding`.

| Paragraphs | Humean claim | Lean declaration(s) | Status | Kind |
| --- | --- | --- | --- | --- |
| 48 | Ambiguity in moral and metaphysical terms motivates careful reconstruction. | `docs/walkthrough.md#scope` | Documented | Scope note |
| 49 | Ideas are clarified by tracing them to impressions. | `SectionVII.CopyModel`, `SectionVII.LegitimateIdea` | Implemented | Definition |
| 50 | A single observed case shows succession, not necessary connexion. | `SectionVII.SingleSuccession`, `Examples.Billiards.singleSuccession`, `Examples.Billiards.notConstantConjunction`, `SectionVII.singleSuccession_weaker_than_constantConjunction` | Implemented | Definition and theorem |
| 51-53 | Volition cases do not automatically reveal hidden power. | `Examples.VolitionBody.singleSuccession`, `Examples.VolitionBody.notConstantConjunction`, `Examples.VolitionIdea.singleSuccession`, `Examples.VolitionIdea.notConstantConjunction` | Implemented | Example and theorem |
| 54 | Familiarity can be mistaken for power. | `SectionVII.HumeSubject`, `SectionVII.HabitTransition` | Implemented | Definition |
| 55-57 | Occasionalism and theology are comparison material, not part of the minimal causal core. | `docs/walkthrough.md#non-goals` | Documented | Non-goal |
| 58 | Events may be conjoined without an observable hidden tie. | `SectionVII.singleSuccession_weaker_than_constantConjunction` | Implemented | Theorem |
| 59 | Repetition plus habit yields the felt source of necessary connexion. | `SectionVII.habit_of_constant_conjunction`, `SectionVII.necessary_connexion_of_constant_conjunction` | Implemented as explicit interpretive axiom | Axiom and theorem |
| 60.1 | First definition of cause: regularity among event-types. | `SectionVII.Cause1`, `SectionVII.cause1_of_constant`, `Examples.FlameHeat.cause1` | Implemented | Definition and theorem |
| 60.2 | Second definition of cause: appearance conveys thought to its usual attendant. | `SectionVII.Cause2`, `SectionVII.cause2_of_succession_and_habit`, `Examples.FlameHeat.cause2` | Implemented | Definition and theorem |
| 60.3 | Regularity and anticipation can be modeled together in an example. | `Examples.VibrationSound.cause1`, `Examples.VibrationSound.cause2`, `Examples.VibrationSound.necessaryConnexion` | Implemented | Example |
| 61 | Final recap: the core positive result is regularity plus habit, not hidden glue. | `SectionVII.NecessaryConnexion`, `SectionVII.necessary_connexion_of_constant_and_habit` | Implemented | Definition and theorem |

## Naming Note

The docs shorten fully qualified names. For example,
`SectionVII.SingleSuccession` abbreviates
`NecessaryConnexion.SectionVII.SingleSuccession`.
