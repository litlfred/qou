import MathlibExt.CurveDifferential.Residue
import MathlibExt.InvolutionNumbers
import QOU.Transcendental.BringsSurface.CartanJet.CyclePeriod

/-!
# The classical jets of the Seiberg–Witten differential are exact

For a plane curve `P(X, z) = 0`, in particular the colour curve
`QOU.BringsSurface.colourCubicPoly`, let `f⁽ⁿ⁾ = dⁿf/dzⁿ`, computed with the unique derivation of the
functions of the curve that extends `d/dz`. For `n ≥ 1` the differential `f⁽ⁿ⁾ dz` is
`d(f⁽ⁿ⁻¹⁾)`. So its residue is zero at every point, its integral over every cycle is zero, and
the residue sums differ from the binding period `I(m)/m` at `q = 1`.

Archimedean step: T3 classical_jet_exactness

## References
- [leitner2026] brings-surface/sw-classical-jet-exactness
-/

set_option autoImplicit false

open Set Polynomial KaehlerDifferential MathlibExt.CurveDifferential

namespace QOU.Transcendental.BringsSurface

universe u

/-- **`prop:sw-classical-jet-exactness`.** (1) Exactness, over every commutative ring. (2) The
residue, defined at every Laurent expansion `φ` of the functions of the curve, vanishes. (3) The
integral over every cycle away from the branch points vanishes. (4) A residue sum times any
constant vanishes, so it is not `I(m)/m`. The functions `f` include `X`. -/
-- Ref: [leitner2026] brings-surface/sw-classical-jet-exactness
theorem classical_jet_exactness :
    (∀ (R : Type u) [CommRing R] (P : R[X][X]),
      ∃! δ : Derivation R (PlaneCurve P) (PlaneCurve P), δ (PlaneCurve.z P) = 1 ∧
        ∀ (f : PlaneCurve P) (n : ℕ),
          δ^[n + 1] f • D R (PlaneCurve P) (PlaneCurve.z P) = D R (PlaneCurve P) (δ^[n] f)) ∧
    (∀ (R : Type u) [CommRing R] (P : R[X][X]) (φ : PlaneCurve P →ₐ[R] LaurentSeries R),
      ∃! res : Ω[PlaneCurve P⁄R] →ₗ[R] R,
        (∀ f g, res (f • D R (PlaneCurve P) g) =
          (φ f * LaurentSeries.derivative R (φ g)).coeff (-1)) ∧
        ∀ δ : Derivation R (PlaneCurve P) (PlaneCurve P), δ (PlaneCurve.z P) = 1 →
          ∀ (f : PlaneCurve P) (n : ℕ),
            res (δ^[n + 1] f • D R (PlaneCurve P) (PlaneCurve.z P)) = 0) ∧
    (∀ (P : ℂ[X][X]) (δ : Derivation ℂ (PlaneCurve P) (PlaneCurve P)),
      δ (PlaneCurve.z P) = 1 → ∀ (f : PlaneCurve P) (n : ℕ),
      (∀ (k : ℕ) (φ : Fin k → ℝ → PlaneCurve P →ₐ[ℂ] ℂ) (z' : Fin k → ℝ → ℂ),
        (∀ i, ∀ t ∈ Icc (0 : ℝ) 1,
          HasDerivWithinAt (fun s => φ i s (PlaneCurve.z P)) (z' i t) (Icc 0 1) t) →
        (∀ i, ContinuousOn (z' i) (Icc 0 1)) →
        (∀ i, DifferentiableOn ℝ (fun s => φ i s (PlaneCurve.x P)) (Icc 0 1)) →
        Finset.univ.val.map (fun i => φ i 1) = Finset.univ.val.map (fun i => φ i 0) →
        ∑ i, ∫ t in (0 : ℝ)..1, φ i t (δ^[n + 1] f) * z' i t = 0) ∧
      ∀ (k : ℕ) (φ : Fin k → PlaneCurve P →ₐ[ℂ] LaurentSeries ℂ) (c : ℂ),
        c * ∑ p, (φ p (δ^[n + 1] f) *
            LaurentSeries.derivative ℂ (φ p (PlaneCurve.z P))).coeff (-1) = 0 ∧
        ∀ m : ℕ, 0 < m → c * ∑ p, (φ p (δ^[n + 1] f) *
            LaurentSeries.derivative ℂ (φ p (PlaneCurve.z P))).coeff (-1) ≠
          (InvolutionNumbers.involutionNumber m : ℂ) / m) := by
  have hex : ∀ (R : Type u) [CommRing R] (P : R[X][X])
      (δ : Derivation R (PlaneCurve P) (PlaneCurve P)), δ (PlaneCurve.z P) = 1 →
      ∀ (f : PlaneCurve P) (n : ℕ),
        δ^[n + 1] f • D R (PlaneCurve P) (PlaneCurve.z P) = D R (PlaneCurve P) (δ^[n] f) :=
    fun R _ P δ hδ f n => iterate_succ_smul (PlaneCurve.span_D_z P) δ hδ (D R _) f n
  have hres : ∀ (P : ℂ[X][X]) (δ : Derivation ℂ (PlaneCurve P) (PlaneCurve P)),
      δ (PlaneCurve.z P) = 1 → ∀ (f : PlaneCurve P) (n : ℕ)
      (φ : PlaneCurve P →ₐ[ℂ] LaurentSeries ℂ), (φ (δ^[n + 1] f) *
        LaurentSeries.derivative ℂ (φ (PlaneCurve.z P))).coeff (-1) = 0 := fun P δ hδ f n φ => by
    obtain ⟨res, hr, -⟩ := existsUnique_residue φ
    rw [← hr, iterate_succ_smul (PlaneCurve.span_D_z P) δ hδ (D ℂ _) f n, residue_D φ res hr]
  have hI : ∀ m, 0 < InvolutionNumbers.involutionNumber m := fun m => by
    induction m using Nat.twoStepInduction with
    | zero => exact Nat.one_pos
    | one => exact Nat.one_pos
    | more m _ h => exact Nat.add_pos_left h _
  refine ⟨fun R _ P => ?_, fun R _ P φ => ?_, fun P δ hδ f n => ⟨fun k φ z' hz hc hx hcyc =>
    sum_integral_jet_eq_zero δ hδ φ z' hz hc hx hcyc f n, fun k φ c => ?_⟩⟩
  · obtain ⟨δ, hδ, hu⟩ := PlaneCurve.existsUnique_d_dz P
    exact ⟨δ, ⟨hδ, hex R P δ hδ⟩, fun δ' h => hu δ' h.1⟩
  · obtain ⟨res, hr, hu⟩ := existsUnique_residue φ
    refine ⟨res, ⟨hr, fun δ hδ f n => ?_⟩, fun res' h => hu res' h.1⟩
    rw [hex R P δ hδ, residue_D φ res hr]
  · have h0 : ∑ p, (φ p (δ^[n + 1] f) *
        LaurentSeries.derivative ℂ (φ p (PlaneCurve.z P))).coeff (-1) = 0 :=
      Finset.sum_eq_zero fun p _ => hres P δ hδ f n (φ p)
    rw [h0, mul_zero]
    exact ⟨rfl, fun m hm => (div_ne_zero (Nat.cast_ne_zero.2 (hI m).ne')
      (Nat.cast_ne_zero.2 hm.ne')).symm⟩

end QOU.Transcendental.BringsSurface
