/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.ConnectedSum.SideClosure
import QOU.BraidsAndKnots.ConnectedSum.WordShift

set_option autoImplicit false

/-!
# Straight pieces after a braid word

`padBraid w K` is the braid word `w` followed by straight pieces, `K` pieces in all. Its closure is
Δ-equivalent to the closure of `w` (`deltaEquiv_padBraid`), also when `w` is the empty word.

For a nonempty word this is the repetition of a breakpoint (`GenBraid.deltaEquiv_stutter`). The
empty word has a strip of length `0`, and there we grow the strip: the closing rectangle at level
`a` is the hexagon `hexV a x X` with one extra point on its lower side, and the hexagons at
different levels stay disjoint while `x` and `X` grow (`edgeSystem_hex`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

/-! ## Nested hexagons -/

/-- The `x` of the vertices of the hexagon. -/
def hexX (a x X : ℝ) : ℕ → ℝ
  | 0 => 0
  | 1 => x
  | 2 => X
  | 3 => X
  | 4 => -a
  | 5 => -a
  | _ => 0

/-- The `y` of the vertices of the hexagon. -/
def hexY (a : ℝ) : ℕ → ℝ
  | 3 => a
  | 4 => a
  | _ => -a

/-- The rectangle `-a ≤ x ≤ X`, `-a ≤ y ≤ a` in the plane `z = 0`, listed from `(0, -a)`, with
the extra point `(x, -a)`. -/
def hexV (a x X : ℝ) (i : ℕ) : Fin 3 → ℝ := ![hexX a x X i, hexY a i, 0]

lemma hexV_zero (a x X : ℝ) (i : ℕ) : hexV a x X i 0 = hexX a x X i := rfl

lemma hexV_one (a x X : ℝ) (i : ℕ) : hexV a x X i 1 = hexY a i := rfl

/-- Two different sides of a hexagon are disjoint. -/
lemma hexV_ne {a x X : ℝ} (ha : 0 < a) (hx : 0 < x) (hX : x < X) {i j : ℕ} (hij : i < j)
    (hj : j < 6) {u v : ℝ} (hu : u ∈ Ico (0 : ℝ) 1) (hv : v ∈ Ico (0 : ℝ) 1) :
    (1 - u) • hexV a x X i + u • hexV a x X (i + 1) ≠
      (1 - v) • hexV a x X j + v • hexV a x X (j + 1) := by
  intro h
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  clear h
  obtain ⟨u0, u1⟩ := hu
  obtain ⟨v0, v1⟩ := hv
  have key : ∀ {b w : ℝ}, 0 < b → 0 ≤ w → w < 1 → 0 ≤ w * b ∧ w * b < b := fun hb hw hw' =>
    ⟨mul_nonneg hw hb.le, by nlinarith⟩
  obtain ⟨ua, ua'⟩ := key ha u0 u1
  obtain ⟨va, va'⟩ := key ha v0 v1
  obtain ⟨ux, ux'⟩ := key hx u0 u1
  obtain ⟨uX, uX'⟩ := key (sub_pos.2 hX) u0 u1
  obtain ⟨vX, vX'⟩ := key (sub_pos.2 hX) v0 v1
  obtain ⟨uA, uA'⟩ := key (by linarith : 0 < X + a) u0 u1
  obtain ⟨vA, vA'⟩ := key (by linarith : 0 < X + a) v0 v1
  interval_cases j <;> interval_cases i <;>
    simp only [hexV_zero, hexV_one, hexX, hexY, Pi.add_apply, Pi.smul_apply, smul_eq_mul] at h0 h1 <;> linarith

/-- One hexagon has no double points. -/
lemma hexV_inj {a x X : ℝ} (ha : 0 < a) (hx : 0 < x) (hX : x < X) {i j : ℕ} (hi : i < 6)
    (hj : j < 6) {u v : ℝ} (hu : u ∈ Ico (0 : ℝ) 1) (hv : v ∈ Ico (0 : ℝ) 1)
    (h : (1 - u) • hexV a x X i + u • hexV a x X (i + 1) =
      (1 - v) • hexV a x X j + v • hexV a x X (j + 1)) : i = j ∧ u = v := by
  rcases lt_trichotomy i j with hij | rfl | hij
  · exact absurd h (hexV_ne ha hx hX hij hj hu hv)
  · refine ⟨rfl, ?_⟩
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    have fin : ∀ {b : ℝ}, 0 < b → u * b = v * b → u = v := fun hb e =>
      mul_right_cancel₀ hb.ne' e
    interval_cases i <;>
      simp only [hexV_zero, hexV_one, hexX, hexY, Pi.add_apply, Pi.smul_apply, smul_eq_mul] at h0 h1
    · exact fin hx (by linarith)
    · exact fin (sub_pos.2 hX) (by linarith)
    · exact fin ha (by linarith)
    · exact fin (by linarith : 0 < X + a) (by linarith)
    · exact fin ha (by linarith)
    · exact fin ha (by linarith)
  · exact absurd h.symm (hexV_ne ha hx hX hij hi hv hu)

/-- The point `(x, y)` is on the boundary of `-a ≤ x ≤ a + m`, `-a ≤ y ≤ a`. -/
def OnRect (m a x y : ℝ) : Prop :=
  -a ≤ x ∧ x ≤ a + m ∧ -a ≤ y ∧ y ≤ a ∧ (x = -a ∨ x = a + m ∨ y = -a ∨ y = a)

lemma OnRect.level {m a a' x y : ℝ} (h : OnRect m a x y) (h' : OnRect m a' x y) : a = a' := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  obtain ⟨g1, g2, g3, g4, g5⟩ := h'
  apply le_antisymm
  · rcases h5 with h | h | h | h <;> linarith
  · rcases g5 with h | h | h | h <;> linarith

lemma hexV_onRect {m a x : ℝ} (ha : 0 < a) (hm : 0 ≤ m) (hx : 0 < x) (hX : x < a + m) {i : ℕ}
    (hi : i < 6) {u : ℝ} (hu : u ∈ Ico (0 : ℝ) 1) :
    OnRect m a (((1 - u) • hexV a x (a + m) i + u • hexV a x (a + m) (i + 1)) 0)
      (((1 - u) • hexV a x (a + m) i + u • hexV a x (a + m) (i + 1)) 1) := by
  obtain ⟨u0, u1⟩ := hu
  unfold OnRect
  interval_cases i <;> simp only [hexV_zero, hexV_one, hexX, hexY, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  · exact ⟨by nlinarith, by nlinarith, by linarith, by linarith, .inr (.inr (.inl (by ring)))⟩
  · exact ⟨by nlinarith, by nlinarith, by linarith, by linarith, .inr (.inr (.inl (by ring)))⟩
  · exact ⟨by linarith, by linarith, by nlinarith, by nlinarith, .inr (.inl (by ring))⟩
  · exact ⟨by nlinarith, by nlinarith, by linarith, by linarith, .inr (.inr (.inr (by ring)))⟩
  · exact ⟨by linarith, by linarith, by nlinarith, by nlinarith, .inl (by ring)⟩
  · exact ⟨by nlinarith, by nlinarith, by linarith, by linarith, .inr (.inr (.inl (by ring)))⟩

variable {n : ℕ}

open GeomBraid (lvl one_le_lvl lvl_injective)

/-- **The nested hexagons are an edge system.** -/
theorem edgeSystem_hex {m : ℝ} {x : Fin n → ℝ} (hm : 0 ≤ m) (hx : ∀ q, 0 < x q)
    (hX : ∀ q, x q < lvl q + m) :
    EdgeSystem ℝ (fun i : Fin n × Fin 6 => hexV (lvl i.1) (x i.1) (lvl i.1 + m) i.2)
      (fun i => hexV (lvl i.1) (x i.1) (lvl i.1 + m) (i.2 + 1)) where
  inj := by
    rintro ⟨q, i⟩ ⟨q', j⟩ u v hu hv h
    have ha : ∀ q : Fin n, 0 < lvl q := fun q => by linarith [one_le_lvl q]
    have r := hexV_onRect (ha q) hm (hx q) (hX q) i.isLt hu
    have r' := hexV_onRect (ha q') hm (hx q') (hX q') j.isLt hv
    simp only at h
    rw [h] at r
    obtain rfl := lvl_injective (r.level r')
    obtain ⟨hij, huv⟩ := hexV_inj (ha q) (hx q) (hX q) i.isLt j.isLt hu hv h
    exact ⟨Prod.ext rfl (Fin.ext hij), huv⟩
  ends := by
    rintro ⟨q, i⟩
    by_cases hi : i.val < 5
    · exact ⟨(q, ⟨i + 1, by omega⟩), rfl⟩
    · refine ⟨(q, 0), ?_⟩
      have : i.val = 5 := by omega
      simp only [this]; rfl
  starts := by
    rintro ⟨q, i⟩
    by_cases hi : 0 < i.val
    · exact ⟨(q, ⟨i - 1, by omega⟩), by simp only [Nat.sub_add_cancel hi]⟩
    · refine ⟨(q, 5), ?_⟩
      have : i.val = 0 := by omega
      simp only [this]; rfl

/-! ## The straight braid -/

namespace GenBraid

variable {K : ℕ}

/-- **The straight braid with `K` pieces.** -/
noncomputable def straight (n K : ℕ) : GenBraid n K :=
  mkStd (fun p _ => (-lvl p, 0)) 1 (fun _ => rfl) (fun _ => rfl)
    (fun p _ => by simp only; linarith [one_le_lvl p])

lemma straight_distinct (n K : ℕ) : (straight n K).Distinct := by
  rw [distinct_iff]
  intro j u _ p p' h
  have h1 := congrArg Prod.fst h
  simp only [straight, mkStd, ← add_smul, sub_add_cancel, one_smul] at h1
  exact lvl_injective (neg_injective h1)

/-- **Without pieces or with one piece, the straight braid has the same closure.** -/
theorem deltaEquiv_straight_one (n : ℕ) :
    DeltaEquiv ((straight n 0).genClosure (straight_distinct n 0))
      ((straight n 1).genClosure (straight_distinct n 1)) := by
  have h2 : ∀ q : Fin n, 0 < lvl q / 2 := fun q => by linarith [one_le_lvl q]
  -- the extra point on the lower sides
  have E0 : ((straight n 0).genClosure (straight_distinct n 0)).dedges =
      edgeSet (fun i : Fin n × Fin 5 => rotV 0 1 0 (lvl i.1) i.2)
        (fun i : Fin n × Fin 5 => rotV 0 1 0 (lvl i.1) (i.2 + 1)) := by
    rw [genClosure_dedges _ 1]
    have hx : (straight n 0).x (Fin.last 0) = 0 := (straight n 0).x_zero
    rw [hx]
    ext e
    constructor
    · rintro ⟨⟨_, j⟩ | i, rfl⟩
      · exact j.elim0
      · exact ⟨i, rfl⟩
    · rintro ⟨i, rfl⟩
      exact ⟨Sum.inr i, rfl⟩
  have Es : EdgeSystem ℝ (fun i : Fin n × Fin 5 => rotV 0 1 0 (lvl i.1) i.2)
      (fun i : Fin n × Fin 5 => rotV 0 1 0 (lvl i.1) (i.2 + 1)) :=
  { inj := by
      rintro ⟨q, i⟩ ⟨q', j⟩ u v hu hv h
      have e := (rotV_flat (m := 0) (t := 0) (a := lvl q) one_pos i.isLt u).symm.trans
        ((by simp only at h; rw [h] : _ = _).trans
          (rotV_flat (m := 0) (t := 0) (a := lvl q') one_pos j.isLt v))
      obtain ⟨h1, h2, h3⟩ := GeomBraid.closureRect_injective le_rfl
        (by linarith [one_le_lvl q]) (by linarith [one_le_lvl q']) i.isLt j.isLt hu hv e
      exact ⟨Prod.ext (lvl_injective h1) (Fin.ext h2), h3⟩
    ends := by
      rintro ⟨q, i⟩
      by_cases hi : i.val < 4
      · exact ⟨(q, ⟨i + 1, by omega⟩), rfl⟩
      · refine ⟨(q, 0), ?_⟩
        have : i.val = 4 := by omega
        simp only [this]; simp [rotV]
    starts := by
      rintro ⟨q, i⟩
      by_cases hi : 0 < i.val
      · exact ⟨(q, ⟨i - 1, by omega⟩), by simp only [Nat.sub_add_cancel hi]⟩
      · refine ⟨(q, 4), ?_⟩
        have : i.val = 0 := by omega
        simp only [this]; simp [rotV] }
  obtain ⟨L', hd, hL'⟩ := Es.exists_refine E0 (fun i => if i.2.val = 0 then 1 else 0)
    (fun i j => if i.2.val = 0 then hexV (lvl i.1) (lvl i.1 / 2) (lvl i.1) j
      else rotV 0 1 0 (lvl i.1) (i.2 + j))
    (by
      rintro ⟨q, i⟩
      simp only
      split_ifs with hi
      · rw [hi]; rfl
      · rfl)
    (by
      rintro ⟨q, i⟩
      simp only
      split_ifs with hi
      · rw [hi]; simp [rotV, hexV, hexX, hexY]
      · rfl)
    (by
      rintro ⟨q, i⟩ j hj hj'
      simp only at hj' ⊢
      split_ifs at hj' ⊢ with hi
      · obtain rfl : j = 1 := by omega
        rw [hi]
        refine ⟨1 / 2, 1 / 2, by norm_num, by norm_num, by norm_num, ?_⟩
        ext x; fin_cases x <;> simp [rotV, hexV, hexX, hexY] <;> ring
      · omega)
  refine Relation.EqvGen.trans _ _ _ hd ?_
  -- the strip grows
  refine EdgeSystem.deltaEquiv_of_family
    (fun (θ : unitInterval) (i : Fin n × Fin 6) =>
      hexV (lvl i.1) ((1 - θ.1) * (lvl i.1 / 2) + θ.1) (lvl i.1 + θ.1) i.2)
    (fun (θ : unitInterval) (i : Fin n × Fin 6) =>
      hexV (lvl i.1) ((1 - θ.1) * (lvl i.1 / 2) + θ.1) (lvl i.1 + θ.1) (i.2 + 1))
    ?_ ?_ (fun θ => edgeSystem_hex
      (x := fun q => (1 - θ.1) * (lvl q / 2) + θ.1) θ.2.1 (fun q => ?_) (fun q => ?_)) ?_ ?_
  · rintro ⟨q, i⟩
    refine continuous_pi fun x => ?_
    fin_cases i <;> fin_cases x <;> simp [hexV, hexX, hexY] <;> fun_prop
  · rintro ⟨q, i⟩
    refine continuous_pi fun x => ?_
    fin_cases i <;> fin_cases x <;> simp [hexV, hexX, hexY] <;> fun_prop
  · obtain ⟨θ, h0, h1⟩ := θ
    have := one_le_lvl q
    simp only
    nlinarith
  · obtain ⟨θ, h0, h1⟩ := θ
    have := one_le_lvl q
    simp only
    nlinarith
  · rw [hL']
    ext e
    constructor
    · rintro ⟨⟨q, i⟩, j, hj, rfl⟩
      simp only at hj ⊢
      split_ifs at hj ⊢ with hi
      · interval_cases j
        · exact ⟨(q, 0), by simp⟩
        · exact ⟨(q, 1), by simp⟩
      · obtain rfl : j = 0 := by omega
        refine ⟨(q, ⟨i + 1, by omega⟩), ?_⟩
        fin_cases i
        · exact absurd rfl hi
        all_goals simp [hexV, hexX, hexY, rotV]
    · rintro ⟨⟨q, i⟩, rfl⟩
      fin_cases i
      · exact ⟨(q, 0), 0, by simp, by simp⟩
      · exact ⟨(q, 0), 1, by simp, by simp⟩
      · exact ⟨(q, 1), 0, by simp, by simp [hexV, hexX, hexY, rotV]⟩
      · exact ⟨(q, 2), 0, by simp, by simp [hexV, hexX, hexY, rotV]⟩
      · exact ⟨(q, 3), 0, by simp, by simp [hexV, hexX, hexY, rotV]⟩
      · exact ⟨(q, 4), 0, by simp, by simp [hexV, hexX, hexY, rotV]⟩
  · rw [genClosure_dedges _ 1]
    have hx : (straight n 1).x (Fin.last 1) = 1 := by simp [straight, mkStd]
    rw [hx]
    have hs : ∀ q : Fin n, ((straight n 1).stripS (q, 0), (straight n 1).stripT (q, 0)) =
        (hexV (lvl q) 1 (lvl q + 1) 0, hexV (lvl q) 1 (lvl q + 1) 1) := fun q => by
      simp [stripS, stripT, vtx, straight, mkStd, hexV, hexX, hexY]
    have hr : ∀ (q : Fin n) (j : Fin 5), (rotV 1 1 0 (lvl q) j, rotV 1 1 0 (lvl q) (j + 1)) =
        (hexV (lvl q) 1 (lvl q + 1) (j + 1), hexV (lvl q) 1 (lvl q + 1) (j + 1 + 1)) :=
      fun q j => by fin_cases j <;> simp [hexV, hexX, hexY, rotV, add_comm]
    ext e
    constructor
    · rintro ⟨⟨q, j⟩ | ⟨q, j⟩, rfl⟩
      · obtain rfl : j = 0 := Subsingleton.elim _ _
        exact ⟨(q, 0), by simpa using (hs q).symm⟩
      · exact ⟨(q, ⟨j + 1, by omega⟩), by simpa using (hr q j).symm⟩
    · rintro ⟨⟨q, i⟩, rfl⟩
      by_cases hi : i.val = 0
      · obtain rfl : i = 0 := Fin.ext hi
        exact ⟨Sum.inl (q, 0), by simpa using hs q⟩
      · refine ⟨Sum.inr (q, ⟨i - 1, by omega⟩), ?_⟩
        have := hr q ⟨i - 1, by omega⟩
        have e : i.val - 1 + 1 = i.val := Nat.sub_add_cancel (Nat.pos_of_ne_zero hi)
        simp only [e] at this
        show (rotV 1 1 0 (lvl q) (i.val - 1), rotV 1 1 0 (lvl q) (i.val - 1 + 1)) = _
        rw [e, this]
        simp

end GenBraid

/-! ## Padding a word -/

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure GenBraid

/-- **The word `w` followed by straight pieces**, `K` pieces in all. -/
noncomputable def padBraid (w : BraidWord n) (K : ℕ) (h : 2 * w.length ≤ K) : GenBraid n K :=
  mkStd (fun p j => wordPos w p j) (endPerm w) (fun p => (geomBraid w).pos_zero p)
    (fun p => wordPos_ge w p h) (fun _ _ => stripYZ_fst_le w _ _ _ ⟨le_rfl, zero_lt_one⟩)

lemma padBraid_eq_stutter (w : BraidWord n) (K : ℕ) (h : 2 * w.length ≤ K) (p : Fin n)
    (i : Fin (K + 1)) : (padBraid w K h).pos p i =
      (geomBraid w).pos p (stutIdx (2 * w.length) le_rfl (K - 2 * w.length)
        (Fin.cast (by omega) i)) := by
  show wordPos w p i = wordPos w p (stutIdx _ _ _ _).val
  rw [stutIdx_val, Fin.coe_cast]
  have := i.isLt
  split_ifs
  · rfl
  · rw [wordPos_ge w p (by omega), wordPos_ge w p le_rfl]
  · omega

lemma padBraid_distinct (w : BraidWord n) (K : ℕ) (h : 2 * w.length ≤ K) :
    (padBraid w K h).Distinct := by
  by_cases hw : w = []
  · subst hw
    rw [distinct_iff]
    have : (padBraid ([] : BraidWord n) K h).pos = (straight n K).pos := by
      funext p i
      exact wordPos_ge [] p (Nat.zero_le _)
    rw [this]
    exact (distinct_iff _).1 (straight_distinct n K)
  · have hl := List.length_pos_of_ne_nil hw
    obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le h
    rw [distinct_iff]
    have := distinctPos_stutter (geomBraid w) (geomBraid_distinct w) (by omega) (2 * w.length)
      le_rfl r
    intro j u hu p p' e
    refine this j u hu p p' ?_
    have e1 : 2 * w.length + r - 2 * w.length = r := by omega
    simp only [padBraid_eq_stutter] at e
    convert e using 4 <;>
      exact Fin.ext (by simp only [stutIdx_val, Fin.coe_cast, Fin.coe_castSucc, Fin.val_succ, e1])

/-- **Straight pieces after a word do not change its closure.** -/
theorem deltaEquiv_padBraid (w : BraidWord n) (K : ℕ) (h : 2 * w.length ≤ K) :
    DeltaEquiv (closureLink w) ((padBraid w K h).genClosure (padBraid_distinct w K h)) := by
  rw [closureLink_eq_genClosure]
  by_cases hw : w = []
  · subst hw
    have hpos : ∀ p i, (padBraid ([] : BraidWord n) K h).pos p i = (straight n K).pos p i :=
      fun p i => wordPos_ge [] p (Nat.zero_le _)
    have a : DeltaEquiv ((geomBraid ([] : BraidWord n)).genClosure (geomBraid_distinct _))
        ((straight n 0).genClosure (straight_distinct n 0)) :=
      deltaEquiv_of_pos_eq' (geomBraid ([] : BraidWord n)) (straight n 0) rfl
        (fun p _ => (wordPos_ge [] p (Nat.zero_le _)).symm) rfl _ _
    have b : DeltaEquiv ((straight n K).genClosure (straight_distinct n K))
        ((padBraid ([] : BraidWord n) K h).genClosure (padBraid_distinct _ K h)) :=
      deltaEquiv_of_pos_eq _ _ (funext fun p => funext fun i => (hpos p i).symm) rfl _ _
    refine Relation.EqvGen.trans _ _ _ a (Relation.EqvGen.trans _ _ _ ?_ b)
    cases K with
    | zero => exact Relation.EqvGen.refl _
    | succ K =>
      exact Relation.EqvGen.trans _ _ _ (deltaEquiv_straight_one n)
        (deltaEquiv_stutter' (straight n 1) (straight_distinct n 1) one_pos 0 (Nat.zero_le _) K
          (by omega) _ (straight_distinct n (K + 1)) (fun _ _ => rfl) rfl)
  · have hl := List.length_pos_of_ne_nil hw
    exact deltaEquiv_stutter' _ _ (by omega) (2 * w.length) le_rfl (K - 2 * w.length) (by omega)
      _ _ (padBraid_eq_stutter w K h) rfl

end GeomBraid

end QOU.MathlibExt.PL
