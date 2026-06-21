# Necessary Connexion

This repository contains a Lean 4 formalization of a narrow reconstruction of
Section VII of Hume's *Enquiry concerning Human Understanding*. The project does
not try to prove Hume's psychology or metaphysics. It formalizes a smaller
claim-set:

- single observed succession is weaker than constant conjunction,
- Hume's first definition of cause is object-side regularity,
- Hume's second definition of cause is succession plus subject expectation,
- necessary connexion is represented as regularity plus habit rather than a
  hidden tie in the object.

The current implementation is intentionally mathlib-free because the core
definitions only need Lean's base language. The result is a small Lean project
whose core claims can be checked with a single build.

## Audience

This repository is for readers who want a compact formal model of Hume's
discussion of causation, especially for teaching, philosophical reconstruction,
or extension into a larger Lean development.

## Prerequisites

Install the Lean toolchain manager `elan`, which provides both `lean` and
`lake`. The pinned compiler version is recorded in `lean-toolchain`.

## Build

```powershell
lake build
```

## Quickstart

After building, the main entrypoint is `NecessaryConnexion.lean`, which imports
the core definitions and the included examples.

## Repository Contents

- `NecessaryConnexion/SectionVII/Observation.lean`
  Core observation, succession, and constant-conjunction vocabulary.
- `NecessaryConnexion/SectionVII/IdeasImpressions.lean`
  A small copy-principle layer for ideas and impressions.
- `NecessaryConnexion/SectionVII/CauseDefinitions.lean`
  Humean cause and necessary-connexion definitions.
- `NecessaryConnexion/SectionVII/InterpretiveBridge.lean`
  The explicit interpretive axiom linking regularity to habit.
- `NecessaryConnexion/Examples/Billiards.lean`
  A finite countermodel where single succession holds but constant conjunction
  fails.
- `NecessaryConnexion/Examples/FlameHeat.lean`
  A positive finite model supporting `Cause1`, `Cause2`, and
  `NecessaryConnexion`.
- `NecessaryConnexion/Examples/VolitionBody.lean`
  A will/body example where one command is followed by motion and another is
  not.
- `NecessaryConnexion/Examples/VolitionIdea.lean`
  A will/idea example separating a successful recollection from a failed one.
- `NecessaryConnexion/Examples/VibrationSound.lean`
  A positive model of Hume's vibration-and-sound example for the two cause
  definitions.

## Validation

The public baseline for this repository is:

```powershell
lake build
```

That command checks the definitions, theorems, and finite examples shipped in
this checkout.

## Source Text

The repository includes a local copy of the source text at
`docs/orig/enquiry-human-understanding`. The formalization and source map focus
on Section VII, paragraphs 48-61. The upstream Project Gutenberg text and its
associated notice material are retained in that file.

## Citation and License

Citation metadata is provided in `CITATION.cff`. The repository is licensed
under Apache-2.0; see `LICENSE`.

See [docs/source_map.md](docs/source_map.md) for the source-to-declaration map
and [docs/walkthrough.md](docs/walkthrough.md) for scope and extension notes.
