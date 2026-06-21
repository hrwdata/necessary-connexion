# Walkthrough

## Scope

This project formalizes a small, source-audited reconstruction of Hume's
argument in Section VII of the *Enquiry concerning Human Understanding*. The
implementation is intentionally modest. It gives Lean definitions and finite
models for succession, constant conjunction, subject expectation, two
definitions of cause, and necessary connexion.

The project does **not** attempt to prove that Hume's psychology is derivable
from pure logic. Where the argument needs a philosophical bridge from repeated
regularity to habit, that bridge is kept explicit in
`SectionVII.InterpretiveBridge`.

## What Builds Now

- The core observation vocabulary in `SectionVII.Observation`.
- A copy-principle layer in `SectionVII.IdeasImpressions`.
- Object-side and subject-side cause definitions in
  `SectionVII.CauseDefinitions`.
- A finite billiards countermodel in `Examples.Billiards`.
- A finite flame/heat model in `Examples.FlameHeat`.

## Non-goals

- No theorem claims that hidden metaphysical power is observed in the object.
- No theorem derives habit from pure logic without an extra assumption.
- No occasionalist or theological comparison theory is built into the core.
- No novelty claim is made about the broader literature.

## Next Extensions

If you want to extend the project, the most natural next files are:

1. `Examples/VolitionBody.lean` for the will/body case.
2. `Examples/VolitionIdea.lean` for the will/idea case.
3. A similarity relation on event-types if you want to model Hume's language
   about "similar objects" more directly than simple event-type equality.
