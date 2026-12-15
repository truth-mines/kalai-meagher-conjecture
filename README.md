# Kalai–Meagher Conjecture for Intersecting Families of Polygon Triangulations

Standalone Lean 4.35.0 formalization resolving the **Kalai–Meagher Conjecture** (Kalai 2012;
Meagher; see Imre Leader and Ta Sheng Tan, *Some results on intersecting families of triangulations*,
`arXiv:2610.39116v1`) for intersecting families of triangulations of a convex `n`-gon across all
`n ≥ 4`, with full ear-star uniqueness.

## Statements (`Challenge.lean`)

For every `n ≥ 4`, `EarIntersectingTriangulations.Triangulation n` is the type of triangulations of
a convex `n`-gon (pairwise non-crossing `(n - 3)`-element sets of internal chords `Chord n`).
A family `F : Finset (Triangulation n)` is *intersecting* (`KalaiMeagher.Intersecting F`) if every
two distinct triangulations in `F` share at least one internal chord.

The two Palomar Comparator-checked headline theorems in [`Challenge.lean`](Challenge.lean) are:

1. `KalaiMeagher.intersecting_card_le`: for every `4 ≤ n` and every intersecting family
   `F : Finset (Triangulation n)`,
   `F.card ≤ catalan (n - 3)` (equal to `T_{n - 1}`, the number of triangulations of an `(n - 1)`-gon).
2. `KalaiMeagher.intersecting_card_eq_iff`: for every `4 ≤ n` and every intersecting family
   `F : Finset (Triangulation n)`,
   `F.card = catalan (n - 3)` if and only if there exists an ear chord `e : Chord n`
   (`EarIntersectingTriangulations.IsEar e`) such that `F` is the full ear-star of `e`
   (`EarIntersectingTriangulations.IsEarStar e F`).

### Scope and prior results

- Covers all `n ≥ 4` and arbitrary shared internal chords (not restricted to ear chords).
- Builds on the ear-intersecting base case registered in the Palomar Registry as
  [`PALOMAR-2026-12-06-000008`](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-06-000008&version=1)
  (`truth-mines/ear-intersecting-triangulations`).
- Prior literature proved the general bound for `n ≤ 7` and verified it computationally through
  `n = 9` (Olarte, Santos, Spreer, and Stump, `arXiv:1710.02518`), and established the asymptotic
  ear-intersecting bound `T_{n - 1} + T_{n - 3}` (Leader and Tan, `arXiv:2610.39116v1`).
- Every proof uses only the three standard Lean axioms (`propext`, `Classical.choice`,
  `Quot.sound`), with zero `sorry` outside `Challenge.lean` and zero `native_decide`.

## Provenance

The full Kalai–Meagher proof (`KalaiMeagher.lean` and `KalaiMeagher/*.lean`) was contributed under
the MIT license by an anonymous external contributor (developed with Astra 6.2/6.3 and formalized
in Lean 4 with Sol 6.2), building on the ear-intersecting base library
(`EarIntersectingTriangulations/`, authored by Toru Tanaka). Toru Tanaka maintains this standalone
package.

## Module index

- `Challenge.lean`: minimal Mathlib-only definitions (`Chord`, `ChordsCross`, `IsEar`,
  `Triangulation`, `IsEarStar`, `Intersecting`) and the two compared theorem statements
  (`KalaiMeagher.intersecting_card_le`, `KalaiMeagher.intersecting_card_eq_iff`).
- `Solution.lean`: entrypoint importing `KalaiMeagher` with complete proofs of both headline
  theorems.
- `EarIntersectingTriangulations/ChallengeDefs.lean`: shared definitions byte-identical to
  `Challenge.lean`.
- `EarIntersectingTriangulations/{CatalanWeights,CrossIntersection,KruskalBounds,Polygon,EarCompression,Main}.lean`:
  base library proving the exact ear-intersecting theorem (`PALOMAR-2026-12-06-000008`).
- `KalaiMeagher/{BlockWalk,PathCertificateData,IntervalCertificateData}.lean`: supporting
  block-walk identities and finite kernel-checked certificate tables.
- `KalaiMeagher.lean`: proofs of `KalaiMeagher.intersecting_card_le` and
  `KalaiMeagher.intersecting_card_eq_iff`.
- `comparator.json`: Palomar Comparator configuration for both headline theorems.
- `formalization.yaml`: structured metadata, citations, and provenance.

## Verification

```bash
lake exe cache get
lake build Challenge Solution
```
