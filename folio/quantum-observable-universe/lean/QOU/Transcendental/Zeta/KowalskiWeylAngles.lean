import QOU.Core.KowalskiWeylIndependence
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.Algebra.Order.Field

/-!
# Kowalski's independence of Frobenius angles: the archimedean step and the cited inputs

Archimedean step: T2 `angles_rational_independent` (evaluation of `e^{2iθ}` on the unit
circle). Everything else is cited (`KowalskiGenericWeyl`) or counting.

The algebraic core lives in `QOU.Core.KowalskiWeylIndependence` and works over any
commutative ring: if the Galois group of the `L`-polynomial is all of `W(C_g)` and some
`βⱼ = αⱼ² q⁻¹` is not a root of unity, the `βⱼ` are multiplicatively independent modulo
roots of unity (`beta_independent`). This file does three things.

1. `angles_rational_independent` (T2): with `βⱼ = e^{2iθⱼ}`, multiplicative independence
   of the `βⱼ` modulo `μ_∞` is the statement that `Σ nⱼ θⱼ ∈ ℚ π` forces `n = 0`, i.e.
   `1, θ₁/π, …, θ_g/π` are `ℚ`-linearly independent. `beta_eq_exp` checks that
   `αⱼ = √q e^{iθⱼ}` gives `αⱼ²/q = e^{2iθⱼ}`.
2. `angles_independent_of_weyl`: the composition. A ring `R` with the `W(C_g)` automorphisms,
   embedded in `ℂ` with `βⱼ ↦ e^{2iθⱼ}`, has independent angles.
3. `KowalskiGenericWeyl` (cited, no instance) and `proportion_dependent_tendsto_zero`
   (proved): in a family whose members have generically full Galois group `W(C_g)` and are
   generically not of supersingular type, the proportion of members with a nontrivial
   relation among their roots tends to `0`.

## What is cited, not formalised

`KowalskiGenericWeyl` packages the composition of three deep inputs, none of which is
available in Mathlib:

* **Katz–Sarnak** (1999): the geometric monodromy of `H¹` of the universal curve over a
  suitable family is `Sp_{2g}` (via Deligne's Weil II and étale cohomology).
* **Chebotarev density for function fields** (with Deligne's equidistribution), and
  Chavdarov (1997): the Galois group of `L(T)` is `W(C_g)` for most members.
* **The large sieve** (Kowalski 2006, 2008): a quantitative version, giving the proportion
  bound used here.

Each would be an opaque `Prop` if stated separately in Lean (there is no étale cohomology
here to make them mean anything), so they are cited in this docstring and in the
bibliography (`katz-sarnak1999`, `chavdarov1997`, `kowalski2008`) and only their joint
consequence is a hypothesis.

Sorry-free. No measured value enters.
-/

namespace QOU.Transcendental.Zeta.KowalskiWeylAngles

open Complex QOU.Core.KowalskiWeylIndependence Filter Topology

/-- The unit `e^{it} ∈ ℂˣ`. -/
noncomputable def expUnit (t : ℝ) : ℂˣ := Units.mk0 (Complex.exp (t * I)) (Complex.exp_ne_zero _)

theorem expUnit_val (t : ℝ) : ((expUnit t : ℂˣ) : ℂ) = Complex.exp (t * I) := rfl

/-- `αⱼ = √q e^{iθⱼ}` gives `αⱼ² / q = e^{2iθⱼ}`. -/
theorem beta_eq_exp (q : ℝ) (hq : 0 < q) (θ : ℝ) :
    ((Real.sqrt q : ℂ) * Complex.exp (θ * I)) ^ 2 / (q : ℂ) = Complex.exp ((2 * θ : ℝ) * I) := by
  have hq' : (q : ℂ) ≠ 0 := by exact_mod_cast hq.ne'
  have hs : ((Real.sqrt q : ℂ)) ^ 2 = q := by
    rw [← ofReal_pow, Real.sq_sqrt hq.le]
  rw [mul_pow, hs, ← Complex.exp_nat_mul, mul_div_cancel_left₀ _ hq']
  congr 1; push_cast; ring

/-- **The archimedean step (T2).** If the `e^{2iθⱼ}` are multiplicatively independent modulo
roots of unity, then `Σ nⱼ θⱼ = r π` with `r ∈ ℚ` forces `n = 0`. -/
theorem angles_rational_independent {ι : Type*} [Fintype ι] (θ : ι → ℝ)
    (h : ∀ n : ι → ℤ, IsOfFinOrder (∏ j, expUnit (2 * θ j) ^ n j) → n = 0)
    (n : ι → ℤ) (r : ℚ) (hr : ∑ j, (n j : ℝ) * θ j = r * Real.pi) : n = 0 := by
  apply h n
  refine isOfFinOrder_iff_pow_eq_one.mpr ⟨r.den, r.den_pos, ?_⟩
  apply Units.ext
  simp only [Units.val_pow_eq_pow_val, Units.coe_prod, Units.val_zpow_eq_zpow_val,
    expUnit_val, Units.val_one]
  have e1 : ∀ j, Complex.exp ((2 * θ j : ℝ) * I) ^ n j
      = Complex.exp ((n j : ℂ) * ((2 * θ j : ℝ) * I)) := fun j => (Complex.exp_int_mul _ _).symm
  rw [Finset.prod_congr rfl (fun j _ => e1 j), ← Complex.exp_sum, ← Complex.exp_nat_mul]
  have e2 : (r.den : ℂ) * ∑ j, (n j : ℂ) * ((2 * θ j : ℝ) * I)
      = (r.num : ℂ) * (2 * Real.pi * I) := by
    have hsum : ∑ j, (n j : ℂ) * ((2 * θ j : ℝ) * I)
        = 2 * I * ((∑ j, (n j : ℝ) * θ j : ℝ) : ℂ) := by
      push_cast; rw [Finset.mul_sum]; refine Finset.sum_congr rfl (fun j _ => ?_); ring
    rw [hsum, hr]
    have hnum : (r : ℂ) * (r.den : ℂ) = (r.num : ℂ) := by exact_mod_cast Rat.mul_den_eq_num r
    push_cast
    rw [← hnum]; ring
  rw [e2, Complex.exp_int_mul_two_pi_mul_I]

/-- An injective ring hom reflects roots of unity among units. -/
theorem isOfFinOrder_of_unitsMap {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S)
    (hφ : Function.Injective φ) {x : Rˣ} (h : IsOfFinOrder (Units.map (φ : R →* S) x)) :
    IsOfFinOrder x := by
  obtain ⟨k, hk, hx⟩ := isOfFinOrder_iff_pow_eq_one.mp h
  refine isOfFinOrder_iff_pow_eq_one.mpr ⟨k, hk, Units.ext (hφ ?_)⟩
  have := congrArg (fun u : Sˣ => (u : S)) hx
  simpa [Units.val_pow_eq_pow_val, map_pow] using this

/-- **Composition.** Let `R` carry the `W(C_g)` automorphisms (e.g. `R` is the splitting field
of `L(T)` with Galois group `W(C_g)`), let `q` not be a root of unity, let some `βᵢ` not be a
root of unity, and embed `R ↪ ℂ` with `βⱼ ↦ e^{2iθⱼ}`. Then `1, θ₁/π, …, θ_g/π` are
`ℚ`-linearly independent. -/
theorem angles_independent_of_weyl {R ι : Type*} [CommRing R] [Fintype ι] [DecidableEq ι]
    {q : Rˣ} {α : ι → Rˣ}
    (flips : ∀ i, Nonempty (SymplecticFlip q α i))
    (perm : ∀ i j : ι, ∃ π : Equiv.Perm ι, π i = j ∧ Nonempty (RootPermutation q α π))
    (hq : ¬ IsOfFinOrder q) (hβ : ∃ i, ¬ IsOfFinOrder (beta q α i))
    (φ : R →+* ℂ) (hφ : Function.Injective φ) (θ : ι → ℝ)
    (hθ : ∀ j, φ (beta q α j : R) = Complex.exp ((2 * θ j : ℝ) * I))
    (n : ι → ℤ) (r : ℚ) (hr : ∑ j, (n j : ℝ) * θ j = r * Real.pi) : n = 0 := by
  refine angles_rational_independent θ (fun n h => ?_) n r hr
  have heq : (∏ j, expUnit (2 * θ j) ^ n j)
      = Units.map (φ : R →* ℂ) (∏ j, beta q α j ^ n j) := by
    rw [map_prod]
    refine Finset.prod_congr rfl (fun j _ => ?_)
    rw [map_zpow]
    congr 1
    exact Units.ext (by simp [expUnit_val, hθ j])
  rw [heq] at h
  exact beta_independent flips perm hq hβ n (isOfFinOrder_of_unitsMap φ hφ h)

/-- A family of `L`-polynomials, one for each parameter `t`: each member has its root ring
`R t` (e.g. the splitting field), `q t`, and roots `α t j` (`j < g`). `sample m` is the finite
set of parameters at stage `m` (e.g. the `𝔽_{p}`-points of the base for the `m`-th prime). -/
structure FrobeniusFamily (g : ℕ) where
  Param : Type
  sample : ℕ → Finset Param
  R : Param → Type
  ring : ∀ t, CommRing (R t)
  q : ∀ t, (R t)ˣ
  α : ∀ t, Fin g → (R t)ˣ

attribute [instance] FrobeniusFamily.ring

variable {g : ℕ} (F : FrobeniusFamily g)

/-- Member `t` has full Weyl Galois action: all sign flips and a transitive set of pair
permutations are ring automorphisms of `R t`. This holds when the Galois group of the
splitting field of `L_t(T)` is all of `W(C_g)`. -/
def FullWeyl (t : F.Param) : Prop :=
  (∀ i, Nonempty (SymplecticFlip (F.q t) (F.α t) i)) ∧
    ∀ i j : Fin g, ∃ π : Equiv.Perm (Fin g), π i = j ∧ Nonempty (RootPermutation (F.q t) (F.α t) π)

/-- Member `t` is of supersingular type: every `βⱼ` is a root of unity. -/
def SupersingularType (t : F.Param) : Prop := ∀ i, IsOfFinOrder (beta (F.q t) (F.α t) i)

/-- Member `t` has a nontrivial relation among its `βⱼ` modulo roots of unity. -/
def HasRelation (t : F.Param) : Prop :=
  ∃ n : Fin g → ℤ, n ≠ 0 ∧ IsOfFinOrder (∏ j, beta (F.q t) (F.α t) j ^ n j)

/-- The proportion of `sample m` satisfying `P`. The predicate comes with a decision
procedure (`DecidablePred P`), so the proportion is a ratio of two counts computed from
finite data; no choice is used. -/
noncomputable def proportion (P : F.Param → Prop) [DecidablePred P] (m : ℕ) : ℝ :=
  (((F.sample m).filter P).card : ℝ) / (F.sample m).card

/-- **Cited (Kowalski 2008, from Katz–Sarnak 1999, Chavdarov 1997 and the large sieve).**
For the `L`-polynomials of a family of curves of genus `g` with symplectic monodromy, the
proportion of members whose Galois group is not all of `W(C_g)` tends to `0`. No instance is
given here: the inputs need étale cohomology. -/
class KowalskiGenericWeyl [DecidablePred (fun t => ¬ FullWeyl F t)] : Prop where
  not_fullWeyl : Tendsto (proportion F (fun t => ¬ FullWeyl F t)) atTop (𝓝 0)

/-- **Kowalski's theorem, as an implication.** If the proportion of members without full
Weyl action tends to `0` (`KowalskiGenericWeyl`), the proportion of supersingular-type members
tends to `0`, and no `q t` is a root of unity, then the proportion of members with a
nontrivial multiplicative relation among their `βⱼ` (equivalently, a `ℚ`-linear relation
among `1, θ₁/π, …, θ_g/π`) tends to `0`. -/
theorem proportion_dependent_tendsto_zero [DecidableEq F.Param] [DecidablePred (fun t => ¬ FullWeyl F t)]
    [DecidablePred (SupersingularType F)] [DecidablePred (HasRelation F)] [KowalskiGenericWeyl F]
    (hss : Tendsto (proportion F (SupersingularType F)) atTop (𝓝 0))
    (hq : ∀ t, ¬ IsOfFinOrder (F.q t)) :
    Tendsto (proportion F (HasRelation F)) atTop (𝓝 0) := by
  have hsum := (KowalskiGenericWeyl.not_fullWeyl (F := F)).add hss
  rw [add_zero] at hsum
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hsum
    (fun m => by unfold proportion; positivity) (fun m => ?_)
  unfold proportion
  rw [← add_div]
  apply div_le_div_of_nonneg_right _ (by positivity)
  have hsub : (F.sample m).filter (HasRelation F) ⊆
      (F.sample m).filter (fun t => ¬ FullWeyl F t) ∪ (F.sample m).filter (SupersingularType F) := by
    intro t ht
    rw [Finset.mem_filter] at ht
    rw [Finset.mem_union, Finset.mem_filter, Finset.mem_filter]
    by_contra hcon
    push_neg at hcon
    obtain ⟨hfull, hns⟩ := hcon
    have hfull := hfull ht.1
    have hns := hns ht.1
    obtain ⟨n, hn, hrel⟩ := ht.2
    unfold SupersingularType at hns
    push_neg at hns
    exact hn (beta_independent hfull.1 hfull.2 (hq t) hns n hrel)
  have hle := (Nat.cast_le (α := ℝ)).mpr
    ((Finset.card_le_card hsub).trans (Finset.card_union_le _ _))
  push_cast at hle
  exact hle

end QOU.Transcendental.Zeta.KowalskiWeylAngles
