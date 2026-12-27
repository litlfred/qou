/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Data.List.Lex
import Mathlib.Data.Finset.Max
import MathlibExt.Polylog.GoncharovSymbol

/-!
# Lyndon words and the largest shuffle

Words over a linearly ordered alphabet are compared lexicographically, so a proper prefix is
smaller than the word. A nonempty word is **Lyndon** if it is smaller than each of its proper
nonempty suffixes.

* `exists_factor`: a nonempty word that is not Lyndon is `u ++ v`, with `u` and `v` nonempty, such
  that `v` is at most every nonempty suffix of `u`.
* `le_append_of_mem_shuffles`: for such `u` and `v`, no shuffle of `u` and `v` is larger than
  `u ++ v`.
* `IsLyndon.exists_factor`: a Lyndon word with two or more letters is `u ++ v`, with `u` and `v`
  Lyndon and `u ++ v < v ++ u`.
-/

namespace MathlibExt.FreeLie

open MathlibExt.Polylog.Symbol (shuffles)

variable {α : Type*} [LinearOrder α]

/-- A nonempty word that is smaller than each of its proper nonempty suffixes. -/
def IsLyndon (w : List α) : Prop :=
  w ≠ [] ∧ ∀ u v : List α, u ≠ [] → v ≠ [] → w = u ++ v → w < v

/-! ## The order on words -/

theorem append_lt_append_iff (s : List α) {t t' : List α} : s ++ t < s ++ t' ↔ t < t' := by
  induction s with
  | nil => rfl
  | cons a s ih => rw [List.cons_append, List.cons_append, List.cons_lt_cons_iff]; simp [ih]

theorem append_le_append_iff (s : List α) {t t' : List α} : s ++ t ≤ s ++ t' ↔ t ≤ t' := by
  rw [← not_lt, ← not_lt, append_lt_append_iff]

theorem lt_append (s : List α) {t : List α} (ht : t ≠ []) : s < s ++ t := by
  conv_lhs => rw [← List.append_nil s]
  rw [append_lt_append_iff]
  cases t with
  | nil => exact absurd rfl ht
  | cons a t => exact List.nil_lt_cons a t

/-- A comparison is decided inside the smaller word, unless that word is a prefix. -/
theorem lt_append_or_prefix {u v : List α} (h : u < v) :
    (∀ s t, u ++ s < v ++ t) ∨ ∃ t, v = u ++ t := by
  induction u generalizing v with
  | nil => exact Or.inr ⟨v, rfl⟩
  | cons a u ih =>
    cases v with
    | nil => exact absurd h (List.not_lt_nil _)
    | cons b v =>
      rcases List.cons_lt_cons_iff.1 h with hab | ⟨rfl, h'⟩
      · exact Or.inl fun s t => List.cons_lt_cons_iff.2 (Or.inl hab)
      · rcases ih h' with h1 | ⟨t, rfl⟩
        · exact Or.inl fun s t => List.cons_lt_cons_iff.2 (Or.inr ⟨rfl, h1 s t⟩)
        · exact Or.inr ⟨t, rfl⟩

/-! ## Factorisations -/

/-- A nonempty word has a smallest nonempty suffix. -/
theorem exists_min_suffix {w : List α} (hw : w ≠ []) : ∃ u v : List α, w = u ++ v ∧ v ≠ [] ∧
    ∀ x y : List α, w = x ++ y → y ≠ [] → v ≤ y := by
  induction w with
  | nil => exact absurd rfl hw
  | cons a w ih =>
    by_cases h : w = []
    · subst h
      refine ⟨[], [a], rfl, by simp, fun x y hxy hy => ?_⟩
      cases x with
      | nil => exact le_of_eq hxy
      | cons b x =>
        rw [List.cons_append, List.cons.injEq] at hxy
        exact absurd (List.append_eq_nil_iff.1 hxy.2.symm).2 hy
    · obtain ⟨u, v, rfl, hv, hmin⟩ := ih h
      rcases le_total (a :: (u ++ v)) v with hle | hle
      · refine ⟨[], a :: (u ++ v), rfl, by simp, fun x y hxy hy => ?_⟩
        cases x with
        | nil => exact le_of_eq hxy
        | cons b x =>
          rw [List.cons_append, List.cons.injEq] at hxy
          exact hle.trans (hmin x y hxy.2 hy)
      · refine ⟨a :: u, v, rfl, hv, fun x y hxy hy => ?_⟩
        cases x with
        | nil => rw [List.nil_append] at hxy; exact hxy ▸ hle
        | cons b x =>
          rw [List.cons_append, List.cons.injEq] at hxy
          exact hmin x y hxy.2 hy

/-- A smallest nonempty suffix is at most every nonempty suffix of what precedes it. -/
theorem le_suffix_of_min {u v : List α} (hv : v ≠ [])
    (hmin : ∀ x y : List α, u ++ v = x ++ y → y ≠ [] → v ≤ y) {x y : List α} (hu : u = x ++ y)
    (hy : y ≠ []) : v ≤ y := by
  subst hu
  by_contra hlt
  rw [not_le] at hlt
  have h1 : v ≤ y ++ v := hmin x (y ++ v) (List.append_assoc ..) (by simp [hv])
  rcases lt_append_or_prefix hlt with h | ⟨t, rfl⟩
  · exact absurd h1 (not_le.2 (by simpa using h v []))
  · by_cases ht : t = []
    · subst ht; simp at hlt
    · have h2 := (append_le_append_iff y).1 h1
      have h3 := hmin (x ++ y ++ y) t (by simp) ht
      have h4 := le_antisymm h2 h3
      have := congrArg List.length h4
      rw [List.length_append] at this
      exact hy (List.length_eq_zero_iff.1 (by omega))

theorem exists_factor {w : List α} (hw : w ≠ []) (h : ¬ IsLyndon w) :
    ∃ u v : List α, w = u ++ v ∧ u ≠ [] ∧ v ≠ [] ∧
      ∀ x y : List α, u = x ++ y → y ≠ [] → v ≤ y := by
  obtain ⟨u, v, rfl, hv, hmin⟩ := exists_min_suffix hw
  refine ⟨u, v, rfl, ?_, hv, fun x y hu hy => le_suffix_of_min hv hmin hu hy⟩
  rintro rfl
  refine h ⟨hw, fun x y hx _ hxy => lt_of_le_of_ne (hmin x y hxy ‹_›) fun e => ?_⟩
  have h1 := congrArg List.length hxy
  rw [← e, List.nil_append, List.length_append] at h1
  exact hx (List.length_eq_zero_iff.1 (by omega))

theorem isLyndon_singleton (a : α) : IsLyndon [a] := by
  refine ⟨by simp, fun u v hu hv h => ?_⟩
  have := congrArg List.length h
  rw [List.length_append] at this
  have h1 := List.length_pos_iff.2 hu
  have h2 := List.length_pos_iff.2 hv
  simp only [List.length_singleton] at this
  omega

theorem IsLyndon.exists_factor {a : α} {w : List α} (h : IsLyndon (a :: w)) (hw : w ≠ []) :
    ∃ u v : List α, a :: w = u ++ v ∧ u ≠ [] ∧ v ≠ [] ∧ IsLyndon u ∧ IsLyndon v ∧
      u ++ v < v ++ u := by
  obtain ⟨u, v, rfl, hv, hmin⟩ := exists_min_suffix hw
  have hlt : a :: (u ++ v) < v := h.2 (a :: u) v (by simp) hv rfl
  refine ⟨a :: u, v, rfl, by simp, hv, ⟨by simp, fun x y hx hy hxy => ?_⟩,
    ⟨hv, fun x y hx hy hxy => ?_⟩, ?_⟩
  · -- a proper suffix `y` of `a :: u`
    have hw' : a :: (u ++ v) = x ++ (y ++ v) := by
      rw [← List.cons_append, hxy, List.append_assoc]
    have h1 : a :: (u ++ v) < y ++ v := h.2 x (y ++ v) hx (by simp [hv]) hw'
    by_contra hle
    rw [not_lt] at hle
    rcases lt_or_eq_of_le hle with hlt' | he
    · rcases lt_append_or_prefix hlt' with h2 | ⟨z, hz⟩
      · exact absurd h1 (not_lt.2 (by simpa using (h2 v v).le))
      · rw [← List.cons_append, hz, List.append_assoc, append_lt_append_iff] at h1
        obtain ⟨b, x', rfl⟩ := List.exists_cons_of_ne_nil hx
        by_cases hz0 : z = []
        · subst hz0; exact absurd h1 (lt_irrefl _)
        obtain ⟨c, y', rfl⟩ := List.exists_cons_of_ne_nil hy
        rw [List.cons_append, List.cons.injEq] at hz
        exact absurd (hmin y' (z ++ v) (by rw [hz.2, List.append_assoc]) (by simp [hv]))
          (not_le.2 h1)
    · have h2 := congrArg List.length hxy
      rw [he, List.length_append] at h2
      exact hx (List.length_eq_zero_iff.1 (by omega))
  · refine lt_of_le_of_ne (hmin (u ++ x) y (by rw [hxy, List.append_assoc]) hy) fun e => ?_
    have h1 := congrArg List.length hxy
    rw [e, List.length_append] at h1
    exact hx (List.length_eq_zero_iff.1 (by omega))
  · exact lt_trans hlt (lt_append v (by simp))

/-! ## The largest shuffle -/

omit [LinearOrder α] in
theorem append_mem_shuffles : ∀ u v : List α, u ++ v ∈ shuffles u v
  | [], v => by simp [shuffles]
  | a :: u, [] => by simp [shuffles]
  | a :: u, b :: v => by
    rw [shuffles, List.mem_append]
    exact Or.inl (List.mem_map.2 ⟨_, append_mem_shuffles u (b :: v), rfl⟩)

omit [LinearOrder α] in
theorem append_mem_shuffles' : ∀ u v : List α, v ++ u ∈ shuffles u v
  | [], v => by simp [shuffles]
  | a :: u, [] => by simp [shuffles]
  | a :: u, b :: v => by
    rw [shuffles, List.mem_append]
    exact Or.inr (List.mem_map.2 ⟨_, append_mem_shuffles' (a :: u) v, rfl⟩)

omit [LinearOrder α] in
theorem cons_mem_shuffles_left (a : α) {u v t : List α} (h : t ∈ shuffles u v) :
    a :: t ∈ shuffles (a :: u) v := by
  cases v with
  | nil => cases u <;> simp_all [shuffles]
  | cons b v => rw [shuffles, List.mem_append]; exact Or.inl (List.mem_map.2 ⟨t, h, rfl⟩)

omit [LinearOrder α] in
theorem cons_mem_shuffles_right (b : α) {u v t : List α} (h : t ∈ shuffles u v) :
    b :: t ∈ shuffles u (b :: v) := by
  cases u with
  | nil => simp_all [shuffles]
  | cons a u => rw [shuffles, List.mem_append]; exact Or.inr (List.mem_map.2 ⟨t, h, rfl⟩)

omit [LinearOrder α] in
theorem mem_shuffles_cons {a b : α} {u v t : List α} (h : t ∈ shuffles (a :: u) (b :: v)) :
    (∃ s ∈ shuffles u (b :: v), t = a :: s) ∨ ∃ s ∈ shuffles (a :: u) v, t = b :: s := by
  rw [shuffles, List.mem_append, List.mem_map, List.mem_map] at h
  rcases h with ⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩
  · exact Or.inl ⟨s, hs, rfl⟩
  · exact Or.inr ⟨s, hs, rfl⟩

/-- A word `z` may be moved from the front of the larger factor to the front of the smaller one
without making the largest shuffle smaller. -/
theorem exists_le_shuffle : ∀ (z u v : List α), v ≤ u → ∀ t ∈ shuffles (z ++ u) v,
    ∃ t' ∈ shuffles u (z ++ v), t ≤ t'
  | z, u, [], _, t, ht => by
    refine ⟨z ++ u, by simpa using append_mem_shuffles' u z, le_of_eq ?_⟩
    cases h : z ++ u with
    | nil => rw [h] at ht; simpa [shuffles] using ht
    | cons a w => rw [h] at ht; simpa [shuffles] using ht
  | [], u, c :: v, _, t, ht => ⟨t, ht, le_rfl⟩
  | e :: z, [], c :: v, h, _, _ => absurd h (not_le.2 (List.nil_lt_cons c v))
  | e :: z, d :: u, c :: v, h, t, ht => by
    rcases mem_shuffles_cons ht with ⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩
    · obtain ⟨t', ht', hle⟩ := exists_le_shuffle z (d :: u) (c :: v) h s hs
      exact ⟨e :: t', cons_mem_shuffles_right e ht', List.cons_le_cons e hle⟩
    · rcases lt_or_eq_of_le h with hlt | he
      · rcases List.cons_lt_cons_iff.1 hlt with hcd | ⟨rfl, h'⟩
        · exact ⟨d :: (u ++ (e :: z ++ c :: v)),
            cons_mem_shuffles_left d (append_mem_shuffles u _),
            (List.cons_lt_cons_iff.2 (Or.inl hcd)).le⟩
        · obtain ⟨t', ht', hle⟩ := exists_le_shuffle (e :: z ++ [c]) u v h'.le s (by simpa using hs)
          exact ⟨c :: t', cons_mem_shuffles_left c (by simpa using ht'), List.cons_le_cons c hle⟩
      · obtain ⟨rfl, rfl⟩ := List.cons.inj he
        obtain ⟨t', ht', hle⟩ := exists_le_shuffle (e :: z ++ [c]) v v le_rfl s (by simpa using hs)
        exact ⟨c :: t', cons_mem_shuffles_left c (by simpa using ht'), List.cons_le_cons c hle⟩
termination_by z _ v => z.length + 2 * v.length

/-- If `v` is at most every nonempty suffix of `u`, then `u ++ v` is the largest shuffle. -/
theorem le_append_of_mem_shuffles : ∀ (u v : List α),
    (∀ x y : List α, u = x ++ y → y ≠ [] → v ≤ y) → ∀ t ∈ shuffles u v, t ≤ u ++ v
  | [], v, _, t, ht => by simp only [shuffles, List.mem_singleton] at ht; simp [ht]
  | a :: u, [], _, t, ht => by simp only [shuffles, List.mem_singleton] at ht; simp [ht]
  | a :: u, b :: v, h, t, ht => by
    have h' : ∀ x y : List α, u = x ++ y → y ≠ [] → b :: v ≤ y :=
      fun x y hu hy => h (a :: x) y (by rw [hu, List.cons_append]) hy
    rcases mem_shuffles_cons ht with ⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩
    · exact List.cons_le_cons a (le_append_of_mem_shuffles u (b :: v) h' s hs)
    · have hle := h [] (a :: u) rfl (by simp)
      have key : ∀ (_ : b = a) (_ : v ≤ u), b :: s ≤ a :: u ++ b :: v := by
        rintro rfl hvu
        obtain ⟨t', ht', hst⟩ := exists_le_shuffle [b] u v hvu s hs
        exact List.cons_le_cons b (hst.trans (le_append_of_mem_shuffles u (b :: v) h' t' ht'))
      rcases lt_or_eq_of_le hle with hlt | he
      · rcases List.cons_lt_cons_iff.1 hlt with hba | ⟨e, h2⟩
        · exact (List.cons_lt_cons_iff.2 (Or.inl hba)).le
        · exact key e h2.le
      · obtain ⟨e, h2⟩ := List.cons.inj he
        exact key e h2.le

end MathlibExt.FreeLie
