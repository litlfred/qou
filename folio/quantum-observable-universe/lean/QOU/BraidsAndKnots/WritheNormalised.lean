import QOU.BraidsAndKnots.LevelIndependence

/-!
# The writhe-normalised trace of a Hecke tower as a link invariant, with two given units

Let `T` be a Markov trace on a tower with the braid relations, with the Markov parameters `z` and
`z₋`. `LevelIndependence.lean` uses square roots `s` and `t` of `z` and `z₋`. Here the data are two
units `a` and `b` with `a b = z` and `b⁻¹ a = z₋`. Square roots give such units, `a = s t` and
`b = s t⁻¹`, and the converse is false in general.

* `value_eq_of_linkType` — braids whose closures have the same link type have the same value
  `a^{-n} b^{-e} tr(ρ β)`;
* `existsUnique_linkInvariant` — so there is exactly one function on link types with these values.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace QOU.BraidsAndKnots.WritheNormalised

open QOU.MathlibExt QOU.MathlibExt.Braid QOU.MathlibExt.OcneanuTrace
open QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.MarkovMoveInvariance
open QOU.LinkCarrier QOU.LinkCarrier.KashaevJones QOU.MathlibExt.PL.GeomBraid

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A) [BraidedTower T] (a b : Rˣ)

/-- The value `a^{-n} b^{-e} tr(ρ β)` of a braid `β` on `n + 1` strands with exponent sum `e`. -/
def value (x : Σ n, BraidGroup n) : R :=
  ((a ^ (-(x.1 : ℤ)) * b ^ (-writhe x.1 x.2) : Rˣ) : R) * T.tr (rep T x.1 x.2 : A)

variable {a b}

theorem cancel_pair {G : Type*} [CommGroup G] (x y a b : G) : x * a⁻¹ * (y * b⁻¹) * (a * b) = x * y := by
  rw [mul_mul_mul_comm, inv_mul_cancel_right, inv_mul_cancel_right]

theorem value_step (hz : ((a * b : Rˣ) : R) = T.z) (hz' : ((b⁻¹ * a : Rˣ) : R) = T.zinv)
    {x y : Σ n, BraidGroup n} (h : MarkovStep x y) : value T a b x = value T a b y := by
  cases h with
  | conj n β γ =>
    simp only [value]
    rw [tr_rep_conj, writhe_mul, writhe_mul, writhe_inv, add_neg_cancel_comm]
  | stab n β =>
    simp only [value]
    rw [tr_rep_stab, writhe_mul, writhe_incl, MarkovMoveInvariance.writhe_σ, ← hz, ← mul_assoc, ← Units.val_mul]
    congr 2
    push_cast
    rw [neg_add, neg_add, zpow_add, zpow_add, zpow_neg_one, zpow_neg_one, cancel_pair]
  | stabInv n β =>
    simp only [value]
    rw [tr_rep_stabInv, writhe_mul, writhe_inv, writhe_incl, MarkovMoveInvariance.writhe_σ, ← hz', ← mul_assoc, ← Units.val_mul]
    congr 2
    push_cast
    rw [neg_add, neg_add, neg_neg, zpow_add, zpow_add, zpow_neg_one, zpow_one]
    simp [mul_assoc, mul_comm, mul_left_comm]

theorem value_eq_of_markovEquiv (hz : ((a * b : Rˣ) : R) = T.z) (hz' : ((b⁻¹ * a : Rˣ) : R) = T.zinv)
    {x y : Σ n, BraidGroup n} (h : MarkovMoveInvariance.MarkovEquiv x y) :
    value T a b x = value T a b y := by
  induction h with
  | rel _ _ h => exact value_step T hz hz' h
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2

/-- Braids whose closures have the same link type have the same value. -/
theorem value_eq_of_linkType (hz : ((a * b : Rˣ) : R) = T.z) (hz' : ((b⁻¹ * a : Rˣ) : R) = T.zinv)
    {x y : AnyBraid} (h : linkTypes.close x = linkTypes.close y) :
    value T a b (lib x) = value T a b (lib y) :=
  value_eq_of_markovEquiv T hz hz' (lib_markov ((markovTheorem_linkTypes x y).1 h))

/-- The value is a function on link types, and only one function restricts to it. -/
theorem existsUnique_linkInvariant (hz : ((a * b : Rˣ) : R) = T.z)
    (hz' : ((b⁻¹ * a : Rˣ) : R) = T.zinv) :
    ∃! F : linkTypes.carrier → R, ∀ x : AnyBraid, F (linkTypes.close x) = value T a b (lib x) := by
  have hsurj : ∀ K, ∃ x, linkTypes.close x = K := alexanderTheorem_linkTypes
  refine ⟨fun K => value T a b (lib (hsurj K).choose), fun x =>
    value_eq_of_linkType T hz hz' (hsurj (linkTypes.close x)).choose_spec, fun G hG => ?_⟩
  funext K
  obtain ⟨x, rfl⟩ := hsurj K
  rw [hG]
  exact (value_eq_of_linkType T hz hz' (hsurj (linkTypes.close x)).choose_spec).symm

end QOU.BraidsAndKnots.WritheNormalised
