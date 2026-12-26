import QOU.Core.RowFlips

/-!
# QOU.Core.RowTable — the face pairings of a row of crossings, and the foldings of its two ends

`RowTable ℓ P u` says that maps `u i 0`, `u i 1`, `u i 2` of the north, the inner and the south tetrahedron of
the crossings `1, …, P` agree on glued faces, where the faces are glued as in the table of a 2-bridge word with
the letters `ℓ`.

* `rowTable_iff`: such maps are the same as maps on the row of surfaces of `Glue.row_flip`, in which the first
  and the last surface are folded by `foldφ₀`, `foldτ₀` and `foldφ₁`, `foldτ₁`.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open Point

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {Y : Type*}

/-- How the bottom faces of the first tetrahedron are glued. -/
def permFirst (b : Bool) : Equiv.Perm (Fin 3) := if b then Equiv.swap 1 2 else Equiv.swap 0 2

/-- How the top faces of the last tetrahedron are glued. -/
def permLast (b : Bool) : Equiv.Perm (Fin 3) := if b then finRotate 3 else Equiv.swap 1 2

/-- **The face pairings of a row of crossings.** -/
structure RowTable (ℓ : ℕ → Bool) (P : ℕ) (u : ℕ → Fin 3 → Point (Fin 4) R 2 → Y) : Prop where
  inside : ∀ i, 1 < i → i < P → Inside (ℓ i) (u i 0) (u i 1) (u i 2)
  middle_SN : ∀ i, 1 ≤ i → i + 1 ≤ P → ℓ (i + 1) = ℓ i → onFace (u i 2) permT₀ = onFace (u (i + 1) 0) permT₁
  middle_SI : ∀ i, 1 ≤ i → i + 1 < P → ℓ (i + 1) ≠ ℓ i → onFace (u i 2) permT₀ = onFace (u (i + 1) 1) permT₁
  middle_II : ∀ i, 1 < i → i + 1 < P → ℓ (i + 1) = ℓ i → onFace (u i 1) permT₀ = onFace (u (i + 1) 1) permT₁
  middle_IN : ∀ i, 1 < i → i + 1 ≤ P → ℓ (i + 1) ≠ ℓ i → onFace (u i 1) permT₀ = onFace (u (i + 1) 0) permT₁
  outer : ∀ i j, 1 ≤ i → i < j → j ≤ P → ℓ j = ℓ i → (∀ m, i < m → m < j → ℓ m ≠ ℓ i) →
    onFace (u i 2) permT₁ = onFace (u j 0) permT₀
  first_inner_I : ℓ 2 = ℓ 1 → ∀ a, onFace (u 1 2) (cornerPerm (ℓ 1) 2 * permB₂) a =
    onFace (u 2 1) permT₁ (a.map (permFirst (ℓ 1)))
  first_inner_N : ℓ 2 ≠ ℓ 1 → ∀ a, onFace (u 1 2) (cornerPerm (ℓ 1) 2 * permB₂) a =
    onFace (u 2 0) permT₁ (a.map (permFirst (ℓ 1)))
  first_outer : ∀ t, 1 < t → t ≤ P → ℓ t ≠ ℓ 1 → (∀ m, 1 < m → m < t → ℓ m = ℓ 1) →
    ∀ a, onFace (u 1 2) (cornerPerm (ℓ 1) 2) a = onFace (u t 0) permT₀ (a.map (permFirst (ℓ 1)))
  last_inner_I : ∀ i, i + 1 = P → ℓ P = ℓ i →
    ∀ a, onFace (u P 0) (permT₀ * if ℓ P then permT₀ else permT₁) a =
      onFace (u i 1) permT₀ (a.map (permLast (ℓ P)))
  last_inner_S : ∀ i, i + 1 = P → ℓ P ≠ ℓ i →
    ∀ a, onFace (u P 0) (permT₀ * if ℓ P then permT₀ else permT₁) a =
      onFace (u i 2) permT₀ (a.map (permLast (ℓ P)))
  last_outer : ∀ t, 1 ≤ t → t < P → ℓ t ≠ ℓ P → (∀ m, t < m → m < P → ℓ m = ℓ P) →
    ∀ a, onFace (u P 0) (permT₀ * if ℓ P then permT₁ else permT₀) a =
      onFace (u t 2) permT₁ (a.map (permLast (ℓ P)))

/-- The folding of the first surface. -/
def foldφ₀ (b : Bool) : Fin 4 → Fin 4 := if b then ![3, 2, 1, 0] else ![2, 3, 0, 1]

@[inherit_doc foldφ₀]
def foldτ₀ (b : Bool) : Fin 4 → Equiv.Perm (Fin 3) :=
  if b then ![finRotate 3, 1, 1, (finRotate 3)⁻¹] else ![1, Equiv.swap 0 2, 1, Equiv.swap 0 2]

/-- The folding of the last surface. -/
def foldφ₁ (b : Bool) : Fin 4 → Fin 4 := if b then ![3, 2, 1, 0] else ![2, 3, 0, 1]

@[inherit_doc foldφ₁]
def foldτ₁ (b : Bool) : Fin 4 → Equiv.Perm (Fin 3) :=
  if b then ![(finRotate 3)⁻¹, (finRotate 3)⁻¹, finRotate 3, finRotate 3] else fun _ => Equiv.swap 1 2

variable {ℓ : ℕ → Bool} {P : ℕ} {u : ℕ → Fin 3 → Point (Fin 4) R 2 → Y}
  {W : ℕ → Fin 4 → Point (Fin 3) R 2 → Y}

omit [IsStrictOrderedRing R] in
/-- A folding is given by its two pairs. -/
theorem fold_iff {φ : Fin 4 → Fin 4} {τ : Fin 4 → Equiv.Perm (Fin 3)} (h : ∀ s, φ (φ s) = s ∧ τ (φ s) = (τ s)⁻¹)
    (V : Fin 4 → Point (Fin 3) R 2 → Y) (s s' : Fin 4) (hs : ∀ t, t = s ∨ t = s' ∨ t = φ s ∨ t = φ s') :
    (∀ t a, V t a = V (φ t) (a.map (τ t))) ↔
      (∀ a, V s a = V (φ s) (a.map (τ s))) ∧ ∀ a, V s' a = V (φ s') (a.map (τ s')) := by
  have back : ∀ s, (∀ a, V s a = V (φ s) (a.map (τ s))) →
      ∀ a, V (φ s) a = V (φ (φ s)) (a.map (τ (φ s))) := by
    intro s e a
    rw [(h s).1, (h s).2, e]
    exact congrArg _ (Point.ext (funext fun i => congrArg a.coord ((τ s).apply_symm_apply i).symm))
  refine ⟨fun e => ⟨e s, e s'⟩, fun e t => ?_⟩
  rcases hs t with rfl | rfl | rfl | rfl
  · exact e.1
  · exact e.2
  · exact back _ e.1
  · exact back _ e.2

omit [IsStrictOrderedRing R] in
/-- Renaming the vertices of a triangle changes nothing. -/
theorem forall_map_iff {v w : Point (Fin 3) R 2 → Y} (σ : Equiv.Perm (Fin 3)) :
    (∀ a : Point (Fin 3) R 2, v (a.map σ) = w (a.map σ)) ↔ ∀ a, v a = w a := by
  refine ⟨fun h a => ?_, fun h a => h _⟩
  have e : (a.map σ⁻¹).map σ = a :=
    Point.ext (funext fun i => congrArg a.coord (σ.apply_symm_apply i))
  rw [← e]; exact h _

/-- **The folding of the first surface.** -/
theorem fold_first (b : Bool) {uS : Point (Fin 4) R 2 → Y} {V V' : Fin 4 → Point (Fin 3) R 2 → Y}
    (h : FlipMaps (Glue.blockF b 2) (Glue.blockG b 2) (fun p => uS (p.map (cornerPerm b 2)))
      (fun s a => V s (a.map (Glue.blockρ b 1 s))) V') :
    (∀ s a, V s a = V (foldφ₀ b s) (a.map (foldτ₀ b s))) ↔
      (∀ a, onFace uS (cornerPerm b 2 * permB₂) a =
        V' (slot b 2) ((a.map (permFirst b)).map (Glue.blockρ b 2 (slot b 2)))) ∧
      ∀ a, onFace uS (cornerPerm b 2) a =
        V' (slot b 3) ((a.map (permFirst b)).map (Glue.blockρ b 2 (slot b 3))) := by
  rw [fold_iff ((by decide : ∀ b s, foldφ₀ b (foldφ₀ b s) = s ∧ foldτ₀ b (foldφ₀ b s) = (foldτ₀ b s)⁻¹) b) V
    (Glue.blockG b 2) (Glue.blockF b 2) ((by decide : ∀ b t, t = Glue.blockG b 2 ∨ t = Glue.blockF b 2 ∨
      t = foldφ₀ b (Glue.blockG b 2) ∨ t = foldφ₀ b (Glue.blockF b 2)) b),
    ← forall_map_iff (Glue.blockρ b 1 (Glue.blockG b 2)),
    ← forall_map_iff (v := V (Glue.blockF b 2)) (Glue.blockρ b 1 (Glue.blockF b 2))]
  refine and_congr (forall_congr' fun a => iff_of_eq ?_) (forall_congr' fun a => iff_of_eq ?_)
  · refine congrArg₂ Eq (h.bot_g a) ?_
    rw [h.other _ _ ((by decide : ∀ b, slot b 2 ≠ Glue.blockF b 2) b)
      ((by decide : ∀ b, slot b 2 ≠ Glue.blockG b 2) b)]
    cases b <;> exact congrArg (V _) (Point.ext (funext fun i => by fin_cases i <;> rfl))
  · refine congrArg₂ Eq (h.bot_f a) ?_
    rw [h.other _ _ ((by decide : ∀ b, slot b 3 ≠ Glue.blockF b 2) b)
      ((by decide : ∀ b, slot b 3 ≠ Glue.blockG b 2) b)]
    cases b <;> exact congrArg (V _) (Point.ext (funext fun i => by fin_cases i <;> rfl))

/-- **The folding of the last surface.** -/
theorem fold_last (b : Bool) {uN : Point (Fin 4) R 2 → Y} {V V' : Fin 4 → Point (Fin 3) R 2 → Y}
    (h : TopMaps (Glue.blockF b 0) (Glue.blockG b 0) (fun p => uN (p.map (cornerPerm b 0))) V V') :
    (∀ s a, V' s a = V' (foldφ₁ b s) (a.map (foldτ₁ b s))) ↔
      (∀ a, onFace uN (permT₀ * if b then permT₀ else permT₁) a = V (slot b 2) (a.map (permLast b))) ∧
      ∀ a, onFace uN (permT₀ * if b then permT₁ else permT₀) a = V (slot b 3) (a.map (permLast b)) := by
  have o : ∀ s a, s = slot b 2 ∨ s = slot b 3 → V' s a = V s a := fun s a hs =>
    h.other s a (by revert hs; cases b <;> revert s <;> decide) (by revert hs; cases b <;> revert s <;> decide)
  cases b
  · rw [fold_iff (by decide) V' 0 1 (by decide)]
    exact and_congr (forall_congr' fun a => iff_of_eq (congrArg₂ Eq (h.top_f a) (o _ _ (.inl rfl))))
      (forall_congr' fun a => iff_of_eq (congrArg₂ Eq (h.top_g a) (o _ _ (.inr rfl))))
  · rw [fold_iff (by decide) V' 2 3 (by decide)]
    exact and_congr (forall_congr' fun a => iff_of_eq (congrArg₂ Eq (h.top_g a) (o _ _ (.inl rfl))))
      (forall_congr' fun a => iff_of_eq (congrArg₂ Eq (h.top_f a) (o _ _ (.inr rfl))))

/-- The two triangles of the first surface that are not on the first tetrahedron are faces of later ones. -/
structure RowStart (ℓ : ℕ → Bool) (P : ℕ) (u : ℕ → Fin 3 → Point (Fin 4) R 2 → Y)
    (W : ℕ → Fin 4 → Point (Fin 3) R 2 → Y) : Prop where
  inner_I : ℓ 2 = ℓ 1 → rowNu ℓ W (3 * 1) (slot (ℓ 1) 2) = onFace (u 2 1) permT₁
  inner_N : ℓ 2 ≠ ℓ 1 → rowNu ℓ W (3 * 1) (slot (ℓ 1) 2) = onFace (u 2 0) permT₁
  outer : ∀ t, 1 < t → t ≤ P → ℓ t ≠ ℓ 1 → (∀ m, 1 < m → m < t → ℓ m = ℓ 1) →
    rowNu ℓ W (3 * 1) (slot (ℓ 1) 3) = onFace (u t 0) permT₀

/-- **The face pairings of a row of crossings are those of the row of surfaces with its ends folded.** -/
theorem rowTable_iff (hmix : ∃ t, 1 < t ∧ t ≤ P ∧ ℓ t ≠ ℓ 1)
    (hT : ∀ k, 2 ≤ k → k ≤ 3 * (P - 1) →
      TopMaps (Glue.rowF ℓ k) (Glue.rowG ℓ k) (rowU ℓ u k) (rowNu ℓ W k) (W (k + 1)))
    (h2 : FlipMaps (Glue.rowF ℓ 2) (Glue.rowG ℓ 2) (rowU ℓ u 2) (rowNu ℓ W 2) (W 3)) :
    (RowTable ℓ P u ∧ RowStart ℓ P u W) ↔
      (∀ k, 3 ≤ k → k ≤ 3 * (P - 1) →
        FlipMaps (Glue.rowF ℓ k) (Glue.rowG ℓ k) (rowU ℓ u k) (rowNu ℓ W k) (W (k + 1))) ∧
      (∀ s a, W 2 s a = W 2 (foldφ₀ (ℓ 1) s) (a.map (foldτ₀ (ℓ 1) s))) ∧
      ∀ s a, W (3 * (P - 1) + 1) s a =
        W (3 * (P - 1) + 1) (foldφ₁ (ℓ P) s) (a.map (foldτ₁ (ℓ P) s)) := by
  obtain ⟨t₀, ht1, htP, ht⟩ := hmix
  have hP : 2 ≤ P := by omega
  have not3 : ∀ {a b c : Bool}, a ≠ b → c ≠ b → a = c := by decide
  -- The first letter that is different.
  obtain ⟨t, t1, tP, tne, tmin⟩ : ∃ t, 1 < t ∧ t ≤ P ∧ ℓ t ≠ ℓ 1 ∧ ∀ m, 1 < m → m < t → ℓ m = ℓ 1 := by
    induction t₀ using Nat.strong_induction_on with
    | _ t₀ ih =>
      by_cases h : ∃ m, 1 < m ∧ m < t₀ ∧ ℓ m ≠ ℓ 1
      · obtain ⟨m, a, b, c⟩ := h
        exact ih m b a (by omega) c
      · exact ⟨t₀, ht1, htP, ht, fun m a b => by_contra fun c => h ⟨m, a, b, c⟩⟩
  have mixed2 : ℓ 2 = ℓ 1 → 2 < P := fun h => by
    rcases (by omega : t = 2 ∨ 2 < t) with rfl | h'
    · exact absurd h tne
    · omega
  rw [row_need hT hP]
  -- The two foldings.
  have f0 : (∀ s a, W 2 s a = W 2 (foldφ₀ (ℓ 1) s) (a.map (foldτ₀ (ℓ 1) s))) ↔
      (∀ a, onFace (u 1 2) (cornerPerm (ℓ 1) 2 * permB₂) a =
        rowNu ℓ W (3 * 1) (slot (ℓ 1) 2) (a.map (permFirst (ℓ 1)))) ∧
      ∀ a, onFace (u 1 2) (cornerPerm (ℓ 1) 2) a =
        rowNu ℓ W (3 * 1) (slot (ℓ 1) 3) (a.map (permFirst (ℓ 1))) := by
    exact fold_first (ℓ 1) (uS := u 1 2) (V := W 2) (V' := W 3) h2
  have f1 : (∀ s a, W (3 * (P - 1) + 1) s a =
        W (3 * (P - 1) + 1) (foldφ₁ (ℓ P) s) (a.map (foldτ₁ (ℓ P) s))) ↔
      (∀ a, onFace (u P 0) (permT₀ * if ℓ P then permT₀ else permT₁) a =
        rowNu ℓ W (3 * (P - 1)) (slot (ℓ P) 2) (a.map (permLast (ℓ P)))) ∧
      ∀ a, onFace (u P 0) (permT₀ * if ℓ P then permT₁ else permT₀) a =
        rowNu ℓ W (3 * (P - 1)) (slot (ℓ P) 3) (a.map (permLast (ℓ P))) := by
    have t := hT (3 * (P - 1) + (0 : Fin 3).val) (by omega) le_rfl
    obtain ⟨e1, e2, e3, -, -, -⟩ := row_data (ℓ := ℓ) (u := u) (P - 1) 0
    rw [e1, e2, e3, show P - 1 + 1 = P by omega] at t
    exact fold_last (ℓ P) t
  rw [f0, f1]
  -- The triangles before the last crossing.
  have l3 : ∃ t, 1 ≤ t ∧ t < P ∧ ℓ t ≠ ℓ P ∧ (∀ m, t < m → m < P → ℓ m = ℓ P) ∧
      rowNu ℓ W (3 * (P - 1)) (slot (ℓ P) 3) = onFace (u t 2) permT₁ := by
    rcases row_end hT (m := P - 1) (by omega) (by omega) (!ℓ P) with ⟨j, a, b, c, d, e⟩ | ⟨a, -⟩
    · refine ⟨j, a, by omega, by rw [c]; cases ℓ P <;> decide, fun m h h' => ?_, ?_⟩
      · exact not3 (d m h (by omega)) (by cases ℓ P <;> decide)
      · rw [← e, slot_not (b := ℓ P) (b' := !ℓ P) (by cases ℓ P <;> decide)]; rfl
    · have h1 : ∀ j, 1 ≤ j → j < P → ℓ j = ℓ P := fun j h h' =>
        not3 (a j h (by omega)) (by cases ℓ P <;> decide)
      rcases tP.eq_or_lt with rfl | h
      · exact absurd (h1 1 le_rfl t1).symm tne
      · exact absurd ((h1 t t1.le h).trans (h1 1 le_rfl (by omega)).symm) tne
  constructor
  · rintro ⟨T, D⟩
    refine ⟨fun m hm hmP => ?_, ⟨?_, ?_⟩, ?_, ?_⟩
    · obtain ⟨n0, n1, n2⟩ := row_names hT hm hmP
      have hin : m + 1 < P → Inside (ℓ (m + 1)) (u (m + 1) 0) (u (m + 1) 1) (u (m + 1) 2) :=
        T.inside (m + 1) (by omega)
      by_cases hl : ℓ (m + 1) = ℓ m
      · rw [hl] at hin ⊢
        refine ⟨n0.trans (T.outer m (m + 1) hm (by omega) hmP hl fun i a b => by omega),
          n1.trans (T.middle_SN m hm hmP hl), fun hm' => ⟨?_, hin hm'⟩⟩
        rcases (by omega : m = 1 ∨ 2 ≤ m) with rfl | hm2
        · exact D.inner_I hl
        · exact (n2 hm2).1.trans (T.middle_II m hm2 hm' hl)
      · refine ⟨?_, ?_, fun hm' => ⟨?_, hin hm'⟩⟩
        · rcases row_end hT hm hmP (ℓ (m + 1)) with ⟨j, a, b, c, d, e⟩ | ⟨a, e⟩
          · exact e.trans (T.outer j (m + 1) a (by omega) hmP c.symm fun i h h' => c ▸ d i h (by omega))
          · exact e.trans (D.outer (m + 1) (by omega) hmP (a 1 le_rfl hm).symm fun i h h' =>
              not3 (a i h.le (by omega)) (a 1 le_rfl hm))
        · rw [slot_not hl]
          rcases (by omega : m = 1 ∨ 2 ≤ m) with rfl | hm2
          · exact D.inner_N hl
          · exact (n2 hm2).1.trans (T.middle_IN m hm2 hmP hl)
        · rw [slot_not hl]
          exact n1.trans (T.middle_SI m hm hm' hl)
    · by_cases hl : ℓ 2 = ℓ 1
      · rw [D.inner_I hl]; exact T.first_inner_I hl
      · rw [D.inner_N hl]; exact T.first_inner_N hl
    · rw [D.outer t t1 tP tne tmin]; exact T.first_outer t t1 tP tne tmin
    · obtain ⟨-, n1, n2⟩ := row_names hT (m := P - 1) (by omega) (by omega)
      by_cases hl : ℓ P = ℓ (P - 1)
      · have h3 : 2 ≤ P - 1 := by
          by_contra hc
          obtain rfl : P = 2 := by omega
          exact absurd (mixed2 hl) (lt_irrefl _)
        have := T.last_inner_I (P - 1) (by omega) hl
        rw [← (n2 h3).1, ← hl] at this
        exact this
      · have := T.last_inner_S (P - 1) (by omega) hl
        rw [← n1] at this
        rw [slot_not hl]
        exact this
    · obtain ⟨j, a, b, c, d, e⟩ := l3
      rw [e]; exact T.last_outer j a b c d
  · rintro ⟨N, ⟨o1, o2⟩, o3, o4⟩
    -- The triangle at the end that is there from the start.
    have start : ∀ i j, 1 ≤ i → i < j → j ≤ P → ℓ j = ℓ i → (∀ m, i < m → m < j → ℓ m ≠ ℓ i) →
        onFace (u i 2) permT₁ = onFace (u j 0) permT₀ := by
      intro i j hi hij hj hl hb
      obtain ⟨m, rfl⟩ : ∃ m, j = m + 1 := ⟨j - 1, by omega⟩
      have hN := (N m (by omega) (by omega)).1
      rcases row_end hT (m := m) (by omega) (by omega) (ℓ (m + 1)) with ⟨j, a, b, c, d, e⟩ | ⟨a, -⟩
      · obtain rfl : i = j := by
          rcases lt_trichotomy i j with h | h | h
          · exact absurd (c.trans hl) (hb j h (by omega))
          · exact h
          · exact absurd hl.symm (d i h (by omega))
        exact e.symm.trans hN
      · exact absurd hl.symm (a i hi (by omega))
    have D : RowStart ℓ P u W := by
      refine ⟨fun hl => ?_, fun hl => ?_, fun t h1 h3 h4 h5 => ?_⟩
      · have := ((N 1 le_rfl (by omega)).2.2 (mixed2 hl)).1
        rwa [show ℓ (1 + 1) = ℓ 1 from hl] at this
      · have := (N 1 le_rfl (by omega)).2.1
        rwa [slot_not (show ℓ (1 + 1) ≠ ℓ 1 from hl)] at this
      · obtain ⟨m, rfl⟩ : ∃ m, t = m + 1 := ⟨t - 1, by omega⟩
        rcases row_end hT (m := m) (by omega) (by omega) (ℓ (m + 1)) with ⟨j, a, b, c, d, e⟩ | ⟨-, e⟩
        · rcases a.eq_or_lt with rfl | a
          · exact absurd c.symm h4
          · exact absurd ((h5 j a (by omega)).symm.trans c).symm h4
        · exact e.symm.trans (N m (by omega) (by omega)).1
    refine ⟨⟨fun i h1 h3 => ?_, fun i h1 h3 hl => ?_, fun i h1 h3 hl => ?_, fun i h1 h3 hl => ?_,
      fun i h1 h3 hl => ?_, start, fun hl => ?_, fun hl => ?_, fun t h1 h3 h4 h5 => ?_, fun i h1 hl => ?_,
      fun i h1 hl => ?_, fun j h1 h3 h4 h5 => ?_⟩, D⟩
    · obtain ⟨m, rfl⟩ : ∃ m, i = m + 1 := ⟨i - 1, by omega⟩
      exact ((N m (by omega) (by omega)).2.2 h3).2
    · have := (N i h1 (by omega)).2.1
      rw [hl] at this
      exact (row_names hT h1 (by omega)).2.1.symm.trans this
    · have := ((N i h1 (by omega)).2.2 h3).1
      rw [slot_not hl] at this
      exact (row_names hT h1 (by omega)).2.1.symm.trans this
    · have := ((N i h1.le (by omega)).2.2 h3).1
      rw [hl] at this
      exact ((row_names hT h1.le (by omega)).2.2 h1).1.symm.trans this
    · have := (N i h1.le (by omega)).2.1
      rw [slot_not hl] at this
      exact ((row_names hT h1.le (by omega)).2.2 h1).1.symm.trans this
    · rw [← D.inner_I hl]; exact o1
    · rw [← D.inner_N hl]; exact o1
    · rw [← D.outer t h1 h3 h4 h5]; exact o2
    · obtain rfl : i = P - 1 := by omega
      have h3 : 2 ≤ P - 1 := by
        by_contra hc
        obtain rfl : P = 2 := by omega
        exact absurd (mixed2 hl) (lt_irrefl _)
      rw [← ((row_names hT (m := P - 1) (by omega) (by omega)).2.2 h3).1, ← hl]
      exact o3
    · obtain rfl : i = P - 1 := by omega
      rw [slot_not hl] at o3
      rw [← (row_names hT (m := P - 1) (by omega) (by omega)).2.1]
      exact o3
    · obtain ⟨j', a, b, c, d, e⟩ := l3
      obtain rfl : j = j' := by
        rcases lt_trichotomy j j' with h | h | h
        · exact absurd (h5 j' h b) c
        · exact h
        · exact absurd (d j h h3) h4
      rw [← e]; exact o4

/-- The maps on the triangles, flip by flip, from the first surface on. -/
def rowW (ℓ : ℕ → Bool) (u : ℕ → Fin 3 → Point (Fin 4) R 2 → Y) (V : Fin 4 → Point (Fin 3) R 2 → Y) :
    ℕ → Fin 4 → Point (Fin 3) R 2 → Y
  | 0 => V
  | k + 1 => if k < 2 then V else fun s a =>
      if s = Glue.rowF ℓ k then rowU ℓ u k ((face a).map permT₁)
      else if s = Glue.rowG ℓ k then rowU ℓ u k ((face a).map permT₀)
      else rowW ℓ u V k s (a.map (Glue.rowρ ℓ k s))

/-- **Maps with the face pairings of a row of crossings give maps on the row of surfaces.** -/
theorem RowTable.exists_maps (T : RowTable ℓ P u) (hmix : ∃ t, 1 < t ∧ t ≤ P ∧ ℓ t ≠ ℓ 1) :
    ∃ W : ℕ → Fin 4 → Point (Fin 3) R 2 → Y,
      (∀ k, 2 ≤ k → k ≤ 3 * (P - 1) →
        FlipMaps (Glue.rowF ℓ k) (Glue.rowG ℓ k) (rowU ℓ u k) (rowNu ℓ W k) (W (k + 1))) ∧
      (∀ s a, W 2 s a = W 2 (foldφ₀ (ℓ 1) s) (a.map (foldτ₀ (ℓ 1) s))) ∧
      ∀ s a, W (3 * (P - 1) + 1) s a =
        W (3 * (P - 1) + 1) (foldφ₁ (ℓ P) s) (a.map (foldτ₁ (ℓ P) s)) := by
  -- The triangle that is there until the letter changes.
  have hD : ∃ D₃ : Point (Fin 3) R 2 → Y, ∀ t, 1 < t → t ≤ P → ℓ t ≠ ℓ 1 →
      (∀ m, 1 < m → m < t → ℓ m = ℓ 1) → D₃ = onFace (u t 0) permT₀ := by
    by_cases h : ∃ t, 1 < t ∧ t ≤ P ∧ ℓ t ≠ ℓ 1 ∧ ∀ m, 1 < m → m < t → ℓ m = ℓ 1
    · obtain ⟨t, t1, -, tne, tmin⟩ := h
      refine ⟨onFace (u t 0) permT₀, fun t' h1 _ h3 h4 => ?_⟩
      rcases lt_trichotomy t t' with h | h | h
      · exact absurd (h4 t t1 h) tne
      · rw [h]
      · exact absurd (tmin t' h1 h) h3
    · exact ⟨onFace (u 0 0) 1, fun t h1 h2 h3 h4 => absurd ⟨t, h1, h2, h3, h4⟩ h⟩
  obtain ⟨D₃, hD₃⟩ := hD
  let D₂ : Point (Fin 3) R 2 → Y := if ℓ 2 = ℓ 1 then onFace (u 2 1) permT₁ else onFace (u 2 0) permT₁
  let b := ℓ 1
  let D : Fin 4 → Point (Fin 3) R 2 → Y := fun s a =>
    if s = Glue.blockF b 2 then u 1 2 ((face a).map (cornerPerm b 2))
    else if s = Glue.blockG b 2 then u 1 2 (((face a).map permB₂).map (cornerPerm b 2))
    else if s = slot b 2 then D₂ (a.map (Glue.blockρ b 2 s)⁻¹) else D₃ (a.map (Glue.blockρ b 2 s)⁻¹)
  let W := rowW ℓ u fun s a => D s (a.map (Glue.blockρ b 1 s)⁻¹)
  have back : ∀ (a : Point (Fin 3) R 2) (σ : Equiv.Perm (Fin 3)), (a.map σ).map σ⁻¹ = a := fun a σ =>
    Point.ext (funext fun i => congrArg a.coord (σ.symm_apply_apply i))
  have hT : ∀ k, 2 ≤ k → k ≤ 3 * (P - 1) →
      TopMaps (Glue.rowF ℓ k) (Glue.rowG ℓ k) (rowU ℓ u k) (rowNu ℓ W k) (W (k + 1)) := by
    intro k hk _
    have e : W (k + 1) = fun s a =>
        if s = Glue.rowF ℓ k then rowU ℓ u k ((face a).map permT₁)
        else if s = Glue.rowG ℓ k then rowU ℓ u k ((face a).map permT₀)
        else rowNu ℓ W k s a := if_neg (by omega)
    rw [e]
    exact ⟨fun a => if_pos rfl, fun a => (if_neg (Glue.row_flip ℓ k).1.symm).trans (if_pos rfl),
      fun s a h1 h2 => (if_neg h1).trans (if_neg h2)⟩
  have t := hT 2 le_rfl (by obtain ⟨t, h1, h2, -⟩ := hmix; omega)
  obtain ⟨e1, e2, e3, -, -, e4⟩ := row_data (ℓ := ℓ) (u := u) 0 2
  have e4 : Glue.rowρ ℓ 2 = Glue.blockρ b 1 := e4
  have e5 : Glue.rowρ ℓ 3 = Glue.blockρ b 2 := (row_data (ℓ := ℓ) (u := u) 1 0).2.2.2.1
  have hν : ∀ s a, rowNu ℓ W 2 s a = D s a := fun s a => by
    change D s ((a.map (Glue.rowρ ℓ 2 s)).map (Glue.blockρ b 1 s)⁻¹) = _
    rw [e4, back]
  have hfg := (Glue.row_flip ℓ 2).1
  have h2 : FlipMaps (Glue.rowF ℓ 2) (Glue.rowG ℓ 2) (rowU ℓ u 2) (rowNu ℓ W 2) (W 3) := by
    refine ⟨fun a => ?_, fun a => ?_, t.top_f, t.top_g, t.other⟩
    · rw [hν]
      refine (if_pos e1).trans (congrFun e3 _).symm
    · rw [hν]
      refine (if_neg fun h => hfg (h.trans e1.symm).symm).trans ((if_pos e2).trans (congrFun e3 _).symm)
  have S : RowStart ℓ P u W := by
    have n2 : slot b 2 ≠ Glue.blockF b 2 ∧ slot b 2 ≠ Glue.blockG b 2 := (by decide : ∀ b,
      slot b 2 ≠ Glue.blockF b 2 ∧ slot b 2 ≠ Glue.blockG b 2) b
    have n3 : slot b 3 ≠ Glue.blockF b 2 ∧ slot b 3 ≠ Glue.blockG b 2 ∧ slot b 3 ≠ slot b 2 := (by decide :
      ∀ b, slot b 3 ≠ Glue.blockF b 2 ∧ slot b 3 ≠ Glue.blockG b 2 ∧ slot b 3 ≠ slot b 2) b
    have s2 : rowNu ℓ W 3 (slot b 2) = D₂ := funext fun a => by
      change W 3 (slot b 2) (a.map (Glue.rowρ ℓ 3 (slot b 2))) = _
      rw [t.other _ _ (fun h => n2.1 (h.trans e1)) (fun h => n2.2 (h.trans e2)), hν, e5]
      exact (if_neg n2.1).trans ((if_neg n2.2).trans ((if_pos rfl).trans (congrArg D₂ (back _ _))))
    have s3 : rowNu ℓ W 3 (slot b 3) = D₃ := funext fun a => by
      change W 3 (slot b 3) (a.map (Glue.rowρ ℓ 3 (slot b 3))) = _
      rw [t.other _ _ (fun h => n3.1 (h.trans e1)) (fun h => n3.2.1 (h.trans e2)), hν, e5]
      exact (if_neg n3.1).trans ((if_neg n3.2.1).trans ((if_neg n3.2.2).trans (congrArg D₃ (back _ _))))
    exact ⟨fun h => s2.trans (if_pos h), fun h => s2.trans (if_neg h),
      fun t h1 h2 h3 h4 => s3.trans (hD₃ t h1 h2 h3 h4)⟩
  obtain ⟨F, h0, h1⟩ := (rowTable_iff hmix hT h2).1 ⟨T, S⟩
  refine ⟨W, fun k hk hkP => ?_, h0, h1⟩
  rcases hk.eq_or_lt with rfl | hk
  · exact h2
  · exact F k hk hkP

end QOU.Core.SimplexGluing
