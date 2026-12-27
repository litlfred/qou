import QOU.Core.LayeredGluing.Draw
import QOU.Core.LayeredGluing.Folded
import QOU.Core.SlopeRelation

/-!
# The two folded ends of the layered triangulation of a 2-bridge word

* `swapTri`: the folding along the edges of the slope `d`: it exchanges the triangles `0`, `1` and the triangles `2`, `3`, and keeps the names of the
  vertices.
* `botPhi L`, `botTau L`: the folding of the surface below the first layer, for the first letter `L`. The edges of the slope `b` stay fixed if `L`
  holds, and those of the slope `a` if not.
* `respects_folded_iff`: maps of the tetrahedra respect the pairings of `folded w` when the triangles above each layer are those below the next
  one, the triangles below the first layer respect `botPhi`, and the triangles above the last layer, with the names below a further layer, respect
  `swapTri`.
* `respects_top`: if the word has both letters, then the triangles above the last layer respect `base`.
* `bridgeSlope w`: the slope `(m, n)` at the top. `wordEquiv_slope`, `isCoprime_bridgeSlope`.
* `bottom_draw`: draw the first surface in the basis of a layer below it. Then its folding is `swapTri` after a linear map, the turn `(x, y) ↦ (y, -x)`.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Core.SimplexGluing QOU.Core.SimplexGluing.Point

/-- The folding along the edges of the slope `d`. -/
def swapTri : Equiv.Perm (Fin 4) := Equiv.swap 0 1 * Equiv.swap 2 3

/-- The folding below the first layer: the other triangle. -/
def botPhi (L : Bool) : Fin 4 → Fin 4 := bif L then ![3, 2, 1, 0] else ![2, 3, 0, 1]

/-- The folding below the first layer: the vertices. -/
def botTau (L : Bool) : Fin 4 → Equiv.Perm (Fin 3) :=
  bif L then ![(finRotate 3)⁻¹, finRotate 3, (finRotate 3)⁻¹, finRotate 3] else ![Equiv.swap 1 2, Equiv.swap 0 2, Equiv.swap 1 2, Equiv.swap 0 2]

/-- The folding above the last layer: the other triangle. -/
def topPhi (L : Bool) (s : Fin 4) : Fin 4 := (slot L).symm (swapTri (slot L s))

/-- The folding above the last layer: the vertices. -/
def topTau (L : Bool) (s : Fin 4) : Equiv.Perm (Fin 3) := (name L (topPhi L s))⁻¹ * name L s

theorem fold_eq : ∀ (L : Bool) (s : Fin 4), ((fold L (half s) (lowP s 3)).1 = half (botPhi L s) ∧
    ∀ v, (fold L (half s) (lowP s 3)).2 v = (lowP (botPhi L s) * ext₄ (botTau L s) * (lowP s)⁻¹) v) ∧
    (fold L (half s) (upP s 3)).1 = half (topPhi L s) ∧
    ∀ v, (fold L (half s) (upP s 3)).2 v = (upP (topPhi L s) * ext₄ (topTau L s) * (upP s)⁻¹) v := by decide

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {Y : Type*}

theorem face_map_map (T T' : Equiv.Perm (Fin 4)) (κ : Equiv.Perm (Fin 3)) (a : Point (Fin 3) R 2) :
    ((face a).map T).map (T' * ext₄ κ * T⁻¹) = (face (a.map κ)).map T' := by
  rw [face_map]
  refine Point.ext (funext fun i => congrArg (face a).coord ?_)
  change (T⁻¹ * (T' * ext₄ κ * T⁻¹)⁻¹) i = ((ext₄ κ)⁻¹ * T'⁻¹) i
  exact Equiv.congr_fun (by group) i

variable {m : ℕ} {w : Fin (m + 1) → Bool}

/-- **Maps of the tetrahedra respect the pairings of a 2-bridge word when the layers and the two foldings fit together.** -/
theorem respects_folded_iff {u : Fin (m * 2) → Point (Fin 4) R 2 → Y} :
    (∀ t k t' τ, Glue.ofGluing (folded w) t k t' τ → ∀ p : Point (Fin 4) R 2, p.coord k = 0 → u t p = u t' (p.map τ)) ↔
      (∀ i j : Fin m, j.1 = i.1 + 1 → Stacked (w i.succ) (fun c => u (cell i c)) fun c => u (cell j c)) ∧
      (∀ i : Fin m, i.1 = 0 → ∀ s a, lower (fun c => u (cell i c)) s a =
        lower (fun c => u (cell i c)) (botPhi (w i.castSucc) s) (a.map (botTau (w i.castSucc) s))) ∧
      ∀ i : Fin m, i.1 + 1 = m → ∀ s a, upper (fun c => u (cell i c)) s a =
        upper (fun c => u (cell i c)) (topPhi (w i.succ) s) (a.map (topTau (w i.succ) s)) := by
  have top : ∀ s : Fin 4, isTop (upP s 3) = true ∧ isTop (lowP s 3) = false := by decide
  -- The sides of a face.
  have s1 : ∀ (i j : Fin m) c k, isTop k = true → j.1 = i.1 + 1 → side w i c k = (j, cross (w i.succ) c k) := fun i j c k hk hj => by
    have : across i k = some j := by
      rw [across, hk, if_pos rfl, dif_pos (by omega)]; exact congrArg some (Fin.ext hj.symm)
    simp only [side, this, sideLetter, hk, if_true]
  have s2 : ∀ (i : Fin m) c k, isTop k = true → i.1 + 1 = m → side w i c k = (i, fold (w i.succ) c k) := fun i c k hk hi => by
    have : across i k = none := by rw [across, hk, if_pos rfl, dif_neg (by omega)]
    simp only [side, this, sideLetter, hk, if_true]
  have s3 : ∀ (i : Fin m) c k, isTop k = false → i.1 = 0 → side w i c k = (i, fold (w i.castSucc) c k) := fun i c k hk hi => by
    have : across i k = none := by simp only [across, hk, hi, if_true, Bool.false_eq_true, if_false]
    simp only [side, this, sideLetter, hk, Bool.false_eq_true, if_false]
  have s4 : ∀ (i j : Fin m) c k, isTop k = false → j.1 = i.1 + 1 → side w j c k = (i, cross (w i.succ) c k) := fun i j c k hk hj => by
    have h1 : across j k = some i := by
      have : j.1 ≠ 0 := by omega
      simp only [across, hk, this, Bool.false_eq_true, if_false]
      exact congrArg some (Fin.ext (by change j.1 - 1 = i.1; omega))
    have h2 : j.castSucc = i.succ := Fin.ext hj
    simp only [side, h1, sideLetter, hk, Bool.false_eq_true, if_false, h2]
  constructor
  · intro h
    refine ⟨fun i j hj s a => ?_, fun i hi s a => ?_, fun i hi s a => ?_⟩
    · obtain ⟨h1, h2, -⟩ := cross_eq (w i.succ) s
      refine (h (cell i (half s)) (upP s 3) (cell j (half (slot (w i.succ) s))) (crossP (w i.succ) s) ⟨?_, ?_⟩ _
        (map_coord (upP s) (face a) 3)).trans (by rw [crossP_map]; rfl)
      · rw [folded_partner, s1 i j _ _ (top s).1 hj]; exact congrArg (cell j) h1
      · rw [folded_perm, s1 i j _ _ (top s).1 hj]; exact h2
    · obtain ⟨⟨h1, h2⟩, -⟩ := fold_eq (w i.castSucc) s
      refine (h (cell i (half s)) (lowP s 3) (cell i (half (botPhi (w i.castSucc) s))) _ ⟨?_, ?_⟩ _
        (map_coord (lowP s) (face a) 3)).trans (congrArg (u _) (face_map_map _ _ (botTau (w i.castSucc) s) a))
      · rw [folded_partner, s3 i _ _ (top s).2 hi]; exact congrArg (cell i) h1
      · rw [folded_perm, s3 i _ _ (top s).2 hi]; exact h2
    · obtain ⟨-, h1, h2⟩ := fold_eq (w i.succ) s
      refine (h (cell i (half s)) (upP s 3) (cell i (half (topPhi (w i.succ) s))) _ ⟨?_, ?_⟩ _
        (map_coord (upP s) (face a) 3)).trans (congrArg (u _) (face_map_map _ _ (topTau (w i.succ) s) a))
      · rw [folded_partner, s2 i _ _ (top s).1 hi]; exact congrArg (cell i) h1
      · rw [folded_perm, s2 i _ _ (top s).1 hi]; exact h2
  · rintro ⟨hs, h0, hN⟩ t k t' τ ⟨h1, h2⟩ p hp
    obtain ⟨i, c, rfl⟩ := exists_cell t
    rw [folded_partner] at h1
    rw [folded_perm] at h2
    rcases hk : isTop k with - | -
    · by_cases hi : i.1 = 0
      · obtain ⟨s, rfl, rfl⟩ := (by decide : ∀ (c : Fin 2) (k : Fin 4), isTop k = false → ∃ s, half s = c ∧ lowP s 3 = k) c k hk
        obtain ⟨⟨h3, h4⟩, -⟩ := fold_eq (w i.castSucc) s
        rw [s3 i _ _ hk hi] at h1 h2
        obtain rfl := Equiv.ext fun v => (h2 v).symm.trans (h4 v)
        obtain ⟨a, rfl⟩ := exists_face_map _ hp
        rw [← h1, face_map_map]
        exact (h0 i hi s a).trans (congrArg (fun c => u (cell i c) _) h3.symm)
      · obtain ⟨s', rfl, rfl⟩ := (by decide : ∀ (c : Fin 2) (k : Fin 4), isTop k = false → ∃ s, half s = c ∧ lowP s 3 = k) c k hk
        have hj : i.1 = (⟨i.1 - 1, by omega⟩ : Fin m).1 + 1 := by change i.1 = i.1 - 1 + 1; omega
        generalize (⟨i.1 - 1, by omega⟩ : Fin m) = j at hj
        obtain ⟨s, rfl⟩ := (slot (w j.succ)).surjective s'
        obtain ⟨-, -, -, h3, h4⟩ := cross_eq (w j.succ) s
        rw [s4 j i _ _ hk hj] at h1 h2
        obtain rfl : τ = (crossP (w j.succ) s)⁻¹ := Equiv.ext fun v => (h2 v).symm.trans (h4 v)
        rw [← h1, h3]
        obtain ⟨b, rfl⟩ := exists_face_map _ hp
        have e := hs j i hj s (b.map (name (w j.succ) s)⁻¹)
        have hb : (b.map (name (w j.succ) s)⁻¹).map (name (w j.succ) s) = b :=
          Point.ext (funext fun i => congrArg b.coord ((name (w j.succ) s).apply_symm_apply i))
        have hc := crossP_map (w j.succ) s (b.map (name (w j.succ) s)⁻¹)
        rw [hb] at e hc
        refine e.symm.trans (congrArg (u _) ?_)
        rw [← hc]
        exact Point.ext (funext fun i => congrArg _ (((crossP (w j.succ) s).symm_apply_apply i).symm))
    · obtain ⟨s, rfl, rfl⟩ := (by decide : ∀ (c : Fin 2) (k : Fin 4), isTop k = true → ∃ s, half s = c ∧ upP s 3 = k) c k hk
      obtain ⟨a, rfl⟩ := exists_face_map _ hp
      by_cases hi : i.1 + 1 = m
      · obtain ⟨-, h3, h4⟩ := fold_eq (w i.succ) s
        rw [s2 i _ _ hk hi] at h1 h2
        obtain rfl := Equiv.ext fun v => (h2 v).symm.trans (h4 v)
        rw [← h1, face_map_map]
        exact (hN i hi s a).trans (congrArg (fun c => u (cell i c) _) h3.symm)
      · obtain ⟨h3, h4, -⟩ := cross_eq (w i.succ) s
        rw [s1 i ⟨i.1 + 1, by omega⟩ _ _ hk rfl] at h1 h2
        obtain rfl : τ = crossP (w i.succ) s := Equiv.ext fun v => (h2 v).symm.trans (h4 v)
        rw [← h1, crossP_map]
        exact (hs i ⟨i.1 + 1, by omega⟩ rfl s a).trans (congrArg (fun c => u (cell _ c) _) h3.symm)

/-- **Below the last fold all edges are glued**, if both letters occur. Here `V j` is the surface below the layer `j`, and `V (n + 1)` the one above all
layers. The folding at the bottom glues the edges of the slope that it fixes, and the folding at the top those of the slope `d`. -/
theorem respects_top {n : ℕ} {W : ℕ → Bool} {V : ℕ → Fin 4 → Point (Fin 3) R 2 → Y} {u : ℕ → Fin 2 → Point (Fin 4) R 2 → Y}
    (h0 : ∀ s a, V 0 s a = V 0 (botPhi (W 0) s) (a.map (botTau (W 0) s))) (hV : ∀ j ≤ n, V j = lower (u j))
    (hu : ∀ j ≤ n, ∀ s a, upper (u j) s a = V (j + 1) (slot (W (j + 1)) s) (a.map (name (W (j + 1)) s)))
    (hN : ∀ s a, V (n + 1) s a = V (n + 1) (swapTri s) a) (hf : ∃ i ≤ n + 1, W i = false) (ht : ∃ i ≤ n + 1, W i = true) :
    Respects R base (V (n + 1)) := by
  have hd : ∀ j ≤ n + 1, Respects R (part false false true) (V j) := fun j hj => by
    rcases Nat.lt_or_ge j (n + 1) with h | h
    · rw [hV j (Nat.le_of_lt_succ h)]; exact respects_part _
    · obtain rfl := le_antisymm hj h
      rintro s k s' σ ⟨e, he⟩ a -
      have hs : slope s k = .d := by simpa using he
      have e' := (by decide : ∀ s k, slope s k = .d → baseFun s k = (swapTri s, 1)) s k hs
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (e.symm.trans e')
      exact hN s a
  have key : ∀ j ≤ n + 1, ∃ x y, Respects R (part x y true) (V j) ∧ ((∃ i ≤ j, W i = false) → x = true) ∧ ((∃ i ≤ j, W i = true) → y = true) := by
    intro j
    induction j with
    | zero =>
      refine fun _ => ⟨!W 0, W 0, ?_, fun ⟨i, hi, h⟩ => ?_, fun ⟨i, hi, h⟩ => ?_⟩
      · rintro s k s' σ ⟨e, he⟩ a ha
        by_cases hs : slope s k = .d
        · exact hd 0 (Nat.zero_le _) s k s' σ ⟨e, .inr (.inr ⟨rfl, hs⟩)⟩ a ha
        · have hs' : (W 0 = false ∧ slope s k = .a) ∨ (W 0 = true ∧ slope s k = .b) := by
            rcases he with ⟨h, h'⟩ | ⟨h, h'⟩ | ⟨-, h'⟩
            · exact .inl ⟨by simpa using h, h'⟩
            · exact .inr ⟨h, h'⟩
            · exact absurd h' hs
          have e' := (by decide : ∀ L s k, (L = false ∧ slope s k = .a) ∨ (L = true ∧ slope s k = .b) → baseFun s k = (botPhi L s, botTau L s)) _ s k hs'
          obtain ⟨rfl, rfl⟩ := Prod.mk.inj (e.symm.trans e')
          exact h0 s a
      · obtain rfl := Nat.le_zero.1 hi
        rw [h]; rfl
      · obtain rfl := Nat.le_zero.1 hi
        exact h
    | succ j ih =>
      intro hj
      obtain ⟨x, y, hr, hx, hy⟩ := ih (Nat.le_of_succ_le hj)
      rw [hV j (Nat.le_of_succ_le_succ hj)] at hr
      refine ⟨_, _, respects_next_of (hu j (Nat.le_of_succ_le_succ hj)) hr (hd _ hj), ?_, ?_⟩
      · rintro ⟨i, hi, hw⟩
        rcases Nat.le_succ_iff.1 hi with hi | rfl
        · rw [hx ⟨i, hi, hw⟩, Bool.true_or]
        · rw [hw, Bool.not_false, Bool.or_true]
      · rintro ⟨i, hi, hw⟩
        rcases Nat.le_succ_iff.1 hi with hi | rfl
        · rw [hy ⟨i, hi, hw⟩, Bool.true_or]
        · rw [hw, Bool.or_true]
  obtain ⟨x, y, hr, hx, hy⟩ := key (n + 1) le_rfl
  obtain rfl := hx hf
  obtain rfl := hy ht
  exact fun s k s' σ e a ha => hr s k s' σ ⟨e, (by decide : ∀ s k, (true = true ∧ slope s k = .a) ∨
    (true = true ∧ slope s k = .b) ∨ (true = true ∧ slope s k = .d)) s k⟩ a ha

/-- **The slope of a 2-bridge word**, at the top, if the bottom has the slope `(1, -1)`. The letters stand for shears, and the last one acts first on the
slope `(1, 1)`. -/
def bridgeSlope {m : ℕ} (w : Fin (m + 1) → Bool) : ℤ × ℤ := wordSlope (fun i => w (Fin.ofNat (m + 1) (i - 1))) (m + 1) (1, 1)

theorem isCoprime_bridgeSlope {m : ℕ} (w : Fin (m + 1) → Bool) : IsCoprime (bridgeSlope w).1 (bridgeSlope w).2 :=
  isCoprime_wordSlope _ _ isCoprime_one_left

/-- The linear map of a word takes the lines of a slope to those of the slope moved by the shears. -/
theorem wordEquiv_slope {R : Type*} [CommRing R] (w : ℕ → Bool) (m : ℕ) (k : ℤ × ℤ) (x : R × R) :
    ((wordSlope (fun i => w (i - 1)) m k).1 : R) * (wordEquiv w m x).1 + (wordSlope (fun i => w (i - 1)) m k).2 * (wordEquiv w m x).2 =
      k.1 * x.1 + k.2 * x.2 := by
  induction m generalizing k x with
  | zero => rfl
  | succ m ih =>
    refine (ih (shearSlope (w m) k) (letterMap (w m) x)).trans ?_
    cases w m
    · change ((k.1 + k.2 : ℤ) : R) * x.1 + k.2 * (x.2 - x.1) = _; push_cast; ring
    · change (k.1 : R) * (x.1 - x.2) + ((k.1 + k.2 : ℤ) : R) * x.2 = _; push_cast; ring

/-- The triangles for the first folding. -/
def botSigma (L : Bool) : Equiv.Perm (Fin 4) := bif L then Equiv.swap 0 3 * Equiv.swap 0 1 else Equiv.swap 0 1 * Equiv.swap 0 3

/-- The vertices for the first folding. -/
def botPi (L : Bool) : Fin 4 → Equiv.Perm (Fin 3) :=
  bif L then ![Equiv.swap 1 2, (finRotate 3)⁻¹, finRotate 3, Equiv.swap 0 2] else ![Equiv.swap 0 2, Equiv.swap 1 2, (finRotate 3)⁻¹, finRotate 3]

/-- **The first folding is the folding along the slope `d`, after a turn.** -/
theorem bottom_draw (L : Bool) : (∀ s, botSigma L (botPhi L s) = swapTri (botSigma L s)) ∧
    (∀ s, botPi L (botPhi L s) * botTau L s = botPi L s) ∧ (∀ s, botPhi L (botPhi L s) = s ∧ botTau L (botPhi L s) = (botTau L s)⁻¹) ∧
    ∀ s (a : Point (Fin 3) R 2), PillowRel (letterMap L (draw s a.coord))
      ((draw (botSigma L s) (a.map (botPi L s)).coord).2, -(draw (botSigma L s) (a.map (botPi L s)).coord).1) := by
  refine ⟨by revert L; decide, by revert L; decide, by revert L; decide, fun s a => ?_⟩
  have hs : a.coord 0 + a.coord 1 + a.coord 2 = 1 := by rw [← Fin.sum_univ_three]; exact a.sum_eq
  cases L <;> rcases (by decide : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3) s with rfl | rfl | rfl | rfl
  · refine ⟨0, -1, .inl ⟨?_, ?_⟩⟩
    · change a.coord 1 = (a.coord 1) + 2 * ((0 : ℤ) : R); push_cast; linarith
    · change -(1 + a.coord 1 + a.coord 0) = ((a.coord 1 + a.coord 2) - (a.coord 1)) + 2 * ((-1 : ℤ) : R); push_cast; linarith
  · refine ⟨0, 0, .inl ⟨?_, ?_⟩⟩
    · change a.coord 2 + a.coord 1 = (a.coord 1 + a.coord 2) + 2 * ((0 : ℤ) : R); push_cast; linarith
    · change -(a.coord 2) = ((a.coord 1) - (a.coord 1 + a.coord 2)) + 2 * ((0 : ℤ) : R); push_cast; linarith
  · refine ⟨1, -1, .inr ⟨?_, ?_⟩⟩
    · change a.coord 2 + a.coord 0 = -(1 + a.coord 1) + 2 * ((1 : ℤ) : R); push_cast; linarith
    · change -(1 + a.coord 2) = -((a.coord 1 + a.coord 2) - (1 + a.coord 1)) + 2 * ((-1 : ℤ) : R); push_cast; linarith
  · refine ⟨1, -1, .inr ⟨?_, ?_⟩⟩
    · change a.coord 0 = -(1 + a.coord 1 + a.coord 2) + 2 * ((1 : ℤ) : R); push_cast; linarith
    · change -(a.coord 0 + a.coord 1) = -((a.coord 1) - (1 + a.coord 1 + a.coord 2)) + 2 * ((-1 : ℤ) : R); push_cast; linarith
  · refine ⟨0, 0, .inr ⟨?_, ?_⟩⟩
    · change a.coord 2 = -((a.coord 1) - (a.coord 1 + a.coord 2)) + 2 * ((0 : ℤ) : R); push_cast; linarith
    · change -(a.coord 2 + a.coord 1) = -(a.coord 1 + a.coord 2) + 2 * ((0 : ℤ) : R); push_cast; linarith
  · refine ⟨0, -1, .inl ⟨?_, ?_⟩⟩
    · change a.coord 2 = ((a.coord 1 + a.coord 2) - (a.coord 1)) + 2 * ((0 : ℤ) : R); push_cast; linarith
    · change -(1 + a.coord 2 + a.coord 0) = (a.coord 1) + 2 * ((-1 : ℤ) : R); push_cast; linarith
  · refine ⟨0, -1, .inl ⟨?_, ?_⟩⟩
    · change a.coord 0 + a.coord 1 = ((1 + a.coord 1) - (a.coord 1 + a.coord 2)) + 2 * ((0 : ℤ) : R); push_cast; linarith
    · change -(1 + a.coord 0) = (a.coord 1 + a.coord 2) + 2 * ((-1 : ℤ) : R); push_cast; linarith
  · refine ⟨1, 0, .inr ⟨?_, ?_⟩⟩
    · change a.coord 1 + a.coord 0 = -((1 + a.coord 1 + a.coord 2) - (a.coord 1)) + 2 * ((1 : ℤ) : R); push_cast; linarith
    · change -(a.coord 1) = -(a.coord 1) + 2 * ((0 : ℤ) : R); push_cast; linarith

end QOU.Core.LayeredGluing
