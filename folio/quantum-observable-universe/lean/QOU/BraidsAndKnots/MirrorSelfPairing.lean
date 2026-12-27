import QOU.StandardModel.PhotonGaugeBlindReadout

/-!
# The mirror self-pairing of `β = σ₁σ₂⁻¹` under a Markov trace

Take the mirror reading of the chirality factor: `β*` inverts each letter of `β` and keeps
their order. For `β = σ₁σ₂⁻¹` this gives `β* = σ₁⁻¹σ₂`. Let `τ` be any trace on an algebra
whose elements `a = σ₁` and `b = σ₂` satisfy the `H₃(q)` relations (`HeckeH3Rel`), with
`h = q − q⁻¹`, and suppose that `τ` has the Markov property `τ(x σ₂) = z τ(x)` at
`x = σ₁⁻¹` and is normalised by `τ(1) = 1`, `τ(σ₁) = z`. Then

  `τ(β β*) = z (z − h)`   (`selfPairing_mirror`).

The proof is the braid identity `σ₂σ₁σ₂⁻¹ = σ₁⁻¹σ₂σ₁` followed by one cyclic move. It shows that
`ββ* = σ₁σ₂⁻¹σ₁⁻¹σ₂` is conjugate to `σ₁⁻¹σ₂`, whose closure is an unknot diagram. So the
self-pairing is `z(z − h)` for every Markov trace, and in particular it is not `1 − h²` at the
Jones values of `z`, for the Ocneanu trace. The self-pairing values under each reading of
the star are collected in `prop:chirality-self-pairing-values`.

Only the ring axioms, `HeckeH3Rel` and the stated properties of `τ` are used.

-- Ref: [jones1987] V. F. R. Jones, Hecke algebra representations of braid groups and link
--      polynomials, Ann. Math. 126 (1987) (Ocneanu trace, Markov property)
-- Ref: [leitner2026] prop:chirality-self-pairing-values
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MirrorSelfPairing

open QOU.Mass.BorromeanPhotonFactorisation (HeckeH3Rel)
open QOU.StandardModel.PhotonGaugeBlindReadout (unitA units_braid)

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
variable {h : R} {a b : A}

/-- In the units, `σ₂ σ₁ σ₂⁻¹ σ₁⁻¹ = σ₁⁻¹ σ₂`. -/
theorem units_conj (H : HeckeH3Rel h a b) :
    H.unitB * unitA H * H.unitB⁻¹ * (unitA H)⁻¹ = (unitA H)⁻¹ * H.unitB := by
  have hb := units_braid H
  -- `x y x = y x y` gives `y x y⁻¹ = x⁻¹ y x`.
  have key : H.unitB * unitA H * H.unitB⁻¹ = (unitA H)⁻¹ * H.unitB * unitA H := by
    calc H.unitB * unitA H * H.unitB⁻¹
        = (unitA H)⁻¹ * (unitA H * H.unitB * unitA H) * H.unitB⁻¹ := by group
      _ = (unitA H)⁻¹ * (H.unitB * unitA H * H.unitB) * H.unitB⁻¹ := by rw [hb]
      _ = (unitA H)⁻¹ * H.unitB * unitA H := by group
  rw [key]; group

/-- **The mirror self-pairing of `σ₁σ₂⁻¹` is `z(z − h)` under any Markov trace.** -/
theorem selfPairing_mirror (H : HeckeH3Rel h a b) (τ : A → R) (z : R)
    (hcyc : ∀ x y : A, τ (x * y) = τ (y * x))
    (hsub : ∀ x y : A, τ (x - y) = τ x - τ y)
    (hsmul : ∀ (r : R) (x : A), τ (r • x) = r * τ x)
    (h1 : τ 1 = 1) (ha : τ a = z)
    (hmarkov : τ ((a - h • 1) * b) = z * τ (a - h • 1)) :
    τ (a * (b - h • 1) * (a - h • 1) * b) = z * (z - h) := by
  have hu := congrArg Units.val (units_conj H)
  simp only [Units.val_mul, HeckeH3Rel.unitB_val, HeckeH3Rel.unitB_inv,
    QOU.StandardModel.PhotonGaugeBlindReadout.unitA_val] at hu
  have hainv : (((unitA H)⁻¹ : Aˣ) : A) = a - h • 1 := rfl
  rw [hainv] at hu
  -- Move the last `b` to the front, then use `hu`.
  have hrot : τ (a * (b - h • 1) * (a - h • 1) * b) = τ (b * a * (b - h • 1) * (a - h • 1)) := by
    rw [hcyc]; simp only [mul_assoc]
  rw [hrot, hu, hmarkov, hsub, hsmul, h1, ha, mul_one]

end QOU.BraidKnot.MirrorSelfPairing
