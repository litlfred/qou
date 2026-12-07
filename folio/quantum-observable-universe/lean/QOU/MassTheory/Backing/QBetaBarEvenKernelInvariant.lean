import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# Backing for `prop:q-beta-bar-even-kernel-invariant`

Over a field `K` with `q ≠ 0`, with the symmetric quantum integers
`[2]_q = q + q⁻¹`, `[3]_q = q² + 1 + q⁻²`, `h = q − q⁻¹`,
`ℏ_q = 1 − q⁻¹` and `b² = [3]_q/[2]_q²`:

1. the kernel `H(q) = [2]_q (1 − h² α)` is bar-even: `H(q⁻¹) = H(q)`;
2. the N=2 factor `f(q) = 1 − b² ℏ_q⁴` satisfies
   `f(q⁻¹) − f(q) = −b² ℏ_q⁴ (q⁴ − 1)`, which is non-zero when `q⁴ ≠ 1` and
   `[3]_q ≠ 0`;
3. at `q = 1 + t`, with explicit remainders regular at `t = 0`,
   `ℏ_q⁴ = t⁴ − 4t⁵ + t⁶ E(t)`, `b² = 3/4 + t² B(t)`, hence
   `f = 1 − (3/4) t⁴ + 3 t⁵ + t⁶ G(t)`: the `t⁵` coefficient is `3 ≠ 0`.

The field is needed only for `q⁻¹` and the quotient defining `b²`.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/q-beta-bar-even-kernel-invariant.md
-/

namespace QOU.MassTheory.Backing.QBetaBarEvenKernelInvariant

variable {K : Type*} [Field K]

/-- `[2]_q = q + q⁻¹`. -/
def br2 (q : K) : K := q + q⁻¹
/-- `[3]_q = q² + 1 + q⁻²`. -/
def br3 (q : K) : K := q ^ 2 + 1 + q⁻¹ ^ 2
/-- `h = q − q⁻¹`. -/
def hh (q : K) : K := q - q⁻¹
/-- `ℏ_q = 1 − q⁻¹`. -/
def hbar (q : K) : K := 1 - q⁻¹
/-- `b(q)² = [3]_q / [2]_q²`. -/
def bsq (q : K) : K := br3 q / br2 q ^ 2
/-- The `α_EM` kernel `H(q) = [2]_q (1 − h² α)`. -/
def kernelH (α q : K) : K := br2 q * (1 - hh q ^ 2 * α)
/-- The N=2 factor `1 − u² = 1 − b² ℏ_q⁴`. -/
def factorN2 (q : K) : K := 1 - bsq q * hbar q ^ 4

/-- Item 1: the kernel is bar-even. -/
theorem kernelH_bar_even (α q : K) : kernelH α q⁻¹ = kernelH α q := by
  simp only [kernelH, br2, hh, inv_inv]
  ring

theorem bsq_bar (q : K) : bsq q⁻¹ = bsq q := by
  simp only [bsq, br2, br3, inv_inv]
  ring

theorem hbar_bar (q : K) (hq : q ≠ 0) : hbar q⁻¹ = -q * hbar q := by
  simp only [hbar, inv_inv]
  field_simp
  ring

/-- Item 2: the bar defect of the N=2 factor, and its non-vanishing. -/
theorem factorN2_bar_defect (q : K) (hq : q ≠ 0) :
    factorN2 q⁻¹ - factorN2 q = -(bsq q * hbar q ^ 4 * (q ^ 4 - 1)) := by
  simp only [factorN2, bsq_bar, hbar_bar q hq]
  ring

theorem factorN2_not_bar_even (q : K) (hq : q ≠ 0) (h4 : q ^ 4 ≠ 1)
    (h3 : br3 q ≠ 0) : factorN2 q⁻¹ ≠ factorN2 q := by
  intro h
  have hd := factorN2_bar_defect q hq
  rw [h, sub_self] at hd
  have h1 : q ≠ 1 := by rintro rfl; exact h4 (one_pow 4)
  have h2 : br2 q ≠ 0 := by
    intro h2
    apply h4
    have : q ^ 2 = -1 := by
      simp only [br2] at h2
      field_simp at h2
      linear_combination h2
    calc q ^ 4 = (q ^ 2) ^ 2 := by ring
      _ = 1 := by rw [this]; ring
  have hb : bsq q ≠ 0 := div_ne_zero h3 (pow_ne_zero 2 h2)
  have hh' : hbar q ≠ 0 := by
    simp only [hbar]
    intro h0
    apply h1
    have : q⁻¹ = 1 := by linear_combination -h0
    exact inv_eq_one.mp this
  have h4' : q ^ 4 - 1 ≠ 0 := sub_ne_zero.mpr h4
  exact (neg_ne_zero.mpr (mul_ne_zero (mul_ne_zero hb (pow_ne_zero 4 hh')) h4')) hd.symm

/-- Remainder of `ℏ⁴` at `q = 1 + t`. -/
def remE (t : K) : K := (10 + 20 * t + 15 * t ^ 2 + 4 * t ^ 3) / (1 + t) ^ 4
/-- Remainder of `b²` at `q = 1 + t`. -/
def remB (t : K) : K := (t + 2) ^ 2 / (4 * ((1 + t) ^ 2 + 1) ^ 2)
/-- Remainder of the N=2 factor at `q = 1 + t`. -/
def remG (t : K) : K := -((3 / 4) * remE t + remB t * (1 - 4 * t + t ^ 2 * remE t))

theorem hbar_pow_four_expansion (t : K) (ht : 1 + t ≠ 0) :
    hbar (1 + t) ^ 4 = t ^ 4 - 4 * t ^ 5 + t ^ 6 * remE t := by
  simp only [hbar, remE]
  field_simp
  ring

theorem bsq_expansion (t : K) (ht : 1 + t ≠ 0) (hs : (1 + t) ^ 2 + 1 ≠ 0)
    (h2 : (2 : K) ≠ 0) :
    bsq (1 + t) = 3 / 4 + t ^ 2 * remB t := by
  have hb2 : br2 (1 + t) = ((1 + t) ^ 2 + 1) / (1 + t) := by
    simp only [br2]; field_simp
  have hb3 : br3 (1 + t) = ((1 + t) ^ 4 + (1 + t) ^ 2 + 1) / (1 + t) ^ 2 := by
    simp only [br3]; field_simp
  have h4 : (4 : K) ≠ 0 := by
    have := mul_ne_zero h2 h2; norm_num at this; exact this
  simp only [bsq, hb2, hb3, remB]
  field_simp
  ring

/-- Item 3: the N=2 factor at `q = 1 + t` has `t⁵` coefficient `3`, so it is
not even in `t`. -/
theorem factorN2_expansion (t : K) (ht : 1 + t ≠ 0) (hs : (1 + t) ^ 2 + 1 ≠ 0)
    (h2 : (2 : K) ≠ 0) :
    factorN2 (1 + t) = 1 - (3 / 4) * t ^ 4 + 3 * t ^ 5 + t ^ 6 * remG t := by
  have h4 : (4 : K) ≠ 0 := by
    have := mul_ne_zero h2 h2; norm_num at this; exact this
  simp only [factorN2, bsq_expansion t ht hs h2, hbar_pow_four_expansion t ht, remG]
  field_simp
  ring

/-- **`prop:q-beta-bar-even-kernel-invariant`**, items 1–3 bundled. -/
theorem q_beta_bar_even_kernel_invariant (α q t : K) (hq : q ≠ 0) (h4 : q ^ 4 ≠ 1)
    (h3 : br3 q ≠ 0) (ht : 1 + t ≠ 0) (hs : (1 + t) ^ 2 + 1 ≠ 0) (h2 : (2 : K) ≠ 0) :
    kernelH α q⁻¹ = kernelH α q ∧
    factorN2 q⁻¹ - factorN2 q = -(bsq q * hbar q ^ 4 * (q ^ 4 - 1)) ∧
    factorN2 q⁻¹ ≠ factorN2 q ∧
    hbar (1 + t) ^ 4 = t ^ 4 - 4 * t ^ 5 + t ^ 6 * remE t ∧
    factorN2 (1 + t) = 1 - (3 / 4) * t ^ 4 + 3 * t ^ 5 + t ^ 6 * remG t :=
  ⟨kernelH_bar_even α q, factorN2_bar_defect q hq, factorN2_not_bar_even q hq h4 h3,
    hbar_pow_four_expansion t ht, factorN2_expansion t ht hs h2⟩

end QOU.MassTheory.Backing.QBetaBarEvenKernelInvariant
