module

public import Mathlib.Combinatorics.Enumerative.Catalan.Basic
public import Mathlib.Data.Finset.Card

/-!
# Shared Core Definitions for the Kalai–Meagher Conjecture

Minimal Mathlib-only definitions referenced by the headline theorems in `Challenge.lean`.
Keep imports and declarations byte-identical with `Challenge.lean`.
-/

set_option autoImplicit false

@[expose] public section

namespace EarIntersectingTriangulations

/-- An internal chord (diagonal) of a convex `sides`-gon with vertices `Fin sides` in cyclic
order, represented canonically by endpoints `lo < hi` that are not cyclically adjacent
(`lo.val + 2 ≤ hi.val` and `hi.val + 1 < lo.val + sides`). -/
structure Chord (sides : ℕ) where
  lo : Fin sides
  hi : Fin sides
  lo_add_pair_le : lo.val + 2 ≤ hi.val
  hi_add_succ_lt : hi.val + 1 < lo.val + sides

/-- Two internal chords of a convex `sides`-gon cross if their endpoints strictly alternate in
cyclic order. -/
def ChordsCross {sides : ℕ} (chordA chordB : Chord sides) : Prop :=
  (chordA.lo.val < chordB.lo.val ∧ chordB.lo.val < chordA.hi.val ∧ chordA.hi.val < chordB.hi.val) ∨
  (chordB.lo.val < chordA.lo.val ∧ chordA.lo.val < chordB.hi.val ∧ chordB.hi.val < chordA.hi.val)

/-- A chord of a convex `sides`-gon is an *ear* (cuts off a single apex vertex) if its endpoints
lie at cyclic distance `2`: either `chord.hi = chord.lo + 2` or `chord.lo + sides = chord.hi + 2`. -/
def IsEar {sides : ℕ} (chord : Chord sides) : Prop :=
  chord.hi.val = chord.lo.val + 2 ∨ chord.lo.val + sides = chord.hi.val + 2

/-- A triangulation of a convex `sides`-gon: a set of `sides - 3` pairwise non-crossing internal
chords. -/
def Triangulation (sides : ℕ) : Type :=
  { chords : Finset (Chord sides) //
    chords.card = sides - 3 ∧
      ∀ chordA ∈ chords, ∀ chordB ∈ chords, ¬ ChordsCross chordA chordB }

/-- A family `fam` of triangulations of a convex `sides`-gon is the *full ear-star* of a chord
`ear` if `fam` consists of exactly every triangulation containing `ear`. -/
def IsEarStar {sides : ℕ} (ear : Chord sides) (fam : Finset (Triangulation sides)) : Prop :=
  ∀ tri : Triangulation sides, tri ∈ fam ↔ ear ∈ tri.val

end EarIntersectingTriangulations

namespace KalaiMeagher

/-- A family of triangulations of a convex `n`-gon is *intersecting* if every two distinct
triangulations in the family share at least one internal chord. -/
def Intersecting {n : ℕ} (F : Finset (EarIntersectingTriangulations.Triangulation n)) : Prop :=
  ∀ A ∈ F, ∀ B ∈ F, A ≠ B → ∃ d : EarIntersectingTriangulations.Chord n, d ∈ A.val ∧ d ∈ B.val


/-- **Kalai–Meagher Conjecture (Upper Bound)**:
For every convex `n`-gon with `4 ≤ n` and every intersecting family `F` of triangulations,
`F.card ≤ catalan (n - 3)` (the number `T_{n - 1} = C_{n - 3}` of triangulations of an
`(n - 1)`-gon). -/
theorem intersecting_card_le {n : ℕ} (hn : 4 ≤ n)
    {F : Finset (EarIntersectingTriangulations.Triangulation n)}
    (hF : Intersecting F) : F.card ≤ catalan (n - 3) := by
  sorry

/-- **Kalai–Meagher Conjecture (Full Ear-Star Uniqueness)**:
For every convex `n`-gon with `4 ≤ n` and every intersecting family `F` of triangulations,
`F.card = catalan (n - 3)` if and only if `F` is the full ear-star of some ear chord `e`. -/
theorem intersecting_card_eq_iff {n : ℕ} (hn : 4 ≤ n)
    {F : Finset (EarIntersectingTriangulations.Triangulation n)}
    (hF : Intersecting F) :
    F.card = catalan (n - 3) ↔
      ∃ e : EarIntersectingTriangulations.Chord n,
        EarIntersectingTriangulations.IsEar e ∧ EarIntersectingTriangulations.IsEarStar e F := by
  sorry

end KalaiMeagher
