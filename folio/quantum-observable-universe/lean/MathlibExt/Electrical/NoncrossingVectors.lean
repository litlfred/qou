import MathlibExt.Electrical.ForestVectors

/-!
# The vectors of noncrossing partitions are limits of the electrical orbit

`Good x`: every linear functional that is nonnegative on the elements `g x₀`, where `x₀` is the element
of the empty network and `g` is a product of operations `vᵢ(t)` with `t ≥ 0`, is nonnegative on `x`.

`good_can`: the vector of a noncrossing partition of the boundary vertices `0, …, n` is good. The proof
is an induction on the sum of the distances in the blocks. Let `a` be the least element of a block and
`b` another element of the block, with `b - a` as small as possible. If `b = a + 1`, the vector arises by
the edge between `a` and `a + 1` from the partition in which `a` is isolated. Otherwise `a + 1` is
isolated; the vector arises by the edge between `a` and `a + 1` and the spike at `a + 1` from the
partition in which `a + 1` takes the place of `a`.
-/

namespace MathlibExt.Electrical.Response

open ExteriorAlgebra Contraction

section Classes

variable {R : Type*} [CommRing R] {V : Type*} [DecidableEq V] {f : V → V}

/-- A vertex is taken out of its class. -/
theorem exists_detach (hf : ∀ x, f (f x) = f x) {a b : V} (hab : a ≠ b) (h : f a = f b) {l : List V}
    (hl : l.Nodup) (hal : ∀ x, x ∈ l) (z : ExteriorAlgebra R (State R V)) :
    ∃ f' : V → V, (∀ x, f' (f' x) = f' x) ∧
      (∀ x y, f' x = f' y ↔ x = y ∨ x ≠ a ∧ y ≠ a ∧ f x = f y) ∧
      D R a b (can R f' l z) = can R f l z := by
  by_cases hc : f a = a
  · have hb : f b = a := h.symm.trans hc
    have hxb : ∀ x, f x ≠ b := fun x hx => hab (by rw [← hb, ← hx, hf])
    let f' : V → V := fun x => if x = a then a else if f x = a then b else f x
    have e1 : ∀ x, f' x = if x = a then a else if f x = a then b else f x := fun _ => rfl
    have e2 : ∀ x, f' x = b ↔ x ≠ a ∧ f x = a := fun x => by
      rw [e1]; split_ifs with h1 h2
      · exact ⟨fun h => absurd h hab, fun h => absurd h1 h.1⟩
      · exact ⟨fun _ => ⟨h1, h2⟩, fun _ => rfl⟩
      · exact ⟨fun h => absurd h (hxb x), fun h => absurd h.2 h2⟩
    have e3 : ∀ x, x ≠ a → f x ≠ a → f' x = f x := fun x h1 h2 => by rw [e1, if_neg h1, if_neg h2]
    have e4 : ∀ x, f' x = a ↔ x = a := fun x => by
      rw [e1]; split_ifs with h1 h2
      · exact ⟨fun _ => h1, fun _ => rfl⟩
      · exact ⟨fun h => absurd h.symm hab, fun h => absurd h h1⟩
      · exact ⟨fun h => absurd h h2, fun h => absurd h h1⟩
    have hj : join f' b a = f := funext fun x => by
      rw [join]
      split_ifs with h1
      · exact ((e2 x).mp h1).2.symm
      · by_cases h2 : x = a
        · rw [(e4 x).mpr h2, h2, hc]
        · exact e3 x h2 fun h3 => h1 ((e2 x).mpr ⟨h2, h3⟩)
    refine ⟨f', fun x => ?_, fun x y => ?_, ?_⟩
    · by_cases h2 : x = a
      · rw [(e4 x).mpr h2]; exact (e4 a).mpr rfl
      by_cases h3 : f x = a
      · rw [(e2 x).mpr ⟨h2, h3⟩]; exact (e2 b).mpr ⟨hab.symm, hb⟩
      · rw [e3 x h2 h3, e3 (f x) h3 (by rwa [hf]), hf]
    · constructor
      · intro h1
        by_cases h2 : x = a
        · left; rw [h2, eq_comm, ← e4, ← h1, e4]; exact h2
        · have h3 : y ≠ a := fun h3 => h2 ((e4 x).mp (h1.trans ((e4 y).mpr h3)))
          refine Or.inr ⟨h2, h3, ?_⟩
          rw [← hj, join, join, h1]
      · rintro (rfl | ⟨h2, h3, h4⟩)
        · rfl
        · rw [e1, e1, if_neg h2, if_neg h3, h4]
    · have := can_join (R := R) (f := f') ((e2 b).mpr ⟨hab.symm, hb⟩) ((e4 a).mpr rfl) hab.symm hl (hal b)
      rw [hj] at this
      rw [D_symm, ← this]; rfl
  · have hxa : ∀ x, f x ≠ a := fun x hx => hc (by rw [← hx, hf])
    let f' : V → V := fun x => if x = a then a else f x
    have e1 : ∀ x, f' x = if x = a then a else f x := fun _ => rfl
    have e2 : ∀ x, f' x = a ↔ x = a := fun x => by
      rw [e1]; split_ifs with h1
      · exact ⟨fun _ => h1, fun _ => rfl⟩
      · exact ⟨fun h => absurd h (hxa x), fun h => absurd h h1⟩
    have e3 : ∀ x, x ≠ a → f' x = f x := fun x h1 => by rw [e1, if_neg h1]
    have hj : join f' a (f a) = f := funext fun x => by
      rw [join]
      split_ifs with h1
      · rw [(e2 x).mp h1]
      · exact e3 x fun h2 => h1 ((e2 x).mpr h2)
    have hid : ∀ x, f' (f' x) = f' x := fun x => by
      by_cases h2 : x = a
      · rw [(e2 x).mpr h2]; exact (e2 a).mpr rfl
      · rw [e3 x h2, e3 (f x) (hxa x), hf]
    refine ⟨f', hid, fun x y => ?_, ?_⟩
    · constructor
      · intro h1
        by_cases h2 : x = a
        · left; rw [h2, eq_comm, ← e2, ← h1, e2]; exact h2
        · have h3 : y ≠ a := fun h3 => h2 ((e2 x).mp (h1.trans ((e2 y).mpr h3)))
          exact Or.inr ⟨h2, h3, by rw [← e3 x h2, ← e3 y h3, h1]⟩
      · rintro (rfl | ⟨h2, h3, h4⟩)
        · rfl
        · rw [e3 x h2, e3 y h3, h4]
    · have := can_join (R := R) (f := f') ((e2 a).mpr rfl) (e3 _ (hxa a) |>.trans (hf a)) (Ne.symm hc) hl
        (hal a)
      rw [hj] at this
      have hk : Kill (can R f' l z) b (f a) := by
        have := kill_can (f := f') z (hal b)
        rwa [e3 b hab.symm, ← h] at this
      rw [(Kill.refl _ a).D_congr hk, ← this]; rfl

/-- A class of one vertex. -/
theorem isolated_can {k : V} (hk : ∀ x, f x = k ↔ x = k) : ∀ (l : List V)
    (z : ExteriorAlgebra R (State R V)), ctr (curr R k) z = 0 → ι R (unitVec R k, 0) * z = 0 →
      ctr (curr R k) (can R f l z) = 0 ∧ ι R (unitVec R k, 0) * can R f l z = 0
  | [], _, h1, h2 => ⟨h1, h2⟩
  | x :: l, z, h1, h2 => by
    obtain ⟨h3, h4⟩ := isolated_can hk l z h1 h2
    rw [can_cons, Module.End.mul_apply, E]
    split_ifs with h
    · exact ⟨h3, h4⟩
    · have hx : x ≠ k := fun h' => h (by rw [h', (hk k).mpr rfl])
      have hfx : f x ≠ k := fun h' => hx ((hk x).mp h')
      constructor
      · rw [D, ctr_der, h3, map_zero]
        change (Pi.single x 1 - Pi.single (f x) 1 : V → R) k = 0
        rw [Pi.sub_apply, Pi.single_eq_of_ne hx.symm, Pi.single_eq_of_ne hfx.symm, sub_zero]
      · rw [D, ← der_ι_mul', h4, map_zero]
        change (Pi.single k 1 : V → R) x - (Pi.single k 1 : V → R) (f x) = 0
        rw [Pi.single_eq_of_ne hx, Pi.single_eq_of_ne hfx, sub_zero]

/-- The spike at `k` undoes the edge between `k` and `a` if `k` was isolated. -/
theorem spike_edge {k a : V} (hka : k ≠ a) {z : ExteriorAlgebra R (State R V)}
    (h1 : ctr (curr R k) z = 0) (h2 : ι R (unitVec R k, 0) * z = 0) :
    der (unitVec R k, 0) (curr R k) (D R k a z) = z := by
  have e1 : curr R k (dc R k a) = 1 := by
    change (Pi.single k 1 - Pi.single a 1 : V → R) k = 1
    rw [Pi.sub_apply, Pi.single_eq_same, Pi.single_eq_of_ne hka, sub_zero]
  have e2 : dv R k a (unitVec R k, 0) = 1 := by
    change (Pi.single k 1 : V → R) k - (Pi.single k 1 : V → R) a = 1
    rw [Pi.single_eq_same, Pi.single_eq_of_ne hka.symm, sub_zero]
  have e3 : ctr (curr R k) (ctr (dv R k a) z) = 0 := by
    refine (LinearMap.congr_fun (ctr_mul_comm (curr R k) (dv R k a)) z).trans ?_
    change -(ctr (dv R k a) (ctr (curr R k) z)) = 0
    rw [h1, map_zero, neg_zero]
  have e4 := ctr_ι_mul (dv R k a) (unitVec R k, 0) z
  rw [h2, map_zero, e2, one_smul, eq_comm, sub_eq_zero] at e4
  rw [D, der_apply, der_apply, ctr_ι_mul, e1, one_smul, e3, mul_zero, sub_zero, ← e4]

end Classes

/-! ## Good vectors -/

section Good

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {n : ℕ}

variable (K n) in
/-- The products of the operations `vᵢ(t)`, `t ≥ 0`. -/
def mon : Submonoid (Module.End K (State K (Fin (n + 1)))) :=
  Submonoid.closure {g | ∃ i < 2 * n + 1, ∃ t : K, 0 ≤ t ∧ trans (av K n i) (Yf K n i) t = g}

/-- The functional is nonnegative on the orbit of the empty network. -/
def NonnegOn (F : ExteriorAlgebra K (State K (Fin (n + 1))) →ₗ[K] K) : Prop :=
  ∀ g ∈ mon K n, 0 ≤ F (map g (base K n))

/-- `x` is in the closed cone of the orbit of the empty network. -/
def Good (x : ExteriorAlgebra K (State K (Fin (n + 1)))) : Prop := ∀ F, NonnegOn F → 0 ≤ F x

omit [IsStrictOrderedRing K] in
theorem good_base : Good (base K n) := fun F hF => by
  have := hF 1 (one_mem _)
  rwa [Module.End.one_eq_id, map_id] at this

theorem Good.add {x y : ExteriorAlgebra K (State K (Fin (n + 1)))} (hx : Good x) (hy : Good y) :
    Good (x + y) := fun F hF => by rw [map_add]; exact add_nonneg (hx F hF) (hy F hF)

theorem Good.smul {x : ExteriorAlgebra K (State K (Fin (n + 1)))} (hx : Good x) {c : K} (hc : 0 ≤ c) :
    Good (c • x) := fun F hF => by rw [map_smul]; exact mul_nonneg hc (hx F hF)

omit [IsStrictOrderedRing K] in
theorem good_zero : Good (0 : ExteriorAlgebra K (State K (Fin (n + 1)))) := fun F _ => by rw [map_zero]

omit [IsStrictOrderedRing K] in
theorem NonnegOn.comp {F : ExteriorAlgebra K (State K (Fin (n + 1))) →ₗ[K] K} (hF : NonnegOn F)
    {g : Module.End K (State K (Fin (n + 1)))} (hg : g ∈ mon K n) :
    NonnegOn (F ∘ₗ (map g).toLinearMap) := fun g' hg' => by
  have := hF (g * g') (mul_mem hg hg')
  rwa [map_mul_apply] at this

theorem nonneg_of_affine (hpos : ∀ a : K, 0 < a → IsUnit a) {a b : K} (h : ∀ t, 0 < t → 0 ≤ a + t * b) :
    0 ≤ b := by
  by_contra hb
  have hb : 0 < -b := neg_pos.mpr (not_le.mp hb)
  obtain ⟨r, hr⟩ := (hpos _ hb).exists_right_inv
  have hr0 : 0 < r := (pos_iff_pos_of_mul_pos (by rw [hr]; exact one_pos : 0 < -b * r)).mp hb
  have := h ((|a| + 1) * r) (mul_pos (by positivity) hr0)
  have e : a + (|a| + 1) * r * b = a - (|a| + 1) := by linear_combination -(|a| + 1) * hr
  rw [e] at this
  linarith [le_abs_self a]

/-- The operators of the edges and the spikes preserve good vectors. -/
theorem Good.der (hpos : ∀ a : K, 0 < a → IsUnit a) {x : ExteriorAlgebra K (State K (Fin (n + 1)))}
    (hx : Good x) {i : ℕ} (hi : i < 2 * n + 1) : Good (Contraction.der (av K n i) (Yf K n i) x) :=
  fun F hF => nonneg_of_affine hpos (a := F x) fun t ht => by
    have := hx _ (hF.comp (Submonoid.subset_closure ⟨i, hi, t, ht.le, rfl⟩))
    rwa [LinearMap.comp_apply, AlgHom.toLinearMap_apply, map_trans, map_add, map_smul, smul_eq_mul]
      at this

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem dl_eq (k : Fin (n + 1)) : dl K n k = unitVec K k := by
  funext j; simp [dl, unitVec, Pi.single_apply, Fin.ext_iff]

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem der_edge {a b : Fin (n + 1)} (h : (b : ℕ) = a + 1) :
    Contraction.der (av K n (2 * a + 1)) (Yf K n (2 * a + 1)) = D K a b := by
  have e : (2 * (a : ℕ) + 1) / 2 = a := by omega
  have h1 : ∀ c : Fin (n + 1), vol K n c = volt K c := fun c => by rw [vol, dif_pos c.2]; rfl
  rw [av, Yf, if_neg (by omega), if_neg (by omega), e, ← h, dl_eq, dl_eq, h1, h1]; rfl

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem der_spike (k : Fin (n + 1)) :
    Contraction.der (av K n (2 * k)) (Yf K n (2 * k)) = Contraction.der (unitVec K k, 0) (curr K k) := by
  have e : (2 * (k : ℕ)) / 2 = k := by omega
  have h1 : cur K n k = curr K k := by rw [cur, dif_pos k.2]; rfl
  rw [av, Yf, if_pos (by omega), if_pos (by omega), e, dl_eq, h1]

/-- The blocks do not cross. -/
def Noncrossing (f : Fin (n + 1) → Fin (n + 1)) : Prop :=
  ∀ a b c d, a < b → b < c → c < d → f a = f c → f b = f d → f a = f b

/-- The sum of the distances in the blocks. -/
def spread (f : Fin (n + 1) → Fin (n + 1)) : ℕ :=
  ∑ x : Fin (n + 1), ∑ y : Fin (n + 1), if f x = f y then (y : ℕ) - x else 0

theorem spread_lt {f f' : Fin (n + 1) → Fin (n + 1)}
    (σ : Equiv.Perm (Fin (n + 1))) (h : ∀ x y, f' (σ x) = f' (σ y) → f x = f y ∧ ((σ y : ℕ) - σ x ≤ (y : ℕ) - x))
    {a b : Fin (n + 1)} (hab : f a = f b) (h' : (f' (σ a) = f' (σ b) → (σ b : ℕ) - σ a < (b : ℕ) - a) ∧ a < b) :
    spread f' < spread f := by
  have e : spread f' = ∑ x : Fin (n + 1), ∑ y : Fin (n + 1),
      if f' (σ x) = f' (σ y) then (σ y : ℕ) - σ x else 0 := by
    rw [spread, ← Equiv.sum_comp σ]
    exact Finset.sum_congr rfl fun x _ => (Equiv.sum_comp σ _).symm
  have h1 : ∀ x y, (if f' (σ x) = f' (σ y) then (σ y : ℕ) - σ x else 0)
      ≤ if f x = f y then (y : ℕ) - x else 0 := fun x y => by
    split_ifs with h2 h3 h3
    · exact (h x y h2).2
    · exact absurd (h x y h2).1 h3
    · exact Nat.zero_le _
    · exact le_rfl
  rw [e, spread]
  refine Finset.sum_lt_sum (fun x _ => Finset.sum_le_sum fun y _ => h1 x y) ⟨a, Finset.mem_univ _, ?_⟩
  refine Finset.sum_lt_sum (fun y _ => h1 a y) ⟨b, Finset.mem_univ _, ?_⟩
  rw [if_pos hab]
  have := h'.2
  split_ifs with h2
  · exact h'.1 h2
  · have : (a : ℕ) < b := this
    omega

/-- **The vectors of noncrossing partitions are good.** -/
theorem good_can (hpos : ∀ a : K, 0 < a → IsUnit a) {l : List (Fin (n + 1))} (hl : l.Nodup)
    (hal : ∀ x, x ∈ l) : ∀ (N : ℕ) (f : Fin (n + 1) → Fin (n + 1)), spread f < N → (∀ x, f (f x) = f x) →
      Noncrossing f → Good (can K f l (base K n))
  | 0, _, h, _, _ => absurd h (Nat.not_lt_zero _)
  | N + 1, f, hN, hf, hc => by
    by_cases hd : ∀ x, f x = x
    · have : ∀ l : List (Fin (n + 1)), can K f l = 1 := fun l => by
        induction l with
        | nil => rfl
        | cons x l ih => rw [can_cons, ih, E, if_pos (hd x), one_mul]
      rw [this]; exact good_base
    -- the least element `a` of a block and another element `b`
    push_neg at hd
    obtain ⟨x₀, hx₀⟩ := hd
    let P : Finset (Fin (n + 1) × Fin (n + 1)) :=
      Finset.univ.filter fun p => p.1 < p.2 ∧ f p.1 = f p.2 ∧ ∀ x < p.1, f x ≠ f p.1
    have hP : ∀ x y, x ≠ y → f x = f y → ∃ p ∈ P, (∃ q, f p.1 = f q ∧ (q = x ∨ q = y)) ∧
        p.1 ≤ min x y ∧ p.2 ≤ max x y := by
      intro x y hxy hfxy
      let C : Finset (Fin (n + 1)) := Finset.univ.filter fun z => f z = f x
      have hxC : x ∈ C := Finset.mem_filter.mpr ⟨Finset.mem_univ _, rfl⟩
      have hyC : y ∈ C := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hfxy.symm⟩
      have hm := C.min'_mem ⟨x, hxC⟩
      set m := C.min' ⟨x, hxC⟩
      have hmf : f m = f x := (Finset.mem_filter.mp hm).2
      have hmx : m ≤ x := C.min'_le _ hxC
      have hmy : m ≤ y := C.min'_le _ hyC
      have hmin : ∀ z < m, f z ≠ f m := fun z hz h =>
        absurd (C.min'_le z (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h.trans hmf⟩)) (not_le.mpr hz)
      have hlt : m < max x y := lt_of_le_of_ne (hmx.trans (le_max_left _ _)) fun h => hxy (by
        rcases max_choice x y with h' | h' <;> rw [h'] at h
        · exact le_antisymm (h ▸ hmy) (h' ▸ le_max_right x y)
        · exact le_antisymm (h' ▸ le_max_left x y) (h ▸ hmx))
      have hfm : f m = f (max x y) := by
        rcases max_choice x y with h' | h' <;> rw [h']
        · exact hmf
        · exact hmf.trans hfxy
      exact ⟨(m, max x y), Finset.mem_filter.mpr ⟨Finset.mem_univ _, hlt, hfm, hmin⟩,
        ⟨x, hmf, Or.inl rfl⟩, le_min hmx hmy, le_rfl⟩
    have hPne : P.Nonempty := by
      obtain ⟨p, hp, _⟩ := hP (f x₀) x₀ hx₀ (hf x₀)
      exact ⟨p, hp⟩
    obtain ⟨⟨a, b⟩, hab, hmin⟩ := P.exists_min_image (fun p => (p.2 : ℕ) - p.1) hPne
    obtain ⟨hlt, hfab, hleast⟩ := (Finset.mem_filter.mp hab).2
    simp only at hlt hfab hleast
    have hltn : (a : ℕ) < b := hlt
    by_cases hb : (b : ℕ) = a + 1
    · -- an edge
      obtain ⟨f', hf', hcl, he⟩ := exists_detach (R := K) hf hlt.ne hfab hl hal (base K n)
      rw [← he, ← der_edge hb]
      refine Good.der hpos (good_can hpos hl hal N f' (lt_of_lt_of_le ?_ (Nat.lt_succ_iff.mp hN)) hf' ?_)
        (by omega)
      · refine spread_lt (Equiv.refl _) (fun x y h => ⟨?_, le_rfl⟩) hfab ⟨fun h => ?_, hlt⟩
        · rcases (hcl x y).mp h with rfl | h
          · rfl
          · exact h.2.2
        · rcases (hcl a b).mp h with h | h
          · exact absurd h hlt.ne
          · exact absurd rfl h.1
      · intro p q r s h1 h2 h3 h4 h5
        obtain ⟨hp, _, h6⟩ := ((hcl p r).mp h4).resolve_left (h1.trans h2).ne
        obtain ⟨hq, _, h7⟩ := ((hcl q s).mp h5).resolve_left (h2.trans h3).ne
        exact (hcl p q).mpr (Or.inr ⟨hp, hq, hc p q r s h1 h2 h3 h6 h7⟩)
    · -- the vertex `k = a + 1` is isolated
      let k : Fin (n + 1) := ⟨a + 1, by omega⟩
      have hkv : (k : ℕ) = a + 1 := rfl
      have hak : a < k := Fin.lt_def.mpr (by omega)
      have hkb : k < b := Fin.lt_def.mpr (by omega)
      have hsingle : ∀ k, a < k → k < b → ∀ x, f x = f k → x = k := by
        intro k h1 h2 x hx
        by_contra hxk
        have hka : f k ≠ f a := fun h => by
          have := hmin (a, k) (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h1, h.symm, hleast⟩)
          simp only at this
          have h1' : (a : ℕ) < k := h1
          have h2' : (k : ℕ) < b := h2
          omega
        have hin : ∀ y, f y = f k → a < y ∧ y < b := fun y hy => by
          constructor
          · by_contra h
            rcases eq_or_lt_of_le (not_lt.mp h) with h | h
            · exact hka (by rw [← hy, h])
            · exact hka ((hc y a k b h h1 h2 hy hfab).symm.trans hy |>.symm)
          · by_contra h
            rcases eq_or_lt_of_le (not_lt.mp h) with h | h
            · exact hka (by rw [← hy, ← h, hfab])
            · exact hka (hc a k b y h1 h2 h hfab hy.symm).symm
        obtain ⟨⟨p, q⟩, hp, ⟨w, hw, hw'⟩, _, hpq⟩ := hP x k hxk hx
        have hpk : f p = f k := by rcases hw' with rfl | rfl <;> [exact hw.trans hx; exact hw]
        have h3 := (Finset.mem_filter.mp hp).2
        simp only at h3 hpq
        have h4 := hin p hpk
        have h5 := hin q (h3.2.1.symm.trans hpk)
        have := hmin (p, q) hp
        simp only at this
        have h6 : (a : ℕ) < p := h4.1
        have h7 : (q : ℕ) < b := h5.2
        have h8 : (p : ℕ) < q := h3.1
        omega
      have hk1 : ∀ x, f x = f k → x = k := hsingle k hak hkb
      have hfk : f k = k := hk1 _ (hf k)
      have hk2 : ∀ x, f x = k ↔ x = k := fun x =>
        ⟨fun h => hk1 x (h.trans hfk.symm), fun h => by rw [h, hfk]⟩
      have hfa : f a ≠ k := fun h => hak.ne ((hk2 a).mp h)
      -- `k` is joined to the block of `a`
      let g : Fin (n + 1) → Fin (n + 1) := join f k (f a)
      have hg : ∀ x, g x = if x = k then f a else f x := fun x => by
        change (if f x = k then f a else f x) = _
        simp only [hk2]
      have hgid : ∀ x, g (g x) = g x := join_idem hf (hf a) hfa.symm
      have hgk : g k = f a := by rw [hg, if_pos rfl]
      have hga : g a = f a := by rw [hg, if_neg hak.ne]
      have hg1 : D K k a (can K f l (base K n)) = can K g l (base K n) := by
        rw [(Kill.refl _ k).D_congr (kill_can (f := f) _ (hal a)),
          ← can_join (R := K) hfk (hf a) hfa.symm hl (hal k)]; rfl
      obtain ⟨f', hf', hcl, he⟩ := exists_detach (R := K) hgid hak.ne (hga.trans hgk.symm) hl hal (base K n)
      have hiso := isolated_can (R := K) hk2 l (base K n)
        (by
          have := ctr_even_base (R := K) (n := n) (i := 2 * k) (by omega)
          rwa [Yf, if_pos (by omega), show 2 * (k : ℕ) / 2 = k by omega, cur, dif_pos k.2] at this)
        (ι_mul_base _)
      have hfin : Contraction.der (av K n (2 * k)) (Yf K n (2 * k))
          (Contraction.der (av K n (2 * a + 1)) (Yf K n (2 * a + 1)) (can K f' l (base K n)))
            = can K f l (base K n) := by
        rw [der_edge hkv, he, ← hg1, der_spike, spike_edge hak.ne' hiso.1 hiso.2]
      rw [← hfin]
      refine Good.der hpos (Good.der hpos (good_can hpos hl hal N f'
        (lt_of_lt_of_le ?_ (Nat.lt_succ_iff.mp hN)) hf' ?_) (by omega)) (by omega)
      · -- the block becomes narrower
        have hclass : ∀ y, f y = f a → y ≠ a → b ≤ y := fun y h1 h2 => by
          by_contra h3
          rcases lt_or_gt_of_ne h2 with h4 | h4
          · exact hleast y h4 h1
          · exact h4.ne (hsingle y h4 (not_le.mp h3) a h1.symm)
        have hs : ∀ x, x ≠ a → x ≠ k → Equiv.swap a k x = x := fun x => Equiv.swap_apply_of_ne_of_ne
        have hsa : Equiv.swap a k a = k := Equiv.swap_apply_left _ _
        have hsk : Equiv.swap a k k = a := Equiv.swap_apply_right _ _
        have hgs : ∀ x, x ≠ k → g (Equiv.swap a k x) = f x := fun x hx => by
          by_cases h : x = a
          · rw [h, hsa, hgk]
          · rw [hs x h hx, hg, if_neg hx]
        have key : ∀ x y, f' (Equiv.swap a k x) = f' (Equiv.swap a k y) →
            x = y ∨ x ≠ k ∧ y ≠ k ∧ f x = f y := fun x y h => by
          rcases (hcl _ _).mp h with h | ⟨h1, h2, h3⟩
          · exact Or.inl ((Equiv.swap a k).injective h)
          · have h4 : x ≠ k := fun h => h1 (by rw [h, hsk])
            have h5 : y ≠ k := fun h => h2 (by rw [h, hsk])
            exact Or.inr ⟨h4, h5, by rw [← hgs x h4, ← hgs y h5, h3]⟩
        refine spread_lt (Equiv.swap a k) (fun x y h => ?_) hfab ⟨fun _ => ?_, hlt⟩
        · rcases key x y h with rfl | ⟨h1, h2, h3⟩
          · exact ⟨rfl, by omega⟩
          refine ⟨h3, ?_⟩
          by_cases hx : x = a
          · by_cases hy : y = a
            · rw [hx, hy]; omega
            · rw [hx, hsa, hs y hy h2]; omega
          · by_cases hy : y = a
            · have : (b : ℕ) ≤ x := hclass x (h3.trans (by rw [hy])) hx
              rw [hy, hsa, hs x hx h1]; omega
            · rw [hs x hx h1, hs y hy h2]
        · rw [hsa, hs b hlt.ne' hkb.ne']; omega
      · -- the partition stays noncrossing
        let σ : Fin (n + 1) → Fin (n + 1) := fun x => if x = k then a else x
        have hgσ : ∀ x, g x = f (σ x) := fun x => by
          rw [hg]; change _ = f (if x = k then a else x); split_ifs <;> rfl
        have hσ : ∀ x y, x ≠ a → y ≠ a → x < y → σ x < σ y := fun x y hx hy hxy => by
          have h1 : (x : ℕ) < y := hxy
          have h2 : (x : ℕ) ≠ a := fun h => hx (Fin.ext h)
          have h3 : (y : ℕ) ≠ a := fun h => hy (Fin.ext h)
          change (if x = k then a else x) < if y = k then a else y
          split_ifs with h4 h5 h5
          · exact absurd (h4.trans h5.symm) hxy.ne
          · rw [h4] at h1; exact Fin.lt_def.mpr (by omega)
          · rw [h5] at h1; exact Fin.lt_def.mpr (by omega)
          · exact hxy
        intro p q r s h1 h2 h3 h4 h5
        obtain ⟨hp, hr, h6⟩ := ((hcl p r).mp h4).resolve_left (h1.trans h2).ne
        obtain ⟨hq, hs, h7⟩ := ((hcl q s).mp h5).resolve_left (h2.trans h3).ne
        rw [hgσ, hgσ] at h6 h7
        refine (hcl p q).mpr (Or.inr ⟨hp, hq, ?_⟩)
        rw [hgσ, hgσ]
        exact hc _ _ _ _ (hσ p q hp hq h1) (hσ q r hq hr h2) (hσ r s hr hs h3) h6 h7

end Good

end MathlibExt.Electrical.Response
