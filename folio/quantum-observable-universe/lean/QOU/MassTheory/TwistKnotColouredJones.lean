import QCalculus.ClaspSumTransform
import BraidKnotOctonion.TwistKnotDiagram
import QOU.MassTheory.ColouredJonesIntegralHolonomic

/-!
# The coloured Jones polynomial of every twist knot (Masbaum 2003, Theorem 5.1)

`K_p`, `p ∈ ℤ`, is the twist knot with `|p|` full twists, given by the diagram `twistKnot p`, and `cj D m`
is the coloured Jones polynomial of a diagram in the representation of dimension `N = m + 1`, with value
`[N]` at the unknot. For every unit `a` of every commutative ring (`eval_cj_twistKnot`),

  `J_{K_p}(N) = [N] Σ_{i<N} f_{p,i} {N+1}{N-1}⋯{N+i}{N-i}`,  `{k} = aᵏ - a⁻ᵏ`,

with `f_{p,i} = twistCoeff a p i` a sum of products of Gauss binomials.

## Steps

* `normValue_twistKnot`: the trace of `value_twistCode`, summed over the irreducible summands of `V ⊗ V`:
  a power of the twist eigenvalue times the clasp eigenvalue times a quantum dimension.
* `claspEig_unit`: the clasp eigenvalue in the brackets of the colour, from `clasp_sum`.
* `normValue_eq_masbaum`: the formula with Masbaum's inner sum; `innerS_natCast` identifies that sum with
  his coefficient (33), and `innerS_eq_twistCoeff` evaluates it by Habiro's formula, for `p < 0` at `a⁻¹`.
* `cj_twistKnot`: the formula in `ℤ[q^{±1}]`, by injectivity into `ℚ(s)`; then any ring homomorphism.

The first three steps are over any commutative ring in which `t`, `a = t²`, and the brackets are units.

-- Ref: [masbaum2003] Masbaum, Algebr. Geom. Topol. 3 (2003) 537–556, Theorem 5.1
-- Block: thm:coloured-jones-twist-knots
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.TwistKnot

open Finset PLDiagram
open scoped TensorProduct
open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QOU.Mass.QuantumSl2.LinkDiagramRing
open QCalculus.ClaspSum QCalculus.MasbaumHabiro QCalculus.Rogers
open QCalculus.MasbaumTwist (chain M_zero map_gaussBinom')

variable {R : Type*} [CommRing R]

/-! ### The value as a sum over the summands of `V ⊗ V` -/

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

/-! ### The clasp eigenvalue in Masbaum's brackets -/

section Units

variable {t : Rˣ} {b : ℕ → Rˣ} (hb : ∀ j, (b j : R) = br (t ^ 2) (j + 1))
include hb

omit hb in
theorem zpowOf_unit (z : ℤ) : zpowOf (t : R) ((t⁻¹ : Rˣ) : R) (Units.mul_inv t) z = ((t ^ z : Rˣ) : R) := by
  rw [zpowOf]; congr 2

theorem sq_sub_sq : (t : R) ^ 2 - ((t⁻¹ : Rˣ) : R) ^ 2 = b 0 := by
  rw [hb, br]; simp

theorem qintOf_unit (k : ℕ) :
    qintOf ((t : R) ^ 2) (((t⁻¹ : Rˣ) : R) ^ 2) (k + 1) = ((b k * (b 0)⁻¹ : Rˣ) : R) := by
  refine (b 0).isUnit.mul_right_cancel ?_
  rw [← Units.val_mul, inv_mul_cancel_right, ← sq_sub_sq hb, qintOf_mul_sub, hb, br]
  simp

theorem qfactOf_unit (n : ℕ) :
    qfactOf ((t : R) ^ 2) (((t⁻¹ : Rˣ) : R) ^ 2) n = ((g b n * (b 0 ^ (n : ℤ))⁻¹ : Rˣ) : R) := by
  induction n with
  | zero => simp [qfactOf, g]
  | succ n ih =>
    rw [qfactOf_succ, ih, qintOf_unit hb, ← Units.val_mul, g, g, prod_range_succ]
    congr 1
    push_cast
    rw [zpow_add_one]
    rw [mul_inv]; ac_rfl

/-- `ζ` on the summand of spin `n`, for `m = n + M`. -/
theorem claspEig_unit (n M : ℕ) (hu : IsUnit ((t : R) ^ 2 - ((t⁻¹ : Rˣ) : R) ^ 2))
    (hfact : IsUnit (qfactOf ((t : R) ^ 2) (((t⁻¹ : Rˣ) : R) ^ 2) (2 * (n + M)))) :
    (-1) ^ (n + M) * ((t ^ (2 * ((n + M : ℕ) : ℤ) * (((n + M : ℕ) : ℤ) + 2)) : Rˣ) : R)
        * claspEig (Units.mul_inv t) (n + M) M
      = (-1) ^ n * ∑ l ∈ range (M + 1),
        ((t ^ (((n : ℤ) + l) * (n + l + 3)) * (g b (n + l) * g b (2 * n + M + 1 + l) * (g b (M - l))⁻¹
          * (g b (2 * n + l + 1))⁻¹ * (g b l)⁻¹) : Rˣ) : R) := by
  rw [← clasp_sum hb, claspEig_eq (Units.mul_inv t) (n + M) hu hfact M (by omega), mul_sum, mul_sum, mul_sum,
    ← sum_range_reflect]
  refine sum_congr rfl fun j hj => ?_
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.1 (mem_range.1 hj))
  rw [show j + k + 1 - 1 - j = k by omega, show j + k - k = j by omega, show j + k - j = k by omega,
    show n + (j + k) - (j + k) = n by omega, vdvRing, sq_sub_sq hb, zpowOf_unit]
  simp only [qfactOf_unit hb, Ring.inverse_unit]
  have hs : ((-1 : R)) ^ (n + (j + k)) * (-1) ^ (k + j) = (-1) ^ n := by
    rw [← pow_add, show n + (j + k) + (k + j) = n + 2 * (j + k) by ring, pow_add, pow_mul]; simp
  rw [show ((-1 : R)) ^ n = (-1) ^ (n + (j + k)) * (-1) ^ (k + j) from hs.symm]
  rw [← Units.val_pow_eq_pow_val]
  have key : (t ^ (2 * ((n + (j + k) : ℕ) : ℤ) * (((n + (j + k) : ℕ) : ℤ) + 2)))
      * (b 0 ^ n * (g b (n + k) * (b 0 ^ ((n + k : ℕ) : ℤ))⁻¹) * (g b (j + n) * (b 0 ^ ((j + n : ℕ) : ℤ))⁻¹)
        * t ^ (2 * (j : ℤ) * (j + n + 1) - 2 * k * (k + n + 1) - n * (n + 1))
        * (g b n * (b 0 ^ (n : ℤ))⁻¹)⁻¹ * (g b k * (b 0 ^ (k : ℤ))⁻¹)⁻¹ * (g b j * (b 0 ^ (j : ℤ))⁻¹)⁻¹)
      = t ^ ((n : ℤ) ^ 2 + 3 * n + 2 * n * ((j + k : ℕ) : ℤ) + 2 * ((j + k : ℕ) : ℤ))
        * (t ^ (4 * (j : ℤ) * (n + ((j + k : ℕ) : ℤ) + 1)) * (g b (n + k) * g b (n + j) * (g b n)⁻¹ * (g b k)⁻¹
          * (g b j)⁻¹)) := by
    rw [add_comm j n]
    apply Additive.ofMul.injective
    simp only [ofMul_mul, ofMul_zpow, ofMul_inv, ← zpow_natCast]
    push_cast
    module
  have key' := congrArg (Units.val) key
  simp only [Units.val_mul] at key' ⊢
  linear_combination ((-1) ^ (n + (j + k)) * (-1) ^ (k + j)) * key'

/-- Masbaum's inner sum `Σ_{n ≤ i} (-1)ⁿ a^{p(2n²+2n)} {2n+1} / ({i+n+1}! {i-n}!)`, `p ∈ ℤ`. -/
def innerS (t : Rˣ) (b : ℕ → Rˣ) (p : ℤ) (i : ℕ) : R :=
  ∑ n ∈ range (i + 1), (-1) ^ n * ((t ^ (4 * (n : ℤ) * (n + 1) * p) * (b (2 * n) * (g b (i + n + 1))⁻¹
    * (g b (i - n))⁻¹) : Rˣ) : R)

/-- `{N+1}{N-1}{N+2}{N-2}⋯{N+i}{N-i}`. -/
def colour (a : Rˣ) (N i : ℕ) : R := ∏ j ∈ range i, br a (N + (j + 1)) * br a (N - (j + 1))

theorem colour_unit (m : ℕ) : ∀ i ≤ m,
    (b m : R) * colour (t ^ 2) (m + 1) i = ((g b (m + 1 + i) * (g b (m - i))⁻¹ : Rˣ) : R)
  | 0, _ => by
    rw [colour, range_zero, prod_empty, mul_one]
    congr 1
    rw [g, g, add_zero, Nat.sub_zero, prod_range_succ, mul_comm (∏ _ ∈ _, _) (b m), mul_inv_cancel_right]
  | i + 1, hi => by
    have ih := colour_unit m i (by omega)
    rw [colour, prod_range_succ, ← colour, ← mul_assoc, ih, show m + 1 + (i + 1) = (m + 1 + i) + 1 by ring,
      ← hb (m + 1 + i), show m + 1 - (i + 1) = (m - (i + 1)) + 1 by omega, ← hb, ← Units.val_mul, ← Units.val_mul]
    congr 1
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hi
    rw [show i + 1 + d - i = d + 1 by omega, show i + 1 + d - (i + 1) = d by omega]
    simp only [g, prod_range_succ _ (i + 1 + d + 1 + i), prod_range_succ _ d, mul_inv]
    rw [mul_comm (b _) (b d), mul_mul_mul_comm, ← mul_assoc]
    rw [show ∀ x y z w : Rˣ, x * z * (y⁻¹ * z⁻¹) * w = x * w * y⁻¹ from fun x y z w => by
      rw [mul_assoc x z, mul_left_comm z, mul_inv_cancel, mul_one, mul_right_comm]]

/-- **The value of the diagram of `K_p` in Masbaum's form**, where all brackets are units. -/
theorem normValue_eq_masbaum (m : ℕ) (p : ℤ) (hu : IsUnit ((t : R) ^ 2 - ((t⁻¹ : Rˣ) : R) ^ 2))
    (hfact : IsUnit (qfactOf ((t : R) ^ 2) (((t⁻¹ : Rˣ) : R) ^ 2) (2 * m))) :
    normValue (rModelOf (t : R) ((t⁻¹ : Rˣ) : R) (Units.mul_inv t) m)
        (thetaUOf (t : R) ((t⁻¹ : Rˣ) : R) (Units.mul_inv t) m) (twistKnot p)
      = ((b m * (b 0)⁻¹ : Rˣ) : R) * ∑ i ∈ range (m + 1),
          ((t ^ ((i : ℤ) * (i + 3)) : Rˣ) : R) * (g b i * innerS t b p i) * colour (t ^ 2) (m + 1) i := by
  let G : ℕ → ℕ → R := fun i n => ((-1) ^ n * ((t ^ (4 * (n : ℤ) * (n + 1) * p) * (b (2 * n) * (g b (i + n + 1))⁻¹
    * (g b (i - n))⁻¹) : Rˣ) : R)) * ((t ^ ((i : ℤ) * (i + 3)) * (g b i * (b 0)⁻¹ * g b (m + 1 + i) * (g b (m - i))⁻¹) : Rˣ) : R)
  have hR : ((b m * (b 0)⁻¹ : Rˣ) : R) * ∑ i ∈ range (m + 1),
          ((t ^ ((i : ℤ) * (i + 3)) : Rˣ) : R) * (g b i * innerS t b p i) * colour (t ^ 2) (m + 1) i
      = ∑ i ∈ range (m + 1), ∑ n ∈ range (i + 1), G i n := by
    rw [mul_sum]
    refine sum_congr rfl fun i hi => ?_
    have h := colour_unit hb m i (Nat.lt_succ_iff.1 (mem_range.1 hi))
    simp only [G]
    rw [← sum_mul, ← innerS]
    simp only [Units.val_mul] at h ⊢
    linear_combination (((b 0)⁻¹ : Rˣ) : R) * ((t ^ ((i : ℤ) * (i + 3)) : Rˣ) : R) * (g b i * innerS t b p i) * h
  rw [hR, sum_range_swap, normValue_twistKnot (Units.mul_inv t) m hu hfact, mul_sum, ← sum_range_reflect]
  refine sum_congr rfl fun n hn => ?_
  obtain ⟨M, rfl⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.1 (mem_range.1 hn))
  have h := claspEig_unit hb n M hu hfact
  rw [show n + M + 1 - 1 - n = M by omega, show n + M - M = n by omega, show n + M - n = M by omega,
    qintOf_unit hb, twP, zpowOf_unit, zpowOf_unit]
  have h2 : ((n + M : ℕ) : ℤ) - M = n := by push_cast; ring
  rw [h2]
  calc _ = ((t ^ (4 * (n : ℤ) * (n + 1) * p) : Rˣ) : R) * ((b (2 * n) * (b 0)⁻¹ : Rˣ) : R)
        * ((-1) ^ (n + M) * ((t ^ (2 * ((n + M : ℕ) : ℤ) * (((n + M : ℕ) : ℤ) + 2)) : Rˣ) : R)
        * claspEig (Units.mul_inv t) (n + M) M) := by ring
    _ = _ := by
      rw [h, mul_sum, mul_sum]
      refine sum_congr rfl fun l hl => ?_
      simp only [G]
      rw [show n + l - n = l by omega, show n + M - (n + l) = M - l by omega,
        show n + l + n + 1 = 2 * n + l + 1 by ring, show n + M + 1 + (n + l) = 2 * n + M + 1 + l by ring]
      push_cast
      ring

omit hb in
theorem qfact_eq_g (n : ℕ) : qfact b n = g b n * (b 0 ^ (n : ℤ))⁻¹ := by
  rw [qfact, g, prod_mul_distrib, prod_const, card_range, inv_pow, zpow_natCast]

/-- For `p = k ≥ 0` the inner sum is Masbaum's coefficient (33). -/
theorem innerS_natCast (k i : ℕ) : innerS t b k i = coeff (t ^ 2) b i k := by
  rw [coeff, innerS, mul_sum]
  refine sum_congr rfl fun n hn => ?_
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.1 (mem_range.1 hn))
  have hmu : mu (t ^ 2) n ^ k = ((t ^ (4 * (n : ℤ) * (n + 1) * k) : Rˣ) : R) := by
    rw [mu, ← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val, ← pow_mul, ← pow_mul, ← zpow_natCast]
    congr 2; push_cast; ring
  rw [hmu, ← hb, show n + d - n = d by omega, qfact_eq_g, qfact_eq_g]
  have key : b (2 * n) * (g b (n + d + n + 1))⁻¹ * (g b d)⁻¹
      = (b 0 ^ (2 * (n + d)))⁻¹ * (b (2 * n) * (b 0)⁻¹) * (g b (n + d + n + 1) * (b 0 ^ ((n + d + n + 1 : ℕ) : ℤ))⁻¹
        * (g b d * (b 0 ^ (d : ℤ))⁻¹))⁻¹ := by
    apply Additive.ofMul.injective
    simp only [ofMul_mul, ofMul_zpow, ofMul_inv, ← zpow_natCast]
    push_cast
    module
  rw [Units.val_mul, key]
  simp only [Units.val_mul]
  ring

omit hb in
/-- The brackets at `a⁻¹` are the negatives of the brackets at `a`. -/
theorem g_neg (n : ℕ) : g (fun j => -b j) n = (-1) ^ n * g b n := by
  induction n with
  | zero => simp [g]
  | succ n ih =>
    rw [g, prod_range_succ, ← g, ih, g, g, prod_range_succ, pow_succ, mul_neg, mul_neg_one, neg_mul, mul_assoc]

omit hb in
/-- The inner sum at `(a⁻¹, -p)` is the inner sum at `(a, p)`. -/
theorem innerS_neg (p : ℤ) (i : ℕ) : innerS t b (-p) i = innerS t⁻¹ (fun j => -b j) p i := by
  refine sum_congr rfl fun n hn => ?_
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.1 (mem_range.1 hn))
  rw [show n + d - n = d by omega, g_neg, g_neg]
  beta_reduce
  rw [← neg_one_mul (b (2 * n))]
  congr 2
  have hsq : (2 : ℤ) • Additive.ofMul (-1 : Rˣ) = 0 := by
    rw [← ofMul_zpow, show ((-1 : Rˣ)) ^ (2 : ℤ) = 1 from Even.neg_one_zpow even_two, ofMul_one]
  apply Additive.ofMul.injective
  simp only [ofMul_mul, ofMul_zpow, ofMul_inv, ← zpow_natCast]
  push_cast
  linear_combination (norm := module) ((n : ℤ) + d) • hsq

end Units

/-! ### The formula over any commutative ring -/

/-- The coefficient `a^{i(i+3)/2} {i}! c_{i,p}` of Masbaum's formula, for `p ∈ ℤ`, in a form without
denominators: sums of products of Gauss binomials (`chain`). -/
def twistCoeff (a : Rˣ) : ℤ → ℕ → R
  | Int.ofNat 0, i => if i = 0 then 1 else 0
  | Int.ofNat (k + 1), i => (-1) ^ i * (a : R) ^ (i * (i + 3)) * chain ((a : R) ^ 2) k i
  | Int.negSucc k, i => chain (((a⁻¹ : Rˣ) : R) ^ 2) k i

theorem half_mul_two (i : ℕ) : 2 * (i * (i + 3) / 2) = i * (i + 3) := Nat.mul_div_cancel' (by
  rcases Nat.even_or_odd' i with ⟨m, rfl | rfl⟩
  · exact ⟨m * (2 * m + 3), by ring⟩
  · exact ⟨(2 * m + 1) * (m + 2), by ring⟩)

theorem coeff_zero {t : Rˣ} {b : ℕ → Rˣ} (hb : ∀ j, (b j : R) = br (t ^ 2) (j + 1)) (i : ℕ) :
    coeff (t ^ 2) b i 0 = if i = 0 then 1 else 0 := by
  have h := brf_mul_coeff hb i 0
  rw [M_zero] at h
  by_cases hi : i = 0
  · subst hi
    rw [if_pos rfl]
    have h1 : br (t ^ 2) 1 = (b 0 : R) := (hb 0).symm
    simp [coeff, qfact, h1]
  · rw [if_neg hi, neg_zero] at h
    rw [if_neg hi]
    refine (((t ^ 2).isUnit.pow (i ^ 2 + i + 1)).mul (brf_isUnit hb (2 * i + 1))).mul_left_cancel ?_
    rw [mul_zero, mul_assoc]; exact h

theorem innerS_eq_twistCoeff {t : Rˣ} {b : ℕ → Rˣ} (hb : ∀ j, (b j : R) = br (t ^ 2) (j + 1)) (p : ℤ) (i : ℕ) :
    ((t ^ ((i : ℤ) * (i + 3)) : Rˣ) : R) * (g b i * innerS t b p i) = twistCoeff (t ^ 2) p i := by
  have hpos : ∀ {t : Rˣ} {b : ℕ → Rˣ} (hb : ∀ j, (b j : R) = br (t ^ 2) (j + 1)) (k : ℕ),
      (g b i : R) * innerS t b (k + 1 : ℕ) i
        = (-1) ^ i * ((t ^ ((i : ℤ) * (i + 3)) : Rˣ) : R) * chain (((t ^ 2 : Rˣ) : R) ^ 2) k i := fun {t b} hb k => by
    rw [innerS_natCast hb, g_eq_brf hb, habiro_theorem_4_5 hb, multisum_eq_chain hb,
      ← Units.val_pow_eq_pow_val, ← pow_mul, half_mul_two, ← zpow_natCast]
    push_cast; rfl
  rcases p with (_ | k) | k
  · rw [show Int.ofNat 0 = ((0 : ℕ) : ℤ) from rfl, innerS_natCast hb, coeff_zero hb]
    change _ = if i = 0 then (1 : R) else 0
    by_cases hi : i = 0
    · subst hi; simp [g]
    · simp [hi]
  · rw [show Int.ofNat (k + 1) = ((k + 1 : ℕ) : ℤ) from rfl, hpos hb]
    change _ = (-1) ^ i * ((t ^ 2 : Rˣ) : R) ^ (i * (i + 3)) * chain (((t ^ 2 : Rˣ) : R) ^ 2) k i
    have h2 : ((t ^ 2 : Rˣ) : R) ^ (i * (i + 3))
        = ((t ^ ((i : ℤ) * (i + 3)) : Rˣ) : R) * ((t ^ ((i : ℤ) * (i + 3)) : Rˣ) : R) := by
      rw [← Units.val_pow_eq_pow_val, ← pow_mul, ← Units.val_mul, ← zpow_add, ← zpow_natCast]
      congr 2; push_cast; ring
    rw [h2]; ring
  · have hb' : ∀ j, ((-b j : Rˣ) : R) = br (t⁻¹ ^ 2) (j + 1) := fun j => by
      rw [Units.val_neg, hb, br, br, inv_pow, inv_inv]; ring
    have h := hpos hb' k
    rw [g_neg] at h
    rw [Int.negSucc_eq, show -((k : ℤ) + 1) = -((k + 1 : ℕ) : ℤ) by push_cast; ring, innerS_neg]
    change _ = chain ((((t ^ 2)⁻¹ : Rˣ) : R) ^ 2) k i
    rw [inv_pow] at h
    have hs : ((-1 : R)) ^ i * (-1) ^ i = 1 := by rw [← mul_pow]; simp
    have ht : ((t ^ ((i : ℤ) * (i + 3)) : Rˣ) : R) * ((t⁻¹ ^ ((i : ℤ) * (i + 3)) : Rˣ) : R) = 1 := by
      rw [← Units.val_mul, ← mul_zpow, mul_inv_cancel, one_zpow, Units.val_one]
    simp only [Units.val_mul, Units.val_pow_eq_pow_val, Units.val_neg, Units.val_one] at h ht hs ⊢
    generalize innerS t⁻¹ (fun j => -b j) ((k + 1 : ℕ) : ℤ) i = S at *
    generalize ((t ^ ((i : ℤ) * (i + 3)) : Rˣ) : R) = x at *
    generalize ((t⁻¹ ^ ((i : ℤ) * (i + 3)) : Rˣ) : R) = y at *
    linear_combination (x * (-1) ^ i) * h + (chain (((t ^ 2)⁻¹ : Rˣ) ^ 2 : R) k i) * ht
      + (x * y * chain (((t ^ 2)⁻¹ : Rˣ) ^ 2 : R) k i - x * g b i * S) * hs

/-- **The value of the diagram of `K_p`**, `p ∈ ℤ`, where all brackets are units. -/
theorem normValue_eq_twistCoeff {t : Rˣ} {b : ℕ → Rˣ} (hb : ∀ j, (b j : R) = br (t ^ 2) (j + 1)) (m : ℕ) (p : ℤ)
    (hu : IsUnit ((t : R) ^ 2 - ((t⁻¹ : Rˣ) : R) ^ 2))
    (hfact : IsUnit (qfactOf ((t : R) ^ 2) (((t⁻¹ : Rˣ) : R) ^ 2) (2 * m))) :
    normValue (rModelOf (t : R) ((t⁻¹ : Rˣ) : R) (Units.mul_inv t) m)
        (thetaUOf (t : R) ((t⁻¹ : Rˣ) : R) (Units.mul_inv t) m) (twistKnot p)
      = qintOf ((t ^ 2 : Rˣ) : R) (((t ^ 2)⁻¹ : Rˣ) : R) (m + 1)
        * ∑ i ∈ range (m + 1), twistCoeff (t ^ 2) p i * colour (t ^ 2) (m + 1) i := by
  rw [normValue_eq_masbaum hb m p hu hfact, ← qintOf_unit hb, ← inv_pow, Units.val_pow_eq_pow_val,
    Units.val_pow_eq_pow_val]
  simp only [innerS_eq_twistCoeff hb]

section Descent

open QOU.Mass.QuantumSl2.StateSumHolonomic LaurentPolynomial QOU.QBeta.HabiroTailStar

variable {S : Type*} [CommRing S] (f : R →+* S) (a : Rˣ)

theorem map_br (n : ℕ) : f (br a n) = br (Units.map f.toMonoidHom a) n := by simp [br]

theorem map_chain (q : R) : ∀ k i, f (chain q k i) = chain (f q) k i
  | 0, _ => by simp [chain]
  | k + 1, i => by simp only [chain, map_sum, map_mul, map_pow, map_gaussBinom', map_chain q k]

theorem map_twistCoeff (p : ℤ) (i : ℕ) :
    f (twistCoeff a p i) = twistCoeff (Units.map f.toMonoidHom a) p i := by
  rcases p with (_ | k) | k
  · simp only [twistCoeff]; split_ifs <;> simp
  · simp [twistCoeff, map_chain]
  · simp [twistCoeff, map_chain]

theorem map_colour (N i : ℕ) : f (colour a N i) = colour (Units.map f.toMonoidHom a) N i := by
  simp only [colour, map_prod, map_mul, map_br]

theorem map_qintOf (q qi : R) (n : ℕ) : f (qintOf q qi n) = qintOf (f q) (f qi) n := by
  simp only [qintOf, map_sum, map_mul, map_pow]

/-- `q ∈ ℤ[q^{±1}]` as a unit. -/
noncomputable def qU : Zqˣ := ⟨T 1, T (-1), by rw [← T_add]; simp, by rw [← T_add]; simp⟩

/-- **Masbaum's Theorem 5.1 for the diagram, over `ℤ[q^{±1}]`.** -/
theorem cj_twistKnot (p : ℤ) (m : ℕ) :
    cj (twistKnot p) m = qintOf (T 1) (T (-1)) (m + 1)
      * ∑ i ∈ range (m + 1), twistCoeff qU p i * colour qU (m + 1) i := by
  apply qToS_injective
  let t : Qsˣ := Units.mk0 sq nr_sq.1
  have ht : StateSumHolonomic.sq ^ ((2 : ℤ) * 1) = ((t ^ 2 : Qsˣ) : Qs) := by
    rw [mul_one, Units.val_pow_eq_pow_val]; exact zpow_ofNat _ 2
  have hne : ∀ j : ℕ, br (t ^ 2) (j + 1) ≠ 0 := fun j h => by
    refine nr_sq.2 (4 * ((j : ℤ) + 1)) (by omega) ?_
    have h1 : ((t ^ 2 : Qsˣ) : Qs) ^ (j + 1) = (((t ^ 2)⁻¹ : Qsˣ) : Qs) ^ (j + 1) := sub_eq_zero.1 h
    have h2 : ((t ^ 2 : Qsˣ) : Qs) = sq ^ 2 := rfl
    rw [Units.val_inv_eq_inv_val, h2, inv_pow] at h1
    have h3 : (sq ^ 2) ^ (j + 1) ≠ 0 := pow_ne_zero _ (pow_ne_zero _ nr_sq.1)
    have h4 : (StateSumHolonomic.sq ^ 2) ^ (j + 1) * (StateSumHolonomic.sq ^ 2) ^ (j + 1) = 1 := by
      nth_rewrite 2 [h1]; exact mul_inv_cancel₀ h3
    rw [← pow_mul, ← pow_add] at h4
    rw [show (4 : ℤ) * (j + 1) = ((2 * (j + 1) + 2 * (j + 1) : ℕ) : ℤ) by push_cast; ring, zpow_natCast]
    exact h4
  have h := normValue_eq_twistCoeff (t := t) (b := fun j => Units.mk0 _ (hne j)) (fun _ => rfl) m p
    (isUnit_hu (Units.mul_inv t) (genericUnits nr_sq)) (isUnit_qfactOf (Units.mul_inv t) (genericUnits nr_sq) _)
  rw [cj_spec, cjField]
  have hU : Units.map qToS.toMonoidHom qU = t ^ 2 := by
    ext; change qToS (T 1) = _
    rw [qToS_T, ht]
  rw [map_mul, map_sum, map_qintOf]
  simp only [map_mul, map_twistCoeff, map_colour, hU]
  refine Eq.trans ?_ (h.trans ?_)
  · rfl
  · congr 2
    · rw [qToS_T, ht]
    · rw [qToS_T, Units.val_inv_eq_inv_val, ← ht, ← zpow_neg]; rfl

/-- **The coloured Jones polynomial of every twist knot, over any commutative ring** (Masbaum 2003,
Theorem 5.1). For every unit `a` of a commutative ring `R`, every `p ∈ ℤ` and every colour of dimension
`N = m + 1`, the value at `q = a` of the coloured Jones polynomial of the diagram `twistKnot p` is
`[N] Σ_{i<N} f_{p,i} {N+1}{N-1}⋯{N+i}{N-i}`, with `f_{p,i} = twistCoeff a p i`.
Cited result: agt-v3-n1-p17-p#theorem:5.1 -/
theorem eval_cj_twistKnot (p : ℤ) (m : ℕ) :
    eval₂ (Int.castRingHom R) a (cj (twistKnot p) m)
      = qintOf (a : R) ((a⁻¹ : Rˣ) : R) (m + 1)
        * ∑ i ∈ range (m + 1), twistCoeff a p i * colour a (m + 1) i := by
  have hU : Units.map (eval₂ (Int.castRingHom R) a).toMonoidHom qU = a := by
    ext; change eval₂ (Int.castRingHom R) a (T 1) = _
    rw [eval₂_T, zpow_one]
  rw [cj_twistKnot, map_mul, map_sum, map_qintOf, eval₂_T, eval₂_T, zpow_one, zpow_neg_one]
  simp only [map_mul, map_twistCoeff, map_colour, hU]

end Descent

end QOU.Mass.QuantumSl2.TwistKnot
