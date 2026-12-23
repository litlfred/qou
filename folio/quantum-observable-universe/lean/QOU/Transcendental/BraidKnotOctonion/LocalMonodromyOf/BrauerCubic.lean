import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.RootDefectAll
import QOU.Transcendental.BraidKnotOctonion.KZTwoStrandSpectral.SpecSolIsFundSol
import BraidKnotOctonion.BrauerTwoStrandSpectral
import BraidKnotOctonion.NonResonantSpectral

/-!
# Every KZ generator of type B, C, D satisfies the Birman–Murakami–Wenzl cubic

Residues `Ω` on `m + 2` points with the 4T relations, permuted by `P`, whose two-point residue is
`Ω₀₁ = ½(P(s₀₁) − K₀₁)` for a Brauer pair (`P² = 1`, `K² = N K`, `PK = KP = εK`): for
`V ⊗ V` with a form of sign `ε`, the split Casimir of `so(N)` (`ε = 1`) or `sp(N)` (`ε = −1`).
Then for **every** coupling `κ` and every generator,

  `(θ(σ_j) − q)(θ(σ_j) + q⁻¹)(θ(σ_j) − ε q^{ε−N}) = 0`,  `q = e^{πiκ}`,

the cubic of Jimbo's `Ř` (`KohnoBCD.RMatrix.so_rCheckT_cubic`, `sp_rCheckT_cubic`, at `s² = q`).
Here `q^{ε−N}` is `e^{πiκ(ε−N)}`.

Two inputs: the two-point monodromy is `P U(1) = q e_S − q⁻¹ e_A + ε q^{ε−N} e₀`
(`U2_eq_specSol`, `BrauerSpectral.P_mul_fam`), and the resonant couplings of a spectral residue
are countable (`countable_resonant_spectral`).

Archimedean step: T2 kzBraidRepOf_brauer_cubic
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromyOf

open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.KZ.FuchsianFormal
  QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex QOU.Mass.KZTwoStrandHecke
open KZHolonomy.LocalMonodromy (aSp three_le_norm_aSp aSp_ne_zero norm_inv_aSp_le spec
  spec_ne_zero spec_ne_one formalSol_sym norm_eArc)

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (Ω : Fin (m + 2) → Fin (m + 2) → A) (κ : ℂ)
open QOU.KohnoBCD.RootDefect QOU.KohnoBCD.BrauerSpectral KZHolonomy.TwoStrandSpectral

variable [CompleteSpace A]

/-- The two-point transport of a spectral residue is the spectral exponential. -/
lemma U2_eq_specSol {ι : Type*} [Fintype ι] [DecidableEq ι] (lam : ι → ℂ) {e : ι → A}
    (he1 : ∑ j, e j = 1) (hee : ∀ i j, e i * e j = if i = j then e j else 0)
    (hspec : Ω 0 1 = ∑ j, lam j • e j) : U2 Ω κ 1 = specSol lam e (θk κ) 1 := by
  have h := U2_spec Ω κ
  rw [hspec] at h
  exact h.eqOn continuousOn_const (specSol_isFundSol lam (θk κ) he1 hee) ⟨zero_le_one, le_rfl⟩

/-- The resonant couplings of a spectral residue form a countable set. -/
lemma countable_resonant_spectral {ι : Type*} [Fintype ι] [DecidableEq ι] (lam : ι → ℂ)
    {e : ι → A} (he1 : ∑ j, e j = 1) (hee : ∀ i j, e i * e j = if i = j then e j else 0)
    (hspec : Ω 0 1 = ∑ j, lam j • e j) : {κ : ℂ | ¬ NonResonant (Mc Ω κ 0)}.Countable := by
  refine (Set.countable_range
    (fun p : ℕ × ι × ι => (p.1 : ℂ) / (2 * (lam p.2.1 - lam p.2.2)))).mono ?_
  intro κ hκ
  by_contra hne
  apply hκ
  have hM : Mc Ω κ 0 = ∑ j, (2 * κ * lam j) • e j := by
    simp only [Mc, McGenOf, hspec, Finset.smul_sum, smul_smul]
  rw [hM]
  refine nonResonant_spectral _ he1 hee fun k hk i j => isUnit_iff_ne_zero.2 fun h => hne ?_
  have hd : lam i - lam j ≠ 0 := by
    intro h0
    have : (k : ℂ) = 0 := by linear_combination h + 2 * κ * h0
    exact hk.ne' (by exact_mod_cast this)
  refine ⟨(k, i, j), ?_⟩
  simp only
  rw [div_eq_iff (mul_ne_zero two_ne_zero hd)]
  linear_combination h

/-- The three eigenvalues `q, −q⁻¹, ε q^{ε−N}`, `q = e^{πiκ}`, as functions of `κ`. -/
noncomputable def bmwRoots (ε nN : ℂ) : Fin 3 → ℂ → ℂ :=
  ![fun κ => Complex.exp (κ * (Real.pi * I)), fun κ => -Complex.exp (-(κ * (Real.pi * I))),
    fun κ => ε * Complex.exp (κ * (Real.pi * I) * (ε - nN))]

/-- **The BMW cubic on every generator, for every coupling.** -/
theorem kzBraidRepOf_brauer_cubic {P : Equiv.Perm (Fin (m + 2)) →* A} (hΩ : General.FourT Ω)
    (hP : General.Equivariant P Ω) {K₀₁ : A} {ε nN i2 iN : ℂ}
    (h : BrauerPair (P (Equiv.swap 0 1)) K₀₁ ε nN i2 iN)
    (h01 : Ω 0 1 = i2 • (P (Equiv.swap 0 1) - K₀₁)) (j : Fin (m + 1)) :
    rootDefect (fun i => bmwRoots ε nN i κ) ((kzBraidRepOf hΩ κ hP (σ j) : Aˣ) : A) = 0 := by
  have hspec : Ω 0 1 = ∑ l, lamF ε nN i2 l • fam (P (Equiv.swap 0 1)) K₀₁ ε i2 iN l :=
    h01.trans (half_sub_eq h)
  refine kzBraidRepOf_rootDefect_eq_zero Ω κ hΩ hP (bmwRoots ε nN) (fun i => ?_) (fun κ => ?_)
    (countable_resonant_spectral Ω (lamF ε nN i2) fam_sum (fam_mul h) hspec) j
  · fin_cases i <;> simp only [bmwRoots, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons] <;> fun_prop
  · have h2 := h.two
    rw [U2_eq_specSol Ω κ (lamF ε nN i2) fam_sum (fam_mul h) hspec, specSol, Finset.mul_sum]
    simp only [mul_smul_comm, P_mul_fam h, smul_smul]
    refine rootDefect_spectral_eq_zero fam_sum (fam_mul h) _ _ fun l => ?_
    fin_cases l
    · refine ⟨0, ?_⟩
      simp only [bmwRoots, lamF, pF, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons, Complex.ofReal_one, one_mul, mul_one, θk]
      congr 1; linear_combination (-(κ * (Real.pi * I))) * h2
    · refine ⟨1, ?_⟩
      simp only [bmwRoots, lamF, pF, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons, Complex.ofReal_one, one_mul, mul_one, θk]
      rw [mul_neg_one]; congr 2; linear_combination κ * (Real.pi * I) * h2
    · refine ⟨2, ?_⟩
      simp only [bmwRoots, lamF, pF, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons, Complex.ofReal_one, one_mul, mul_one, θk]
      rw [mul_comm _ ε]; congr 2; linear_combination (-(κ * (Real.pi * I) * (ε - nN))) * h2

end KZHolonomy.LocalMonodromyOf
