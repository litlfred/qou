import QOU.MassTheory.AtomTraceFactorisation
import Mathlib.RingTheory.Valuation.Basic
import Mathlib.Tactic.LinearCombination

/-!
# The order of the atom trace at a place is exactly affine in `(Z, N)`

`prop:per-nucleon-shift-additive-linearity`, pulled back to the ring level.

`AtomTraceFactorisation.tr_atomWord` writes the Markov trace of the atom word as a
product,

    tr (W_atom) = (∏_bonds (z + d_k)) · P_p ^ Z · P_n ^ N.

An additive valuation `v` (for instance the order `ord_{u=0}` of a rational
function at `u = 0`, or minus its pole order) turns that product into a sum:

    v (tr W_atom) = ∑_bonds v (z + d_k) + Z • v P_p + N • v P_n         (`v_tr_atomWord`).

So the order is additive over nucleons and bonds with **no cancellation to
control**: there is no sum of terms whose leading parts could cancel, only a
product, and a valuation of a product is the sum of the valuations. The "general
max-term argument" asked for by the conjecture is not needed.

In the canonical `p…pn…n` ordering with `Z = a + 1` protons and `N = b + 1`
neutrons there are `a` p–p bonds, one p–n bond and `b` n–n bonds, so

    v (tr W_atom) = (a + 1) • (v P_p) + (b + 1) • (v P_n)
                    + a • v (z + d_pp) + v (z + d_pn) + b • v (z + d_nn)   (`v_tr_atomWord_canonical`),

which is affine in `(Z, N)`: adding a proton adds `v P_p + v (z + d_pp)`, adding a
neutron adds `v P_n + v (z + d_nn)` (`v_tr_atomWord_canonical_succ_left`,
`…_succ_right`). The five numbers `v P_p`, `v P_n`, `v (z + d_pp)`, `v (z + d_pn)`,
`v (z + d_nn)` are the whole content of any closed form.

In convention D they are `−9`, `−9`, `3`, `−5`, `−1` at `q = 0` (from
`NucleonWordTraceClosedForm.protonPoly_conventionD`, `neutronPoly_conventionD` and the
bond closed forms below), so for `Z, N ≥ 1` the order is `−(6Z + 10N + 7)`: pole order
`12Z + 20N + 14` in `u` with `q = u²`. This **refutes** the conjectured
`18Z + 21N + 1` for the production word (deuteron `46`, not `40`); exact symbolic
traces at `(Z, N) = (1,1), (2,1), (1,2), (2,2)` agree with `−(6Z + 10N + 7)`.

## What is not claimed

* A Lean computation of the five orders. The convention-D closed forms of the
  factors are Lean theorems (here and in `NucleonWordTraceClosedForm`). The orders
  themselves, at `q = 0` and at the roots of `q² + 1`, are proved in
  `QOU.MassTheory.AtomTracePoleOrderCleared` by clearing denominators
  (`atomTrace_cleared`, `atomNumerator_at_zero`, `atomNumerator_at_i`).
* That the production producer emits these letters (see `AtomTraceFactorisation`).

Base ring: generic `[CommRing R]`, generic `R`-algebra `A`, any additive valuation
`v : AddValuation R Γ` into a linearly ordered additive monoid with top. No field,
no `ℝ`, no division.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-- Ref: [leitner2026] conj:per-nucleon-shift-additive-linearity; bean qou-ihlj.
-/

namespace QOU.Mass.AtomTracePoleOrder

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.HeckeSandwichReduces
open QOU.MathlibExt.BraidedBlockShiftTrace QOU.Mass.AtomTraceFactorisation

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {Γ : Type*} [LinearOrderedAddCommMonoidWithTop Γ]

/-- An additive valuation sends a finite product to the sum of the values. -/
theorem addValuation_map_prod (v : AddValuation R Γ) (f : ℕ → R) :
    ∀ s : Finset ℕ, v (∏ k ∈ s, f k) = ∑ k ∈ s, v (f k) := by
  intro s
  induction s using Finset.induction_on with
  | empty => simp [AddValuation.map_one]
  | insert a s ha ih =>
      rw [Finset.prod_insert ha, Finset.sum_insert ha, AddValuation.map_mul, ih]

/-- The canonical bond scalars of the `p…pn…n` word with `a + 1` protons: p–p before
the last proton, p–n at the interface, n–n after it. -/
def canonicalBond (a : ℕ) (dpp dpn dnn : R) (k : ℕ) : R :=
  if k < a then dpp else if k = a then dpn else dnn

theorem card_filter_lt (a b : ℕ) :
    ((Finset.range (a + b + 2)).filter (fun k => k < a + 1)).card = a + 1 := by
  have : (Finset.range (a + b + 2)).filter (fun k => k < a + 1) = Finset.range (a + 1) := by
    ext k; simp only [Finset.mem_filter, Finset.mem_range]; omega
  rw [this, Finset.card_range]

theorem card_filter_not_lt (a b : ℕ) :
    ((Finset.range (a + b + 2)).filter (fun k => ¬ k < a + 1)).card = b + 1 := by
  have : (Finset.range (a + b + 2)).filter (fun k => ¬ k < a + 1)
      = Finset.Ico (a + 1) (a + b + 2) := by
    ext k; simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_Ico]; omega
  rw [this, Nat.card_Ico]; omega

omit [CommRing R] in
/-- The bond sum of the canonical word splits into `a` p–p bonds, one p–n bond and
`b` n–n bonds. -/
theorem sum_canonicalBond (a b : ℕ) (dpp dpn dnn : R) (f : R → Γ) :
    ∑ k ∈ Finset.range (a + b + 1), f (canonicalBond a dpp dpn dnn k)
      = a • f dpp + f dpn + b • f dnn := by
  rw [show a + b + 1 = (a + 1) + b by omega, Finset.sum_range_add, Finset.sum_range_succ]
  have h1 : ∑ k ∈ Finset.range a, f (canonicalBond a dpp dpn dnn k) = a • f dpp := by
    rw [Finset.sum_congr rfl (fun k hk => by
      rw [canonicalBond, if_pos (Finset.mem_range.mp hk)]), Finset.sum_const, Finset.card_range]
  have h2 : f (canonicalBond a dpp dpn dnn a) = f dpn := by
    simp [canonicalBond]
  have h3 : ∑ k ∈ Finset.range b, f (canonicalBond a dpp dpn dnn (a + 1 + k)) = b • f dnn := by
    rw [Finset.sum_congr rfl (fun k _ => by
      rw [canonicalBond, if_neg (by omega), if_neg (by omega)]), Finset.sum_const,
      Finset.card_range]
  rw [h1, h2, h3]

section Atom

variable (S : MarkovTrace R A) [BraidedTower S] (v : AddValuation R Γ)

/-- **The order of the atom trace is the sum of the orders of its factors.** -/
theorem v_tr_atomWord (isP : ℕ → Prop) [DecidablePred isP] (wp wn : List (ℕ × R × R))
    (hp : ∀ l ∈ wp, l.1 ≤ 1) (hn : ∀ l ∈ wn, l.1 ≤ 1) (d : ℕ → R) (n : ℕ) :
    v (S.tr (atomWord S isP wp wn d n))
      = (∑ k ∈ Finset.range (n + 1), v (S.z + d k))
        + ((Finset.range (n + 2)).filter isP).card • v (S.tr (wordVal S 0 wp))
        + ((Finset.range (n + 2)).filter (fun k => ¬ isP k)).card
            • v (S.tr (wordVal S 0 wn)) := by
  rw [tr_atomWord S isP wp wn hp hn d n, AddValuation.map_mul, AddValuation.map_mul,
    addValuation_map_prod, AddValuation.map_pow, AddValuation.map_pow]

/-- **The canonical closed form.** With `Z = a + 1` protons followed by `N = b + 1`
neutrons, the order of the atom trace is

    (a+1)•v P_p + (b+1)•v P_n + a•v(z + d_pp) + v(z + d_pn) + b•v(z + d_nn). -/
theorem v_tr_atomWord_canonical (wp wn : List (ℕ × R × R))
    (hp : ∀ l ∈ wp, l.1 ≤ 1) (hn : ∀ l ∈ wn, l.1 ≤ 1) (dpp dpn dnn : R) (a b : ℕ) :
    v (S.tr (atomWord S (fun k => k < a + 1) wp wn (canonicalBond a dpp dpn dnn) (a + b)))
      = (a + 1) • v (S.tr (wordVal S 0 wp)) + (b + 1) • v (S.tr (wordVal S 0 wn))
        + (a • v (S.z + dpp) + v (S.z + dpn) + b • v (S.z + dnn)) := by
  rw [v_tr_atomWord S v _ wp wn hp hn _ (a + b),
    show a + b + 2 = a + b + 2 from rfl, card_filter_lt, card_filter_not_lt,
    sum_canonicalBond a b dpp dpn dnn (fun x => v (S.z + x))]
  abel

/-- **Adding a proton** adds `v P_p + v (z + d_pp)`, whatever the host. -/
theorem v_tr_atomWord_canonical_succ_left (wp wn : List (ℕ × R × R))
    (hp : ∀ l ∈ wp, l.1 ≤ 1) (hn : ∀ l ∈ wn, l.1 ≤ 1) (dpp dpn dnn : R) (a b : ℕ) :
    v (S.tr (atomWord S (fun k => k < a + 2) wp wn (canonicalBond (a + 1) dpp dpn dnn)
        (a + 1 + b)))
      = v (S.tr (atomWord S (fun k => k < a + 1) wp wn (canonicalBond a dpp dpn dnn) (a + b)))
        + (v (S.tr (wordVal S 0 wp)) + v (S.z + dpp)) := by
  rw [v_tr_atomWord_canonical S v wp wn hp hn dpp dpn dnn (a + 1) b,
    v_tr_atomWord_canonical S v wp wn hp hn dpp dpn dnn a b]
  simp only [add_nsmul, one_nsmul]
  abel

/-- **Adding a neutron** adds `v P_n + v (z + d_nn)`, whatever the host. -/
theorem v_tr_atomWord_canonical_succ_right (wp wn : List (ℕ × R × R))
    (hp : ∀ l ∈ wp, l.1 ≤ 1) (hn : ∀ l ∈ wn, l.1 ≤ 1) (dpp dpn dnn : R) (a b : ℕ) :
    v (S.tr (atomWord S (fun k => k < a + 1) wp wn (canonicalBond a dpp dpn dnn) (a + (b + 1))))
      = v (S.tr (atomWord S (fun k => k < a + 1) wp wn (canonicalBond a dpp dpn dnn) (a + b)))
        + (v (S.tr (wordVal S 0 wn)) + v (S.z + dnn)) := by
  rw [v_tr_atomWord_canonical S v wp wn hp hn dpp dpn dnn a (b + 1),
    v_tr_atomWord_canonical S v wp wn hp hn dpp dpn dnn a b]
  simp only [add_nsmul, one_nsmul]
  abel

end Atom

/-! ## Convention D: the three bond factors, ring-first

With `q` a unit, `z (q²+1) = q³`, `h = q − q⁻¹`, `3δ = (q−1)²(1−q⁻⁴)` and the
colour-weighted p–n shift `12 d_pn = −h(6 − 3δ)` (that is `d_pn = −h(1/2 − δ/4)`),
the bond factors satisfy

    (z + 0)   (q²+1)        = q³,
    (z − h)   q (q²+1)      = 1,
    (z + d_pn) 12 q⁵ (q²+1) = q¹⁰ − 2q⁹ + 7q⁸ − 2q⁶ + 4q⁵ + 4q⁴ + q² − 2q + 1.

Each is therefore `q^e` times a quotient of polynomials with non-zero constant
terms, so its order at `q = 0` is `3`, `−1` and `−5`. No division: `q` is a unit and
the denominators are cleared. -/

section ConventionD

variable {K : Type*} [CommRing K] (q : Kˣ) (z h : K)
  (hz : z * ((q : K) ^ 2 + 1) = (q : K) ^ 3) (hh : h = (q : K) - (↑q⁻¹ : K))

include hz hh

/-- The n–n bond factor in convention D: `(z − h) · q (q²+1) = 1`. -/
theorem bond_nn_conventionD :
    (z - h) * ((q : K) * ((q : K) ^ 2 + 1)) = 1 := by
  have hq : (q : K) * (↑q⁻¹ : K) = 1 := Units.mul_inv q
  calc (z - h) * ((q : K) * ((q : K) ^ 2 + 1))
      = (q : K) * (z * ((q : K) ^ 2 + 1)) - h * ((q : K) * ((q : K) ^ 2 + 1)) := by ring
    _ = (q : K) ^ 4 - ((q : K) ^ 2 - (q : K) * (↑q⁻¹ : K)) * ((q : K) ^ 2 + 1) := by
        rw [hz, hh]; ring
    _ = 1 := by rw [hq]; ring

/-- The p–n bond factor in convention D, with the colour-weighted shift. -/
theorem bond_pn_conventionD (δ d : K)
    (hδ : 3 * δ = ((q : K) - 1) ^ 2 * (1 - (↑q⁻¹ : K) ^ 4))
    (hd : 12 * d = -h * (6 - 3 * δ)) :
    (z + d) * (12 * (q : K) ^ 5 * ((q : K) ^ 2 + 1))
      = (q : K) ^ 10 - 2 * (q : K) ^ 9 + 7 * (q : K) ^ 8 - 2 * (q : K) ^ 6 + 4 * (q : K) ^ 5
        + 4 * (q : K) ^ 4 + (q : K) ^ 2 - 2 * (q : K) + 1 := by
  have hq : (q : K) * (↑q⁻¹ : K) = 1 := Units.mul_inv q
  set x : K := (q : K)
  set y : K := (↑q⁻¹ : K)
  have e1 : (z + d) * (12 * x ^ 5 * (x ^ 2 + 1))
      = 12 * x ^ 5 * (z * (x ^ 2 + 1)) + (12 * d) * (x ^ 5 * (x ^ 2 + 1)) := by ring
  rw [e1, hz, hd, hh, hδ]
  linear_combination
    (-x^9*y^3 + x^8*y^4 + 2*x^8*y^3 - x^8*y^2 - x^8 - 2*x^7*y^4 - x^7*y^3 + 2*x^7*y^2 - x^7*y + 2*x^7 + 2*x^6*y^4 - x^6*y^2 + 2*x^6*y + 3*x^6 - 2*x^5*y^4 + x^5*y^3 - x^5*y + 4*x^5 + x^4*y^4 - 2*x^4*y^3 + x^4*y^2 + 4*x^4 + x^3*y^3 - 2*x^3*y^2 + x^3*y + x^2*y^2 - 2*x^2*y + x^2 + x*y - 2*x + 1) * hq
end ConventionD

end QOU.Mass.AtomTracePoleOrder
