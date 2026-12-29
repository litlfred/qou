import QOU.BraidsAndKnots.NeumannFrames.CuspFrame

/-!
# The curves in the cusps

Every point of the lift of the curves is a translate of a point of the line `y = 0` at the height `5 T` in the coordinates of one of the cusps, and
two such points are equivalent only if they differ by an integer.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

theorem transl_zpow (n : ℤ) (g : SL2C) : (g * transl 1 * g⁻¹) ^ n = g * transl n * g⁻¹ := by
  have h : ∀ n : ℤ, transl 1 ^ n = transl n := fun n => by
    induction n using Int.induction_on with
    | zero => rw [zpow_zero, Int.cast_zero, transl_zero]
    | succ k ih => rw [zpow_add_one, ih, ← transl_add]; push_cast; rfl
    | pred k ih => rw [zpow_sub_one, ih, ← transl_neg, ← transl_add]; push_cast; rfl
  rw [← h n, ← MulAut.conj_apply, ← MulAut.conj_apply, map_zpow]

/-- Every multiple of the period of the sign is the imaginary part of a translation. -/
theorem CuspData.exists_step (C : CuspData Γ) {i : Fin C.n} (hY : 0 < C.Y i) (n : ℤ) : ∃ γ ∈ Γ, ∃ σ : ℂ, σ.im = n * C.Y i ∧
    SameFrame (γ * C.g i) (C.g i * transl σ) := by
  obtain ⟨γ, hγ, σ, h1, h2⟩ := C.step i hY
  induction n using Int.induction_on with
  | zero => exact ⟨1, one_mem _, 0, by simp, Or.inl (by rw [transl_zero, one_mul, mul_one])⟩
  | succ k ih =>
    obtain ⟨γ', hγ', σ', h1', h2'⟩ := ih
    refine ⟨γ * γ', mul_mem hγ hγ', σ + σ', by rw [Complex.add_im, h1, h1']; push_cast; ring, ?_⟩
    rw [mul_assoc, transl_add, ← mul_assoc (C.g i)]
    refine (h2'.mul_left γ).trans ?_
    rw [← mul_assoc]
    exact h2.mul_right _
  | pred k ih =>
    obtain ⟨γ', hγ', σ', h1', h2'⟩ := ih
    refine ⟨γ⁻¹ * γ', mul_mem (inv_mem hγ) hγ', -σ + σ', by rw [Complex.add_im, Complex.neg_im, h1, h1']; push_cast; ring, ?_⟩
    rw [mul_assoc, transl_add, ← mul_assoc (C.g i)]
    refine (h2'.mul_left γ⁻¹).trans ?_
    rw [← mul_assoc]
    refine SameFrame.mul_right ?_ _
    have h3 := (h2.mul_left γ⁻¹).mul_right (transl (-σ))
    rw [inv_mul_cancel_left, transl_neg, ← mul_assoc, mul_inv_cancel_right] at h3
    rw [transl_neg]; exact h3.symm

/-- **The points of the curves.** -/
theorem CuspData.mem_link_iff_line (C : CuspData Γ) (P : Fin 3 → ℝ) : P ∈ C.link ↔ ∃ i, 0 < C.Y i ∧ ∃ x : ℝ, ∃ γ ∈ Γ, P = γ • C.g i • ![x, 0, 5 * C.T i] := by
  constructor
  · rintro ⟨i, γ, hγ, q, ⟨hY, h2, n, h1⟩, rfl⟩
    obtain ⟨δ, hδ, σ, hσ, hs⟩ := C.exists_step hY n
    have hT := C.T_pos i
    have hU : (![q 0 - σ.re, 0, 5 * C.T i] : Fin 3 → ℝ) ∈ upperHalfSpace := by show 0 < 5 * C.T i; positivity
    refine ⟨i, hY, q 0 - σ.re, γ * δ, mul_mem hγ hδ, ?_⟩
    rw [mul_smul, ← mul_smul δ, hs.smul_eq, mul_smul, transl_smul σ hU]
    congr 2
    funext k; fin_cases k
    · show q 0 = q 0 - σ.re + σ.re; ring
    · show q 1 = 0 + σ.im; rw [h1, hσ, zero_add]
    · exact h2
  · rintro ⟨i, hY, x, γ, hγ, rfl⟩
    exact ⟨i, γ, hγ, _, ⟨hY, rfl, 0, by simp⟩, rfl⟩

/-- **The curves are embedded.** -/
theorem CuspData.line_embedded (C : CuspData Γ) {i j : Fin C.n} (hY : 0 < C.Y i) {x y : ℝ} {γ : SL2C} (hγ : γ ∈ Γ)
    (h : γ • C.g i • ![x, 0, 5 * C.T i] = C.g j • ![y, 0, 5 * C.T j]) :
    i = j ∧ ∃ m : ℤ, y = x + m ∧ γ = (C.g i * transl 1 * (C.g i)⁻¹) ^ m := by
  have hU : ∀ k (z : ℝ), (![z, 0, 5 * C.T k] : Fin 3 → ℝ) ∈ upperHalfSpace ∧ C.T k < (![z, 0, 5 * C.T k] : Fin 3 → ℝ) 2 := fun k z => by
    have hT := C.T_pos k
    exact ⟨by show 0 < 5 * C.T k; positivity, by show C.T k < 5 * C.T k; linarith⟩
  obtain ⟨rfl, σ, hσ, e1, -⟩ := C.coord_unique hγ (one_mem Γ) (hU i x).1 (hU j y).1 (hU i x).2 (hU j y).2 (by rw [one_smul]; exact h)
  rw [inv_one, one_mul] at hσ
  rw [transl_smul σ (hU i x).1] at e1
  have h0 : y = x + σ.re := congrFun e1 0
  have h1 : (0 : ℝ) = 0 + σ.im := congrFun e1 1
  rw [zero_add] at h1
  refine ⟨rfl, ?_⟩
  rcases C.sign i γ hγ σ hσ with ⟨h2, -⟩ | ⟨-, m, n, h2, h3, h4⟩
  · exact (hY.ne' h2).elim
  · have hn : n = 0 := by
      rw [← h1, eq_comm] at h2
      exact_mod_cast (mul_eq_zero.1 h2).resolve_right hY.ne'
    have h5 := h3 h1.symm
    refine ⟨m, by rw [h0, h5, Complex.intCast_re], ?_⟩
    rcases h4 with ⟨-, h4⟩ | ⟨h4, -⟩
    · rw [transl_zpow, ← h5, ← h4, mul_inv_cancel_right]
    · rw [hn] at h4; exact absurd h4 (by decide)

end QOU.HyperbolicVolume.Neumann
