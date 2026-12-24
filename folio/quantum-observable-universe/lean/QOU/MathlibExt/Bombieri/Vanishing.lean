import QOU.MathlibExt.Bombieri.DegreeSum

/-!
# Bombieri, step 8: the auxiliary function vanishes at the rational places
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

section chart

variable {R K : Type*} [CommRing R] [IsDedekindDomain R] [Field K] [Algebra R K]
  [IsFractionRing R K]

/-- `Σ aᵢ (yᵢ ^ Q - yᵢ)` vanishes at `v` when the `aᵢ` and `yᵢ` are integral there. -/
theorem one_le_ord_frobSum {ι : Type*} {Q : ℕ} (hQ : 1 ≤ Q) (v : HeightOneSpectrum R)
    (hres : ∀ y : R ⧸ v.asIdeal, y ^ Q = y) {A B : HeightOneSpectrum R →₀ ℤ} (hB : 0 ≤ B)
    (hBv : B v = 0) (hAv : A v = 0) (s : Finset ι) (a y : ι → K)
    (ha : ∀ i ∈ s, a i ∈ chartIdeal (K := K) A) (hy : ∀ i ∈ s, y i ∈ chartIdeal (K := K) B)
    (hf : ∑ i ∈ s, a i * (y i ^ Q - y i) ≠ 0) :
    1 ≤ ord K v (∑ i ∈ s, a i * (y i ^ Q - y i)) := by
  have hmem : ∑ i ∈ s, a i * (y i ^ Q - y i) ∈
      chartIdeal (K := K) (A + (Q • B - Finsupp.single v 1)) := by
    refine Submodule.sum_mem
      ((chartIdeal (K := K) (A + (Q • B - Finsupp.single v 1)) : FractionalIdeal R⁰ K) :
        Submodule R K) fun i hi => ?_
    rw [chartIdeal_add]
    exact FractionalIdeal.mul_mem_mul (ha i hi) (frob_sub_mem hQ v hres hB hBv (hy i hi))
  have := (mem_chartIdeal_iff_ord hf).1 hmem v
  simpa [hAv, hBv] using this

end chart

variable {F : Type*} [Field F]
variable {R₁ : Type*} [CommRing R₁] [IsDedekindDomain R₁] [Algebra R₁ F] [IsFractionRing R₁ F]
variable {R₂ : Type*} [CommRing R₂] [IsDedekindDomain R₂] [Algebra R₂ F] [IsFractionRing R₂ F]

theorem pt_add (P : HeightOneSpectrum R₁) (a b : ℤ) :
    pt R₂ P a + pt R₂ P b = pt R₂ P (a + b) := by
  simp [pt, Finsupp.single_add]

theorem nsmul_pt (P : HeightOneSpectrum R₁) (n : ℕ) (a : ℤ) :
    n • pt R₂ P a = pt R₂ P (n * a) := by
  simp [pt, Finsupp.smul_single]

theorem pt_mono (P : HeightOneSpectrum R₁) {a b : ℤ} (h : a ≤ b) : pt R₂ P a ≤ pt R₂ P b := by
  refine ⟨fun v => ?_, le_rfl⟩
  by_cases hv : v = P
  · subst hv; simpa using h
  · simp [Finsupp.single_eq_of_ne' (Ne.symm hv)]

end RiemannRoch
