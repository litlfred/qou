import MathlibExt.OrderedCliqueComplex

/-!
# The complex of a set of lists closed under sublists

The version of `MathlibExt.OrderedCliqueComplex` for a set `T` of lists that is closed under
sublists but need not be given by a relation between two entries.  The example in mind is the set
of unimodular sequences in a module.

* `OrderedClique.Acyc k T n`: every cycle of length `n` in `T` is a boundary in `T`.
* `OrderedClique.exists_push_tail`: a chain can be moved into the lists whose entries from
  position `m₀` on lie in `X`.
* `OrderedClique.Acyc.of_push`: if the lists of `T` with entries in `X` are acyclic, in `T`, and
  their links are acyclic, then `T` is acyclic.

This replaces the poset lemmas of W. van der Kallen, *Homology stability for linear groups*,
Invent. Math. 60 (1980), §2.
-/

namespace OrderedClique

open Finsupp

variable {k V : Type*} [CommRing k]

noncomputable section

/-- Closed under passing to sublists. -/
def SublistClosed (T : Set (List V)) : Prop := ∀ {l l' : List V}, l ∈ T → l'.Sublist l → l' ∈ T

/-- The lists of length `n` in `T`. -/
def lev (T : Set (List V)) (n : ℕ) : Set (List V) := {l | l ∈ T ∧ l.length = n}

/-- The lists with entries in `X` that may follow `σ`. -/
def lk (T : Set (List V)) (X : Set V) (σ : List V) : Set (List V) :=
  {τ | (∀ x ∈ τ, x ∈ X) ∧ σ ++ τ ∈ T}

/-- Every cycle of length `n` in `T` is the boundary of a chain in `T`. -/
def Acyc (k : Type*) [CommRing k] (T : Set (List V)) (n : ℕ) : Prop :=
  ∀ z ∈ supported k k (lev T n), bdry k V z = 0 →
    ∃ w ∈ supported k k (lev T (n + 1)), bdry k V w = z

theorem lev_mono {T T' : Set (List V)} (h : T ⊆ T') (n : ℕ) : lev T n ⊆ lev T' n :=
  fun _ hl => ⟨h hl.1, hl.2⟩

theorem lev_sublist {T : Set (List V)} (hT : SublistClosed T) {n : ℕ} {l l' : List V}
    (hl : l ∈ lev T (n + 1)) (h : l'.Sublist l) (hn : l'.length + 1 = l.length) :
    l' ∈ lev T n := ⟨hT hl.1 h, by have := hl.2; omega⟩

theorem bdry_eq_zero_of_lev_zero {T : Set (List V)} {z : List V →₀ k}
    (hz : z ∈ supported k k (lev T 0)) : bdry k V z = 0 := by
  have : bdry k V z ∈ supported k k (∅ : Set (List V)) :=
    bdry_mem (fun l hl l' _ hn => by have := hl.2; omega) hz
  rwa [supported_empty, Submodule.mem_bot] at this

/-- The cone of a cycle. -/
theorem exists_cone_lev {T X : Set (List V)} {e : V} (h : ∀ l ∈ X, e :: l ∈ T) {n : ℕ}
    {z : List V →₀ k} (hz : z ∈ supported k k (lev X n)) (h0 : bdry k V z = 0) :
    ∃ w ∈ supported k k (lev T (n + 1)), bdry k V w = z :=
  ⟨app k [e] z, app_mem (B := lev T (n + 1))
    (fun l hl => ⟨h l hl.1, by rw [List.length_append, hl.2, List.length_singleton, add_comm]⟩) hz,
    by rw [bdry_cons, h0, map_zero, sub_zero]⟩

theorem acyc_zero {T : Set (List V)} {e : V} (he : [e] ∈ T) : Acyc k T 0 := by
  intro z hz h0
  have h : lev T 0 ⊆ lev {[]} 0 := fun _ hl => ⟨List.length_eq_zero_iff.1 hl.2, hl.2⟩
  exact exists_cone_lev (X := {[]}) (e := e) (by rintro _ rfl; exact he) (supported_mono h hz) h0

/-- The part of a chain whose lists still leave `X` at position `m`, sorted by the first `m + 1`
entries.  If the boundary of the chain lies in `X`, the coefficients are cycles. -/
theorem exists_decomp {T : Set (List V)} (hT : SublistClosed T) {X : Set V} {n m : ℕ} (hm : m < n)
    {z : List V →₀ k} (hz : z ∈ supported k k (lev T n ∩ tailIn X (m + 1)))
    (hd : bdry k V z ∈ supported k k (tailIn X 0)) :
    ∃ (S : Finset (List V)) (c : List V → (List V →₀ k)),
      (∀ σ ∈ S, σ ∈ lev T (m + 1) ∧ ∃ x ∈ σ, x ∉ X) ∧
      (∀ σ ∈ S, c σ ∈ supported k k (lev (lk T X σ) (n - (m + 1)))) ∧
      (∀ σ ∈ S, bdry k V (c σ) = 0) ∧
      z - ∑ σ ∈ S, app k σ (c σ) ∈ supported k k (lev T n ∩ tailIn X m) := by
  -- the initial segments of length `m + 1` whose last entry leaves `X`
  let bad : List V → Prop := fun σ => σ ∈ lev T (m + 1) ∧ ¬ σ ∈ tailIn X m
  have hbad : ∀ σ, bad σ → ∀ b, σ ++ b ∉ tailIn X m := by
    intro σ hσ b hb
    refine hσ.2 fun x hx => hb x ?_
    rw [List.drop_append_of_le_length (by have := hσ.1.2; omega)]
    exact List.mem_append_left _ hx
  have hfin : {σ | σ ∈ List.take (m + 1) '' (z.support : Set (List V)) ∧ bad σ}.Finite :=
    (z.support.finite_toSet.image _).subset fun _ h => h.1
  let S : Finset (List V) := hfin.toFinset
  have hSbad : ∀ σ ∈ S, bad σ := fun σ hσ => (hfin.mem_toFinset.1 hσ).2
  let c : List V → (List V →₀ k) := fun σ => part k σ z
  have hc : ∀ σ, bad σ → c σ ∈ supported k k (lev (lk T X σ) (n - (m + 1))) := by
    intro σ hσ
    refine (mem_supported' k _).2 fun b hb => ?_
    by_contra hne
    have hl : σ ++ b ∈ lev T n ∩ tailIn X (m + 1) := by
      by_contra hl
      exact hne ((mem_supported' k z).1 hz _ hl)
    have hlen := hσ.1.2
    refine hb ⟨⟨fun x hx => hl.2 x ?_, hl.1.1⟩, ?_⟩
    · rw [← hlen, List.drop_left]; exact hx
    · have := hl.1.2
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
      rw [← hb, ← (hSbad σ hσ).1.2, List.take_left]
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
  have hz' : z' ∈ supported k k (lev T n ∩ tailIn X m) := by
    refine (mem_supported' k _).2 fun l hl => ?_
    change z l - (∑ σ ∈ S, app k σ (c σ)) l = 0
    by_cases hS : l.take (m + 1) ∈ S
    · rw [(hsum l).1 hS, sub_self]
    · rw [(hsum l).2 hS, sub_zero]
      by_contra hne
      have hlz : l ∈ lev T n ∩ tailIn X (m + 1) := by
        by_contra h'
        exact hne ((mem_supported' k z).1 hz _ h')
      refine hS (hfin.mem_toFinset.2 ⟨⟨l, mem_support_iff.2 hne, rfl⟩, ?_, ?_⟩)
      · have hs := List.take_sublist (m + 1) l
        refine ⟨hT hlz.1.1 hs, ?_⟩
        rw [List.length_take, hlz.1.2]; omega
      · intro ht
        refine hl ⟨hlz.1, fun x hx => ?_⟩
        rw [← List.take_append_drop (m + 1) l, List.drop_append_of_le_length
          (by rw [List.length_take, hlz.1.2]; omega)] at hx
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
      rw [hτb.1.2] at this
      exact supported_mono (htail (lev (lk T X τ) (n - (m + 1))) fun b hb => hb.1.1) this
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
      exact List.append_inj_left hb' ((hSbad τ hτ).1.2.trans hσb.1.2.symm)
  have hout : ∀ σ ∈ S, ∃ x ∈ σ, x ∉ X := fun σ hσ => by
    by_contra hcon
    push_neg at hcon
    exact (hSbad σ hσ).2 fun x hx => hcon x (List.mem_of_mem_drop hx)
  exact ⟨S, c, fun σ hσ => ⟨(hSbad σ hσ).1, hout σ hσ⟩, fun σ hσ => hc σ (hSbad σ hσ), hcyc, hz'⟩

/-- One step of the push: shorten by one the initial part that may leave `X`. -/
theorem exists_push_lev {T : Set (List V)} (hT : SublistClosed T) {X : Set V} {n m : ℕ}
    (hm : m < n) (h : ∀ σ ∈ lev T (m + 1), (∃ x ∈ σ, x ∉ X) → Acyc k (lk T X σ) (n - (m + 1)))
    {z : List V →₀ k} (hz : z ∈ supported k k (lev T n ∩ tailIn X (m + 1)))
    (hd : bdry k V z ∈ supported k k (tailIn X 0)) :
    ∃ w ∈ supported k k (lev T (n + 1)),
      z - bdry k V w ∈ supported k k (lev T n ∩ tailIn X m) := by
  obtain ⟨S, c, hS, hc, hcyc, hz'⟩ := exists_decomp hT hm hz hd
  have htail : ∀ B : Set (List V), (∀ b ∈ B, ∀ x ∈ b, x ∈ X) →
      {l | ∃ τ b, τ.length + 1 = m + 1 ∧ b ∈ B ∧ l = τ ++ b} ⊆ tailIn X m := by
    rintro B hB _ ⟨τ, b, h1, h2, rfl⟩ x hx
    obtain rfl : τ.length = m := by omega
    rw [List.drop_left] at hx
    exact hB b h2 x hx
  -- fill them
  choose! f hf hf' using fun σ (hσ : σ ∈ S) => h σ (hS σ hσ).1 (hS σ hσ).2 (c σ) (hc σ hσ)
    (hcyc σ hσ)
  have hn : m + 1 + (n - (m + 1) + 1) = n + 1 := by omega
  have hw : (-1 : k) ^ (m + 1) • ∑ σ ∈ S, app k σ (f σ) ∈
      supported k k (lev T (n + 1)) := by
    refine Submodule.smul_mem _ _ (sum_mem fun σ hσ => app_mem (fun b hb => ?_) (hf σ hσ))
    exact ⟨hb.1.2, by rw [← hn, List.length_append, (hS σ hσ).1.2, hb.2]⟩
  refine ⟨_, hw, ?_⟩
  have hmem : z - bdry k V ((-1 : k) ^ (m + 1) • ∑ σ ∈ S, app k σ (f σ)) ∈
      supported k k (lev T n) :=
    sub_mem (supported_mono Set.inter_subset_left hz)
      (bdry_mem (fun l hl l' h1 h2 => lev_sublist hT hl h1 h2) hw)
  rw [supported_inter]
  refine ⟨hmem, ?_⟩
  have e : z - bdry k V ((-1 : k) ^ (m + 1) • ∑ σ ∈ S, app k σ (f σ)) =
      (z - ∑ σ ∈ S, app k σ (c σ)) - (-1 : k) ^ (m + 1) • ∑ σ ∈ S, (bdry k V (app k σ (f σ)) -
        (-1 : k) ^ (m + 1) • app k σ (bdry k V (f σ))) := by
    have e1 : ∑ σ ∈ S, app k σ (bdry k V (f σ)) = ∑ σ ∈ S, app k σ (c σ) :=
      Finset.sum_congr rfl fun σ hσ => by rw [hf' σ hσ]
    rw [Finset.sum_sub_distrib, ← Finset.smul_sum, e1, smul_sub, smul_smul, ← mul_pow, map_smul,
      map_sum]
    simp only [mul_neg, mul_one, neg_neg, one_pow, one_smul]; abel
  rw [e]
  refine sub_mem (supported_mono Set.inter_subset_right hz')
    (Submodule.smul_mem _ _ (sum_mem fun σ hσ => ?_))
  have hσb := hS σ hσ
  have := bdry_app σ (hf σ hσ)
  rw [hσb.1.2] at this
  exact supported_mono (htail (lev (lk T X σ) (n - (m + 1) + 1)) fun b hb => hb.1.1) this

/-- **Moving a chain.**  Every chain of length `n` in `T` with boundary in `X` is homologous to one
whose lists have all entries from position `m₀` on in `X`, when the links of the lists of length
more than `m₀` that leave `X` are acyclic. -/
theorem exists_push_tail {T : Set (List V)} (hT : SublistClosed T) {X : Set V} {n : ℕ} (m₀ : ℕ)
    (hm₀ : m₀ ≤ n)
    (h : ∀ m, m₀ < m → m ≤ n → ∀ σ ∈ lev T m, (∃ x ∈ σ, x ∉ X) → Acyc k (lk T X σ) (n - m))
    {z : List V →₀ k} (hz : z ∈ supported k k (lev T n))
    (hd : bdry k V z ∈ supported k k (tailIn X 0)) :
    ∃ w ∈ supported k k (lev T (n + 1)),
      z - bdry k V w ∈ supported k k (lev T n ∩ tailIn X m₀) := by
  have key : ∀ m, m₀ + m ≤ n → ∃ w ∈ supported k k (lev T (n + 1)),
      z - bdry k V w ∈ supported k k (lev T n ∩ tailIn X (n - m)) := by
    intro m
    induction m with
    | zero =>
      refine fun _ => ⟨0, zero_mem _, ?_⟩
      rw [map_zero, sub_zero]
      have : lev T n ⊆ lev T n ∩ tailIn X (n - 0) := by
        refine fun l hl => ⟨hl, fun x hx => ?_⟩
        rw [Nat.sub_zero, ← hl.2, List.drop_length] at hx
        exact absurd hx List.not_mem_nil
      exact supported_mono this hz
    | succ m ih =>
      intro hm
      obtain ⟨w, hw, hzw⟩ := ih (by omega)
      have e : n - m = n - (m + 1) + 1 := by omega
      rw [e] at hzw
      obtain ⟨w', hw', hzw'⟩ := exists_push_lev hT (m := n - (m + 1)) (by omega)
        (fun σ hσ => h _ (by omega) (by omega) σ hσ) hzw
        (by rw [map_sub, bdry_bdry, sub_zero]; exact hd)
      refine ⟨w + w', add_mem hw hw', ?_⟩
      rwa [map_add, ← sub_sub]
  obtain ⟨w, hw, hzw⟩ := key (n - m₀) (by omega)
  exact ⟨w, hw, by rwa [show n - (n - m₀) = m₀ by omega] at hzw⟩

/-- A cycle can be moved into `X`, and it remains to fill the cycles there. -/
theorem Acyc.of_push {T : Set (List V)} (hT : SublistClosed T) (X : Set V) {n : ℕ}
    (h : ∀ m, 1 ≤ m → m ≤ n → ∀ σ ∈ lev T m, (∃ x ∈ σ, x ∉ X) → Acyc k (lk T X σ) (n - m))
    (h' : ∀ z ∈ supported k k (lev (lk T X []) n), bdry k V z = 0 →
      ∃ w ∈ supported k k (lev T (n + 1)), bdry k V w = z) : Acyc k T n := by
  intro z hz h0
  obtain ⟨w, hw, hzw⟩ := exists_push_tail hT 0 (Nat.zero_le n) (fun m hm => h m hm) hz
    (by rw [h0]; exact zero_mem _)
  have hs : lev T n ∩ tailIn X 0 ⊆ lev (lk T X []) n :=
    fun l hl => ⟨⟨fun x hx => hl.2 x (by simpa using hx), hl.1.1⟩, hl.1.2⟩
  obtain ⟨w', hw', hw0⟩ := h' _ (supported_mono hs hzw)
    (by rw [map_sub, h0, bdry_bdry, sub_zero])
  exact ⟨w + w', add_mem hw hw', by rw [map_add, hw0]; abel⟩

/-- Lists over `V` as lists over `W`. -/
theorem bdry_map {W : Type*} (f : V → W) (z : List V →₀ k) :
    bdry k W (mapDomain (List.map f) z) = mapDomain (List.map f) (bdry k V z) := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simp only [mapDomain_add, map_add, ha, hb]
  | single l c =>
    rw [mapDomain_single, bdry_single, bdry_single, mapDomain_smul]
    congr 1
    induction l with
    | nil => simp [bdryList]
    | cons v l ih =>
      have h : ∀ y : List V →₀ k, mapDomain (List.map f) (app k [v] y) =
          app k [f v] (mapDomain (List.map f) y) := by
        intro y
        induction y using Finsupp.induction_linear with
        | zero => simp
        | add a b ha hb => simp only [mapDomain_add, map_add, ha, hb]
        | single l c => simp [mapDomain_single]
      have h' : ∀ x y : List V →₀ k, mapDomain (List.map f) (x - y) =
          mapDomain (List.map f) x - mapDomain (List.map f) y :=
        fun x y => map_sub (lmapDomain k k (List.map f)) x y
      rw [List.map_cons, bdryList, bdryList, h', h, ih, mapDomain_single]

theorem mapDomain_mem {W : Type*} {f : V → W} {A : Set (List V)} {B : Set (List W)}
    (h : ∀ l ∈ A, l.map f ∈ B) {z : List V →₀ k} (hz : z ∈ supported k k A) :
    mapDomain (List.map f) z ∈ supported k k B := by
  have : supported k k A ≤ (supported k k B).comap (lmapDomain k k (List.map f)) := by
    rw [supported_eq_span_single, Submodule.span_le]
    rintro _ ⟨l, hl, rfl⟩
    change mapDomain (List.map f) (single l 1) ∈ supported k k B
    rw [mapDomain_single]
    exact single_mem_supported k _ (h l hl)
  exact this hz

/-- Acyclicity along a relabelling of the entries. -/
theorem Acyc.map {W : Type*} {T : Set (List V)} {T' : Set (List W)} (f : V → W) (g : W → V)
    (hf : ∀ l ∈ T, l.map f ∈ T') (hg : ∀ l ∈ T', l.map g ∈ T)
    (hfg : ∀ l ∈ T', (l.map g).map f = l) {n : ℕ} (h : Acyc k T n) : Acyc k T' n := by
  intro z hz h0
  obtain ⟨w, hw, hwz⟩ := h (mapDomain (List.map g) z)
    (mapDomain_mem (B := lev T n) (fun l hl => ⟨hg l hl.1, by simp [hl.2]⟩) hz)
    (by rw [bdry_map, h0, mapDomain_zero])
  refine ⟨mapDomain (List.map f) w,
    mapDomain_mem (B := lev T' (n + 1)) (fun l hl => ⟨hf l hl.1, by simp [hl.2]⟩) hw, ?_⟩
  rw [bdry_map, hwz, ← mapDomain_comp]
  refine (mapDomain_congr (g := id) fun l hl => ?_).trans mapDomain_id
  exact hfg l ((mem_supported k z).1 hz hl).1

end

end OrderedClique
