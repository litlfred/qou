import QOU.Core.RowTable

/-!
# QOU.Core.RowRespects — the maps on a row of surfaces respect the edges

The maps on the triangles given by a row of crossings agree on the glued edges of every surface of the row: on
the edges of the surface after the first tetrahedron because of the face pairings (`RowTable.respects_chain`),
and on those of the later ones because each is a flip of the one before (`RowTable.exists_respects`).
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open Point

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {Y : Type*}
  {ℓ : ℕ → Bool} {P : ℕ} {u : ℕ → Fin 3 → Point (Fin 4) R 2 → Y}
  {W : ℕ → Fin 4 → Point (Fin 3) R 2 → Y}

/-- **The chain of four triangles between the first two crossings**, from four edges: the two bottom faces of
the first tetrahedron `S` are folded onto the triangles `D₂`, `D₃`, and `D₂` has an edge in common with `D₃`
and one with a top face of `S`. -/
theorem respects_chain_of (b : Bool) {S : Point (Fin 4) R 2 → Y} {D₂ D₃ : Point (Fin 3) R 2 → Y}
    {ν : Fin 4 → Point (Fin 3) R 2 → Y} (n0 : ν (slot b 0) = onFace S permT₁)
    (n1 : ν (slot b 1) = onFace S permT₀) (n2 : ν (slot b 2) = D₂) (n3 : ν (slot b 3) = D₃)
    (f2 : ∀ a, onFace S (cornerPerm b 2 * permB₂) a = D₂ (a.map (permFirst b)))
    (f3 : ∀ a, onFace S (cornerPerm b 2) a = D₃ (a.map (permFirst b)))
    (h23 : ∀ a : Point (Fin 3) R 2, a.coord 2 = 0 → D₂ a = D₃ a)
    (h12 : ∀ a : Point (Fin 3) R 2, a.coord (if b then 0 else 1) = 0 →
      onFace S permT₀ a = D₂ (a.map (Equiv.swap 0 1))) :
    Respects R Glue.chain ν := by
  have sw : ∀ a : Point (Fin 3) R 2, (a.map (Equiv.swap 0 1)).map (Equiv.swap 0 1) = a := fun a =>
    Point.ext (funext fun i => by fin_cases i <;> rfl)
  -- The third side of `D₂` is on the first tetrahedron.
  have h12' : ∀ a : Point (Fin 3) R 2, a.coord (if b then 1 else 0) = 0 →
      onFace S permT₀ a = D₂ (a.map (Equiv.swap 0 1)) := by
    intro a ha
    cases b
    · change a.coord 0 = 0 at ha
      refine Eq.trans (congrArg S ?_) ((f2 (a.map (finRotate 3))).trans (congrArg D₂ ?_))
      · exact Point.ext (funext fun i => by fin_cases i <;> first | rfl | exact ha | exact ha.symm)
      · exact Point.ext (funext fun i => by fin_cases i <;> rfl)
    · change a.coord 1 = 0 at ha
      refine Eq.trans (congrArg S ?_) ((f2 (a.map (finRotate 3)⁻¹)).trans (congrArg D₂ ?_))
      · exact Point.ext (funext fun i => by fin_cases i <;> first | rfl | exact ha | exact ha.symm)
      · exact Point.ext (funext fun i => by fin_cases i <;> rfl)
  have h21 : ∀ k : Fin 3, k ≠ 2 → ∀ a : Point (Fin 3) R 2, a.coord k = 0 →
      onFace S permT₀ a = D₂ (a.map (Equiv.swap 0 1)) := by
    intro k hk a ha
    rcases (by decide : ∀ (b : Bool) (k : Fin 3), k ≠ 2 → k = (if b then 0 else 1) ∨
      k = (if b then 1 else 0)) b k hk with rfl | rfl
    · exact h12 a ha
    · exact h12' a ha
  -- Two sides of the outer top face of the first tetrahedron.
  have h00 : ∀ a : Point (Fin 3) R 2, a.coord 0 = 0 →
      onFace S permT₁ a = onFace S permT₁ (a.map (Equiv.swap 0 1)) := by
    intro a ha
    cases b
    · have e1 : onFace S permT₁ a = onFace S (cornerPerm false 2 * permB₂) (a.map (Equiv.swap 1 2)) :=
        congrArg S (Point.ext (funext fun i => by fin_cases i <;> first | rfl | exact ha | exact ha.symm))
      have e2 : onFace S (cornerPerm false 2) (a.map (Equiv.swap 1 2)) =
          onFace S permT₁ (a.map (Equiv.swap 0 1)) :=
        congrArg S (Point.ext (funext fun i => by fin_cases i <;> first | rfl | exact ha | exact ha.symm))
      rw [e1, f2, h23 _ ha, ← f3, e2]
    · have e1 : onFace S permT₁ a = onFace S (cornerPerm true 2) (a.map (finRotate 3)) :=
        congrArg S (Point.ext (funext fun i => by fin_cases i <;> first | rfl | exact ha | exact ha.symm))
      have e2 : onFace S (cornerPerm true 2 * permB₂) (a.map (finRotate 3)) =
          onFace S permT₁ (a.map (Equiv.swap 0 1)) :=
        congrArg S (Point.ext (funext fun i => by fin_cases i <;> first | rfl | exact ha | exact ha.symm))
      rw [e1, f3, ← h23 _ ha, ← f2, e2]
  -- Two sides of `D₃`.
  have h33 : ∀ a : Point (Fin 3) R 2, a.coord 0 = 0 → D₃ a = D₃ (a.map (Equiv.swap 0 1)) := by
    intro a ha
    cases b
    · have e0 : ∀ c : Point (Fin 3) R 2, (c.map (Equiv.swap 0 2)).map (permFirst false) = c := fun c =>
        Point.ext (funext fun i => by fin_cases i <;> rfl)
      have e1 : onFace S (cornerPerm false 2) (a.map (Equiv.swap 0 2)) =
          onFace S (cornerPerm false 2 * permB₂) (a.map (Equiv.swap 0 2)) :=
        congrArg S (Point.ext (funext fun i => by fin_cases i <;> first | rfl | exact ha | exact ha.symm))
      have e2 : onFace S permT₀ (a.map (Equiv.swap 0 1)) =
          onFace S (cornerPerm false 2) (a.map (finRotate 3)) :=
        congrArg S (Point.ext (funext fun i => by fin_cases i <;> first | rfl | exact ha | exact ha.symm))
      have e3 : (a.map (finRotate 3)).map (permFirst false) = a.map (Equiv.swap 0 1) :=
        Point.ext (funext fun i => by fin_cases i <;> rfl)
      have h := h12 (a.map (Equiv.swap 0 1)) ha
      rw [sw] at h
      rw [← e0 a, ← f3, e1, f2, e0, ← h, e2, f3, e3]
    · have e0 : ∀ c : Point (Fin 3) R 2, (c.map (Equiv.swap 1 2)).map (permFirst true) = c := fun c =>
        Point.ext (funext fun i => by fin_cases i <;> rfl)
      have e1 : onFace S (cornerPerm true 2) (a.map (Equiv.swap 1 2)) = onFace S permT₀ a :=
        congrArg S (Point.ext (funext fun i => by fin_cases i <;> first | rfl | exact ha | exact ha.symm))
      have e2 : onFace S (cornerPerm true 2 * permB₂) ((a.map (Equiv.swap 0 1)).map (Equiv.swap 1 2)) =
          onFace S (cornerPerm true 2) ((a.map (Equiv.swap 0 1)).map (Equiv.swap 1 2)) :=
        congrArg S (Point.ext (funext fun i => by fin_cases i <;> first | rfl | exact ha | exact ha.symm))
      have h := h12 a ha
      rw [← e0 (a.map (Equiv.swap 0 1)), ← f2, e2, f3, e0] at h
      rw [← h, ← e1, f3, e0]
  -- The two sides of a triangle that are glued to each other.
  have two : ∀ V : Point (Fin 3) R 2 → Y, (∀ a, a.coord 0 = 0 → V a = V (a.map (Equiv.swap 0 1))) →
      ∀ k : Fin 3, k ≠ 2 → ∀ a, a.coord k = 0 → V a = V (a.map (Equiv.swap 0 1)) := by
    intro V hV k hk a ha
    rcases (by decide : ∀ k : Fin 3, k ≠ 2 → k = 0 ∨ k = 1) k hk with rfl | rfl
    · exact hV a ha
    · have := hV (a.map (Equiv.swap 0 1)) ha
      rw [sw] at this
      exact this.symm
  have h01 : ∀ a : Point (Fin 3) R 2, a.coord 2 = 0 → onFace S permT₁ a = onFace S permT₀ a := fun a ha =>
    congrArg S (FlipMaps.diag_eq a ha).2
  -- All twelve sides, counted from the end `b`.
  have key : ∀ (s : Fin 4) (k : Fin 3) (a : Point (Fin 3) R 2), a.coord k = 0 →
      ν (slot b s) a = ν (slot b (Glue.chainFun s k).1) (a.map (Glue.chainFun s k).2) := by
    intro s k a ha
    have one : a.map 1 = a := rfl
    by_cases hk : k = 2
    · subst hk
      change ν (slot b s) a = ν (slot b (![1, 0, 3, 2] s)) a
      fin_cases s
      · change ν (slot b 0) a = ν (slot b 1) a
        rw [n0, n1]; exact h01 a ha
      · change ν (slot b 1) a = ν (slot b 0) a
        rw [n0, n1]; exact (h01 a ha).symm
      · change ν (slot b 2) a = ν (slot b 3) a
        rw [n2, n3]; exact h23 a ha
      · change ν (slot b 3) a = ν (slot b 2) a
        rw [n2, n3]; exact (h23 a ha).symm
    · have e : Glue.chainFun s k = (![0, 2, 1, 3] s, Equiv.swap 0 1) := if_neg hk
      rw [e]
      fin_cases s
      · change ν (slot b 0) a = ν (slot b 0) _
        rw [n0]; exact two _ h00 k hk a ha
      · change ν (slot b 1) a = ν (slot b 2) _
        rw [n1, n2]; exact h21 k hk a ha
      · change ν (slot b 2) a = ν (slot b 1) _
        rw [n1, n2]
        have h3 := h21 (Equiv.swap 0 1 k) ((by decide : ∀ k : Fin 3, k ≠ 2 → Equiv.swap 0 1 k ≠ 2) k hk)
          (a.map (Equiv.swap 0 1)) ((map_coord _ _ _).trans ha)
        rw [sw] at h3
        exact h3.symm
      · change ν (slot b 3) a = ν (slot b 3) _
        rw [n3]; exact two _ h33 k hk a ha
  intro s k s' σ e a ha
  have e : Glue.chainFun s k = (s', σ) := e
  have h := key (slot b s) k a ha
  obtain ⟨h1, h2, h3⟩ := (by decide : ∀ b s k, slot b (slot b s) = s ∧
    slot b (Glue.chainFun (slot b s) k).1 = (Glue.chainFun s k).1 ∧
      (Glue.chainFun (slot b s) k).2 = (Glue.chainFun s k).2) b s k
  rwa [h1, h2, h3, e] at h

/-- The maps respect the edges of the surface between the first two crossings. -/
theorem RowTable.respects_chain (T : RowTable ℓ P u) (D : RowStart ℓ P u W)
    (hmix : ∃ t, 1 < t ∧ t ≤ P ∧ ℓ t ≠ ℓ 1)
    (hT : ∀ k, 2 ≤ k → k ≤ 3 * (P - 1) →
      TopMaps (Glue.rowF ℓ k) (Glue.rowG ℓ k) (rowU ℓ u k) (rowNu ℓ W k) (W (k + 1))) :
    Respects R Glue.chain (rowNu ℓ W 3) := by
  obtain ⟨t₀, ht1, htP, ht⟩ := hmix
  -- The first letter that is different.
  obtain ⟨t, t1, tP, tne, tmin⟩ : ∃ t, 1 < t ∧ t ≤ P ∧ ℓ t ≠ ℓ 1 ∧ ∀ m, 1 < m → m < t → ℓ m = ℓ 1 := by
    induction t₀ using Nat.strong_induction_on with
    | _ t₀ ih =>
      by_cases h : ∃ m, 1 < m ∧ m < t₀ ∧ ℓ m ≠ ℓ 1
      · obtain ⟨m, a, b, c⟩ := h
        exact ih m b a (by omega) c
      · exact ⟨t₀, ht1, htP, ht, fun m a b => by_contra fun c => h ⟨m, a, b, c⟩⟩
  obtain ⟨n0, n1, -⟩ := row_names hT (m := 1) le_rfl (by omega)
  have d3 := D.outer t t1 tP tne tmin
  refine respects_chain_of (ℓ 1) (S := u 1 2) n0 n1 rfl rfl ?_ ?_ ?_ ?_
  · intro a
    by_cases hl : ℓ 2 = ℓ 1
    · exact (T.first_inner_I hl a).trans (congrFun (D.inner_I hl) _).symm
    · exact (T.first_inner_N hl a).trans (congrFun (D.inner_N hl) _).symm
  · exact fun a => (T.first_outer t t1 tP tne tmin a).trans (congrFun d3 _).symm
  · intro a ha
    -- The edge runs through the inner tetrahedra until the letter changes.
    have dg : ∀ v : Point (Fin 4) R 2 → Y, onFace v permT₁ a = onFace v permT₀ a := fun v =>
      congrArg v (FlipMaps.diag_eq a ha).2
    have run : ∀ i, 2 ≤ i → i ≤ t → rowNu ℓ W (3 * 1) (slot (ℓ 1) 2) a =
        if ℓ i = ℓ 1 then onFace (u i 1) permT₁ a else onFace (u i 0) permT₁ a := by
      intro i hi
      induction i, hi using Nat.le_induction with
      | base =>
        intro _
        by_cases hl : ℓ 2 = ℓ 1
        · rw [if_pos hl, D.inner_I hl]
        · rw [if_neg hl, D.inner_N hl]
      | succ i hi ih =>
        intro hit
        have hli := tmin i (by omega) (by omega)
        rw [ih (by omega), if_pos hli, dg]
        by_cases hl : ℓ (i + 1) = ℓ 1
        · have : i + 1 ≠ t := fun e => tne (e ▸ hl)
          rw [if_pos hl]
          exact congrFun (T.middle_II i (by omega) (by omega) (hl.trans hli.symm)) a
        · rw [if_neg hl]
          exact congrFun (T.middle_IN i (by omega) (by omega) (fun e => hl (e.trans hli))) a
    have := run t t1 le_rfl
    rw [if_neg tne] at this
    exact this.trans ((dg _).trans (congrFun d3 a).symm)
  · intro a ha
    by_cases hl : ℓ 2 = ℓ 1
    · have hP : 2 < P := by
        rcases (by omega : t = 2 ∨ 2 < t) with rfl | h'
        · exact absurd hl tne
        · omega
      refine (congrFun (T.middle_SN 1 le_rfl (by omega) hl) a).trans
        (Eq.trans ?_ (congrFun (D.inner_I hl) _).symm)
      refine ((T.inside 2 (by omega) hP).1 _ ?_).trans (congrArg (u 2 1) ?_)
      · rw [hl]
        revert ha
        generalize ℓ 1 = b
        intro ha
        cases b <;> exact ha
      · exact Point.ext (funext fun i => by fin_cases i <;> rfl)
    · refine Eq.trans ?_ (congrFun (D.inner_N hl) _).symm
      rcases (by omega : P = 2 ∨ 2 < P) with rfl | hP
      · have := T.last_inner_S 1 rfl hl
        have hb : ℓ 2 = !ℓ 1 := Bool.eq_not.2 hl
        rw [hb] at this
        revert ha this
        generalize ℓ 1 = b
        intro ha this
        cases b
        · change a.coord 1 = 0 at ha
          refine Eq.trans (congrArg _ ?_) ((this (a.map (finRotate 3)⁻¹)).symm.trans (congrArg (u 2 0) ?_))
          · exact Point.ext (funext fun i => by fin_cases i <;> rfl)
          · exact Point.ext (funext fun i => by fin_cases i <;> first | rfl | exact ha | exact ha.symm)
        · change a.coord 0 = 0 at ha
          refine Eq.trans (congrArg _ ?_) ((this (a.map (Equiv.swap 1 2))).symm.trans (congrArg (u 2 0) ?_))
          · exact Point.ext (funext fun i => by fin_cases i <;> rfl)
          · exact Point.ext (funext fun i => by fin_cases i <;> first | rfl | exact ha | exact ha.symm)
      · refine (congrFun (T.middle_SI 1 le_rfl hP hl) a).trans ?_
        refine Eq.trans (congrArg (u 2 1) ?_) ((T.inside 2 (by omega) hP).1 _ ?_).symm
        · exact Point.ext (funext fun i => by fin_cases i <;> rfl)
        · have hb : ℓ 2 = !ℓ 1 := Bool.eq_not.2 hl
          rw [hb]
          revert ha
          generalize ℓ 1 = b
          intro ha
          cases b <;> exact ha

/-- **Maps with the face pairings of a row of crossings**, as maps on the row of surfaces. They respect the edges
of every surface after the first tetrahedron. -/
theorem RowTable.exists_respects (T : RowTable ℓ P u) (hmix : ∃ t, 1 < t ∧ t ≤ P ∧ ℓ t ≠ ℓ 1) :
    ∃ W : ℕ → Fin 4 → Point (Fin 3) R 2 → Y,
      (∀ k, 2 ≤ k → k ≤ 3 * (P - 1) →
        FlipMaps (Glue.rowF ℓ k) (Glue.rowG ℓ k) (rowU ℓ u k) (rowNu ℓ W k) (W (k + 1))) ∧
      (∀ s a, W 2 s a = W 2 (foldφ₀ (ℓ 1) s) (a.map (foldτ₀ (ℓ 1) s))) ∧
      (∀ s a, W (3 * (P - 1) + 1) s a =
        W (3 * (P - 1) + 1) (foldφ₁ (ℓ P) s) (a.map (foldτ₁ (ℓ P) s))) ∧
      ∀ k, 3 ≤ k → k ≤ 3 * (P - 1) + 1 → Respects R (Glue.rowE ℓ k) (W k) := by
  obtain ⟨W, F, h0, h1⟩ := T.exists_maps hmix
  have hP : 2 ≤ P := by obtain ⟨t, a, b, -⟩ := hmix; omega
  have hT : ∀ k, 2 ≤ k → k ≤ 3 * (P - 1) →
      TopMaps (Glue.rowF ℓ k) (Glue.rowG ℓ k) (rowU ℓ u k) (rowNu ℓ W k) (W (k + 1)) := fun k a b =>
    ⟨(F k a b).top_f, (F k a b).top_g, (F k a b).other⟩
  have D := ((rowTable_iff hmix hT (F 2 le_rfl (by omega))).2
    ⟨fun k a b => F k (by omega) b, h0, h1⟩).2
  refine ⟨W, F, h0, h1, fun k hk => ?_⟩
  induction k, hk using Nat.le_induction with
  | base =>
    intro _
    refine (respects_relab (Glue.rowρ ℓ 3)).1 ?_
    have e : (Glue.rowE ℓ 3).relab (Glue.rowρ ℓ 3) = Glue.chain := (Glue.chain_block (ℓ 1)).2.2.2
    rw [e]
    exact T.respects_chain D hmix hT
  | succ k hk ih =>
    intro hkP
    obtain ⟨hne, -, hE⟩ := Glue.row_flip ℓ k
    rw [hE]
    exact (F k (by omega) (by omega)).up hne ((respects_relab (Glue.rowρ ℓ k)).2 (ih (by omega)))

end QOU.Core.SimplexGluing
