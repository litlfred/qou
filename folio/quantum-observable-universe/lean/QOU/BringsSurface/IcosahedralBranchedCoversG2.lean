import QOU.BringsSurface.EquivariantSurfaceAndBranchedPullback
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `QOU.BringsSurface.IcosahedralBranchedCoversG2` — Icosahedral `S²` Base Map and Classical `A₅`-Equivariant Branched Covers (`d = 2, g = 5` vs `d = 3, g = 4` Bring)

Refs: `qou-khmu` (GAP G2 — stays open per AGENTS.md §13a on the degree-selection principle;
parent `qou-6qbv`, sibling `qou-w8es`).

## Mathematical Context & Anti-Fit Honesty (`NO FITTING`, §13a)

In `conj:klein-bring-icosahedral-bridge`, the icosahedral group `A₅` acts faithfully on the
categorical base `ℙ(V) ≅ S²` with orbifold quotient `S²(2, 3, 5)` (`12` vertices of stabiliser
order `5`, `30` edge midpoints of order `2`, `20` face centres of order `3`). Lifting the `A₅`
action from `ℙ(V)` to a base curve `M₀` is equivalent to constructing a connected `A₅`-equivariant
branched cover `M₀ → S²` ramified over `A₅`-orbits.

Over the minimal `12`-element orbit (the `12` icosahedral vertices), `qou-khmu` identifies the two
classical low-degree `A₅`-equivariant branched covers:

1. **Base Icosahedron (`d = 1`, `icosahedron_surface` on `60` darts `IcoGroup := A₅`):**
   `(V, E, F) = (12, 30, 20)`, `χ = 2`, `g = 0` (`S²`), connected, carrying a faithful dart-free
   orientation-preserving left `A₅`-action with `1` vertex orbit (`|V| = 12`), `1` edge orbit
   (`|E| = 30`), and `1` face orbit (`|F| = 20`).

2. **Degree-2 Cover over the `12`-Orbit (`d = 2`, `deg2_icosahedral_surface` on `120` darts,
   combinatorial model of Wiman/Klein's hyperelliptic curve `y² = f₁₂(x₀, x₁)` in `ℙ(1, 1, 6)`):**
   `(V, E, F) = (12, 60, 40)`, `χ = -8`, **`g = 5`**, connected, branched of order `2` at all `12`
   icosahedral vertices with trivial face sheet-monodromy (`1`).
   * **Scope-(a) Negative Theorem (`scope_a_minimal_degree_gives_five_not_four`):** Minimal
     nontrivial covering degree (`d = 2`) over the `12`-vertex icosahedral orbit yields genus `5`
     (`χ = -8`), **not** Bring's genus `4` (`χ = -6`), and admits **no** cellular `S₅` extension
     (`s5_genus_ne_five`).

3. **Degree-3 Great-Dodecahedron `{5, 5/2}` Cover over the `12`-Orbit (`d = 3`,
   `deg3_icosahedral_surface` on `180` darts, Coxeter's density-3 radial projection = Bring):**
   `(V, E, F) = (24, 90, 60)` (`12` unramified valency-`5` sheets + `12` transposition-ramified
   valency-`10` sheets of partition `(2, 1)` over the `12` icosahedral vertices; unramified on
   all `90` edges and all `60` triangular faces), **`χ = -6`**, **`g = 4`**, connected, with
   `A₅`-orbifold signature `(0; 2, 5, 5)`.

4. **G3 Window `{4, 5}` Dichotomy (`icosahedral_12orbit_g3_window_dichotomy`):**
   Both covers pass through `barycentric_surface` to satisfy `chi_le_neg_six_of_A5_map`. Within
   the G3 `H¹ = 2W` window `{4, 5}`, minimal degree (`2 < 3`) selects `g = 5`, whereas least
   hyperbolic magnitude (`|χ| = 6 < 8`) and `S₅`-extendability (`RH 120 4 0 [60, 90, 96]`) both
   uniquely select `d = 3` (`g = 4`). Deriving *why* QOU selects `d = 3` (or supplies the
   extremal/`S₅` principle on `M₀`) remains open in `qou-khmu`.

Ref: [klein1888] Klein, *Lectures on the Icosahedron*, 1888;
[farkas-kra1992] Farkas–Kra, *Riemann Surfaces*, 2nd ed., §V.1;
[edge1978] Edge, *Bring's curve*, J. London Math. Soc. 1978.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.BringsSurface.IcosahedralBranchedCoversG2

open MulAction Equiv Relation
open CombinatorialMapQuotient
open CombinatorialMapEuler
open MapGenusNonneg
open QOU.BringsSurface.IrreducibleH1ForcesGenusFour
open QOU.BringsSurface.A5LeastHyperbolicChi
open QOU.BringsSurface.BringMapChain (numCycles_mulRight)
open QOU.BringsSurface.EquivariantSurfaceAndBranchedPullback

/-! ## 1. Cycle-Counting Helper for Unramified Triangular Faces and Group `A₅` Generators -/

/-- The alternating group `A₅` (`60` elements), serving both as the icosahedral rotation group and
as the `60`-dart carrier of the oriented icosahedron on `S²`. -/
abbrev IcoGroup := alternatingGroup (Fin 5)

local instance : Fact (Nat.Prime 3) := ⟨by decide⟩

/-- Any fixed-point-free permutation `φ` satisfying `φ ^ 3 = 1` decomposes into `3`-cycles, so
`|X| = 3 · c(φ)`. -/
theorem three_mul_numCycles_of_order_three {X : Type*} [Fintype X] [DecidableEq X]
    (φ : Perm X) (h3 : φ ^ 3 = 1) (hfix : ∀ x, φ x ≠ x) :
    Fintype.card X = 3 * numCycles φ := by
  have hfp : Fintype.card (Function.fixedPoints φ) = 0 := by
    rw [Fintype.card_eq_zero_iff]
    exact ⟨fun ⟨x, hx⟩ => hfix x hx⟩
  have hc3 : ∀ n ∈ φ.cycleType, n = 3 := by
    intro n hn
    have hd : n ∣ orderOf φ := Perm.dvd_of_mem_cycleType hn
    have ho : orderOf φ ∣ 3 := orderOf_dvd_of_pow_eq_one h3
    have hle := Nat.le_of_dvd (by norm_num) (hd.trans ho)
    have hge := Perm.two_le_of_mem_cycleType hn
    have hndvd : ¬ (2 ∣ 3) := by decide
    rcases (show n = 2 ∨ n = 3 by omega) with rfl | rfl
    · exact absurd (hd.trans ho) hndvd
    · rfl
  have hsum : φ.cycleType.sum = 3 * φ.cycleType.card := by
    rw [Multiset.eq_replicate_of_mem hc3, Multiset.sum_replicate, Multiset.card_replicate,
      smul_eq_mul, mul_comm]
  have hcard := Perm.card_fixedPoints φ
  rw [hfp] at hcard
  have hle : φ.cycleType.sum ≤ Fintype.card X := by
    rw [Perm.sum_cycleType]
    exact Finset.card_le_univ _
  rw [card_cycles, hfp]
  omega

/-- General coset-index formula `(zpowers g).index = |G| / orderOf g` for any finite group `G`. -/
theorem index_zpowers_eq_card_div {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (g : G) {m : ℕ} (hm : orderOf g = m) (hpos : 0 < m) :
    (Subgroup.zpowers g).index = Fintype.card G / m := by
  have h := (Subgroup.zpowers g).index_mul_card
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, Fintype.card_zpowers, hm] at h
  rw [← h, Nat.mul_div_cancel _ hpos]

/-- Positive powers of `σ` stay in `<σ, α>`-orbits. -/
theorem orbit_pow_sigma {X : Type*} {σ α : Perm X} (x : X) (n : ℕ) :
    orbitSetoid σ α x ((σ ^ n) x) := by
  induction n with
  | zero => exact EqvGen.refl _
  | succ n ih =>
    rw [pow_succ', Perm.mul_apply]
    exact EqvGen.trans _ _ _ ih (EqvGen.rel _ _ (Or.inl rfl))

/-- Icosahedral vertex `5`-cycle `(0 1 2 3 4) ∈ A₅`. -/
def ico_s5 : IcoGroup :=
  ⟨swap 0 1 * swap 1 2 * swap 2 3 * swap 3 4, Perm.mem_alternatingGroup.2 (by decide)⟩

/-- Icosahedral edge-reversal double transposition `(0 1)(2 3) ∈ A₅`. -/
def ico_a2 : IcoGroup :=
  ⟨swap 0 1 * swap 2 3, Perm.mem_alternatingGroup.2 (by decide)⟩

theorem card_ico_group : Fintype.card IcoGroup = 60 := by decide

theorem orderOf_ico_s5 : orderOf ico_s5 = 5 :=
  orderOf_eq_prime (Subtype.ext (by decide))
    (fun h => absurd (congrArg Subtype.val h) (by decide))

theorem orderOf_ico_a2 : orderOf ico_a2 = 2 :=
  orderOf_eq_prime (Subtype.ext (by decide))
    (fun h => absurd (congrArg Subtype.val h) (by decide))

/-- The face product `ico_a2 * ico_s5` is the `3`-cycle `(1 3 4) ∈ A₅` of order `3`. -/
theorem orderOf_ico_f3 : orderOf (ico_a2 * ico_s5) = 3 :=
  orderOf_eq_prime (Subtype.ext (by decide))
    (fun h => absurd (congrArg Subtype.val h) (by decide))

theorem ico_a2_mul_self : ico_a2 * ico_a2 = 1 := Subtype.ext (by decide)

theorem ico_f3_cubed : (ico_a2 * ico_s5) ^ 3 = 1 := Subtype.ext (by decide)

/-- `ico_s5` (order `5`) and `ico_a2` (order `2`, product `ico_a2 * ico_s5` of order `3`) generate
all of `A₅`: their closure `H` has order divisible by `lcm(2, 3, 5) = 30`, and an index-`2`
subgroup is normal so simplicity of `A₅` (`alternatingGroup.isSimpleGroup_five`) forces `H = ⊤`. -/
theorem closure_ico_s5_a2 :
    Subgroup.closure ({ico_s5, ico_a2} : Set IcoGroup) = ⊤ := by
  set H := Subgroup.closure ({ico_s5, ico_a2} : Set IcoGroup)
  have hs5 : ico_s5 ∈ H := Subgroup.subset_closure (by simp)
  have ha2 : ico_a2 ∈ H := Subgroup.subset_closure (by simp)
  have hf3 : ico_a2 * ico_s5 ∈ H := H.mul_mem ha2 hs5
  have hdvd : ∀ (g : IcoGroup), g ∈ H → orderOf g ∣ Nat.card H := by
    intro g hg
    have hsub : Subgroup.zpowers g ≤ H := Subgroup.zpowers_le.2 hg
    have hd := Subgroup.card_dvd_of_le hsub
    rwa [Nat.card_eq_fintype_card, Fintype.card_zpowers] at hd
  have hd5 := hdvd ico_s5 hs5; rw [orderOf_ico_s5] at hd5
  have hd2 := hdvd ico_a2 ha2; rw [orderOf_ico_a2] at hd2
  have hd3 := hdvd (ico_a2 * ico_s5) hf3; rw [orderOf_ico_f3] at hd3
  have hmul : H.index * Nat.card H = 60 := by
    rw [H.index_mul_card, Nat.card_eq_fintype_card, card_ico_group]
  have hc_pos : 0 < Nat.card H := Nat.card_pos
  have hc_le : Nat.card H ≤ 60 := Nat.le_of_dvd (by norm_num) ⟨H.index, by linarith⟩
  obtain ⟨k5, hk5⟩ := hd5
  have hk5_le : k5 ≤ 12 := by omega
  have hc_cases : Nat.card H = 30 ∨ Nat.card H = 60 := by
    rw [hk5] at hd2 hd3 hmul hc_pos
    interval_cases k5 <;> omega
  rcases hc_cases with hc30 | hc60
  · have hind2 : H.index = 2 := by rw [hc30] at hmul; omega
    have hnorm : H.Normal :=
      ⟨fun x hx g => by
        by_cases hg : g ∈ H
        · exact H.mul_mem (H.mul_mem hg hx) (H.inv_mem hg)
        · rw [H.mul_mem_iff_of_index_two hind2, H.mul_mem_iff_of_index_two hind2, H.inv_mem_iff]
          exact ⟨fun hgx => absurd (hgx.2 hx) hg, fun hgi => absurd hgi hg⟩⟩
    rcases (haveI := hnorm; IsSimpleGroup.eq_bot_or_eq_top_of_normal H) with hbot | htop
    · exfalso
      rw [hbot] at hs5
      exact absurd (congrArg Subtype.val (Subgroup.mem_bot.1 hs5)) (by decide)
    · exact htop
  · have hind1 : H.index = 1 := by rw [hc60] at hmul; omega
    exact Subgroup.index_eq_one.1 hind1

/-! ## 2. The Oriented Icosahedron `S²` Base Surface (`60` Darts, `(V, E, F) = (12, 30, 20)`, `g = 0`) -/

/-- Vertex rotation `(· * ico_s5)` of the icosahedral map on `IcoGroup`. -/
def ico_sigma : Perm IcoGroup := Equiv.mulRight ico_s5

/-- Edge involution `(· * ico_a2)` of the icosahedral map on `IcoGroup`. -/
def ico_alpha : Perm IcoGroup := Equiv.mulRight ico_a2

theorem ico_is_map : ico_alpha * ico_alpha = 1 ∧ ∀ x : IcoGroup, ico_alpha x ≠ x := by
  refine ⟨?_, ?_⟩
  · rw [ico_alpha, ← mulRight_mul, ico_a2_mul_self]; rfl
  · intro x h
    have hx : x * ico_a2 = x * 1 := by rw [mul_one]; exact h
    exact absurd (congrArg Subtype.val (mul_left_cancel hx)) (by decide)

theorem ico_rel_mul_left (g : IcoGroup) {u v : IcoGroup}
    (h : orbitSetoid ico_sigma ico_alpha u v) :
    orbitSetoid ico_sigma ico_alpha (g * u) (g * v) := by
  induction h with
  | rel a b hab =>
    refine EqvGen.rel _ _ ?_
    rcases hab with rfl | rfl
    · left; simp [ico_sigma, mul_assoc]
    · right; simp [ico_alpha, mul_assoc]
  | refl _ => exact EqvGen.refl _
  | symm _ _ _ ih => exact EqvGen.symm _ _ ih
  | trans _ _ _ _ _ ih1 ih2 => exact EqvGen.trans _ _ _ ih1 ih2

theorem ico_rel_one (x : IcoGroup) : orbitSetoid ico_sigma ico_alpha 1 x := by
  have hx : x ∈ Subgroup.closure ({ico_s5, ico_a2} : Set IcoGroup) := by
    rw [closure_ico_s5_a2]; trivial
  induction hx using Subgroup.closure_induction with
  | mem y hy =>
    refine EqvGen.rel _ _ ?_
    rcases hy with rfl | rfl
    · left; simp [ico_sigma]
    · right; simp [ico_alpha]
  | one => exact EqvGen.refl _
  | mul y z _ _ hy hz =>
    have hz' := ico_rel_mul_left y hz
    rw [mul_one] at hz'
    exact EqvGen.trans _ _ _ hy hz'
  | inv y _ hy =>
    have hy' := ico_rel_mul_left y⁻¹ hy
    rw [mul_one, inv_mul_cancel] at hy'
    exact EqvGen.symm _ _ hy'

theorem ico_connected : orbits ico_sigma ico_alpha = 1 := by
  rw [orbits, Nat.card_eq_one_iff_unique]
  refine ⟨⟨fun a b => ?_⟩, ⟨Quotient.mk _ 1⟩⟩
  induction a using Quotient.inductionOn with
  | h x =>
  induction b using Quotient.inductionOn with
  | h y =>
    exact Quotient.sound (EqvGen.trans _ _ _ (EqvGen.symm _ _ (ico_rel_one x)) (ico_rel_one y))

/-- **The Oriented Icosahedron on `S²` (`60` darts, `(V, E, F) = (12, 30, 20)`, `χ = 2`, `g = 0`).** -/
def icosahedron_surface : OrientableCombinatorialSurface IcoGroup where
  nonempty_dart := ⟨1⟩
  sigma := ico_sigma
  alpha := ico_alpha
  alpha_involution := ico_is_map.1
  alpha_fixedPointFree := ico_is_map.2
  connected := ico_connected

theorem icosahedron_counts_and_genus :
    icosahedron_surface.num_vertices = 12 ∧
    icosahedron_surface.num_edges = 30 ∧
    icosahedron_surface.num_faces = 20 ∧
    icosahedron_surface.euler_char = 2 ∧
    icosahedron_surface.genus = 0 := by
  have hV : icosahedron_surface.num_vertices = 12 := by
    show numCycles ico_sigma = 12
    rw [ico_sigma, numCycles_mulRight, index_zpowers_eq_card_div ico_s5 orderOf_ico_s5 (by norm_num),
      card_ico_group]
  have hE : icosahedron_surface.num_edges = 30 := by
    have h2 := icosahedron_surface.card_darts_eq_two_mul_edges
    rw [card_ico_group] at h2
    omega
  have hF : icosahedron_surface.num_faces = 20 := by
    show numCycles (ico_sigma * ico_alpha) = 20
    have hmul : ico_sigma * ico_alpha = Equiv.mulRight (ico_a2 * ico_s5) := by
      rw [ico_sigma, ico_alpha, mulRight_mul]
    rw [hmul, numCycles_mulRight,
      index_zpowers_eq_card_div (ico_a2 * ico_s5) orderOf_ico_f3 (by norm_num), card_ico_group]
  have hχ : icosahedron_surface.euler_char = 2 := by
    unfold OrientableCombinatorialSurface.euler_char
    rw [hV, hE, hF]; norm_num
  refine ⟨hV, hE, hF, hχ, ?_⟩
  exact (icosahedron_surface.genus_unique (by rw [hχ]; norm_num)).symm

/-- Left `A₅`-action on `icosahedron_surface` is equivariant and dart-free. -/
theorem icosahedron_A5_equivariant_and_free :
    Equivariant icosahedron_surface.sigma IcoGroup ∧
    Equivariant icosahedron_surface.alpha IcoGroup ∧
    (∀ g x : IcoGroup, g • x = x → g = 1) := by
  refine ⟨fun g x => ?_, fun g x => ?_, fun g x hx => ?_⟩
  · simp [icosahedron_surface, ico_sigma, smul_eq_mul, mul_assoc]
  · simp [icosahedron_surface, ico_alpha, smul_eq_mul, mul_assoc]
  · rw [smul_eq_mul] at hx
    have := congrArg (· * x⁻¹) hx
    simpa using this

/-- `A₅` acts transitively on the `12` vertices, `30` edges, and `20` faces of `icosahedron_surface`
(`1` orbit each, realizing `S² / A₅ = S²(2, 3, 5)`). -/
theorem icosahedron_single_cell_orbits :
    (letI := cycleAction icosahedron_A5_equivariant_and_free.1
     Nat.card (orbitRel.Quotient IcoGroup (Cycles icosahedron_surface.sigma)) = 1) ∧
    (letI := cycleAction icosahedron_A5_equivariant_and_free.2.1
     Nat.card (orbitRel.Quotient IcoGroup (Cycles icosahedron_surface.alpha)) = 1) ∧
    (letI := cycleAction
      (icosahedron_A5_equivariant_and_free.1.mul icosahedron_A5_equivariant_and_free.2.1)
     Nat.card (orbitRel.Quotient IcoGroup
       (Cycles (icosahedron_surface.sigma * icosahedron_surface.alpha))) = 1) := by
  have hQ : Unique (orbitRel.Quotient IcoGroup IcoGroup) :=
    { default := Quotient.mk'' 1
      uniq := fun q => by
        induction q using Quotient.inductionOn' with
        | h x => exact Quotient.sound ⟨x, by simp [smul_eq_mul]⟩ }
  have h1 : ∀ (π : Perm (orbitRel.Quotient IcoGroup IcoGroup)), Nat.card (Cycles π) = 1 := by
    intro π
    rw [Nat.card_eq_one_iff_unique]
    exact ⟨⟨fun a b => Quotient.inductionOn₂' a b fun x y => by
      rw [hQ.eq_default x, hQ.eq_default y]⟩, ⟨Quotient.mk'' default⟩⟩
  refine ⟨?_, ?_, ?_⟩
  · rw [card_cycleOrbits_eq]; exact h1 _
  · rw [card_cycleOrbits_eq]; exact h1 _
  · rw [card_cycleOrbits_eq]; exact h1 _

/-! ## 3. Degree-2 `A₅`-Equivariant Branched Cover (`120` Darts, `g = 5` — Scope-(a) Negative) -/

/-- Darts of the `2`-sheeted icosahedral cover: the direct-product group `IcoGroup × Perm (Fin 2)`
(`120` darts). -/
abbrev Deg2Dart := IcoGroup × Perm (Fin 2)

/-- Non-trivial sheet swap `(0 1) ∈ Perm (Fin 2)`. -/
def sheet_swap2 : Perm (Fin 2) := swap 0 1

/-- Vertex generator `(ico_s5, sheet_swap2)` of order `lcm(5, 2) = 10` (order-`2` ramification at
all `12` icosahedral vertices). -/
def deg2_s : Deg2Dart := (ico_s5, sheet_swap2)

/-- Edge generator `(ico_a2, sheet_swap2)` of order `2` (unramified `2`-to-`1` on all `30` edges). -/
def deg2_a : Deg2Dart := (ico_a2, sheet_swap2)

theorem card_deg2_dart : Fintype.card Deg2Dart = 120 := by
  simp only [Deg2Dart, Fintype.card_prod, card_ico_group, Fintype.card_perm, Fintype.card_fin]
  decide

theorem prod_pow {A B : Type*} [Monoid A] [Monoid B] (a : A) (b : B) (n : ℕ) :
    ((a, b) : A × B) ^ n = (a ^ n, b ^ n) := by
  induction n with
  | zero => rfl
  | succ k ih => rw [pow_succ, pow_succ, pow_succ, ih]; rfl

theorem ico_s5_pow_five : ico_s5 ^ 5 = 1 := by
  have h := pow_orderOf_eq_one ico_s5
  rwa [orderOf_ico_s5] at h

theorem deg2_s_pow_five : deg2_s ^ 5 = ((1 : IcoGroup), sheet_swap2) := by
  change (ico_s5, sheet_swap2) ^ 5 = ((1 : IcoGroup), sheet_swap2)
  rw [prod_pow, ico_s5_pow_five]
  exact Prod.ext rfl (by decide)

theorem orderOf_deg2_s : orderOf deg2_s = 10 := by
  have h10 : deg2_s ^ 10 = 1 := by
    have hmul : (10 : ℕ) = 5 * 2 := rfl
    rw [hmul, pow_mul, deg2_s_pow_five, prod_pow, one_pow]
    exact Prod.ext rfl (by decide)
  refine orderOf_eq_of_pow_and_pow_div_prime (by norm_num) h10 ?_
  intro p hp hdvd
  have hle : p ≤ 10 := Nat.le_of_dvd (by norm_num) hdvd
  have hp_cases : p = 2 ∨ p = 5 := by
    interval_cases p <;>
      first
      | exact Or.inl rfl
      | exact Or.inr rfl
      | exact absurd hdvd (by decide)
      | exact absurd hp (by decide)
  rcases hp_cases with rfl | rfl
  · intro h5
    rw [deg2_s_pow_five] at h5
    exact absurd (congrArg Prod.snd h5) (by decide)
  · intro h2
    have hsq : ico_s5 ^ 2 = 1 := by
      have hp2 : deg2_s ^ 2 = (ico_s5 ^ 2, sheet_swap2 ^ 2) := prod_pow ico_s5 sheet_swap2 2
      rw [hp2] at h2
      exact congrArg Prod.fst h2
    exact absurd (congrArg Subtype.val hsq) (by simp only [Subgroup.coe_pow]; decide)

theorem deg2_a_mul_self : deg2_a * deg2_a = 1 :=
  Prod.ext ico_a2_mul_self (by decide)

/-- Face generator `deg2_a * deg2_s = (ico_a2 * ico_s5, 1)`: trivial sheet monodromy `1` around
every icosahedral face, order `3`. -/
theorem deg2_face_sheet_trivial : (deg2_a * deg2_s).2 = 1 := by decide

theorem orderOf_deg2_face : orderOf (deg2_a * deg2_s) = 3 := by
  have h3 : (deg2_a * deg2_s) ^ 3 = 1 := by
    have hp : deg2_a * deg2_s = (ico_a2 * ico_s5, sheet_swap2 * sheet_swap2) := rfl
    rw [hp, prod_pow, ico_f3_cubed]
    exact Prod.ext rfl (by decide)
  refine orderOf_eq_prime h3 (fun h => ?_)
  have h1 : ico_a2 * ico_s5 = 1 := congrArg Prod.fst h
  exact absurd (congrArg Subtype.val h1) (by decide)

theorem closure_deg2_s_a :
    Subgroup.closure ({deg2_s, deg2_a} : Set Deg2Dart) = ⊤ := by
  set H := Subgroup.closure ({deg2_s, deg2_a} : Set Deg2Dart)
  have hs : deg2_s ∈ H := Subgroup.subset_closure (by simp)
  have ha : deg2_a ∈ H := Subgroup.subset_closure (by simp)
  have hswap : ((1 : IcoGroup), sheet_swap2) ∈ H :=
    deg2_s_pow_five ▸ H.pow_mem hs 5
  have hs5_1 : (ico_s5, (1 : Perm (Fin 2))) ∈ H := by
    have h6 : deg2_s ^ 6 = (ico_s5, (1 : Perm (Fin 2))) := by
      rw [show (6 : ℕ) = 5 + 1 from rfl, pow_succ, deg2_s_pow_five]
      exact Prod.ext (one_mul ico_s5) (by decide)
    exact h6 ▸ H.pow_mem hs 6
  have ha2_1 : (ico_a2, (1 : Perm (Fin 2))) ∈ H := by
    have heq : deg2_a * ((1 : IcoGroup), sheet_swap2) = (ico_a2, (1 : Perm (Fin 2))) :=
      Prod.ext (mul_one ico_a2) (by decide)
    exact heq ▸ H.mul_mem ha hswap
  have hinl : ∀ g : IcoGroup, (g, (1 : Perm (Fin 2))) ∈ H := by
    intro g
    have hg : g ∈ Subgroup.closure ({ico_s5, ico_a2} : Set IcoGroup) := by
      rw [closure_ico_s5_a2]; trivial
    induction hg using Subgroup.closure_induction with
    | mem y hy =>
      rcases hy with rfl | rfl
      · exact hs5_1
      · exact ha2_1
    | one => exact H.one_mem
    | mul y z _ _ hy hz =>
      simpa using H.mul_mem hy hz
    | inv y _ hy =>
      simpa using H.inv_mem hy
  have hinr : ∀ p : Perm (Fin 2), ((1 : IcoGroup), p) ∈ H := by
    intro p
    have hp : p = 1 ∨ p = sheet_swap2 := by
      fin_cases p <;> [left; right] <;> decide
    rcases hp with rfl | rfl
    · exact H.one_mem
    · exact hswap
  rw [eq_top_iff]
  rintro ⟨g, p⟩ _
  have heq : (g, p) = (g, (1 : Perm (Fin 2))) * ((1 : IcoGroup), p) := by simp
  rw [heq]
  exact H.mul_mem (hinl g) (hinr p)

/-- Vertex rotation of the degree-2 icosahedral cover. -/
def deg2_sigma : Perm Deg2Dart := Equiv.mulRight deg2_s

/-- Edge involution of the degree-2 icosahedral cover. -/
def deg2_alpha : Perm Deg2Dart := Equiv.mulRight deg2_a

theorem deg2_is_map : deg2_alpha * deg2_alpha = 1 ∧ ∀ x : Deg2Dart, deg2_alpha x ≠ x := by
  refine ⟨?_, ?_⟩
  · rw [deg2_alpha, ← mulRight_mul, deg2_a_mul_self]; rfl
  · intro x h
    have hx : x * deg2_a = x * 1 := by rw [mul_one]; exact h
    exact absurd (congrArg Prod.snd (mul_left_cancel hx)) (by decide)

theorem deg2_rel_mul_left (g : Deg2Dart) {u v : Deg2Dart}
    (h : orbitSetoid deg2_sigma deg2_alpha u v) :
    orbitSetoid deg2_sigma deg2_alpha (g * u) (g * v) := by
  induction h with
  | rel a b hab =>
    refine EqvGen.rel _ _ ?_
    rcases hab with rfl | rfl
    · left; simp [deg2_sigma, mul_assoc]
    · right; simp [deg2_alpha, mul_assoc]
  | refl _ => exact EqvGen.refl _
  | symm _ _ _ ih => exact EqvGen.symm _ _ ih
  | trans _ _ _ _ _ ih1 ih2 => exact EqvGen.trans _ _ _ ih1 ih2

theorem deg2_rel_one (x : Deg2Dart) : orbitSetoid deg2_sigma deg2_alpha 1 x := by
  have hx : x ∈ Subgroup.closure ({deg2_s, deg2_a} : Set Deg2Dart) := by
    rw [closure_deg2_s_a]; trivial
  induction hx using Subgroup.closure_induction with
  | mem y hy =>
    refine EqvGen.rel _ _ ?_
    rcases hy with rfl | rfl
    · left; simp [deg2_sigma]
    · right; simp [deg2_alpha]
  | one => exact EqvGen.refl _
  | mul y z _ _ hy hz =>
    have hz' := deg2_rel_mul_left y hz
    rw [mul_one] at hz'
    exact EqvGen.trans _ _ _ hy hz'
  | inv y _ hy =>
    have hy' := deg2_rel_mul_left y⁻¹ hy
    rw [mul_one, inv_mul_cancel] at hy'
    exact EqvGen.symm _ _ hy'

theorem deg2_connected : orbits deg2_sigma deg2_alpha = 1 := by
  rw [orbits, Nat.card_eq_one_iff_unique]
  refine ⟨⟨fun a b => ?_⟩, ⟨Quotient.mk _ 1⟩⟩
  induction a using Quotient.inductionOn with
  | h x =>
  induction b using Quotient.inductionOn with
  | h y =>
    exact Quotient.sound (EqvGen.trans _ _ _ (EqvGen.symm _ _ (deg2_rel_one x)) (deg2_rel_one y))

/-- **The Degree-2 `A₅`-Equivariant Branched Cover (`120` darts, `(V, E, F) = (12, 60, 40)`,
`χ = -8`, `g = 5`).** -/
def deg2_icosahedral_surface : OrientableCombinatorialSurface Deg2Dart where
  nonempty_dart := ⟨1⟩
  sigma := deg2_sigma
  alpha := deg2_alpha
  alpha_involution := deg2_is_map.1
  alpha_fixedPointFree := deg2_is_map.2
  connected := deg2_connected

/-- **`deg2_icosahedral_cover_genus_five`.** The `2`-sheeted cover over the `12`-vertex icosahedral
orbit has `(V, E, F) = (12, 60, 40)`, `χ = -8`, and **`genus = 5`**. -/
theorem deg2_icosahedral_cover_genus_five :
    deg2_icosahedral_surface.num_vertices = 12 ∧
    deg2_icosahedral_surface.num_edges = 60 ∧
    deg2_icosahedral_surface.num_faces = 40 ∧
    deg2_icosahedral_surface.euler_char = -8 ∧
    deg2_icosahedral_surface.genus = 5 := by
  have hV : deg2_icosahedral_surface.num_vertices = 12 := by
    show numCycles deg2_sigma = 12
    rw [deg2_sigma, numCycles_mulRight,
      index_zpowers_eq_card_div deg2_s orderOf_deg2_s (by norm_num), card_deg2_dart]
  have hE : deg2_icosahedral_surface.num_edges = 60 := by
    have h2 := deg2_icosahedral_surface.card_darts_eq_two_mul_edges
    rw [card_deg2_dart] at h2
    omega
  have hF : deg2_icosahedral_surface.num_faces = 40 := by
    show numCycles (deg2_sigma * deg2_alpha) = 40
    have hmul : deg2_sigma * deg2_alpha = Equiv.mulRight (deg2_a * deg2_s) := by
      rw [deg2_sigma, deg2_alpha, mulRight_mul]
    rw [hmul, numCycles_mulRight,
      index_zpowers_eq_card_div (deg2_a * deg2_s) orderOf_deg2_face (by norm_num), card_deg2_dart]
  have hχ : deg2_icosahedral_surface.euler_char = -8 := by
    unfold OrientableCombinatorialSurface.euler_char
    rw [hV, hE, hF]; norm_num
  refine ⟨hV, hE, hF, hχ, ?_⟩
  exact (deg2_icosahedral_surface.genus_unique (by rw [hχ]; norm_num)).symm

/-- Left `A₅`-action on `Deg2Dart`: `h • (g, p) = (h * g, p)`. -/
instance instMulActionIcoDeg2 : MulAction IcoGroup Deg2Dart where
  smul h x := (h * x.1, x.2)
  one_smul x := Prod.ext (one_mul x.1) rfl
  mul_smul a b x := Prod.ext (mul_assoc a b x.1) rfl

theorem deg2_A5_equivariant_and_free :
    Equivariant deg2_icosahedral_surface.sigma IcoGroup ∧
    Equivariant deg2_icosahedral_surface.alpha IcoGroup ∧
    (∀ (h : IcoGroup) (x : Deg2Dart), h • x = x → h = 1) ∧
    (∀ x : Deg2Dart, icosahedron_surface.sigma x.1 = (deg2_icosahedral_surface.sigma x).1 ∧
      icosahedron_surface.alpha x.1 = (deg2_icosahedral_surface.alpha x).1) := by
  refine ⟨fun h ⟨g, p⟩ => ?_, fun h ⟨g, p⟩ => ?_, fun h ⟨g, p⟩ hx => ?_, fun ⟨g, p⟩ => ⟨rfl, rfl⟩⟩
  · exact Prod.ext (mul_assoc h g ico_s5).symm rfl
  · exact Prod.ext (mul_assoc h g ico_a2).symm rfl
  · have hg : h * g = g := congrArg Prod.fst hx
    have := congrArg (· * g⁻¹) hg
    simpa using this

/-! ## 4. Degree-3 Great-Dodecahedron `{5, 5/2}` Branched Cover (`180` Darts, `g = 4` Bring) -/

/-- Darts of the `3`-sheeted great-dodecahedron `{5, 5/2}` radial-projection cover over `S²`:
`180` darts `IcoGroup × Fin 3`. -/
abbrev Deg3Dart := IcoGroup × Fin 3

/-- Vertex rotation on `Deg3Dart`: `(g, s) ↦ (g * ico_s5, swap 1 2 s)`.
At every icosahedral vertex, sheet `0` is unramified (valency `5`) while sheets `{1, 2}` swap
with local ramification index `2` (valency `10`, partition `(2, 1)` of `3`). -/
def deg3_sigma : Perm Deg3Dart :=
  Equiv.prodCongr ico_sigma (swap (1 : Fin 3) 2)

/-- Edge involution on `Deg3Dart`: `(g, s) ↦ (g * ico_a2, swap 0 1 s)` (fixed-point-free
involution, `90` unramified edges). -/
def deg3_alpha : Perm Deg3Dart :=
  Equiv.prodCongr ico_alpha (swap (0 : Fin 3) 1)

theorem card_deg3_dart : Fintype.card Deg3Dart = 180 := by
  simp only [Deg3Dart, Fintype.card_prod, card_ico_group, Fintype.card_fin]

theorem deg3_is_map : deg3_alpha * deg3_alpha = 1 ∧ ∀ x : Deg3Dart, deg3_alpha x ≠ x := by
  refine ⟨?_, ?_⟩
  · ext1 ⟨g, s⟩
    have hg : ico_alpha (ico_alpha g) = g :=
      congrArg (fun p : Perm IcoGroup => p g) ico_is_map.1
    have hs : swap (0 : Fin 3) 1 (swap (0 : Fin 3) 1 s) = s := swap_apply_self 0 1 s
    exact Prod.ext hg hs
  · rintro ⟨g, s⟩ h
    exact ico_is_map.2 g (congrArg Prod.fst h)

/-- Face rotation `deg3_sigma * deg3_alpha` has order `3` (`(ico_a2 * ico_s5)^3 = 1` and
`(swap 1 2 * swap 0 1)^3 = 1`) and is fixed-point-free, giving `180 / 3 = 60` unramified
triangular faces. -/
theorem deg3_face_cubed_and_fpf :
    (deg3_sigma * deg3_alpha) ^ 3 = 1 ∧ ∀ x : Deg3Dart, (deg3_sigma * deg3_alpha) x ≠ x := by
  refine ⟨?_, ?_⟩
  · ext1 ⟨g, s⟩
    have hsheet3 : ((swap (1 : Fin 3) 2 * swap (0 : Fin 3) 1 : Perm (Fin 3)) ^ 3) s = s := by
      fin_cases s <;> decide
    have hg : ((ico_sigma * ico_alpha) ^ 3) g = g := by
      have hmul : ico_sigma * ico_alpha = Equiv.mulRight (ico_a2 * ico_s5) := by
        rw [ico_sigma, ico_alpha, mulRight_mul]
      rw [hmul, pow_three, ← mulRight_mul, ← mulRight_mul, mul_assoc, ← pow_three, ico_f3_cubed]
      rfl
    have hprod : ((deg3_sigma * deg3_alpha) ^ 3) (g, s) =
        (((ico_sigma * ico_alpha) ^ 3) g,
         ((swap (1 : Fin 3) 2 * swap (0 : Fin 3) 1 : Perm (Fin 3)) ^ 3) s) := by
      simp only [pow_three, deg3_sigma, deg3_alpha, Perm.mul_apply, Equiv.prodCongr_apply,
        Prod.map_apply]
    rw [hprod, hg, hsheet3]
    rfl
  · rintro ⟨g, s⟩ h
    have hg : g * (ico_a2 * ico_s5) = g * 1 := by
      rw [mul_one]
      simpa [deg3_sigma, deg3_alpha, ico_sigma, ico_alpha, Perm.mul_apply, mul_assoc] using
        congrArg Prod.fst h
    exact absurd (congrArg Subtype.val (mul_left_cancel hg)) (by decide)

/-- Splitting `Deg3Dart = IcoGroup × Fin 3` into the unramified sheet `0` (`IcoGroup`) and the
ramified sheet pair `{1, 2}` (`Deg2Dart = IcoGroup × Perm (Fin 2)`). -/
def deg3_vertex_split_equiv : Deg3Dart ≃ IcoGroup ⊕ Deg2Dart where
  toFun
    | (g, 0) => Sum.inl g
    | (g, 1) => Sum.inr (g, 1)
    | (g, 2) => Sum.inr (g, sheet_swap2)
  invFun
    | Sum.inl g => (g, 0)
    | Sum.inr (g, p) => if p = 1 then (g, 1) else (g, 2)
  left_inv := fun ⟨g, s⟩ => by
    fin_cases s
    · rfl
    · simp
    · have hne : sheet_swap2 ≠ (1 : Perm (Fin 2)) := by decide
      simp [hne]
  right_inv := by
    rintro (g | ⟨g, p⟩)
    · rfl
    · have hp : p = 1 ∨ p = sheet_swap2 := by
        fin_cases p <;> [left; right] <;> decide
      rcases hp with rfl | rfl
      · simp
      · have hne : sheet_swap2 ≠ (1 : Perm (Fin 2)) := by decide
        simp [hne]

theorem deg3_vertex_split_perm_congr :
    deg3_vertex_split_equiv.permCongr deg3_sigma =
      Perm.sumCongr ico_sigma deg2_sigma := by
  have hne : sheet_swap2 ≠ (1 : Perm (Fin 2)) := by decide
  have hsq : sheet_swap2 * sheet_swap2 = 1 := by decide
  ext1 x
  rcases x with g | ⟨g, p⟩
  · rfl
  · have hp : p = 1 ∨ p = sheet_swap2 := by
        fin_cases p <;> [left; right] <;> decide
    rcases hp with rfl | rfl
    · simp [Equiv.permCongr_apply, deg3_vertex_split_equiv, deg3_sigma, ico_sigma, deg2_sigma,
        deg2_s]
    · simp [Equiv.permCongr_apply, deg3_vertex_split_equiv, deg3_sigma, ico_sigma, deg2_sigma,
        deg2_s, hne, hsq]

theorem deg3_numCycles_sigma : numCycles deg3_sigma = 24 := by
  have hc := cycles_perm_congr deg3_vertex_split_equiv deg3_sigma
  have heq := deg3_vertex_split_perm_congr
  have hsum : Cycles deg3_sigma ≃ Cycles ico_sigma ⊕ Cycles deg2_sigma :=
    hc.trans ((Equiv.cast (congrArg Cycles heq)).trans (cycles_sum_congr ico_sigma deg2_sigma))
  rw [numCycles_eq_natCard]
  have h1 : numCycles ico_sigma = 12 := icosahedron_counts_and_genus.1
  have h2 : numCycles deg2_sigma = 12 := deg2_icosahedral_cover_genus_five.1
  rw [numCycles_eq_natCard] at h1 h2
  rw [Nat.card_congr hsum, Nat.card_sum]
  dsimp only [Cycles]
  omega

theorem deg3_rel_mul_left (h : IcoGroup) {u v : Deg3Dart}
    (huv : orbitSetoid deg3_sigma deg3_alpha u v) :
    orbitSetoid deg3_sigma deg3_alpha (h * u.1, u.2) (h * v.1, v.2) := by
  induction huv with
  | rel a b hab =>
    refine EqvGen.rel _ _ ?_
    rcases hab with rfl | rfl
    · left; simp [deg3_sigma, ico_sigma, mul_assoc]
    · right; simp [deg3_alpha, ico_alpha, mul_assoc]
  | refl _ => exact EqvGen.refl _
  | symm _ _ _ ih => exact EqvGen.symm _ _ ih
  | trans _ _ _ _ _ ih1 ih2 => exact EqvGen.trans _ _ _ ih1 ih2

theorem deg3_connected : orbits deg3_sigma deg3_alpha = 1 := by
  have h12 : orbitSetoid deg3_sigma deg3_alpha (1, 1) (1, 2) := by
    have hp : ((deg3_sigma ^ 5) ((1 : IcoGroup), (1 : Fin 3))) = (1, 2) := by
      change (1 * ico_s5 * ico_s5 * ico_s5 * ico_s5 * ico_s5,
        swap (1 : Fin 3) 2 (swap 1 2 (swap 1 2 (swap 1 2 (swap 1 2 1))))) = (1, 2)
      have h1 : (1 : IcoGroup) * ico_s5 * ico_s5 * ico_s5 * ico_s5 * ico_s5 = 1 := by
        have hpow : ico_s5 ^ 5 = ico_s5 * ico_s5 * ico_s5 * ico_s5 * ico_s5 := by
          simp only [pow_succ, pow_zero, one_mul, mul_assoc]
        rw [one_mul, ← hpow, ico_s5_pow_five]
      rw [h1]
      exact Prod.ext rfl (by decide)
    exact hp ▸ orbit_pow_sigma ((1 : IcoGroup), (1 : Fin 3)) 5
  have h_a2_2 : orbitSetoid deg3_sigma deg3_alpha (1, 2) (ico_a2, 2) :=
    EqvGen.rel _ _ (Or.inr (Prod.ext (one_mul ico_a2).symm (by decide)))
  have h_0_a21 : orbitSetoid deg3_sigma deg3_alpha (1, 0) (ico_a2, 1) :=
    EqvGen.rel _ _ (Or.inr (Prod.ext (one_mul ico_a2).symm (by decide)))
  have h_02 : orbitSetoid deg3_sigma deg3_alpha (1, 0) (1, 2) := by
    have step2 : orbitSetoid deg3_sigma deg3_alpha (ico_a2, 1) (ico_a2, 2) := by
      simpa using deg3_rel_mul_left ico_a2 h12
    have step3 : orbitSetoid deg3_sigma deg3_alpha (ico_a2, 2) (1, 2) := by
      have h := deg3_rel_mul_left ico_a2 h_a2_2
      rw [mul_one, ico_a2_mul_self] at h
      exact h
    exact EqvGen.trans _ _ _ h_0_a21 (EqvGen.trans _ _ _ step2 step3)
  have h_01 : orbitSetoid deg3_sigma deg3_alpha (1, 0) (1, 1) :=
    EqvGen.trans _ _ _ h_02 (EqvGen.symm _ _ h12)
  have h_s5 : orbitSetoid deg3_sigma deg3_alpha (1, 0) (ico_s5, 0) :=
    EqvGen.rel _ _ (Or.inl (Prod.ext (one_mul ico_s5).symm (by decide)))
  have h_a2 : orbitSetoid deg3_sigma deg3_alpha (1, 0) (ico_a2, 0) := by
    have back : orbitSetoid deg3_sigma deg3_alpha (ico_a2, 2) (ico_a2, 0) := by
      simpa using deg3_rel_mul_left ico_a2 (EqvGen.symm _ _ h_02)
    exact EqvGen.trans _ _ _ h_02 (EqvGen.trans _ _ _ h_a2_2 back)
  have h_sheet0 : ∀ g : IcoGroup, orbitSetoid deg3_sigma deg3_alpha (1, 0) (g, 0) := by
    intro g
    have hg : g ∈ Subgroup.closure ({ico_s5, ico_a2} : Set IcoGroup) := by
      rw [closure_ico_s5_a2]; trivial
    induction hg using Subgroup.closure_induction with
    | mem y hy =>
      rcases hy with rfl | rfl
      · exact h_s5
      · exact h_a2
    | one => exact EqvGen.refl _
    | mul y z _ _ hy hz =>
      have hz' := deg3_rel_mul_left y hz
      dsimp only at hz'
      rw [mul_one] at hz'
      exact EqvGen.trans _ _ _ hy hz'
    | inv y _ hy =>
      have hy' := deg3_rel_mul_left y⁻¹ hy
      dsimp only at hy'
      rw [mul_one, inv_mul_cancel] at hy'
      exact EqvGen.symm _ _ hy'
  have hall : ∀ x : Deg3Dart, orbitSetoid deg3_sigma deg3_alpha (1, 0) x := by
    rintro ⟨g, s⟩
    have hs : orbitSetoid deg3_sigma deg3_alpha (1, 0) (1, s) := by
      fin_cases s
      · exact EqvGen.refl _
      · exact h_01
      · exact h_02
    have hs' := deg3_rel_mul_left g hs
    dsimp only at hs'
    rw [mul_one] at hs'
    exact EqvGen.trans _ _ _ (h_sheet0 g) hs'
  rw [orbits, Nat.card_eq_one_iff_unique]
  refine ⟨⟨fun a b => ?_⟩, ⟨Quotient.mk _ (1, 0)⟩⟩
  induction a using Quotient.inductionOn with
  | h x =>
  induction b using Quotient.inductionOn with
  | h y =>
    exact Quotient.sound (EqvGen.trans _ _ _ (EqvGen.symm _ _ (hall x)) (hall y))

/-- **The Degree-3 Great-Dodecahedron `{5, 5/2}` `A₅`-Equivariant Branched Cover (`180` darts,
`(V, E, F) = (24, 90, 60)`, `χ = -6`, `g = 4` Bring).** -/
def deg3_icosahedral_surface : OrientableCombinatorialSurface Deg3Dart where
  nonempty_dart := ⟨(1, 0)⟩
  sigma := deg3_sigma
  alpha := deg3_alpha
  alpha_involution := deg3_is_map.1
  alpha_fixedPointFree := deg3_is_map.2
  connected := deg3_connected

/-- **`deg3_icosahedral_cover_genus_four`.** The `3`-sheeted great-dodecahedron radial-projection
cover over the `12`-vertex icosahedral orbit has `(V, E, F) = (24, 90, 60)`, **`χ = -6`**, and
**`genus = 4`**. -/
theorem deg3_icosahedral_cover_genus_four :
    deg3_icosahedral_surface.num_vertices = 24 ∧
    deg3_icosahedral_surface.num_edges = 90 ∧
    deg3_icosahedral_surface.num_faces = 60 ∧
    deg3_icosahedral_surface.euler_char = -6 ∧
    deg3_icosahedral_surface.genus = 4 := by
  have hV : deg3_icosahedral_surface.num_vertices = 24 := deg3_numCycles_sigma
  have hE : deg3_icosahedral_surface.num_edges = 90 := by
    have h2 := deg3_icosahedral_surface.card_darts_eq_two_mul_edges
    rw [card_deg3_dart] at h2
    omega
  have hF : deg3_icosahedral_surface.num_faces = 60 := by
    have h3 := three_mul_numCycles_of_order_three
      (deg3_sigma * deg3_alpha) deg3_face_cubed_and_fpf.1 deg3_face_cubed_and_fpf.2
    rw [card_deg3_dart] at h3
    show numCycles (deg3_sigma * deg3_alpha) = 60
    omega
  have hχ : deg3_icosahedral_surface.euler_char = -6 := by
    unfold OrientableCombinatorialSurface.euler_char
    rw [hV, hE, hF]; norm_num
  refine ⟨hV, hE, hF, hχ, ?_⟩
  exact (deg3_icosahedral_surface.genus_unique (by rw [hχ]; norm_num)).symm

/-- Left `A₅`-action on `Deg3Dart`: `h • (g, s) = (h * g, s)`. -/
instance instMulActionIcoDeg3 : MulAction IcoGroup Deg3Dart where
  smul h x := (h * x.1, x.2)
  one_smul x := Prod.ext (one_mul x.1) rfl
  mul_smul a b x := Prod.ext (mul_assoc a b x.1) rfl

theorem deg3_A5_equivariant_and_free :
    Equivariant deg3_icosahedral_surface.sigma IcoGroup ∧
    Equivariant deg3_icosahedral_surface.alpha IcoGroup ∧
    (∀ (h : IcoGroup) (x : Deg3Dart), h • x = x → h = 1) ∧
    (∀ x : Deg3Dart, icosahedron_surface.sigma x.1 = (deg3_icosahedral_surface.sigma x).1 ∧
      icosahedron_surface.alpha x.1 = (deg3_icosahedral_surface.alpha x).1) := by
  refine ⟨fun h ⟨g, s⟩ => ?_, fun h ⟨g, s⟩ => ?_, fun h ⟨g, s⟩ hx => ?_, fun ⟨g, s⟩ => ⟨rfl, rfl⟩⟩
  · exact Prod.ext (mul_assoc h g ico_s5).symm rfl
  · exact Prod.ext (mul_assoc h g ico_a2).symm rfl
  · have hg : h * g = g := congrArg Prod.fst hx
    have h1 := congrArg (· * g⁻¹) hg
    simpa using h1

/-! ## 5. Scope-(a) Negative Theorem and G3 Window `{4, 5}` Degree Dichotomy (`qou-khmu`) -/

/-- **Scope-(a) Negative Theorem (`qou-khmu`).** Minimal nontrivial covering degree (`d = 2`) over
the `12`-vertex icosahedral orbit yields `genus = 5` (`χ = -8`), **not** `genus = 4`, and admits
**no** `S₅` Riemann–Hurwitz extension. -/
theorem scope_a_minimal_degree_gives_five_not_four :
    deg2_icosahedral_surface.genus = 5 ∧
    deg2_icosahedral_surface.genus ≠ 4 ∧
    (∀ (h : ℕ) (ts : List ℕ), (∀ t ∈ ts, S5Branch t) →
      ¬ RH 120 deg2_icosahedral_surface.genus h ts) := by
  have hg5 : deg2_icosahedral_surface.genus = 5 := deg2_icosahedral_cover_genus_five.2.2.2.2
  refine ⟨hg5, by omega, ?_⟩
  intro h ts hts hRH
  rw [hg5] at hRH
  exact s5_genus_ne_five h ts hts hRH

/-- Both classical `A₅`-equivariant covers (`d = 2` and `d = 3`), after barycentric triangulation,
satisfy all hypotheses of `chi_le_neg_six_of_A5_map`, with `d = 3` uniquely attaining the
least-hyperbolic bound `χ = -6`. -/
theorem barycentric_both_covers_satisfy_A5_bound :
    (barycentric_surface deg2_icosahedral_surface).euler_char ≤ -6 ∧
    (barycentric_surface deg3_icosahedral_surface).euler_char ≤ -6 ∧
    (barycentric_surface deg3_icosahedral_surface).euler_char = -6 ∧
    (barycentric_surface deg2_icosahedral_surface).euler_char <
      (barycentric_surface deg3_icosahedral_surface).euler_char := by
  haveI : Nonempty (BaryDart Deg2Dart) := (barycentric_surface deg2_icosahedral_surface).nonempty_dart
  haveI : Nonempty (BaryDart Deg3Dart) := (barycentric_surface deg3_icosahedral_surface).nonempty_dart
  have hχ2 : (barycentric_surface deg2_icosahedral_surface).euler_char = -8 := by
    rw [barycentric_surface_euler_char]
    exact deg2_icosahedral_cover_genus_five.2.2.2.1
  have hχ3 : (barycentric_surface deg3_icosahedral_surface).euler_char = -6 := by
    rw [barycentric_surface_euler_char]
    exact deg3_icosahedral_cover_genus_four.2.2.2.1
  have hle2 : (barycentric_surface deg2_icosahedral_surface).euler_char ≤ -6 :=
    chi_le_neg_six_of_A5_map
      (barycentric_surface deg2_icosahedral_surface).sigma
      (barycentric_surface deg2_icosahedral_surface).alpha
      (barycentric_surface deg2_icosahedral_surface).alpha_involution
      (barycentric_surface deg2_icosahedral_surface).alpha_fixedPointFree
      (barycentric_surface deg2_icosahedral_surface).connected
      IcoGroup (MulEquiv.refl _)
      (bary_sigma_equivariant deg2_A5_equivariant_and_free.1 deg2_A5_equivariant_and_free.2.1)
      (bary_alpha_equivariant deg2_A5_equivariant_and_free.1 deg2_A5_equivariant_and_free.2.1)
      (bary_edges_free deg2_A5_equivariant_and_free.1 deg2_A5_equivariant_and_free.2.1
        deg2_A5_equivariant_and_free.2.2.1)
      (bary_faces_free deg2_A5_equivariant_and_free.1 deg2_A5_equivariant_and_free.2.1
        deg2_A5_equivariant_and_free.2.2.1)
      (bary_vertices_cyclic deg2_A5_equivariant_and_free.1 deg2_A5_equivariant_and_free.2.1
        deg2_A5_equivariant_and_free.2.2.1)
      (by unfold OrientableCombinatorialSurface.euler_char
            OrientableCombinatorialSurface.num_vertices
            OrientableCombinatorialSurface.num_edges
            OrientableCombinatorialSurface.num_faces at hχ2; omega)
  have hle3 : (barycentric_surface deg3_icosahedral_surface).euler_char ≤ -6 :=
    chi_le_neg_six_of_A5_map
      (barycentric_surface deg3_icosahedral_surface).sigma
      (barycentric_surface deg3_icosahedral_surface).alpha
      (barycentric_surface deg3_icosahedral_surface).alpha_involution
      (barycentric_surface deg3_icosahedral_surface).alpha_fixedPointFree
      (barycentric_surface deg3_icosahedral_surface).connected
      IcoGroup (MulEquiv.refl _)
      (bary_sigma_equivariant deg3_A5_equivariant_and_free.1 deg3_A5_equivariant_and_free.2.1)
      (bary_alpha_equivariant deg3_A5_equivariant_and_free.1 deg3_A5_equivariant_and_free.2.1)
      (bary_edges_free deg3_A5_equivariant_and_free.1 deg3_A5_equivariant_and_free.2.1
        deg3_A5_equivariant_and_free.2.2.1)
      (bary_faces_free deg3_A5_equivariant_and_free.1 deg3_A5_equivariant_and_free.2.1
        deg3_A5_equivariant_and_free.2.2.1)
      (bary_vertices_cyclic deg3_A5_equivariant_and_free.1 deg3_A5_equivariant_and_free.2.1
        deg3_A5_equivariant_and_free.2.2.1)
      (by unfold OrientableCombinatorialSurface.euler_char
            OrientableCombinatorialSurface.num_vertices
            OrientableCombinatorialSurface.num_edges
            OrientableCombinatorialSurface.num_faces at hχ3; omega)
  refine ⟨hle2, hle3, hχ3, by omega⟩

/-- **G3 Window `{4, 5}` Dichotomy (`qou-khmu`).** Among the two classical `A₅`-equivariant covers
`{d = 2 (g = 5), d = 3 (g = 4)}` realizing the G3 `H¹ = 2W` window `{4, 5}`:
1. minimal covering degree (`2 < 3`) selects `g = 5` (`χ = -8`), which admits no `S₅` extension;
2. least hyperbolic magnitude (`|χ| = 6 < 8`) and `S₅`-extendability (`RH 120 4 0 [60, 90, 96]`)
   both uniquely select `d = 3` (`g = 4`, Bring). -/
theorem icosahedral_12orbit_g3_window_dichotomy :
    (deg2_icosahedral_surface.genus = 5 ∧ deg3_icosahedral_surface.genus = 4) ∧
    (deg3_icosahedral_surface.euler_char.natAbs <
      deg2_icosahedral_surface.euler_char.natAbs) ∧
    RH 120 deg3_icosahedral_surface.genus 0 [60, 90, 96] ∧
    (∀ (h : ℕ) (ts : List ℕ), (∀ t ∈ ts, S5Branch t) →
      ¬ RH 120 deg2_icosahedral_surface.genus h ts) := by
  have h2 := deg2_icosahedral_cover_genus_five
  have h3 := deg3_icosahedral_cover_genus_four
  refine ⟨⟨h2.2.2.2.2, h3.2.2.2.2⟩, ?_, ?_, scope_a_minimal_degree_gives_five_not_four.2.2⟩
  · rw [h2.2.2.2.1, h3.2.2.2.1]
    decide
  · rw [h3.2.2.2.2]
    exact genus_four_attained.2

end QOU.BringsSurface.IcosahedralBranchedCoversG2
