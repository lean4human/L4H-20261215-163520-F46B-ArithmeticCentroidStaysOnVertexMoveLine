import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Module.Prod
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Module.Pi

abbrev ToppPolygon (n : ℕ) := Fin n → ℝ × ℝ

noncomputable def toppVertexCentroid {n : ℕ} (P : ToppPolygon n) : ℝ × ℝ :=
  ((∑ i, (P i).1) / (n : ℝ), (∑ i, (P i).2) / (n : ℝ))

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (P : ToppPolygon n) (i : Fin n), 3 ≤ n →
    P i ≠ toppVertexCentroid P →
    ∀ (t : ℝ), 0 ≤ t → t ≤ 1 → ∀ (s : ℝ) (Q : ToppPolygon n),
      (∀ j, j ≠ i → Q j = P j) →
      Q i = P i + (t * s) • (toppVertexCentroid P - P i) →
      ∃ r : ℝ, toppVertexCentroid Q = P i + r • (toppVertexCentroid P - P i)
