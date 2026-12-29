import QOU.Transcendental.Confinement.SecondMomentPositive
import QOU.Transcendental.Confinement.SU3FluxFieldCharge

set_option autoImplicit false

/-!
# The second moment of the integer charge of `SU(3)` is positive on the `2⁴` lattice

For the Wilson weight at every real `β`, Haar measure on the links and the mass parameter `3 / 2`,
`0 < ⟨Q²⟩` on the `2⁴` lattice (`overlap_second_moment_pos`). The flux field of `FluxFieldCharge` has
charge at most `-2` by finitely many strict inequalities between continuous functions of the links,
so the same bound holds on an open set of fields.

No numerical lower bound is given, and nothing is said about other volumes. Since `⟨Q⟩ = 0`
(`SU3OverlapMeanZero`), this is also the variance.

Archimedean step: T3 `overlap_second_moment_pos`
-/

namespace QOU.Transcendental.Confinement.SU3WilsonAreaLaw

open Module QOU.StandardModel.TorusPlaquetteCharge QOU.StandardModel.TorusWilsonKernel
open QOU.StandardModel.FluxFieldCharge
open QOU.Transcendental.Confinement.HeatBath
open SpectralAsymmetry

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

/-- **`0 < ⟨Q²⟩` on the `2⁴` lattice, at every coupling.** -/
theorem overlap_second_moment_pos (h3 : finrank ℂ V = 3) (β : ℝ) :
    0 < expect (torusWeight V 2 β) fun U => overlapCharge 2 (3 / 2) U ^ 2 := by
  have hop : ∀ l, Continuous fun U : Link 2 → SU V => op (U l) := fun l =>
    (continuous_subtype_val.comp continuous_subtype_val).comp (continuous_apply l)
  have hT : ∀ x y, Continuous fun U : Link 2 → SU V =>
      inner ℂ x ((wilsonKernel V 2 (3 / 2)).op (fun l => (op (U l) : V →ₗ[ℂ] V)) y) := fun x y => by
    refine continuous_const.inner ?_
    simp only [LinkKernel.op, LinkKernel.hop, LinearMap.add_apply, LinearMap.sum_apply]
    refine continuous_const.add
      (continuous_finset_sum _ fun l _ => continuous_finset_sum _ fun a _ => Continuous.add ?_ ?_)
    · exact ((wilsonKernel V 2 (3 / 2)).X l a).continuous_of_finiteDimensional.comp ((hop l).clm_apply continuous_const)
    · exact ((wilsonKernel V 2 (3 / 2)).Y l a).continuous_of_finiteDimensional.comp
        (((ContinuousLinearMap.adjoint (𝕜 := ℂ) (E := V) (F := V)).continuous.comp
          (hop l)).clm_apply continuous_const)
  obtain ⟨b, U₀, hf, -⟩ := exists_overlapCharge_le h3
  obtain ⟨w, hw⟩ := exists_dominant hf
  let O : Set (Link 2 → SU V) := {U | ∀ a,
    ∑ c, ‖inner ℂ (w a) ((wilsonKernel V 2 (3 / 2)).op (fun l => (op (U l) : V →ₗ[ℂ] V)) (w c))‖ <
      2 * (inner ℂ (w a) ((wilsonKernel V 2 (3 / 2)).op (fun l => (op (U l) : V →ₗ[ℂ] V)) (w a))).re}
  have hO : IsOpen O := by
    simp only [O, Set.setOf_forall]
    exact isOpen_iInter_of_finite fun a => isOpen_lt
      (continuous_finset_sum _ fun c _ => (hT _ _).norm)
      (continuous_const.mul (Complex.continuous_re.comp (hT _ _)))
  let Fs : ℕ → C(Link 2 → SU V, ℝ) := fun n =>
    ⟨fun U => (wilsonKernel V 2 (3 / 2)).charge (ramp n) fun l => (op (U l) : V →ₗ[ℂ] V),
      ((LinkKernelLimit.charge_ramp_spec (wilsonKernel V 2 (3 / 2))).1 n).comp (continuous_pi hop)⟩
  have hW : ∀ U, 0 < torusWeight V 2 β U := fun U => by
    change 0 < weight (wilson V β) U
    exact Finset.prod_pos fun p _ => Real.exp_pos _
  have hlim : ∀ U, Filter.Tendsto (fun n => Fs n U) Filter.atTop
      (nhds (overlapCharge 2 (3 / 2) U)) := fun U => (LinkKernelLimit.charge_ramp_spec (wilsonKernel V 2 (3 / 2))).2 _
  have hc : ∀ U : Link 2 → SU V, overlapCharge 2 (3 / 2) U =
      (wilsonKernel V 2 (3 / 2)).charge Real.sign fun l => (op (U l) : V →ₗ[ℂ] V) := fun U => by
    rw [overlapCharge]
  have hC : ∀ U : Link 2 → SU V, |overlapCharge 2 (3 / 2) U| ≤ finrank ℂ (Field V 2) := fun U => by
    rw [hc]
    exact LinkKernel.abs_charge_le _ (fun x => abs_le.2 ⟨neg_one_le_sign x, sign_le_one x⟩) _
  have hQ : ∀ U ∈ O, overlapCharge 2 (3 / 2) U ≠ 0 := fun U hU h => by
    have h1 : overlapCharge 2 (3 / 2) U ≤ -2 := by
      rw [hc]; exact charge_le_of_dominant h3 hU
    linarith
  exact expect_sq_pos _ hW _ Fs hlim hC hO ⟨U₀, hw⟩ hQ

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw
