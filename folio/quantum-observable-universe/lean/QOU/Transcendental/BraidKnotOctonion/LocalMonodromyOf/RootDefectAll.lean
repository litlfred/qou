import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.ConjOfNonResonant
import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.ContinuousKzBraidRepOfSigma
import BraidKnotOctonion.SpectralRootDefect
import HeckeTemperleyLieb.BraidHeckeFactor
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# Local monodromy for any residues, step 12: polynomial identities on every generator

Let `r₀, …, r_{d−1}` be continuous functions of the coupling. If the two-point monodromy
`P U_κ(1)` is a root of `∏ᵢ (x − rᵢ(κ))` for every `κ`, and the couplings at which
`M₀ = 2κ Ω₀₁` is resonant form a countable set, then every `θ_κ(σ_j)` on `m + 2` strands is a
root of the same polynomial, for every `κ`.

**Proof.** Off the resonant set, `θ_κ(σ₀)` is conjugate to `P U_κ(1)`
(`kzBraidRepOf_sigma_zero_conj`), and root defects are conjugation invariant. The defect of
`θ_κ(σ₀)` is continuous in `κ` (`continuous_kzBraidRepOf_σ`) and vanishes on the complement of a
countable set, which is dense; so it vanishes everywhere. The generators are conjugate in the
braid group (`σ_succ_eq_conj`).

Archimedean step: T2 kzBraidRepOf_rootDefect_eq_zero
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromyOf

open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.KZ.FuchsianFormal
  QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex QOU.Mass.KZTwoStrandHecke
open KZHolonomy.LocalMonodromy (aSp three_le_norm_aSp aSp_ne_zero norm_inv_aSp_le spec
  spec_ne_zero spec_ne_one formalSol_sym norm_eArc)

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (Ω : Fin (m + 2) → Fin (m + 2) → A) (κ : ℂ)
open QOU.KohnoBCD.RootDefect

variable [CompleteSpace A]

lemma continuous_rootDefect {d : ℕ} {f : ℂ → A} (hf : Continuous f) (r : Fin d → ℂ → ℂ)
    (hr : ∀ i, Continuous (r i)) : Continuous fun κ => rootDefect (fun i => r i κ) (f κ) := by
  induction d with
  | zero => simp only [rootDefect_zero]; exact continuous_const
  | succ d ih =>
    simp only [rootDefect_succ]
    exact (hf.sub ((algebraMapCLM ℂ A).continuous.comp (hr 0))).mul
      (ih (fun i => r i.succ) fun i => hr i.succ)

/-- **Every generator is a root.** -/
theorem kzBraidRepOf_rootDefect_eq_zero {P : Equiv.Perm (Fin (m + 2)) →* A}
    (hΩ : General.FourT Ω) (hP : General.Equivariant P Ω) {d : ℕ} (r : Fin d → ℂ → ℂ)
    (hr : ∀ i, Continuous (r i))
    (hroot : ∀ κ, rootDefect (fun i => r i κ) (PmOf P * U2 Ω κ 1) = 0)
    (hres : {κ : ℂ | ¬ NonResonant (Mc Ω κ 0)}.Countable) (j : Fin (m + 1)) :
    rootDefect (fun i => r i κ) ((kzBraidRepOf hΩ κ hP (σ j) : Aˣ) : A) = 0 := by
  have h0 : ∀ κ : ℂ,
      rootDefect (fun i => r i κ) ((kzBraidRepOf hΩ κ hP (σ (0 : Fin (m + 1))) : Aˣ) : A) = 0 := by
    intro κ
    have hzero : ∀ κ' ∈ {κ : ℂ | ¬ NonResonant (Mc Ω κ 0)}ᶜ,
        rootDefect (fun i => r i κ') ((kzBraidRepOf hΩ κ' hP (σ (0 : Fin (m + 1))) : Aˣ) : A)
          = 0 := by
      intro κ' hκ'
      have hNR : NonResonant (Mc Ω κ' 0) := not_not.1 hκ'
      obtain ⟨u, hu⟩ := kzBraidRepOf_sigma_zero_conj Ω κ' hΩ hP hNR
      rw [hu, rootDefect_conj, hroot, mul_zero, zero_mul]
    have hclosed : IsClosed {κ' : ℂ | rootDefect (fun i => r i κ')
        ((kzBraidRepOf hΩ κ' hP (σ (0 : Fin (m + 1))) : Aˣ) : A) = 0} :=
      isClosed_eq (continuous_rootDefect (continuous_kzBraidRepOf_σ hΩ hP 0) r hr)
        continuous_const
    have hdense : Dense {κ : ℂ | ¬ NonResonant (Mc Ω κ 0)}ᶜ := hres.dense_compl ℂ
    exact closure_minimal hzero hclosed (hdense.closure_eq ▸ Set.mem_univ κ)
  obtain ⟨j, hj⟩ := j
  induction j with
  | zero => exact h0 κ
  | succ k ih =>
    have hk : k < m + 1 := Nat.lt_of_succ_lt hj
    have hc := QOU.Mass.BraidHeckeFactor.σ_succ_eq_conj (m := m + 1) ⟨k, hk⟩ hj
    have hc' : (⟨k + 1, hj⟩ : Fin (m + 1)) = ⟨((⟨k, hk⟩ : Fin (m + 1)) : ℕ) + 1, hj⟩ := rfl
    rw [hc', hc, map_mul, map_mul, map_inv]
    simp only [Units.val_mul]
    rw [rootDefect_conj, ih hk, mul_zero, zero_mul]

end KZHolonomy.LocalMonodromyOf
