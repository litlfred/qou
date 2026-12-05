import Mathlib.Algebra.Polynomial.Reverse
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Tactic.Group
import Mathlib.Tactic.Abel
import Mathlib.RingTheory.RootsOfUnity.Basic

/-!
# The algebraic core of Kowalski's independence theorem, over a commutative ring

Let `C` be a curve of genus `g` over `𝔽_q`. The numerator of its zeta function is
`L(T) = ∏ᵢ (1 - αᵢ T)(1 - ᾱᵢ T)` with `αᵢ ᾱᵢ = q`. Kowalski (2008), building on Katz–Sarnak
(symplectic monodromy) and Chavdarov (generic Galois group), proved that in a family with
large monodromy, for most members the Frobenius angles `θ₁, …, θ_g` (with
`αⱼ = √q · e^{iθⱼ}`) are `ℚ`-linearly independent together with `π`. The analytic and
geometric inputs (étale monodromy, Chebotarev for function fields, the large sieve) are
cited, not formalised: see `QOU.Transcendental.Zeta.KowalskiWeylAngles`.

What is formalised here is the algebraic step that turns "the Galois group is the full
hyperoctahedral group `W(C_g) = (ℤ/2)^g ⋊ S_g`" into "the roots satisfy no multiplicative
relations beyond `αᵢ ᾱᵢ = q`". Nothing in this file needs a field: the base is an arbitrary
commutative ring `R`, the roots are units of `R`, and the Galois elements are ring
automorphisms of `R` (for a splitting field, `R` is that field; the statement does not use
that `R` is a field).

## Part A. The `W(C_g)`-symmetric polynomial (no hypotheses on `R`)

* `pairPoly a b = (X - a)(X - b)`, `weylCharPoly r = ∏ᵢ pairPoly (rᵢ.1) (rᵢ.2)`.
* `weylAct (ε, π) r`: a hyperoctahedral element permutes the pairs by `π` and swaps the two
  entries of the pairs in `ε`. `weylCharPoly_weylAct`: the polynomial is invariant, so its
  coefficients are `W(C_g)`-invariant functions of the `2g` formal roots.
* `reflect_comp_weylCharPoly`: if `rᵢ.1 · rᵢ.2 = q` for every pair, then
  `X^{2g} P(q/X) = q^g P(X)`, written without division as
  `reflect (2g) (P.comp (q X)) = q^g P`. This is the functional equation `s ↦ 1 - s` of the
  zeta function of a curve, at the level of the numerator.

## Part B. Multiplicative relations (units of `R`, ring automorphisms of `R`)

Put `βᵢ = αᵢ² q⁻¹` (on the unit circle, `βᵢ = e^{2iθᵢ}`).

* `SymplecticFlip q α i`: a ring automorphism fixing `q` and every `αⱼ` with `j ≠ i`, and
  sending `αᵢ ↦ q αᵢ⁻¹`. This is the `i`-th sign change in `W(C_g)`.
* `RootPermutation q α π`: a ring automorphism fixing `q` with `αⱼ ↦ α_{π j}`.
* `isOfFinOrder_beta_of_relation`: if `∏ⱼ αⱼ^{nⱼ} · q^m` is a root of unity and the
  `i`-th flip exists, then `βᵢ^{nᵢ}` is a root of unity. Proof: apply the flip and divide.
* `weyl_dichotomy` (**the algebraic core**): if every sign flip exists, the permutations act
  transitively, and `q` is not a root of unity, then either every `βᵢ` is a root of unity
  (the "supersingular type": all angles are rational multiples of `π`), or the only
  relation `∏ αⱼ^{nⱼ} q^m ∈ μ_∞(R)` is `n = 0, m = 0`.
* `relation_of_isOfFinOrder_beta`: the dichotomy is sharp, because a torsion `βᵢ` gives the
  relation `αᵢ² q⁻¹ ∈ μ_∞`.

The first branch is not excluded for `g = 1`: the polynomial `T² + q` has Galois group
`W(C_1) = ℤ/2` and `β = -1`. For `g ≥ 2` it is excluded (Part D).

## Part D. `g ≥ 2`: no supersingular branch (domain, no field)

* `comm_on_isOfFinOrder`: two ring automorphisms of a domain commute on roots of unity
  (both act on the cyclic group `μ_k(R)` by power maps).
* `false_of_flip_swap`: a flip and a transposition of two pairs cannot both be ring
  automorphisms if `αᵢ² q⁻¹` is a root of unity and the roots are distinct.
* `not_isOfFinOrder_beta`, `not_supersingularType`, `card_hasRelation_le_of_two_le`: the
  supersingular term drops out of the counting step for `g ≥ 2`. This is the ring-theoretic
  form of Kowalski (2008, §2): a root-of-unity `βᵢ` would put the roots in the abelian field
  `ℚ(√q, ζ_N)`, while `W(C_g)` is not abelian for `g ≥ 2`.

## Part C. Embeddings, families and counting

* `isOfFinOrder_of_unitsMap`: an injective ring hom reflects roots of unity among units.
* `FrobeniusFamily`, `FullWeyl`, `SupersingularType`, `HasRelation`: a family of
  `L`-polynomials indexed by finite samples, and the three properties of a member.
* `card_hasRelation_le`: at each stage, members with a nontrivial relation number at most
  those without full Weyl action plus those of supersingular type (from `beta_independent`).

Sorry-free. No real numbers, no analysis, no field hypothesis (Part D assumes a domain).
-/

namespace QOU.Core.KowalskiWeylIndependence

open Polynomial

section PartA

variable {R : Type*} [CommRing R]

/-- The factor `(X - a)(X - b)` of one symplectic pair of roots. -/
noncomputable def pairPoly (a b : R) : R[X] := (X - C a) * (X - C b)

theorem pairPoly_comm (a b : R) : pairPoly a b = pairPoly b a := mul_comm _ _

theorem pairPoly_eq (a b : R) : pairPoly a b = X ^ 2 - C (a + b) * X + C (a * b) := by
  simp only [pairPoly, C_add, C_mul]; ring

variable {g : ℕ}

/-- The degree-`2g` polynomial with formal roots `rᵢ.1, rᵢ.2` (`i < g`). -/
noncomputable def weylCharPoly (r : Fin g → R × R) : R[X] :=
  ∏ i, pairPoly (r i).1 (r i).2

/-- An element `(ε, π)` of the hyperoctahedral group `W(C_g) = (ℤ/2)^g ⋊ S_g` acting on `g`
pairs of roots: move pair `π i` to slot `i`, and swap its two entries when `ε i` is true.
Every element of `W(C_g)` has this form. -/
def weylAct (ε : Fin g → Bool) (π : Equiv.Perm (Fin g)) (r : Fin g → R × R) : Fin g → R × R :=
  fun i => if ε i then (r (π i)).swap else r (π i)

/-- **Part A.** The polynomial is `W(C_g)`-invariant: its coefficients are hyperoctahedral
symmetric functions of the `2g` formal roots. -/
theorem weylCharPoly_weylAct (ε : Fin g → Bool) (π : Equiv.Perm (Fin g))
    (r : Fin g → R × R) : weylCharPoly (weylAct ε π r) = weylCharPoly r := by
  unfold weylCharPoly weylAct
  have h : ∀ i, pairPoly ((if ε i then (r (π i)).swap else r (π i)).1)
      ((if ε i then (r (π i)).swap else r (π i)).2) = pairPoly (r (π i)).1 (r (π i)).2 := by
    intro i
    by_cases hε : ε i
    · simp only [hε, if_true, Prod.fst_swap, Prod.snd_swap]; exact pairPoly_comm _ _
    · simp only [hε]; rfl
  rw [Finset.prod_congr rfl (fun i _ => h i)]
  exact Equiv.prod_comp π (fun j => pairPoly (r j).1 (r j).2)

theorem natDegree_pairPoly_comp_le (a b q : R) :
    ((pairPoly a b).comp (C q * X)).natDegree ≤ 2 := by
  rw [pairPoly_eq]
  simp only [add_comp, sub_comp, pow_comp, X_comp, mul_comp, C_comp]
  have h1 : ((C q * X) ^ 2 : R[X]).natDegree ≤ 2 := by
    rw [mul_pow, ← C_pow]; exact (natDegree_C_mul_X_pow_le _ _)
  have h2 : (C (a + b) * (C q * X) : R[X]).natDegree ≤ 2 := by
    rw [← mul_assoc, ← C_mul]
    exact (natDegree_C_mul_le _ _).trans (natDegree_X_le.trans (by norm_num))
  have h3 : (C (a * b) : R[X]).natDegree ≤ 2 := by rw [natDegree_C]; norm_num
  exact natDegree_add_le_of_degree_le (natDegree_sub_le_of_le h1 h2) h3

/-- The one-pair functional equation: if `a b = q` then `X² P(q/X) = q P(X)`. -/
theorem reflect_comp_pairPoly (a b q : R) (hab : a * b = q) :
    reflect 2 ((pairPoly a b).comp (C q * X)) = C q * pairPoly a b := by
  have e : (pairPoly a b).comp (C q * X)
      = C (q ^ 2) * X ^ 2 + C (-(q * (a + b))) * X ^ 1 + C (a * b) * X ^ 0 := by
    rw [pairPoly_eq]
    simp only [add_comp, sub_comp, pow_comp, X_comp, mul_comp, C_comp, C_pow, C_neg, C_mul,
      pow_one, pow_zero, mul_one]
    ring
  rw [e, reflect_add, reflect_add, reflect_C_mul_X_pow, reflect_C_mul_X_pow,
    reflect_C_mul_X_pow, pairPoly_eq, hab]
  simp only [revAt_le (show 2 ≤ 2 from le_rfl), revAt_le (show 1 ≤ 2 by norm_num),
    revAt_le (show 0 ≤ 2 by norm_num), Nat.sub_self, Nat.sub_zero, pow_zero, mul_one,
    C_pow, C_neg, C_mul, C_add, show 2 - 1 = 1 from rfl, pow_one]
  ring

theorem natDegree_prod_comp_le {ι : Type*} (s : Finset ι) (a b : ι → R) (q : R) :
    ((∏ i ∈ s, pairPoly (a i) (b i)).comp (C q * X)).natDegree ≤ 2 * s.card := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert j s hj ih =>
    rw [Finset.prod_insert hj, mul_comp, Finset.card_insert_of_notMem hj]
    calc _ ≤ ((pairPoly (a j) (b j)).comp (C q * X)).natDegree
          + ((∏ i ∈ s, pairPoly (a i) (b i)).comp (C q * X)).natDegree := natDegree_mul_le
      _ ≤ 2 + 2 * s.card := add_le_add (natDegree_pairPoly_comp_le _ _ _) ih
      _ = 2 * (s.card + 1) := by ring

theorem reflect_comp_prod {ι : Type*} (s : Finset ι) (a b : ι → R) (q : R)
    (h : ∀ i ∈ s, a i * b i = q) :
    reflect (2 * s.card) ((∏ i ∈ s, pairPoly (a i) (b i)).comp (C q * X))
      = C (q ^ s.card) * ∏ i ∈ s, pairPoly (a i) (b i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert j s hj ih =>
    rw [Finset.prod_insert hj, mul_comp, Finset.card_insert_of_notMem hj,
      show 2 * (s.card + 1) = 2 + 2 * s.card by ring,
      reflect_mul _ _ (natDegree_pairPoly_comp_le _ _ _) (natDegree_prod_comp_le _ _ _ _),
      reflect_comp_pairPoly _ _ _ (h j (Finset.mem_insert_self _ _)),
      ih (fun i hi => h i (Finset.mem_insert_of_mem hi)), pow_succ, C_mul]
    ring

/-- **Part A, functional equation.** If every pair multiplies to `q`, then
`X^{2g} P(q/X) = q^g P(X)`, stated without division. -/
theorem reflect_comp_weylCharPoly (r : Fin g → R × R) (q : R)
    (h : ∀ i, (r i).1 * (r i).2 = q) :
    reflect (2 * g) ((weylCharPoly r).comp (C q * X)) = C (q ^ g) * weylCharPoly r := by
  have := reflect_comp_prod Finset.univ (fun i => (r i).1) (fun i => (r i).2) q
    (fun i _ => h i)
  simpa [Finset.card_univ, Fintype.card_fin] using this

end PartA

section PartB

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The `i`-th sign change of `W(C_g)`, realised by a ring automorphism of `R`: it fixes `q`
and the roots `αⱼ` (`j ≠ i`), and exchanges `αᵢ` with its partner `q αᵢ⁻¹`. -/
structure SymplecticFlip (q : Rˣ) (α : ι → Rˣ) (i : ι) where
  σ : R ≃+* R
  map_q : σ q = q
  map_self : σ (α i) = ((q * (α i)⁻¹ : Rˣ) : R)
  map_other : ∀ j, j ≠ i → σ (α j) = α j

/-- A permutation `π` of the pairs, realised by a ring automorphism fixing `q`. -/
structure RootPermutation (q : Rˣ) (α : ι → Rˣ) (π : Equiv.Perm ι) where
  σ : R ≃+* R
  map_q : σ q = q
  map_root : ∀ j, σ (α j) = α (π j)

/-- `βᵢ = αᵢ² q⁻¹`. When `αᵢ = √q e^{iθᵢ}` this is `e^{2iθᵢ}`. -/
def beta (q : Rˣ) (α : ι → Rˣ) (i : ι) : Rˣ := α i ^ 2 * q⁻¹

/-- The induced map on units. -/
abbrev unitsMap (σ : R ≃+* R) : Rˣ →* Rˣ := Units.map (σ : R →* R)

theorem unitsMap_apply (σ : R ≃+* R) (u : Rˣ) : ((unitsMap σ u : Rˣ) : R) = σ u := rfl

/-- The relation monomial `∏ⱼ αⱼ^{nⱼ} · q^m`. -/
def relMonomial (q : Rˣ) (α : ι → Rˣ) (n : ι → ℤ) (m : ℤ) : Rˣ :=
  (∏ j, α j ^ n j) * q ^ m

theorem isOfFinOrder_of_zpow {G : Type*} [Group G] {x : G} {n : ℤ}
    (h : IsOfFinOrder (x ^ n)) (hn : n ≠ 0) : IsOfFinOrder x := by
  rcases Int.natAbs_eq n with e | e
  · rw [e, zpow_natCast] at h
    exact h.of_pow (by omega)
  · rw [e, zpow_neg, zpow_natCast] at h
    exact h.of_inv.of_pow (by omega)

/-- The group identity behind the flip: `(aⁿ P qᵐ) · ((q a⁻¹)ⁿ P qᵐ)⁻¹ = (a² q⁻¹)ⁿ`. -/
theorem flip_quotient {G : Type*} [CommGroup G] (a P q : G) (n m : ℤ) :
    a ^ n * P * q ^ m * ((q * a⁻¹) ^ n * P * q ^ m)⁻¹ = (a ^ 2 * q⁻¹) ^ n := by
  rw [mul_inv_eq_iff_eq_mul, ← mul_assoc, ← mul_assoc, ← mul_zpow,
    show a ^ 2 * q⁻¹ * (q * a⁻¹) = a by group]

/-- Applying the `i`-th flip to a relation monomial and dividing gives `βᵢ^{nᵢ}`. -/
theorem relMonomial_div_flip {q : Rˣ} {α : ι → Rˣ} {i : ι} (F : SymplecticFlip q α i)
    (n : ι → ℤ) (m : ℤ) :
    relMonomial q α n m * (unitsMap F.σ (relMonomial q α n m))⁻¹ = beta q α i ^ n i := by
  have hq : unitsMap F.σ q = q := Units.ext F.map_q
  have hi : unitsMap F.σ (α i) = q * (α i)⁻¹ := Units.ext F.map_self
  have hj : ∀ j ∈ ({i}ᶜ : Finset ι), unitsMap F.σ (α j) ^ n j = α j ^ n j := by
    intro j hj
    rw [Finset.mem_compl, Finset.mem_singleton] at hj
    have : unitsMap F.σ (α j) = α j := Units.ext (F.map_other j hj)
    rw [this]
  unfold relMonomial beta
  simp only [map_mul, map_prod, map_zpow, hq]
  rw [Fintype.prod_eq_mul_prod_compl i (fun j => unitsMap F.σ (α j) ^ n j),
    Fintype.prod_eq_mul_prod_compl i (fun j => α j ^ n j), Finset.prod_congr rfl hj, hi]
  exact flip_quotient _ _ _ _ _

/-- **Flip lemma.** A root-of-unity relation `∏ αⱼ^{nⱼ} q^m` forces `βᵢ^{nᵢ}` to be a root of
unity, for every `i` whose flip exists. -/
theorem isOfFinOrder_beta_pow {q : Rˣ} {α : ι → Rˣ} {i : ι} (F : SymplecticFlip q α i)
    {n : ι → ℤ} {m : ℤ} (h : IsOfFinOrder (relMonomial q α n m)) :
    IsOfFinOrder (beta q α i ^ n i) := by
  rw [← relMonomial_div_flip F n m]
  exact h.mul ((unitsMap F.σ).isOfFinOrder h).inv

/-- If `nᵢ ≠ 0`, the relation forces `βᵢ` itself to be a root of unity. -/
theorem isOfFinOrder_beta_of_relation {q : Rˣ} {α : ι → Rˣ} {i : ι}
    (F : SymplecticFlip q α i) {n : ι → ℤ} {m : ℤ} (h : IsOfFinOrder (relMonomial q α n m))
    (hn : n i ≠ 0) : IsOfFinOrder (beta q α i) :=
  isOfFinOrder_of_zpow (isOfFinOrder_beta_pow F h) hn

omit [Fintype ι] [DecidableEq ι] in
/-- A permutation automorphism carries `β_j` to `β_{π j}`. -/
theorem unitsMap_beta {q : Rˣ} {α : ι → Rˣ} {π : Equiv.Perm ι} (P : RootPermutation q α π)
    (j : ι) : unitsMap P.σ (beta q α j) = beta q α (π j) := by
  have hq : unitsMap P.σ q = q := Units.ext P.map_q
  have hj : unitsMap P.σ (α j) = α (π j) := Units.ext (P.map_root j)
  simp only [beta, map_mul, map_pow, map_inv, hq, hj]

omit [Fintype ι] [DecidableEq ι] in
/-- Torsion of `β` is constant along a transitive permutation action. -/
theorem isOfFinOrder_beta_transport {q : Rˣ} {α : ι → Rˣ}
    (perm : ∀ i j : ι, ∃ π : Equiv.Perm ι, π i = j ∧ Nonempty (RootPermutation q α π))
    {i : ι} (h : IsOfFinOrder (beta q α i)) (j : ι) : IsOfFinOrder (beta q α j) := by
  obtain ⟨π, hπ, ⟨P⟩⟩ := perm i j
  rw [← hπ, ← unitsMap_beta P]
  exact (unitsMap P.σ).isOfFinOrder h

/-- **The algebraic core of Kowalski's theorem.** Suppose every sign change of `W(C_g)` and
a transitive set of pair permutations are realised by ring automorphisms of `R` (this is
the case when `R` is the splitting field of `L(T)` and its Galois group is all of
`W(C_g)`), and `q` is not a root of unity. Then either every `βᵢ` is a root of unity, or the
roots satisfy no multiplicative relation beyond `αᵢ · (q αᵢ⁻¹) = q`:
`∏ αⱼ^{nⱼ} q^m ∈ μ_∞(R)` only for `n = 0`, `m = 0`. -/
theorem weyl_dichotomy {q : Rˣ} {α : ι → Rˣ}
    (flips : ∀ i, Nonempty (SymplecticFlip q α i))
    (perm : ∀ i j : ι, ∃ π : Equiv.Perm ι, π i = j ∧ Nonempty (RootPermutation q α π))
    (hq : ¬ IsOfFinOrder q) :
    (∀ i, IsOfFinOrder (beta q α i)) ∨
      ∀ (n : ι → ℤ) (m : ℤ), IsOfFinOrder (relMonomial q α n m) → n = 0 ∧ m = 0 := by
  by_cases hβ : ∃ i, IsOfFinOrder (beta q α i)
  · obtain ⟨i, hi⟩ := hβ
    exact Or.inl (isOfFinOrder_beta_transport perm hi)
  · push_neg at hβ
    refine Or.inr (fun n m h => ?_)
    have hn : n = 0 := by
      funext i
      by_contra hni
      obtain ⟨F⟩ := flips i
      exact hβ i (isOfFinOrder_beta_of_relation F h hni)
    refine ⟨hn, ?_⟩
    subst hn
    simp only [relMonomial, Pi.zero_apply, zpow_zero, Finset.prod_const_one, one_mul] at h
    by_contra hm
    exact hq (isOfFinOrder_of_zpow h hm)

/-- The dichotomy is sharp: a root-of-unity `βᵢ` is itself the nontrivial relation
`αᵢ² q⁻¹ ∈ μ_∞`. -/
theorem relation_of_isOfFinOrder_beta (q : Rˣ) (α : ι → Rˣ) (i : ι) :
    relMonomial q α (Pi.single i 2) (-1) = beta q α i := by
  unfold relMonomial beta
  rw [Fintype.prod_eq_mul_prod_compl i]
  have : ∀ j ∈ ({i}ᶜ : Finset ι), α j ^ (Pi.single i (2 : ℤ) : ι → ℤ) j = 1 := by
    intro j hj
    rw [Finset.mem_compl, Finset.mem_singleton] at hj
    simp [hj]
  rw [Finset.prod_congr rfl this]
  simp [zpow_neg, zpow_one]
  rfl

omit [Fintype ι] [DecidableEq ι] in
theorem zpow_finset_sum {G : Type*} [CommGroup G] (a : G) (s : Finset ι) (f : ι → ℤ) :
    a ^ (∑ i ∈ s, f i) = ∏ i ∈ s, a ^ f i := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert j s hj ih => rw [Finset.sum_insert hj, Finset.prod_insert hj, zpow_add, ih]

omit [DecidableEq ι] in
/-- `∏ βⱼ^{nⱼ}` is the relation monomial with exponents `2n` on the roots and `-Σ nⱼ` on `q`. -/
theorem prod_beta_zpow (q : Rˣ) (α : ι → Rˣ) (n : ι → ℤ) :
    ∏ j, beta q α j ^ n j = relMonomial q α (fun j => 2 * n j) (-∑ j, n j) := by
  unfold relMonomial beta
  rw [zpow_neg, zpow_finset_sum, ← Finset.prod_inv_distrib, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl (fun j _ => ?_)
  rw [mul_zpow, inv_zpow, ← zpow_natCast, ← zpow_mul]
  rfl

/-- **Corollary (independence of the `βⱼ`).** Under the hypotheses of `weyl_dichotomy`, if
some `βᵢ` is not a root of unity, then `β₁, …, β_g` are multiplicatively independent modulo
roots of unity: `∏ βⱼ^{nⱼ} ∈ μ_∞(R)` only for `n = 0`. On the unit circle this is the
`ℚ`-linear independence of `1, θ₁/π, …, θ_g/π`. -/
theorem beta_independent {q : Rˣ} {α : ι → Rˣ}
    (flips : ∀ i, Nonempty (SymplecticFlip q α i))
    (perm : ∀ i j : ι, ∃ π : Equiv.Perm ι, π i = j ∧ Nonempty (RootPermutation q α π))
    (hq : ¬ IsOfFinOrder q) (hβ : ∃ i, ¬ IsOfFinOrder (beta q α i))
    (n : ι → ℤ) (h : IsOfFinOrder (∏ j, beta q α j ^ n j)) : n = 0 := by
  rcases weyl_dichotomy flips perm hq with hall | hrel
  · obtain ⟨i, hi⟩ := hβ
    exact absurd (hall i) hi
  · rw [prod_beta_zpow] at h
    have h2 := congrFun (hrel _ _ h).1
    funext j
    have := h2 j
    simp only [Pi.zero_apply] at this ⊢
    omega

end PartB

section PartC

/-! ### Part C: maps, families and the counting step

`isOfFinOrder_of_unitsMap` lets the dichotomy pass through an embedding of the root ring
(e.g. into `ℂ`). The family statements are the finite-level counting behind Kowalski's
theorem: at each stage, a member with a nontrivial relation either lacks full Weyl action
or is of supersingular type. The limit along the stages is the archimedean step, in
`QOU.Transcendental.Zeta.KowalskiFamilyLimit`. -/

/-- An injective ring hom reflects roots of unity among units. -/
theorem isOfFinOrder_of_unitsMap {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S)
    (hφ : Function.Injective φ) {x : Rˣ} (h : IsOfFinOrder (Units.map (φ : R →* S) x)) :
    IsOfFinOrder x := by
  obtain ⟨k, hk, hx⟩ := isOfFinOrder_iff_pow_eq_one.mp h
  refine isOfFinOrder_iff_pow_eq_one.mpr ⟨k, hk, Units.ext (hφ ?_)⟩
  have := congrArg (fun u : Sˣ => (u : S)) hx
  simpa [Units.val_pow_eq_pow_val, map_pow] using this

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

/-- Member `t` has full Weyl Galois action: every sign flip and every permutation of the
pairs is a ring automorphism of `R t`. This holds when the Galois group of the splitting
field of `L_t(T)` is all of `W(C_g)`. -/
def FullWeyl (t : F.Param) : Prop :=
  (∀ i, Nonempty (SymplecticFlip (F.q t) (F.α t) i)) ∧
    ∀ π : Equiv.Perm (Fin g), Nonempty (RootPermutation (F.q t) (F.α t) π)

/-- Full Weyl action makes the pair permutations transitive (use the transposition). -/
theorem FullWeyl.transitive {t : F.Param} (h : FullWeyl F t) (i j : Fin g) :
    ∃ π : Equiv.Perm (Fin g), π i = j ∧ Nonempty (RootPermutation (F.q t) (F.α t) π) :=
  ⟨Equiv.swap i j, Equiv.swap_apply_left i j, h.2 _⟩

/-- Member `t` is of supersingular type: every `βⱼ` is a root of unity. -/
def SupersingularType (t : F.Param) : Prop := ∀ i, IsOfFinOrder (beta (F.q t) (F.α t) i)

/-- Member `t` has a nontrivial relation among its `βⱼ` modulo roots of unity. -/
def HasRelation (t : F.Param) : Prop :=
  ∃ n : Fin g → ℤ, n ≠ 0 ∧ IsOfFinOrder (∏ j, beta (F.q t) (F.α t) j ^ n j)

/-- **The counting step, at each stage.** If no `q t` is a root of unity, the members of
`sample m` with a nontrivial relation number at most those without full Weyl action plus
those of supersingular type. -/
theorem card_hasRelation_le [DecidableEq F.Param] [DecidablePred (fun t => ¬ FullWeyl F t)]
    [DecidablePred (SupersingularType F)] [DecidablePred (HasRelation F)]
    (hq : ∀ t, ¬ IsOfFinOrder (F.q t)) (m : ℕ) :
    ((F.sample m).filter (HasRelation F)).card ≤
      ((F.sample m).filter (fun t => ¬ FullWeyl F t)).card +
        ((F.sample m).filter (SupersingularType F)).card := by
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
    exact hn (beta_independent hfull.1 (FullWeyl.transitive F hfull) (hq t) hns n hrel)
  exact (Finset.card_le_card hsub).trans (Finset.card_union_le _ _)

end PartC

section PartD

/-! ### Part D: for `g ≥ 2`, full Weyl action excludes the supersingular branch

Over a domain, a ring automorphism restricts to a group automorphism of the finite cyclic
group `μ_k(R)`, hence acts on it as a power map; so any two ring automorphisms commute on
roots of unity (`comm_on_isOfFinOrder`). Take the flip `F` at `i` and the transposition `P`
of the pairs `i, j` (`i ≠ j`, so `g ≥ 2`). In `W(C_g)` these do not commute, but if
`βᵢ = αᵢ² q⁻¹` is a root of unity they must commute on the roots of unity
`γ = αⱼ² q⁻¹ = P βᵢ` and `ρ = αⱼ αᵢ⁻¹`. Evaluating both orders gives
`(αᵢ² q⁻¹)² = 1` and `(αᵢ αⱼ q⁻¹)² = 1`, so `q αᵢ⁻¹ = ± αᵢ` and `αⱼ = ± q αᵢ⁻¹`: two of the
four roots `αᵢ, q αᵢ⁻¹, αⱼ, q αⱼ⁻¹` coincide (`false_of_flip_swap`).

This is the Galois-theoretic fact behind Kowalski (2008, §2): if every `βᵢ` is a root of
unity, the roots lie in `ℚ(√q, ζ_N)`, an abelian extension, while `W(C_g)` is not abelian for
`g ≥ 2`. Here it is proved for a single `βᵢ` and a single non-commuting pair, with no field
and no Galois theory. For `g = 1` there is no such pair, and `T² + q` (with `β = -1`) shows the
supersingular branch really occurs. -/

variable {R : Type*} [CommRing R] [IsDomain R]

/-- Identities in a commutative group, checked additively by `abel`. -/
local macro "comm_group_eq" : tactic =>
  `(tactic| (apply Additive.ofMul.injective; simp only [ofMul_mul, ofMul_inv, ofMul_pow, ofMul_zpow, ofMul_one, ofMul_div]; abel))

/-- Two ring automorphisms of a domain commute on every root of unity. -/
theorem comm_on_isOfFinOrder (σ τ : R ≃+* R) {ζ : Rˣ} (hζ : IsOfFinOrder ζ) :
    σ (τ ζ) = τ (σ ζ) := by
  set k := orderOf ζ
  haveI : NeZero k := ⟨hζ.orderOf_pos.ne'⟩
  let z : rootsOfUnity k R := ⟨ζ, (mem_rootsOfUnity k ζ).2 (pow_orderOf_eq_one ζ)⟩
  have key : ∀ (f : R ≃+* R) (m : ℤ), (∀ x, restrictRootsOfUnity f k x = x ^ m) →
      ∀ x : rootsOfUnity k R, f ((x : Rˣ) : R) = (((x ^ m : rootsOfUnity k R) : Rˣ) : R) := by
    intro f m h x
    rw [← h]
    rfl
  obtain ⟨a, ha⟩ := (restrictRootsOfUnity σ k).map_cyclic
  obtain ⟨b, hb⟩ := (restrictRootsOfUnity τ k).map_cyclic
  have hz : ((z : Rˣ) : R) = ζ := rfl
  rw [← hz, key τ b hb, key σ a ha, key σ a ha, key τ b hb, ← zpow_mul, ← zpow_mul, mul_comm]

/-- Two roots of unity: in a domain, a unit whose square is `1` is `±1`. -/
theorem units_sq_eq_one {x : Rˣ} (h : x ^ 2 = 1) : x = 1 ∨ x = -1 := by
  have h' : (x : R) * x = 1 := by
    have := congrArg (fun u : Rˣ => (u : R)) h
    simpa [sq] using this
  rcases mul_self_eq_one_iff.mp h' with h1 | h1
  · exact Or.inl (Units.ext (by simpa using h1))
  · exact Or.inr (Units.ext (by simpa using h1))

/-- **The non-commuting pair.** In a domain, let `F` be the flip of the pair `(a, q a⁻¹)`
fixing `b`, and `P` the swap `a ↔ b`, both fixing `q`. If `a² q⁻¹` is a root of unity, two of
the roots `a, q a⁻¹, b` coincide. -/
theorem false_of_flip_swap {q a b : Rˣ} (F P : R ≃+* R)
    (hFq : F q = q) (hFa : F a = ((q * a⁻¹ : Rˣ) : R)) (hFb : F b = b)
    (hPq : P q = q) (hPa : P a = b) (hPb : P b = a)
    (hβ : IsOfFinOrder (a ^ 2 * q⁻¹))
    (hab : a ≠ b) (hbq : b ≠ q * a⁻¹) (haq : a ≠ q * a⁻¹) : False := by
  let uF := Units.map (F : R →* R)
  let uP := Units.map (P : R →* R)
  have uFq : uF q = q := Units.ext hFq
  have uFa : uF a = q * a⁻¹ := Units.ext hFa
  have uFb : uF b = b := Units.ext hFb
  have uPq : uP q = q := Units.ext hPq
  have uPa : uP a = b := Units.ext hPa
  have uPb : uP b = a := Units.ext hPb
  have comm : ∀ z : Rˣ, IsOfFinOrder z → uF (uP z) = uP (uF z) := fun z hz =>
    Units.ext (comm_on_isOfFinOrder F P hz)
  -- `γ = b² q⁻¹ = P(a² q⁻¹)` and `ρ = b a⁻¹` are roots of unity.
  have hγ : IsOfFinOrder (b ^ 2 * q⁻¹) := by
    have : uP (a ^ 2 * q⁻¹) = b ^ 2 * q⁻¹ := by simp [map_mul, map_pow, map_inv, uPa, uPq]
    rw [← this]
    exact uP.isOfFinOrder hβ
  have hρ : IsOfFinOrder (b * a⁻¹) := by
    have h2 : (b * a⁻¹) ^ 2 = (b ^ 2 * q⁻¹) * (a ^ 2 * q⁻¹)⁻¹ := by comm_group_eq
    have : IsOfFinOrder ((b * a⁻¹) ^ 2) := by rw [h2]; exact hγ.mul hβ.inv
    exact this.of_pow (by norm_num)
  -- Commuting on `γ`: `(a² q⁻¹)² = 1`.
  have e1 := comm _ hγ
  have l1 : uF (uP (b ^ 2 * q⁻¹)) = q * (a ^ 2)⁻¹ := by
    simp only [map_mul, map_pow, map_inv, uPb, uPq, uFa, uFq]; comm_group_eq
  have r1 : uP (uF (b ^ 2 * q⁻¹)) = a ^ 2 * q⁻¹ := by
    simp only [map_mul, map_pow, map_inv, uFb, uFq, uPb, uPq]
  have s1 : (a ^ 2 * q⁻¹) ^ 2 = 1 := by
    have : (a ^ 2 * q⁻¹) ^ 2 = (a ^ 2 * q⁻¹) * (q * (a ^ 2)⁻¹)⁻¹ := by comm_group_eq
    rw [this, ← l1, e1, r1, mul_inv_cancel]
  -- Commuting on `ρ`: `(a b q⁻¹)² = 1`.
  have e2 := comm _ hρ
  have l2 : uF (uP (b * a⁻¹)) = q * a⁻¹ * b⁻¹ := by
    simp only [map_mul, map_inv, uPa, uPb, uFa, uFb]
  have r2 : uP (uF (b * a⁻¹)) = a * b * q⁻¹ := by
    simp only [map_mul, map_inv, uFa, uFb, uPa, uPb, uPq]; comm_group_eq
  have s2 : (a * b * q⁻¹) ^ 2 = 1 := by
    have : (a * b * q⁻¹) ^ 2 = (a * b * q⁻¹) * (q * a⁻¹ * b⁻¹)⁻¹ := by comm_group_eq
    rw [this, ← r2, ← e2, l2, mul_inv_cancel]
  rcases units_sq_eq_one s1 with h1 | h1
  · apply haq
    have : q * a⁻¹ = (a ^ 2 * q⁻¹)⁻¹ * a := by comm_group_eq
    rw [this, h1, inv_one, one_mul]
  · rcases units_sq_eq_one s2 with h3 | h3
    · apply hbq
      have : b = (a * b * q⁻¹) * (q * a⁻¹) := by comm_group_eq
      rw [this, h3, one_mul]
    · apply hab
      have : b = (a * b * q⁻¹) * (a ^ 2 * q⁻¹)⁻¹ * a := by comm_group_eq
      rw [this, h3, h1, inv_neg, inv_one, neg_mul_neg, mul_one, one_mul]

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The `2g` roots `αᵢ, q αᵢ⁻¹` are pairwise distinct (the `L`-polynomial is separable). -/
def RootsDistinct (q : Rˣ) (α : ι → Rˣ) : Prop :=
  Function.Injective α ∧ ∀ i j, α i ≠ q * (α j)⁻¹

omit [Fintype ι] in
/-- **No supersingular branch for `g ≥ 2`.** If the roots are distinct, the flip at `i` and the
transposition of the pairs `i ≠ j` are ring automorphisms of a domain, then `βᵢ` is not a
root of unity. -/
theorem not_isOfFinOrder_beta {q : Rˣ} {α : ι → Rˣ} (hd : RootsDistinct q α) {i j : ι}
    (hij : i ≠ j) (Fl : SymplecticFlip q α i) (P : RootPermutation q α (Equiv.swap i j)) :
    ¬ IsOfFinOrder (beta q α i) := fun hβ =>
  false_of_flip_swap (a := α i) (b := α j) Fl.σ P.σ Fl.map_q Fl.map_self
    (Fl.map_other j (Ne.symm hij)) P.map_q
    (by rw [P.map_root, Equiv.swap_apply_left]) (by rw [P.map_root, Equiv.swap_apply_right])
    hβ (fun h => hij (hd.1 h)) (hd.2 j i) (hd.2 i i)

end PartD

section PartE

variable {g : ℕ} (F : FrobeniusFamily g)

/-- For `g ≥ 2`, a member with full Weyl action and distinct roots in a domain is not of
supersingular type. -/
theorem not_supersingularType {t : F.Param} [IsDomain (F.R t)] (hg : 2 ≤ g)
    (hd : RootsDistinct (F.q t) (F.α t)) (h : FullWeyl F t) : ¬ SupersingularType F t := by
  intro hss
  let i : Fin g := ⟨0, by omega⟩
  let j : Fin g := ⟨1, by omega⟩
  have hij : i ≠ j := by simp [i, j, Fin.ext_iff]
  obtain ⟨Fl⟩ := h.1 i
  obtain ⟨P⟩ := h.2 (Equiv.swap i j)
  exact not_isOfFinOrder_beta hd hij Fl P (hss i)

/-- **The counting step for `g ≥ 2`, with no supersingular term.** If every member's root
ring is a domain, its roots are distinct and no `q t` is a root of unity, the members of
`sample m` with a nontrivial relation number at most those without full Weyl action. -/
theorem card_hasRelation_le_of_two_le [DecidablePred (fun t => ¬ FullWeyl F t)]
    [DecidablePred (HasRelation F)] (hg : 2 ≤ g) (hdom : ∀ t, IsDomain (F.R t))
    (hd : ∀ t, RootsDistinct (F.q t) (F.α t)) (hq : ∀ t, ¬ IsOfFinOrder (F.q t)) (m : ℕ) :
    ((F.sample m).filter (HasRelation F)).card ≤
      ((F.sample m).filter (fun t => ¬ FullWeyl F t)).card := by
  apply Finset.card_le_card
  intro t ht
  rw [Finset.mem_filter] at ht ⊢
  refine ⟨ht.1, fun hfull => ?_⟩
  haveI := hdom t
  obtain ⟨n, hn, hrel⟩ := ht.2
  have hns : ∃ i, ¬ IsOfFinOrder (beta (F.q t) (F.α t) i) := by
    by_contra hcon
    push_neg at hcon
    exact not_supersingularType F hg (hd t) hfull hcon
  exact hn (beta_independent hfull.1 (FullWeyl.transitive F hfull) (hq t) hns n hrel)

end PartE

end QOU.Core.KowalskiWeylIndependence
