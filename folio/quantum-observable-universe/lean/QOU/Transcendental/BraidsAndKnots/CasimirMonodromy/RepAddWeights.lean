import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.LiftMulLogSum
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CommuteHalfTurn
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.RepZero

/-!
# Shifting the residues by weights twists the monodromy by an explicit factor

Replace the residues `Ω_ab` by `Ω_ab + w_a + w_b`, where the `w_a` commute with each other and with
the residues, and are relabelled by the lifts `S_j`. There is a unit `G`, the same for every `j`,
with

  `ρ'(σ_j) = G (ρ(σ_j) · exp(2πi κ (w_j + w_{j+1}))) G⁻¹`.

`G` is the exponential of the logarithms at the base point (`logSum`). The lift `S_j` carries the
logarithms at the end of the half-turn `γ_j` to those at the base point, plus `iπ` for the pair
`{j, j+1}`, which occurs twice in the sum over `a, b` (`lift_mul_logSum`).

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 3.5, Cor. 3.6.

Archimedean step: T3 `BraidedResidues.monodromyRep_addWeights_σ` (exponentials of commuting sums).
-/

set_option autoImplicit false

open Set Complex

namespace KZHolonomy.BraidedResidues

open QOU.MathlibExt.Braid

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (D : BraidedResidues m A) (κ : ℂ) {w : Fin (m + 1) → A}

noncomputable local instance : NormedAlgebra ℚ A := NormedAlgebra.restrictScalars ℚ ℂ A

/-- **Twisting the monodromy.** Adding `w_a + w_b` to the residues conjugates the monodromy by a
fixed unit `G` and multiplies `σ_j` by `exp(2πi κ (w_j + w_{j+1}))`. Everything that commutes with all
`w_a` commutes with `G`. -/
theorem monodromyRep_addWeights_σ (h : D.Weights w) :
    ∃ G : Aˣ, (∀ c : A, (∀ a, Commute c (w a)) → Commute c (G : A)) ∧ ∀ j : Fin m, ((D.addWeights h).monodromyRep κ (σ j) : A) =
      G * (D.monodromyRep κ (σ j) * NormedSpace.exp ((2 * Real.pi * I * κ) • (w j.castSucc + w j.succ))) *
        ↑G⁻¹ := by
  have hcl : ∀ {c : A}, (∀ a, Commute c (w a)) → ∀ z, Commute c (logSum κ w z) := fun hc z =>
    Commute.sum_right _ _ _ fun p _ => ((hc p.1).add_right (hc p.2)).smul_right _
  refine ⟨(NormedSpace.isUnit_exp (logSum κ w (basePt 1))).unit, fun c hc => (hcl hc _).exp_right, fun j => ?_⟩
  set e : A := (2 * Real.pi * I * κ) • (w j.castSucc + w j.succ) with he
  have hw : ∀ z, ∀ a, Commute (logSum κ w z) (w a) := fun z a =>
    (hcl (fun b => h.comm a b) z).symm
  have hTw : ∀ a, Commute (w a) ((D.cocycle κ).halfTurn j : A) := fun a =>
    D.commute_halfTurn κ (h.res a) j
  have hTl : Commute (logSum κ w (basePt 1)) ((D.cocycle κ).halfTurn j : A) :=
    (hcl (fun a => (hTw a).symm) _).symm
  have hTe : Commute ((D.cocycle κ).halfTurn j : A) e :=
    ((hTw _).symm.add_right (hTw _).symm).smul_right _
  have hSe : Commute (D.S j : A) e := by
    refine Commute.smul_right ?_ _
    show (D.S j : A) * _ = _ * _
    rw [mul_add, h.carries, h.carries, adjSwap, Equiv.swap_apply_left, Equiv.swap_apply_right,
      add_mul, add_comm]
  have hle : Commute (logSum κ w (basePt 1)) e := ((hw _ _).add_right (hw _ _)).smul_right _
  -- `S_j` carries the exponentials as it carries the logarithms
  have hexp : (D.S j : A) * NormedSpace.exp (logSum κ w (basePt (adjSwap j))) =
      NormedSpace.exp (logSum κ w (basePt 1)) * NormedSpace.exp e * D.S j := by
    rw [← NormedSpace.exp_add_of_commute hle, ← Units.mul_inv_eq_iff_eq_mul,
      ← NormedSpace.exp_units_conj, (Units.mul_inv_eq_iff_eq_mul _).2 (D.lift_mul_logSum κ h j)]
  have hG : NormedSpace.exp (logSum κ w (basePt (adjSwap j)) - logSum κ w (basePt 1)) *
      NormedSpace.exp (logSum κ w (basePt 1)) =
        NormedSpace.exp (logSum κ w (basePt (adjSwap j))) := by
    rw [← NormedSpace.exp_add_of_commute, sub_add_cancel]
    exact ((hcl (fun a => hw _ a) _).symm).sub_left (Commute.refl _)
  rw [Units.eq_mul_inv_iff_mul_eq, IsUnit.unit_spec,
    monodromyRep, monodromyRep, Cocycle.rep_σ,
    Cocycle.rep_σ, Units.val_mul, Units.val_mul, halfTurn_addWeights]
  calc _ = (D.S j : A) * (NormedSpace.exp (logSum κ w (basePt (adjSwap j)) -
        logSum κ w (basePt 1)) * NormedSpace.exp (logSum κ w (basePt 1))) * (D.cocycle κ).halfTurn j := by
        show (D.S j : A) * (_ * ((D.cocycle κ).halfTurn j : A)) * _ = _
        rw [mul_assoc, mul_assoc, ← (hTl.exp_left).eq]; simp only [mul_assoc]
    _ = NormedSpace.exp (logSum κ w (basePt 1)) *
        (NormedSpace.exp e * (D.S j * (D.cocycle κ).halfTurn j)) := by
        rw [hG, hexp]; simp only [mul_assoc]
    _ = _ := by rw [((hSe.symm.mul_right hTe.symm).exp_left).eq]

end KZHolonomy.BraidedResidues
