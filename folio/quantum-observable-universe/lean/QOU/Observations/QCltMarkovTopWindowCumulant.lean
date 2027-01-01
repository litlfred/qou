import QOU.Observations.QCltMarkovTopWindowMoment
import QOU.Observations.CrossingChainTangentNumbers

/-!
# The joint cumulant of a pair word, and the top window, at `ε = 1/δ`

Setting as in `QCltMarkovTopWindowMoment`, with `δε = 1` and `β = 1 − ε²`. For a word `u`,
`χ_i(u) = 1` when the chords of `i − 1` and `i` cross in `u`.

## Main results

* `cum_pair`: **for a pair word `w` on `Fin (m + 1)`,
  `cum(w) = β ∏_{i < m} (−χ_i(w)) = (−1)^m β ∏ χ_i(w)`.**
* `topWindow_eq_crossChain`: hence **`W_{2k}(k) = (−1)^{k−1} β N_k`** (`k = m + 1`), with
  `N_k = crossChain k` the number of crossing chains.
* `cum_eq_kc`: more generally the joint cumulant of any word with every index at most twice
  is the closed form `kc β`: `β ∏ (−χ_i)` on a pair word whose support is an interval, `0`
  otherwise.

## Route (Mayer expansion on the path, without set partitions)

1. `cum_eq_of_rec`: a function satisfying the first-letter moment–cumulant recursion on a
   family of words closed under it is the joint cumulant there.
2. `mayer`: for a word `l` with every index twice or not at all and any letter `c` of `l`,
   `Σ_{(u, v) split of l, c ∈ u} κ(u) M(v) = M(l)`. Induction on the level, peeling the top
   chord `t`: splits with `t` in `v` are reduced by `sum_splits_filter` and the top-chord
   formula `M_top_chord`; splits with `t` in `u` by `sum_splits_filter_snd` and
   `κ(u) = kw(u, t) κ(u ∖ t)` (`kc_top`). The two parts recombine to
   `(β − χ_t) M(l ∖ t) = M(l)`; when `c = t`, the induction hypothesis is used with the
   distinguished letter `t − 1`.
3. `M_rec_kc`: words with a letter occurring once have both sides `0`
   (`M_eq_zero_of_count_one`), so the recursion of step 1 holds for every word with each
   index at most twice.

No empirical input.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127
-/

namespace QOU.Observations.QCltMarkovTopWindow

open Finset
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovCumulants
open QOU.Observations.QCltMarkovCumulantsAllOrders QOU.Observations.QCltMarkovCumulantSlopeSharp

/-! ## Generic facts about splits -/

section Splits

variable {ι K : Type*} [CommRing K]

theorem splits_map {α : Type*} (g : ι → α) (l : List ι) :
    splits (l.map g) = (splits l).map (fun p => (p.1.map g, p.2.map g)) := by
  simp [splits, splitsT_map]

theorem sublist_of_mem_splits : ∀ {l : List ι} {p : List ι × List ι}, p ∈ splits l →
    p.1.Sublist l ∧ p.2.Sublist l
  | [], p, h => by simp [splits_nil] at h; subst h; simp
  | b :: l, p, h => by
    rw [splits_cons] at h
    simp only [List.mem_append, List.mem_map] at h
    rcases h with ⟨q, hq, rfl⟩ | ⟨q, hq, rfl⟩
    · obtain ⟨h1, h2⟩ := sublist_of_mem_splits hq
      exact ⟨h1.cons_cons b, h2.cons b⟩
    · obtain ⟨h1, h2⟩ := sublist_of_mem_splits hq
      exact ⟨h1.cons b, h2.cons_cons b⟩

/-- Exactly one split has an empty first part. -/
theorem sum_splits_fst_nil : ∀ (l : List ι) (F : List ι → List ι → K),
    ((splits l).map (fun q => if q.1.isEmpty then F q.1 q.2 else 0)).sum = F [] l
  | [], F => by simp [splits_nil]
  | b :: l, F => by
    rw [splits_cons, List.map_append, List.sum_append, List.map_map, List.map_map]
    have e := sum_splits_fst_nil l (fun u v => F u (b :: v))
    simp only [Function.comp_def, List.isEmpty_cons, Bool.false_eq_true, if_false,
      List.map_const', List.sum_replicate, smul_zero, zero_add] at e ⊢
    exact e

/-- `sum_splits_filter` with the roles of the two parts exchanged. -/
theorem sum_splits_filter_snd (p : ι → Bool) : ∀ (l : List ι) (f : List ι → List ι → List ι → K),
    ((splits l).map (fun q => if q.2.all p then
        f (q.1.filter p) (q.1.filter (fun x => !p x)) q.2 else 0)).sum
      = ((splits (l.filter p)).map (fun q => f q.1 (l.filter (fun x => !p x)) q.2)).sum
  | [], f => by simp [splits_nil]
  | b :: l, f => by
    by_cases hb : p b = true
    · have e1 := sum_splits_filter_snd p l (fun u z w => f (b :: u) z w)
      have e2 := sum_splits_filter_snd p l (fun u z w => f u z (b :: w))
      rw [List.filter_cons_of_pos hb, splits_cons, splits_cons, List.map_append,
        List.map_append, List.sum_append, List.sum_append, List.map_map, List.map_map,
        List.map_map, List.map_map]
      simp only [Function.comp_def, List.all_cons, List.filter_cons, hb, Bool.true_and,
        Bool.not_true, Bool.false_eq_true, ite_true, ite_false] at e1 e2 ⊢
      rw [e1, e2]
    · have hb' : p b = false := by simpa using hb
      have e1 := sum_splits_filter_snd p l (fun u z w => f u (b :: z) w)
      rw [List.filter_cons_of_neg hb, splits_cons, List.map_append, List.sum_append,
        List.map_map, List.map_map]
      simp only [Function.comp_def, List.all_cons, List.filter_cons, hb', Bool.false_and,
        Bool.not_false, Bool.false_eq_true, ite_true, ite_false] at e1 ⊢
      simp only [List.map_const', List.sum_replicate, smul_zero, add_zero]
      exact e1

/-- **Uniqueness of cumulants.** If `κ` satisfies the first-letter moment–cumulant recursion
on a family of words closed under the recursion, it is the joint cumulant there. -/
theorem cum_eq_of_rec (M : List ι → K) (h0 : M [] = 1) (Q : List ι → Prop)
    (hQ : ∀ a l, Q (a :: l) → ∀ q ∈ splits l, Q (a :: q.1)) (κ : List ι → K)
    (hrec : ∀ a l, Q (a :: l) →
      M (a :: l) = ((splits l).map (fun q => κ (a :: q.1) * M q.2)).sum) :
    ∀ (n : ℕ) (a : ι) (l : List ι), l.length < n → Q (a :: l) → cum M (a :: l) = κ (a :: l)
  | 0, _, _, h, _ => absurd h (Nat.not_lt_zero _)
  | n + 1, a, l, hl, hq => by
    have ih := cum_eq_of_rec M h0 Q hQ κ hrec n
    rw [cum_cons, hrec a l hq, splits, List.map_cons, List.sum_cons, h0, mul_one]
    have : ((splitsT l).map (fun p => cum M (a :: p.1) * M p.2))
        = ((splitsT l).map (fun p => κ (a :: p.1) * M p.2)) :=
      List.map_congr_left (fun p hp => by
        rw [ih a p.1 (by have := length_lt_of_mem_splitsT hp; omega)
          (hQ a l hq p (List.mem_cons_of_mem _ hp))])
    rw [this]; ring

end Splits

/-! ## Crossing data under sublists -/

theorem length_filter_or {k : ℕ} {a b : Fin k} (hab : a ≠ b) : ∀ l : List (Fin k),
    (l.filter (fun x => decide (x = a) || decide (x = b))).length = l.count a + l.count b
  | [] => rfl
  | x :: l => by
    have ih := length_filter_or hab l
    by_cases h1 : x = a
    · subst h1; simp [hab, ih]; omega
    · by_cases h2 : x = b
      · subst h2; simp [h1, ih]; omega
      · simp [h1, h2, ih]

theorem crosses_sublist {k : ℕ} {u l : List (Fin k)} (h : u.Sublist l) {a b : Fin k}
    (hab : a ≠ b) (ha : u.count a = l.count a) (hb : u.count b = l.count b) :
    crosses u a b = crosses l a b := by
  have hf : u.filter (fun x => decide (x = a) || decide (x = b))
      = l.filter (fun x => decide (x = a) || decide (x = b)) :=
    (h.filter _).eq_of_length (by rw [length_filter_or hab, length_filter_or hab, ha, hb])
  simp only [crosses, hf]

theorem all_ne_iff {k : ℕ} (t : Fin k) (l : List (Fin k)) :
    l.all (fun x => decide (x ≠ t)) = true ↔ t ∉ l := by
  simp only [List.all_eq_true, ne_eq, decide_eq_true_eq]
  exact ⟨fun h ht => h t ht rfl, fun h x hx hxt => h (hxt ▸ hx)⟩

/-! ## The closed-form cumulant -/

section Kappa

variable {K : Type*} [CommRing K] (β : K)

/-- The weight of index `i` in the closed-form cumulant of `u`: `1` if `i` is absent, `0` if
it occurs other than twice, `−1` if its chord crosses that of `i − 1`, `0` if some smaller
index occurs (a non-crossing edge or a gap), and `β` at the bottom of the support. -/
def kw {N : ℕ} (u : List (Fin N)) (i : Fin N) : K :=
  if i ∉ u then 1 else if u.count i ≠ 2 then 0 else
  if ∃ x ∈ u, x.val + 1 = i.val ∧ crosses u x i = true then -1 else
  if ∃ x ∈ u, x.val < i.val then 0 else β

/-- **The closed-form cumulant** `κ(u) = ∏_i kw(u, i)`: for a pair word on an interval it is
`β ∏ (−χ_i)`, and it vanishes on every other word. -/
def kc {N : ℕ} (u : List (Fin N)) : K := ∏ i, kw β u i

theorem kc_nil {N : ℕ} : kc β ([] : List (Fin N)) = 1 := by simp [kc, kw]

theorem kc_eq_zero {N : ℕ} (u : List (Fin N)) (i : Fin N) (h : u.count i = 1) : kc β u = 0 :=
  Finset.prod_eq_zero (Finset.mem_univ i) (by
    have : i ∈ u := List.count_pos_iff.mp (by omega)
    simp [kw, h, this])

theorem kw_castSucc {N : ℕ} (u : List (Fin N)) (j : Fin N) :
    kw β (u.map Fin.castSucc) j.castSucc = kw β u j := by
  have hi : Function.Injective (Fin.castSucc : Fin N → Fin (N + 1)) := Fin.castSucc_injective _
  have e1 : (∃ x ∈ u.map Fin.castSucc, x.val + 1 = j.castSucc.val ∧
      crosses (u.map Fin.castSucc) x j.castSucc = true)
      ↔ ∃ x ∈ u, x.val + 1 = j.val ∧ crosses u x j = true := by
    simp only [List.mem_map, Fin.coe_castSucc]
    constructor
    · rintro ⟨_, ⟨x, hx, rfl⟩, h1, h2⟩
      exact ⟨x, hx, by simpa using h1, by rwa [crosses_map _ hi] at h2⟩
    · rintro ⟨x, hx, h1, h2⟩
      exact ⟨x.castSucc, ⟨x, hx, rfl⟩, by simpa using h1, by rwa [crosses_map _ hi]⟩
  have e2 : (∃ x ∈ u.map Fin.castSucc, x.val < j.castSucc.val) ↔ ∃ x ∈ u, x.val < j.val := by
    simp only [List.mem_map, Fin.coe_castSucc]
    constructor
    · rintro ⟨_, ⟨x, hx, rfl⟩, h1⟩; exact ⟨x, hx, by simpa using h1⟩
    · rintro ⟨x, hx, h1⟩; exact ⟨x.castSucc, ⟨x, hx, rfl⟩, by simpa using h1⟩
  simp only [kw, List.mem_map_of_injective hi, List.count_map_of_injective _ _ hi]
  rw [if_congr e1 rfl rfl, if_congr e2 rfl rfl]

theorem kc_castSucc {N : ℕ} (u : List (Fin N)) : kc β (u.map Fin.castSucc) = kc β u := by
  rw [kc, Fin.prod_univ_castSucc]
  have hl : Fin.last N ∉ u.map Fin.castSucc := by
    simp only [List.mem_map, not_exists, not_and]
    intro x _ h; exact absurd h (Fin.castSucc_lt_last x).ne
  simp only [kw_castSucc]
  have : kw β (u.map Fin.castSucc) (Fin.last N) = 1 := by simp [kw, hl]
  rw [this, mul_one]; rfl

theorem exists_mem_filter_iff {k : ℕ} (p : Fin k → Bool) (l : List (Fin k)) (P : Fin k → Prop)
    (h : ∀ x, P x → p x = true) : (∃ x ∈ l.filter p, P x) ↔ ∃ x ∈ l, P x :=
  ⟨fun ⟨x, hx, hP⟩ => ⟨x, List.mem_of_mem_filter hx, hP⟩,
    fun ⟨x, hx, hP⟩ => ⟨x, List.mem_filter.mpr ⟨hx, h x hP⟩, hP⟩⟩

/-- **The top weight.** If the top index `t` occurs twice in `u`, then
`κ(u) = kw(u, t) · κ(u ∖ t)`. -/
theorem kc_top {m : ℕ} (u : List (Fin (m + 2))) :
    kc β u = kw β u (Fin.last (m + 1)) *
      kc β (u.filter (fun x => decide (x ≠ Fin.last (m + 1)))) := by
  set t := Fin.last (m + 1)
  set p : Fin (m + 2) → Bool := fun x => decide (x ≠ t)
  have hpt : ∀ x : Fin (m + 2), x.val < t.val → p x = true := fun x hx => by
    simp only [p, ne_eq, decide_eq_true_eq]; rintro rfl; omega
  rw [kc, kc, Fin.prod_univ_castSucc (fun i => kw β u i),
    Fin.prod_univ_castSucc (fun i => kw β (u.filter p) i)]
  have htu : t ∉ u.filter p := by simp [p]
  have hlt : ∀ j : Fin (m + 1), j.castSucc.val < t.val := fun j => Fin.castSucc_lt_last j
  have hj : ∀ j : Fin (m + 1), kw β u j.castSucc = kw β (u.filter p) j.castSucc := by
    intro j
    have hpj := hpt _ (hlt j)
    have e0 : (j.castSucc ∈ u.filter p) ↔ j.castSucc ∈ u := by simp [List.mem_filter, hpj]
    have e1 : (∃ x ∈ u.filter p, x.val + 1 = j.castSucc.val ∧
        crosses (u.filter p) x j.castSucc = true)
        ↔ ∃ x ∈ u, x.val + 1 = j.castSucc.val ∧ crosses u x j.castSucc = true := by
      rw [← exists_mem_filter_iff p u _ (fun x hx => hpt x (by have := hlt j; omega))]
      refine exists_congr (fun x => and_congr_right (fun hx => and_congr_right (fun h1 => ?_)))
      rw [crosses_filter p u x _ (hpt x (by have := hlt j; omega)) hpj]
    have e2 : (∃ x ∈ u.filter p, x.val < j.castSucc.val) ↔ ∃ x ∈ u, x.val < j.castSucc.val :=
      exists_mem_filter_iff p u _ (fun x hx => hpt x (by have := hlt j; omega))
    simp only [kw, List.count_filter hpj]
    rw [if_congr e1 rfl rfl, if_congr e2 rfl rfl, if_congr (not_congr e0) rfl rfl]
  simp only [hj]
  have : kw β (u.filter p) t = 1 := by simp [kw, htu]
  rw [this]; ring

end Kappa

/-! ## The Mayer identity on the tower -/

section Tower

variable {K : Type*} [CommRing K] {δ ε : K} (T : MarkovTower δ ε)

/-- The top weight through the crossing data of an ambient word `l`. -/
theorem kw_top_eq {m : ℕ} (β : K) (l u : List (Fin (m + 2))) (hul : u.Sublist l)
    (ht : u.count (Fin.last (m + 1)) = 2) (htl : l.count (Fin.last (m + 1)) = 2)
    (hs : u.count (Fin.last m).castSucc = 0 ∨
      u.count (Fin.last m).castSucc = l.count (Fin.last m).castSucc) :
    kw β u (Fin.last (m + 1)) =
      (if (Fin.last m).castSucc ∈ u.filter (fun x => decide (x ≠ Fin.last (m + 1))) ∧
          crosses l (Fin.last m).castSucc (Fin.last (m + 1)) = true then -1
        else if (u.filter (fun x => decide (x ≠ Fin.last (m + 1)))).isEmpty then β else 0) := by
  set t := Fin.last (m + 1)
  set s := (Fin.last m).castSucc
  have hst : s ≠ t := by simp [s, t, Fin.ext_iff]
  have htu : t ∈ u := List.count_pos_iff.mp (by omega)
  have hsf : s ∈ u.filter (fun x => decide (x ≠ t)) ↔ s ∈ u := by simp [List.mem_filter, hst]
  have e1 : (∃ x ∈ u, x.val + 1 = t.val ∧ crosses u x t = true)
      ↔ (s ∈ u.filter (fun x => decide (x ≠ t)) ∧ crosses l s t = true) := by
    rw [hsf]
    constructor
    · rintro ⟨x, hx, h1, h2⟩
      obtain rfl : x = s := Fin.ext (by simp [s, t] at h1 ⊢; omega)
      refine ⟨hx, ?_⟩
      rcases hs with h0 | h0
      · exact absurd (List.count_pos_iff.mpr hx) (by omega)
      · rwa [← crosses_sublist hul hst h0 (by rw [ht, htl])]
    · rintro ⟨hx, h2⟩
      refine ⟨s, hx, by simp [s, t], ?_⟩
      rcases hs with h0 | h0
      · exact absurd (List.count_pos_iff.mpr hx) (by omega)
      · rwa [crosses_sublist hul hst h0 (by rw [ht, htl])]
  have e2 : (∃ x ∈ u, x.val < t.val) ↔ ¬ (u.filter (fun x => decide (x ≠ t))).isEmpty := by
    have hne : ¬ (u.filter (fun x => decide (x ≠ t))).isEmpty
        ↔ ∃ x, x ∈ u.filter (fun x => decide (x ≠ t)) := by
      rw [List.isEmpty_iff]
      exact ⟨List.exists_mem_of_ne_nil _, fun ⟨x, hx⟩ h => by rw [h] at hx; simp at hx⟩
    rw [hne]
    constructor
    · rintro ⟨x, hx, h⟩
      exact ⟨x, List.mem_filter.mpr ⟨hx, by simp; rintro rfl; omega⟩⟩
    · rintro ⟨x, hx⟩
      have h := List.mem_filter.mp hx
      refine ⟨x, h.1, ?_⟩
      have hxt : x ≠ t := by simpa using h.2
      have hlt := x.isLt
      have hv : x.val ≠ m + 1 := fun hv => hxt (Fin.ext (by simp [t, hv]))
      show x.val < (Fin.last (m + 1)).val
      rw [Fin.val_last]; omega
  simp only [kw, htu, not_true_eq_false, if_false, ht, ne_eq, not_true_eq_false]
  rw [if_congr e1 rfl rfl, if_congr e2 rfl rfl]
  by_cases h : (u.filter (fun x => decide (x ≠ t))).isEmpty <;>
    simp only [h, ne_eq, Bool.false_eq_true, not_true_eq_false, not_false_eq_true, if_true,
      if_false]

/-- **The Mayer identity.** At `δε = 1`, `β = 1 − ε²`, for a word `l` in which every index
occurs twice or not at all and a letter `c` of `l`,
`Σ_{(u, v) split of l, c ∈ u} κ(u) M(v) = M(l)`. -/
theorem mayer (hε : δ * ε = 1) : ∀ (N : ℕ) (l : List (Fin N)),
    (∀ i, l.count i = 0 ∨ l.count i = 2) → ∀ c ∈ l,
    ((splits l).map (fun q => if c ∈ q.1 then kc (1 - ε ^ 2) q.1 * M T N q.2 else 0)).sum
      = M T N l
  | 0, _, _, c, _ => c.elim0
  | 1, l, hl, c, hc => by
    obtain rfl : c = 0 := Fin.ext (by have := c.isLt; simp only [Fin.val_zero]; omega)
    have h2 : l.count 0 = 2 :=
      (hl 0).resolve_left (by have := List.count_pos_iff.mpr hc; omega)
    have hlen : l.length = 2 := by
      rw [← sum_count_eq_length, Fin.sum_univ_one, h2]
    obtain ⟨a, b, rfl⟩ := List.length_eq_two.mp hlen
    obtain rfl : a = 0 := Fin.ext (by have := a.isLt; simp only [Fin.val_zero]; omega)
    obtain rfl : b = 0 := Fin.ext (by have := b.isLt; simp only [Fin.val_zero]; omega)
    have k2 : kc (1 - ε ^ 2) [(0 : Fin 1), 0] = 1 - ε ^ 2 := by
      simp [kc, kw]
    have k1 : kc (1 - ε ^ 2) [(0 : Fin 1)] = 0 := kc_eq_zero _ _ 0 (by simp)
    simp only [splits_cons, splits_nil, List.map_cons, List.map_nil, List.cons_append,
      List.nil_append, List.sum_cons, List.sum_nil, List.mem_cons, or_false,
      true_or, if_true, if_false, k1, k2, zero_mul, M_nil, add_zero, List.mem_nil_iff]
    simp only [M, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one,
      tau_X_sq, hε]
  | m + 2, l, hl, c, hc => by
    have ih := mayer hε (m + 1)
    set B : K := 1 - ε ^ 2
    set t := Fin.last (m + 1)
    set s : Fin (m + 2) := (Fin.last m).castSucc
    have hst : s ≠ t := by simp [s, t, Fin.ext_iff]
    -- words free of the top index reduce to the level below
    have hdown : ∀ l' : List (Fin (m + 2)), t ∉ l' → (∀ i, l'.count i = 0 ∨ l'.count i = 2) →
        ∀ c' ∈ l', ((splits l').map (fun q =>
          if c' ∈ q.1 then kc B q.1 * M T (m + 2) q.2 else 0)).sum = M T (m + 2) l' := by
      intro l' ht' hl' c' hc'
      obtain ⟨l'', rfl⟩ := exists_map_eq Fin.castSucc l' (fun x hx =>
        ⟨x.castPred (fun h => ht' (by subst h; exact hx)), Fin.castSucc_castPred _ _⟩)
      obtain ⟨c'', hc'', rfl⟩ := List.mem_map.mp hc'
      have hi : Function.Injective (Fin.castSucc : Fin (m + 1) → Fin (m + 2)) :=
        Fin.castSucc_injective _
      rw [splits_map, List.map_map, M_castSucc, ← ih l'' (fun i => by
        rw [← List.count_map_of_injective _ _ hi]; exact hl' _) c'' hc'']
      congr 1
      refine List.map_congr_left (fun q _ => ?_)
      simp only [Function.comp_apply, List.mem_map_of_injective hi, kc_castSucc, M_castSucc]
    by_cases htl : t ∉ l
    · exact hdown l htl hl c hc
    push_neg at htl
    have ht2 : l.count t = 2 := (hl t).resolve_left (by
      have := List.count_pos_iff.mpr htl; omega)
    set p : Fin (m + 2) → Bool := fun x => decide (x ≠ t) with hp
    set l' := l.filter p
    set χ := crosses l s t
    have hpt : p t = false := by simp [p]
    have hps : p s = true := by simp [p, hst]
    have htl' : t ∉ l' := by simp [l', p]
    have hl' : ∀ i, l'.count i = 0 ∨ l'.count i = 2 := fun i => by
      by_cases hi : i = t
      · subst hi; left; exact List.count_eq_zero.mpr htl'
      · rw [List.count_filter (by simp [p, hi])]; exact hl i
    have hsl' : l'.count s = l.count s := List.count_filter hps
    have hMl : M T (m + 2) l = (B - if χ then 1 else 0) * M T (m + 2) l' :=
      M_top_chord T hε m l ht2 (hl s)
    set F : List (Fin (m + 2)) × List (Fin (m + 2)) → K :=
      fun q => if c ∈ q.1 then kc B q.1 * M T (m + 2) q.2 else 0
    -- every split puts the top chord on one side
    have hsplit : ∀ q ∈ splits l,
        F q = (if q.1.all p then F q else 0) + (if q.2.all p then F q else 0) := by
      intro q hq
      have hcnt := count_splits t l q hq
      by_cases h1 : q.1.all p = true <;> by_cases h2 : q.2.all p = true
      · exfalso
        rw [all_ne_iff] at h1 h2
        rw [List.count_eq_zero.mpr h1, List.count_eq_zero.mpr h2] at hcnt
        omega
      · simp [h1, h2]
      · simp [h1, h2]
      · rw [all_ne_iff, not_not] at h1 h2
        have a1 := List.count_pos_iff.mpr h1
        have a2 := List.count_pos_iff.mpr h2
        simp only [F, kc_eq_zero B q.1 t (by omega), zero_mul, ite_self]
        simp
    have hS : ((splits l).map F).sum
        = ((splits l).map (fun q => if q.1.all p then F q else 0)).sum
          + ((splits l).map (fun q => if q.2.all p then F q else 0)).sum := by
      rw [← List.sum_map_add]; congr 1; exact List.map_congr_left hsplit
    have hcs : ∀ q ∈ splits l, q.1.count s + q.2.count s = l.count s :=
      fun q hq => count_splits s l q hq
    have hlt : ∀ q ∈ splits l, q.1.count t + q.2.count t = 2 :=
      fun q hq => (count_splits t l q hq).trans ht2
    -- first part: the top chord lies in the complement
    have hS1 : ((splits l).map (fun q => if q.1.all p then F q else 0)).sum
        = ((splits l').map (fun q => if c ∈ q.1 then kc B q.1 *
            ((B - if s ∈ q.2 ∧ χ = true then 1 else 0) * M T (m + 2) q.2) else 0)).sum := by
      refine Eq.trans ?_ (sum_splits_filter p l (fun u vp _ => if c ∈ u then kc B u *
            ((B - if s ∈ vp ∧ χ = true then 1 else 0) * M T (m + 2) vp) else 0))
      congr 1
      refine List.map_congr_left (fun q hq => ?_)
      by_cases h1 : q.1.all p = true
      swap
      · simp only [h1, Bool.false_eq_true, if_false]
      rw [if_pos h1, if_pos h1]
      by_cases hcu : c ∈ q.1
      swap
      · simp only [F, hcu, if_false]
      simp only [F, hcu, if_true]
      have ht1 : q.1.count t = 0 := List.count_eq_zero.mpr ((all_ne_iff t q.1).mp h1)
      have hq2 : q.2.count t = 2 := by have := hlt q hq; omega
      have hc2 := hcs q hq
      by_cases hs1 : q.1.count s = 1
      · rw [kc_eq_zero B q.1 s hs1, zero_mul, zero_mul]
      have hsv : q.2.count s = 0 ∨ q.2.count s = 2 := by have := hl s; omega
      have e := M_top_chord T hε m q.2 hq2 hsv
      have hcond : crosses q.2 s t = true ↔ (s ∈ q.2.filter p ∧ χ = true) := by
        rcases hsv with h0 | h0
        · have : s ∉ q.2 := List.count_eq_zero.mp h0
          rw [crosses_of_not_mem t this]
          simp [List.mem_filter, this]
        · have hsq : s ∈ q.2 := List.count_pos_iff.mp (by omega)
          rw [crosses_sublist (sublist_of_mem_splits hq).2 hst (by have := hl s; omega)
            (by rw [hq2, ht2])]
          simp [List.mem_filter, hsq, hps, χ]
      congr 1
      refine e.trans ?_
      rw [if_congr hcond rfl rfl]
    -- second part: the top chord lies in the cumulant block
    set g : List (Fin (m + 2)) → K :=
      fun up => if s ∈ up ∧ χ = true then -1 else if up.isEmpty then B else 0
    have hS2 : ((splits l).map (fun q => if q.2.all p then F q else 0)).sum
        = ((splits l').map (fun q =>
            if c = t ∨ c ∈ q.1 then g q.1 * kc B q.1 * M T (m + 2) q.2 else 0)).sum := by
      refine Eq.trans ?_ (sum_splits_filter_snd p l (fun up _ v =>
        if c = t ∨ c ∈ up then g up * kc B up * M T (m + 2) v else 0))
      congr 1
      refine List.map_congr_left (fun q hq => ?_)
      by_cases h2 : q.2.all p = true
      swap
      · simp only [h2, Bool.false_eq_true, if_false]
      rw [if_pos h2, if_pos h2]
      have ht2' : q.2.count t = 0 := List.count_eq_zero.mpr ((all_ne_iff t q.2).mp h2)
      have hq1 : q.1.count t = 2 := by have := hlt q hq; omega
      have htq : t ∈ q.1 := List.count_pos_iff.mp (by omega)
      have hmem : c ∈ q.1 ↔ (c = t ∨ c ∈ q.1.filter p) := by
        by_cases hct : c = t
        · subst hct; simp [htq]
        · simp [List.mem_filter, hct, p]
      simp only [F]
      rw [if_congr hmem rfl rfl]
      by_cases hc' : c = t ∨ c ∈ q.1.filter p
      swap
      · rw [if_neg hc', if_neg hc']
      rw [if_pos hc', if_pos hc', kc_top B q.1]
      have hc2 := hcs q hq
      by_cases hs1 : q.1.count s = 1
      · rw [kc_eq_zero B (q.1.filter p) s (by rw [List.count_filter hps]; exact hs1)]
        ring
      have hs0 : q.1.count s = 0 ∨ q.1.count s = l.count s := by have := hl s; omega
      rw [kw_top_eq B l q.1 (sublist_of_mem_splits hq).1 hq1 ht2 hs0]
    rw [show ((splits l).map (fun q => if c ∈ q.1 then kc B q.1 * M T (m + 2) q.2 else 0)).sum
      = ((splits l).map F).sum from rfl, hS, hS1, hS2, hMl, ← List.sum_map_add]
    have hsub : ∀ q ∈ splits l', ∀ x ∈ q.1, x ∈ l' := fun q hq => (mem_of_mem_splits hq).1
    have hne : ∀ u : List (Fin (m + 2)), ∀ x ∈ u, u.isEmpty = false := fun u x hx => by
      cases u with
      | nil => simp at hx
      | cons _ _ => rfl
    by_cases hct : c = t
    · -- the distinguished chord is the top chord
      refine Eq.trans (b := ((splits l').map (fun q =>
          (if q.1.isEmpty then B * (kc B q.1 * M T (m + 2) q.2) else 0)
            + (-(if χ = true then 1 else 0)) *
              (if s ∈ q.1 then kc B q.1 * M T (m + 2) q.2 else 0))).sum) ?_ ?_
      · congr 1
        refine List.map_congr_left (fun q hq => ?_)
        have hcu : c ∉ q.1 := fun h => htl' (hct ▸ hsub q hq c h)
        rw [if_neg hcu, zero_add, if_pos (Or.inl hct)]
        simp only [g]
        by_cases hsu : s ∈ q.1
        · rw [hne q.1 s hsu]
          by_cases hχ : χ = true <;> simp [hsu, hχ]
        · by_cases he : q.1.isEmpty = true <;> simp [hsu, he]; ring
      · rw [List.sum_map_add, List.sum_map_mul_left,
          sum_splits_fst_nil l' (fun u v => B * (kc B u * M T (m + 2) v)), kc_nil, one_mul]
        by_cases hχ : χ = true
        · have hs' : s ∈ l' := List.mem_filter.mpr ⟨mem_of_crosses hχ, hps⟩
          rw [hdown l' htl' hl' s hs', if_pos hχ]
          ring
        · rw [if_neg hχ]; ring
    · -- the distinguished chord is below the top chord
      have hc' : c ∈ l' := List.mem_filter.mpr ⟨hc, by simp [p, hct]⟩
      refine Eq.trans (b := ((splits l').map (fun q => (B - if χ = true then 1 else 0) *
          (if c ∈ q.1 then kc B q.1 * M T (m + 2) q.2 else 0))).sum) ?_ ?_
      · congr 1
        refine List.map_congr_left (fun q hq => ?_)
        by_cases hcu : c ∈ q.1
        swap
        · simp [hcu, hct]
        simp only [hcu, if_true, or_true, g, hne q.1 c hcu]
        by_cases hs1 : q.1.count s = 1
        · rw [kc_eq_zero B q.1 s hs1]; ring
        have hc2 := count_splits s l' q hq
        by_cases hχ : χ = true
        · have hs2 : l'.count s = 2 := by
            have := hl s; have := List.count_pos_iff.mpr (mem_of_crosses hχ); omega
          by_cases hsu : s ∈ q.1
          · have hsv : s ∉ q.2 := fun h => by
              have := List.count_pos_iff.mpr h; have := List.count_pos_iff.mpr hsu; omega
            simp [hsu, hsv, hχ]; ring
          · have hsv : s ∈ q.2 := List.count_pos_iff.mp (by
              have := List.count_eq_zero.mpr hsu; omega)
            simp [hsu, hsv, hχ]; ring
        · simp [hχ]; ring
      · rw [List.sum_map_mul_left, hdown l' htl' hl' c hc']

/-- The moment–cumulant recursion holds for the closed form `κ` on every word in which each
index occurs at most twice. -/
theorem M_rec_kc (hε : δ * ε = 1) (N : ℕ) (a : Fin N) (l : List (Fin N))
    (hl : ∀ x, (a :: l).count x ≤ 2) :
    M T N (a :: l) = ((splits l).map (fun q => kc (1 - ε ^ 2) (a :: q.1) * M T N q.2)).sum := by
  by_cases hpair : ∀ i, (a :: l).count i = 0 ∨ (a :: l).count i = 2
  · have e := mayer T hε N (a :: l) hpair a (List.mem_cons_self ..)
    rw [splits_cons, List.map_append, List.sum_append, List.map_map, List.map_map] at e
    have ha : l.count a = 1 := by
      have := hpair a; simp only [List.count_cons_self] at this; omega
    have hz : ((splits l).map ((fun q => if a ∈ q.1 then kc (1 - ε ^ 2) q.1 * M T N q.2 else 0)
        ∘ fun p => (p.1, a :: p.2))).sum = 0 := by
      refine List.sum_eq_zero (fun x hx => ?_)
      obtain ⟨q, hq, rfl⟩ := List.mem_map.mp hx
      have hc := count_splits a l q hq
      simp only [Function.comp_apply]
      split_ifs with h
      · rw [kc_eq_zero _ q.1 a (by have := List.count_pos_iff.mpr h; omega), zero_mul]
      · rfl
    rw [hz, add_zero] at e
    rw [← e]
    congr 1
    exact List.map_congr_left (fun q _ => by simp)
  · push_neg at hpair
    obtain ⟨x, hx0, hx2⟩ := hpair
    have hx1 : (a :: l).count x = 1 := by have := hl x; omega
    rw [M_eq_zero_of_count_one T N _ x hx1]
    refine (List.sum_eq_zero (fun y hy => ?_)).symm
    obtain ⟨q, hq, rfl⟩ := List.mem_map.mp hy
    have hc := count_splits x l q hq
    rw [List.count_cons] at hx1
    by_cases h1 : (a :: q.1).count x = 1
    · rw [kc_eq_zero _ _ x h1, zero_mul]
    · rw [List.count_cons] at h1
      rw [M_eq_zero_of_count_one T N q.2 x (by split_ifs at hx1 h1 <;> omega), mul_zero]

/-- **The joint cumulant is the closed form** on every word with each index at most twice. -/
theorem cum_eq_kc (hε : δ * ε = 1) (N : ℕ) (a : Fin N) (l : List (Fin N))
    (hl : ∀ x, (a :: l).count x ≤ 2) : cum (M T N) (a :: l) = kc (1 - ε ^ 2) (a :: l) :=
  cum_eq_of_rec (M T N) (M_nil T N) (fun w => ∀ x, w.count x ≤ 2)
    (fun a l h q hq x => by
      have := count_splits x l q hq
      have := h x
      simp only [List.count_cons] at this ⊢
      omega)
    (kc (1 - ε ^ 2)) (fun a l h => M_rec_kc T hε N a l h) _ a l (Nat.lt_succ_self _) hl

/-- The closed form on a pair word with full support: `κ(w) = β ∏_{i < m} (−χ_i(w))`. -/
theorem kc_pair {m : ℕ} (β : K) (w : List (Fin (m + 1))) (hw : ∀ i, w.count i = 2) :
    kc β w = β * ∏ i : Fin m, (-(if crosses w i.castSucc i.succ then 1 else 0)) := by
  have hmem : ∀ i, i ∈ w := fun i => List.count_pos_iff.mp (by rw [hw i]; omega)
  rw [kc, Fin.prod_univ_succ]
  congr 1
  · have h1 : ¬ ∃ x ∈ w, x.val + 1 = (0 : Fin (m + 1)).val ∧
        crosses w x 0 = true := by simp
    have h2 : ¬ ∃ x ∈ w, x.val < (0 : Fin (m + 1)).val := by simp
    unfold kw
    rw [if_neg (not_not.mpr (hmem 0)), if_neg (by simp [hw]), if_neg h1, if_neg h2]
  · refine Finset.prod_congr rfl (fun j _ => ?_)
    have e1 : (∃ x ∈ w, x.val + 1 = j.succ.val ∧ crosses w x j.succ = true)
        ↔ crosses w j.castSucc j.succ = true := by
      constructor
      · rintro ⟨x, -, h1, h2⟩
        obtain rfl : x = j.castSucc := Fin.ext (by simp at h1 ⊢; omega)
        exact h2
      · intro h; exact ⟨j.castSucc, hmem _, by simp, h⟩
    have e2 : ∃ x ∈ w, x.val < j.succ.val := ⟨j.castSucc, hmem _, by simp⟩
    unfold kw
    rw [if_neg (not_not.mpr (hmem _)), if_neg (by simp [hw]), if_congr e1 rfl rfl,
      if_pos e2]
    split_ifs <;> simp

/-- **The pair-word cumulant formula.** At `δε = 1`, `β = 1 − ε²`, for a pair word `w` on
`Fin (m + 1)`: `cum(w) = β ∏_{i < m} (−χ_i(w)) = (−1)^m β ∏ χ_i(w)`. -/
theorem cum_pair (hε : δ * ε = 1) (m : ℕ) (w : List (Fin (m + 1))) (hw : ∀ i, w.count i = 2) :
    cum (M T (m + 1)) w
      = (1 - ε ^ 2) * ∏ i : Fin m, (-(if crosses w i.castSucc i.succ then 1 else 0)) := by
  cases w with
  | nil => have := hw 0; simp at this
  | cons a l =>
    rw [cum_eq_kc T hε _ a l (fun x => by rw [hw x]), kc_pair _ _ hw]

/-- Word sums commute with the cast from `ℤ`. -/
theorem wsum_intCast {k : ℕ} : ∀ (r : ℕ) (f : List (Fin k) → ℤ),
    ((wsum r f : ℤ) : K) = wsum r (fun l => (f l : K))
  | 0, _ => rfl
  | r + 1, f => by
    simp only [wsum_succ, Int.cast_sum, wsum_intCast r]

/-- The crossing-chain condition through consecutive indices. -/
theorem isCrossChain_iff {m : ℕ} (w : List (Fin (m + 1))) :
    IsCrossChain w ↔ (∀ i, w.count i = 2) ∧ ∀ i : Fin m, crosses w i.castSucc i.succ = true := by
  refine and_congr_right (fun _ => ⟨fun h i => h _ _ (by simp), fun h i j hij => ?_⟩)
  have hi : i.val < m := by have := j.isLt; omega
  have e1 : i = (⟨i.val, hi⟩ : Fin m).castSucc := Fin.ext rfl
  have e2 : j = (⟨i.val, hi⟩ : Fin m).succ := Fin.ext (by simp [hij])
  rw [e1, e2]; exact h _

/-- **The top window at `ε = 1/δ`.** `W_{2k}(k) = (−1)^{k−1} β N_k`, `β = 1 − ε²`, `N_k` the
number of crossing chains (`k = m + 1`). -/
theorem topWindow_eq_crossChain (hε : δ * ε = 1) (m : ℕ) :
    topWindow T (m + 1) = (-1) ^ m * (1 - ε ^ 2) * (crossChain (m + 1) : K) := by
  rw [topWindow_eq_pairWindow, pairWindow, crossChain, wsum_intCast, ← wsum_mul_left]
  refine wsum_congr _ (fun w _ => ?_)
  by_cases hw : ∀ i : Fin (m + 1), w.count i = 2
  · rw [if_pos hw, cum_pair T hε m w hw, Finset.prod_neg, Finset.prod_boole,
      Finset.card_univ, Fintype.card_fin]
    have : (∀ i ∈ (univ : Finset (Fin m)), crosses w i.castSucc i.succ = true)
        ↔ IsCrossChain w := by rw [isCrossChain_iff]; simp [hw]
    by_cases hc : IsCrossChain w
    · rw [if_pos (this.mpr hc), if_pos hc]; push_cast; ring
    · rw [if_neg (fun h => hc (this.mp h)), if_neg hc]; push_cast; ring
  · rw [if_neg hw, if_neg (fun h => hw ((isCrossChain_iff w).mp h).1)]
    simp

/-- **The top window in closed form**, at `δ ε = 1`:
`W_{2k}(k) = (-1)^{k-1} (1 - ε²) k T_{2k-1} / 2^{k-1}`, with `k = m + 1`. -/
theorem topWindow_tangent (hε : δ * ε = 1) (m : ℕ) :
    topWindow T (m + 1) = (-1) ^ m * (1 - ε ^ 2) * (topCoeff (m + 1) : K) := by
  rw [topWindow_eq_crossChain T hε m, CrossingChainTangentNumbers.crossChain_eq_topCoeff,
    Int.cast_natCast]

end Tower

end QOU.Observations.QCltMarkovTopWindow
