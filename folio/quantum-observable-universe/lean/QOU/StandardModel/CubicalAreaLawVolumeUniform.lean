import MathlibExt.CentreSelectionAreaBound
import QOU.StandardModel.CubicalMinimalSurface
import Mathlib.Data.Fintype.Lattice
import Mathlib.Tactic.NormNum
import Mathlib.Data.ZMod.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The area law on an explicit range of couplings, uniformly in the lattice (S6, `qou-f2xg`)

The earlier files of this series give the *leading* strong-coupling term of the Wilson loop. This
file bounds the whole sum. Take any finite set `Λ` of plaquettes of the cubic lattice
`(ℤ × ℤ) × T`, with `#D` transverse directions, so dimension `d = #D + 2`. Give every
plaquette a colour flux in a finite commutative ring `A` (for triality, `A = ZMod 3`), weight `1`
for flux `0` and `x` for any other flux, and require flux to be conserved at every edge.
`Z` is the sum over closed flux configurations and `Z_W` the sum over those with boundary the
`Rt × Rx` rectangle.

`cubical_area_law`: if `x = ρ x₀` with `0 ≤ ρ ≤ 1` and `x₀` satisfies the local condition
`PeelingAreaBound.Local` at `M = 2 #D + 1 = 2d - 3`, then

  `Z_W ≤ κ ^ (2 (Rt + Rx)) * ρ ^ (Rt * Rx) * Z`.

The constants do not depend on `Λ`. No cluster expansion is used, and no term of the series is
dropped. For `ZMod 3`:

* `local_dim_two`: `x₀ = 1`, the whole range of couplings, in dimension 2;
* `local_dim_three`: `x₀ = 1/4` in dimension 3;
* `local_dim_four`: `x₀ = 7/50` in dimension 4.

`cubical_no_decay`: at the other end, `(1 - #Λ (1 - x)) Z ≤ Z_W`. At `x = 1`, where the weight does
not see the surface at all (the topological point), `Z_W = Z` for every loop. So a bound that
holds for all `x < 1` cannot have a fixed decay rate `ρ < 1` (`no_uniform_bound`), and the range
above cannot be extended to all couplings with constants that stay fixed.

`centre_area_law_four_dim` is the same bound for a gauge theory with any gauge group whose centre
contains `ℤ/3`, such as `SU(3)`: only the invariance of the link integral under the centre is used.

No field, no measured value, no analysis. Fractions such as `7/50` enter as elements `x₀` of the
ordered ring with `50 x₀ = 7`.
-/

namespace QOU.StandardModel.CubicalAreaLawVolumeUniform

open Finset
open QOU.StandardModel.CubicalMinimalSurface
open PeelingAreaBound

variable {T D A K : Type*} [AddCommGroup T] [DecidableEq T] [Fintype D] [LinearOrder D]
  [CommRing A] [Fintype A] [DecidableEq A]

/-- Transverse plaquettes are listed once: with their two directions in increasing order. -/
def Ordered (Λ : Finset (Plaq T D)) : Prop := ∀ x t k l, Plaq.trans x t k l ∈ Λ → k < l

/-- The boundary map on the plaquettes of `Λ`. -/
noncomputable def lbd (A : Type*) [CommRing A] (ε : D → T) (Λ : Finset (Plaq T D)) :
    Λ → Edge T D →₀ A := fun p => bd ε p.1

omit [Fintype D] [Fintype A] [DecidableEq A] in
/-- Boundary coefficients are `0` or `±1`. -/
theorem bd_unit (ε : D → T) (p : Plaq T D) (e : Edge T D) :
    bd (R := A) ε p e = 0 ∨ IsUnit (bd (R := A) ε p e) := by
  have key : bd (R := A) ε p e = 0 ∨ bd (R := A) ε p e = 1 ∨ bd (R := A) ε p e = -1 := by
    cases p with
    | par x t =>
      have h1 : x ≠ x + u true := by simp [u, Prod.ext_iff]
      have h2 : x ≠ x + u false := by simp [u, Prod.ext_iff]
      cases e with
      | pe y s a =>
        cases a <;> simp only [bd, Finsupp.add_apply, Finsupp.sub_apply, Finsupp.single_apply] <;>
          split_ifs <;> simp_all
      | te y s k => simp [bd]
    | mix x t a k =>
      cases e with
      | pe y s b =>
        simp only [bd, Finsupp.add_apply, Finsupp.sub_apply, Finsupp.single_apply]
        split_ifs <;> simp_all
      | te y s l =>
        simp only [bd, Finsupp.add_apply, Finsupp.sub_apply, Finsupp.single_apply]
        split_ifs <;> simp_all
    | trans x t k l =>
      cases e with
      | pe y s b => simp [bd]
      | te y s m =>
        simp only [bd, Finsupp.add_apply, Finsupp.sub_apply, Finsupp.single_apply]
        split_ifs <;> simp_all
  rcases key with h | h | h
  · exact Or.inl h
  · exact Or.inr (h ▸ isUnit_one)
  · exact Or.inr (h ▸ isUnit_one.neg)

/-- The plaquettes that can contain a given edge. -/
def cand (ε : D → T) : Edge T D → Finset (Plaq T D)
  | .pe x t a => {.par x t, .par (x - u (!a)) t} ∪
      univ.biUnion fun k => {.mix x t a k, .mix x (t - ε k) a k}
  | .te x t k => (univ.biUnion fun a => {.mix x t a k, .mix (x - u a) t a k}) ∪
      (univ.erase k).biUnion fun l =>
        if k < l then {.trans x t k l, .trans x (t - ε l) k l}
        else {.trans x t l k, .trans x (t - ε l) l k}

theorem card_cand_le (ε : D → T) (e : Edge T D) : (cand ε e).card ≤ 2 * Fintype.card D + 2 := by
  cases e with
  | pe x t a =>
    refine (card_union_le _ _).trans ?_
    have h1 : ({Plaq.par x t, Plaq.par (x - u (!a)) t} : Finset (Plaq T D)).card ≤ 2 := card_le_two
    have h2 := card_biUnion_le_card_mul (univ : Finset D)
      (fun k => ({Plaq.mix x t a k, Plaq.mix x (t - ε k) a k} : Finset (Plaq T D))) 2
      fun _ _ => card_le_two
    rw [card_univ] at h2
    omega
  | te x t k =>
    refine (card_union_le _ _).trans ?_
    have h1 := card_biUnion_le_card_mul (univ : Finset Bool)
      (fun a => ({Plaq.mix x t a k, Plaq.mix (x - u a) t a k} : Finset (Plaq T D))) 2
      fun _ _ => card_le_two
    have h2 := card_biUnion_le_card_mul (univ.erase k)
      (fun l => (if k < l then {.trans x t k l, .trans x (t - ε l) k l}
        else {.trans x t l k, .trans x (t - ε l) l k} : Finset (Plaq T D))) 2
      fun _ _ => by beta_reduce; split_ifs <;> exact card_le_two
    rw [card_erase_of_mem (mem_univ _), card_univ] at h2
    rw [card_univ, Fintype.card_bool] at h1
    have : 0 < Fintype.card D := Fintype.card_pos_iff.2 ⟨k⟩
    omega

omit [Fintype D] [Fintype A] [DecidableEq A] [AddCommGroup T] in
theorem mem_four {a b c d e : Edge T D}
    (h : (Finsupp.single a (1 : A) + Finsupp.single b 1 - Finsupp.single c 1 -
      Finsupp.single d 1 : Edge T D →₀ A) e ≠ 0) : a = e ∨ b = e ∨ c = e ∨ d = e := by
  by_contra hn
  simp only [not_or] at hn
  exact h (by simp [hn.1, hn.2.1, hn.2.2.1, hn.2.2.2])

omit [Fintype A] [DecidableEq A] in
theorem mem_cand (ε : D → T) {p : Plaq T D} (hp : ∀ x t k l, p = .trans x t k l → k < l)
    {e : Edge T D} (h : bd (R := A) ε p e ≠ 0) : p ∈ cand ε e := by
  cases p with
  | par x t => rcases mem_four h with rfl | rfl | rfl | rfl <;> simp [cand]
  | mix x t a k =>
    rcases mem_four h with rfl | rfl | rfl | rfl <;>
      simp only [cand, mem_union, mem_biUnion, mem_univ, true_and, mem_insert, mem_singleton]
    · exact Or.inr ⟨k, Or.inl rfl⟩
    · exact Or.inl ⟨a, Or.inr (by rw [add_sub_cancel_right])⟩
    · exact Or.inr ⟨k, Or.inr (by rw [add_sub_cancel_right])⟩
    · exact Or.inl ⟨a, Or.inl rfl⟩
  | trans x t k l =>
    have hkl := hp x t k l rfl
    rcases mem_four h with rfl | rfl | rfl | rfl <;>
      simp only [cand, mem_union, mem_biUnion, mem_erase, mem_univ, and_true] <;> right
    · exact ⟨l, hkl.ne', by simp [hkl]⟩
    · exact ⟨k, hkl.ne, by simp [hkl.not_gt]⟩
    · exact ⟨l, hkl.ne', by simp [hkl]⟩
    · exact ⟨k, hkl.ne, by simp [hkl.not_gt]⟩

/-- **An edge lies on at most `2(d - 1)` plaquettes.** -/
theorem card_star_le (ε : D → T) {Λ : Finset (Plaq T D)} (hΛ : Ordered Λ) (e : Edge T D) :
    (star (lbd A ε Λ) univ e).card ≤ 2 * Fintype.card D + 1 + 1 := by
  refine le_trans ?_ (card_cand_le ε e)
  rw [← card_map (Function.Embedding.subtype (· ∈ Λ))]
  refine card_le_card fun p hp => ?_
  obtain ⟨q, hq, rfl⟩ := mem_map.1 hp
  exact mem_cand ε (fun x t k l h => hΛ x t k l (h ▸ q.2)) (mem_filter.1 hq).2

/-- The boundary of the `Rt × Rx` rectangle in the plane at height `0`. -/
noncomputable def loop (A : Type*) [CommRing A] (T D : Type*) [AddCommGroup T] (Rt Rx : ℕ) :
    Edge T D →₀ A := lin inclE (pbdry (flat Rt Rx))

omit [Fintype D] [Fintype A] [DecidableEq A] in
/-- A flux configuration on `Λ` with boundary the loop spans the rectangle, so it uses at least
`Rt * Rx` plaquettes. -/
theorem area_le [Fintype A] [DecidableEq A] [Nontrivial A] (ε : D → T) (Λ : Finset (Plaq T D))
    {Rt Rx : ℕ} {n : Λ → A} (h : bdy (lbd A ε Λ) n = loop A T D Rt Rx) :
    Rt * Rx ≤ (supp n).card := by
  set S : Plaq T D →₀ A := ∑ p : Λ, Finsupp.single p.1 (n p) with hS
  have hsp : Spans ε Rt Rx S := by
    rw [Spans, hS, map_sum]
    simp only [bdry, lin_single]
    exact h
  refine (flat_le_card ε hsp).2.trans ?_
  rw [← card_map (Function.Embedding.subtype (· ∈ Λ))]
  refine card_le_card fun p hp => ?_
  rw [hS, Finsupp.mem_support_iff, Finsupp.finset_sum_apply] at hp
  obtain ⟨q, -, hq⟩ := exists_ne_zero_of_sum_ne_zero hp
  rw [Finsupp.single_apply] at hq
  split_ifs at hq with hqp
  · exact mem_map.2 ⟨q, mem_supp.2 hq, hqp⟩
  · exact absurd rfl hq

/-- The edges of the rectangle. -/
def sides (T D : Type*) [AddCommGroup T] [DecidableEq T] [DecidableEq D] (Rt Rx : ℕ) :
    Finset (Edge T D) :=
  ((range Rt).image fun i : ℕ => .pe ((i : ℤ), 0) 0 false) ∪
  ((range Rt).image fun i : ℕ => .pe ((i : ℤ), (Rx : ℤ)) 0 false) ∪
  ((range Rx).image fun j : ℕ => .pe (0, (j : ℤ)) 0 true) ∪
  ((range Rx).image fun j : ℕ => .pe ((Rt : ℤ), (j : ℤ)) 0 true)

theorem card_sides_le (Rt Rx : ℕ) : (sides T D Rt Rx).card ≤ 2 * (Rt + Rx) := by
  have h1 := card_union_le (((range Rt).image fun i : ℕ => (.pe ((i : ℤ), 0) 0 false : Edge T D)) ∪
    ((range Rt).image fun i : ℕ => .pe ((i : ℤ), (Rx : ℤ)) 0 false) ∪
    ((range Rx).image fun j : ℕ => .pe (0, (j : ℤ)) 0 true))
    ((range Rx).image fun j : ℕ => .pe ((Rt : ℤ), (j : ℤ)) 0 true)
  have h2 := card_union_le (((range Rt).image fun i : ℕ => (.pe ((i : ℤ), 0) 0 false : Edge T D)) ∪
    ((range Rt).image fun i : ℕ => .pe ((i : ℤ), (Rx : ℤ)) 0 false))
    ((range Rx).image fun j : ℕ => .pe (0, (j : ℤ)) 0 true)
  have h3 := card_union_le ((range Rt).image fun i : ℕ => (.pe ((i : ℤ), 0) 0 false : Edge T D))
    ((range Rt).image fun i : ℕ => .pe ((i : ℤ), (Rx : ℤ)) 0 false)
  have c1 : ((range Rt).image fun i : ℕ => (.pe ((i : ℤ), 0) 0 false : Edge T D)).card ≤ Rt :=
    card_image_le.trans (card_range _).le
  have c2 : ((range Rt).image fun i : ℕ => (.pe ((i : ℤ), (Rx : ℤ)) 0 false : Edge T D)).card ≤ Rt :=
    card_image_le.trans (card_range _).le
  have c3 : ((range Rx).image fun j : ℕ => (.pe (0, (j : ℤ)) 0 true : Edge T D)).card ≤ Rx :=
    card_image_le.trans (card_range _).le
  have c4 : ((range Rx).image fun j : ℕ => (.pe ((Rt : ℤ), (j : ℤ)) 0 true : Edge T D)).card ≤ Rx :=
    card_image_le.trans (card_range _).le
  rw [sides]
  omega

theorem mem_rectPts {Rt Rx : ℕ} {x : ℤ × ℤ} :
    x ∈ rectPts Rt Rx ↔ (0 ≤ x.1 ∧ x.1 < Rt) ∧ (0 ≤ x.2 ∧ x.2 < Rx) := by
  simp only [rectPts, mem_map, mem_product, mem_range, Function.Embedding.coeFn_mk]
  constructor
  · rintro ⟨⟨i, j⟩, ⟨hi, hj⟩, rfl⟩; simp only at hi hj ⊢; omega
  · rintro ⟨⟨h1, h2⟩, h3, h4⟩
    exact ⟨(x.1.toNat, x.2.toNat), ⟨by omega, by omega⟩, Prod.ext (by simp [h1]) (by simp [h3])⟩

/-- The boundary of the flat disc, edge by edge. -/
theorem loop_eq (Rt Rx : ℕ) : loop A T D Rt Rx =
    ∑ x ∈ rectPts Rt Rx, (Finsupp.single (.pe x 0 false) 1 +
      Finsupp.single (.pe (x + u false) 0 true) 1 - Finsupp.single (.pe (x + u true) 0 false) 1 -
      Finsupp.single (.pe x 0 true) 1) := by
  simp only [loop, flat, map_sum, pbdry, bdry, lin_single, one_smul, bd, map_add, map_sub, inclE]

theorem sum_single_edge (s : Finset (ℤ × ℤ)) (v : ℤ × ℤ) (a b : Bool) (y : ℤ × ℤ) (t : T) :
    ∑ x ∈ s, (Finsupp.single (Edge.pe (x + v) (0 : T) a : Edge T D) (1 : A)) (.pe y t b) =
      if a = b ∧ t = 0 ∧ y - v ∈ s then 1 else 0 := by
  have : ∀ x ∈ s, (Finsupp.single (Edge.pe (x + v) (0 : T) a : Edge T D) (1 : A)) (.pe y t b) =
      if x = y - v then (if a = b ∧ t = 0 then 1 else 0) else 0 := by
    intro x _
    rw [Finsupp.single_apply]
    simp only [Edge.pe.injEq, eq_sub_iff_add_eq, eq_comm (a := (0 : T))]
    split_ifs <;> simp_all
  rw [sum_congr rfl this, sum_ite_eq']
  split_ifs <;> simp_all

theorem loop_support (Rt Rx : ℕ) : (loop A T D Rt Rx).support ⊆ sides T D Rt Rx := by
  intro e he
  rw [Finsupp.mem_support_iff, loop_eq, Finsupp.finset_sum_apply] at he
  cases e with
  | te y s k => exact absurd (sum_eq_zero fun x _ => by simp) he
  | pe y t b =>
    simp only [Finsupp.add_apply, Finsupp.sub_apply, sum_add_distrib, sum_sub_distrib] at he
    have h0 := sum_single_edge (A := A) (D := D) (rectPts Rt Rx) 0 false b y t
    have h1 := sum_single_edge (A := A) (D := D) (rectPts Rt Rx) 0 true b y t
    simp only [add_zero, sub_zero] at h0 h1
    rw [h0, h1, sum_single_edge, sum_single_edge] at he
    obtain ⟨y1, y2⟩ := y
    simp only [mem_rectPts, u, Prod.fst_sub, Prod.snd_sub] at he
    simp only [sides, mem_union, mem_image, mem_range, Edge.pe.injEq, Prod.mk.injEq]
    by_cases ht : t = 0
    · subst ht
      cases b
      · simp only [Bool.true_eq_false, false_and, if_false, true_and] at he
        by_cases h2 : y2 = 0
        · refine Or.inl (Or.inl (Or.inl ⟨y1.toNat, ?_, ⟨?_, h2.symm⟩, rfl, rfl⟩)) <;>
            split_ifs at he <;> first | omega | simp at he
        · refine Or.inl (Or.inl (Or.inr ⟨y1.toNat, ?_, ⟨?_, ?_⟩, rfl, rfl⟩)) <;>
            split_ifs at he <;> first | omega | simp at he
      · simp only [Bool.false_eq_true, false_and, if_false, true_and] at he
        by_cases h1 : y1 = 0
        · refine Or.inl (Or.inr ⟨y2.toNat, ?_, ⟨h1.symm, ?_⟩, rfl, rfl⟩) <;>
            split_ifs at he <;> first | omega | simp at he
        · refine Or.inr ⟨y2.toNat, ?_, ⟨?_, ?_⟩, rfl, rfl⟩ <;>
            split_ifs at he <;> first | omega | simp at he
    · simp [ht] at he

section Bounds

variable [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `Z_W`: the sum over flux configurations on `Λ` whose boundary is the loop. -/
noncomputable def ZW (A : Type*) [CommRing A] [Fintype A] [DecidableEq A] (ε : D → T)
    (Λ : Finset (Plaq T D)) (x : K) (Rt Rx : ℕ) : K :=
  chainSum (lbd A ε Λ) x univ (loop A T D Rt Rx)

/-- `Z`: the sum over closed flux configurations on `Λ`. -/
noncomputable def Z (A : Type*) [CommRing A] [Fintype A] [DecidableEq A] (ε : D → T)
    (Λ : Finset (Plaq T D)) (x : K) : K :=
  chainSum (lbd A ε Λ) x univ 0

/-- **Area law on an explicit range of couplings, uniformly in the lattice.** -/
theorem cubical_area_law [Nontrivial A] (ε : D → T) {Λ : Finset (Plaq T D)} (hΛ : Ordered Λ)
    {x₀ ρ κ : K} (h : Local A K (2 * Fintype.card D + 1) x₀ ρ κ) (Rt Rx : ℕ) :
    ZW A ε Λ (ρ * x₀) Rt Rx ≤ κ ^ (2 * (Rt + Rx)) * ρ ^ (Rt * Rx) * Z A ε Λ (ρ * x₀) := by
  have hx : 0 ≤ ρ * x₀ := mul_nonneg h.ρ_nonneg h.x₀_nonneg
  refine (chain_sum_le h (lbd A ε Λ) (fun p e => bd_unit ε p.1 e) (card_star_le ε hΛ) univ
    (loop A T D Rt Rx).support (loop A T D Rt Rx) (Rt * Rx)
    (fun e he => Or.inl (Finsupp.mem_support_iff.2 he)) fun m _ hm => area_le ε Λ hm).trans ?_
  refine mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
    (pow_le_pow_right₀ h.one_le_κ ?_) (pow_nonneg h.ρ_nonneg _)) (chainSum_nonneg _ hx _ _)
  exact (card_le_card (loop_support Rt Rx)).trans (card_sides_le Rt Rx)

/-- **At the top of the range there is no decay**, for any loop that some configuration on `Λ`
bounds. -/
theorem cubical_no_decay (ε : D → T) (Λ : Finset (Plaq T D)) {x : K} (hx0 : 0 ≤ x) (hx1 : x ≤ 1)
    {Rt Rx : ℕ} (hfill : ∃ m : Λ → A, bdy (lbd A ε Λ) m = loop A T D Rt Rx) :
    (1 - Fintype.card Λ * (1 - x)) * Z A ε Λ x ≤ ZW A ε Λ x Rt Rx := by
  obtain ⟨m, hm⟩ := hfill
  rw [ZW, ← hm]
  exact chainSum_top _ hx0 hx1 m

theorem one_le_Z (ε : D → T) (Λ : Finset (Plaq T D)) {x : K} (hx : 0 ≤ x) : 1 ≤ Z A ε Λ x := by
  have h := single_le_sum (s := chains (univ : Finset Λ))
    (f := fun n : Λ → A => if bdy (lbd A ε Λ) n = 0 then x ^ (supp n).card else 0)
    (fun n _ => by beta_reduce; split_ifs; exacts [pow_nonneg hx _, le_rfl]) (a := 0) (by simp)
  simpa [Z, chainSum, supp] using h

/-- **No bound with fixed constants covers all couplings.** Suppose `Z_W ≤ B Z` for every `x < 1`,
on one lattice and one loop that can be filled. Then `B ≥ 1`, up to any `δ` that is a multiple
`#Λ (1 - x)`. In particular `B = κ ^ (2 (Rt + Rx)) ρ ^ (Rt Rx)` with fixed `κ` and `ρ < 1` fails on
large squares. -/
theorem no_uniform_bound (ε : D → T) (Λ : Finset (Plaq T D)) {Rt Rx : ℕ}
    (hfill : ∃ m : Λ → A, bdy (lbd A ε Λ) m = loop A T D Rt Rx) {B : K}
    (hB : ∀ x : K, 0 ≤ x → x < 1 → ZW A ε Λ x Rt Rx ≤ B * Z A ε Λ x) {δ : K} (h0 : 0 < δ)
    (h1 : δ ≤ 1) : 1 - Fintype.card Λ * δ ≤ B := by
  have hx0 : (0 : K) ≤ 1 - δ := sub_nonneg.2 h1
  have h := (cubical_no_decay (A := A) ε Λ hx0 (by linarith) hfill).trans
    (hB (1 - δ) hx0 (by linarith))
  rw [sub_sub_cancel] at h
  exact le_of_mul_le_mul_right h (zero_lt_one.trans_le (one_le_Z ε Λ hx0))

/-! ### Explicit ranges for triality flux `ZMod 3` -/

/-- Dimension 2: the whole range `0 ≤ x ≤ 1`. -/
theorem local_dim_two {ρ : K} (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1) : Local (ZMod 3) K 1 1 ρ 3 where
  x₀_nonneg := zero_le_one
  x₀_le_one := le_rfl
  ρ_nonneg := h0
  ρ_le_one := h1
  one_le_κ := by norm_num
  inner := by rw [ZMod.card]; norm_num
  outer := by rw [ZMod.card]; norm_num

/-- Dimension 3: `x₀ = 1/4`. -/
theorem local_dim_three {x₀ ρ : K} (hx : 4 * x₀ = 1) (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1) :
    Local (ZMod 3) K 3 x₀ ρ 2 where
  x₀_nonneg := by linarith
  x₀_le_one := by linarith
  ρ_nonneg := h0
  ρ_le_one := h1
  one_le_κ := by norm_num
  inner := by
    rw [ZMod.card]
    have e1 : (4 : K) * (1 + (((3 : ℕ) : K) - 1) * x₀) = 6 := by push_cast; linear_combination 2 * hx
    have e2 : (4 : K) * (1 - x₀) = 3 := by linear_combination -hx
    have p1 := congrArg (· ^ 3) e1
    have p2 := congrArg (· ^ 3) e2
    simp only [mul_pow] at p1 p2
    refine le_of_mul_le_mul_left (a := (4 : K) ^ 3) ?_ (by positivity)
    rw [mul_add, p1, p2]; norm_num
  outer := by
    rw [ZMod.card]
    have e1 : (4 : K) * (1 + (((3 : ℕ) : K) - 1) * x₀) = 6 := by push_cast; linear_combination 2 * hx
    have e2 : (4 : K) * (1 - x₀) = 3 := by linear_combination -hx
    have p1 := congrArg (· ^ 4) e1
    have p2 := congrArg (· ^ 4) e2
    simp only [mul_pow] at p1 p2
    refine le_of_mul_le_mul_left (a := (4 : K) ^ 4) ?_ (by positivity)
    rw [mul_add, p1, p2]; norm_num

/-- Dimension 4: `x₀ = 7/50`. -/
theorem local_dim_four {x₀ ρ : K} (hx : 50 * x₀ = 7) (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1) :
    Local (ZMod 3) K 5 x₀ ρ 2 where
  x₀_nonneg := by linarith
  x₀_le_one := by linarith
  ρ_nonneg := h0
  ρ_le_one := h1
  one_le_κ := by norm_num
  inner := by
    rw [ZMod.card]
    have e1 : (50 : K) * (1 + (((3 : ℕ) : K) - 1) * x₀) = 64 := by
      push_cast; linear_combination 2 * hx
    have e2 : (50 : K) * (1 - x₀) = 43 := by linear_combination -hx
    have p1 := congrArg (· ^ 5) e1
    have p2 := congrArg (· ^ 5) e2
    simp only [mul_pow] at p1 p2
    refine le_of_mul_le_mul_left (a := (50 : K) ^ 5) ?_ (by positivity)
    rw [mul_add, p1, p2]; norm_num
  outer := by
    rw [ZMod.card]
    have e1 : (50 : K) * (1 + (((3 : ℕ) : K) - 1) * x₀) = 64 := by
      push_cast; linear_combination 2 * hx
    have e2 : (50 : K) * (1 - x₀) = 43 := by linear_combination -hx
    have p1 := congrArg (· ^ 6) e1
    have p2 := congrArg (· ^ 6) e2
    simp only [mul_pow] at p1 p2
    refine le_of_mul_le_mul_left (a := (50 : K) ^ 6) ?_ (by positivity)
    rw [mul_add, p1, p2]; norm_num

/-- **Triality flux in four dimensions.** For any weight `x = ρ x₀` with `50 x₀ = 7`, on any finite
piece of the 4D lattice. -/
theorem area_law_four_dim (ε : Fin 2 → T) {Λ : Finset (Plaq T (Fin 2))} (hΛ : Ordered Λ)
    {x₀ ρ : K} (hx : 50 * x₀ = 7) (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1) (Rt Rx : ℕ) :
    ZW (ZMod 3) ε Λ (ρ * x₀) Rt Rx ≤
      2 ^ (2 * (Rt + Rx)) * ρ ^ (Rt * Rx) * Z (ZMod 3) ε Λ (ρ * x₀) :=
  cubical_area_law ε hΛ (local_dim_four hx h0 h1) Rt Rx

/-- **Area law from the centre `ℤ/3` alone.** Any positive lattice weight on the 4D lattice whose
plaquette factor is `a + r` with `0 ≤ r ≤ ρ x₀ a`, `50 x₀ = 7`, and any observable of nonzero
triality along the rectangle. The gauge group enters only through `CentreModel`: a positive
functional invariant under multiplying links by central elements of order 3. -/
theorem centre_area_law_four_dim {𝒜 : Type*} [CommRing 𝒜] [PartialOrder 𝒜] [IsOrderedRing 𝒜]
    [Algebra K 𝒜] (ε : Fin 2 → T) {Λ : Finset (Plaq T (Fin 2))} (hΛ : Ordered Λ) {Rt Rx : ℕ}
    {I : 𝒜 →+ K} {a r : Λ → 𝒜} {W : 𝒜} {x₀ ρ D : K} (hx : 50 * x₀ = 7) (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1)
    (m : CentreModel (lbd (ZMod 3) ε Λ) (loop (ZMod 3) T (Fin 2) Rt Rx) I a r W (ρ * x₀) D) :
    |I ((∏ q, (a q + r q)) * W)| ≤
      D * (2 ^ (2 * (Rt + Rx)) * ρ ^ (Rt * Rx)) * I (∏ q, (a q + r q)) := by
  have h := local_dim_four hx h0 h1
  have hI : 0 ≤ I (∏ q, (a q + r q)) := m.I_nonneg _ <| by
    rw [prod_add]
    exact sum_nonneg fun S _ => mul_nonneg (prod_nonneg fun q _ => m.a_nonneg q)
      (prod_nonneg fun q _ => m.r_nonneg q)
  refine (m.centre_area_bound h (fun p e => bd_unit ε p.1 e) (card_star_le ε hΛ)
    fun n hn => area_le ε Λ hn).trans ?_
  refine mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right
    (pow_le_pow_right₀ h.one_le_κ ?_) (pow_nonneg h0 _)) m.D_nonneg) hI
  exact (card_le_card (loop_support Rt Rx)).trans (card_sides_le Rt Rx)

end Bounds

end QOU.StandardModel.CubicalAreaLawVolumeUniform
