import Mathlib.Analysis.Complex.Order
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import MathlibExt.BostConnes.PeriodicFunctions

/-!
# Periodic functions on the integers, and their states

The group algebra of `ℚ/ℤ` over `ℂ` is the algebra `Per` of periodic functions `ℤ → ℂ`, the element
`e(γ)` being `x ↦ exp(2πi γ x)`. (A periodic function is a locally constant function on the
profinite integers.) A state on it is a normalised positive functional (`IsState`). For the
Bost–Connes system the endomorphism `μ_n · μ_n*` becomes `shift n`: move the argument to the
multiples of `n` and extend by zero. A state scales with exponent `β` if `F (shift n h) = n^(-β) F h`.

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open scoped ComplexOrder

/-- The periodic functions `ℤ → ℂ`. -/
abbrev Per : Type := PerR ℂ

namespace Per

export PerR (ext' add_apply sub_apply neg_apply mul_apply smul_apply one_apply zero_apply ev_apply sum_apply
  prod_apply comp comp_apply ofResidue ofResidue_apply exists_eq_ofResidue shift_apply shift_mul_apply
  shift_of_not_dvd dil_apply ind_apply ind_mul mult_apply cop_apply dil_cop smul_mul_eq)

/-- `PerR.ev`, `PerR.shift`, `PerR.dil`, `PerR.ind`, `PerR.mult` and `PerR.cop` over `ℂ`. -/
abbrev ev (x : ℤ) : Per →ₐ[ℂ] ℂ := PerR.ev ℂ x
@[inherit_doc ev] noncomputable abbrev shift (n : ℕ) (hn : 0 < n) : Per →ₗ[ℂ] Per := PerR.shift ℂ n hn
@[inherit_doc ev] abbrev dil (n : ℕ) : Per →ₐ[ℂ] Per := PerR.dil ℂ n
@[inherit_doc ev] noncomputable abbrev ind (n : ℕ) (hn : 0 < n) : Per := PerR.ind ℂ n hn
@[inherit_doc ev] noncomputable abbrev mult (p : ℕ) : Per := PerR.mult ℂ p
@[inherit_doc ev] noncomputable abbrev cop (S : Finset ℕ) : Per := PerR.cop ℂ S

@[simp] theorem cop_empty : cop ∅ = 1 := PerR.cop_empty

theorem cop_insert {S : Finset ℕ} {p : ℕ} (hp : p ∉ S) : cop (insert p S) = (1 - mult p) * cop S :=
  PerR.cop_insert hp

/-- A periodic function is bounded. -/
theorem exists_bound (h : Per) : ∃ C : ℝ, 0 ≤ C ∧ ∀ x, ‖h x‖ ≤ C := by
  obtain ⟨N, hN, g, rfl⟩ := exists_eq_ofResidue h
  haveI : NeZero N := ⟨hN.ne'⟩
  exact ⟨∑ z, ‖g z‖, Finset.sum_nonneg fun _ _ => norm_nonneg _, fun x =>
    Finset.single_le_sum (f := fun z => ‖g z‖) (fun _ _ => norm_nonneg _) (Finset.mem_univ _)⟩

end Per

/-! ## States -/

/-- A state: a normalised linear functional, nonnegative on nonnegative functions. -/
structure IsState (F : Per →ₗ[ℂ] ℂ) : Prop where
  one : F 1 = 1
  nonneg : ∀ h : Per, (∀ x, 0 ≤ h x) → 0 ≤ F h

/-- The scaling condition with exponent `β`: `F (μ_n h μ_n*) = n^(-β) F h`. -/
def Scales (β : ℝ) (F : Per →ₗ[ℂ] ℂ) : Prop :=
  ∀ (n : ℕ) (hn : 0 < n) (h : Per), F (Per.shift n hn h) = ((n : ℝ) ^ (-β) : ℝ) * F h

section Positive

variable {F : Per →ₗ[ℂ] ℂ} (hF : ∀ h : Per, (∀ x, 0 ≤ h x) → 0 ≤ F h)
include hF

/-- A positive functional is real on real functions. -/
theorem im_eq_zero_of_real {h : Per} (hh : ∀ x, (h x).im = 0) : (F h).im = 0 := by
  obtain ⟨C, _, hC⟩ := Per.exists_bound h
  have h1 : 0 ≤ F ((C : ℂ) • 1) := hF _ fun x => by
    have := (norm_nonneg _).trans (hC x)
    simpa using this
  have h2 : 0 ≤ F ((C : ℂ) • 1 + h) := hF _ fun x => by
    rw [Complex.nonneg_iff]
    have := (abs_le.1 ((Complex.abs_re_le_norm _).trans (hC x))).1
    simp only [Per.add_apply, Per.smul_apply, Per.one_apply, mul_one, Complex.add_re,
      Complex.ofReal_re, Complex.add_im, Complex.ofReal_im, hh x]
    exact ⟨by linarith, by simp⟩
  rw [map_add] at h2
  have e1 := (Complex.nonneg_iff.1 h1).2
  have e2 := (Complex.nonneg_iff.1 h2).2
  rw [Complex.add_im, ← e1, zero_add] at e2
  exact e2.symm

/-- **A positive functional is monotone in absolute value.** -/
theorem norm_le_of_le {h k : Per} (hk : ∀ x, ((‖h x‖ : ℝ) : ℂ) ≤ k x) : ‖F h‖ ≤ (F k).re := by
  obtain ⟨u, hu, hu'⟩ : ∃ u : ℂ, ‖u‖ = 1 ∧ u * F h = ‖F h‖ := by
    rcases eq_or_ne (F h) 0 with h0 | h0
    · exact ⟨1, norm_one, by simp [h0]⟩
    · have hn : (‖F h‖ : ℂ) ≠ 0 := by simpa using h0
      refine ⟨(starRingEnd ℂ) (F h) / ‖F h‖, by simp [h0], ?_⟩
      rw [div_mul_eq_mul_div, mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq]
      push_cast
      field_simp
  set r : Per := Per.comp (fun z => ((z.re : ℝ) : ℂ)) (u • h) with hr
  set i : Per := Per.comp (fun z => ((z.im : ℝ) : ℂ)) (u • h) with hi
  have hd : u • h = r + Complex.I • i := by
    ext x
    simp only [hr, hi, Per.add_apply, Per.smul_apply, Per.comp_apply]
    rw [mul_comm Complex.I]
    exact (Complex.re_add_im _).symm
  have hrF := im_eq_zero_of_real hF (h := r) fun x => by simp [hr]
  have hiF := im_eq_zero_of_real hF (h := i) fun x => by simp [hi]
  have e : (‖F h‖ : ℂ) = F r + Complex.I * F i := by
    rw [← hu', ← smul_eq_mul, ← map_smul, hd, map_add, map_smul, smul_eq_mul]
  have e' := congrArg Complex.re e
  rw [Complex.ofReal_re, Complex.add_re, Complex.I_mul_re, hiF, neg_zero, add_zero] at e'
  have h3 : 0 ≤ F (k - r) := hF _ fun x => by
    have h4 := hk x
    rw [Complex.le_def] at h4
    have h5 : (u * h x).re ≤ ‖h x‖ := (Complex.re_le_norm _).trans (by rw [norm_mul, hu, one_mul])
    rw [Complex.nonneg_iff]
    simp only [hr, Per.sub_apply, Per.comp_apply, Per.smul_apply, Complex.sub_re, Complex.ofReal_re,
      Complex.sub_im, Complex.ofReal_im, sub_zero]
    exact ⟨by linarith [h4.1, Complex.ofReal_re ‖h x‖], by simpa using h4.2⟩
  have h6 := (Complex.nonneg_iff.1 h3).1
  rw [map_sub, Complex.sub_re] at h6
  linarith

end Positive

/-- A state is bounded by the maximum. -/
theorem IsState.norm_le {F : Per →ₗ[ℂ] ℂ} (hF : IsState F) {h : Per} {C : ℝ}
    (hC : ∀ x, ‖h x‖ ≤ C) : ‖F h‖ ≤ C := by
  have := norm_le_of_le hF.nonneg (h := h) (k := (C : ℂ) • 1) fun x => by
    simpa using hC x
  rwa [map_smul, hF.one, smul_eq_mul, mul_one, Complex.ofReal_re] at this

end BostConnes
