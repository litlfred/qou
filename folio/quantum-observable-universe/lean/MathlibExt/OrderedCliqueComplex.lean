import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.LinearAlgebra.Finsupp.Supported
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring

/-!
# The complex of ordered cliques of a relation

Let `r` be a relation on a set `V` and `Y ⊆ V`.  A *simplex* of `Y` is a list of elements of `Y`
that is pairwise related.  The simplices of length `n` span a free `k`-module, and removing one
entry at a time gives the usual alternating boundary map.  Lengths are used in place of degrees,
so the empty list has length `0` and the complex is augmented.

All these complexes live inside the one module `List V →₀ k`, with one boundary map `bdry`.

* `OrderedClique.bdry_bdry`: the boundary map squares to zero.
* `OrderedClique.Acyclic k r Y n`: every cycle of length `n` in `Y` is a boundary in `Y`.
* `OrderedClique.exists_push`: a cycle in `Y` can be moved into `X ⊆ Y` when, for every nonempty
  simplex `σ` of `Y`, the part of `X` related to `σ` is acyclic in the complementary length.
* `OrderedClique.Acyclic.of_push_push`: the two-step version, ending in a cone.

The argument replaces the poset lemmas of W. van der Kallen, *Homology stability for linear
groups*, Invent. Math. 60 (1980), §2.
-/

namespace OrderedClique

open Finsupp

variable {k V : Type*} [CommRing k]

noncomputable section

/-- Put the list `σ` in front of every list. -/
def app (k : Type*) [CommRing k] (σ : List V) : (List V →₀ k) →ₗ[k] (List V →₀ k) :=
  lmapDomain k k (σ ++ ·)

@[simp] theorem app_single (σ l : List V) (c : k) :
    app k σ (single l c) = single (σ ++ l) c := by simp [app]

theorem app_nil (z : List V →₀ k) : app k [] z = z := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | single l c => simp

theorem app_cons (v : V) (σ : List V) (z : List V →₀ k) :
    app k (v :: σ) z = app k [v] (app k σ z) := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | single l c => simp

/-- The boundary of one list: the alternating sum of the lists with one entry removed. -/
def bdryList (k : Type*) [CommRing k] : List V → (List V →₀ k)
  | [] => 0
  | v :: l => single l 1 - app k [v] (bdryList k l)

/-- The boundary map. -/
def bdry (k V : Type*) [CommRing k] : (List V →₀ k) →ₗ[k] (List V →₀ k) :=
  linearCombination k (bdryList k)

theorem bdry_single (l : List V) (c : k) : bdry k V (single l c) = c • bdryList k l := by
  simp [bdry]

theorem bdry_single_nil (c : k) : bdry k V (single [] c) = 0 := by simp [bdry_single, bdryList]

/-- The cone formula. -/
theorem bdry_cons (v : V) (z : List V →₀ k) :
    bdry k V (app k [v] z) = z - app k [v] (bdry k V z) := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]; abel
  | single l c =>
    simp only [app_single, List.cons_append, List.nil_append, bdry_single, bdryList, smul_sub,
      map_smul]
    simp

theorem bdry_bdry (z : List V →₀ k) : bdry k V (bdry k V z) = 0 := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | single l c =>
    rw [bdry_single, map_smul]
    suffices h : bdry k V (bdryList k l) = 0 by rw [h, smul_zero]
    induction l with
    | nil => simp [bdryList]
    | cons v l ih =>
      rw [bdryList, map_sub, bdry_cons, ih, bdry_single]; simp

/-- The boundary of a list only involves its sublists with one entry less. -/
theorem bdryList_mem (l : List V) :
    bdryList k l ∈ supported k k {l' | l'.Sublist l ∧ l'.length + 1 = l.length} := by
  induction l with
  | nil => exact zero_mem _
  | cons v l ih =>
    refine sub_mem (single_mem_supported k _ ⟨List.sublist_cons_self v l, rfl⟩) ?_
    have : (supported k k {l' : List V | l'.Sublist l ∧ l'.length + 1 = l.length}) ≤
        (supported k k {l' : List V | l'.Sublist (v :: l) ∧
          l'.length + 1 = (v :: l).length}).comap (app k [v]) := by
      rw [supported_eq_span_single, Submodule.span_le]
      rintro _ ⟨l', ⟨h1, h2⟩, rfl⟩
      simp only [SetLike.mem_coe, Submodule.mem_comap, app_single]
      exact single_mem_supported k _ ⟨h1.cons₂ v, by simpa using h2⟩
    exact this ih

/-- A linear map sends one supported submodule to another when it does so on single lists. -/
theorem map_mem_of_single {A : Set (List V)} {P : Submodule k (List V →₀ k)}
    (f : (List V →₀ k) →ₗ[k] (List V →₀ k)) (h : ∀ l ∈ A, f (single l 1) ∈ P)
    {z : List V →₀ k} (hz : z ∈ supported k k A) : f z ∈ P := by
  have : supported k k A ≤ P.comap f := by
    rw [supported_eq_span_single, Submodule.span_le]
    rintro _ ⟨l, hl, rfl⟩
    exact h l hl
  exact this hz

theorem bdry_mem {A B : Set (List V)}
    (h : ∀ l ∈ A, ∀ l' : List V, l'.Sublist l → l'.length + 1 = l.length → l' ∈ B)
    {z : List V →₀ k} (hz : z ∈ supported k k A) : bdry k V z ∈ supported k k B := by
  refine map_mem_of_single _ (fun l hl => ?_) hz
  rw [bdry_single, one_smul]
  exact supported_mono (fun l' hl' => h l hl l' hl'.1 hl'.2) (bdryList_mem l)

theorem app_mem {A B : Set (List V)} {σ : List V} (h : ∀ l ∈ A, σ ++ l ∈ B)
    {z : List V →₀ k} (hz : z ∈ supported k k A) : app k σ z ∈ supported k k B :=
  map_mem_of_single _ (fun l hl => by
    rw [app_single]; exact single_mem_supported k _ (h l hl)) hz

/-- The boundary of `σ * z` is `± σ * ∂ z` plus terms where an entry of `σ` was removed. -/
theorem bdry_app (σ : List V) {B : Set (List V)} {z : List V →₀ k}
    (hz : z ∈ supported k k B) :
    bdry k V (app k σ z) - (-1 : k) ^ σ.length • app k σ (bdry k V z) ∈
      supported k k {l | ∃ τ b, τ.length + 1 = σ.length ∧ b ∈ B ∧ l = τ ++ b} := by
  induction σ with
  | nil => simp [app_nil]
  | cons v σ ih =>
    have e : bdry k V (app k (v :: σ) z) -
        (-1 : k) ^ (v :: σ).length • app k (v :: σ) (bdry k V z) =
        app k σ z - app k [v] (bdry k V (app k σ z) -
          (-1 : k) ^ σ.length • app k σ (bdry k V z)) := by
      rw [app_cons v σ z, app_cons v σ (bdry k V z), bdry_cons, map_sub, map_smul,
        List.length_cons, pow_succ]
      simp only [mul_neg, mul_one, neg_smul]; abel
    rw [e]
    refine sub_mem (app_mem (fun b hb => Set.mem_setOf.2 ⟨σ, b, rfl, hb, rfl⟩) hz) (app_mem ?_ ih)
    rintro _ ⟨τ, b, h, hb, rfl⟩
    exact ⟨v :: τ, b, by simpa using h, hb, rfl⟩

variable (r : V → V → Prop)

/-- The simplices of `Y` of length `n`: pairwise related lists of elements of `Y`. -/
def simplices (Y : Set V) (n : ℕ) : Set (List V) :=
  {l | (∀ x ∈ l, x ∈ Y) ∧ l.Pairwise r ∧ l.length = n}

/-- The elements to which all entries of `σ` are related. -/
def link (σ : List V) : Set V := {y | ∀ x ∈ σ, r x y}

variable {r}

theorem simplices_mono {X Y : Set V} (h : X ⊆ Y) (n : ℕ) : simplices r X n ⊆ simplices r Y n :=
  fun _ hl => ⟨fun x hx => h (hl.1 x hx), hl.2⟩

theorem simplices_sublist {Y : Set V} {n : ℕ} {l l' : List V} (hl : l ∈ simplices r Y (n + 1))
    (h : l'.Sublist l) (hn : l'.length + 1 = l.length) : l' ∈ simplices r Y n :=
  ⟨fun x hx => hl.1 x (h.subset hx), hl.2.1.sublist h, by have := hl.2.2; omega⟩

theorem append_mem_simplices {X Y : Set V} (hX : X ⊆ Y) {σ b : List V} {m n : ℕ}
    (hσ : σ ∈ simplices r Y m) (hb : b ∈ simplices r (X ∩ link r σ) n) :
    σ ++ b ∈ simplices r Y (m + n) := by
  refine ⟨fun x hx => ?_, List.pairwise_append.2 ⟨hσ.2.1, hb.2.1, fun x hx y hy => ?_⟩, ?_⟩
  · rcases List.mem_append.1 hx with h | h
    · exact hσ.1 x h
    · exact hX (hb.1 x h).1
  · exact (hb.1 y hy).2 x hx
  · simp [hσ.2.2, hb.2.2]

variable (k r)

/-- Every cycle of length `n` in `Y` is the boundary of a chain in `Y`. -/
def Acyclic (Y : Set V) (n : ℕ) : Prop :=
  ∀ z ∈ supported k k (simplices r Y n), bdry k V z = 0 →
    ∃ w ∈ supported k k (simplices r Y (n + 1)), bdry k V w = z

variable {k r}

/-- The complex of a nonempty set is acyclic in length `0`. -/
theorem acyclic_zero {Y : Set V} {e : V} (he : e ∈ Y) : Acyclic k r Y 0 := by
  intro z hz _
  refine ⟨app k [e] z, app_mem (fun l hl => ?_) hz, ?_⟩
  · obtain rfl : l = [] := List.length_eq_zero_iff.1 hl.2.2
    exact ⟨by simpa using he, by simp, rfl⟩
  · have : bdry k V z ∈ supported k k (∅ : Set (List V)) :=
      bdry_mem (fun l hl l' _ hn => by have := hl.2.2; omega) hz
    rw [supported_empty, Submodule.mem_bot] at this
    rw [bdry_cons, this, map_zero, sub_zero]

/-- A cycle all of whose entries are related to `e` is the boundary of its cone. -/
theorem exists_cone {X Y : Set V} (hXY : X ⊆ Y) {e : V} (he : e ∈ Y) (hX : ∀ y ∈ X, r e y)
    {n : ℕ} {z : List V →₀ k} (hz : z ∈ supported k k (simplices r X n))
    (h0 : bdry k V z = 0) :
    ∃ w ∈ supported k k (simplices r Y (n + 1)), bdry k V w = z := by
  refine ⟨app k [e] z, app_mem (fun l hl => ?_) hz, by rw [bdry_cons, h0]; simp⟩
  refine ⟨?_, List.pairwise_cons.2 ⟨fun y hy => hX y (hl.1 y hy), hl.2.1⟩, by simp [hl.2.2]⟩
  rintro x (_ | ⟨_, hx⟩)
  · exact he
  · exact hXY (hl.1 x hx)

/-! ### Moving a cycle into a subset -/

/-- Lists whose entries from position `m` on lie in `X`. -/
def tailIn (X : Set V) (m : ℕ) : Set (List V) := {l | ∀ x ∈ l.drop m, x ∈ X}

theorem tailIn_sublist {X : Set V} {m : ℕ} {l l' : List V} (hl : l ∈ tailIn X m)
    (h : l'.Sublist l) : l' ∈ tailIn X m := fun x hx => hl x ((h.drop m).subset hx)

/-- The coefficients of the lists that start with `σ`. -/
def part (k : Type*) [CommRing k] (σ : List V) : (List V →₀ k) →ₗ[k] (List V →₀ k) :=
  lcomapDomain (σ ++ ·) (List.append_right_injective σ)

theorem part_apply (σ b : List V) (z : List V →₀ k) : part k σ z b = z (σ ++ b) := rfl

theorem part_app_self (σ : List V) (z : List V →₀ k) : part k σ (app k σ z) = z := by
  ext b
  rw [part_apply]
  exact mapDomain_apply_of_injective (List.append_right_injective σ) z b

theorem part_eq_zero {σ : List V} {B : Set (List V)} {z : List V →₀ k}
    (hz : z ∈ supported k k B) (h : ∀ b, σ ++ b ∉ B) : part k σ z = 0 := by
  ext b
  rw [part_apply]
  exact (mem_supported' k z).1 hz _ (h b)

theorem app_apply_of_ne {σ : List V} {l : List V} (h : ∀ b, σ ++ b ≠ l) (z : List V →₀ k) :
    app k σ z l = 0 :=
  mapDomain_notin_range z l (by rintro ⟨b, hb⟩; exact h b hb)

/-- One step of the push: shorten by one the initial part that may leave `X`. -/
theorem exists_push_step {X Y : Set V} (hX : X ⊆ Y) {n m : ℕ} (hm : m < n)
    (h : ∀ σ ∈ simplices r Y (m + 1), Acyclic k r (X ∩ link r σ) (n - (m + 1)))
    {z : List V →₀ k} (hz : z ∈ supported k k (simplices r Y n ∩ tailIn X (m + 1)))
    (hd : bdry k V z ∈ supported k k (tailIn X 0)) :
    ∃ w ∈ supported k k (simplices r Y (n + 1)),
      z - bdry k V w ∈ supported k k (simplices r Y n ∩ tailIn X m) := by
  -- the initial segments of length `m + 1` whose last entry leaves `X`
  let bad : List V → Prop := fun σ => σ ∈ simplices r Y (m + 1) ∧ ¬ σ ∈ tailIn X m
  have hbad : ∀ σ, bad σ → ∀ b, σ ++ b ∉ tailIn X m := by
    intro σ hσ b hb
    refine hσ.2 fun x hx => hb x ?_
    rw [List.drop_append_of_le_length (by have := hσ.1.2.2; omega)]
    exact List.mem_append_left _ hx
  have hfin : {σ | σ ∈ List.take (m + 1) '' (z.support : Set (List V)) ∧ bad σ}.Finite :=
    (z.support.finite_toSet.image _).subset fun _ h => h.1
  let S : Finset (List V) := hfin.toFinset
  have hSbad : ∀ σ ∈ S, bad σ := fun σ hσ => (hfin.mem_toFinset.1 hσ).2
  let c : List V → (List V →₀ k) := fun σ => part k σ z
  have hc : ∀ σ, bad σ → c σ ∈ supported k k (simplices r (X ∩ link r σ) (n - (m + 1))) := by
    intro σ hσ
    refine (mem_supported' k _).2 fun b hb => ?_
    by_contra hne
    have hl : σ ++ b ∈ simplices r Y n ∩ tailIn X (m + 1) := by
      by_contra hl
      exact hne ((mem_supported' k z).1 hz _ hl)
    have hlen := hσ.1.2.2
    obtain ⟨_, hp, hr⟩ := List.pairwise_append.1 hl.1.2.1
    refine hb ⟨fun x hx => ⟨hl.2 x ?_, fun y hy => hr y hy x hx⟩, hp, ?_⟩
    · rw [← hlen, List.drop_left]; exact hx
    · have := hl.1.2.2
      rw [List.length_append] at this; omega
  -- what is left after removing the bad parts
  let z' := z - ∑ σ ∈ S, app k σ (c σ)
  have hsum : ∀ l, (l.take (m + 1) ∈ S → (∑ σ ∈ S, app k σ (c σ)) l = z l) ∧
      (l.take (m + 1) ∉ S → (∑ σ ∈ S, app k σ (c σ)) l = 0) := by
    intro l
    rw [Finsupp.finset_sum_apply]
    have hne : ∀ σ ∈ S, σ ≠ l.take (m + 1) → app k σ (c σ) l = 0 := by
      intro σ hσ hn
      refine app_apply_of_ne (fun b hb => hn ?_) _
      rw [← hb, ← (hSbad σ hσ).1.2.2, List.take_left]
    refine ⟨fun hl => ?_, fun hl => ?_⟩
    · rw [Finset.sum_eq_single_of_mem _ hl hne]
      conv_lhs => rw [← List.take_append_drop (m + 1) l]
      rw [List.take_append_drop]
      have : app k (l.take (m + 1)) (c (l.take (m + 1))) l =
          part k (l.take (m + 1)) (app k (l.take (m + 1)) (c (l.take (m + 1))))
            (l.drop (m + 1)) := by rw [part_apply, List.take_append_drop]
      rw [this, part_app_self]
      change z (l.take (m + 1) ++ l.drop (m + 1)) = z l
      rw [List.take_append_drop]
    · exact Finset.sum_eq_zero fun σ hσ => hne σ hσ fun e => hl (e ▸ hσ)
  have hz' : z' ∈ supported k k (simplices r Y n ∩ tailIn X m) := by
    refine (mem_supported' k _).2 fun l hl => ?_
    change z l - (∑ σ ∈ S, app k σ (c σ)) l = 0
    by_cases hS : l.take (m + 1) ∈ S
    · rw [(hsum l).1 hS, sub_self]
    · rw [(hsum l).2 hS, sub_zero]
      by_contra hne
      have hlz : l ∈ simplices r Y n ∩ tailIn X (m + 1) := by
        by_contra h'
        exact hne ((mem_supported' k z).1 hz _ h')
      refine hS (hfin.mem_toFinset.2 ⟨⟨l, mem_support_iff.2 hne, rfl⟩, ?_, ?_⟩)
      · have hs := List.take_sublist (m + 1) l
        refine ⟨fun x hx => hlz.1.1 x (hs.subset hx), hlz.1.2.1.sublist hs, ?_⟩
        rw [List.length_take, hlz.1.2.2]; omega
      · intro ht
        refine hl ⟨hlz.1, fun x hx => ?_⟩
        rw [← List.take_append_drop (m + 1) l, List.drop_append_of_le_length
          (by rw [List.length_take, hlz.1.2.2]; omega)] at hx
        rcases List.mem_append.1 hx with hx | hx
        · exact ht x hx
        · exact hlz.2 x hx
  -- removing an entry of `σ` lands in `tailIn X m`
  have htail : ∀ B : Set (List V), (∀ b ∈ B, ∀ x ∈ b, x ∈ X) →
      {l | ∃ τ b, τ.length + 1 = m + 1 ∧ b ∈ B ∧ l = τ ++ b} ⊆ tailIn X m := by
    rintro B hB _ ⟨τ, b, h1, h2, rfl⟩ x hx
    obtain rfl : τ.length = m := by omega
    rw [List.drop_left] at hx
    exact hB b h2 x hx
  -- the bad parts are cycles
  have hcyc : ∀ σ ∈ S, bdry k V (c σ) = 0 := by
    intro σ hσ
    have hσb := hSbad σ hσ
    have hrest : bdry k V z - ∑ τ ∈ S, (-1 : k) ^ (m + 1) • app k τ (bdry k V (c τ)) ∈
        supported k k (tailIn X m) := by
      have e : bdry k V z - ∑ τ ∈ S, (-1 : k) ^ (m + 1) • app k τ (bdry k V (c τ)) =
          bdry k V z' + ∑ τ ∈ S, (bdry k V (app k τ (c τ)) -
            (-1 : k) ^ (m + 1) • app k τ (bdry k V (c τ))) := by
        rw [Finset.sum_sub_distrib, map_sub, map_sum]; abel
      rw [e]
      refine add_mem (bdry_mem (fun l hl l' h1 _ => tailIn_sublist hl.2 h1) hz')
        (sum_mem fun τ hτ => ?_)
      have hτb := hSbad τ hτ
      have := bdry_app τ (hc τ hτb)
      rw [hτb.1.2.2] at this
      exact supported_mono (htail (simplices r (X ∩ link r τ) (n - (m + 1))) fun b hb x hx => (hb.1 x hx).1) this
    have h1 := part_eq_zero hrest (hbad σ hσb)
    have h2 : part k σ (bdry k V z) = 0 := by
      have : tailIn X 0 ⊆ tailIn X m := fun l hl x hx => hl x (List.mem_of_mem_drop hx)
      exact part_eq_zero (supported_mono this hd) (hbad σ hσb)
    rw [map_sub, h2, zero_sub, neg_eq_zero, map_sum, Finset.sum_eq_single_of_mem σ hσ,
      map_smul, part_app_self] at h1
    · have h3 := congrArg (fun y => (-1 : k) ^ (m + 1) • y) h1
      simpa [smul_smul, ← mul_pow] using h3
    · intro τ hτ hne
      rw [map_smul]
      convert smul_zero _
      ext b
      rw [part_apply]
      refine app_apply_of_ne (fun b' hb' => hne ?_) _
      exact List.append_inj_left hb' ((hSbad τ hτ).1.2.2.trans hσb.1.2.2.symm)
  -- fill them
  choose! f hf hf' using fun σ (hσ : σ ∈ S) => h σ (hSbad σ hσ).1 (c σ) (hc σ (hSbad σ hσ))
    (hcyc σ hσ)
  have hn : m + 1 + (n - (m + 1) + 1) = n + 1 := by omega
  have hw : (-1 : k) ^ (m + 1) • ∑ σ ∈ S, app k σ (f σ) ∈
      supported k k (simplices r Y (n + 1)) := by
    refine Submodule.smul_mem _ _ (sum_mem fun σ hσ => app_mem (fun b hb => ?_) (hf σ hσ))
    rw [← hn]
    exact append_mem_simplices hX (hSbad σ hσ).1 hb
  refine ⟨_, hw, ?_⟩
  have hmem : z - bdry k V ((-1 : k) ^ (m + 1) • ∑ σ ∈ S, app k σ (f σ)) ∈
      supported k k (simplices r Y n) :=
    sub_mem (supported_mono Set.inter_subset_left hz)
      (bdry_mem (fun l hl l' h1 h2 => simplices_sublist hl h1 h2) hw)
  rw [supported_inter]
  refine ⟨hmem, ?_⟩
  have e : z - bdry k V ((-1 : k) ^ (m + 1) • ∑ σ ∈ S, app k σ (f σ)) =
      z' - (-1 : k) ^ (m + 1) • ∑ σ ∈ S, (bdry k V (app k σ (f σ)) -
        (-1 : k) ^ (m + 1) • app k σ (bdry k V (f σ))) := by
    have e1 : ∑ σ ∈ S, app k σ (bdry k V (f σ)) = ∑ σ ∈ S, app k σ (c σ) :=
      Finset.sum_congr rfl fun σ hσ => by rw [hf' σ hσ]
    rw [Finset.sum_sub_distrib, ← Finset.smul_sum, e1, smul_sub, smul_smul, ← mul_pow, map_smul,
      map_sum]
    simp only [mul_neg, mul_one, neg_neg, one_pow, one_smul, z']; abel
  rw [e]
  refine sub_mem (supported_mono Set.inter_subset_right hz')
    (Submodule.smul_mem _ _ (sum_mem fun σ hσ => ?_))
  have hσb := hSbad σ hσ
  have := bdry_app σ (hf σ hσ)
  rw [hσb.1.2.2] at this
  exact supported_mono (htail (simplices r (X ∩ link r σ) (n - (m + 1) + 1)) fun b hb x hx => (hb.1 x hx).1) this

/-- **Moving a cycle into a subset.**  Let `X ⊆ Y`.  If for every nonempty simplex `σ` of `Y` of
length at most `n` the part of `X` related to `σ` is acyclic in length `n - |σ|`, then every chain
of length `n` in `Y` with boundary in `X` is homologous to a chain in `X`. -/
theorem exists_push {X Y : Set V} (hX : X ⊆ Y) {n : ℕ}
    (h : ∀ m, 1 ≤ m → m ≤ n → ∀ σ ∈ simplices r Y m, Acyclic k r (X ∩ link r σ) (n - m))
    {z : List V →₀ k} (hz : z ∈ supported k k (simplices r Y n))
    (hd : bdry k V z ∈ supported k k (tailIn X 0)) :
    ∃ w ∈ supported k k (simplices r Y (n + 1)),
      z - bdry k V w ∈ supported k k (simplices r X n) := by
  have key : ∀ m ≤ n, ∃ w ∈ supported k k (simplices r Y (n + 1)),
      z - bdry k V w ∈ supported k k (simplices r Y n ∩ tailIn X (n - m)) := by
    intro m
    induction m with
    | zero =>
      refine fun _ => ⟨0, zero_mem _, ?_⟩
      rw [map_zero, sub_zero]
      have : simplices r Y n ⊆ simplices r Y n ∩ tailIn X (n - 0) := by
        refine fun l hl => ⟨hl, fun x hx => ?_⟩
        rw [Nat.sub_zero, ← hl.2.2, List.drop_length] at hx
        exact absurd hx List.not_mem_nil
      exact supported_mono this hz
    | succ m ih =>
      intro hm
      obtain ⟨w, hw, hzw⟩ := ih (by omega)
      have e : n - m = n - (m + 1) + 1 := by omega
      rw [e] at hzw
      obtain ⟨w', hw', hzw'⟩ := exists_push_step hX (m := n - (m + 1)) (by omega)
        (fun σ hσ => h _ (by omega) (by omega) σ hσ) hzw
        (by rw [map_sub, bdry_bdry, sub_zero]; exact hd)
      refine ⟨w + w', add_mem hw hw', ?_⟩
      rwa [map_add, ← sub_sub]
  obtain ⟨w, hw, hzw⟩ := key n le_rfl
  have : simplices r Y n ∩ tailIn X (n - n) ⊆ simplices r X n :=
    fun l hl => ⟨fun x hx => hl.2 x (by simpa using hx), hl.1.2⟩
  exact ⟨w, hw, supported_mono this hzw⟩

/-- Two pushes followed by a cone.  Here `X₂ ⊆ X₁ ⊆ Y` and `e ∈ Y` is related to all of `X₂`. -/
theorem Acyclic.of_push_push {X₂ X₁ Y : Set V} (h₂₁ : X₂ ⊆ X₁) (h₁ : X₁ ⊆ Y) {e : V} (he : e ∈ Y)
    (hX : ∀ y ∈ X₂, r e y) {n : ℕ}
    (H₁ : ∀ m, 1 ≤ m → m ≤ n → ∀ σ ∈ simplices r Y m, Acyclic k r (X₁ ∩ link r σ) (n - m))
    (H₂ : ∀ m, 1 ≤ m → m ≤ n → ∀ σ ∈ simplices r X₁ m, Acyclic k r (X₂ ∩ link r σ) (n - m)) :
    Acyclic k r Y n := by
  intro z hz h0
  obtain ⟨w₁, hw₁, hz₁⟩ := exists_push h₁ H₁ hz (by rw [h0]; exact zero_mem _)
  have h01 : bdry k V (z - bdry k V w₁) = 0 := by rw [map_sub, h0, bdry_bdry, sub_zero]
  obtain ⟨w₂, hw₂, hz₂⟩ := exists_push h₂₁ H₂ hz₁ (by rw [h01]; exact zero_mem _)
  have h02 : bdry k V (z - bdry k V w₁ - bdry k V w₂) = 0 := by
    rw [map_sub, h01, bdry_bdry, sub_zero]
  obtain ⟨w₃, hw₃, hz₃⟩ := exists_cone (h₂₁.trans h₁) he hX hz₂ h02
  refine ⟨w₁ + w₂ + w₃,
    add_mem (add_mem hw₁ (supported_mono (simplices_mono h₁ _) hw₂)) hw₃, ?_⟩
  rw [map_add, map_add, hz₃]; abel

end

end OrderedClique
