import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.KzFormGenPathZero

/-!
# Local monodromy for any residues, step 5: the exchange symmetry `H(−u) = P H(u) P`

Also the candidate transport `F(t) = H(e^{iπt}) U(t)`, where `U` is the fundamental solution of
the constant two-point equation `U' = θ Ω₀₁ U`, `θ = 2πiκ`.

Archimedean step: T2 cseries_Hc_neg
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromyOf

open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.KZ.FuchsianFormal
  QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex QOU.Mass.KZTwoStrandHecke
open KZHolonomy.LocalMonodromy (aSp three_le_norm_aSp aSp_ne_zero norm_inv_aSp_le spec
  spec_ne_zero spec_ne_one formalSol_sym norm_eArc)

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (Ω : Fin (m + 2) → Fin (m + 2) → A) (κ : ℂ)

variable [CompleteSpace A]

lemma cseries_Hc_neg {P : Equiv.Perm (Fin (m + 2)) →* A} (hΩ : ∀ a b, Ω a b = Ω b a)
    (hP : General.Equivariant P Ω) (hNR : NonResonant (Mc Ω κ 0)) (u : ℂ) (hu : ‖u‖ < 2) :
    cseries (Hc Ω κ hNR) (-u) = PmOf P * cseries (Hc Ω κ hNR) u * PmOf P := by
  have hs := (summable_norm_cseries (boundedOn_Hc Ω κ hNR) hu).of_norm
  unfold cseries
  rw [← hs.tsum_mul_left, ← (hs.mul_left _).tsum_mul_right]
  refine tsum_congr fun k => ?_
  have hsym : ((-1 : ℂ) ^ k) • (PmOf P * Hc Ω κ hNR k * PmOf P) = Hc Ω κ hNR k :=
    formalSol_sym (PmOf P) (PmOf_sq P) (Mc Ω κ) (fun n => McGenOf_sym hΩ hP κ _ n) hNR k
  conv_lhs => rw [← hsym]
  have e : (-u) ^ k * (-1) ^ k = u ^ k := by
    rw [neg_pow, mul_comm ((-1 : ℂ) ^ k), mul_assoc,
      KZHolonomy.LocalMonodromy.neg_one_pow_mul_self, mul_one]
  rw [smul_smul, e, mul_smul_comm, smul_mul_assoc]

/-- `θ = 2πiκ`. -/
noncomputable abbrev θk : ℂ := 2 * κ * (Real.pi * I)

/-- The two-point transport: the fundamental solution of `U' = θ Ω₀₁ U`, `U(0) = 1`. -/
noncomputable def U2 : ℝ → A :=
  Classical.choose (exists_isFundSol (continuousOn_const (c := θk κ • Ω 0 1)))

lemma U2_spec : IsFundSol (fun _ : ℝ => θk κ • Ω 0 1) (U2 Ω κ) :=
  Classical.choose_spec (exists_isFundSol (continuousOn_const (c := θk κ • Ω 0 1)))

/-- The candidate transport `F(t) = H(e^{iπt}) · U(t)` along `γ₀`. -/
noncomputable def Fsol (hNR : NonResonant (Mc Ω κ 0)) (t : ℝ) : A :=
  cseries (Hc Ω κ hNR) (eArc t) * U2 Ω κ t

end KZHolonomy.LocalMonodromyOf
