/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.BandEdges

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# The surface of cones and bands

`Crossings.surface`: the cones and the bands of `Crossings n m` form a Seifert surface of every link whose directed edges are the
boundary edges. `surface_euler`: its Euler characteristic is `n - m`. `surface_connected`: it is connected when the bands
connect the levels.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.Seifert

variable {n m : ℕ} {D : Crossings n m}

namespace Crossings

variable (D) in
/-- Two triangles at `v` with another common vertex. -/
def Adj (v : V n m) (i j : Tr n m) : Prop :=
  ∃ w, w ≠ v ∧ (∃ k, D.tri i k = v) ∧ (∃ k, D.tri i k = w) ∧ (∃ k, D.tri j k = v) ∧ ∃ k, D.tri j k = w

lemma Adj.symm {v : V n m} {i j : Tr n m} (h : D.Adj v i j) : D.Adj v j i := by
  obtain ⟨w, h0, h1, h2, h3, h4⟩ := h; exact ⟨w, h0, h3, h4, h1, h2⟩

variable (D) in
/-- Joined at `v`. -/
abbrev Joined (v : V n m) : Tr n m → Tr n m → Prop := Relation.ReflTransGen (D.Adj v)

lemma Joined.symm {v : V n m} {i j : Tr n m} (h : D.Joined v i j) : D.Joined v j i :=
  (@Relation.ReflTransGen.stdSymm _ _ ⟨fun _ _ => Adj.symm⟩).symm _ _ h

/-- Two triangles of a band. -/
lemma adj_band (s : Fin m) {a : Fin 8} {i i' : Fin 6}
    (h : ∃ b, b ≠ a ∧ (∃ k, bt i k = a) ∧ (∃ k, bt i k = b) ∧ (∃ k, bt i' k = a) ∧ ∃ k, bt i' k = b) :
    D.Joined (D.loc s a) (Sum.inr (s, i)) (Sum.inr (s, i')) := by
  obtain ⟨b, h0, ⟨k1, h1⟩, ⟨k2, h2⟩, ⟨k3, h3⟩, ⟨k4, h4⟩⟩ := h
  exact Relation.ReflTransGen.single ⟨D.loc s b, fun e => h0 (D.loc_injective s e), ⟨k1, congrArg (D.loc s) h1⟩, ⟨k2, congrArg (D.loc s) h2⟩,
    ⟨k3, congrArg (D.loc s) h3⟩, ⟨k4, congrArg (D.loc s) h4⟩⟩

/-- A triangle of a band and one of a cone, with a common edge on the rim. -/
lemma adj_cone (s : Fin m) {a b : Fin 8} {i : Fin 6} {l : Fin n} {k : Fin (2 * m + 5)} (hab : b ≠ a) (h1 : ∃ k, bt i k = a)
    (h2 : ∃ k, bt i k = b) (h3 : ∃ r, coneTri l k r = D.loc s a) (h4 : ∃ r, coneTri l k r = D.loc s b) :
    D.Joined (D.loc s a) (Sum.inr (s, i)) (Sum.inl (l, k)) := by
  obtain ⟨k1, h1⟩ := h1
  obtain ⟨k2, h2⟩ := h2
  exact Relation.ReflTransGen.single ⟨D.loc s b, fun e => hab (D.loc_injective s e), ⟨k1, congrArg (D.loc s) h1⟩, ⟨k2, congrArg (D.loc s) h2⟩, h3, h4⟩

/-- The two cone triangles at a rim vertex. -/
lemma adj_rim (l : Fin n) (k : Fin (2 * m + 5)) : D.Joined (rim l (k + 1)) (Sum.inl (l, k)) (Sum.inl (l, k + 1)) :=
  Relation.ReflTransGen.single ⟨ap l, ap_ne_rim, ⟨2, rfl⟩, ⟨0, rfl⟩, ⟨1, rfl⟩, ⟨0, rfl⟩⟩

lemma adj_ap (l : Fin n) (k : Fin (2 * m + 5)) : D.Joined (ap l) (Sum.inl (l, k)) (Sum.inl (l, 0)) := by
  obtain ⟨k, hk⟩ := k
  induction k with
  | zero => exact Relation.ReflTransGen.refl
  | succ k ih =>
    refine Relation.ReflTransGen.head (b := Sum.inl (l, ⟨k, by omega⟩)) ?_ (ih (by omega))
    have e : (⟨k, by omega⟩ : Fin (2 * m + 5)) + 1 = ⟨k + 1, hk⟩ := Fin.ext (Fin.val_add_one_of_lt' (by simpa using hk))
    exact ⟨rim l ⟨k + 1, hk⟩, fun h => ap_ne_rim h.symm, ⟨0, rfl⟩, ⟨1, rfl⟩, ⟨0, rfl⟩, ⟨2, congrArg (rim l) e⟩⟩

/-- Every triangle of a band is joined at each of its rim vertices to the cone. -/
lemma joined_rim (s : Fin m) (i : Fin 6) (r : Fin 3) {l : Fin n} {k : Fin (2 * m + 5)} (h : D.bandTri s i r = rim l k) :
    D.Joined (rim l k) (Sum.inr (s, i)) (Sum.inl (l, k)) := by
  obtain ⟨c1, c2⟩ := col_succ s
  have no : ∀ {b} {x}, (mid s b : V n m) ≠ Sum.inr (Sum.inl x) := by intro x y h; cases Sum.inr_injective h
  have R0 : ∀ l : Fin n, ∃ r, (coneTri l (col s 0) r : V n m) = rim l (col s 0) := fun l => ⟨1, rfl⟩
  have R0' : ∀ l : Fin n, ∃ r, (coneTri l (col s 0) r : V n m) = rim l (col s 1) := fun l => ⟨2, congrArg (rim l) c1⟩
  have R1 : ∀ l : Fin n, ∃ r, (coneTri l (col s 1) r : V n m) = rim l (col s 1) := fun l => ⟨1, rfl⟩
  have R1' : ∀ l : Fin n, ∃ r, (coneTri l (col s 1) r : V n m) = rim l (col s 2) := fun l => ⟨2, congrArg (rim l) c2⟩
  have A1 : ∀ l : Fin n, D.Joined (rim l (col s 1)) (Sum.inl (l, col s 0)) (Sum.inl (l, col s 1)) := fun l => by
    have := D.adj_rim l (col s 0); rwa [c1] at this
  have A2 : ∀ l : Fin n, D.Joined (rim l (col s 2)) (Sum.inl (l, col s 1)) (Sum.inl (l, col s 2)) := fun l => by
    have := D.adj_rim l (col s 1); rwa [c2] at this
  -- the triangles with an edge on the rim
  have p1 : D.Joined (rim (D.lo s) (col s 0)) (Sum.inr (s, 0)) (Sum.inl (D.lo s, col s 0)) :=
    adj_cone s (a := 0) (b := 1) (by decide) (by decide) (by decide) (R0 _) (R0' _)
  have p2 : D.Joined (rim (D.lo s) (col s 1)) (Sum.inr (s, 0)) (Sum.inl (D.lo s, col s 0)) :=
    adj_cone s (a := 1) (b := 0) (by decide) (by decide) (by decide) (R0' _) (R0 _)
  have p3 : D.Joined (rim (D.lo s) (col s 1)) (Sum.inr (s, 2)) (Sum.inl (D.lo s, col s 1)) :=
    adj_cone s (a := 1) (b := 2) (by decide) (by decide) (by decide) (R1 _) (R1' _)
  have p4 : D.Joined (rim (D.lo s) (col s 2)) (Sum.inr (s, 2)) (Sum.inl (D.lo s, col s 1)) :=
    adj_cone s (a := 2) (b := 1) (by decide) (by decide) (by decide) (R1' _) (R1 _)
  have p5 : D.Joined (rim (D.hi s) (col s 1)) (Sum.inr (s, 3)) (Sum.inl (D.hi s, col s 1)) :=
    adj_cone s (a := 4) (b := 5) (by decide) (by decide) (by decide) (R1 _) (R1' _)
  have p6 : D.Joined (rim (D.hi s) (col s 2)) (Sum.inr (s, 3)) (Sum.inl (D.hi s, col s 1)) :=
    adj_cone s (a := 5) (b := 4) (by decide) (by decide) (by decide) (R1' _) (R1 _)
  have p7 : D.Joined (rim (D.hi s) (col s 1)) (Sum.inr (s, 5)) (Sum.inl (D.hi s, col s 0)) :=
    adj_cone s (a := 4) (b := 3) (by decide) (by decide) (by decide) (R0' _) (R0 _)
  have p8 : D.Joined (rim (D.hi s) (col s 0)) (Sum.inr (s, 5)) (Sum.inl (D.hi s, col s 0)) :=
    adj_cone s (a := 3) (b := 4) (by decide) (by decide) (by decide) (R0 _) (R0' _)
  have q1 : D.Joined (rim (D.lo s) (col s 1)) (Sum.inr (s, 1)) (Sum.inr (s, 0)) := adj_band s (a := 1) (by decide)
  have q2 : D.Joined (rim (D.hi s) (col s 1)) (Sum.inr (s, 4)) (Sum.inr (s, 3)) := adj_band s (a := 4) (by decide)
  fin_cases i <;> fin_cases r <;> first
    | exact (no h).elim
    | (obtain ⟨rfl, rfl⟩ := rim_inj h
       first
       | exact p1 | exact p2.trans (A1 _) | exact q1.trans (p2.trans (A1 _)) | exact p3 | exact p4.trans (A2 _)
       | exact p6.trans (A2 _) | exact p5 | exact q2.trans p5 | exact p7.trans (A1 _) | exact p8)

/-- **The triangles at a vertex form one fan.** -/
theorem fan (v : V n m) (i j : Tr n m) (hi : ∃ k, D.tri i k = v) (hj : ∃ k, D.tri j k = v) : D.Joined v i j := by
  suffices H : ∃ c, ∀ i, (∃ k, D.tri i k = v) → D.Joined v i c by
    obtain ⟨c, H⟩ := H; exact (H i hi).trans (H j hj).symm
  clear hi hj i j
  rcases v with l | ⟨l, k⟩ | ⟨s, b⟩
  · refine ⟨Sum.inl (l, 0), ?_⟩
    rintro (⟨l', k'⟩ | ⟨s, i⟩) ⟨r, h⟩
    · fin_cases r
      · obtain rfl := ap_inj h; exact adj_ap _ _
      · exact (ap_ne_rim h.symm).elim
      · exact (ap_ne_rim h.symm).elim
    · exact (band_ne_ap h).elim
  · refine ⟨Sum.inl (l, k), ?_⟩
    rintro (⟨l', k'⟩ | ⟨s, i⟩) ⟨r, h⟩
    · fin_cases r
      · exact (ap_ne_rim h).elim
      · obtain ⟨rfl, rfl⟩ := rim_inj h; exact Relation.ReflTransGen.refl
      · obtain ⟨rfl, rfl⟩ := rim_inj h; exact adj_rim _ _
    · exact joined_rim s i r h
  · have key : ∀ a : Fin 8, (a = 6 ∨ a = 7) → ∃ c, ∀ i, (∃ k, D.tri i k = D.loc s a) → D.Joined (D.loc s a) i c := by
      intro a ha
      refine ⟨Sum.inr (s, 1), ?_⟩
      rintro (⟨l', k'⟩ | ⟨s', i⟩) ⟨r, h⟩
      · exfalso; rcases ha with rfl | rfl <;> fin_cases r <;> cases h
      · obtain ⟨rfl, h2⟩ := loc_own (D := D) (s := s) (s' := s') (a := a) (b := bt i r) (by tauto) h.symm
        have e4 : D.Joined (D.loc s a) (Sum.inr (s, 4)) (Sum.inr (s, 1)) := adj_band s (by rcases ha with rfl | rfl <;> decide)
        have : ∀ (a : Fin 8) (i : Fin 6) (r : Fin 3), (a = 6 ∨ a = 7) → a = bt i r →
            (∃ b, b ≠ a ∧ (∃ k, bt i k = a) ∧ (∃ k, bt i k = b) ∧ (∃ k, bt 1 k = a) ∧ ∃ k, bt 1 k = b) ∨
            (∃ b, b ≠ a ∧ (∃ k, bt i k = a) ∧ (∃ k, bt i k = b) ∧ (∃ k, bt 4 k = a) ∧ ∃ k, bt 4 k = b) := by decide
        rcases this a i r ha h2 with h | h
        exacts [adj_band s h, (adj_band s h).trans e4]
    cases b
    exacts [key 6 (Or.inl rfl), key 7 (Or.inr rfl)]

variable (D) in
/-- **The surface**, for a link whose directed edges are the boundary edges. -/
noncomputable def surface (L : PolygonalLink ℝ (Fin 3 → ℝ)) (h : L.dedges = {e | ∃ x, e = (D.pos (D.bd x).1, D.pos (D.bd x).2)}) :
    SeifertSurface L where
  V := V n m
  T := Tr n m
  pos := D.pos
  tri := D.tri
  tri_injective i := by
    rcases i with ⟨l, k⟩ | ⟨s, i⟩
    exacts [coneTri_injective l k, D.bandTri_injective s i]
  meets := meets
  coherent := coherent
  used v := by
    rcases v with l | ⟨l, k⟩ | ⟨s, _ | _⟩
    exacts [⟨Sum.inl (l, 0), 0, rfl⟩, ⟨Sum.inl (l, k), 1, rfl⟩, ⟨Sum.inr (s, 0), 1, rfl⟩, ⟨Sum.inr (s, 1), 2, rfl⟩]
  fan := fan
  boundary := by
    rw [h]
    ext e
    constructor
    · rintro ⟨x, rfl⟩
      obtain ⟨⟨i, k, h1⟩, h2⟩ := (bdry_iff (D := D) _).2 ⟨x, rfl⟩
      rw [h1] at h2
      exact ⟨i, k, by rw [h1], h2⟩
    · rintro ⟨i, k, rfl, h2⟩
      obtain ⟨x, hx⟩ := (bdry_iff (D := D) (D.tri i k, D.tri i (k + 1))).1 ⟨⟨i, k, rfl⟩, h2⟩
      exact ⟨x, by rw [hx]⟩

variable {L : PolygonalLink ℝ (Fin 3 → ℝ)} (h : L.dedges = {e | ∃ x, e = (D.pos (D.bd x).1, D.pos (D.bd x).2)})

lemma surface_card_bdry : (D.surface L h).bdry.card = n * (2 * m + 5) := by
  have e : (D.surface L h).bdry = (Finset.univ : Finset (Fin n × Fin (2 * m + 5))).image D.bd := by
    ext e
    rw [Finset.mem_image]
    have : (∃ x ∈ Finset.univ, D.bd x = e) ↔ D.Bdry e := by simp [bdry_iff]
    rw [this]
    simp only [SeifertSurface.bdry, SeifertSurface.dir, Finset.mem_filter, Finset.mem_image, Finset.mem_univ, true_and, Prod.exists,
      Bdry, not_exists]
    refine and_congr ⟨fun ⟨i, k, h⟩ => ⟨i, k, h.symm⟩, fun ⟨i, k, h⟩ => ⟨i, k, h.symm⟩⟩ Iff.rfl
  rw [e, Finset.card_image_of_injective _ bd_injective]
  simp

/-- **The Euler characteristic**: strands minus crossings. -/
theorem surface_euler : (D.surface L h).euler = n - m := by
  have h1 := (D.surface L h).two_mul_euler
  rw [surface_card_bdry] at h1
  have h2 : Fintype.card (D.surface L h).V = n + (n * (2 * m + 5) + m * 2) := by
    show Fintype.card (V n m) = _; simp [V]
  have h3 : Fintype.card (D.surface L h).T = n * (2 * m + 5) + m * 6 := by
    show Fintype.card (Tr n m) = _; simp [Tr]
  rw [h2, h3] at h1
  push_cast at h1
  linarith

/-- **Connected**, when the bands connect the levels. -/
theorem surface_connected (hn : 0 < n)
    (hD : ∀ l l' : Fin n, Relation.EqvGen (fun a b => ∃ s, a = D.lo s ∧ b = D.hi s) l l') : (D.surface L h).Connected := by
  refine ⟨⟨(Sum.inl (⟨0, hn⟩, 0) : Tr n m)⟩, ?_⟩
  set R : Tr n m → Tr n m → Prop := fun i j => ∃ k l, D.tri i k = D.tri j l with hR
  have sym : ∀ {i j}, Relation.ReflTransGen R i j → Relation.ReflTransGen R j i := fun h =>
    (@Relation.ReflTransGen.stdSymm _ R ⟨fun _ _ ⟨k, l, e⟩ => ⟨l, k, e.symm⟩⟩).symm _ _ h
  suffices H : ∀ i, Relation.ReflTransGen R i (Sum.inl (⟨0, hn⟩, 0)) from fun i j => (H i).trans (sym (H j))
  have c : ∀ (l : Fin n) (k k' : Fin (2 * m + 5)), Relation.ReflTransGen R (Sum.inl (l, k)) (Sum.inl (l, k')) := fun l k k' =>
    Relation.ReflTransGen.single ⟨0, 0, rfl⟩
  have b : ∀ s i, ∃ l, (l = D.lo s ∨ l = D.hi s) ∧ Relation.ReflTransGen R (Sum.inr (s, i)) (Sum.inl (l, col s 1)) := by
    intro s i
    fin_cases i
    exacts [⟨_, Or.inl rfl, Relation.ReflTransGen.single ⟨2, 1, rfl⟩⟩, ⟨_, Or.inl rfl, Relation.ReflTransGen.single ⟨0, 1, rfl⟩⟩,
      ⟨_, Or.inl rfl, Relation.ReflTransGen.single ⟨0, 1, rfl⟩⟩, ⟨_, Or.inr rfl, Relation.ReflTransGen.single ⟨2, 1, rfl⟩⟩,
      ⟨_, Or.inr rfl, Relation.ReflTransGen.single ⟨1, 1, rfl⟩⟩, ⟨_, Or.inr rfl, Relation.ReflTransGen.single ⟨1, 1, rfl⟩⟩]
  have lh : ∀ s, Relation.ReflTransGen R (Sum.inl (D.hi s, col s 1)) (Sum.inl (D.lo s, col s 1)) := fun s => by
    have r1 : R (Sum.inl (D.hi s, col s 1)) (Sum.inr (s, 4)) := ⟨1, 1, rfl⟩
    have r2 : R (Sum.inr (s, 4)) (Sum.inr (s, 1)) := ⟨0, 1, rfl⟩
    have r3 : R (Sum.inr (s, 1)) (Sum.inl (D.lo s, col s 1)) := ⟨0, 1, rfl⟩
    exact ((Relation.ReflTransGen.single r1).tail r2).tail r3
  have lev : ∀ (l l' : Fin n) (k k' : Fin (2 * m + 5)), Relation.ReflTransGen R (Sum.inl (l, k)) (Sum.inl (l', k')) := by
    intro l l'
    induction hD l l' with
    | rel a b h => obtain ⟨s, rfl, rfl⟩ := h; exact fun k k' => (c _ k (col s 1)).trans ((sym (lh s)).trans (c _ _ _))
    | refl a => exact c a
    | symm a b _ ih => exact fun k k' => sym (ih k' k)
    | trans a b d _ _ ih ih' => exact fun k k' => (ih k 0).trans (ih' 0 k')
  rintro (⟨l, k⟩ | ⟨s, i⟩)
  · exact lev l _ k _
  · obtain ⟨l, -, h⟩ := b s i
    exact h.trans (lev l _ _ _)

end Crossings

end QOU.MathlibExt.PL.Seifert
