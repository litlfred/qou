import QOU.MassTheory.AtomTraceFactorisation
import QOU.MassTheory.AtomTracePoleOrder
import QOU.MassTheory.NucleonWordTraceClosedForm
import Mathlib.Tactic.LinearCombination

/-!
# Both pole orders of the convention-D atom trace, cleared and proved

`prop:per-nucleon-shift-additive-linearity` states that, for `Z, N ≥ 1`, the
convention-D atom trace has pole order `12Z + 20N + 14` at `u = 0` (`q = u²`).
`AtomTracePoleOrder` proves that the order is affine in `(Z, N)` for any additive
valuation, and leaves the five factor orders to the narrative proof. This file
removes that step: it proves the cleared identity itself, so both pole orders follow
from three polynomial evaluations.

With `Z = a + 1` protons followed by `N = b + 1` neutrons, the canonical atom trace
is `T = z^a · (z + d_pn) · (z − h)^b · P_p^Z · P_n^N` (`AtomTraceFactorisation`; the
p–p bond scalar is `0`, the n–n one `−h`). In convention D (`z (q² + 1) = q³`,
`h = q − q⁻¹`) each factor clears to a polynomial (`AtomTracePoleOrder.bond_*`,
`NucleonWordTraceClosedForm.*_conventionD`), and their product is

    T · 12 · 4^(Z+N) · q^(6Z+10N+7) · (q² + 1)^(3Z+N−1)
      = F_pn(q) · (q⁴ + 1)^(Z+N) · G_p(q)^Z · G_n(q)^N          (`atomTrace_cleared`)

with `F_pn, G_p, G_n` the explicit integer polynomials below. The right side does not
vanish at `q = 0` (its value is `(−1)^(Z+N)`, `atomNumerator_at_zero`) nor at a
square root `i` of `−1` (its value is `12 · 2^(Z+N) · (−58)^Z · (−25)^N`,
`atomNumerator_at_i`). So the left side's two cleared factors are exact:

* pole order `6Z + 10N + 7` at `q = 0`, that is `12Z + 20N + 14` at `u = 0`;
* pole order `3Z + N − 1` at each root of `q² + 1`, that is the factor
  `(u⁴ + 1)^(3Z+N−1)` in the `u`-plane, and no other non-zero pole.

The second law was recorded in `QOU/Nuclear/DFrameClosedFormExponents.lean` as
`(1+u⁴)^(A+2Z−1)`, read off four atoms; `A + 2Z − 1 = 3Z + N − 1`, and it is proved
here for every `Z, N ≥ 1`.

Base ring: generic `[CommRing K]` with `q` a unit throughout; no field and no
division. The two nucleon factors enter as the hypotheses `hp`, `hn`; over a field
they are `NucleonWordTraceClosedForm.protonPoly_conventionD_cleared` and
`neutronPoly_conventionD_cleared`.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-- Ref: [leitner2026] prop:per-nucleon-shift-additive-linearity; work items qou-vfy1, qou-p0l3.
-/

namespace QOU.Mass.AtomTracePoleOrderCleared

section Polys

variable {K : Type*} [CommRing K]

/-- Cleared p–n bond factor: `(z + d_pn) · 12 q⁵ (q² + 1) = F_pn(q)`. -/
def Fpn (x : K) : K :=
  x ^ 10 - 2 * x ^ 9 + 7 * x ^ 8 - 2 * x ^ 6 + 4 * x ^ 5 + 4 * x ^ 4 + x ^ 2 - 2 * x + 1

/-- Cleared proton trace: `P_p · 4 q⁹ (q² + 1)² = (q⁴ + 1) · G_p(q)`. -/
def Gp (x : K) : K :=
  x ^ 18 - 3 * x ^ 16 + 7 * x ^ 14 - 8 * x ^ 12 + 10 * x ^ 10 - 9 * x ^ 8 + 10 * x ^ 6
    - 6 * x ^ 4 + 3 * x ^ 2 - 1

/-- Cleared neutron trace: `P_n · 4 q⁹ = (q⁴ + 1) · G_n(q)`. -/
def Gn (x : K) : K :=
  x ^ 14 - 3 * x ^ 12 + 4 * x ^ 10 - 4 * x ^ 8 + 5 * x ^ 6 - 4 * x ^ 4 + 3 * x ^ 2 - 1

/-- The numerator of the atom trace with `Z = a + 1`, `N = b + 1`. -/
def atomNumerator (a b : ℕ) (x : K) : K :=
  Fpn x * (x ^ 4 + 1) ^ (a + b + 2) * Gp x ^ (a + 1) * Gn x ^ (b + 1)

theorem Fpn_zero : Fpn (0 : K) = 1 := by simp [Fpn]
theorem Gp_zero : Gp (0 : K) = -1 := by simp [Gp]
theorem Gn_zero : Gn (0 : K) = -1 := by simp [Gn]

/-- **The numerator does not vanish at `q = 0`**: its value is `(−1)^(Z+N)`. -/
theorem atomNumerator_at_zero (a b : ℕ) :
    atomNumerator a b (0 : K) = (-1) ^ (a + b + 2) := by
  simp only [atomNumerator, Fpn_zero, Gp_zero, Gn_zero]
  simp [pow_add]

variable {i : K} (hi : i ^ 2 = -1)
include hi

theorem Fpn_i : Fpn i = 12 := by
  unfold Fpn
  linear_combination
    (i ^ 8 - 2 * i ^ 7 + 6 * i ^ 6 + 2 * i ^ 5 - 8 * i ^ 4 + 2 * i ^ 3 + 12 * i ^ 2 - 2 * i - 11) * hi

theorem Gp_i : Gp i = -58 := by
  unfold Gp
  linear_combination
    (i ^ 16 - 4 * i ^ 14 + 11 * i ^ 12 - 19 * i ^ 10 + 29 * i ^ 8 - 38 * i ^ 6 + 48 * i ^ 4
      - 54 * i ^ 2 + 57) * hi

theorem Gn_i : Gn i = -25 := by
  unfold Gn
  linear_combination
    (i ^ 12 - 4 * i ^ 10 + 8 * i ^ 8 - 12 * i ^ 6 + 17 * i ^ 4 - 21 * i ^ 2 + 24) * hi

theorem four_i : i ^ 4 + 1 = 2 := by linear_combination (i ^ 2 - 1) * hi

/-- **The numerator at a square root of `−1`**: `12 · 2^(Z+N) · (−58)^Z · (−25)^N`. -/
theorem atomNumerator_at_i (a b : ℕ) :
    atomNumerator a b i = 12 * 2 ^ (a + b + 2) * (-58) ^ (a + 1) * (-25) ^ (b + 1) := by
  rw [atomNumerator, Fpn_i hi, Gp_i hi, Gn_i hi, four_i hi]

omit hi in
/-- In a domain of characteristic zero neither value is zero, so neither `q` nor
`q² + 1` divides the numerator. -/
theorem atomNumerator_ne_zero [IsDomain K] [CharZero K] (a b : ℕ) :
    atomNumerator a b (0 : K) ≠ 0 ∧ (i ^ 2 = -1 → atomNumerator a b i ≠ 0) := by
  refine ⟨by rw [atomNumerator_at_zero]; exact pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero), ?_⟩
  intro hi
  rw [atomNumerator_at_i hi]
  refine mul_ne_zero (mul_ne_zero (mul_ne_zero ?_ ?_) ?_) ?_
  · exact_mod_cast (by norm_num : (12 : ℤ) ≠ 0)
  · exact pow_ne_zero _ two_ne_zero
  · exact pow_ne_zero _ (by exact_mod_cast (by norm_num : (-58 : ℤ) ≠ 0))
  · exact pow_ne_zero _ (by exact_mod_cast (by norm_num : (-25 : ℤ) ≠ 0))

end Polys

section Cleared

variable {K : Type*} [CommRing K] (q : Kˣ) {z h d Pp Pn : K}

/-- **The cleared atom trace, before cancelling `q^(3a)`.** A pure consequence of the
five cleared factor identities; `a`, `b` are arbitrary. -/
theorem atomTrace_cleared_raw (a b : ℕ)
    (hz : z * ((q : K) ^ 2 + 1) = (q : K) ^ 3)
    (hnn : (z - h) * ((q : K) * ((q : K) ^ 2 + 1)) = 1)
    (hpn : (z + d) * (12 * (q : K) ^ 5 * ((q : K) ^ 2 + 1)) = Fpn (q : K))
    (hp : Pp * (4 * (q : K) ^ 9 * ((q : K) ^ 2 + 1) ^ 2) = ((q : K) ^ 4 + 1) * Gp (q : K))
    (hn : Pn * (4 * (q : K) ^ 9) = ((q : K) ^ 4 + 1) * Gn (q : K)) :
    (z ^ a * (z + d) * (z - h) ^ b * Pp ^ (a + 1) * Pn ^ (b + 1))
        * (12 * 4 ^ (a + b + 2) * (q : K) ^ (9 * a + 10 * b + 23)
            * ((q : K) ^ 2 + 1) ^ (3 * a + b + 3))
      = (q : K) ^ (3 * a) * atomNumerator a b (q : K) := by
  have e : (z ^ a * (z + d) * (z - h) ^ b * Pp ^ (a + 1) * Pn ^ (b + 1))
        * (12 * 4 ^ (a + b + 2) * (q : K) ^ (9 * a + 10 * b + 23)
            * ((q : K) ^ 2 + 1) ^ (3 * a + b + 3))
      = (z * ((q : K) ^ 2 + 1)) ^ a * ((z + d) * (12 * (q : K) ^ 5 * ((q : K) ^ 2 + 1)))
        * ((z - h) * ((q : K) * ((q : K) ^ 2 + 1))) ^ b
        * (Pp * (4 * (q : K) ^ 9 * ((q : K) ^ 2 + 1) ^ 2)) ^ (a + 1)
        * (Pn * (4 * (q : K) ^ 9)) ^ (b + 1) := by
    generalize (q : K) ^ 2 + 1 = s
    generalize z - h = w
    generalize z + d = c
    generalize (q : K) = x
    ring
  rw [e, hz, hnn, hpn, hp, hn, atomNumerator]
  generalize (q : K) ^ 4 + 1 = t
  generalize (q : K) = x
  ring

/-- **The cleared atom trace** (`Z = a + 1`, `N = b + 1`):

    T · 12 · 4^(Z+N) · q^(6Z+10N+7) · (q² + 1)^(3Z+N−1) = atomNumerator a b q,

with `6Z + 10N + 7 = 6a + 10b + 23` and `3Z + N − 1 = 3a + b + 3`. -/
theorem atomTrace_cleared (a b : ℕ)
    (hz : z * ((q : K) ^ 2 + 1) = (q : K) ^ 3)
    (hnn : (z - h) * ((q : K) * ((q : K) ^ 2 + 1)) = 1)
    (hpn : (z + d) * (12 * (q : K) ^ 5 * ((q : K) ^ 2 + 1)) = Fpn (q : K))
    (hp : Pp * (4 * (q : K) ^ 9 * ((q : K) ^ 2 + 1) ^ 2) = ((q : K) ^ 4 + 1) * Gp (q : K))
    (hn : Pn * (4 * (q : K) ^ 9) = ((q : K) ^ 4 + 1) * Gn (q : K)) :
    (z ^ a * (z + d) * (z - h) ^ b * Pp ^ (a + 1) * Pn ^ (b + 1))
        * (12 * 4 ^ (a + b + 2) * (q : K) ^ (6 * a + 10 * b + 23)
            * ((q : K) ^ 2 + 1) ^ (3 * a + b + 3))
      = atomNumerator a b (q : K) := by
  have hraw := atomTrace_cleared_raw q a b hz hnn hpn hp hn
  have hu : IsUnit ((q : K) ^ (3 * a)) := (Units.isUnit q).pow _
  apply hu.mul_left_cancel
  rw [← hraw]
  have : (q : K) ^ (9 * a + 10 * b + 23) = (q : K) ^ (3 * a) * (q : K) ^ (6 * a + 10 * b + 23) := by
    rw [← pow_add]; congr 1; omega
  rw [this]
  generalize (q : K) ^ 2 + 1 = s
  generalize (q : K) = x
  ring

end Cleared

section Trace

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.HeckeSandwichReduces
open QOU.MathlibExt.BraidedBlockShiftTrace QOU.Mass.AtomTraceFactorisation
open QOU.Mass.AtomTracePoleOrder

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- The bond product of the canonical word: `a` p–p bonds, one p–n bond, `b` n–n. -/
theorem prod_canonicalBond (z : R) (a b : ℕ) (dpp dpn dnn : R) :
    ∏ k ∈ Finset.range (a + b + 1), (z + canonicalBond a dpp dpn dnn k)
      = (z + dpp) ^ a * (z + dpn) * (z + dnn) ^ b := by
  rw [show a + b + 1 = (a + 1) + b by omega, Finset.prod_range_add, Finset.prod_range_succ]
  have h1 : ∏ k ∈ Finset.range a, (z + canonicalBond a dpp dpn dnn k) = (z + dpp) ^ a := by
    rw [Finset.prod_congr rfl (fun k hk => by
      rw [canonicalBond, if_pos (Finset.mem_range.mp hk)]), Finset.prod_const, Finset.card_range]
  have h2 : z + canonicalBond a dpp dpn dnn a = z + dpn := by simp [canonicalBond]
  have h3 : ∏ k ∈ Finset.range b, (z + canonicalBond a dpp dpn dnn (a + 1 + k))
      = (z + dnn) ^ b := by
    rw [Finset.prod_congr rfl (fun k _ => by
      rw [canonicalBond, if_neg (by omega), if_neg (by omega)]), Finset.prod_const,
      Finset.card_range]
  rw [h1, h2, h3]

variable (S : MarkovTrace R A) [BraidedTower S]

/-- **The canonical atom trace as a product**, with the convention-D bond scalars
`d_pp = 0` and `d_nn = −h`: `Z = a + 1` protons, then `N = b + 1` neutrons. -/
theorem tr_atomWord_canonical_prod (wp wn : List (ℕ × R × R))
    (hp : ∀ l ∈ wp, l.1 ≤ 1) (hn : ∀ l ∈ wn, l.1 ≤ 1) (h dpn : R) (a b : ℕ) :
    S.tr (atomWord S (fun k => k < a + 1) wp wn (canonicalBond a 0 dpn (-h)) (a + b))
      = S.z ^ a * (S.z + dpn) * (S.z - h) ^ b
          * S.tr (wordVal S 0 wp) ^ (a + 1) * S.tr (wordVal S 0 wn) ^ (b + 1) := by
  rw [tr_atomWord S _ wp wn hp hn _ (a + b), card_filter_lt, card_filter_not_lt,
    prod_canonicalBond, add_zero, ← sub_eq_add_neg]

/-- **Both pole orders of the canonical atom trace, cleared.** For a unit `q` with the
convention-D Markov parameter `z (q² + 1) = q³`, `h = q − q⁻¹`, and the cleared p–n
bond and nucleon traces,

    tr W(Z, N) · 12 · 4^(Z+N) · q^(6Z+10N+7) · (q² + 1)^(3Z+N−1) = atomNumerator,

and the numerator is non-zero at `q = 0` and at `q² = −1` (`atomNumerator_ne_zero`). -/
theorem tr_atomWord_cleared (q : Rˣ) (wp wn : List (ℕ × R × R))
    (hpw : ∀ l ∈ wp, l.1 ≤ 1) (hnw : ∀ l ∈ wn, l.1 ≤ 1) (h dpn : R) (a b : ℕ)
    (hz : S.z * ((q : R) ^ 2 + 1) = (q : R) ^ 3)
    (hnn : (S.z - h) * ((q : R) * ((q : R) ^ 2 + 1)) = 1)
    (hpn : (S.z + dpn) * (12 * (q : R) ^ 5 * ((q : R) ^ 2 + 1)) = Fpn (q : R))
    (hp : S.tr (wordVal S 0 wp) * (4 * (q : R) ^ 9 * ((q : R) ^ 2 + 1) ^ 2)
      = ((q : R) ^ 4 + 1) * Gp (q : R))
    (hn : S.tr (wordVal S 0 wn) * (4 * (q : R) ^ 9) = ((q : R) ^ 4 + 1) * Gn (q : R)) :
    S.tr (atomWord S (fun k => k < a + 1) wp wn (canonicalBond a 0 dpn (-h)) (a + b))
        * (12 * 4 ^ (a + b + 2) * (q : R) ^ (6 * a + 10 * b + 23)
            * ((q : R) ^ 2 + 1) ^ (3 * a + b + 3))
      = atomNumerator a b (q : R) := by
  rw [tr_atomWord_canonical_prod S wp wn hpw hnw h dpn a b]
  exact atomTrace_cleared q a b hz hnn hpn hp hn

/-- **Per-nucleon additivity of the atom trace** (`prop:per-nucleon-shift-additive-linearity`).
With `Z = a + 1` protons followed by `N = b + 1` neutrons and the convention-D bond
scalars `d_pp = 0`, `d_nn = −h`:

1. for every additive valuation `v`, the order of the trace is the sum of its factor
   orders, `Z • v P_p + N • v P_n + a • v z + v (z + d_pn) + b • v (z − h)`, so adding a
   proton adds `v P_p + v z` and adding a neutron adds `v P_n + v (z − h)`;
2. at the convention-D Markov parameter the cleared identity holds,
   `tr W(Z, N) · 12 · 4^(Z+N) · q^(6Z+10N+7) · (q² + 1)^(3Z+N−1) = atomNumerator`;
3. the numerator is non-zero at `q = 0` and at every square root of `−1`, so the
   pole order is exactly `6Z + 10N + 7` at `q = 0` (`12Z + 20N + 14` at `u = 0`, `q = u²`)
   and exactly `3Z + N − 1` at each root of `q² + 1`.

This bundles `AtomTracePoleOrder.v_tr_atomWord_canonical`, `tr_atomWord_cleared` and
`atomNumerator_ne_zero` into the one declaration the block's `lean.ref` names. -/
theorem per_nucleon_shift_additive_linearity [IsDomain R] [CharZero R]
    {Γ : Type*} [LinearOrderedAddCommMonoidWithTop Γ] (v : AddValuation R Γ)
    (q : Rˣ) (wp wn : List (ℕ × R × R))
    (hpw : ∀ l ∈ wp, l.1 ≤ 1) (hnw : ∀ l ∈ wn, l.1 ≤ 1) (h dpn : R) (a b : ℕ)
    (hz : S.z * ((q : R) ^ 2 + 1) = (q : R) ^ 3)
    (hnn : (S.z - h) * ((q : R) * ((q : R) ^ 2 + 1)) = 1)
    (hpn : (S.z + dpn) * (12 * (q : R) ^ 5 * ((q : R) ^ 2 + 1)) = Fpn (q : R))
    (hp : S.tr (wordVal S 0 wp) * (4 * (q : R) ^ 9 * ((q : R) ^ 2 + 1) ^ 2)
      = ((q : R) ^ 4 + 1) * Gp (q : R))
    (hn : S.tr (wordVal S 0 wn) * (4 * (q : R) ^ 9) = ((q : R) ^ 4 + 1) * Gn (q : R)) :
    v (S.tr (atomWord S (fun k => k < a + 1) wp wn (canonicalBond a 0 dpn (-h)) (a + b)))
        = (a + 1) • v (S.tr (wordVal S 0 wp)) + (b + 1) • v (S.tr (wordVal S 0 wn))
          + (a • v S.z + v (S.z + dpn) + b • v (S.z - h))
      ∧ S.tr (atomWord S (fun k => k < a + 1) wp wn (canonicalBond a 0 dpn (-h)) (a + b))
          * (12 * 4 ^ (a + b + 2) * (q : R) ^ (6 * a + 10 * b + 23)
              * ((q : R) ^ 2 + 1) ^ (3 * a + b + 3))
        = atomNumerator a b (q : R)
      ∧ atomNumerator a b (0 : R) ≠ 0
      ∧ ∀ i : R, i ^ 2 = -1 → atomNumerator a b i ≠ 0 := by
  refine ⟨?_, tr_atomWord_cleared S q wp wn hpw hnw h dpn a b hz hnn hpn hp hn,
    (atomNumerator_ne_zero (i := (0 : R)) a b).1,
    fun i hi => (atomNumerator_ne_zero (i := i) a b).2 hi⟩
  rw [v_tr_atomWord_canonical S v wp wn hpw hnw 0 dpn (-h) a b, add_zero, ← sub_eq_add_neg]

end Trace

end QOU.Mass.AtomTracePoleOrderCleared

