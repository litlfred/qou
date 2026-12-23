/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Surface
import BraidKnotOctonion.Topology.PL.Seifert.Bands

set_option autoImplicit false

/-!
# The edges of the surface of cones and bands

* `coherent`: a directed edge belongs to one triangle at most.
* `bd`: the boundary edges, one for each level and each column: the edge of the rim, but over a crossing the edge of the band.
* `bdry_iff`: these are exactly the directed edges whose opposite is not used, and `bd_injective`: there are `n (2 m + 5)` of them.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.Seifert

variable {n m : ℕ} {D : Crossings n m}

namespace Crossings

/-- The index type of the triangles. -/
abbrev Tr (n m : ℕ) : Type := (Fin n × Fin (2 * m + 5)) ⊕ (Fin m × Fin 6)

lemma exists_pred (k : Fin (2 * m + 5)) : ∃ k', k' + 1 = k := by
  by_cases h : k.val = 0
  · refine ⟨Fin.last (2 * m + 4), ?_⟩
    rw [Fin.last_add_one]; exact Fin.ext (by simp [h])
  · refine ⟨⟨k.val - 1, by omega⟩, Fin.ext ?_⟩
    rw [Fin.val_add_one_of_lt' (by simp only; omega)]; simp only; omega

lemma succ_succ_ne (k : Fin (2 * m + 5)) : k + 1 + 1 ≠ k := by
  intro h
  have h1 := congrArg Fin.val h
  rw [Fin.val_add, Fin.val_add, Fin.val_one'] at h1
  have : 1 % (2 * m + 5) = 1 := Nat.mod_eq_of_lt (by omega)
  rw [this] at h1
  have hk := k.isLt
  rcases Nat.lt_or_ge (k.val + 1) (2 * m + 5) with h2 | h2
  · rw [Nat.mod_eq_of_lt h2] at h1
    rcases Nat.lt_or_ge (k.val + 1 + 1) (2 * m + 5) with h3 | h3
    · rw [Nat.mod_eq_of_lt h3] at h1; omega
    · rw [show k.val + 1 + 1 = 2 * m + 5 by omega, Nat.mod_self] at h1; omega
  · rw [show k.val + 1 = 2 * m + 5 by omega, Nat.mod_self, Nat.mod_eq_of_lt (by omega)] at h1; omega

lemma col_inj {s s' : Fin m} {j : Fin 3} (h : col s 1 = col s' j) : s = s' := by
  have h1 := congrArg Fin.val h
  have := j.isLt
  simp only [col, Fin.val_one] at h1
  exact Fin.ext (by omega)

lemma lo_ne_hi (s : Fin m) : D.lo s ≠ D.hi s := fun e => by have := congrArg Fin.val e; simp [lo, hi] at this

/-- The vertices that no other band has. -/
lemma loc_own {s s' : Fin m} {a b : Fin 8} (ha : a = 1 ∨ a = 4 ∨ a = 6 ∨ a = 7) (h : D.loc s a = D.loc s' b) : s = s' ∧ a = b := by
  suffices hs : s = s' by subst hs; exact ⟨rfl, D.loc_injective s h⟩
  have c : ∀ {l l' : Fin n} {j : Fin 3}, (rim l (col s 1) : V n m) = rim l' (col s' j) → s = s' := fun h =>
    col_inj (congrArg Prod.snd (Sum.inl_injective (Sum.inr_injective h)))
  have c' : ∀ {b b' : Bool}, (mid s b : V n m) = mid s' b' → s = s' := fun h =>
    congrArg Prod.fst (Sum.inr_injective (Sum.inr_injective h))
  have no : ∀ {x y}, (Sum.inr (Sum.inl x) : V n m) ≠ Sum.inr (Sum.inr y) := by intro x y h; cases Sum.inr_injective h
  rcases ha with rfl | rfl | rfl | rfl <;> fin_cases b <;> first | exact c h | exact c' h | exact (no h).elim | exact (no h.symm).elim

/-- **A directed edge of a band belongs to one triangle of the bands.** -/
lemma band_coherent {s s' : Fin m} {i i' : Fin 6} {r r' : Fin 3} (h1 : D.bandTri s i r = D.bandTri s' i' r')
    (h2 : D.bandTri s i (r + 1) = D.bandTri s' i' (r' + 1)) : s = s' ∧ i = i' ∧ r = r' := by
  have own : ∀ (i : Fin 6) (r : Fin 3), (bt i r = 1 ∨ bt i r = 4 ∨ bt i r = 6 ∨ bt i r = 7) ∨
      (bt i (r + 1) = 1 ∨ bt i (r + 1) = 4 ∨ bt i (r + 1) = 6 ∨ bt i (r + 1) = 7) := by decide
  have hs : s = s' := by
    rcases own i r with h | h
    exacts [(loc_own h h1).1, (loc_own h h2).1]
  subst hs
  have e1 := D.loc_injective s h1
  have e2 := D.loc_injective s h2
  have key : ∀ (i i' : Fin 6) (r r' : Fin 3), bt i r = bt i' r' → bt i (r + 1) = bt i' (r' + 1) → i = i' ∧ r = r' := by decide
  exact ⟨rfl, key _ _ _ _ e1 e2⟩

/-- The rim edges of a band run backwards. -/
lemma band_rim {s : Fin m} {i : Fin 6} {r : Fin 3} {l l' : Fin n} {k k' : Fin (2 * m + 5)} (h1 : D.bandTri s i r = rim l k)
    (h2 : D.bandTri s i (r + 1) = rim l' k') :
    l = l' ∧ k' + 1 = k ∧ (l = D.lo s ∨ l = D.hi s) ∧ (k' = col s 0 ∨ k' = col s 1) := by
  have e : ∀ {l l' : Fin n} {k k' : Fin (2 * m + 5)}, (rim l k : V n m) = rim l' k' → l' = l ∧ k' = k := fun h => by
    have := Sum.inl_injective (Sum.inr_injective h)
    exact ⟨(congrArg Prod.fst this).symm, (congrArg Prod.snd this).symm⟩
  have no : ∀ {b} {x}, (mid s b : V n m) ≠ Sum.inr (Sum.inl x) := by intro x y h; cases Sum.inr_injective h
  obtain ⟨c1, c2⟩ := col_succ s
  fin_cases i <;> fin_cases r <;> first
    | exact (no h1).elim
    | exact (no h2).elim
    | (obtain ⟨rfl, rfl⟩ := e h1; obtain ⟨rfl, rfl⟩ := e h2
       refine ⟨rfl, by assumption, ?_, ?_⟩ <;> first | exact Or.inl rfl | exact Or.inr rfl)

lemma band_ne_ap {s : Fin m} {i : Fin 6} {r : Fin 3} {l : Fin n} : D.bandTri s i r ≠ ap l := by
  fin_cases i <;> fin_cases r <;> intro h <;> cases h

lemma ap_ne_rim {l l' : Fin n} {k : Fin (2 * m + 5)} : (ap l : V n m) ≠ rim l' k := by intro h; cases h

lemma rim_inj {l l' : Fin n} {k k' : Fin (2 * m + 5)} (h : (rim l k : V n m) = rim l' k') : l = l' ∧ k = k' := by
  have := Sum.inl_injective (Sum.inr_injective h)
  exact ⟨congrArg Prod.fst this, congrArg Prod.snd this⟩

lemma ap_inj {l l' : Fin n} (h : (ap l : V n m) = ap l') : l = l' := Sum.inl_injective h

/-- **A directed edge belongs to one triangle at most.** -/
theorem coherent : Function.Injective fun x : Tr n m × Fin 3 => (D.tri x.1 x.2, D.tri x.1 (x.2 + 1)) := by
  have cb : ∀ {l : Fin n} {k : Fin (2 * m + 5)} {a : Fin 3} {s : Fin m} {i : Fin 6} {r : Fin 3}, coneTri l k a = D.bandTri s i r →
      coneTri l k (a + 1) = D.bandTri s i (r + 1) → False := by
    intro l k a s i r h1 h2
    fin_cases a
    · exact band_ne_ap h1.symm
    · obtain ⟨-, h, -⟩ := band_rim h1.symm h2.symm
      exact succ_succ_ne _ h
    · exact band_ne_ap h2.symm
  rintro ⟨⟨l, k⟩ | ⟨s, i⟩, a⟩ ⟨⟨l', k'⟩ | ⟨s', i'⟩, a'⟩ h
  · have h1 : coneTri l k a = coneTri l' k' a' := congrArg Prod.fst h
    have h2 : coneTri l k (a + 1) = coneTri l' k' (a' + 1) := congrArg Prod.snd h
    fin_cases a <;> fin_cases a'
    · obtain ⟨rfl, rfl⟩ := rim_inj h2; rfl
    · exact (ap_ne_rim h1).elim
    · exact (ap_ne_rim h1).elim
    · exact (ap_ne_rim h1.symm).elim
    · obtain ⟨rfl, rfl⟩ := rim_inj h1; rfl
    · exact (ap_ne_rim h2.symm).elim
    · exact (ap_ne_rim h1.symm).elim
    · exact (ap_ne_rim h2).elim
    · obtain ⟨rfl, h3⟩ := rim_inj h1
      obtain rfl := add_right_cancel h3; rfl
  · exact (cb (congrArg Prod.fst h) (congrArg Prod.snd h)).elim
  · exact (cb (congrArg Prod.fst h).symm (congrArg Prod.snd h).symm).elim
  · obtain ⟨rfl, rfl, rfl⟩ := band_coherent (congrArg Prod.fst h) (congrArg Prod.snd h)
    rfl

/-! ## The boundary -/

variable (D) in
/-- The boundary edge of a level and a column. -/
def bd (x : Fin n × Fin (2 * m + 5)) : V n m × V n m :=
  if h : x.2.val < 2 * m then
    if x.1 = D.lo ⟨x.2.val / 2, by omega⟩ then
      if x.2.val % 2 = 0 then (D.loc ⟨x.2.val / 2, by omega⟩ 0, D.loc ⟨x.2.val / 2, by omega⟩ 6)
      else (D.loc ⟨x.2.val / 2, by omega⟩ 7, D.loc ⟨x.2.val / 2, by omega⟩ 2)
    else if x.1 = D.hi ⟨x.2.val / 2, by omega⟩ then
      if x.2.val % 2 = 0 then (D.loc ⟨x.2.val / 2, by omega⟩ 3, D.loc ⟨x.2.val / 2, by omega⟩ 7)
      else (D.loc ⟨x.2.val / 2, by omega⟩ 6, D.loc ⟨x.2.val / 2, by omega⟩ 5)
    else (rim x.1 x.2, rim x.1 (x.2 + 1))
  else (rim x.1 x.2, rim x.1 (x.2 + 1))

private lemma col_half (s : Fin m) (j : Fin 2) : (⟨(2 * s.val + j.val) / 2, by omega⟩ : Fin m) = s := Fin.ext (by simp only; omega)

lemma bd_eval (s : Fin m) : D.bd (D.lo s, col s 0) = (D.loc s 0, D.loc s 6) ∧ D.bd (D.lo s, col s 1) = (D.loc s 7, D.loc s 2) ∧
    D.bd (D.hi s, col s 0) = (D.loc s 3, D.loc s 7) ∧ D.bd (D.hi s, col s 1) = (D.loc s 6, D.loc s 5) := by
  have hs := s.isLt
  have h0 : (col s 0).val = 2 * s.val := rfl
  have h1 : (col s 1).val = 2 * s.val + 1 := rfl
  have e0 : (col s 0).val / 2 = s.val := by omega
  have e1 : (col s 1).val / 2 = s.val := by omega
  have m0 : (col s 0).val % 2 = 0 := by omega
  have m1 : ¬ (col s 1).val % 2 = 0 := by omega
  have l0 : (col s 0).val < 2 * m := by omega
  have l1 : (col s 1).val < 2 * m := by omega
  have ne := (lo_ne_hi (D := D) s).symm
  refine ⟨?_, ?_, ?_, ?_⟩ <;> unfold bd <;> simp only [e0, e1, m0, m1, l0, l1, ne, dite_true, if_true, if_false, Fin.eta]

/-- The five cases of a boundary edge. -/
lemma bd_cases (x : Fin n × Fin (2 * m + 5)) :
    (∃ s, x = (D.lo s, col s 0)) ∨ (∃ s, x = (D.lo s, col s 1)) ∨ (∃ s, x = (D.hi s, col s 0)) ∨ (∃ s, x = (D.hi s, col s 1)) ∨
      (D.bd x = (rim x.1 x.2, rim x.1 (x.2 + 1)) ∧ ∀ s, (x.1 = D.lo s ∨ x.1 = D.hi s) → ¬ (x.2 = col s 0 ∨ x.2 = col s 1)) := by
  obtain ⟨l, k⟩ := x
  have hk : ∀ s : Fin m, k = col s 0 ∨ k = col s 1 → k.val < 2 * m ∧ k.val / 2 = s.val := by
    have : ∀ s : Fin m, (col s 0).val = 2 * s.val ∧ (col s 1).val = 2 * s.val + 1 := fun s => ⟨rfl, rfl⟩
    rintro s (rfl | rfl) <;> have := this s <;> omega
  by_cases h : k.val < 2 * m
  · have hc : k = col ⟨k.val / 2, by omega⟩ 0 ∧ k.val % 2 = 0 ∨ k = col ⟨k.val / 2, by omega⟩ 1 ∧ ¬ k.val % 2 = 0 := by
      rcases Nat.mod_two_eq_zero_or_one k.val with h2 | h2
      · exact Or.inl ⟨Fin.ext (by simp only [col, Fin.val_zero]; omega), h2⟩
      · exact Or.inr ⟨Fin.ext (by simp only [col, Fin.val_one]; omega), by omega⟩
    by_cases a : l = D.lo ⟨k.val / 2, by omega⟩
    · rcases hc with ⟨hc, -⟩ | ⟨hc, -⟩
      exacts [Or.inl ⟨_, Prod.ext a hc⟩, Or.inr (Or.inl ⟨_, Prod.ext a hc⟩)]
    · by_cases b : l = D.hi ⟨k.val / 2, by omega⟩
      · rcases hc with ⟨hc, -⟩ | ⟨hc, -⟩
        exacts [Or.inr (Or.inr (Or.inl ⟨_, Prod.ext b hc⟩)), Or.inr (Or.inr (Or.inr (Or.inl ⟨_, Prod.ext b hc⟩)))]
      · refine Or.inr (Or.inr (Or.inr (Or.inr ⟨by unfold bd; simp only [h, a, b, dite_true, if_false], fun s hl hks => ?_⟩)))
        have e : (⟨k.val / 2, by omega⟩ : Fin m) = s := Fin.ext (hk s hks).2
        rw [e] at a b
        exact hl.elim a b
  · refine Or.inr (Or.inr (Or.inr (Or.inr ⟨by unfold bd; simp only [h, dite_false], fun s _ hks => h (hk s hks).1⟩)))

/-- An edge is on the boundary when its opposite is not used. -/
def Bdry (D : Crossings n m) (e : V n m × V n m) : Prop :=
  (∃ i k, e = (D.tri i k, D.tri i (k + 1))) ∧ ∀ j l, (D.tri j l, D.tri j (l + 1)) ≠ (e.2, e.1)

/-- An edge of a band with an own vertex, whose opposite is not in the band. -/
lemma bdry_band (s : Fin m) (i : Fin 6) (r : Fin 3) (h : ∀ i' r', bt i' r' = bt i (r + 1) → bt i' (r' + 1) = bt i r → False)
    (h6 : bt i r = 6 ∨ bt i r = 7 ∨ bt i (r + 1) = 6 ∨ bt i (r + 1) = 7) : D.Bdry (D.bandTri s i r, D.bandTri s i (r + 1)) := by
  refine ⟨⟨Sum.inr (s, i), r, rfl⟩, ?_⟩
  have no : ∀ {l : Fin n} {k a} {b : Fin 8}, b = 6 ∨ b = 7 → coneTri l k a ≠ D.loc s b := by
    rintro l k a b (rfl | rfl) h <;> fin_cases a <;> cases h
  rintro (⟨l, k⟩ | ⟨s', i'⟩) r' e
  · have e1 : coneTri l k r' = D.loc s (bt i (r + 1)) := congrArg Prod.fst e
    have e2 : coneTri l k (r' + 1) = D.loc s (bt i r) := congrArg Prod.snd e
    rcases h6 with h | h | h | h
    exacts [no (Or.inl h) e2, no (Or.inr h) e2, no (Or.inl h) e1, no (Or.inr h) e1]
  · have e1 : D.loc s' (bt i' r') = D.loc s (bt i (r + 1)) := congrArg Prod.fst e
    have e2 : D.loc s' (bt i' (r' + 1)) = D.loc s (bt i r) := congrArg Prod.snd e
    have hs : s = s' := by
      rcases h6 with h | h | h | h
      exacts [(loc_own (by simp [h]) e2.symm).1, (loc_own (by simp [h]) e2.symm).1, (loc_own (by simp [h]) e1.symm).1,
        (loc_own (by simp [h]) e1.symm).1]
    subst hs
    exact h i' r' (D.loc_injective _ e1) (D.loc_injective _ e2)

/-- **The boundary edges.** -/
theorem bdry_iff (e : V n m × V n m) : D.Bdry e ↔ ∃ x, D.bd x = e := by
  constructor
  · rintro ⟨⟨⟨l, k⟩ | ⟨s, i⟩, r, rfl⟩, h⟩
    · fin_cases r
      · obtain ⟨k', rfl⟩ := exists_pred k
        exact (h (Sum.inl (l, k')) 2 rfl).elim
      · rcases bd_cases (D := D) (l, k) with ⟨s, e⟩ | ⟨s, e⟩ | ⟨s, e⟩ | ⟨s, e⟩ | ⟨e, -⟩
        · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
          refine (h (Sum.inr (s, 0)) 2 (Prod.ext ?_ rfl)).elim
          show rim _ (col s 1) = rim _ (col s 0 + 1); rw [(col_succ s).1]
        · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
          refine (h (Sum.inr (s, 2)) 2 (Prod.ext ?_ rfl)).elim
          show rim _ (col s 2) = rim _ (col s 1 + 1); rw [(col_succ s).2]
        · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
          refine (h (Sum.inr (s, 5)) 1 (Prod.ext ?_ rfl)).elim
          show rim _ (col s 1) = rim _ (col s 0 + 1); rw [(col_succ s).1]
        · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
          refine (h (Sum.inr (s, 3)) 1 (Prod.ext ?_ rfl)).elim
          show rim _ (col s 2) = rim _ (col s 1 + 1); rw [(col_succ s).2]
        · exact ⟨_, e⟩
      · exact (h (Sum.inl (l, k + 1)) 0 rfl).elim
    · obtain ⟨e0, e1, e2, e3⟩ := D.bd_eval s
      obtain ⟨c1, c2⟩ := col_succ s
      have cone : ∀ (l : Fin n) {k k' : Fin (2 * m + 5)}, k + 1 = k' →
          (D.tri (Sum.inl (l, k)) 1, D.tri (Sum.inl (l, k)) (1 + 1)) = (rim l k, rim l k') := by rintro l k _ rfl; rfl
      fin_cases i <;> fin_cases r
      · exact ⟨_, e0⟩
      · exact (h (Sum.inr (s, 1)) 0 rfl).elim
      · exact (h (Sum.inl (D.lo s, col s 0)) 1 (cone _ c1)).elim
      · exact (h (Sum.inr (s, 0)) 1 rfl).elim
      · exact (h (Sum.inr (s, 4)) 2 rfl).elim
      · exact (h (Sum.inr (s, 2)) 0 rfl).elim
      · exact (h (Sum.inr (s, 1)) 2 rfl).elim
      · exact ⟨_, e1⟩
      · exact (h (Sum.inl (D.lo s, col s 1)) 1 (cone _ c2)).elim
      · exact ⟨_, e3⟩
      · exact (h (Sum.inl (D.hi s, col s 1)) 1 (cone _ c2)).elim
      · exact (h (Sum.inr (s, 4)) 0 rfl).elim
      · exact (h (Sum.inr (s, 3)) 2 rfl).elim
      · exact (h (Sum.inr (s, 5)) 0 rfl).elim
      · exact (h (Sum.inr (s, 1)) 1 rfl).elim
      · exact (h (Sum.inr (s, 4)) 1 rfl).elim
      · exact (h (Sum.inl (D.hi s, col s 0)) 1 (cone _ c1)).elim
      · exact ⟨_, e2⟩
  · rintro ⟨x, rfl⟩
    rcases bd_cases (D := D) x with ⟨s, rfl⟩ | ⟨s, rfl⟩ | ⟨s, rfl⟩ | ⟨s, rfl⟩ | ⟨e, hx⟩
    · rw [(D.bd_eval s).1]; exact bdry_band s 0 0 (by decide) (by decide)
    · rw [(D.bd_eval s).2.1]; exact bdry_band s 2 1 (by decide) (by decide)
    · rw [(D.bd_eval s).2.2.1]; exact bdry_band s 5 2 (by decide) (by decide)
    · rw [(D.bd_eval s).2.2.2]; exact bdry_band s 3 0 (by decide) (by decide)
    · obtain ⟨l, k⟩ := x
      rw [e]
      refine ⟨⟨Sum.inl (l, k), 1, rfl⟩, ?_⟩
      rintro (⟨l', k'⟩ | ⟨s, i⟩) r h
      · have h1 : coneTri l' k' r = rim l (k + 1) := congrArg Prod.fst h
        have h2 : coneTri l' k' (r + 1) = rim l k := congrArg Prod.snd h
        fin_cases r
        · exact ap_ne_rim h1
        · obtain ⟨-, rfl⟩ := rim_inj h1
          exact succ_succ_ne _ (rim_inj h2).2
        · exact ap_ne_rim h2
      · obtain ⟨-, -, h1, h2⟩ := band_rim (congrArg Prod.fst h) (congrArg Prod.snd h)
        exact hx s h1 h2

/-- The four boundary edges of a band. -/
lemma bd_cases' (x : Fin n × Fin (2 * m + 5)) :
    (∃ s, ∃ c : Fin 4, x = ((![D.lo s, D.lo s, D.hi s, D.hi s] : Fin 4 → Fin n) c,
      (![col s 0, col s 1, col s 0, col s 1] : Fin 4 → Fin (2 * m + 5)) c) ∧
      D.bd x = (D.loc s ((![0, 7, 3, 6] : Fin 4 → Fin 8) c), D.loc s ((![6, 2, 7, 5] : Fin 4 → Fin 8) c))) ∨
    D.bd x = (rim x.1 x.2, rim x.1 (x.2 + 1)) := by
  rcases bd_cases (D := D) x with ⟨s, rfl⟩ | ⟨s, rfl⟩ | ⟨s, rfl⟩ | ⟨s, rfl⟩ | ⟨e, -⟩
  exacts [Or.inl ⟨s, 0, rfl, (D.bd_eval s).1⟩, Or.inl ⟨s, 1, rfl, (D.bd_eval s).2.1⟩, Or.inl ⟨s, 2, rfl, (D.bd_eval s).2.2.1⟩,
    Or.inl ⟨s, 3, rfl, (D.bd_eval s).2.2.2⟩, Or.inr e]

/-- **Different places have different boundary edges.** -/
theorem bd_injective : Function.Injective D.bd := by
  have own : ∀ c : Fin 4, ((![0, 7, 3, 6] : Fin 4 → Fin 8) c = 6 ∨ (![0, 7, 3, 6] : Fin 4 → Fin 8) c = 7) ∨
      (![6, 2, 7, 5] : Fin 4 → Fin 8) c = 6 ∨ (![6, 2, 7, 5] : Fin 4 → Fin 8) c = 7 := by decide
  have no : ∀ {s : Fin m} {b : Fin 8} {l k}, b = 6 ∨ b = 7 → D.loc s b ≠ rim l k := by
    rintro s b l k (rfl | rfl) h <;> cases Sum.inr_injective h
  have mix : ∀ {s : Fin m} {c : Fin 4} {l k k'}, (D.loc s ((![0, 7, 3, 6] : Fin 4 → Fin 8) c),
      D.loc s ((![6, 2, 7, 5] : Fin 4 → Fin 8) c)) ≠ (rim l k, rim l k') := by
    intro s c l k k' h
    rcases own c with hc | hc
    exacts [no hc (congrArg Prod.fst h), no hc (congrArg Prod.snd h)]
  intro x y h
  rcases bd_cases' (D := D) x with ⟨s, c, hx, ex⟩ | ex <;> rcases bd_cases' (D := D) y with ⟨s', c', hy, ey⟩ | ey <;> rw [ex, ey] at h
  · have h1 := congrArg Prod.fst h
    have h2 := congrArg Prod.snd h
    have hs : s = s' := by
      rcases own c with hc | hc
      exacts [(loc_own (Or.inr (Or.inr hc)) h1).1, (loc_own (Or.inr (Or.inr hc)) h2).1]
    subst hs
    have hc : c = c' := by
      have := D.loc_injective s h1
      revert this; clear hx hy ex ey h h1 h2; revert c c'; decide
    rw [hx, hy, hc]
  · exact (mix h).elim
  · exact (mix h.symm).elim
  · obtain ⟨h1, h2⟩ := rim_inj (congrArg Prod.fst h)
    exact Prod.ext h1 h2

end Crossings

end QOU.MathlibExt.PL.Seifert
