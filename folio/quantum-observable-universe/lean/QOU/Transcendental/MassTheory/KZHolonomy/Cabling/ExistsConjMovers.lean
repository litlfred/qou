import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ExistsGaugeCommute
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.EventuallyPsiAtEqConj
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ExistsPsiAtEqMul

/-!
# The monodromy of clusters of points

For a non-resonant residue `D = κ Σ_{b x = b y} Ω_xy`, there is one unit `C` with
`psiAt z₀ π = C g C⁻¹ psiAt z₀ 1` for every mover, where `π` is the permutation of the mover and `g = P(π) U_0(1)`
its monodromy at cluster size `0`.

Archimedean step: T3 `exists_conj_movers`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology Metric General QOU.KZ.FuchsianFormal

variable {N n : ℕ} {b : Fin N → Fin n} {ζ : Fin N → ℝ}
  {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  {P : Equiv.Perm (Fin N) →* A} {Ω : Fin N → Fin N → A}

/-- **Clusters of points.** One unit `C` conjugates the monodromy of every mover, read at any base
point `z₀` of the ordered chamber, to its value at cluster size `0`. -/
theorem exists_conj_movers {ι : Type*} [Finite ι] (hΩ : General.FourT Ω)
    (hP : General.Equivariant P Ω) (κ : ℂ) (hb : IsClustering b ζ)
    (hD : NonResonant (κ • clusterSum b Ω)) (μ : ι → Mover b ζ)
    (hreg : ∀ i, ∀ᶠ e : ℝ in 𝓝[>] 0, ∀ t ∈ Icc (0 : ℝ) 1, (μ i).path e t ∈ kzRegion N)
    {U₀ : ι → ℝ → A} (hU₀ : ∀ i, IsFundSol (fun t => (μ i).coef Ω κ t 0) (U₀ i))
    (hcomm : ∀ i, Commute (P (μ i).perm * U₀ i 1) (κ • clusterSum b Ω))
    {z₀ : Fin N → ℂ} (hz₀ : Chamber z₀) :
    ∃ C : Aˣ, (∀ i, psiAt P Ω κ z₀ (μ i).perm =
      C * (P (μ i).perm * U₀ i 1) * (C⁻¹ : Aˣ) * psiAt P Ω κ z₀ 1) ∧
      ∀ Y : A, (∀ a b, Commute Y (Ω a b)) → Commute Y (C : A) := by
  obtain ⟨H, hH, hH0, hHe, hHc⟩ := exists_gauge_radCoef (Ω := Ω) (b := b) (ζ := ζ) κ hD
  have hHu : ∀ᶠ e : ℝ in 𝓝[>] 0, IsUnit (H e) := by
    have : Tendsto (fun e : ℝ => (e : ℂ)) (𝓝 0) (𝓝 0) :=
      Complex.continuous_ofReal.tendsto' 0 0 Complex.ofReal_zero
    have h1 : ∀ᶠ z in 𝓝 (0 : ℂ), IsUnit (H z) := by
      refine hH.continuousAt.eventually (Units.isOpen.mem_nhds ?_)
      rw [hH0]; exact isUnit_one
    exact nhdsWithin_le_nhds (this.eventually h1)
  have hall := eventually_all.2 fun i => eventually_psiAt_eq_conj (μ i) hΩ hP κ hb hD hH hH0 hHe
    (hreg i) (hU₀ i) (hcomm i)
  obtain ⟨e, h1, h2, h3⟩ := (hall.and (hHu.and (eventually_chamber hb))).exists
  obtain ⟨T, hT, hTc⟩ := exists_psiAt_eq_mul hΩ hP κ hz₀ h3
  refine ⟨T⁻¹ * h2.unit, fun i => ?_, fun Y hY => (hTc Y hY).units_inv_right.mul_right (hHc Y hY e)⟩
  obtain ⟨Y, hY1, hY2⟩ := h1 i
  have hY : Y = h2.unit * (P (μ i).perm * U₀ i 1) * (h2.unit⁻¹ : Aˣ) := by
    rw [← mul_assoc] at hY2
    rw [Units.eq_mul_inv_iff_mul_eq, IsUnit.unit_spec, hY2, mul_assoc]
  rw [hT, hT, hY] at hY1
  have := congrArg (fun a => ((T⁻¹ : Aˣ) : A) * a) hY1
  simp only [Units.inv_mul_cancel_left] at this
  rw [this, mul_inv_rev, inv_inv]
  simp only [Units.val_mul, mul_assoc]

end KZHolonomy.Cabling
