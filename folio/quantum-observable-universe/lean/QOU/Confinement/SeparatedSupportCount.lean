import Mathlib.Tactic
import Mathlib.Algebra.MonoidAlgebra.Basic

/-!
# Separated supports: the exact count of words after one inductive step

Content block: `prop:separated-support-count`.

The Hecke algebra `H_n(q)` has a basis `T_w` indexed by `w ∈ S_n`, and the rule
`T_x T_y = T_{xy}` whenever the lengths add, `ℓ(xy) = ℓ(x) + ℓ(y)` (Iwahori–Matsumoto).
`HeckeBasis` records exactly this rule for a ring `H` with a central copy of the
coefficient ring `R`; nothing else is assumed. The length is the inversion count.

Cut the strands at an adjacent pair `a < b`. A *left* word fixes every position `≥ b`,
a *right* word fixes every position `≤ a`, and `s = (a b)` is the joining crossing.
For left `u`, `x ∈ {1, s}` and right `v`:

* `len_mul_of_preserves`: lengths add when `x` does not re-invert a pair inverted by `y`;
* `len_left_swap`, `len_left_swap_right`, `len_left_right`: the lengths in `u x v` add,
  so `T_u T_x T_v = T_{u x v}` (`T_mul_T_mul_T`);
* `word_injOn`: the word map `(u, x, v) ↦ u x v` is injective;
* `elt_mul_elt_mul_elt`: the product of three elements with these supports is the
  element whose coefficient at `u x v` is the product of the three coefficients;
* `card_support_le`, `card_support_eq`: its number of basis words is at most, and over a
  ring with no zero divisors exactly, the product of the three numbers of words;
* `support_subset_image`: the no-splitting hypothesis of
  `QOU.Interactions.inductive_gb_reduction_bound`, derived;
* `groupAlgebra`: at `q = 1` the group algebra `R[S_n]` is a `HeckeBasis`.

Ring-first: `R` is any commutative ring; no field, no fractions.
-/

namespace QOU.Interactions.SeparatedSupportCount

open Equiv Finset

variable {n : ℕ}

/-- The inversion pairs `(i, j)`, `i < j`, `x j < x i`, of a permutation. -/
def invPairs (x : Perm (Fin n)) : Finset (Fin n × Fin n) :=
  univ.filter fun p => p.1 < p.2 ∧ x p.2 < x p.1

/-- The length of a permutation: its number of inversions. -/
def len (x : Perm (Fin n)) : ℕ := (invPairs x).card

/-- **Lengths add** when `x` keeps the order of every pair that `y` inverts. -/
theorem len_mul_of_preserves (x y : Perm (Fin n))
    (h : ∀ i j, i < j → y j < y i → x (y j) < x (y i)) :
    len (x * y) = len x + len y := by
  set B : Finset (Fin n × Fin n) :=
    univ.filter fun p => p.1 < p.2 ∧ y p.1 < y p.2 ∧ x (y p.2) < x (y p.1) with hB
  have hU : invPairs (x * y) = invPairs y ∪ B := by
    ext ⟨i, j⟩
    have m1 : (i, j) ∈ invPairs (x * y) ↔ i < j ∧ x (y j) < x (y i) :=
      mem_filter.trans (and_iff_right (mem_univ _))
    have m2 : (i, j) ∈ invPairs y ↔ i < j ∧ y j < y i :=
      mem_filter.trans (and_iff_right (mem_univ _))
    have m3 : (i, j) ∈ B ↔ i < j ∧ y i < y j ∧ x (y j) < x (y i) :=
      mem_filter.trans (and_iff_right (mem_univ _))
    rw [mem_union, m1, m2, m3]
    constructor
    · rintro ⟨hij, hx⟩
      rcases lt_trichotomy (y i) (y j) with hy | hy | hy
      · exact Or.inr ⟨hij, hy, hx⟩
      · exact absurd (y.injective hy) (ne_of_lt hij)
      · exact Or.inl ⟨hij, hy⟩
    · rintro (⟨hij, hy⟩ | ⟨hij, _, hx⟩)
      · exact ⟨hij, h i j hij hy⟩
      · exact ⟨hij, hx⟩
  have hD : Disjoint (invPairs y) B := by
    rw [Finset.disjoint_left]
    rintro ⟨i, j⟩ h1 h2
    simp only [invPairs, hB, mem_filter, mem_univ, true_and] at h1 h2
    exact lt_asymm h1.2 h2.2.1
  have hBc : B.card = len x := by
    unfold len
    refine Finset.card_bij (fun p _ => (y p.1, y p.2)) ?_ ?_ ?_
    · rintro ⟨i, j⟩ hp
      simp only [invPairs, hB, mem_filter, mem_univ, true_and] at hp ⊢
      exact ⟨hp.2.1, hp.2.2⟩
    · rintro ⟨i, j⟩ _ ⟨i', j'⟩ _ he
      simp only [Prod.mk.injEq] at he
      rw [y.injective he.1, y.injective he.2]
    · rintro ⟨a, b⟩ hq
      simp only [invPairs, mem_filter, mem_univ, true_and] at hq
      have hlt : y.symm a < y.symm b := by
        rcases lt_trichotomy (y.symm a) (y.symm b) with hh | hh | hh
        · exact hh
        · exact absurd (y.symm.injective hh) (ne_of_lt hq.1)
        · have := h _ _ hh (by simpa using hq.1)
          simp only [Equiv.apply_symm_apply] at this
          exact absurd this (lt_asymm hq.2)
      refine ⟨(y.symm a, y.symm b), ?_, by simp⟩
      simp only [hB, mem_filter, mem_univ, true_and, Equiv.apply_symm_apply]
      exact ⟨hlt, hq.1, hq.2⟩
  unfold len
  rw [hU, card_union_of_disjoint hD, hBc, add_comm]
  rfl

/-- A cut between two adjacent positions `a < b`. -/
structure Cut (n : ℕ) where
  a : Fin n
  b : Fin n
  lt : a < b
  adj : ∀ i : Fin n, i ≤ a ∨ b ≤ i

/-- A left word fixes every position at or past `b`. -/
def IsLeft (c : Cut n) (u : Perm (Fin n)) : Prop := ∀ i, c.b ≤ i → u i = i

/-- A right word fixes every position at or before `a`. -/
def IsRight (c : Cut n) (v : Perm (Fin n)) : Prop := ∀ i, i ≤ c.a → v i = i

/-- The joining crossing `s = (a b)`. -/
def Cut.s (c : Cut n) : Perm (Fin n) := swap c.a c.b

section Cut

variable (c : Cut n)

theorem IsLeft.apply_le {c : Cut n} {u : Perm (Fin n)} (hu : IsLeft c u) {i : Fin n}
    (hi : i ≤ c.a) : u i ≤ c.a := by
  rcases c.adj (u i) with h | h
  · exact h
  · have := hu _ h
    have := u.injective this
    exact absurd (this ▸ h) (not_le.mpr (lt_of_le_of_lt hi c.lt))

theorem IsRight.le_apply {c : Cut n} {v : Perm (Fin n)} (hv : IsRight c v) {i : Fin n}
    (hi : c.b ≤ i) : c.b ≤ v i := by
  rcases c.adj (v i) with h | h
  · have := hv _ h
    have := v.injective this
    exact absurd (this ▸ h) (not_le.mpr (lt_of_lt_of_le c.lt hi))
  · exact h

theorem IsLeft.inv {c : Cut n} {u : Perm (Fin n)} (hu : IsLeft c u) : IsLeft c u⁻¹ := by
  intro i hi
  rw [Perm.inv_eq_iff_eq, hu i hi]

theorem IsRight.inv {c : Cut n} {v : Perm (Fin n)} (hv : IsRight c v) : IsRight c v⁻¹ := by
  intro i hi
  rw [Perm.inv_eq_iff_eq, hv i hi]

theorem IsLeft.mul {c : Cut n} {u u' : Perm (Fin n)} (hu : IsLeft c u) (hu' : IsLeft c u') :
    IsLeft c (u * u') := by
  intro i hi
  rw [Perm.mul_apply, hu' i hi, hu i hi]

theorem IsRight.mul {c : Cut n} {v v' : Perm (Fin n)} (hv : IsRight c v)
    (hv' : IsRight c v') : IsRight c (v * v') := by
  intro i hi
  rw [Perm.mul_apply, hv' i hi, hv i hi]

/-- The only pair that `s` inverts is `(a, b)`. -/
theorem s_inverts {i j : Fin n} (hij : i < j) (h : c.s j < c.s i) : i = c.a ∧ j = c.b := by
  have ha := c.lt
  have hi := c.adj i
  have hj := c.adj j
  unfold Cut.s at h
  rw [swap_apply_def, swap_apply_def] at h
  split_ifs at h <;>
    (simp only [Fin.lt_def, Fin.le_def, Fin.ext_iff] at *; constructor <;> omega)

/-- A pair that a right word inverts lies past the cut. -/
theorem IsRight.inverts {v : Perm (Fin n)} (hv : IsRight c v) {i j : Fin n} (hij : i < j)
    (h : v j < v i) : c.b ≤ i ∧ c.b ≤ j := by
  have key : c.b ≤ i := by
    rcases c.adj i with hi | hi
    · exfalso
      rw [hv i hi] at h
      rcases c.adj j with hj | hj
      · rw [hv j hj] at h
        exact lt_asymm hij h
      · exact absurd (lt_of_lt_of_le (lt_of_le_of_lt hi c.lt) (hv.le_apply hj))
          (not_lt.mpr h.le)
    · exact hi
  exact ⟨key, le_trans key hij.le⟩

theorem len_left_swap {u : Perm (Fin n)} (hu : IsLeft c u) :
    len (u * c.s) = len u + len c.s := by
  refine len_mul_of_preserves _ _ fun i j hij h => ?_
  obtain ⟨rfl, rfl⟩ := s_inverts c hij h
  unfold Cut.s
  rw [swap_apply_right, swap_apply_left, hu _ le_rfl]
  exact lt_of_le_of_lt (hu.apply_le le_rfl) c.lt

/-- Past the cut, `u s` moves only `b`, which it sends to `u a ≤ a`. -/
theorem left_swap_apply {u : Perm (Fin n)} (hu : IsLeft c u) {e : Fin n} (he : c.b ≤ e) :
    (u * c.s) e = if e = c.b then u c.a else e := by
  rw [Perm.mul_apply]
  unfold Cut.s
  split_ifs with h
  · rw [h, swap_apply_right]
  · have hea : e ≠ c.a := by rintro rfl; exact absurd he (not_le.mpr c.lt)
    rw [swap_apply_of_ne_of_ne hea h, hu e he]

theorem len_left_swap_right {u v : Perm (Fin n)} (hu : IsLeft c u) (hv : IsRight c v) :
    len (u * c.s * v) = len (u * c.s) + len v := by
  refine len_mul_of_preserves _ _ fun i j hij h => ?_
  obtain ⟨hi, hj⟩ := hv.inverts c hij h
  have hbj := hv.le_apply hj
  have hbi := hv.le_apply hi
  rw [left_swap_apply c hu hbj, left_swap_apply c hu hbi]
  have hne : v i ≠ c.b := fun he => absurd (he ▸ h) (not_lt.mpr hbj)
  rw [if_neg hne]
  split_ifs with h1
  · exact lt_of_le_of_lt (hu.apply_le le_rfl) (lt_of_lt_of_le c.lt hbi)
  · exact h

theorem len_left_right {u v : Perm (Fin n)} (hu : IsLeft c u) (hv : IsRight c v) :
    len (u * v) = len u + len v := by
  refine len_mul_of_preserves _ _ fun i j hij h => ?_
  obtain ⟨hi, hj⟩ := hv.inverts c hij h
  rw [hu _ (hv.le_apply hj), hu _ (hv.le_apply hi)]
  exact h

/-- **The word map is injective** on left words, `{1, s}` and right words. -/
theorem word_injOn {u u' x x' v v' : Perm (Fin n)} (hu : IsLeft c u) (hu' : IsLeft c u')
    (hx : x = 1 ∨ x = c.s) (hx' : x' = 1 ∨ x' = c.s) (hv : IsRight c v)
    (hv' : IsRight c v') (he : u * x * v = u' * x' * v') : u = u' ∧ x = x' ∧ v = v' := by
  -- a crossing term `s` sends some position past the cut to one before it; `1` does not
  have hno : ∀ {u v : Perm (Fin n)}, IsLeft c u → IsRight c v →
      ∀ i, c.b ≤ i → c.b ≤ (u * 1 * v) i := by
    intro u v hu hv i hi
    rw [mul_one, Perm.mul_apply, hu _ (hv.le_apply hi)]
    exact hv.le_apply hi
  have hyes : ∀ {u v : Perm (Fin n)}, IsLeft c u → IsRight c v →
      ∃ i, c.b ≤ i ∧ (u * c.s * v) i ≤ c.a := by
    intro u v hu hv
    refine ⟨v⁻¹ c.b, hv.inv.le_apply le_rfl, ?_⟩
    rw [Perm.mul_apply, show v (v⁻¹ c.b) = c.b from v.apply_symm_apply _, left_swap_apply c hu le_rfl, if_pos rfl]
    exact hu.apply_le le_rfl
  have hxx : x = x' := by
    rcases hx with rfl | rfl <;> rcases hx' with rfl | rfl
    · rfl
    · obtain ⟨i, hi, h⟩ := hyes hu' hv'
      rw [← he] at h
      exact absurd (lt_of_le_of_lt h (lt_of_lt_of_le c.lt (hno hu hv i hi))) (lt_irrefl _)
    · obtain ⟨i, hi, h⟩ := hyes hu hv
      rw [he] at h
      exact absurd (lt_of_le_of_lt h (lt_of_lt_of_le c.lt (hno hu' hv' i hi))) (lt_irrefl _)
    · rfl
  subst hxx
  set α := u'⁻¹ * u with hα
  set β := v' * v⁻¹ with hβ
  have hαL : IsLeft c α := hu'.inv.mul hu
  have hβR : IsRight c β := hv'.mul hv.inv
  have hαβ : α * x = x * β := by
    calc α * x = u'⁻¹ * (u * x * v) * v⁻¹ := by rw [hα]; group
      _ = u'⁻¹ * (u' * x * v') * v⁻¹ := by rw [he]
      _ = x * β := by rw [hβ]; group
  have hα1 : α = 1 := by
    rcases hx with rfl | rfl
    · rw [mul_one, one_mul] at hαβ
      refine Equiv.ext fun i => ?_
      rw [Perm.one_apply]
      rcases c.adj i with hi | hi
      · rw [hαβ, hβR i hi]
      · rw [hαL i hi]
    · -- α fixes every position other than `a`, hence also `a`
      have hfix : ∀ i, i ≠ c.a → α i = i := by
        intro i hia
        rcases c.adj i with hi | hi
        · have hib : i ≠ c.b := fun h => absurd (h ▸ hi) (not_le.mpr c.lt)
          have := congrArg (· i) hαβ
          simp only [Perm.mul_apply] at this
          unfold Cut.s at this
          rw [swap_apply_of_ne_of_ne hia hib, hβR i hi, swap_apply_of_ne_of_ne hia hib]
            at this
          exact this
        · exact hαL i hi
      refine Equiv.ext fun i => ?_
      rw [Perm.one_apply]
      by_cases hia : i = c.a
      · subst hia
        by_contra hne
        exact hne (α.injective (hfix _ hne))
      · rw [hfix i hia]
  have hu1 : u = u' := by
    have : u'⁻¹ * u = 1 := hα1
    rw [inv_mul_eq_one] at this
    exact this.symm
  refine ⟨hu1, rfl, ?_⟩
  subst hu1
  have : v' * v⁻¹ = 1 := by
    rw [← hβ]
    have := hαβ
    rw [hα1, one_mul] at this
    rcases hx with rfl | rfl
    · rw [one_mul] at this; exact this.symm
    · exact (mul_eq_left.mp this.symm)
  rw [mul_inv_eq_one] at this
  exact this.symm

end Cut

/-! ### The Hecke basis rule and the product of separated elements -/

/-- A ring `H` with a central copy `ι` of `R` and elements `T w`, `w ∈ S_n`, that are
    linearly independent over `R` and multiply by the Iwahori–Matsumoto rule
    `T_x T_y = T_{xy}` when lengths add. The Hecke algebra `H_n(q)` is one. -/
structure HeckeBasis (R H : Type*) [CommRing R] [Ring H] (n : ℕ) where
  ι : R →+* H
  T : Perm (Fin n) → H
  central : ∀ r x, ι r * x = x * ι r
  T_one : T 1 = 1
  T_mul : ∀ x y, len (x * y) = len x + len y → T x * T y = T (x * y)
  indep : ∀ F : Perm (Fin n) →₀ R, (F.sum fun w r => ι r * T w) = 0 → F = 0

variable {R H : Type*} [CommRing R] [Ring H]

/-- The element `∑_w F(w) T_w`; its number of basis words is `|supp F|`. -/
def elt (B : HeckeBasis R H n) (F : Perm (Fin n) →₀ R) : H :=
  F.sum fun w r => B.ι r * B.T w

/-- Coefficients are unique, so the number of basis words is well defined. -/
theorem elt_injective (B : HeckeBasis R H n) : Function.Injective (elt B) := by
  intro F G h
  have : elt B (F - G) = 0 := by
    unfold elt at *
    rw [Finsupp.sum_sub_index (fun _ _ _ => by rw [map_sub, sub_mul]), h, sub_self]
  exact sub_eq_zero.mp (B.indep _ this)

theorem T_mul_T_mul_T (c : Cut n) (B : HeckeBasis R H n) {u x v : Perm (Fin n)}
    (hu : IsLeft c u) (hx : x = 1 ∨ x = c.s) (hv : IsRight c v) :
    B.T u * B.T x * B.T v = B.T (u * x * v) := by
  rcases hx with rfl | rfl
  · rw [B.T_one, mul_one, mul_one, B.T_mul _ _ (len_left_right c hu hv)]
  · rw [B.T_mul _ _ (len_left_swap c hu), B.T_mul _ _ (len_left_swap_right c hu hv)]

/-- The word map `(u, x, v) ↦ u x v`. -/
def word (p : Perm (Fin n) × Perm (Fin n) × Perm (Fin n)) : Perm (Fin n) :=
  p.1 * p.2.1 * p.2.2

/-- The product of `f`, `g`, `h`, as coefficients: `∑ single (u x v) (f u · g x · h v)`. -/
noncomputable def prod3 (f g h : Perm (Fin n) →₀ R) : Perm (Fin n) →₀ R :=
  ∑ p ∈ f.support ×ˢ g.support ×ˢ h.support,
    Finsupp.single (word p) (f p.1 * g p.2.1 * h p.2.2)

/-- Separated supports: `f` on left words, `g` on `{1, s}`, `h` on right words. -/
structure Separated (c : Cut n) (f g h : Perm (Fin n) →₀ R) : Prop where
  left : ∀ u ∈ f.support, IsLeft c u
  mid : ∀ x ∈ g.support, x = 1 ∨ x = c.s
  right : ∀ v ∈ h.support, IsRight c v

theorem elt_sum (B : HeckeBasis R H n) {ι' : Type*} (s : Finset ι')
    (F : ι' → Perm (Fin n) →₀ R) : elt B (∑ i ∈ s, F i) = ∑ i ∈ s, elt B (F i) := by
  unfold elt
  refine (Finsupp.sum_finset_sum_index ?_ ?_).symm
  · intro a; rw [map_zero, zero_mul]
  · intro a b₁ b₂; rw [map_add, add_mul]

/-- **The product of separated elements** is `elt (prod3 f g h)`: no word splits. -/
theorem elt_mul_elt_mul_elt (c : Cut n) (B : HeckeBasis R H n) {f g h : Perm (Fin n) →₀ R}
    (hs : Separated c f g h) :
    elt B f * elt B g * elt B h = elt B (prod3 f g h) := by
  rw [prod3, elt_sum]
  have hsing : ∀ w r, elt B (Finsupp.single w r) = B.ι r * B.T w := fun w r => by
    unfold elt; exact Finsupp.sum_single_index (by rw [map_zero, zero_mul])
  simp only [hsing]
  unfold elt Finsupp.sum
  rw [Finset.sum_mul_sum, Finset.sum_mul, Finset.sum_product]
  refine Finset.sum_congr rfl fun u hu => ?_
  rw [Finset.sum_mul, Finset.sum_product]
  refine Finset.sum_congr rfl fun x hx => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun v hv => ?_
  simp only [word, map_mul]
  rw [← T_mul_T_mul_T c B (hs.left u hu) (hs.mid x hx) (hs.right v hv)]
  have hc := B.central
  have e1 : B.T u * B.ι (g x) = B.ι (g x) * B.T u := (hc _ _).symm
  have e2 : ∀ y : H, y * B.ι (h v) = B.ι (h v) * y := fun y => (hc _ _).symm
  calc B.ι (f u) * B.T u * (B.ι (g x) * B.T x) * (B.ι (h v) * B.T v)
      = B.ι (f u) * (B.T u * B.ι (g x)) * B.T x * B.ι (h v) * B.T v := by
        simp only [mul_assoc]
    _ = B.ι (f u) * B.ι (g x) * (B.T u * B.T x * B.ι (h v)) * B.T v := by
        rw [e1]; simp only [mul_assoc]
    _ = _ := by rw [e2]; simp only [mul_assoc]

/-- **No splitting:** every word of the product is `u x v` for one triple of words. This is
    the hypothesis `hstep` of `QOU.Interactions.inductive_gb_reduction_bound`. -/
theorem support_subset_image (f g h : Perm (Fin n) →₀ R) :
    (prod3 f g h).support ⊆ (f.support ×ˢ g.support ×ˢ h.support).image word := by
  intro w hw
  obtain ⟨p, hp, hwp⟩ := Finset.mem_biUnion.mp (Finsupp.support_finset_sum hw)
  rw [Finset.mem_image]
  exact ⟨p, hp, (Finset.mem_singleton.mp (Finsupp.support_single_subset hwp)).symm⟩

/-- **At most the product** of the three numbers of words. -/
theorem card_support_le (f g h : Perm (Fin n) →₀ R) :
    (prod3 f g h).support.card ≤ f.support.card * g.support.card * h.support.card := by
  calc (prod3 f g h).support.card
      ≤ ((f.support ×ˢ g.support ×ˢ h.support).image word).card :=
        card_le_card (support_subset_image f g h)
    _ ≤ (f.support ×ˢ g.support ×ˢ h.support).card := card_image_le
    _ = _ := by rw [card_product, card_product, mul_assoc]

theorem word_injOn' (c : Cut n) {f g h : Perm (Fin n) →₀ R} (hs : Separated c f g h) :
    Set.InjOn (word (n := n)) ↑(f.support ×ˢ g.support ×ˢ h.support) := by
  rintro ⟨u, x, v⟩ hp ⟨u', x', v'⟩ hp' he
  simp only [coe_product, Set.mem_prod, mem_coe] at hp hp'
  obtain ⟨h1, h2, h3⟩ := word_injOn c (hs.left u hp.1) (hs.left u' hp'.1) (hs.mid x hp.2.1)
    (hs.mid x' hp'.2.1) (hs.right v hp.2.2) (hs.right v' hp'.2.2) he
  rw [h1, h2, h3]

/-- **Exactly the product** over a ring with no zero divisors: the words `u x v` are
    distinct and their coefficients `f u · g x · h v` are nonzero. -/
theorem card_support_eq [NoZeroDivisors R] (c : Cut n) {f g h : Perm (Fin n) →₀ R}
    (hs : Separated c f g h) :
    (prod3 f g h).support.card = f.support.card * g.support.card * h.support.card := by
  refine le_antisymm (card_support_le f g h) ?_
  have hinj := word_injOn' c hs
  have hsub : (f.support ×ˢ g.support ×ˢ h.support).image word ⊆ (prod3 f g h).support := by
    intro w hw
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hw
    rw [Finsupp.mem_support_iff, prod3, Finsupp.finset_sum_apply,
      Finset.sum_eq_single p]
    · rw [Finsupp.single_eq_same]
      simp only [mem_product, Finsupp.mem_support_iff] at hp
      exact mul_ne_zero (mul_ne_zero hp.1 hp.2.1) hp.2.2
    · intro p' hp' hne
      rw [Finsupp.single_apply, if_neg (fun h => hne (hinj hp' hp h))]
    · intro hnot; exact absurd hp hnot
  calc f.support.card * g.support.card * h.support.card
      = (f.support ×ˢ g.support ×ˢ h.support).card := by
        rw [card_product, card_product, mul_assoc]
    _ = ((f.support ×ˢ g.support ×ˢ h.support).image word).card :=
        (card_image_of_injOn hinj).symm
    _ ≤ _ := card_le_card hsub

/-- **Non-vacuity, `q = 1`:** the group algebra `R[S_n]` is a `HeckeBasis`. -/
noncomputable def groupAlgebra (R : Type*) [CommRing R] (n : ℕ) :
    HeckeBasis R (MonoidAlgebra R (Perm (Fin n))) n where
  ι := MonoidAlgebra.singleOneRingHom
  T w := MonoidAlgebra.single w 1
  central r x := MonoidAlgebra.single_one_comm r x
  T_one := rfl
  T_mul x y _ := by rw [MonoidAlgebra.single_mul_single, one_mul]
  indep F hF := by
    have hfun : (fun w r => (MonoidAlgebra.singleOneRingHom r :
        MonoidAlgebra R (Perm (Fin n))) * MonoidAlgebra.single w 1)
        = fun w r => MonoidAlgebra.single w r := by
      funext w r
      exact (MonoidAlgebra.single_mul_single 1 w r 1).trans (by rw [one_mul, mul_one])
    rw [hfun] at hF
    have h := congrArg (MonoidAlgebra.coeffLinearEquiv R) hF
    rw [map_finsuppSum, map_zero] at h
    exact (Finsupp.sum_single F).symm.trans h

end QOU.Interactions.SeparatedSupportCount
