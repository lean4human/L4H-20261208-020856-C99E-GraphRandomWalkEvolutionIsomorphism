import Mathlib

/-!
The products below are adapted from trureturing, Apache-2.0,
revision 5946c2135a8058501e3e5253290a7f766ae1443c.
-/

open scoped Matrix

/-- The adjacency evolution product of a finite simple graph. -/
noncomputable def KMV26.graphProduct {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : (V → ℝ) →ₗ[ℝ] (V → ℝ) →ₗ[ℝ] (V → ℝ) :=
  (LinearMap.mul ℝ (V → ℝ)).compr₂ (Matrix.toLin' (G.adjMatrix ℝ)ᵀ)

/-- The symmetric random-walk evolution product, normalized by the source degree. -/
noncomputable def KMV26.randomWalkProduct {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : (V → ℝ) →ₗ[ℝ] (V → ℝ) →ₗ[ℝ] (V → ℝ) :=
  (LinearMap.mul ℝ (V → ℝ)).compr₂
    (Matrix.toLin' (Matrix.of fun j i => G.adjMatrix ℝ i j / (G.degree i : ℝ)))

/-- Existence of an arbitrary real linear equivalence preserving the two products. -/
def KMV26.isomorphic {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : Prop :=
  ∃ f : (V → ℝ) ≃ₗ[ℝ] (V → ℝ), ∀ x y,
    f (KMV26.graphProduct G x y) = KMV26.randomWalkProduct G (f x) (f y)

/-- Regularity or biregularity, with a genuine bipartition in the latter case. -/
def KMV26.regularOrBiregular {V : Type} [Fintype V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : Prop :=
  (∃ d : ℕ, G.IsRegularOfDegree d) ∨
    (∃ s t : Set V, s.Nonempty ∧ t.Nonempty ∧ s ∪ t = Set.univ ∧
      G.IsBipartiteWith s t ∧
      (∃ r : ℕ, ∀ v ∈ s, G.degree v = r) ∧
      (∃ q : ℕ, ∀ v ∈ t, G.degree v = q))

/-- Kaygorodov, Martín González and Viruel, Question 26. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] [Nontrivial V]
    (G : SimpleGraph V) [DecidableRel G.Adj], G.Connected →
      (KMV26.isomorphic G ↔ KMV26.regularOrBiregular G)
