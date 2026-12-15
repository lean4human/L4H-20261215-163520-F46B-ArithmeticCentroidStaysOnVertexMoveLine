import Target
import Mathlib.Tactic

/-- If two families agree except at `i`, their sums differ by the change at `i`. -/
theorem sum_change {n : ℕ} (f g : Fin n → ℝ) (i : Fin n) (h : ∀ j, j ≠ i → g j = f j) :
    ∑ j, g j = ∑ j, f j + (g i - f i) := by
  have h1 : ∑ j, (g j - f j) = g i - f i := by
    apply Finset.sum_eq_single i
    · intro j _ hj
      rw [h j hj, sub_self]
    · intro hi
      exact absurd (Finset.mem_univ i) hi
  rw [Finset.sum_sub_distrib] at h1
  linarith

theorem wishpool_solution : wishpool_target_prop := by
  intro n P i hn _ t _ _ s Q hQ hi
  have hn0 : (n : ℝ) ≠ 0 := by
    have : 0 < n := by omega
    exact_mod_cast this.ne'
  have e1 := sum_change (fun j => (P j).1) (fun j => (Q j).1) i (fun j hj => by
    show (Q j).1 = (P j).1
    rw [hQ j hj])
  have e2 := sum_change (fun j => (P j).2) (fun j => (Q j).2) i (fun j hj => by
    show (Q j).2 = (P j).2
    rw [hQ j hj])
  have q1 : (Q i).1 = (P i).1 + t * s * ((toppVertexCentroid P).1 - (P i).1) := by rw [hi]; rfl
  have q2 : (Q i).2 = (P i).2 + t * s * ((toppVertexCentroid P).2 - (P i).2) := by rw [hi]; rfl
  simp only [q1, q2] at e1 e2
  refine ⟨1 + t * s / n, Prod.ext ?_ ?_⟩
  · show (∑ j, (Q j).1) / (n : ℝ) =
      (P i).1 + (1 + t * s / n) * ((toppVertexCentroid P).1 - (P i).1)
    rw [e1, add_div]
    change (toppVertexCentroid P).1 + _ = _
    field_simp
    ring
  · show (∑ j, (Q j).2) / (n : ℝ) =
      (P i).2 + (1 + t * s / n) * ((toppVertexCentroid P).2 - (P i).2)
    rw [e2, add_div]
    change (toppVertexCentroid P).2 + _ = _
    field_simp
    ring
