import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.GramSign.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.GramSign.DiagNeg
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.GramSign.NegSinMulSinLt
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.GramSign.Offdiag
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.GramSign.SinMulSinLt

/-!
# The signs of the cofactors

For dihedral angles `α` whose sum at each vertex is less than `π`, the cofactors of the Gram matrix
are negative on the diagonal and positive outside it, and the determinant is negative. So the four
vertices lie beyond infinity.

The other steps are in the modules of `GramSign/`, one theorem in each.

Archimedean step: T3 gcof_signs
-/

set_option autoImplicit false

open Real

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

/-- **The signs of the cofactors and of the determinant.** -/
theorem gcof_signs {α : Fin 6 → ℝ} (h : IsAngles α) :
    (∀ i, gcof (fun e => cos (α e)) i i < 0) ∧
    (∀ i j, i ≠ j → 0 < gcof (fun e => cos (α e)) i j) ∧ gdet (fun e => cos (α e)) < 0 := by
  obtain ⟨h0, h1⟩ := h
  have t0 : α 0 + α 1 + α 2 < π := by simpa [Fin.sum_univ_three, triple] using h1 0
  have t1 : α 0 + α 4 + α 5 < π := by simpa [Fin.sum_univ_three, triple] using h1 1
  have t2 : α 3 + α 1 + α 5 < π := by simpa [Fin.sum_univ_three, triple] using h1 2
  have t3 : α 3 + α 4 + α 2 < π := by simpa [Fin.sum_univ_three, triple] using h1 3
  set x : Fin 6 → ℝ := fun e => cos (α e) with hx
  have key : ∀ a b c d g e : Fin 6, α a + α b + α g < π → α c + α d + α g < π →
      α b + α d + α e < π → ∀ u v w : ℝ,
      1 - x a ^ 2 - x b ^ 2 - x g ^ 2 - 2 * x a * x b * x g = v →
      1 - x c ^ 2 - x d ^ 2 - x g ^ 2 - 2 * x c * x d * x g = u →
      (x a + x g * x b) * (x c + x g * x d) + (1 - x g ^ 2) * (x b * x d + x e) = w →
      0 < w ∧ (α g ≠ 0 → u * v < w ^ 2) := by
    intro a b c d g e s1 s2 s3 u v w hv hu hw
    rw [← hv, ← hu, ← hw, mul_comm (1 - x c ^ 2 - x d ^ 2 - _ - _)]
    exact offdiag (h0 a) (h0 b) (h0 c) (h0 d) (h0 g) (h0 e) s1 s2 s3
  have hlt : ∀ i j, i < j → 0 < gcof x i j ∧
      (α (ev i j) ≠ 0 → gcof x i i * gcof x j j < gcof x i j ^ 2) := by
    intro i j hij
    fin_cases i <;> fin_cases j
    · exact absurd hij (by decide)
    · exact key 4 5 2 1 0 3 (by linarith) (by linarith) (by linarith) _ _ _
        (show _ = 1 - x 4 ^ 2 - x 5 ^ 2 - x 0 ^ 2 - 2 * x 4 * x 5 * x 0 by ring)
        (show _ = 1 - x 2 ^ 2 - x 1 ^ 2 - x 0 ^ 2 - 2 * x 2 * x 1 * x 0 by ring) rfl
    · exact key 3 5 2 0 1 4 (by linarith) (by linarith) (by linarith) _ _ _
        (show _ = 1 - x 3 ^ 2 - x 5 ^ 2 - x 1 ^ 2 - 2 * x 3 * x 5 * x 1 by ring)
        (show _ = 1 - x 2 ^ 2 - x 1 ^ 2 - x 0 ^ 2 - 2 * x 2 * x 1 * x 0 by ring) rfl
    · exact key 3 4 1 0 2 5 (by linarith) (by linarith) (by linarith) _ _ _
        (show _ = 1 - x 3 ^ 2 - x 4 ^ 2 - x 2 ^ 2 - 2 * x 3 * x 4 * x 2 by ring)
        (show _ = 1 - x 2 ^ 2 - x 1 ^ 2 - x 0 ^ 2 - 2 * x 2 * x 1 * x 0 by ring) rfl
    · exact absurd hij (by decide)
    · exact absurd hij (by decide)
    · exact key 3 1 4 0 5 2 (by linarith) (by linarith) (by linarith) _ _ _
        (show _ = 1 - x 3 ^ 2 - x 5 ^ 2 - x 1 ^ 2 - 2 * x 3 * x 5 * x 1 by ring)
        (show _ = 1 - x 4 ^ 2 - x 5 ^ 2 - x 0 ^ 2 - 2 * x 4 * x 5 * x 0 by ring) rfl
    · exact key 3 2 5 0 4 1 (by linarith) (by linarith) (by linarith) _ _ _
        (show _ = 1 - x 3 ^ 2 - x 4 ^ 2 - x 2 ^ 2 - 2 * x 3 * x 4 * x 2 by ring)
        (show _ = 1 - x 4 ^ 2 - x 5 ^ 2 - x 0 ^ 2 - 2 * x 4 * x 5 * x 0 by ring) rfl
    · exact absurd hij (by decide)
    · exact absurd hij (by decide)
    · exact absurd hij (by decide)
    · exact key 4 2 5 1 3 0 (by linarith) (by linarith) (by linarith) _ _ _
        (show _ = 1 - x 3 ^ 2 - x 4 ^ 2 - x 2 ^ 2 - 2 * x 3 * x 4 * x 2 by ring)
        (show _ = 1 - x 3 ^ 2 - x 5 ^ 2 - x 1 ^ 2 - 2 * x 3 * x 5 * x 1 by ring) rfl
    · exact absurd hij (by decide)
    · exact absurd hij (by decide)
    · exact absurd hij (by decide)
    · exact absurd hij (by decide)
  have evs : ∀ i j, ev j i = ev i j := by decide
  have hoff : ∀ i j, i ≠ j → 0 < gcof x i j ∧
      (α (ev i j) ≠ 0 → gcof x i i * gcof x j j < gcof x i j ^ 2) := by
    intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact hlt i j h
    · have := hlt j i h
      rwa [gcof_symm, mul_comm, evs i j] at this
  refine ⟨fun i => ?_, fun i j hij => (hoff i j hij).1, ?_⟩
  · fin_cases i
    · exact diag_neg (h0 2) (h0 1) (h0 0) (by linarith)
    · exact diag_neg (h0 4) (h0 5) (h0 0) (by linarith)
    · exact diag_neg (h0 3) (h0 5) (h0 1) (by linarith)
    · exact diag_neg (h0 3) (h0 4) (h0 2) (by linarith)
  · by_cases hall : ∀ e, α e = 0
    · have : x = fun _ => 1 := funext fun e => by simp [hx, hall e]
      rw [this]; norm_num [gdet]
    · push_neg at hall
      obtain ⟨e, he⟩ := hall
      obtain ⟨i, j, hij, rfl⟩ : ∃ i j, i ≠ j ∧ ev i j = e :=
        (by decide : ∀ e, ∃ i j, i ≠ j ∧ ev i j = e) e
      have h2 := (hoff i j hij).2 he
      have h3 := gcof_jacobi x hij
      have h4 : 0 < 1 - x (ev i j) ^ 2 := by
        have hle : ∀ e, α e < π := by
          intro e
          have := h0 0; have := h0 1; have := h0 2; have := h0 3; have := h0 4; have := h0 5
          fin_cases e <;> simp <;> linarith
        have := sin_pos_of_pos_of_lt_pi (lt_of_le_of_ne (h0 _) (Ne.symm he)) (hle _)
        have h5 := sin_sq_add_cos_sq (α (ev i j))
        have := pow_pos this 2
        simp only [hx]; linarith
      by_contra hD
      have := mul_nonneg (not_lt.1 hD) h4.le
      linarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
