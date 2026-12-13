import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.NoncommRing

/-!
# Candidate vertex words for the Yukawa vertex and the covariant derivative

Beans `qou-zefj` (Yukawa vertex word f f H) and `qou-huev` (covariant-derivative words).
Preregistered in `computations/probes/yukawa_covariant_vertex/PREREGISTRATION.md`.

Setting (generic, §7c): `S` a commutative ring of scalars, `A` an `S`-algebra, `h : S`, and
elements `s₀ s₁ : A` satisfying the quadratic Hecke relation `sᵢ * sᵢ = 1 + h • sᵢ`
(repo convention, `h = q − q⁻¹`). No braid relation, no order, no measured value is used.

## Results (all sorry-free)

* `jucysMurphy_two` : the tower element `J₂ = s₁ s₀² s₁` (the new strand passing once round the
  two old ones) equals `1 + h • (s₁ + s₁ s₀ s₁)`. So the covariant-derivative candidate
  `D = J₂ − 1` is exactly `h` times the `q`-Jucys–Murphy element: a derivative costs one power
  of `h`, to all orders.
* `chiralLines_mul_eq_zero` : with `q * qi = 1` and `h = q − qi`, the unnormalised left and right
  line projectors of one crossing, `Π_L = s + qi` and `Π_R = q − s`, multiply to zero.
* `pow_eight_sub_one` : `s⁸ − 1 = h • (s * (s⁶ + s⁴ + s² + 1))`.
* `yukawaSandwich_eq_smul` : the Yukawa candidate `Π_L(s₀) · s₁⁸ · Π_R(s₀)` (left line in, the
  Higgs `T(2,8)` word, right line out) equals `h • (Π_L(s₀) · s₁(s₁⁶ + s₁⁴ + s₁² + 1) · Π_R(s₀))`.
  The chirality flip through the Higgs word is divisible by `h`: it vanishes classically.

Reading only. That these elements ARE the Yukawa vertex and the covariant derivative is an
ansatz (owner, 2026-11-18: particle words are classes fixed by ansatz). Nothing here is wired.
The non-vanishing of the leading symbols is computed in the probe, not proved here.
-/

namespace QOU.StandardModel.YukawaCovariantVertexWords

variable {S A : Type*} [CommRing S] [Ring A] [Algebra S A]

/-- The tower (Jucys–Murphy) element of the step `H₂ ⊂ H₃` is `1 + h • (s₁ + s₁ s₀ s₁)`. -/
theorem jucysMurphy_two (h : S) (s₀ s₁ : A)
    (h₀ : s₀ * s₀ = 1 + h • s₀) (h₁ : s₁ * s₁ = 1 + h • s₁) :
    s₁ * s₀ * s₀ * s₁ = 1 + h • (s₁ + s₁ * s₀ * s₁) := by
  calc s₁ * s₀ * s₀ * s₁ = s₁ * (s₀ * s₀) * s₁ := by noncomm_ring
    _ = s₁ * (1 + h • s₀) * s₁ := by rw [h₀]
    _ = s₁ * s₁ + h • (s₁ * s₀ * s₁) := by
        rw [mul_add, add_mul, mul_one, mul_smul_comm, smul_mul_assoc]
    _ = 1 + h • (s₁ + s₁ * s₀ * s₁) := by
        rw [h₁, smul_add, add_assoc]

/-- The left and right line projectors of one crossing multiply to zero. -/
theorem chiralLines_mul_eq_zero (q qi : S) (s : A) (hq : qi * q = 1)
    (hs : s * s = 1 + (q - qi) • s) :
    (s + qi • (1 : A)) * (q • (1 : A) - s) = 0 := by
  have e1 : (s + qi • (1 : A)) * (q • (1 : A) - s)
      = q • s - s * s + (q * qi) • (1 : A) - qi • s := by
    simp only [add_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_add,
      smul_smul]
    abel
  rw [e1, hs, mul_comm q qi, hq, sub_smul, one_smul]
  abel

/-- `s⁸ − 1` is divisible by `h` under the quadratic relation. -/
theorem pow_eight_sub_one (h : S) (s : A) (hs : s * s = 1 + h • s) :
    s ^ 8 - 1 = h • (s * (s ^ 6 + s ^ 4 + s ^ 2 + 1)) := by
  have hsq : s ^ 2 - 1 = h • s := by rw [sq, hs]; abel
  have : s ^ 8 - 1 = (s ^ 2 - 1) * (s ^ 6 + s ^ 4 + s ^ 2 + 1) := by noncomm_ring
  rw [this, hsq, smul_mul_assoc]

/-- The Yukawa sandwich `Π_L(s₀) · s₁⁸ · Π_R(s₀)` is `h` times an element of the algebra. -/
theorem yukawaSandwich_eq_smul (q qi : S) (s₀ s₁ : A) (hq : qi * q = 1)
    (h₀ : s₀ * s₀ = 1 + (q - qi) • s₀) (h₁ : s₁ * s₁ = 1 + (q - qi) • s₁) :
    (s₀ + qi • (1 : A)) * s₁ ^ 8 * (q • (1 : A) - s₀)
      = (q - qi) • ((s₀ + qi • (1 : A)) * (s₁ * (s₁ ^ 6 + s₁ ^ 4 + s₁ ^ 2 + 1))
          * (q • (1 : A) - s₀)) := by
  have hz := chiralLines_mul_eq_zero q qi s₀ hq h₀
  have h8 : s₁ ^ 8 = 1 + (q - qi) • (s₁ * (s₁ ^ 6 + s₁ ^ 4 + s₁ ^ 2 + 1)) := by
    rw [← pow_eight_sub_one (q - qi) s₁ h₁]; abel
  rw [h8, mul_add, mul_one, add_mul, hz, zero_add, mul_smul_comm, smul_mul_assoc]

end QOU.StandardModel.YukawaCovariantVertexWords
