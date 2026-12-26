import QOU.SpecialFunctions.QThetaTerm
import QOU.Transcendental.MathlibExt.QEulerSeries.PochInfShift

/-!
# `(b; q)_n (b qⁿ; q)_∞ = (b; q)_∞`

Induction on `n` in both directions.

Archimedean step: T3 pochZ_mul_pochInf
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QBorelLaplace

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe MathlibExt.QEulerSeries

variable {A : Type*} [NormedCommRing A] [NormOneClass A] [CompleteSpace A]

/-- `(b; q)_n (b qⁿ; q)_∞ = (b; q)_∞` for every integer `n`. -/
theorem pochZ_mul_pochInf {q : Aˣ} (hq : ‖(q : A)‖ < 1) (b : Aˣ)
    (hb : ∀ j : ℕ, IsUnit (1 - ((b * q ^ (-(j + 1 : ℤ)) : Aˣ) : A))) (n : ℤ) :
    pochZ q b n * pochInf (q : A) ((b * q ^ n : Aˣ) : A) = pochInf (q : A) b := by
  have hs : ∀ n : ℤ, pochInf (q : A) ((b * q ^ n : Aˣ) : A)
      = (1 - ((b * q ^ n : Aˣ) : A)) * pochInf (q : A) ((b * q ^ (n + 1) : Aˣ) : A) := fun n => by
    rw [pochInf_shift hq, ← Units.val_mul, mul_assoc, ← zpow_add_one]
  cases n with
  | ofNat n =>
    show (∏ i ∈ range n, (1 - ((b * q ^ (i : ℤ) : Aˣ) : A))) *
      pochInf (q : A) ((b * q ^ (n : ℤ) : Aˣ) : A) = _
    induction n with
    | zero => simp
    | succ n ih => rw [prod_range_succ, ← ih, hs n, Nat.cast_succ]; ring
  | negSucc n =>
    have h : ∀ k : ℕ, pochInf (q : A) ((b * q ^ (-(k : ℤ)) : Aˣ) : A)
        = (∏ i ∈ range k, (1 - ((b * q ^ (-(i + 1 : ℤ)) : Aˣ) : A))) * pochInf (q : A) b := by
      intro k
      induction k with
      | zero => simp
      | succ k ih =>
        rw [hs, show -((k + 1 : ℕ) : ℤ) + 1 = -k by push_cast; ring, ih, prod_range_succ]
        push_cast; ring
    have hU : IsUnit (∏ i ∈ range (n + 1), (1 - ((b * q ^ (-(i + 1 : ℤ)) : Aˣ) : A))) :=
      IsUnit.prod_iff.mpr fun i _ => hb i
    show Ring.inverse (∏ i ∈ range (n + 1), (1 - ((b * q ^ (-(i + 1 : ℤ)) : Aˣ) : A))) *
      pochInf (q : A) ((b * q ^ (-((n + 1 : ℕ) : ℤ)) : Aˣ) : A) = _
    rw [h, ← mul_assoc, Ring.inverse_mul_cancel _ hU, one_mul]

end QOU.SpecialFunctions.QBorelLaplace
