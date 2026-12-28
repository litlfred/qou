import QOU.LiftingDescent.TransientTraceNotDilog
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Abel

/-!
# The mass is not a core holonomy plus quantum dilogarithms

The proposed splitting is `m(ϱ) = Hol(ϱ₀) + ∑ i, F (z i)`, where `ϱ₀` is the unknot core of `ϱ`,
`F` is a quantum dilogarithm and the coordinates `z i` lie in `(0, 1]`. It fails for two reasons.

* **Reversing the cycle** (`reversal_not_split`). The mass is additive in the cycle, so its values at
  `ϱ` and `-ϱ` add up to `0`. The dilogarithms are positive. So the splitting fails at one of the two
  cycles, unless the two holonomy terms add up to a negative number.
* **The trefoils** (`trefoil_not_split`). The unknot is its own core, with no blow-up centres, so its
  mass is the holonomy term. Every other knot would then have a larger mass than the unknot. Both
  trefoils have a smaller one: `1 - m = (1 - t)(1 - t³)` with `t = q⁻²` or `t = q²`.

The masses are computed from the quadratic relation of the two-strand Hecke algebra and the two
values `tr 1 = 1`, `tr σ = z` of the Markov trace, `z (q² + 1) = q³`.
-/

set_option autoImplicit false

namespace QOU.Torsion.MassNotHolonomyPlusDilog

open Finset QOU.Torsion.TransientTraceNotDilog

/-! ## Masses of two-strand knots -/

section Hecke

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The data of the Markov trace on the two-strand Hecke algebra that are used: the braid generator
`s`, its quadratic relation, and the two values of the trace. `qi` is `q⁻¹`. -/
structure TwoStrandTrace (q qi z : R) (s : A) (tr : A →+ R) : Prop where
  inv : q * qi = 1
  weight : z * (q ^ 2 + 1) = q ^ 3
  quad : s * s = algebraMap R A (q - qi) * s + 1
  smul : ∀ (r : R) (a : A), tr (algebraMap R A r * a) = r * tr a
  one : tr 1 = 1
  gen : tr s = z

/-- The mass of a knot that closes a two-strand braid `x` of writhe `w ≥ 0`:
`(1 + q²) q^{-1-2w} tr x`. -/
def massPos (q qi : R) (tr : A →+ R) (w : ℕ) (x : A) : R := (1 + q ^ 2) * qi ^ (1 + 2 * w) * tr x

/-- The same for writhe `-(w + 1) < 0`: `(1 + q²) q^{2w+1} tr x`. -/
def massNeg (q : R) (tr : A →+ R) (w : ℕ) (x : A) : R := (1 + q ^ 2) * q ^ (2 * w + 1) * tr x

variable {q qi z : R} {s : A} {tr : A →+ R}

/-- The inverse generator is `s - (q - q⁻¹)`. -/
theorem TwoStrandTrace.mul_inv (H : TwoStrandTrace q qi z s tr) :
    s * (s - algebraMap R A (q - qi)) = 1 := by
  rw [mul_sub, H.quad, Algebra.commutes]; abel

/-- **The unknot, closure of `σ`, has mass `1`.** -/
theorem TwoStrandTrace.mass_unknot (H : TwoStrandTrace q qi z s tr) : massPos q qi tr 1 s = 1 := by
  rw [massPos, H.gen]
  linear_combination qi ^ 3 * H.weight + ((q * qi) ^ 2 + q * qi + 1) * H.inv

/-- The trace of `σ³`. -/
theorem TwoStrandTrace.tr_cube (H : TwoStrandTrace q qi z s tr) :
    tr (s * s * s) = ((q - qi) ^ 2 + 1) * z + (q - qi) := by
  have h : s * s * s = algebraMap R A ((q - qi) ^ 2 + 1) * s + algebraMap R A (q - qi) * 1 := by
    rw [H.quad, add_mul, mul_assoc, H.quad, one_mul, mul_add, ← mul_assoc, ← map_mul, map_add,
      map_one, add_mul, one_mul, pow_two]
    abel
  rw [h, map_add, H.smul, H.smul, H.gen, H.one, mul_one]

/-- The trace of `σ⁻³`. -/
theorem TwoStrandTrace.tr_inv_cube (H : TwoStrandTrace q qi z s tr) :
    tr ((s - algebraMap R A (q - qi)) * (s - algebraMap R A (q - qi)) *
      (s - algebraMap R A (q - qi))) = ((q - qi) ^ 2 + 1) * (z - (q - qi)) - (q - qi) := by
  set u := s - algebraMap R A (q - qi) with hu
  have hq : u * u = algebraMap R A (-(q - qi)) * u + 1 := by
    have h1 : s * u = 1 := H.mul_inv
    have h2 : u * u = s * u - algebraMap R A (q - qi) * u := by
      conv_lhs => rw [hu, sub_mul, ← hu]
    rw [h2, h1, map_neg, neg_mul]; abel
  have ht : tr u = z - (q - qi) := by
    have := H.smul (q - qi) 1
    rw [mul_one, H.one, mul_one] at this
    rw [hu, map_sub, H.gen, this]
  have h : u * u * u = algebraMap R A ((q - qi) ^ 2 + 1) * u + algebraMap R A (-(q - qi)) * 1 := by
    rw [hq, add_mul, mul_assoc, hq, one_mul, mul_add, ← mul_assoc, ← map_mul, map_add, map_one,
      add_mul, one_mul, neg_mul_neg, pow_two]
    abel
  rw [h, map_add, H.smul, H.smul, ht, H.one]; ring

/-- **The trefoil that closes `σ³`** has mass `t + t³ - t⁴` with `t = q⁻²`. -/
theorem TwoStrandTrace.mass_trefoil (H : TwoStrandTrace q qi z s tr) :
    1 - massPos q qi tr 3 (s * s * s) = (1 - qi ^ 2) * (1 - (qi ^ 2) ^ 3) := by
  rw [massPos, H.tr_cube]
  linear_combination -qi ^ 7 * (qi ^ 2 - 2 * qi * q + q ^ 2 + 1) * H.weight
    + (-qi ^ 8 * q ^ 2 + 2 * qi ^ 7 * q ^ 3 - qi ^ 6 * q ^ 4 - qi ^ 6 - qi ^ 5 * q ^ 3
      - qi ^ 4 * q ^ 2 - qi ^ 3 * q - qi ^ 2) * H.inv

/-- **The trefoil that closes `σ⁻³`** has mass `t + t³ - t⁴` with `t = q²`. -/
theorem TwoStrandTrace.mass_mirror_trefoil (H : TwoStrandTrace q qi z s tr) :
    1 - massNeg q tr 2 ((s - algebraMap R A (q - qi)) * (s - algebraMap R A (q - qi)) *
      (s - algebraMap R A (q - qi))) = (1 - q ^ 2) * (1 - (q ^ 2) ^ 3) := by
  rw [massNeg, H.tr_inv_cube]
  linear_combination -q ^ 5 * (qi ^ 2 - 2 * qi * q + q ^ 2 + 1) * H.weight
    + (-qi ^ 2 * q ^ 6 - qi ^ 2 * q ^ 4 + 2 * qi * q ^ 7 + 2 * qi * q ^ 5 - qi * q ^ 3 - q ^ 8
      - 3 * q ^ 6 - q ^ 2) * H.inv

end Hecke

/-! ## The splitting fails -/

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- A sum of quantum dilogarithms at coordinates in `(0, 1]` is not negative. -/
theorem sum_dilog_nonneg {F : K → K} (hF : IsQuantumDilog F) {N : ℕ} (c : Fin N → K)
    (hc : ∀ i, c i ∈ Set.Ioc (0 : K) 1) : 0 ≤ ∑ i, F (c i) :=
  sum_nonneg fun i _ => (hF.pos (hc i).1 (hc i).2).le

/-- **Reversing the cycle.** Let `m` be additive in the cycle and let `h` be a holonomy term with
`0 ≤ h ϱ + h (-ϱ)`; this holds when `h` is odd and when `h` is a norm. With at least one blow-up
centre for `ϱ`, the splitting does not hold at both `ϱ` and `-ϱ`. -/
theorem reversal_not_split {M : Type*} [AddGroup M] (m : M →+ K) (h : M → K) {F : K → K}
    (hF : IsQuantumDilog F) (x : M) (hh : 0 ≤ h x + h (-x)) {N N' : ℕ} (hN : 0 < N)
    (c : Fin N → K) (c' : Fin N' → K) (hc : ∀ i, c i ∈ Set.Ioc (0 : K) 1)
    (hc' : ∀ i, c' i ∈ Set.Ioc (0 : K) 1) :
    ¬ (m x = h x + ∑ i, F (c i) ∧ m (-x) = h (-x) + ∑ i, F (c' i)) := by
  rintro ⟨h1, h2⟩
  have hp : 0 < ∑ i, F (c i) :=
    sum_pos (fun i _ => hF.pos (hc i).1 (hc i).2) ⟨⟨0, hN⟩, mem_univ _⟩
  have hn := sum_dilog_nonneg hF c' hc'
  rw [map_neg] at h2
  linarith

/-- `(1 - t)(1 - t³) > 0` for positive `t ≠ 1`. -/
theorem gap_pos {t : K} (ht : 0 < t) (h1 : t ≠ 1) : 0 < (1 - t) * (1 - t ^ 3) := by
  have e : (1 - t) * (1 - t ^ 3) = (1 - t) ^ 2 * (1 + t + t ^ 2) := by ring
  rw [e]
  have : (1 - t) ≠ 0 := sub_ne_zero.mpr h1.symm
  positivity

/-- **`prop:mass-not-holonomy-plus-dilogarithms`, item 2.** Let `φ` evaluate the ground ring in an
ordered ring, with `φ q` positive and different from `1`. Suppose that the unknot has mass equal to
the holonomy term `hol`, with no dilogarithms. Then neither trefoil has mass `hol` plus a sum of
quantum dilogarithms at coordinates in `(0, 1]`, for any number of terms. -/
theorem trefoil_not_split {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {q qi z : R} {s : A}
    {tr : A →+ R} (H : TwoStrandTrace q qi z s tr) (φ : R →+* K) (h0 : 0 < φ q) (h1 : φ q ≠ 1)
    {F : K → K} (hF : IsQuantumDilog F) {hol : K} (hu : φ (massPos q qi tr 1 s) = hol)
    {N : ℕ} (c : Fin N → K) (hc : ∀ i, c i ∈ Set.Ioc (0 : K) 1) :
    φ (massPos q qi tr 3 (s * s * s)) ≠ hol + ∑ i, F (c i) ∧
    φ (massNeg q tr 2 ((s - algebraMap R A (q - qi)) * (s - algebraMap R A (q - qi)) *
      (s - algebraMap R A (q - qi)))) ≠ hol + ∑ i, F (c i) := by
  rw [H.mass_unknot, map_one] at hu
  have hs := sum_dilog_nonneg hF c hc
  have hi : φ q * φ qi = 1 := by rw [← map_mul, H.inv, map_one]
  have hi0 : 0 < φ qi := pos_of_mul_pos_right (by rw [hi]; exact one_pos) h0.le
  have hsq : ∀ {x : K}, 0 < x → x ≠ 1 → x ^ 2 ≠ 1 := fun {x} hx hne h =>
    hne ((pow_eq_one_iff_of_nonneg hx.le two_ne_zero).mp h)
  have hi1 : φ qi ≠ 1 := fun h => h1 (by rw [h, mul_one] at hi; exact hi)
  have key : ∀ x y : R, 1 - x = (1 - y ^ 2) * (1 - (y ^ 2) ^ 3) →
      1 - φ x = (1 - φ y ^ 2) * (1 - (φ y ^ 2) ^ 3) := fun x y h => by
    simpa only [map_sub, map_mul, map_one, map_pow] using congrArg φ h
  have e1 := key _ _ H.mass_trefoil
  have e2 := key _ _ H.mass_mirror_trefoil
  have g1 := gap_pos (pow_pos hi0 2) (hsq hi0 hi1)
  have g2 := gap_pos (pow_pos h0 2) (hsq h0 h1)
  exact ⟨fun h => by rw [h] at e1; linarith, fun h => by rw [h] at e2; linarith⟩

end QOU.Torsion.MassNotHolonomyPlusDilog

