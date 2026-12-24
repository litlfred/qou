import BraidKnotOctonion.TwistKnotDiagram

/-!
# The state sum of a twist knot, summed over the summands of `V ⊗ V`

The trace of `value_twistCode` is evaluated on the irreducible summands of `V ⊗ V`. The zero-framed full
twist and the clasp are scalars on each summand, so the normalised value of `twistKnot p` is

  `(-1)ᵐ s^{2m(m+2)} Σ_j s^{4n(n+1)p} ζ_j [2n+1]`,  `n = m - j`

(`normValue_twistKnot`), with `ζ_j = claspEig` the scalar of the clasp. This holds for every `p ∈ ℤ`, over
any commutative ring in which `s² - s⁻²` and `[2m]!` are units.

-- Ref: [masbaum2003] Masbaum, Algebr. Geom. Topol. 3 (2003) 537–556, §5
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.TwistKnot

open Finset PLDiagram
open scoped TensorProduct
open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QOU.Mass.QuantumSl2.LinkDiagramRing

variable {R : Type*} [CommRing R]

section Strings

variable {s si : R} (hsi : s * si = 1) (m : ℕ)
variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))

local notation "Ř" => rCheck s si hsi m

/-- The inverse of the zero-framed full twist. -/
noncomputable def twist0Inv : Module.End R (V R m ⊗[R] V R m) :=
  zpowOf s si hsi (-(2 * (m : ℤ) * (m + 2))) • (Ring.inverse Ř * Ring.inverse Ř)

theorem twist0Inv_mul : twist0Inv hsi m * twist0 hsi m = 1 := by
  have h := Ring.inverse_mul_cancel _ (isUnit_rCheck s si hsi m)
  rw [twist0Inv, twist0, smul_mul_smul_comm, ← zpowOf_add, neg_add_cancel,
    show Ring.inverse Ř * Ring.inverse Ř * (Ř * Ř) = Ring.inverse Ř * (Ring.inverse Ř * Ř) * Ř by
      simp only [mul_assoc], h, mul_one, h]
  simp [zpowOf]

include hu hfact in
theorem twist0Inv_onStr :
    OnStr (s := s) (si := si) m (twist0Inv hsi m)
      (fun j => zpowOf s si hsi (-(4 * ((m : ℤ) - j) * ((m : ℤ) - j + 1)))) := fun j i hj => by
  have h := congrArg (twist0Inv hsi m) (twist0_onStr hsi m hu hfact j i hj)
  rw [← Module.End.mul_apply, twist0Inv_mul, Module.End.one_apply, LinearMap.map_smul] at h
  beta_reduce
  rw [h, smul_smul, ← h, ← zpowOf_add, neg_add_cancel]
  simp [zpowOf]

/-- The twist eigenvalue to the power `p`, on the summand `j`. -/
def twP (p : ℤ) (j : ℕ) : R := zpowOf s si hsi (4 * ((m : ℤ) - j) * ((m : ℤ) - j + 1) * p)

theorem zpowOf_pow (z : ℤ) (k : ℕ) : zpowOf s si hsi z ^ k = zpowOf s si hsi (z * k) := by
  simp only [zpowOf, ← Units.val_pow_eq_pow_val, ← zpow_natCast, ← zpow_mul]

include hu hfact in
/-- **The normalised state sum of `K_p`**, summed over the irreducible summands of `V ⊗ V`. -/
theorem normValue_twistKnot (p : ℤ) :
    normValue (rModelOf s si hsi m) (thetaUOf s si hsi m) (twistKnot p)
      = (-1) ^ m * zpowOf s si hsi (2 * (m : ℤ) * (m + 2))
        * ∑ j ∈ range (m + 1), twP hsi m p j * claspEig hsi m j * qintOf (s ^ 2) (si ^ 2) (2 * (m - j) + 1) := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  have hθ : ∀ z : ℤ, (((thetaUOf s si hsi m)⁻¹ ^ z : Rˣ) : R) = zpowOf s si hsi (-((m : ℤ) * (m + 2)) * z) :=
    fun z => by rw [thetaUOf, ← zpow_neg, ← zpow_mul]; rfl
  have main : ∀ (k : ℕ) (T : Module.End R (V R m ⊗[R] V R m)) (ζ : ℕ → R),
      OnStr (s := s) (si := si) m T ζ →
      LinearMap.trace R _ (kk s si m * (claspX hsi m * T ^ k))
        = ∑ j ∈ range (m + 1), claspEig hsi m j * ζ j ^ k * qintOf (s ^ 2) (si ^ 2) (2 * (m - j) + 1) :=
    fun k T ζ hT => trace_kK_of_string hqi hu m (hint_2m m hu hfact) _ _ fun j i hj _ =>
      (claspX_onStr hsi m hu hfact).mul m (hT.pow m k) j i hj
  rcases p with k | k
  · have h := main k _ _ (twist0_onStr hsi m hu hfact)
    rw [twist0, smul_pow, mul_smul_comm, mul_smul_comm, map_smul, smul_eq_mul, zpowOf_pow] at h
    rw [normValue, twistKnot, value_twistCode hsi m hu hfact, if_neg Bool.false_ne_true, writhe_twistCode,
      if_neg Bool.false_ne_true, hθ,
      show -((m : ℤ) * (m + 2)) * (-(2 * (k : ℤ)) - 2) = 2 * (m : ℤ) * (m + 2) + 2 * (m : ℤ) * (m + 2) * k by ring,
      zpowOf_add]
    calc _ = (-1) ^ m * zpowOf s si hsi (2 * (m : ℤ) * (m + 2)) * (zpowOf s si hsi (2 * (m : ℤ) * (m + 2) * k)
          * LinearMap.trace R _ (kk s si m * (claspX hsi m * (Ř * Ř) ^ k))) := by ring
      _ = _ := by
        rw [h]; congr 1
        refine sum_congr rfl fun j _ => ?_
        rw [twP, zpowOf_pow]; simp only [Int.ofNat_eq_coe]; ring
  · have h := main (k + 1) _ _ (twist0Inv_onStr hsi m hu hfact)
    rw [twist0Inv, smul_pow, mul_smul_comm, mul_smul_comm, map_smul, smul_eq_mul, zpowOf_pow] at h
    rw [normValue, twistKnot, value_twistCode hsi m hu hfact, if_pos rfl, writhe_twistCode,
      if_pos rfl, hθ,
      show -((m : ℤ) * (m + 2)) * (2 * ((k + 1 : ℕ) : ℤ) - 2)
        = 2 * (m : ℤ) * (m + 2) + -(2 * (m : ℤ) * (m + 2)) * ((k + 1 : ℕ) : ℤ) by ring,
      zpowOf_add]
    calc _ = (-1) ^ m * zpowOf s si hsi (2 * (m : ℤ) * (m + 2))
          * (zpowOf s si hsi (-(2 * (m : ℤ) * (m + 2)) * ((k + 1 : ℕ) : ℤ))
          * LinearMap.trace R _ (kk s si m * (claspX hsi m * (Ring.inverse Ř * Ring.inverse Ř) ^ (k + 1)))) := by ring
      _ = _ := by
        rw [h]; congr 1
        refine sum_congr rfl fun j _ => ?_
        rw [twP, zpowOf_pow, Int.negSucc_eq,
          show -(4 * ((m : ℤ) - j) * ((m : ℤ) - j + 1)) * ((k + 1 : ℕ) : ℤ)
            = 4 * ((m : ℤ) - j) * ((m : ℤ) - j + 1) * -((k : ℤ) + 1) by push_cast; ring]
        ring

end Strings

end QOU.Mass.QuantumSl2.TwistKnot
