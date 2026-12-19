import QOU.Observations.QCltMarkovTreeBound
import MathlibExt.ListSorted

/-!
# The tree-graph bound for the Temperley–Lieb word cumulants

This file proves `QOU.Observations.QCltMarkovTreeBound.TreeGraphBound T` for every Markov tower
`T`, so the FMN-shaped cumulant bound `abs_kap_mom_le_fmn_of_treeGraphBound` holds
unconditionally (`abs_kap_mom_le_fmn`). The constant is the one `TreeGraphBound` states:
`|κ(v)| ≤ 2^s · A^{s+1} · #trees(v)`.

Route.

1. *Exponential formula* (section `Exp`). The set-partition exponential `E φ`, defined by the
   least-element recursion, does not depend on the pivot (`E_pivot`), is multiplicative under
   set convolution (`conv_E`), and `E κ ⋆ E (−κ) = δ_∅` (`E_neg_conv`).
2. *Cluster expansion* (section `Cluster`). If `m = E κ` and `m` factorises across sets with no
   edge between them, then `κ(V) = Σ_{C₀ ∋ r connected} m(C₀) · E(φ_{C₀})(V ∖ C₀)` for every root
   `r ∈ V` (`kap_cluster`).
3. *Counting* (section `Forest`). By induction on `|V|`, `|κ(V)| ≤ A^{|V|} · #PP(V, r)`, where
   `PP(V, r)` is the set of spanning trees of `V` rooted at `r`, each with a subset of its
   non-root vertices (`kap_bound`). The induction glues forests hanging from `C₀` onto a tree
   of `C₀` (`top_tree`, `top_count`). So `#PP = #trees · 2^{|V|−1}`, which gives the FMN
   factor `2^s`.
4. *The Temperley–Lieb words* (section `Concrete`). The ordered cumulant `cum` of a word is
   the set cumulant of the moments of its sub-words (`mS_eq_E`). Those moments factorise
   across non-adjacent letters by `M_factor` at a gap index (`mS_fac`), and are bounded by
   `abs_M_le`.
-/

namespace QOU.Observations.QCltMarkovTreeGraph

open Finset

section Exp

variable {α K : Type*} [LinearOrder α] [CommRing K]

/-- Subsets of `S` containing `x`. -/
def piv (S : Finset α) (x : α) : Finset (Finset α) := S.powerset.filter (fun B => x ∈ B)

theorem mem_piv {S B : Finset α} {x : α} : B ∈ piv S x ↔ B ⊆ S ∧ x ∈ B := by
  simp [piv]

/-- The set-partition exponential `E φ S = Σ_π Π_{B∈π} φ(B)`, by the least-element recursion. -/
noncomputable def E (φ : Finset α → K) (S : Finset α) : K :=
  if h : S.Nonempty then
    ∑ B ∈ (piv S (S.min' h)).attach, φ B.1 * E φ (S \ B.1)
  else 1
termination_by S.card
decreasing_by
  have hB := mem_piv.mp B.2
  exact card_lt_card (sdiff_ssubset hB.1 ⟨_, hB.2⟩)

theorem E_of_nonempty (φ : Finset α → K) {S : Finset α} (h : S.Nonempty) :
    E φ S = ∑ B ∈ piv S (S.min' h), φ B * E φ (S \ B) := by
  rw [E, dif_pos h]
  exact sum_attach (piv S (S.min' h)) (fun B => φ B * E φ (S \ B))

theorem E_empty (φ : Finset α → K) : E φ ∅ = 1 := by
  rw [E, dif_neg (by simp)]

/-- **Pivot-freedom**: the recursion holds at every element of `S`. -/
theorem E_pivot (φ : Finset α → K) : ∀ (S : Finset α) (x : α), x ∈ S →
    E φ S = ∑ B ∈ piv S x, φ B * E φ (S \ B) := by
  intro S
  induction S using Finset.strongInduction with
  | H S ih =>
    intro x hx
    have hne : S.Nonempty := ⟨x, hx⟩
    rw [E_of_nonempty φ hne]
    set y := S.min' hne with hy
    have hyS : y ∈ S := min'_mem S hne
    rcases eq_or_ne x y with hxy | hxy
    · rw [hxy]
    rw [← sum_filter_add_sum_filter_not (piv S y) (fun B => x ∈ B),
      ← sum_filter_add_sum_filter_not (piv S x) (fun B => y ∈ B)]
    have h1 : (piv S y).filter (fun B => x ∈ B) = (piv S x).filter (fun B => y ∈ B) := by
      ext B; simp only [mem_filter, mem_piv]; tauto
    rw [h1]
    congr 1
    have e1 : ∀ B ∈ (piv S y).filter (fun B => x ∉ B), φ B * E φ (S \ B)
        = ∑ B' ∈ piv (S \ B) x, φ B * (φ B' * E φ ((S \ B) \ B')) := by
      intro B hB
      simp only [mem_filter, mem_piv] at hB
      rw [ih (S \ B) (sdiff_ssubset hB.1.1 ⟨_, hB.1.2⟩) x (mem_sdiff.mpr ⟨hx, hB.2⟩), mul_sum]
    have e2 : ∀ B' ∈ (piv S x).filter (fun B => y ∉ B), φ B' * E φ (S \ B')
        = ∑ B ∈ piv (S \ B') y, φ B * (φ B' * E φ ((S \ B) \ B')) := by
      intro B' hB'
      simp only [mem_filter, mem_piv] at hB'
      rw [ih (S \ B') (sdiff_ssubset hB'.1.1 ⟨_, hB'.1.2⟩) y (mem_sdiff.mpr ⟨hyS, hB'.2⟩),
        mul_sum]
      refine sum_congr rfl (fun B _ => ?_)
      rw [sdiff_sdiff_comm]; ring
    rw [sum_congr rfl e1, sum_congr rfl e2]
    refine sum_comm' (fun B B' => ?_)
    simp only [mem_filter, mem_piv, subset_sdiff]
    constructor
    · rintro ⟨⟨⟨hBS, hyB⟩, hxB⟩, ⟨hB'S, hdis⟩, hxB'⟩
      exact ⟨⟨⟨hBS, hdis.symm⟩, hyB⟩, ⟨hB'S, hxB'⟩, fun h => Finset.disjoint_left.mp hdis h hyB⟩
    · rintro ⟨⟨⟨hBS, hdis⟩, hyB⟩, ⟨hB'S, hxB'⟩, hyB'⟩
      exact ⟨⟨⟨hBS, hyB⟩, fun h => Finset.disjoint_left.mp hdis h hxB'⟩, ⟨hB'S, hdis.symm⟩, hxB'⟩

theorem sum_filter_superset (f : Finset α → K) {B S : Finset α} (h : B ⊆ S) :
    ∑ C ∈ S.powerset.filter (fun C => B ⊆ C), f C = ∑ D ∈ (S \ B).powerset, f (B ∪ D) := by
  refine sum_nbij' (fun C => C \ B) (fun D => B ∪ D) ?_ ?_ ?_ ?_ ?_ <;>
    simp only [mem_filter, mem_powerset]
  · intro C hC
    exact sdiff_subset_sdiff hC.1 (subset_refl B)
  · intro D hD
    exact ⟨union_subset h (hD.trans sdiff_subset), subset_union_left⟩
  · intro C hC
    exact union_sdiff_of_subset hC.2
  · intro D hD
    rw [union_sdiff_left, sdiff_eq_self_of_disjoint]
    exact (disjoint_of_subset_left hD sdiff_disjoint)
  · intro C hC
    rw [union_sdiff_of_subset hC.2]

/-- Subset convolution. -/
def conv (f g : Finset α → K) (S : Finset α) : K := ∑ C ∈ S.powerset, f C * g (S \ C)

/-- Expanding the `E`-factor of a convolution at a pivot `r`. -/
theorem sum_piv_E_mul (φ F : Finset α → K) (V : Finset α) (r : α) :
    ∑ C ∈ piv V r, E φ C * F (V \ C)
      = ∑ B ∈ piv V r, φ B * conv (E φ) F (V \ B) := by
  have e1 : ∀ C ∈ piv V r, E φ C * F (V \ C)
      = ∑ B ∈ piv C r, φ B * (E φ (C \ B) * F (V \ C)) := by
    intro C hC
    rw [E_pivot φ C r (mem_piv.mp hC).2, sum_mul]
    exact sum_congr rfl (fun _ _ => by ring)
  rw [sum_congr rfl e1]
  rw [sum_comm' (t' := piv V r) (s' := fun B => V.powerset.filter (fun C => B ⊆ C))]
  · refine sum_congr rfl (fun B hB => ?_)
    rw [sum_filter_superset _ (mem_piv.mp hB).1, conv, mul_sum]
    refine sum_congr rfl (fun D hD => ?_)
    have hD' := mem_powerset.mp hD
    have hdis : Disjoint B D := disjoint_of_subset_right hD' disjoint_sdiff
    rw [union_sdiff_left, sdiff_eq_self_of_disjoint hdis.symm, sdiff_sdiff_left]; rfl
  · intro C B
    simp only [mem_piv, mem_filter, mem_powerset]
    constructor
    · rintro ⟨⟨hCV, -⟩, hBC, hrB⟩; exact ⟨⟨hCV, hBC⟩, hBC.trans hCV, hrB⟩
    · rintro ⟨⟨hCV, hBC⟩, -, hrB⟩; exact ⟨⟨hCV, hBC hrB⟩, hBC, hrB⟩

/-- **The exponential formula**: `E φ ⋆ E ψ = E (φ + ψ)`. -/
theorem conv_E (φ ψ : Finset α → K) : ∀ S, conv (E φ) (E ψ) S = E (φ + ψ) S := by
  intro S
  induction S using Finset.strongInduction with
  | H S ih =>
    rcases S.eq_empty_or_nonempty with rfl | hne
    · simp [conv, E_empty]
    obtain ⟨x, hx⟩ := hne
    rw [E_pivot (φ + ψ) S x hx, conv, ← sum_filter_add_sum_filter_not S.powerset (fun C => x ∈ C)]
    have hp : S.powerset.filter (fun C => x ∈ C) = piv S x := rfl
    rw [hp, sum_piv_E_mul]
    have e2 : ∀ C ∈ S.powerset.filter (fun C => x ∉ C), E φ C * E ψ (S \ C)
        = ∑ B ∈ piv (S \ C) x, ψ B * (E φ C * E ψ ((S \ B) \ C)) := by
      intro C hC
      simp only [mem_filter, mem_powerset] at hC
      rw [E_pivot ψ (S \ C) x (mem_sdiff.mpr ⟨hx, hC.2⟩), mul_sum]
      refine sum_congr rfl (fun B _ => ?_)
      rw [sdiff_sdiff_comm]; ring
    rw [sum_congr rfl e2]
    rw [sum_comm' (t' := piv S x) (s' := fun B => (S \ B).powerset)]
    · rw [← sum_add_distrib]
      refine sum_congr rfl (fun B hB => ?_)
      have hBS := mem_piv.mp hB
      have hlt : S \ B ⊂ S := sdiff_ssubset hBS.1 ⟨_, hBS.2⟩
      rw [← mul_sum, ← ih _ hlt, Pi.add_apply, add_mul]
      rfl
    · intro C B
      simp only [mem_piv, mem_filter, mem_powerset, subset_sdiff]
      constructor
      · rintro ⟨⟨hCS, hxC⟩, ⟨hBS, hdis⟩, hxB⟩; exact ⟨⟨hCS, hdis.symm⟩, hBS, hxB⟩
      · rintro ⟨⟨hCS, hdis⟩, hBS, hxB⟩
        exact ⟨⟨hCS, fun h => Finset.disjoint_left.mp hdis h hxB⟩, ⟨hBS, hdis.symm⟩, hxB⟩

theorem E_zero_of_nonempty {S : Finset α} (h : S.Nonempty) : E (0 : Finset α → K) S = 0 := by
  rw [E_of_nonempty _ h]; simp

/-- Locality: `E φ S` depends only on `φ` on subsets of `S`. -/
theorem E_congr {φ ψ : Finset α → K} : ∀ S : Finset α, (∀ B ⊆ S, φ B = ψ B) → E φ S = E ψ S := by
  intro S
  induction S using Finset.strongInduction with
  | H S ih =>
    intro h
    rcases S.eq_empty_or_nonempty with rfl | hne
    · simp [E_empty]
    rw [E_of_nonempty _ hne, E_of_nonempty _ hne]
    refine sum_congr rfl (fun B hB => ?_)
    have hBS := mem_piv.mp hB
    rw [h B hBS.1, ih _ (sdiff_ssubset hBS.1 ⟨_, hBS.2⟩) (fun B' hB' => h B' (hB'.trans sdiff_subset))]

theorem E_eq_zero_of {φ : Finset α → K} {S : Finset α} {y : α} (hy : y ∈ S)
    (h : ∀ B ⊆ S, y ∈ B → φ B = 0) : E φ S = 0 := by
  rw [E_pivot φ S y hy]
  exact sum_eq_zero (fun B hB => by rw [h B (mem_piv.mp hB).1 (mem_piv.mp hB).2, zero_mul])

theorem sum_pairs (g : Finset α → Finset α → K) (U : Finset α) :
    ∑ A ∈ U.powerset, ∑ B ∈ (U \ A).powerset, g A B
      = ∑ D ∈ U.powerset, ∑ A ∈ D.powerset, g A (D \ A) := by
  rw [sum_comm' (t' := U.powerset) (s' := fun A => U.powerset.filter (fun D => A ⊆ D))
    (t := fun D => D.powerset) (s := U.powerset)]
  · refine sum_congr rfl (fun A hA => ?_)
    rw [sum_filter_superset _ (mem_powerset.mp hA)]
    refine sum_congr rfl (fun B hB => ?_)
    rw [union_sdiff_left, sdiff_eq_self_of_disjoint
      (disjoint_of_subset_left (mem_powerset.mp hB) sdiff_disjoint)]
  · intro D A
    simp only [mem_powerset, mem_filter]
    constructor
    · rintro ⟨hDU, hAD⟩; exact ⟨⟨hDU, hAD⟩, hAD.trans hDU⟩
    · rintro ⟨⟨hDU, hAD⟩, -⟩; exact ⟨hDU, hAD⟩

theorem E_neg_conv (κ : Finset α → K) (S : Finset α) :
    conv (E κ) (E (-κ)) S = if S = ∅ then 1 else 0 := by
  rw [conv_E]
  have : κ + -κ = 0 := by funext B; simp
  rw [this]
  split_ifs with h
  · rw [h, E_empty]
  · exact E_zero_of_nonempty (nonempty_iff_ne_empty.mpr h)

end Exp

/-! ## Cluster expansion at a root -/

section Cluster

open Classical

variable {α K : Type*} [Fintype α] [LinearOrder α] [CommRing K] (R : α → α → Prop)

/-- A spanning tree of `D` rooted at `r`, as a parent function equal to the identity off `D`. -/
def IsTree (D : Finset α) (r : α) (f : α → α) : Prop :=
  f r = r ∧ (∀ p, p ∉ D → f p = p) ∧ (∀ p ∈ D, f p ∈ D) ∧ (∀ p ∈ D, ∃ k : ℕ, f^[k] p = r) ∧
    ∀ p ∈ D, p ≠ r → R (f p) p

/-- `D` is connected through `r`: it has a spanning tree rooted at `r`. -/
def Conn (D : Finset α) (r : α) : Prop := ∃ f, IsTree R D r f

/-- No edge from `X` to `Y`. -/
def NoAdj (X Y : Finset α) : Prop := ∀ p ∈ X, ∀ q ∈ Y, ¬ R p q

theorem iterate_agree {f g : α → α} {I : Finset α} (hI : ∀ x ∈ I, f x ∈ I)
    (hfg : ∀ x ∈ I, g x = f x) : ∀ (k : ℕ), ∀ x ∈ I, g^[k] x = f^[k] x ∧ f^[k] x ∈ I
  | 0, x, hx => ⟨rfl, hx⟩
  | k + 1, x, hx => by
    obtain ⟨h1, h2⟩ := iterate_agree hI hfg k (f x) (hI x hx)
    simp only [Function.iterate_succ_apply]
    rw [hfg x hx]
    exact ⟨h1, h2⟩

theorem iterate_mem {f : α → α} {I : Finset α} (hI : ∀ x ∈ I, f x ∈ I) :
    ∀ (k : ℕ), ∀ x ∈ I, f^[k] x ∈ I :=
  fun k x hx => (iterate_agree hI (fun _ _ => rfl) k x hx).2

theorem isTree_singleton (r : α) : IsTree R {r} r id := by
  refine ⟨rfl, fun _ _ => rfl, fun p hp => hp, fun p hp => ⟨0, by simpa using hp⟩, ?_⟩
  intro p hp hpr; exact absurd (mem_singleton.mp hp) hpr

theorem isTree_insert {D : Finset α} {r p q : α} {f : α → α} (hf : IsTree R D r f) (hr : r ∈ D)
    (hq : q ∉ D) (hp : p ∈ D) (hpq : R p q) : IsTree R (insert q D) r (Function.update f q p) := by
  obtain ⟨h0, hout, hin, hreach, hadj⟩ := hf
  have hrq : r ≠ q := fun h => hq (h ▸ hr)
  have hagree : ∀ x ∈ D, Function.update f q p x = f x := fun x hx =>
    Function.update_of_ne (fun h => hq (by rw [← h]; exact hx)) _ _
  refine ⟨by rw [Function.update_of_ne hrq]; exact h0, fun x hx => ?_, fun x hx => ?_,
    fun x hx => ?_, fun x hx hxr => ?_⟩
  · rw [mem_insert, not_or] at hx
    rw [Function.update_of_ne hx.1]; exact hout x hx.2
  · rcases mem_insert.mp hx with rfl | hx
    · rw [Function.update_self]; exact mem_insert_of_mem hp
    · rw [hagree x hx]; exact mem_insert_of_mem (hin x hx)
  · have key : ∀ y ∈ D, ∃ k : ℕ, (Function.update f q p)^[k] y = r := by
      intro y hy
      obtain ⟨k, hk⟩ := hreach y hy
      exact ⟨k, ((iterate_agree hin hagree k y hy).1).trans hk⟩
    rcases mem_insert.mp hx with rfl | hx
    · obtain ⟨k, hk⟩ := key p hp
      exact ⟨k + 1, by rw [Function.iterate_succ_apply, Function.update_self]; exact hk⟩
    · exact key x hx
  · rcases mem_insert.mp hx with rfl | hx
    · rw [Function.update_self]; exact hpq
    · rw [hagree x hx]; exact hadj x hx hxr

/-- A connected set through `r` inside `C` lies in every `r`-containing part of `C` with no
edge out to the rest. -/
theorem subset_of_conn {C C0 C1 : Finset α} {r : α} (h0 : Conn R C0 r) (h0C : C0 ⊆ C)
    (hr1 : r ∈ C1) (hna : NoAdj R C1 (C \ C1)) : C0 ⊆ C1 := by
  obtain ⟨f, -, -, hin, hreach, hadj⟩ := h0
  have key : ∀ k : ℕ, ∀ p ∈ C0, f^[k] p = r → p ∈ C1 := by
    intro k
    induction k with
    | zero => intro p _ hp; simp only [Function.iterate_zero, id_eq] at hp; exact hp ▸ hr1
    | succ k ih =>
      intro p hp hk
      rw [Function.iterate_succ_apply] at hk
      have hfp := ih (f p) (hin p hp) hk
      by_contra hp1
      by_cases hpr : p = r
      · exact hp1 (hpr ▸ hr1)
      exact hna (f p) hfp p (mem_sdiff.mpr ⟨h0C hp, hp1⟩) (hadj p hp hpr)
  intro p hp
  obtain ⟨k, hk⟩ := hreach p hp
  exact key k p hp hk

/-- The cluster of `r` in `C`. -/
theorem exists_comp {C : Finset α} {r : α} (hr : r ∈ C) :
    ∃ C0, C0 ⊆ C ∧ r ∈ C0 ∧ Conn R C0 r ∧ NoAdj R C0 (C \ C0) := by
  have hne : (C.powerset.filter (fun D => r ∈ D ∧ Conn R D r)).Nonempty :=
    ⟨{r}, mem_filter.mpr ⟨mem_powerset.mpr (singleton_subset_iff.mpr hr), mem_singleton_self r,
      ⟨id, isTree_singleton R r⟩⟩⟩
  obtain ⟨D, hD, hmax⟩ := exists_max_image _ card hne
  simp only [mem_filter, mem_powerset] at hD
  obtain ⟨hDC, hrD, f, hf⟩ := hD
  refine ⟨D, hDC, hrD, ⟨f, hf⟩, fun p hp q hq hpq => ?_⟩
  obtain ⟨hqC, hqD⟩ := mem_sdiff.mp hq
  have := hmax (insert q D) (mem_filter.mpr ⟨mem_powerset.mpr (insert_subset hqC hDC),
    mem_insert_of_mem hrD, ⟨_, isTree_insert R hf hrD hqD hp hpq⟩⟩)
  rw [card_insert_of_notMem hqD] at this
  omega

/-- The chosen cluster of `r` in `C`. -/
noncomputable def comp (C : Finset α) (r : α) : Finset α :=
  if h : r ∈ C then Classical.choose (exists_comp R h) else ∅

theorem comp_spec {C : Finset α} {r : α} (h : r ∈ C) :
    comp R C r ⊆ C ∧ r ∈ comp R C r ∧ Conn R (comp R C r) r ∧ NoAdj R (comp R C r) (C \ comp R C r) := by
  rw [comp, dif_pos h]; exact Classical.choose_spec (exists_comp R h)

theorem comp_eq {C C0 : Finset α} {r : α} (h0C : C0 ⊆ C) (hr : r ∈ C0) (hc : Conn R C0 r)
    (hna : NoAdj R C0 (C \ C0)) : comp R C r = C0 := by
  obtain ⟨h1, h2, h3, h4⟩ := comp_spec R (h0C hr)
  exact Subset.antisymm (subset_of_conn R h3 h1 hr hna) (subset_of_conn R hc h0C h2 h4)

/-- The vertices outside `C0` with no edge from `C0`. -/
noncomputable def Ufree (V C0 : Finset α) : Finset α := (V \ C0).filter (fun q => ∀ p ∈ C0, ¬ R p q)

/-- Splitting a set containing `r` into the cluster of `r` and the rest. -/
theorem sum_piv_comp (F : Finset α → K) (V : Finset α) (r : α) :
    ∑ C ∈ piv V r, F C = ∑ C0 ∈ (piv V r).filter (fun C0 => Conn R C0 r),
      ∑ C' ∈ (Ufree R V C0).powerset, F (C0 ∪ C') := by
  rw [sum_sigma']
  symm
  refine sum_nbij' (fun x => x.1 ∪ x.2) (fun C => ⟨comp R C r, C \ comp R C r⟩) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨C0, C'⟩ hx
    simp only [mem_sigma, mem_filter, mem_piv, mem_powerset,
      Ufree] at hx
    simp only [mem_piv]
    exact ⟨union_subset hx.1.1.1 (fun q hq => (mem_sdiff.mp (mem_filter.mp (hx.2 hq)).1).1),
      mem_union_left _ hx.1.1.2⟩
  · intro C hC
    simp only [mem_piv] at hC
    obtain ⟨h1, h2, h3, h4⟩ := comp_spec R hC.2
    simp only [mem_sigma, mem_filter, mem_piv, mem_powerset, Ufree]
    refine ⟨⟨⟨h1.trans hC.1, h2⟩, h3⟩, fun q hq => mem_filter.mpr ⟨?_, fun p hp => h4 p hp q hq⟩⟩
    exact mem_sdiff.mpr ⟨hC.1 (mem_sdiff.mp hq).1, (mem_sdiff.mp hq).2⟩
  · rintro ⟨C0, C'⟩ hx
    simp only [mem_sigma, mem_filter, mem_piv, mem_powerset,
      Ufree] at hx
    have hdis : Disjoint C0 C' := by
      rw [Finset.disjoint_left]
      intro q hq0 hq'
      exact (mem_sdiff.mp (mem_filter.mp (hx.2 hq')).1).2 hq0
    have hsd : (C0 ∪ C') \ C0 = C' := by
      rw [union_sdiff_left, sdiff_eq_self_of_disjoint hdis.symm]
    have hc : comp R (C0 ∪ C') r = C0 := by
      refine comp_eq R subset_union_left hx.1.1.2 hx.1.2 ?_
      rw [hsd]
      intro p hp q hq
      exact (mem_filter.mp (hx.2 hq)).2 p hp
    simp only [hc, hsd]
  · intro C hC
    simp only [mem_piv] at hC
    exact union_sdiff_of_subset (comp_spec R hC.2).1
  · intro x _; rfl

/-- The part of the inverse-exponential weight that is attached to `C0`. -/
noncomputable def phi (κ : Finset α → K) (C0 Q : Finset α) : K :=
  if ∃ q ∈ Q, ∃ p ∈ C0, R p q then -κ Q else 0

variable {m κ : Finset α → K}

/-- **Root expansion.** `κ(V) = Σ_{C ∋ r} m(C) · E(−κ)(V ∖ C)`. -/
theorem kap_root (hmE : ∀ S, m S = E κ S) {V : Finset α} {r : α} (hr : r ∈ V) :
    κ V = ∑ C ∈ piv V r, m C * E (-κ) (V \ C) := by
  simp only [hmE]
  rw [sum_piv_E_mul]
  simp only [E_neg_conv]
  rw [sum_eq_single V]
  · simp
  · intro B hB hBV
    have : V \ B ≠ ∅ := by
      intro h
      exact hBV (Subset.antisymm (mem_piv.mp hB).1 (sdiff_eq_empty_iff_subset.mp h))
    simp [this]
  · intro h; exact absurd (mem_piv.mpr ⟨subset_refl V, hr⟩) h

theorem inner_eq (hmE : ∀ S, m S = E κ S) (V C0 : Finset α) :
    ∑ C' ∈ (Ufree R V C0).powerset, m C' * E (-κ) ((V \ C0) \ C') = E (phi R κ C0) (V \ C0) := by
  set W := V \ C0
  set U := Ufree R V C0
  have hUW : U ⊆ W := filter_subset _ _
  set ψ : Finset α → K := fun Q => if Q ⊆ U then -κ Q else 0
  have hsplit : ∀ Q ⊆ W, (-κ) Q = (ψ + phi R κ C0) Q := by
    intro Q hQ
    simp only [Pi.add_apply, ψ, phi]
    by_cases hQU : Q ⊆ U
    · have : ¬ ∃ q ∈ Q, ∃ p ∈ C0, R p q := by
        rintro ⟨q, hq, p, hp, hpq⟩
        exact (mem_filter.mp (hQU hq)).2 p hp hpq
      simp [hQU, this]
    · have : ∃ q ∈ Q, ∃ p ∈ C0, R p q := by
        obtain ⟨q, hq, hqU⟩ := not_subset.mp hQU
        refine ⟨q, hq, ?_⟩
        by_contra hc
        push_neg at hc
        exact hqU (mem_filter.mpr ⟨hQ hq, hc⟩)
      simp [hQU, this]
  have e1 : ∀ Z ⊆ W, E (-κ) Z = ∑ Y ∈ (U ∩ Z).powerset, E (-κ) Y * E (phi R κ C0) (Z \ Y) := by
    intro Z hZ
    rw [E_congr Z (fun B hB => hsplit B (hB.trans hZ)), ← conv_E, conv,
      ← sum_filter_add_sum_filter_not Z.powerset (fun Y => Y ⊆ U)]
    rw [sum_eq_zero (s := Z.powerset.filter (fun Y => ¬ Y ⊆ U)), add_zero]
    · have hf : Z.powerset.filter (fun Y => Y ⊆ U) = (U ∩ Z).powerset := by
        ext Y; simp only [mem_filter, mem_powerset, subset_inter_iff]; tauto
      rw [hf]
      refine sum_congr rfl (fun Y hY => ?_)
      rw [E_congr Y (fun B hB => ?_)]
      have hYU := (subset_inter_iff.mp (mem_powerset.mp hY)).1
      simp [ψ, hB.trans hYU]
    · intro Y hY
      simp only [mem_filter] at hY
      obtain ⟨y, hy, hyU⟩ := not_subset.mp hY.2
      rw [E_eq_zero_of hy (fun B _ hyB => ?_), zero_mul]
      simp only [ψ]
      rw [if_neg (fun h => hyU (h hyB))]
  have e2 : ∀ C' ∈ U.powerset, m C' * E (-κ) (W \ C') = ∑ Y ∈ (U \ C').powerset,
      m C' * (E (-κ) Y * E (phi R κ C0) ((W \ C') \ Y)) := by
    intro C' hC'
    rw [e1 _ sdiff_subset, mul_sum]
    have : U ∩ (W \ C') = U \ C' := by
      ext q; simp only [mem_inter, mem_sdiff]
      constructor
      · rintro ⟨h1, -, h3⟩; exact ⟨h1, h3⟩
      · rintro ⟨h1, h3⟩; exact ⟨h1, hUW h1, h3⟩
    rw [this]
  rw [sum_congr rfl e2, sum_pairs (fun A B => m A * (E (-κ) B * E (phi R κ C0) ((W \ A) \ B))) U]
  rw [sum_eq_single ∅]
  · simp [hmE, E_empty]
  · intro D hD hD0
    have e3 : ∀ A ∈ D.powerset, m A * (E (-κ) (D \ A) * E (phi R κ C0) ((W \ A) \ (D \ A)))
        = E κ A * E (-κ) (D \ A) * E (phi R κ C0) (W \ D) := by
      intro A hA
      have hAD := mem_powerset.mp hA
      have : (W \ A) \ (D \ A) = W \ D := by
        ext q; simp only [mem_sdiff]
        constructor
        · rintro ⟨⟨h1, h2⟩, h3⟩; exact ⟨h1, fun h => h3 ⟨h, h2⟩⟩
        · rintro ⟨h1, h2⟩; exact ⟨⟨h1, fun h => h2 (hAD h)⟩, fun h => h2 h.1⟩
      rw [this, hmE]; ring
    rw [sum_congr rfl e3, ← sum_mul]
    have := E_neg_conv κ D
    rw [conv, if_neg hD0] at this
    rw [this, zero_mul]
  · intro h; exact absurd (empty_mem_powerset U) h

/-- **Cluster expansion at a root.** If `m = E κ` and `m` factorises over sets with no edge
between them, then for `r ∈ V`,
`κ(V) = Σ_{C₀ ∋ r connected} m(C₀) · E(φ_{C₀})(V ∖ C₀)`, where `φ_{C₀}(Q) = −κ(Q)` when some
vertex of `Q` has an edge from `C₀`, and `0` otherwise. -/
theorem kap_cluster (hmE : ∀ S, m S = E κ S)
    (hfac : ∀ S T, Disjoint S T → NoAdj R S T → m (S ∪ T) = m S * m T)
    {V : Finset α} {r : α} (hr : r ∈ V) :
    κ V = ∑ C0 ∈ (piv V r).filter (fun C0 => Conn R C0 r), m C0 * E (phi R κ C0) (V \ C0) := by
  rw [kap_root hmE hr, sum_piv_comp R _ V r]
  refine sum_congr rfl (fun C0 _ => ?_)
  rw [← inner_eq R hmE V C0, mul_sum]
  refine sum_congr rfl (fun C' hC' => ?_)
  have hC'U := mem_powerset.mp hC'
  have hdis : Disjoint C0 C' := by
    rw [Finset.disjoint_left]
    intro q hq0 hq'
    exact (mem_sdiff.mp (mem_filter.mp (hC'U hq')).1).2 hq0
  rw [hfac C0 C' hdis (fun p hp q hq => (mem_filter.mp (hC'U hq)).2 p hp), sdiff_sdiff_left, mul_assoc]
  rfl

end Cluster

/-! ## Counting forests -/

section Forest

open Classical

variable {α : Type*} [Fintype α] [LinearOrder α] (R : α → α → Prop)

/-- A forest on `W` whose trees hang from `C`: identity off `W`, every vertex of `W` reaches
`C`, and every vertex of `W` is adjacent to its parent. -/
def IsForest (C W : Finset α) (g : α → α) : Prop :=
  (∀ p, p ∉ W → g p = p) ∧ (∀ p ∈ W, g p ∈ W ∪ C) ∧ (∀ p ∈ W, ∃ k : ℕ, g^[k] p ∈ C) ∧
    ∀ p ∈ W, R (g p) p

/-- Rooted trees of `D` at `r`, each with a subset of its non-root vertices. -/
noncomputable def PP (D : Finset α) (r : α) : Finset ((α → α) × Finset α) :=
  (univ.filter (IsTree R D r)) ×ˢ (D.erase r).powerset

/-- Forests on `W` hanging from `C`, each with a subset of the vertices whose parent is in `W`. -/
noncomputable def GF (C W : Finset α) : Finset ((α → α) × Finset α) :=
  ((univ.filter (IsForest R C W)) ×ˢ W.powerset).filter (fun x => ∀ p ∈ x.2, x.1 p ∈ W)

/-- Gluing a tree on `Q` (re-hung from `z` to `c`) to a map on the rest. -/
def glue (Q : Finset α) (z c : α) (f g : α → α) : α → α :=
  fun p => if p ∈ Q then (if p = z then c else f p) else g p

theorem reach_of_agree {Q : Finset α} {z : α} {f g : α → α} (hin : ∀ x ∈ Q, f x ∈ Q)
    (hag : ∀ x ∈ Q, x ≠ z → g x = f x) :
    ∀ k : ℕ, ∀ p ∈ Q, f^[k] p = z → ∃ j : ℕ, g^[j] p = z
  | 0, p, _, h => ⟨0, h⟩
  | k + 1, p, hp, h => by
    rw [Function.iterate_succ_apply] at h
    obtain ⟨j, hj⟩ := reach_of_agree hin hag k (f p) (hin p hp) h
    by_cases hpz : p = z
    · exact ⟨0, hpz⟩
    · exact ⟨j + 1, by rw [Function.iterate_succ_apply, hag p hp hpz]; exact hj⟩

theorem iterate_mem_of {f : α → α} {I : Finset α} (hI : ∀ x ∈ I, f x ∈ I) (k : ℕ) {x : α}
    (hx : x ∈ I) : f^[k] x ∈ I := iterate_mem hI k x hx

theorem glue_forest {C W Q : Finset α} {z c : α} {f g : α → α} (hCW : Disjoint C W)
    (hQW : Q ⊆ W) (hz : z ∈ Q) (hc : c ∈ C) (hcz : R c z) (hf : IsTree R Q z f)
    (hg : IsForest R C (W \ Q) g) : IsForest R C W (glue Q z c f g) := by
  obtain ⟨f0, fout, fin, freach, fadj⟩ := hf
  obtain ⟨gout, gin, greach, gadj⟩ := hg
  have hCQ : ∀ x ∈ C, x ∉ Q := fun x hx hxQ => Finset.disjoint_left.mp hCW hx (hQW hxQ)
  refine ⟨fun p hp => ?_, fun p hp => ?_, fun p hp => ?_, fun p hp => ?_⟩
  · have hpQ : p ∉ Q := fun h => hp (hQW h)
    simp only [glue, if_neg hpQ]
    exact gout p (fun h => hp (mem_sdiff.mp h).1)
  · simp only [glue]
    split_ifs with hpQ hpz
    · exact mem_union_right _ hc
    · exact mem_union_left _ (hQW (fin p hpQ))
    · rcases mem_union.mp (gin p (mem_sdiff.mpr ⟨hp, hpQ⟩)) with h | h
      · exact mem_union_left _ (mem_sdiff.mp h).1
      · exact mem_union_right _ h
  · by_cases hpQ : p ∈ Q
    · obtain ⟨k, hk⟩ := freach p hpQ
      obtain ⟨j, hj⟩ := reach_of_agree (g := glue Q z c f g) fin (fun x hx hxz => by
        show (if x ∈ Q then (if x = z then c else f x) else g x) = f x
        rw [if_pos hx, if_neg hxz]) k p hpQ hk
      refine ⟨j + 1, ?_⟩
      rw [Function.iterate_succ_apply', hj]
      simp [glue, hz, hc]
    · have hpW : p ∈ W \ Q := mem_sdiff.mpr ⟨hp, hpQ⟩
      obtain ⟨k, hk⟩ := greach p hpW
      have hI : ∀ x ∈ (W \ Q) ∪ C, g x ∈ (W \ Q) ∪ C := by
        intro x hx
        rcases mem_union.mp hx with h | h
        · exact gin x h
        · rw [gout x (fun h' => Finset.disjoint_left.mp hCW h (mem_sdiff.mp h').1)]; exact hx
      have hag : ∀ x ∈ (W \ Q) ∪ C, glue Q z c f g x = g x := by
        intro x hx
        have : x ∉ Q := by
          rcases mem_union.mp hx with h | h
          · exact (mem_sdiff.mp h).2
          · exact hCQ x h
        simp [glue, this]
      exact ⟨k, by rw [(iterate_agree hI hag k p (mem_union_left _ hpW)).1]; exact hk⟩
  · simp only [glue]
    split_ifs with hpQ hpz
    · exact hpz ▸ hcz
    · exact fadj p hpQ hpz
    · exact gadj p (mem_sdiff.mpr ⟨hp, hpQ⟩)

/-- The data of one tree of a forest: the tree on `Q` re-hung from `z` to `c ∈ C`. -/
def Piece (C W Q : Finset α) (z c : α) (f g : α → α) : Prop :=
  Q ⊆ W ∧ z ∈ Q ∧ c ∈ C ∧ R c z ∧ IsTree R Q z f ∧ IsForest R C (W \ Q) g

theorem piece_sub {C W Q₁ Q₂ : Finset α} {z₁ c₁ z₂ c₂ w : α} {f₁ g₁ f₂ g₂ : α → α}
    (hCW : Disjoint C W) (h₁ : Piece R C W Q₁ z₁ c₁ f₁ g₁) (h₂ : Piece R C W Q₂ z₂ c₂ f₂ g₂)
    (hw₁ : w ∈ Q₁) (hw₂ : w ∈ Q₂) (heq : glue Q₁ z₁ c₁ f₁ g₁ = glue Q₂ z₂ c₂ f₂ g₂) :
    Q₁ ⊆ Q₂ := by
  set G := glue Q₁ z₁ c₁ f₁ g₁ with hG
  obtain ⟨hQ₁, hz₁, hc₁, hcz₁, ht₁, hg₁⟩ := h₁
  obtain ⟨hQ₂, hz₂, hc₂, hcz₂, ht₂, hg₂⟩ := h₂
  have hF₁ := glue_forest R hCW hQ₁ hz₁ hc₁ hcz₁ ht₁ hg₁
  have hoff : ∀ x ∈ C, G x = x := fun x hx =>
    hF₁.1 x (fun h => Finset.disjoint_left.mp hCW hx h)
  have hCnW : ∀ x ∈ C, x ∉ W := fun x hx h => Finset.disjoint_left.mp hCW hx h
  -- the orbit of `w` stays in `Q₁ ∪ C`
  have hI₁ : ∀ x ∈ Q₁ ∪ C, G x ∈ Q₁ ∪ C := by
    intro x hx
    rcases mem_union.mp hx with h | h
    · simp only [hG, glue, if_pos h]
      split_ifs
      · exact mem_union_right _ hc₁
      · exact mem_union_left _ (ht₁.2.2.1 x h)
    · rw [hoff x h]; exact hx
  -- reaching `z₁` and `z₂` from points of `Q₁`, `Q₂`
  have hreach₁ : ∀ p ∈ Q₁, ∃ j : ℕ, G^[j] p = z₁ := by
    intro p hp
    obtain ⟨k, hk⟩ := ht₁.2.2.2.1 p hp
    exact reach_of_agree (g := G) ht₁.2.2.1 (fun x hx hxz => by
      simp only [hG, glue, if_pos hx, if_neg hxz]) k p hp hk
  have hreach₂ : ∃ j : ℕ, G^[j] w = z₂ := by
    obtain ⟨k, hk⟩ := ht₂.2.2.2.1 w hw₂
    exact reach_of_agree (g := G) ht₂.2.2.1 (fun x hx hxz => by
      rw [heq]; simp only [glue, if_pos hx, if_neg hxz]) k w hw₂ hk
  have hGz₂ : G z₂ ∈ C := by rw [heq]; simp only [glue, if_pos hz₂, if_true]; exact hc₂
  have hzz : z₂ = z₁ := by
    obtain ⟨j, hj⟩ := hreach₂
    have hmem : z₂ ∈ Q₁ ∪ C := hj ▸ iterate_mem hI₁ j w (mem_union_left _ hw₁)
    have hz₂Q : z₂ ∈ Q₁ := by
      rcases mem_union.mp hmem with h | h
      · exact h
      · exact absurd (hQ₂ hz₂) (hCnW _ h)
    by_contra hne
    have : G z₂ = f₁ z₂ := by simp only [hG, glue, if_pos hz₂Q, if_neg hne]
    rw [this] at hGz₂
    exact hCnW _ hGz₂ (hQ₁ (ht₁.2.2.1 z₂ hz₂Q))
  intro p hp
  by_contra hpQ
  obtain ⟨j, hj⟩ := hreach₁ p hp
  have hJ : ∀ x ∈ (W \ Q₂) ∪ C, G x ∈ (W \ Q₂) ∪ C := by
    intro x hx
    rcases mem_union.mp hx with h | h
    · rw [heq]; simp only [glue, if_neg (mem_sdiff.mp h).2]; exact hg₂.2.1 x h
    · rw [hoff x h]; exact hx
  have hmem := iterate_mem hJ j p (mem_union_left C (mem_sdiff.mpr ⟨hQ₁ hp, hpQ⟩))
  rw [hj, ← hzz] at hmem
  rcases mem_union.mp hmem with h | h
  · exact (mem_sdiff.mp h).2 hz₂
  · exact hCnW _ h (hQ₂ hz₂)

/-- A canonical attaching edge `(z, c)`, `z ∈ Q`, `c ∈ C`, `R c z`, when one exists. -/
noncomputable def att (C Q : Finset α) (d : α) : α × α :=
  if h : ∃ x : α × α, x.1 ∈ Q ∧ x.2 ∈ C ∧ R x.2 x.1 then h.choose else (d, d)

theorem att_spec {C Q : Finset α} (d : α) (h : ∃ q ∈ Q, ∃ p ∈ C, R p q) :
    (att R C Q d).1 ∈ Q ∧ (att R C Q d).2 ∈ C ∧ R (att R C Q d).2 (att R C Q d).1 := by
  have h' : ∃ x : α × α, x.1 ∈ Q ∧ x.2 ∈ C ∧ R x.2 x.1 := by
    obtain ⟨q, hq, p, hp, hpq⟩ := h; exact ⟨(q, p), hq, hp, hpq⟩
  rw [att, dif_pos h']; exact h'.choose_spec

theorem id_mem_GF (C : Finset α) : ((id : α → α), (∅ : Finset α)) ∈ GF R C ∅ := by
  simp [GF, IsForest]

/-- **Forest bound.** If `φ` vanishes on sets with no edge from `C`, and is bounded by trees
otherwise, then `|E φ W| ≤ A^{|W|} · #GF(C, W)`. -/
theorem E_phi_le (C : Finset α) (φ : Finset α → ℝ) (A : ℝ) (hA : 0 ≤ A) :
    ∀ W : Finset α, Disjoint C W → (∀ Q ⊆ W, (¬ ∃ q ∈ Q, ∃ p ∈ C, R p q) → φ Q = 0) →
      (∀ Q ⊆ W, ∀ z ∈ Q, ∀ c ∈ C, R c z → |φ Q| ≤ A ^ Q.card * ((PP R Q z).card : ℝ)) →
      |E φ W| ≤ A ^ W.card * ((GF R C W).card : ℝ) := by
  intro W
  induction W using Finset.strongInduction with
  | H W ih =>
    intro hCW h0 h1
    rcases W.eq_empty_or_nonempty with rfl | ⟨w, hw⟩
    · rw [E_empty, card_empty, pow_zero, one_mul, abs_one]
      exact_mod_cast card_pos.mpr ⟨_, id_mem_GF R C⟩
    set meets : Finset α → Prop := fun Q => ∃ q ∈ Q, ∃ p ∈ C, R p q
    set z : Finset α → α := fun Q => (att R C Q w).1
    set c : Finset α → α := fun Q => (att R C Q w).2
    have hterm : ∀ Q ∈ piv W w, |φ Q * E φ (W \ Q)| ≤
        if meets Q then A ^ W.card * (((PP R Q (z Q)).card * (GF R C (W \ Q)).card : ℕ) : ℝ)
        else 0 := by
      intro Q hQ
      have hQW := (mem_piv.mp hQ).1
      split_ifs with hm
      · obtain ⟨hzQ, hcC, hcz⟩ := att_spec R w hm
        have hlt : W \ Q ⊂ W := sdiff_ssubset hQW ⟨_, (mem_piv.mp hQ).2⟩
        have hb1 := h1 Q hQW (z Q) hzQ (c Q) hcC hcz
        have hb2 := ih (W \ Q) hlt (disjoint_of_subset_right sdiff_subset hCW)
          (fun Q' hQ' => h0 Q' (hQ'.trans sdiff_subset))
          (fun Q' hQ' => h1 Q' (hQ'.trans sdiff_subset))
        rw [abs_mul]
        calc |φ Q| * |E φ (W \ Q)|
            ≤ (A ^ Q.card * ((PP R Q (z Q)).card : ℝ)) *
                (A ^ (W \ Q).card * ((GF R C (W \ Q)).card : ℝ)) :=
              mul_le_mul hb1 hb2 (abs_nonneg _) (by positivity)
          _ = A ^ (Q.card + (W \ Q).card) * (((PP R Q (z Q)).card * (GF R C (W \ Q)).card : ℕ) : ℝ) := by
              push_cast; ring
          _ = _ := by rw [add_comm, card_sdiff_add_card_eq_card hQW]
      · rw [h0 Q hQW hm, zero_mul, abs_zero]
    rw [E_pivot φ W w hw]
    refine (abs_sum_le_sum_abs _ _).trans ((sum_le_sum hterm).trans ?_)
    rw [← sum_filter, ← mul_sum]
    refine mul_le_mul_of_nonneg_left ?_ (by positivity)
    rw [← Nat.cast_sum]
    refine Nat.cast_le.mpr ?_
    have hcard : ∑ Q ∈ (piv W w).filter meets, (PP R Q (z Q)).card * (GF R C (W \ Q)).card
        = (((piv W w).filter meets).sigma (fun Q => PP R Q (z Q) ×ˢ GF R C (W \ Q))).card := by
      rw [card_sigma]; simp only [card_product]
    rw [hcard]
    refine card_le_card_of_injOn
      (fun x => (glue x.1 (z x.1) (c x.1) x.2.1.1 x.2.2.1, x.2.1.2 ∪ x.2.2.2)) ?_ ?_
    · rintro ⟨Q, ⟨f, EQ⟩, ⟨g, E2⟩⟩ hx
      simp only [mem_coe, mem_sigma, mem_filter, mem_piv, mem_product, PP, GF, mem_univ, true_and,
        mem_powerset] at hx
      obtain ⟨⟨⟨hQW, hwQ⟩, hm⟩, ⟨hf, hEQ⟩, ⟨hg, hE2⟩, hE2in⟩ := hx
      obtain ⟨hzQ, hcC, hcz⟩ := att_spec R w hm
      simp only [mem_coe, GF, mem_filter, mem_product, mem_univ, true_and, mem_powerset]
      refine ⟨⟨glue_forest R hCW hQW hzQ hcC hcz hf hg, union_subset (fun q hq =>
        hQW (mem_of_mem_erase (hEQ hq))) (fun q hq => (mem_sdiff.mp (hE2 hq)).1)⟩, ?_⟩
      intro p hp
      rcases mem_union.mp hp with h | h
      · have hpQ := mem_of_mem_erase (hEQ h)
        have hpz := ne_of_mem_erase (hEQ h)
        simp only [glue, if_pos hpQ, if_neg hpz]
        exact hQW (hf.2.2.1 p hpQ)
      · have hpQ := (mem_sdiff.mp (hE2 h)).2
        simp only [glue, if_neg hpQ]
        exact (mem_sdiff.mp (hE2in p h)).1
    · rintro ⟨Q, ⟨f, EQ⟩, ⟨g, E2⟩⟩ hx ⟨Q', ⟨f', EQ'⟩, ⟨g', E2'⟩⟩ hy hxy
      simp only [mem_coe, mem_sigma, mem_filter, mem_piv, mem_product, PP, GF, mem_univ, true_and,
        mem_powerset] at hx hy
      obtain ⟨⟨⟨hQW, hwQ⟩, hm⟩, ⟨hf, hEQ⟩, ⟨hg, hE2⟩, -⟩ := hx
      obtain ⟨⟨⟨hQW', hwQ'⟩, hm'⟩, ⟨hf', hEQ'⟩, ⟨hg', hE2'⟩, -⟩ := hy
      obtain ⟨hzQ, hcC, hcz⟩ := att_spec R w hm
      obtain ⟨hzQ', hcC', hcz'⟩ := att_spec R w hm'
      simp only [Prod.mk.injEq] at hxy
      obtain ⟨hG, hE⟩ := hxy
      have hP : Piece R C W Q (z Q) (c Q) f g := ⟨hQW, hzQ, hcC, hcz, hf, hg⟩
      have hP' : Piece R C W Q' (z Q') (c Q') f' g' := ⟨hQW', hzQ', hcC', hcz', hf', hg'⟩
      have hQQ : Q = Q' := Subset.antisymm (piece_sub R hCW hP hP' hwQ hwQ' hG)
        (piece_sub R hCW hP' hP hwQ' hwQ hG.symm)
      subst hQQ
      have hff : f = f' := by
        funext p
        by_cases hpQ : p ∈ Q
        · by_cases hpz : p = z Q
          · rw [hpz, hf.1, hf'.1]
          · have := congrFun hG p
            simp only [glue, if_pos hpQ, if_neg hpz] at this
            exact this
        · rw [hf.2.1 p hpQ, hf'.2.1 p hpQ]
      have hgg : g = g' := by
        funext p
        by_cases hpQ : p ∈ Q
        · have : p ∉ W \ Q := fun h => (mem_sdiff.mp h).2 hpQ
          rw [hg.1 p this, hg'.1 p this]
        · have := congrFun hG p
          simp only [glue, if_neg hpQ] at this
          exact this
      have hsplit : ∀ (A B : Finset α), A ⊆ Q.erase (z Q) → B ⊆ W \ Q →
          A = (A ∪ B) ∩ Q ∧ B = (A ∪ B) \ Q := by
        intro A B hA hB
        constructor
        · ext q
          simp only [mem_inter, mem_union]
          constructor
          · intro h; exact ⟨Or.inl h, mem_of_mem_erase (hA h)⟩
          · rintro ⟨h | h, hq⟩
            · exact h
            · exact absurd hq (mem_sdiff.mp (hB h)).2
        · ext q
          simp only [mem_sdiff, mem_union]
          constructor
          · intro h; exact ⟨Or.inr h, (mem_sdiff.mp (hB h)).2⟩
          · rintro ⟨h | h, hq⟩
            · exact absurd (mem_of_mem_erase (hA h)) hq
            · exact h
      have h1 := hsplit EQ E2 hEQ hE2
      have h2 := hsplit EQ' E2' hEQ' hE2'
      rw [hE] at h1
      rw [hff, hgg, h1.1, h1.2, ← h2.1, ← h2.2]

/-- A tree on `C₀` extended by a forest on `V ∖ C₀` hanging from `C₀`. -/
def top (C0 : Finset α) (f g : α → α) : α → α := fun p => if p ∈ C0 then f p else g p

theorem top_tree {V C0 : Finset α} {r : α} {f g : α → α} (hC0 : C0 ⊆ V) (hr : r ∈ C0)
    (hf : IsTree R C0 r f) (hg : IsForest R C0 (V \ C0) g) : IsTree R V r (top C0 f g) := by
  obtain ⟨f0, fout, fin, freach, fadj⟩ := hf
  obtain ⟨gout, gin, greach, gadj⟩ := hg
  have hag : ∀ x ∈ C0, top C0 f g x = f x := fun x hx => by simp only [top, if_pos hx]
  have hC0reach : ∀ q ∈ C0, ∃ k : ℕ, (top C0 f g)^[k] q = r := by
    intro q hq
    obtain ⟨k, hk⟩ := freach q hq
    exact ⟨k, ((iterate_agree fin hag k q hq).1).trans hk⟩
  have hsw : ∀ k : ℕ, ∀ p, p ∈ V \ C0 ∪ C0 → g^[k] p ∈ C0 → ∃ j : ℕ, (top C0 f g)^[j] p ∈ C0 := by
    intro k
    induction k with
    | zero => intro p _ h; exact ⟨0, h⟩
    | succ k ih =>
      intro p hp h
      by_cases hpC : p ∈ C0
      · exact ⟨0, hpC⟩
      have hpW : p ∈ V \ C0 := by
        rcases mem_union.mp hp with h' | h'
        · exact h'
        · exact absurd h' hpC
      rw [Function.iterate_succ_apply] at h
      obtain ⟨j, hj⟩ := ih (g p) (by
        rcases mem_union.mp (gin p hpW) with h' | h'
        · exact mem_union_left _ h'
        · exact mem_union_right _ h') h
      refine ⟨j + 1, ?_⟩
      rw [Function.iterate_succ_apply]
      simp only [top, if_neg hpC]
      exact hj
  refine ⟨by simp only [top, if_pos hr]; exact f0, fun p hp => ?_, fun p hp => ?_, fun p hp => ?_,
    fun p hp hpr => ?_⟩
  · have hpC : p ∉ C0 := fun h => hp (hC0 h)
    simp only [top, if_neg hpC]
    exact gout p (fun h => hp (mem_sdiff.mp h).1)
  · simp only [top]
    split_ifs with hpC
    · exact hC0 (fin p hpC)
    · rcases mem_union.mp (gin p (mem_sdiff.mpr ⟨hp, hpC⟩)) with h | h
      · exact (mem_sdiff.mp h).1
      · exact hC0 h
  · by_cases hpC : p ∈ C0
    · exact hC0reach p hpC
    · obtain ⟨k, hk⟩ := greach p (mem_sdiff.mpr ⟨hp, hpC⟩)
      obtain ⟨j, hj⟩ := hsw k p (mem_union_left _ (mem_sdiff.mpr ⟨hp, hpC⟩)) hk
      obtain ⟨k', hk'⟩ := hC0reach _ hj
      exact ⟨k' + j, by rw [Function.iterate_add_apply, hk']⟩
  · simp only [top]
    split_ifs with hpC
    · exact fadj p hpC hpr
    · exact gadj p (mem_sdiff.mpr ⟨hp, hpC⟩)

theorem exit_point {f : α → α} {W C : Finset α} (hWC : Disjoint W C)
    (hin : ∀ x ∈ W, f x ∈ W ∪ C) :
    ∀ k : ℕ, ∀ p ∈ W, f^[k] p ∈ C → ∃ j : ℕ, f^[j] p ∈ W ∧ f (f^[j] p) ∈ C
  | 0, p, hp, h => absurd h (Finset.disjoint_left.mp hWC hp)
  | k + 1, p, hp, h => by
    rw [Function.iterate_succ_apply] at h
    rcases mem_union.mp (hin p hp) with h' | h'
    · obtain ⟨j, hj1, hj2⟩ := exit_point hWC hin k (f p) h' h
      exact ⟨j + 1, by rw [Function.iterate_succ_apply]; exact hj1,
        by rw [Function.iterate_succ_apply]; exact hj2⟩
    · exact ⟨0, hp, h'⟩

theorem top_sub {V C0 C1 E0 E1 : Finset α} {r : α} {f0 f1 g0 g1 : α → α}
    (hC0 : C0 ⊆ V) (hr0 : r ∈ C0) (hf0 : IsTree R C0 r f0)
    (hC1 : C1 ⊆ V) (hr1 : r ∈ C1) (hg1 : IsForest R C1 (V \ C1) g1)
    (hE1 : ∀ p ∈ E1, g1 p ∈ V \ C1)
    (hfeq : top C0 f0 g0 = top C1 f1 g1) (hEeq : C0.erase r ∪ E0 = C1.erase r ∪ E1) :
    C0 ⊆ C1 := by
  intro p hp
  by_contra hpC
  set F := top C0 f0 g0 with hF
  have hag0 : ∀ x ∈ C0, F x = f0 x := fun x hx => by simp only [hF, top, if_pos hx]
  have hW : ∀ x ∈ V \ C1, F x = g1 x := fun x hx => by
    rw [hfeq]; simp only [top, if_neg (mem_sdiff.mp hx).2]
  have hin : ∀ x ∈ V \ C1, F x ∈ V \ C1 ∪ C1 := by
    intro x hx; rw [hW x hx]; exact hg1.2.1 x hx
  obtain ⟨k, hk⟩ := hf0.2.2.2.1 p hp
  have hkF : F^[k] p = r := ((iterate_agree hf0.2.2.1 hag0 k p hp).1).trans hk
  obtain ⟨j, hj1, hj2⟩ := exit_point (f := F) sdiff_disjoint hin k p
    (mem_sdiff.mpr ⟨hC0 hp, hpC⟩) (by rw [hkF]; exact hr1)
  set b := F^[j] p
  have hbC0 : b ∈ C0 := by
    have h := iterate_agree hf0.2.2.1 hag0 j p hp
    show F^[j] p ∈ C0
    rw [h.1]; exact h.2
  have hbr : b ≠ r := fun h => (mem_sdiff.mp hj1).2 (h ▸ hr1)
  have hbE : b ∈ C1.erase r ∪ E1 := hEeq ▸ mem_union_left _ (mem_erase.mpr ⟨hbr, hbC0⟩)
  rcases mem_union.mp hbE with h | h
  · exact (mem_sdiff.mp hj1).2 (mem_of_mem_erase h)
  · have := hE1 b h
    rw [← hW b hj1] at this
    exact (mem_sdiff.mp this).2 hj2

/-- A chosen spanning tree of a connected set. -/
noncomputable def tf (C0 : Finset α) (r : α) : α → α :=
  if h : Conn R C0 r then Classical.choose h else id

theorem tf_spec {C0 : Finset α} {r : α} (h : Conn R C0 r) : IsTree R C0 r (tf R C0 r) := by
  rw [tf, dif_pos h]; exact Classical.choose_spec h

theorem mem_GF {C W : Finset α} {x : (α → α) × Finset α} :
    x ∈ GF R C W ↔ (IsForest R C W x.1 ∧ x.2 ⊆ W) ∧ ∀ p ∈ x.2, x.1 p ∈ W := by
  simp [GF]

theorem mem_PP {D : Finset α} {r : α} {x : (α → α) × Finset α} :
    x ∈ PP R D r ↔ IsTree R D r x.1 ∧ x.2 ⊆ D.erase r := by
  simp [PP]

/-- **Gluing count.** Trees through `r` on `V` dominate the clusters of `r` with their
hanging forests. -/
theorem top_count {V : Finset α} {r : α} :
    ∑ C0 ∈ (piv V r).filter (fun C0 => Conn R C0 r), (GF R C0 (V \ C0)).card ≤
      (PP R V r).card := by
  rw [← card_sigma]
  refine card_le_card_of_injOn
    (fun x => (top x.1 (tf R x.1 r) x.2.1, x.1.erase r ∪ x.2.2)) ?_ ?_
  · rintro ⟨C0, g, E⟩ hx
    simp only [mem_coe, mem_sigma, mem_filter, mem_piv] at hx
    obtain ⟨⟨⟨hC0, hr⟩, hc⟩, hx⟩ := hx
    rw [mem_GF] at hx
    rw [mem_coe, mem_PP]
    refine ⟨top_tree R hC0 hr (tf_spec R hc) hx.1.1, ?_⟩
    intro q hq
    rcases mem_union.mp hq with h | h
    · exact mem_erase.mpr ⟨(mem_erase.mp h).1, hC0 (mem_erase.mp h).2⟩
    · have := mem_sdiff.mp (hx.1.2 h)
      exact mem_erase.mpr ⟨fun hqr => this.2 (hqr ▸ hr), this.1⟩
  · rintro ⟨C0, g, E⟩ hx ⟨C1, g', E'⟩ hy hxy
    simp only [mem_coe, mem_sigma, mem_filter, mem_piv] at hx hy
    obtain ⟨⟨⟨hC0, hr0⟩, hc0⟩, hx⟩ := hx
    obtain ⟨⟨⟨hC1, hr1⟩, hc1⟩, hy⟩ := hy
    rw [mem_GF] at hx hy
    simp only [Prod.mk.injEq] at hxy
    obtain ⟨h1, h2⟩ := hxy
    have s01 := top_sub R hC0 hr0 (tf_spec R hc0) hC1 hr1 hy.1.1 hy.2 h1 h2
    have s10 := top_sub R hC1 hr1 (tf_spec R hc1) hC0 hr0 hx.1.1 hx.2 h1.symm h2.symm
    have hC : C0 = C1 := Subset.antisymm s01 s10
    subst hC
    have hg : g = g' := by
      funext p
      by_cases hp : p ∈ V \ C0
      · have := congrFun h1 p
        simpa [top, (mem_sdiff.mp hp).2] using this
      · exact (hx.1.1.1 p hp).trans (hy.1.1.1 p hp).symm
    have hE : E = E' := by
      have dE : ∀ (F : Finset α), F ⊆ V \ C0 → (C0.erase r ∪ F) \ C0 = F := by
        intro F hF
        ext q
        simp only [mem_sdiff, mem_union, mem_erase]
        constructor
        · rintro ⟨h | h, hq⟩
          · exact absurd h.2 hq
          · exact h
        · intro h; exact ⟨Or.inr h, (mem_sdiff.mp (hF h)).2⟩
      rw [← dE E hx.1.2, ← dE E' hy.1.2, h2]
    subst hg; subst hE; rfl

/-- **The tree-graph bound, abstractly.** If `m = E κ` factorises over non-adjacent sets and
`|m S| ≤ A^|S|`, then `|κ V| ≤ A^|V| · #PP(V, r)` for every `r ∈ V`. -/
theorem kap_bound (A : ℝ) (hA : 0 ≤ A) {m κ : Finset α → ℝ} (hmE : ∀ S, m S = E κ S)
    (hfac : ∀ S T, Disjoint S T → NoAdj R S T → m (S ∪ T) = m S * m T)
    (hm : ∀ S, |m S| ≤ A ^ S.card) :
    ∀ V : Finset α, ∀ r ∈ V, |κ V| ≤ A ^ V.card * ((PP R V r).card : ℝ) := by
  intro V
  induction V using Finset.strongInduction with
  | H V ih =>
    intro r hr
    rw [kap_cluster R hmE hfac hr]
    have key : ∀ C0 ∈ (piv V r).filter (fun C0 => Conn R C0 r),
        |m C0 * E (phi R κ C0) (V \ C0)| ≤ A ^ V.card * ((GF R C0 (V \ C0)).card : ℝ) := by
      intro C0 hC0
      simp only [mem_filter, mem_piv] at hC0
      obtain ⟨⟨hCV, hrC⟩, -⟩ := hC0
      have hE := E_phi_le R C0 (phi R κ C0) A hA (V \ C0) disjoint_sdiff
        (fun Q _ hQ => by simp only [phi]; rw [if_neg hQ])
        (fun Q hQ z hz _ _ _ => by
          have hlt : Q ⊂ V := by
            refine ssubset_of_subset_of_ne (hQ.trans sdiff_subset) ?_
            intro h; rw [h] at hQ; exact (mem_sdiff.mp (hQ (hCV hrC))).2 hrC
          have := ih Q hlt z hz
          simp only [phi]
          split_ifs
          · rw [abs_neg]; exact this
          · rw [abs_zero]; positivity)
      rw [abs_mul]
      calc |m C0| * |E (phi R κ C0) (V \ C0)|
          ≤ A ^ C0.card * (A ^ (V \ C0).card * ((GF R C0 (V \ C0)).card : ℝ)) :=
            mul_le_mul (hm C0) hE (abs_nonneg _) (by positivity)
        _ = A ^ V.card * ((GF R C0 (V \ C0)).card : ℝ) := by
            rw [← mul_assoc, ← pow_add, add_comm, card_sdiff_add_card_eq_card hCV]
    calc |∑ C0 ∈ (piv V r).filter (fun C0 => Conn R C0 r), m C0 * E (phi R κ C0) (V \ C0)|
        ≤ ∑ C0 ∈ (piv V r).filter (fun C0 => Conn R C0 r), |m C0 * E (phi R κ C0) (V \ C0)| :=
          abs_sum_le_sum_abs _ _
      _ ≤ ∑ C0 ∈ (piv V r).filter (fun C0 => Conn R C0 r),
            A ^ V.card * ((GF R C0 (V \ C0)).card : ℝ) := sum_le_sum key
      _ = A ^ V.card * ((∑ C0 ∈ (piv V r).filter (fun C0 => Conn R C0 r),
            (GF R C0 (V \ C0)).card : ℕ) : ℝ) := by rw [← mul_sum]; push_cast; rfl
      _ ≤ A ^ V.card * ((PP R V r).card : ℝ) := by
          gcongr; exact_mod_cast top_count R

end Forest

/-! ## Splits as subsets -/

section Splits

open QOU.Observations.QCltMarkovCumulantsAllOrders

variable {α β : Type*} [DecidableEq α] [AddCommMonoid β]

theorem sum_splits_powerset (F : List α → List α → β) : ∀ l : List α, l.Nodup →
    ((splits l).map (fun p => F p.1 p.2)).sum =
      ∑ U ∈ l.toFinset.powerset, F (l.filter (fun x => decide (x ∈ U)))
        (l.filter (fun x => !decide (x ∈ U)))
  | [], _ => by simp [splits_nil]
  | b :: l, hl => by
    rw [List.nodup_cons] at hl
    have hb : b ∉ l.toFinset := fun h => hl.1 (List.mem_toFinset.mp h)
    rw [splits_cons, List.map_append, List.sum_append, List.map_map, List.map_map,
      List.toFinset_cons, sum_powerset_insert hb, add_comm]
    have e1 := sum_splits_powerset (fun u w => F (b :: u) w) l hl.2
    have e2 := sum_splits_powerset (fun u w => F u (b :: w)) l hl.2
    simp only [Function.comp_def] at e1 e2 ⊢
    rw [e1, e2]
    congr 1
    · refine sum_congr rfl (fun U hU => ?_)
      have hbU : b ∉ U := fun h => hb (mem_powerset.mp hU h)
      simp [hbU]
    · refine sum_congr rfl (fun U hU => ?_)
      have hbU : b ∉ U := fun h => hb (mem_powerset.mp hU h)
      have h1 : l.filter (fun x => decide (x ∈ insert b U)) = l.filter (fun x => decide (x ∈ U)) :=
        List.filter_congr (fun x hx => by
          have : x ≠ b := fun h => hl.1 (h ▸ hx)
          simp [this])
      have h2 : l.filter (fun x => !decide (x ∈ insert b U)) =
          l.filter (fun x => !decide (x ∈ U)) :=
        List.filter_congr (fun x hx => by
          have : x ≠ b := fun h => hl.1 (h ▸ hx)
          simp [this])
      simp only [List.filter_cons, mem_insert_self, decide_true, if_true, Bool.not_true,
        Bool.false_eq_true, if_false, h1, h2]

end Splits

/-! ## The Temperley–Lieb words -/

section Concrete

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLCable QOU.Observations.QCltMarkovSecondMoment
open QOU.Observations.QCltMarkovCumulantsGeneral
open QOU.Observations.QCltMarkovCumulantsAllOrders QOU.Observations.QCltMarkovCumulantBound
open QOU.Observations.QCltMarkovTreeBound

/-- The positions in `S`, in increasing order. -/
def sub {s : ℕ} (S : Finset (Fin (s + 1))) : List (Fin (s + 1)) := S.sort (· ≤ ·)

theorem sub_filter {s : ℕ} (S : Finset (Fin (s + 1))) (q : Fin (s + 1) → Bool) :
    (sub S).filter q = sub (S.filter (fun x => q x = true)) := by
  have hnd : ((sub S).filter q).Nodup := (sort_nodup _ _).filter _
  have hs : ((sub S).filter q).Sorted (· ≤ ·) := (sort_sorted _ _).filter _
  rw [← (List.toFinset_sort (· ≤ ·) hnd).mpr hs]
  unfold sub
  congr 1
  ext x
  simp [mem_sort]

theorem sub_insert {s : ℕ} {U : Finset (Fin (s + 1))} {a : Fin (s + 1)} (h : ∀ b ∈ U, a < b)
    (ha : a ∉ U) : sub (insert a U) = a :: sub U :=
  sort_insert _ (fun b hb => (h b hb).le) ha

theorem sub_univ (s : ℕ) : sub (univ : Finset (Fin (s + 1))) = List.finRange (s + 1) :=
  Fin.sort_univ _

theorem length_sub {s : ℕ} (S : Finset (Fin (s + 1))) : (sub S).length = S.card := length_sort _

theorem sub_empty (s : ℕ) : sub (∅ : Finset (Fin (s + 1))) = [] := sort_empty _

variable {δ ε : ℝ} (T : MarkovTower δ ε)

/-- The moments split at an index `c` that the word avoids. -/
theorem M_split (N c : ℕ) (l : List (Fin N)) (hl : ∀ x ∈ l, x.val ≠ c) :
    M T N l = M T N (l.filter (fun x => decide (x.val < c)))
      * M T N (l.filter (fun x => !decide (x.val < c))) := by
  by_cases hc0 : c = 0
  · subst hc0
    have h1 : l.filter (fun x => decide (x.val < 0)) = [] :=
      List.filter_eq_nil_iff.mpr (fun x _ => by simp)
    have h2 : l.filter (fun x => !decide (x.val < 0)) = l :=
      List.filter_eq_self.mpr (fun x _ => by simp)
    rw [h1, h2, M_nil, one_mul]
  by_cases hcN : N ≤ c
  · have h1 : l.filter (fun x => decide (x.val < c)) = l :=
      List.filter_eq_self.mpr (fun x _ => by have := x.isLt; simp; omega)
    have h2 : l.filter (fun x => !decide (x.val < c)) = [] :=
      List.filter_eq_nil_iff.mpr (fun x _ => by have := x.isLt; simp; omega)
    rw [h1, h2, M_nil, mul_one]
  obtain ⟨n, m, rfl, rfl⟩ : ∃ n m, N = n + m + 1 ∧ c = n + 1 :=
    ⟨c - 1, N - c, by omega, by omega⟩
  exact M_factor T n m l hl

variable {N s : ℕ} (v : Fin (s + 1) → Fin N)

/-- The moment of the sub-word at positions `S`. -/
noncomputable def mw (l : List (Fin (s + 1))) : ℝ := M T N (l.map v)

/-- The moment of the sub-word at `S`. -/
noncomputable def mS (S : Finset (Fin (s + 1))) : ℝ := mw T v (sub S)

/-- The joint cumulant of the sub-word at `S`. -/
noncomputable def kS (S : Finset (Fin (s + 1))) : ℝ := cum (mw T v) (sub S)

theorem mw_nil : mw T v [] = 1 := by simp [mw, M_nil]

theorem abs_mS_le (S : Finset (Fin (s + 1))) : |mS T v S| ≤ AB δ ε ^ S.card := by
  have := abs_M_le T N ((sub S).map v)
  rwa [List.length_map, length_sub] at this

/-- **Moments are the set-partition exponential of the cumulants.** -/
theorem mS_eq_E (S : Finset (Fin (s + 1))) : mS T v S = E (kS T v) S := by
  induction S using Finset.strongInduction with
  | H S ih =>
    rcases S.eq_empty_or_nonempty with rfl | hS
    · rw [E_empty, mS, sub_empty, mw_nil]
    set a := S.min' hS with ha_def
    have ha : a ∈ S := min'_mem S hS
    have hgt : ∀ b ∈ S.erase a, a < b := fun b hb =>
      lt_of_le_of_ne (min'_le S b (mem_of_mem_erase hb)) (Ne.symm (ne_of_mem_erase hb))
    have hsub : sub S = a :: sub (S.erase a) := by
      conv_lhs => rw [← insert_erase ha]
      exact sub_insert hgt (notMem_erase a S)
    have hrec : mS T v S = ∑ U ∈ (S.erase a).powerset,
        kS T v (insert a U) * mS T v (S \ insert a U) := by
      rw [mS, hsub, cum_rec (mw T v) (mw_nil T v) a,
        sum_splits_powerset (fun u w => cum (mw T v) (a :: u) * mw T v w) (sub (S.erase a))
          (sort_nodup _ _)]
      have ht : (sub (S.erase a)).toFinset = S.erase a := by ext; simp [sub]
      rw [ht]
      refine sum_congr rfl (fun U hU => ?_)
      have hU := mem_powerset.mp hU
      rw [sub_filter, sub_filter]
      have f1 : (S.erase a).filter (fun x => decide (x ∈ U) = true) = U := by
        ext x; simp only [mem_filter, decide_eq_true_eq]
        exact ⟨fun h => h.2, fun h => ⟨hU h, h⟩⟩
      have f2 : (S.erase a).filter (fun x => (!decide (x ∈ U)) = true) = S \ insert a U := by
        ext x; simp only [mem_filter, mem_sdiff, mem_insert, mem_erase, Bool.not_eq_true',
          decide_eq_false_iff_not, not_or]
        tauto
      rw [f1, f2, kS, mS, sub_insert (fun b hb => hgt b (hU hb))
        (fun h => notMem_erase a S (hU h))]
    rw [hrec, E_pivot _ S a ha]
    symm
    refine sum_nbij' (fun B => B.erase a) (fun U => insert a U) ?_ ?_ ?_ ?_ ?_
    · intro B hB
      simp only [mem_coe, mem_piv] at hB
      simp only [mem_coe, mem_powerset]
      exact erase_subset_erase a hB.1
    · intro U hU
      simp only [mem_coe, mem_powerset] at hU
      simp only [mem_coe, mem_piv]
      exact ⟨insert_subset ha (hU.trans (erase_subset a S)), mem_insert_self a U⟩
    · intro B hB
      simp only [mem_coe, mem_piv] at hB
      exact insert_erase hB.2
    · intro U hU
      simp only [mem_coe, mem_powerset] at hU
      exact erase_insert (fun h => notMem_erase a S (hU h))
    · intro B hB
      simp only [mem_piv] at hB
      rw [insert_erase hB.2, ih (S \ B) (sdiff_ssubset hB.1 ⟨a, hB.2⟩)]

theorem mS_split (W : Finset (Fin (s + 1))) (c : ℕ) (hW : ∀ x ∈ W, (v x).val ≠ c) :
    mS T v W = mS T v (W.filter (fun x => (v x).val < c))
      * mS T v (W.filter (fun x => ¬ (v x).val < c)) := by
  unfold mS mw
  rw [M_split T N c _ (fun y hy => by
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hy
    exact hW x ((mem_sort _).mp hx)), List.filter_map, List.filter_map, sub_filter, sub_filter]
  congr 3 <;> ext x <;> simp

/-- The dependency graph of `v` on positions. -/
def G (p q : Fin (s + 1)) : Prop := adj (v p) (v q)

theorem exists_gap' {X Y : Finset (Fin (s + 1))} (hXY : NoAdj (G v) X Y)
    {p q : Fin (s + 1)} (hp : p ∈ X) (hq : q ∈ Y) (hpq : (v p).val < (v q).val) :
    ∃ c : ℕ, (∀ x ∈ X ∪ Y, (v x).val ≠ c) ∧ (∃ x ∈ X ∪ Y, (v x).val < c) ∧
      ∃ y ∈ X ∪ Y, ¬ (v y).val < c := by
  set K := (X.filter (fun x => (v x).val < (v q).val)).image (fun x => (v x).val) with hKdef
  have hK : K.Nonempty := ⟨_, mem_image_of_mem _ (mem_filter.mpr ⟨hp, hpq⟩)⟩
  obtain ⟨x0, hx0, hx0k⟩ := mem_image.mp (max'_mem K hK)
  rw [mem_filter] at hx0
  refine ⟨K.max' hK + 1, ?_, ⟨x0, mem_union_left _ hx0.1, by omega⟩,
    ⟨q, mem_union_right _ hq, by omega⟩⟩
  intro x hx hxk
  rcases mem_union.mp hx with hxX | hxY
  · rcases lt_or_ge (v x).val (v q).val with h | h
    · have := le_max' K (v x).val (mem_image_of_mem _ (mem_filter.mpr ⟨hxX, h⟩)); omega
    · exact hXY x hxX q hq ⟨by omega, by omega⟩
  · exact hXY x0 hx0.1 x hxY ⟨by omega, by omega⟩

/-- **Factorisation.** Moments of sub-words with no dependency between them multiply. -/
theorem mS_fac : ∀ (n : ℕ) (S U : Finset (Fin (s + 1))), (S ∪ U).card ≤ n → Disjoint S U →
    NoAdj (G v) S U → mS T v (S ∪ U) = mS T v S * mS T v U := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro S U hn hd hna
    rcases S.eq_empty_or_nonempty with rfl | ⟨p, hp⟩
    · rw [empty_union]; simp only [mS, sub_empty, mw_nil, one_mul]
    rcases U.eq_empty_or_nonempty with rfl | ⟨q, hq⟩
    · rw [union_empty]; simp only [mS, sub_empty, mw_nil, mul_one]
    have hne : (v p).val ≠ (v q).val := fun h => hna p hp q hq ⟨by omega, by omega⟩
    have hgap : ∃ c : ℕ, (∀ x ∈ S ∪ U, (v x).val ≠ c) ∧ (∃ x ∈ S ∪ U, (v x).val < c) ∧
        ∃ y ∈ S ∪ U, ¬ (v y).val < c := by
      rcases lt_or_gt_of_ne hne with h | h
      · exact exists_gap' v hna hp hq h
      · have := exists_gap' v (X := U) (Y := S)
          (fun x hx y hy hxy => hna y hy x hx ⟨hxy.2, hxy.1⟩) hq hp h
        rwa [union_comm] at this
    obtain ⟨c, hc, ⟨x, hx, hxc⟩, ⟨y, hy, hyc⟩⟩ := hgap
    set lo : Finset (Fin (s + 1)) → Finset (Fin (s + 1)) :=
      fun P => P.filter (fun x => (v x).val < c) with hlo
    set hi : Finset (Fin (s + 1)) → Finset (Fin (s + 1)) :=
      fun P => P.filter (fun x => ¬ (v x).val < c) with hhi
    have hsplit : ∀ P ⊆ S ∪ U, mS T v P = mS T v (lo P) * mS T v (hi P) := fun P hP =>
      mS_split T v P c (fun z hz => hc z (hP hz))
    have hlt1 : (lo S ∪ lo U).card < n := by
      rw [hlo, ← filter_union]
      exact lt_of_lt_of_le (card_lt_card (filter_ssubset.mpr ⟨y, hy, hyc⟩)) hn
    have hlt2 : (hi S ∪ hi U).card < n := by
      rw [hhi, ← filter_union]
      exact lt_of_lt_of_le (card_lt_card (filter_ssubset.mpr ⟨x, hx, by simpa using hxc⟩)) hn
    have e1 := ih _ hlt1 (lo S) (lo U) le_rfl (disjoint_filter_filter hd)
      (fun a ha b hb => hna a (mem_of_mem_filter a ha) b (mem_of_mem_filter b hb))
    have e2 := ih _ hlt2 (hi S) (hi U) le_rfl (disjoint_filter_filter hd)
      (fun a ha b hb => hna a (mem_of_mem_filter a ha) b (mem_of_mem_filter b hb))
    have hl : lo (S ∪ U) = lo S ∪ lo U := filter_union _ _ _
    have hh : hi (S ∪ U) = hi S ∪ hi U := filter_union _ _ _
    rw [hsplit _ (subset_refl _), hl, hh, e1, e2, hsplit S subset_union_left,
      hsplit U subset_union_right]
    ring

open Classical in
/-- The parent-function trees of the dependency graph are the spanning trees of `G v`. -/
theorem filter_isTree_eq_trees : (univ.filter (IsTree (G v) univ 0)) = trees v := by
  ext f
  simp [IsTree, mem_trees, G]

/-- **The tree-graph bound (FMN `thm:boundcumulant`), proved.** For every word `v` of length
`s + 1`, `|κ(v)| ≤ 2^s · A^{s+1} · #trees(v)` with `A = max(1, |δ|, |ε|) + |ε|`. -/
theorem treeGraphBound : TreeGraphBound T := by
  intro N s v
  have hA : 0 ≤ AB δ ε := le_trans zero_le_one one_le_AB
  have hb := kap_bound (G v) (AB δ ε) hA (mS_eq_E T v)
    (fun S U hd hn => mS_fac T v _ S U le_rfl hd hn) (abs_mS_le T v) univ 0 (mem_univ 0)
  have hk : cum (M T N) (List.ofFn v) = kS T v univ := by
    rw [kS, sub_univ, List.ofFn_eq_map, cum_map]; rfl
  have hPP : (PP (G v) univ 0).card = (trees v).card * 2 ^ s := by
    rw [PP, card_product, card_powerset, card_erase_of_mem (mem_univ 0), card_univ,
      Fintype.card_fin, Nat.add_sub_cancel, filter_isTree_eq_trees]
  rw [hk]
  refine hb.trans (le_of_eq ?_)
  rw [hPP, card_univ, Fintype.card_fin]
  push_cast
  ring

/-- **The FMN cumulant bound, unconditionally.** For `r ≥ 2`:
`|κ_r(S_n)| ≤ n · r^{r−2} · (2 · 12)^{r−1} · A^r`. -/
theorem abs_kap_mom_le_fmn (n r : ℕ) (hr : 2 ≤ r) :
    |kap (mom T n) r| ≤ n * (r : ℝ) ^ (r - 2) * (2 * 12) ^ (r - 1) * AB δ ε ^ r :=
  abs_kap_mom_le_fmn_of_treeGraphBound T (treeGraphBound T) n r hr

end Concrete

end QOU.Observations.QCltMarkovTreeGraph
