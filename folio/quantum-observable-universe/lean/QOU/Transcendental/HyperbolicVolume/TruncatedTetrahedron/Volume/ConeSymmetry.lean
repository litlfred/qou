import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.ConeSign
import QOU.Core.HyperbolicVolume.Det4Perm

/-!
# Signed cones: symmetry and scaling

Archimedean step: T3 ae_coneSign_cocycle
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem cone_perm (X : Fin 4 → ℝ × ℂ × ℝ) (π : Equiv.Perm (Fin 4)) : cone (X ∘ π) = cone X := by
  ext p; constructor
  · rintro ⟨μ, hμ, h⟩
    refine ⟨μ ∘ π.symm, fun i => hμ _, ?_⟩
    rw [h]
    exact Fintype.sum_equiv π _ _ (fun i => by simp)
  · rintro ⟨μ, hμ, h⟩
    refine ⟨μ ∘ π, fun i => hμ _, ?_⟩
    rw [h]
    exact (Fintype.sum_equiv π _ _ (fun i => by simp)).symm

theorem coneSign_swap (X : Fin 4 → ℝ × ℂ × ℝ) {i j : Fin 4} (hij : i ≠ j) (p : H3) :
    coneSign (X ∘ Equiv.swap i j) p = -coneSign X p := by
  rw [coneSign, coneSign, cone_perm, det4_perm, Equiv.Perm.sign_swap hij]
  simp [Left.sign_neg]

/-- Positive multiples of the vectors span the same cone. -/
theorem coneSign_smul (X : Fin 4 → ℝ × ℂ × ℝ) {r : Fin 4 → ℝ} (hr : ∀ i, 0 < r i) (p : H3) :
    coneSign (fun i => r i • X i) p = coneSign X p := by
  have h : cone (fun i => r i • X i) = cone X := by
    ext p; constructor
    · rintro ⟨μ, hμ, h⟩
      exact ⟨fun i => μ i * r i, fun i => mul_nonneg (hμ i) (hr i).le, by simp only [h, smul_smul]⟩
    · rintro ⟨μ, hμ, h⟩
      refine ⟨fun i => μ i / r i, fun i => div_nonneg (hμ i) (hr i).le, ?_⟩
      simp only [h, smul_smul, div_mul_cancel₀ _ (hr _).ne']
  rw [coneSign, coneSign, h, det4_smul, sign_mul, sign_pos (Finset.prod_pos fun i _ => hr i),
    one_mul]

theorem coneSign_eq_zero {X : Fin 4 → ℝ × ℂ × ℝ} (h : det4 X = 0) (p : H3) :
    coneSign X p = 0 := by rw [coneSign, h, sign_zero]; simp

/-- A point given in the coordinates of a basis is in the cone when the coordinates are
nonnegative. -/
theorem mem_cone_iff {X : Fin 4 → ℝ × ℂ × ℝ} (h : det4 X ≠ 0) {p : H3} {μ : Fin 4 → ℝ}
    (hp : liftH p = ∑ i, μ i • X i) : p ∈ cone X ↔ ∀ i, 0 ≤ μ i := by
  refine ⟨?_, fun hμ => ⟨μ, hμ, hp⟩⟩
  rintro ⟨ν, hν, h'⟩ i
  have e : ν = μ := by
    funext k
    have h1 : ∀ ρ : Fin 4 → ℝ, liftH p = ∑ i, ρ i • X i →
        det4 (Function.update X k (liftH p)) = ρ k * det4 X := by
      intro ρ hρ
      rw [hρ, Fin.sum_univ_four]
      fin_cases k <;> simp only [det4, d4, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
        Function.update_self, ne_eq, Fin.reduceEq, not_false_eq_true, Function.update_of_ne,
        Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.add_re,
        Complex.add_im, Complex.smul_re, Complex.smul_im] <;> ring
    exact mul_right_cancel₀ h ((h1 ν h').symm.trans (h1 μ hp))
  rw [← e]; exact hν i

/-- **The cocycle identity for all five-tuples** out of a finite family on one side of a
hyperplane. -/
theorem ae_coneSign_cocycle {ι : Type*} [Finite ι] {W : ι → ℝ × ℂ × ℝ} {y : Fin 4 → ℝ}
    (hs : ∀ k, 0 < lin y (W k)) : ∀ᵐ p ∂H3.vol, ∀ a b c d e : ι,
      coneSign ![W b, W c, W d, W e] p - coneSign ![W a, W c, W d, W e] p +
        coneSign ![W a, W b, W d, W e] p - coneSign ![W a, W b, W c, W e] p +
        coneSign ![W a, W b, W c, W d] p = 0 := by
  simp only [ae_all_iff]
  intro a b c d e
  have h := sum_coneSign_faces (X := ![W a, W b, W c, W d, W e]) (y := y) (by
    intro k; fin_cases k <;> simp [hs])
  filter_upwards [h] with p hp
  rw [Fin.sum_univ_five] at hp
  have e0 : (![W a, W b, W c, W d, W e] ∘ Fin.succAbove 0) = ![W b, W c, W d, W e] := by
    funext i; fin_cases i <;> rfl
  have e1 : (![W a, W b, W c, W d, W e] ∘ Fin.succAbove 1) = ![W a, W c, W d, W e] := by
    funext i; fin_cases i <;> rfl
  have e2 : (![W a, W b, W c, W d, W e] ∘ Fin.succAbove 2) = ![W a, W b, W d, W e] := by
    funext i; fin_cases i <;> rfl
  have e3 : (![W a, W b, W c, W d, W e] ∘ Fin.succAbove 3) = ![W a, W b, W c, W e] := by
    funext i; fin_cases i <;> rfl
  have e4 : (![W a, W b, W c, W d, W e] ∘ Fin.succAbove 4) = ![W a, W b, W c, W d] := by
    funext i; fin_cases i <;> rfl
  rw [e0, e1, e2, e3, e4] at hp
  norm_num at hp
  linarith

end QOU.HyperbolicVolume
