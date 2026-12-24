import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.RadialTrunc
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.HalfTurnEq
import MathlibExt.PowerSeriesTruncation
import Mathlib.RingTheory.PowerSeries.Inverse

/-!
# The formal monodromy of the Casimir connection, over `A⟦h⟧`

`formalRep D : B_{m+1} → (A⟦h⟧)ˣ` is the monodromy of the connection

  `d − h Σ_{a,b} Ω_ab d log(z_a − z_b)`

with `h` a formal variable. It sends `σ_j` to `S_j Σ_k h^k u_k`, where `u_k` is the iterated
integral of the connection form along the half-turn `γ_j` (`formalHalfTurn_eq`).

The transports `Φ(σ)` from the centre to `p_σ` are series of iterated integrals along segments.
They form a `Cocycle` (`formalCocycle`) because they do modulo `h^N` for every `N`: there the
formal connection is an ordinary one, with residues that are operators on `A^N ≅ A⟦h⟧/(h^N)`
(`truncRep`), and `cocycle` applies to it.

The sum over `a, b` counts each pair twice, so the variable `h` here is half of the one in
`d − h Σ_{a<b} Ω_ab d log(z_a − z_b)`.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), §3 and Theorem 7.1.

Archimedean step: T3 `BraidedResidues.formalHalfTurn_eq` (iterated integrals along `γ_j`).
-/

set_option autoImplicit false

open Set

namespace KZHolonomy

open QOU.MathlibExt.Braid PowerSeries

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- `A⟦h⟧` acting on `A^N ≅ A⟦h⟧/(h^N)` by bounded operators. -/
noncomputable def truncL (N : ℕ) : A⟦X⟧ →+* ((Fin N → A) →L[ℂ] (Fin N → A)) where
  toFun f := ⟨truncOp ℂ N f, by
    refine continuous_pi fun i => ?_
    show Continuous fun v : Fin N → A => coeff i (f * ofVec v)
    simp only [coeff_mul, coeff_ofVec]
    refine continuous_finset_sum _ fun p _ => continuous_const.mul ?_
    split_ifs
    exacts [continuous_apply _, continuous_const]⟩
  map_one' := ContinuousLinearMap.coe_injective (map_one (truncOp ℂ N))
  map_zero' := ContinuousLinearMap.coe_injective (map_zero (truncOp ℂ N))
  map_add' f g := ContinuousLinearMap.coe_injective (map_add (truncOp ℂ N) f g)
  map_mul' f g := ContinuousLinearMap.coe_injective (map_mul (truncOp ℂ N) f g)

/-- The representation of `A⟦h⟧` on `A^N ≅ A⟦h⟧/(h^N)`, with `‖a h^k‖ ≤ ‖a‖`. -/
noncomputable def truncRep (N : ℕ) : TruncRep A N ((Fin N → A) →L[ℂ] (Fin N → A)) where
  hom := truncL N
  term k := LinearMap.mkContinuous
    { toFun := fun a : A => truncL N (C a * X ^ k)
      map_add' := fun a b => by rw [map_add, add_mul, map_add]
      map_smul' := fun (c : ℂ) a => by
        refine ContinuousLinearMap.ext fun v => funext fun i => ?_
        show coeff i (C (c • a) * X ^ k * ofVec v) = c • coeff i (C a * X ^ k * ofVec v)
        rw [mul_assoc, mul_assoc, coeff_C_mul, coeff_C_mul, smul_mul_assoc] } 1 fun a => by
    rw [one_mul]
    refine ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg a) fun v => ?_
    refine (pi_norm_le_iff_of_nonneg (by positivity)).2 fun i => ?_
    show ‖coeff i (C a * X ^ k * ofVec v)‖ ≤ _
    rw [mul_assoc, coeff_C_mul, coeff_X_pow_mul', coeff_ofVec]
    refine (norm_mul_le _ _).trans (mul_le_mul_of_nonneg_left ?_ (norm_nonneg _))
    split_ifs
    exacts [norm_le_pi_norm v _, by simp, by simp]
  term_apply _ _ := rfl
  hom_mk a := by
    refine ContinuousLinearMap.ext fun v => ?_
    rw [ContinuousLinearMap.sum_apply]
    exact (LinearMap.congr_fun (truncOp_mk ℂ N a) v).trans (LinearMap.sum_apply _ _ _)

variable [CompleteSpace A]

/-- A series of iterated integrals starts with `1`, so it is a unit. -/
noncomputable def dysonUnit (Y : ℝ → A) : A⟦X⟧ˣ :=
  have h : constantCoeff (dysonSeries Y 1) = ((1 : Aˣ) : A) := by
    rw [← coeff_zero_eq_constantCoeff_apply, dysonSeries, coeff_mk]; rfl
  ⟨dysonSeries Y 1, invOfUnit _ 1, mul_invOfUnit _ 1 h, invOfUnit_mul _ 1 h⟩

namespace BraidedResidues

variable {m : ℕ} (D : BraidedResidues m A)

/-- The residues `h Ω_ab` over `A⟦h⟧`, with the lifts `S_j`. -/
noncomputable def formal : BraidedResidues m A⟦X⟧ := D.scale C X fun a => (commute_X (C a)).symm

/-- The formal transports from the centre to the configurations `p_σ`. -/
noncomputable def formalCocycle : D.formal.Cocycle :=
  Cocycle.ofImages (fun N => (truncRep (A := A) N).hom)
    (fun _ _ h => eq_of_truncOp ℂ fun N => congrArg ContinuousLinearMap.toLinearMap (h N))
    (D' := fun N => D.trunc (truncRep N)) (fun _ _ _ => (map_mul _ _ _).symm)
    (fun N => (D.trunc (truncRep N)).cocycle 1)
    (fun σ => dysonUnit (radialX (kzFormOf D.Ω 1) (kzCenter (m + 1)) (basePt σ)))
    fun N σ => Units.ext (radialTransport_trunc D (truncRep N) σ).symm

/-- **The formal monodromy representation** `B_{m+1} → (A⟦h⟧)ˣ`. -/
noncomputable def formalRep : BraidGroup m →* A⟦X⟧ˣ := D.formalCocycle.rep

/-- The transport over `A⟦h⟧` along the half-turn `γ_j` is the series of iterated integrals. -/
theorem formalHalfTurn_eq (j : Fin m) : D.formalCocycle.halfTurn j =
    dysonUnit fun t => kzFormOf D.Ω 1 (genPath j t) (genPath' j t) := by
  refine Units.ext (eq_of_truncOp ℂ fun N => ?_)
  have h := (D.trunc (truncRep (A := A) N)).halfTurn_eq 1 j
    (isTransport_trunc D (truncRep N) (continuousOn_coeffOf 1 D.fourT j))
  have hΦ := D.formalCocycle.map_halfTurn (truncRep (A := A) N).hom
    ((D.trunc (truncRep N)).cocycle 1)
    (fun σ => Units.ext (radialTransport_trunc D (truncRep N) σ).symm) j
  exact congrArg ContinuousLinearMap.toLinearMap ((congrArg Units.val hΦ).trans h)

end BraidedResidues

end KZHolonomy
