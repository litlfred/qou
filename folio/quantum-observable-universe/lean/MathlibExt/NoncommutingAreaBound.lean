import MathlibExt.CentreSelectionAreaBound
import MathlibExt.LocalWeightAreaBound
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Group.Submonoid.Basic

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Area bound for observables that do not commute

`𝒜` is a ring of observables, not assumed commutative. `F Y` is the set of observables on the sites
`Y`, closed under products. Observables on disjoint sets of sites commute, and the functional `I`
is multiplicative on them. Nothing is said about observables that share a site. For a lattice gauge
theory whose links carry the function algebra of a compact quantum group, the sites are the links
and `I` is the product of the Haar states. If link algebras at a common vertex are braided, the
sites are the vertices.

Each cell `q` has a weight `1 + r q` with `r q` an observable on its sites, of size at most `ρ x₀`
in a submultiplicative seminorm `N` that bounds `I`. The weight of the lattice is the product of
the `1 + r q` in some order, fixed once and for all. There is a `ℤ/p` symmetry as in
`CentreModel`, and an observable `W` of nonzero charge along `C`.

`noncommuting_area_bound`:
`|I (∏ (1 + r q) · W)| ≤ D · β ^ #(cells touching W) · ρ ^ A₀ · |I (∏ (1 + r q))|`.

## What replaces positivity

`CentreModel.centre_area_bound` needs a product of positive weights to be positive. That holds for
functions and fails for operators: the expectation of a product of two projections in a vector
state can be negative. Here the terms of the expansion are only bounded in size, and the comparison
with the partition function uses that distant cells are independent (`area_le`). The price is a
smaller range of couplings.
-/

namespace PeelingAreaBound

open Finset

variable {P E X K R 𝒜 : Type*} [DecidableEq P] [DecidableEq E] [DecidableEq X]
variable [Ring 𝒜]

/-- The term of the ordered product `∏ (1 + r)` that chooses `r` on `S`. -/
def word (r : P → 𝒜) (L : List P) (S : Finset P) : 𝒜 :=
  (L.map fun q => if q ∈ S then r q else 1).prod

theorem word_cons (r : P → 𝒜) (q : P) (L : List P) (S : Finset P) :
    word r (q :: L) S = (if q ∈ S then r q else 1) * word r L S := by
  rw [word, List.map_cons, List.prod_cons]; rfl

/-- Expansion of the ordered product. -/
theorem prod_one_add (r : P → 𝒜) (L : List P) (hL : L.Nodup) :
    (L.map fun q => 1 + r q).prod = ∑ S ∈ L.toFinset.powerset, word r L S := by
  induction L with
  | nil => simp [word]
  | cons q L ih =>
    obtain ⟨hq, hL⟩ := List.nodup_cons.1 hL
    have hq' : q ∉ L.toFinset := by simpa using hq
    rw [List.map_cons, List.prod_cons, ih hL, List.toFinset_cons, sum_powerset_insert hq', add_mul,
      one_mul, mul_sum]
    congr 1
    · refine sum_congr rfl fun S hS => ?_
      rw [word_cons, if_neg fun h => hq' (mem_powerset.1 hS h), one_mul]
    · refine sum_congr rfl fun S _ => ?_
      rw [word_cons, if_pos (mem_insert_self _ _)]
      congr 1
      refine congrArg List.prod (List.map_congr_left fun a ha => ?_)
      have hne : a ≠ q := fun h => hq (h ▸ ha)
      simp [hne]

/-- A word on `S` has size at most `x ^ #S`. -/
theorem word_size [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {N : 𝒜 → K} {x : K}
    (hx : 0 ≤ x) (h1 : N 1 ≤ 1) (h0 : ∀ f, 0 ≤ N f) (hm : ∀ f g, N (f * g) ≤ N f * N g)
    {r : P → 𝒜} (hr : ∀ q, N (r q) ≤ x) (L : List P) (hL : L.Nodup) (S : Finset P)
    (hS : S ⊆ L.toFinset) : N (word r L S) ≤ x ^ S.card := by
  induction L generalizing S with
  | nil =>
    have : S = ∅ := by simpa using hS
    simpa [this, word] using h1
  | cons q L ih =>
    obtain ⟨hq, hL⟩ := List.nodup_cons.1 hL
    rw [word_cons]
    refine (hm _ _).trans ?_
    by_cases hqS : q ∈ S
    · have hw : word r L S = word r L (S.erase q) := by
        refine congrArg List.prod (List.map_congr_left fun a ha => ?_)
        have hne : a ≠ q := fun h => hq (h ▸ ha)
        simp [hne]
      have := ih hL (S.erase q) fun a ha => by
        have h2 := hS (mem_of_mem_erase ha)
        rw [List.toFinset_cons] at h2
        exact (mem_insert.1 h2).resolve_left (ne_of_mem_erase ha)
      rw [if_pos hqS, hw, ← card_erase_add_one hqS, pow_succ']
      exact mul_le_mul (hr q) this (h0 _) hx
    · rw [if_neg hqS]
      have := ih hL S fun a ha => by
        have h2 := hS ha
        rw [List.toFinset_cons] at h2
        exact (mem_insert.1 h2).resolve_left fun h => hqS (h ▸ ha)
      calc _ ≤ 1 * x ^ S.card := mul_le_mul h1 this (h0 _) zero_le_one
        _ = _ := one_mul _

/-- A word on `S` is an observable on any set of sites that contains the sites of `S`. -/
theorem word_mem (F : Finset X → Submonoid 𝒜) (hF : ∀ {Y Y'}, Y ⊆ Y' → F Y ≤ F Y')
    {site : P → Finset X} {r : P → 𝒜} (hr : ∀ q, r q ∈ F (site q)) (L : List P) (S : Finset P)
    {Y : Finset X} (hY : ∀ q ∈ S, site q ⊆ Y) : word r L S ∈ F Y := by
  refine Submonoid.list_prod_mem _ fun f hf => ?_
  obtain ⟨q, -, rfl⟩ := List.mem_map.1 hf
  split_ifs with h
  · exact hF (hY q h) (hr q)
  · exact Submonoid.one_mem _

/-- Words on sets of cells with disjoint sites multiply. -/
theorem word_union {r : P → 𝒜} (L : List P) {S T : Finset P} (hST : Disjoint S T)
    (hc : ∀ q ∈ T, ∀ L' : List P, Commute (word r L' S) (r q)) :
    word r L (S ∪ T) = word r L S * word r L T := by
  induction L with
  | nil => simp [word]
  | cons q L ih =>
    rw [word_cons, word_cons, word_cons, ih]
    by_cases hS : q ∈ S
    · have hT : q ∉ T := disjoint_left.1 hST hS
      simp [hS, hT, mul_assoc]
    · by_cases hT : q ∈ T
      · have := hc q hT L
        simp only [mem_union, hS, hT, or_true, if_true, if_false, one_mul]
        rw [← mul_assoc, ← mul_assoc, this.eq]
      · simp [hS, hT]

variable [Fintype P] [CommRing R] [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
variable {p : ℕ} [Fact p.Prime]

/-- Observables on sites that may fail to commute when they share a site, with a functional that
is independent on disjoint sites, a small weight on each cell, a `ℤ/p` symmetry, and an observable
charged along `C`. -/
structure LocalModel (v : AbsoluteValue R K) (bd : P → E →₀ ZMod p) (C : E →₀ ZMod p)
    (I : 𝒜 →+ R) (site : P → Finset X) (siteW : Finset X) (r : P → 𝒜) (W : 𝒜) (x D : K) where
  /-- The observables on a set of sites. -/
  F : Finset X → Submonoid 𝒜
  F_mono : ∀ {Y Y'}, Y ⊆ Y' → F Y ≤ F Y'
  /-- Disjoint sites: observables commute and are independent. -/
  comm : ∀ {Y Y'}, Disjoint Y Y' → ∀ f ∈ F Y, ∀ g ∈ F Y', Commute f g
  indep : ∀ {Y Y'}, Disjoint Y Y' → ∀ f ∈ F Y, ∀ g ∈ F Y', I (f * g) = I f * I g
  I_one : I 1 = 1
  /-- A submultiplicative size that bounds `I`. -/
  N : 𝒜 → K
  N_nonneg : ∀ f, 0 ≤ N f
  N_one : N 1 ≤ 1
  N_mul : ∀ f g, N (f * g) ≤ N f * N g
  I_le : ∀ f, v (I f) ≤ N f
  r_mem : ∀ q, r q ∈ F (site q)
  r_le : ∀ q, N (r q) ≤ x
  W_mem : W ∈ F siteW
  W_le : N W ≤ D
  /-- The `ℤ/p` symmetry. -/
  τ : (E → ZMod p) → 𝒜 →+* 𝒜
  I_τ : ∀ c f, I (τ c f) = I f
  τ_r : ∀ c q, pair c (bd q) = 0 → τ c (r q) = r q
  τ_W : ∀ c, pair c C ≠ 0 → ∑ j : ZMod p, τ (fun e => j * c e) W = 0
  /-- `p` is not zero in the ring of values. -/
  p_ne : (p : R) ≠ 0

namespace LocalModel

variable {v : AbsoluteValue R K} {bd : P → E →₀ ZMod p} {C : E →₀ ZMod p} {I : 𝒜 →+ R}
  {site : P → Finset X} {siteW : Finset X} {r : P → 𝒜} {W : 𝒜} {x D : K}

/-- The cells that share a site with `Y`. -/
def touching (site : P → Finset X) (Y : Finset X) : Finset P :=
  univ.filter fun q => ¬ Disjoint (site q) Y

/-- The other cells that share a site with `q`. -/
def nbrs (site : P → Finset X) (q : P) : Finset P := (touching site (site q)).erase q

theorem disjoint_sites {S : Finset P} {Y : Finset X} (h : Disjoint (touching site Y) S) {q : P}
    (hq : q ∈ S) : Disjoint (site q) Y := by
  by_contra hn
  exact disjoint_left.1 h (mem_filter.2 ⟨mem_univ q, hn⟩) hq

theorem sites_disjoint {T S : Finset P} (hTS : Disjoint T S)
    (h : ∀ k ∈ T, Disjoint (nbrs site k) S) {k q : P} (hk : k ∈ T) (hq : q ∈ S) :
    Disjoint (site q) (site k) := by
  by_contra hn
  refine disjoint_left.1 (h k hk) (mem_erase.2 ⟨?_, mem_filter.2 ⟨mem_univ q, hn⟩⟩) hq
  rintro rfl
  exact disjoint_left.1 hTS hk hq

/-- **Selection rule**, for any order of the factors. -/
theorem word_eq_zero (m : LocalModel v bd C I site siteW r W x D) (L : List P) (S : Finset P)
    (h : ¬ ∃ n ∈ chains S, bdy bd n = C) : I (word r L S * W) = 0 := by
  obtain ⟨c, hcS, hcC⟩ := exists_separating bd S C h
  have hfix : ∀ j : ZMod p, m.τ (fun e => j * c e) (word r L S) = word r L S := by
    intro j
    rw [word, map_list_prod, List.map_map]
    refine congrArg List.prod (List.map_congr_left fun q _ => ?_)
    rw [Function.comp_apply]
    split_ifs with hq
    · exact m.τ_r _ q (by rw [CentreModel.pair_mul, hcS q hq, mul_zero])
    · exact map_one _
  have h1 : ∑ j : ZMod p, I (m.τ (fun e => j * c e) (word r L S * W)) = 0 := by
    simp only [map_mul, hfix]
    rw [← map_sum, ← mul_sum, m.τ_W c hcC, mul_zero, map_zero]
  simp only [m.I_τ, sum_const, card_univ, ZMod.card, nsmul_eq_mul] at h1
  have h2 := congrArg v h1
  rw [v.map_mul, v.map_zero] at h2
  exact v.eq_zero.1 ((mul_eq_zero.1 h2).resolve_left (v.ne_zero m.p_ne))

/-- The weights without and with the observable are local. -/
theorem inserted (m : LocalModel v bd C I site siteW r W x D) (hx : 0 ≤ x) {L : List P}
    (hL : L.Nodup) (hall : ∀ q, q ∈ L) {f : 𝒜} {Y : Finset X} (hf : f ∈ m.F Y) {B : K}
    (hfB : m.N f ≤ B) :
    Inserted v (nbrs site) (fun S => I (word r L S)) x (touching site Y) B
      (fun S => I (word r L S * f)) where
  small S := by
    have h := word_size hx m.N_one m.N_nonneg m.N_mul m.r_le L hL S
      fun q _ => List.mem_toFinset.2 (hall q)
    calc _ ≤ m.N (word r L S) * m.N f := (m.I_le _).trans (m.N_mul _ _)
      _ ≤ x ^ S.card * B := mul_le_mul h hfB (m.N_nonneg _) (pow_nonneg hx _)
      _ = _ := mul_comm _ _
  local_ T S hTS hnb hB := by
    have hd : ∀ q ∈ S, Disjoint (T.biUnion site) (site q) := fun q hq =>
      (disjoint_biUnion_left _ _ _).2 fun k hk => (sites_disjoint hTS hnb hk hq).symm
    have hwT : ∀ L' : List P, word r L' T ∈ m.F (T.biUnion site) := fun L' =>
      word_mem m.F m.F_mono m.r_mem L' T fun q hq => subset_biUnion_of_mem site hq
    have hwS : word r L S ∈ m.F (S.biUnion site) :=
      word_mem m.F m.F_mono m.r_mem L S fun q hq => subset_biUnion_of_mem site hq
    have hfS : Disjoint Y (S.biUnion site) :=
      (disjoint_biUnion_right _ _ _).2 fun q hq => (disjoint_sites hB hq).symm
    have hTS' : Disjoint (T.biUnion site ∪ Y) (S.biUnion site) :=
      disjoint_union_left.2 ⟨(disjoint_biUnion_right _ _ _).2 hd, hfS⟩
    rw [word_union L hTS fun q hq L' => m.comm (hd q hq) _ (hwT L') _ (m.r_mem q), mul_assoc,
      ← (m.comm hfS f hf _ hwS).eq, ← mul_assoc]
    exact m.indep hTS' _ (Submonoid.mul_mem _ (m.F_mono subset_union_left (hwT L))
      (m.F_mono subset_union_right hf)) _ hwS

/-- **Area bound for observables that do not commute.** -/
theorem noncommuting_area_bound {Δ : ℕ} {x₀ ρ u β : K} (h : Rates Δ x₀ u β) (h0 : 0 ≤ ρ)
    (h1 : ρ ≤ 1) (m : LocalModel v bd C I site siteW r W (ρ * x₀) D)
    (hdeg : ∀ q, (nbrs site q).card ≤ Δ) {A₀ : ℕ}
    (harea : ∀ n : P → ZMod p, bdy bd n = C → A₀ ≤ (supp n).card) {L : List P} (hL : L.Nodup)
    (hall : ∀ q, q ∈ L) :
    v (I ((L.map fun q => 1 + r q).prod * W)) ≤
      D * β ^ (touching site siteW).card * ρ ^ A₀ * v (I (L.map fun q => 1 + r q).prod) := by
  have hx : 0 ≤ ρ * x₀ := mul_nonneg h0 h.x_nonneg
  have hφ := m.inserted hx hL hall (m.F ∅).one_mem m.N_one
  have hB : touching site (∅ : Finset X) = ∅ := by simp [touching]
  simp only [mul_one, hB] at hφ
  have key := area_le h h0 h1 hdeg hφ ((m.N_nonneg W).trans m.W_le)
    (m.inserted hx hL hall m.W_mem m.W_le) (A₀ := A₀) (fun S hS => ?_) L.toFinset
  · simpa only [prod_one_add r L hL, sum_mul, map_sum, total] using key
  · have : ∃ n ∈ chains S, bdy bd n = C := by
      by_contra hn
      exact hS (m.word_eq_zero L S hn)
    obtain ⟨n, hn, hb⟩ := this
    exact (harea n hb).trans (card_le_card (supp_subset hn))

/-- The partition function is not zero. -/
theorem partition_ne_zero [Nontrivial R] {Δ : ℕ} {x₀ u β : K} (h : Rates Δ x₀ u β)
    (m : LocalModel v bd C I site siteW r W x₀ D) (hdeg : ∀ q, (nbrs site q).card ≤ Δ)
    {L : List P} (hL : L.Nodup) (hall : ∀ q, q ∈ L) : I (L.map fun q => 1 + r q).prod ≠ 0 := by
  have hφ := m.inserted h.x_nonneg hL hall (m.F ∅).one_mem m.N_one
  have hB : touching site (∅ : Finset X) = ∅ := by simp [touching]
  simp only [mul_one, hB] at hφ
  have key := pow_le_total h hdeg hφ (by simp [word, m.I_one]) L.toFinset
  intro h0
  have h1 : total (fun S => I (word r L S)) L.toFinset = 0 := by
    rw [total, ← map_sum, ← prod_one_add r L hL, h0]
  rw [h1, v.map_zero] at key
  exact absurd key (not_le.2 (pow_pos (sub_pos.2 h.u_lt_one) _))

end LocalModel

end PeelingAreaBound
