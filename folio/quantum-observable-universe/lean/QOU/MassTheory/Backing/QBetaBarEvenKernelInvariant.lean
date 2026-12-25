import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Group.Units.Hom
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# Backing for `prop:q-beta-bar-even-kernel-invariant`

Over a commutative ring `R`, with `q : Rˣ` a unit, the symmetric quantum integers
`[2]_q = q + q⁻¹`, `[3]_q = q² + 1 + q⁻²`, `h = q − q⁻¹`,
`ℏ_q = 1 − q⁻¹` and `b² = [3]_q/[2]_q²` (the quotient written with `Ring.inverse`):

1. the kernel `H(q) = [2]_q (1 − h² α)` is bar-even: `H(q⁻¹) = H(q)`;
2. the N=2 factor `f(q) = 1 − b² ℏ_q⁴` satisfies
   `f(q⁻¹) − f(q) = −b² ℏ_q⁴ (q⁴ − 1)`, which is non-zero over a domain when `q⁴ ≠ 1`,
   `[3]_q ≠ 0` and `[2]_q` is a unit (over a field the last follows from `q⁴ ≠ 1`);
3. at `q = 1 + t` (`1 + t` and `(1 + t)² + 1` units), with explicit remainders regular at
   `t = 0`, `ℏ_q⁴ = t⁴ − 4t⁵ + t⁶ E(t)`, `b² = 3/4 + t² B(t)`, hence
   `f = 1 − (3/4) t⁴ + 3 t⁵ + t⁶ G(t)`: the `t⁵` coefficient is `3 ≠ 0`. The rational
   constant is cleared: with `B₄ = 4B`, `G₄ = 4G` the ring statements are
   `4 b² = 3 + t² B₄(t)` and `4 f = 4 − 3 t⁴ + 12 t⁵ + t⁶ G₄(t)`.

-- Ref: [leitner2026] quantum-observable-universe/mass-habiro-plancherel/q-beta-bar-even-kernel-invariant.md
-/

namespace QOU.MassTheory.Backing.QBetaBarEvenKernelInvariant

variable {R : Type*} [CommRing R]

/-- `[2]_q = q + q⁻¹`. -/
def br2 (q : Rˣ) : R := q + ↑q⁻¹
/-- `[3]_q = q² + 1 + q⁻²`. -/
def br3 (q : Rˣ) : R := (q : R) ^ 2 + 1 + (↑q⁻¹ : R) ^ 2
/-- `h = q − q⁻¹`. -/
def hh (q : Rˣ) : R := q - ↑q⁻¹
/-- `ℏ_q = 1 − q⁻¹`. -/
def hbar (q : Rˣ) : R := 1 - ↑q⁻¹
/-- `b(q)² = [3]_q / [2]_q²`. -/
noncomputable def bsq (q : Rˣ) : R := br3 q * Ring.inverse (br2 q ^ 2)
/-- The `α_EM` kernel `H(q) = [2]_q (1 − h² α)`. -/
def kernelH (α : R) (q : Rˣ) : R := br2 q * (1 - hh q ^ 2 * α)
/-- The N=2 factor `1 − u² = 1 − b² ℏ_q⁴`. -/
noncomputable def factorN2 (q : Rˣ) : R := 1 - bsq q * hbar q ^ 4

theorem inverse_eq_of_mul_eq_one {a b : R} (h : a * b = 1) : Ring.inverse a = b := by
  have hu : IsUnit a := IsUnit.of_mul_eq_one (a := a) b h
  calc Ring.inverse a = Ring.inverse a * (a * b) := by rw [h, mul_one]
    _ = b := by rw [← mul_assoc, Ring.inverse_mul_cancel _ hu, one_mul]

/-- Item 1: the kernel is bar-even. -/
theorem kernelH_bar_even (α : R) (q : Rˣ) : kernelH α q⁻¹ = kernelH α q := by
  simp only [kernelH, br2, hh, inv_inv]
  ring

theorem bsq_bar (q : Rˣ) : bsq q⁻¹ = bsq q := by
  simp only [bsq, br2, br3, inv_inv]
  ring_nf

theorem hbar_bar (q : Rˣ) : hbar q⁻¹ = -q * hbar q := by
  simp only [hbar, inv_inv]
  linear_combination (-1 : R) * q.mul_inv

/-- Item 2: the bar defect of the N=2 factor. -/
theorem factorN2_bar_defect (q : Rˣ) :
    factorN2 q⁻¹ - factorN2 q = -(bsq q * hbar q ^ 4 * (q ^ 4 - 1)) := by
  simp only [factorN2, bsq_bar, hbar_bar q]
  ring

/-- Item 2: over a domain the N=2 factor is not bar-even. -/
theorem factorN2_not_bar_even [IsDomain R] (q : Rˣ) (h4 : (q : R) ^ 4 ≠ 1)
    (h3 : br3 q ≠ 0) (h2 : IsUnit (br2 q)) : factorN2 q⁻¹ ≠ factorN2 q := by
  intro h
  have hd := factorN2_bar_defect q
  rw [h, sub_self] at hd
  have hinv : Ring.inverse (br2 q ^ 2) ≠ 0 := by
    rw [← (h2.pow 2).unit_spec, Ring.inverse_unit]; exact Units.ne_zero _
  have hb : bsq q ≠ 0 := mul_ne_zero h3 hinv
  have hh' : hbar q ≠ 0 := by
    simp only [hbar]
    intro h0
    apply h4
    have hi : (↑q⁻¹ : R) = 1 := by linear_combination -h0
    have hq1 : (q : R) = 1 := by
      have := q.mul_inv; rw [hi, mul_one] at this; exact this
    rw [hq1, one_pow]
  have h4' : (q : R) ^ 4 - 1 ≠ 0 := sub_ne_zero.mpr h4
  exact (neg_ne_zero.mpr (mul_ne_zero (mul_ne_zero hb (pow_ne_zero 4 hh')) h4')) hd.symm

/-- Remainder of `ℏ⁴` at `q = 1 + t`. -/
noncomputable def remE (t : R) : R := (10 + 20 * t + 15 * t ^ 2 + 4 * t ^ 3) * Ring.inverse (1 + t) ^ 4
/-- Four times the remainder of `b²` at `q = 1 + t`: `B₄ = 4B`. -/
noncomputable def remB4 (t : R) : R := (t + 2) ^ 2 * Ring.inverse (((1 + t) ^ 2 + 1) ^ 2)
/-- Four times the remainder of the N=2 factor at `q = 1 + t`: `G₄ = 4G`. -/
noncomputable def remG4 (t : R) : R := -(3 * remE t + remB4 t * (1 - 4 * t + t ^ 2 * remE t))

theorem hbar_pow_four_expansion (t : R) (ht : IsUnit (1 + t)) :
    hbar ht.unit ^ 4 = t ^ 4 - 4 * t ^ 5 + t ^ 6 * remE t := by
  have hv : (1 + t) * (↑ht.unit⁻¹ : R) = 1 := by
    have := ht.unit.mul_inv; rwa [IsUnit.unit_spec] at this
  have hinv : Ring.inverse (1 + t) = (↑ht.unit⁻¹ : R) := inverse_eq_of_mul_eq_one hv
  simp only [hbar, remE, hinv]
  generalize (↑ht.unit⁻¹ : R) = v at hv ⊢
  linear_combination (-4*t^8*v^3 - 11*t^7*v^3 - 4*t^7*v^2 - 9*t^6*v^3 - 7*t^6*v^2 - 4*t^6*v
    - t^5*v^3 - 2*t^5*v^2 - 3*t^5*v - 4*t^5 + t^4*v^3 + t^4*v^2 + t^4*v + t^4 - t^3*v^3
    + t^2*v^3 - t^2*v^2 - t*v^3 + 2*t*v^2 - t*v + v^3 - 3*v^2 + 3*v - 1) * hv

theorem bsq_expansion (t : R) (ht : IsUnit (1 + t)) (hs : IsUnit ((1 + t) ^ 2 + 1)) :
    4 * bsq ht.unit = 3 + t ^ 2 * remB4 t := by
  have hv : (1 + t) * (↑ht.unit⁻¹ : R) = 1 := by
    have := ht.unit.mul_inv; rwa [IsUnit.unit_spec] at this
  have hS : ((1 + t) ^ 2 + 1) * Ring.inverse ((1 + t) ^ 2 + 1) = 1 :=
    Ring.mul_inverse_cancel _ hs
  generalize hSi : Ring.inverse ((1 + t) ^ 2 + 1) = Si at hS
  have hb : Ring.inverse (br2 ht.unit ^ 2) = Si ^ 2 * (1 + t) ^ 2 := by
    apply inverse_eq_of_mul_eq_one
    simp only [br2, IsUnit.unit_spec]
    generalize (↑ht.unit⁻¹ : R) = v at hv ⊢
    linear_combination (2*Si^2*t^2 + Si^2*t*v + 4*Si^2*t + Si^2*v + 3*Si^2) * hv
      + (Si*t^2 + 2*Si*t + 2*Si + 1) * hS
  have hS2 : Ring.inverse (((1 + t) ^ 2 + 1) ^ 2) = Si ^ 2 := by
    apply inverse_eq_of_mul_eq_one; linear_combination (((1 + t) ^ 2 + 1) * Si + 1) * hS
  simp only [bsq, remB4, hb, hS2, br3, IsUnit.unit_spec]
  generalize (↑ht.unit⁻¹ : R) = v at hv ⊢
  linear_combination (4*Si^2*t*v + 4*Si^2*v + 4*Si^2) * hv + (3*Si*t^2 + 6*Si*t + 6*Si + 3) * hS

/-- Item 3: the N=2 factor at `q = 1 + t` has `t⁵` coefficient `3` (here `12 = 4 · 3` after
clearing the `4`), so it is not even in `t`. -/
theorem factorN2_expansion (t : R) (ht : IsUnit (1 + t)) (hs : IsUnit ((1 + t) ^ 2 + 1)) :
    4 * factorN2 ht.unit = 4 - 3 * t ^ 4 + 12 * t ^ 5 + t ^ 6 * remG4 t := by
  have hB := bsq_expansion t ht hs
  have hE := hbar_pow_four_expansion t ht
  simp only [factorN2, remG4]
  linear_combination (-(hbar ht.unit ^ 4)) * hB + (-(3 + t ^ 2 * remB4 t)) * hE

/-- **`prop:q-beta-bar-even-kernel-invariant`**, items 1–3 bundled. -/
theorem q_beta_bar_even_kernel_invariant [IsDomain R] (α : R) (q : Rˣ) (t : R)
    (h4 : (q : R) ^ 4 ≠ 1) (h3 : br3 q ≠ 0) (h2 : IsUnit (br2 q))
    (ht : IsUnit (1 + t)) (hs : IsUnit ((1 + t) ^ 2 + 1)) :
    kernelH α q⁻¹ = kernelH α q ∧
    factorN2 q⁻¹ - factorN2 q = -(bsq q * hbar q ^ 4 * (q ^ 4 - 1)) ∧
    factorN2 q⁻¹ ≠ factorN2 q ∧
    hbar ht.unit ^ 4 = t ^ 4 - 4 * t ^ 5 + t ^ 6 * remE t ∧
    4 * bsq ht.unit = 3 + t ^ 2 * remB4 t ∧
    4 * factorN2 ht.unit = 4 - 3 * t ^ 4 + 12 * t ^ 5 + t ^ 6 * remG4 t :=
  ⟨kernelH_bar_even α q, factorN2_bar_defect q, factorN2_not_bar_even q h4 h3 h2,
    hbar_pow_four_expansion t ht, bsq_expansion t ht hs, factorN2_expansion t ht hs⟩

end QOU.MassTheory.Backing.QBetaBarEvenKernelInvariant
