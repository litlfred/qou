/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.BandWord

set_option autoImplicit false

/-!
# Pulling a band straight

If the strands `a` and `b` of a tile pass over all the others, and the tile exchanges them, then the tile may be replaced, inside any
braid, by a straight band above the others (`closure_pull`). There are two straight-line motions: lift the two strands, keeping `y`; then
move them, and the strands below, to their final `y`. So every band word may be replaced by the tile of the band (`Band.closureLink_words`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set GeomBraid QOU.BraidKnot QOU.Knot.BraidClosure

variable {n : ℕ}

namespace Tile

/-- Two strands do not meet on piece `j`: either they do not change sides and one is above the other at a common `y`, or one is above the
other, and they have distinct `y` at a common height. -/
private def SepAt (P Q : ℕ → ℝ × ℝ) (j : ℕ) : Prop :=
  (∃ s : ℝ, 0 ≤ ((P j).1 - (Q j).1) * ((P (j + 1)).1 - (Q (j + 1)).1) ∧ ((P j).1 = (Q j).1 → 0 < s * ((P j).2 - (Q j).2)) ∧
    ((P (j + 1)).1 = (Q (j + 1)).1 → 0 < s * ((P (j + 1)).2 - (Q (j + 1)).2))) ∨
  (∃ s : ℝ, 0 ≤ s * ((P j).2 - (Q j).2) ∧ 0 ≤ s * ((P (j + 1)).2 - (Q (j + 1)).2) ∧
    0 < s * ((P j).2 - (Q j).2) + s * ((P (j + 1)).2 - (Q (j + 1)).2) ∧
    (s * ((P j).2 - (Q j).2) = 0 → (P j).1 ≠ (Q j).1) ∧ (s * ((P (j + 1)).2 - (Q (j + 1)).2) = 0 → (P (j + 1)).1 ≠ (Q (j + 1)).1))

private lemma SepAt.symm {P Q : ℕ → ℝ × ℝ} {j : ℕ} (h : SepAt P Q j) : SepAt Q P j := by
  have e : ∀ s x y : ℝ, -s * (y - x) = s * (x - y) := fun s x y => by ring
  rcases h with ⟨s, h1, h2, h3⟩ | ⟨s, h1, h2, h3, h4, h5⟩
  · refine .inl ⟨-s, by nlinarith, fun h => ?_, fun h => ?_⟩
    · rw [e]; exact h2 h.symm
    · rw [e]; exact h3 h.symm
  · refine .inr ⟨-s, ?_⟩
    rw [e, e]
    exact ⟨h1, h2, h3, fun h => (h4 h).symm, fun h => (h5 h).symm⟩

private lemma SepAt.ne {P Q : ℕ → ℝ × ℝ} {j : ℕ} (h : SepAt P Q j) {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) :
    (1 - u) • P j + u • P (j + 1) ≠ (1 - u) • Q j + u • Q (j + 1) := by
  intro e
  have e1 := congrArg Prod.fst e
  have e2 := congrArg Prod.snd e
  simp only [Prod.fst_add, Prod.smul_fst, Prod.snd_add, Prod.smul_snd, smul_eq_mul] at e1 e2
  clear e
  unfold SepAt at h
  obtain ⟨u0, u1⟩ := hu
  generalize (P j).1 = a at *; generalize (Q j).1 = b at *; generalize (P j).2 = c at *; generalize (Q j).2 = d at *
  generalize (P (j + 1)).1 = a' at *; generalize (Q (j + 1)).1 = b' at *; generalize (P (j + 1)).2 = c' at *
  generalize (Q (j + 1)).2 = d' at *
  rcases eq_or_lt_of_le u0 with rfl | u0'
  · have k1 : a = b := by linarith
    have k2 : c = d := by linarith
    subst k1 k2
    rcases h with ⟨s, -, h2, -⟩ | ⟨s, -, -, -, h4, -⟩
    · have := h2 rfl; simp at this
    · exact h4 (by simp) rfl
  rcases eq_or_lt_of_le u1 with rfl | u1'
  · have k1 : a' = b' := by linarith
    have k2 : c' = d' := by linarith
    subst k1 k2
    rcases h with ⟨s, -, -, h2⟩ | ⟨s, -, -, -, -, h4⟩
    · have := h2 rfl; simp at this
    · exact h4 (by simp) rfl
  have v0 : 0 < 1 - u := by linarith
  rcases h with ⟨s, h1, h2, h3⟩ | ⟨s, h1, h2, h3, -, -⟩
  · have k : (1 - u) * (a - b) = -(u * (a' - b')) := by linarith
    have k0 : a - b = 0 := by
      have : (1 - u) * (a - b) ^ 2 = -(u * ((a - b) * (a' - b'))) := by linear_combination (a - b) * k
      have h5 : (1 - u) * (a - b) ^ 2 ≤ 0 := by rw [this]; have := mul_nonneg u0 h1; linarith
      have h6 : (a - b) ^ 2 ≤ 0 := by
        by_contra hc
        have := mul_pos v0 (not_le.1 hc); linarith
      exact pow_eq_zero_iff (two_ne_zero) |>.1 (le_antisymm h6 (sq_nonneg _))
    have k1 : a' - b' = 0 := by
      rw [k0, mul_zero] at k
      have : u * (a' - b') = 0 := by linarith
      exact (mul_eq_zero.1 this).resolve_left u0'.ne'
    have l1 := mul_pos v0 (h2 (by linarith))
    have l2 := mul_pos u0' (h3 (by linarith))
    have : (1 - u) * (s * (c - d)) + u * (s * (c' - d')) = 0 := by linear_combination s * e2
    linarith
  · have : (1 - u) * (s * (c - d)) + u * (s * (c' - d')) = 0 := by linear_combination s * e2
    have l1 := mul_nonneg v0.le h1
    have l2 := mul_nonneg u0 h2
    have l3 : s * (c - d) = 0 := (mul_eq_zero.1 (by linarith : (1 - u) * (s * (c - d)) = 0)).resolve_left v0.ne'
    have l4 : s * (c' - d') = 0 := (mul_eq_zero.1 (by linarith : u * (s * (c' - d')) = 0)).resolve_left u0'.ne'
    linarith

/-- The strands `a` and `b` against each other, against the others, and the others in their order. -/
private lemma apart_of (t : Tile n) (a b : Fin n) (h1 : ∀ j < t.K, SepAt (t.pos a) (t.pos b) j)
    (h2 : ∀ c, c = a ∨ c = b → ∀ p, p ≠ a → p ≠ b → ∀ j < t.K, SepAt (t.pos c) (t.pos p) j)
    (h3 : ∀ p p', p ≠ a → p ≠ b → p' ≠ a → p' ≠ b → p < p' → ∀ j, (t.pos p' j).1 < (t.pos p j).1) : t.Apart := by
  intro j hj u hu p p' e
  by_contra hne
  refine SepAt.ne (P := t.pos p) (Q := t.pos p') (j := j) ?_ hu e
  have o : ∀ {p p'}, p ≠ a → p ≠ b → p' ≠ a → p' ≠ b → p < p' → SepAt (t.pos p) (t.pos p') j := fun k1 k2 k3 k4 h => by
    have l1 := h3 _ _ k1 k2 k3 k4 h j; have l2 := h3 _ _ k1 k2 k3 k4 h (j + 1)
    exact .inl ⟨0, (mul_pos (by linarith) (by linarith)).le, fun h => absurd h l1.ne', fun h => absurd h l2.ne'⟩
  by_cases pa : p = a
  · by_cases pb' : p' = b
    · rw [pa, pb']; exact h1 j hj
    · exact h2 p (.inl pa) p' (fun h => hne (pa.trans h.symm)) pb' j hj
  by_cases pb : p = b
  · by_cases pa' : p' = a
    · rw [pb, pa']; exact (h1 j hj).symm
    · exact h2 p (.inr pb) p' pa' (fun h => hne (pb.trans h.symm)) j hj
  by_cases pa' : p' = a
  · exact (h2 p' (.inl pa') p pa pb j hj).symm
  by_cases pb' : p' = b
  · exact (h2 p' (.inr pb') p pa pb j hj).symm
  rcases lt_or_gt_of_ne hne with h | h
  · exact o pa pb pa' pb' h
  · exact (o pa' pb' pa pb h).symm

/-- Two strands of which one is above the other at the inner breakpoints. -/
private lemma sepAt_height (t : Tile n) (hK : 2 ≤ t.K) {p q : Fin n} (hpq : p ≠ q) (s : ℝ)
    (h : ∀ i, 0 < i → i < t.K → 0 < s * ((t.pos p i).2 - (t.pos q i).2)) {j : ℕ} (hj : j < t.K) : SepAt (t.pos p) (t.pos q) j := by
  have e : ∀ i, i = 0 ∨ t.K ≤ i → s * ((t.pos p i).2 - (t.pos q i).2) = 0 ∧ (t.pos p i).1 ≠ (t.pos q i).1 := by
    rintro i (rfl | hi)
    · rw [t.pos_zero, t.pos_zero]; exact ⟨by simp, fun h => hpq (lvl_injective (neg_injective h))⟩
    · rw [t.pos_last _ _ hi, t.pos_last _ _ hi]
      exact ⟨by simp, fun h => hpq (t.perm.injective (lvl_injective (neg_injective h)))⟩
  have f : ∀ i, 0 ≤ s * ((t.pos p i).2 - (t.pos q i).2) ∧ (s * ((t.pos p i).2 - (t.pos q i).2) = 0 → (t.pos p i).1 ≠ (t.pos q i).1) := by
    intro i
    by_cases hi : i = 0 ∨ t.K ≤ i
    · exact ⟨(e i hi).1.ge, fun _ => (e i hi).2⟩
    · have := h i (by omega) (by omega)
      exact ⟨this.le, fun h0 => absurd h0 this.ne'⟩
  refine .inr ⟨s, (f j).1, (f (j + 1)).1, ?_, (f j).2, (f (j + 1)).2⟩
  rcases Nat.eq_zero_or_pos j with rfl | h0
  · have := h 1 one_pos (by omega); have := (f 0).1; simp only [Nat.zero_add]; linarith
  · have := h j h0 hj; have := (f (j + 1)).1; linarith

/-- The strands of the tile of a band do not meet. -/
theorem bandTile_apart {a b : Fin n} (hab : a ≠ b) {α β : ℝ} (h1 : α ≠ 0) (h2 : β ≠ 0) (h3 : α ≠ β) : (bandTile a b α β).Apart := by
  have K2 : (bandTile a b α β).K = 2 := rfl
  have pa : (bandTile a b α β).pos a 1 = (-(lvl a + lvl b) / 2, α) := by simp [bandTile]
  have pb : (bandTile a b α β).pos b 1 = (-(lvl a + lvl b) / 2, β) := by simp [bandTile, hab.symm]
  have po : ∀ p, p ≠ a → p ≠ b → ∀ j, (bandTile a b α β).pos p j = (-lvl p, 0) := fun p k1 k2 j => by
    simp only [bandTile, if_neg k1, if_neg k2, Equiv.swap_apply_of_ne_of_ne k1 k2, ite_self]
  refine apart_of _ a b (fun j hj => sepAt_height _ le_rfl hab (α - β) (fun i i0 i1 => ?_) hj) (fun c hc p k1 k2 j hj => ?_)
    fun p p' k1 k2 k3 k4 h j => ?_
  · obtain rfl : i = 1 := by omega
    rw [pa, pb]; exact mul_self_pos.2 (sub_ne_zero.2 h3)
  · have cp : c ≠ p := by rcases hc with rfl | rfl; exacts [k1.symm, k2.symm]
    refine sepAt_height _ le_rfl cp (if c = a then α else β) (fun i i0 i1 => ?_) hj
    obtain rfl : i = 1 := by omega
    rw [po p k1 k2]
    rcases hc with rfl | rfl
    · rw [pa, if_pos rfl, sub_zero]; exact mul_self_pos.2 h1
    · rw [pb, if_neg hab.symm, sub_zero]; exact mul_self_pos.2 h2
  · rw [po p k1 k2, po p' k3 k4]
    have : (p.val : ℝ) < p'.val := by exact_mod_cast h
    simp only [lvl]; linarith

/-- The two strands lifted. -/
private noncomputable def lift (t : Tile n) (a b : Fin n) (e : ℝ) : Tile n where
  K := t.K
  pos p j := ((t.pos p j).1, if j = 0 ∨ t.K ≤ j then (t.pos p j).2 else if p = a then 2 + e else if p = b then 2 - e else (t.pos p j).2)
  perm := t.perm
  pos_zero p := by rw [if_pos (.inl rfl), t.pos_zero]
  pos_last p j h := by rw [if_pos (.inr h), t.pos_last p j h]
  pos_le p j := t.pos_le p j

/-- The straight band with repeated breakpoints. -/
private noncomputable def flatBand (a b : Fin n) (e : ℝ) (r : ℕ) : Tile n where
  K := 2 + r
  pos p j := (bandTile a b (2 + e) (2 - e)).pos p (if j ≤ 1 then j else if j ≤ 1 + r then 1 else j - r)
  perm := Equiv.swap a b
  pos_zero p := by rw [if_pos (Nat.zero_le _)]; exact (bandTile a b _ _).pos_zero p
  pos_last p j h := by
    rw [if_neg (by omega), if_neg (by omega)]; exact (bandTile a b _ _).pos_last p _ (by show 2 ≤ _; omega)
  pos_le p j := (bandTile a b _ _).pos_le p _

private lemma line_apart_one {s t : Tile n} {hK : t.K = s.K} {hp : t.perm = s.perm} (h : ∀ r hr, (line s t hK hp r hr).Apart) :
    t.Apart := by
  intro j hj u hu p p' e
  refine h 1 ⟨zero_le_one, le_rfl⟩ j (hK ▸ hj) u hu p p' ?_
  simpa only [line, sub_self, zero_smul, one_smul, zero_add] using e

set_option maxHeartbeats 1000000 in
/-- **Pulling a band straight.** -/
theorem closure_pull (u v : Tile n) {t : Tile n} {a b : Fin n} {e : ℝ} (hab : a ≠ b) (he : e = 1 ∨ e = -1) (hK : 2 ≤ t.K)
    (hp : t.perm = Equiv.swap a b) (ho : t.Over a b e) (hu : u.Apart) (hv : v.Apart) (h1 : (u * t * v).Apart)
    (h2 : (u * bandTile a b (2 + e) (2 - e) * v).Apart) :
    DeltaEquiv ((u * t * v).closure h1) ((u * bandTile a b (2 + e) (2 - e) * v).closure h2) := by
  have ee : e * e = 1 := by rcases he with rfl | rfl <;> norm_num
  have e2 : (1 ≤ 2 + e ∧ 1 ≤ 2 - e) := by rcases he with rfl | rfl <;> norm_num
  obtain ⟨r, hr⟩ := Nat.exists_eq_add_of_le hK
  -- the heights of the lifted strands
  have la : ∀ i, 0 < i → i < t.K → (lift t a b e).pos a i = ((t.pos a i).1, 2 + e) := fun i h h' => by
    simp only [lift, if_true, if_neg (show ¬ (i = 0 ∨ t.K ≤ i) by omega)]
  have lb : ∀ i, 0 < i → i < t.K → (lift t a b e).pos b i = ((t.pos b i).1, 2 - e) := fun i h h' => by
    simp only [lift, if_true, if_neg hab.symm, if_neg (show ¬ (i = 0 ∨ t.K ≤ i) by omega)]
  have lo : ∀ p, p ≠ a → p ≠ b → ∀ i, (lift t a b e).pos p i = t.pos p i := fun p k1 k2 i => by
    simp only [lift, if_neg k1, if_neg k2, ite_self]
  have le : ∀ p i, (i = 0 ∨ t.K ≤ i) → (lift t a b e).pos p i = t.pos p i := fun p i h => by simp only [lift, if_pos h]
  have ly : ∀ p i, ((lift t a b e).pos p i).1 = (t.pos p i).1 := fun _ _ => rfl
  -- the straight band
  have fa : ∀ i, 0 < i → i < t.K → ((flatBand a b e r).pos a i).2 = 2 + e := fun i h h' => by
    have : (if i ≤ 1 then i else if i ≤ 1 + r then 1 else i - r) = 1 := by split_ifs <;> omega
    simp only [flatBand, this]; simp [bandTile]
  have fb : ∀ i, 0 < i → i < t.K → ((flatBand a b e r).pos b i).2 = 2 - e := fun i h h' => by
    have : (if i ≤ 1 then i else if i ≤ 1 + r then 1 else i - r) = 1 := by split_ifs <;> omega
    simp only [flatBand, this]; simp [bandTile, hab.symm]
  have fo : ∀ p, p ≠ a → p ≠ b → ∀ i, (flatBand a b e r).pos p i = (-lvl p, 0) := fun p k1 k2 i => by
    simp only [flatBand, bandTile, if_neg k1, if_neg k2, Equiv.swap_apply_of_ne_of_ne k1 k2, ite_self]
  have m1 : ∀ x hx, (line t (lift t a b e) rfl rfl x hx).Apart := by
    intro x hx
    obtain ⟨x0, x1⟩ := hx
    have y : ∀ p i, ((line t (lift t a b e) rfl rfl x ⟨x0, x1⟩).pos p i).1 = (t.pos p i).1 := fun p i => by
      simp only [line, Prod.fst_add, Prod.smul_fst, smul_eq_mul, ly]; ring
    have z : ∀ p i, ((line t (lift t a b e) rfl rfl x ⟨x0, x1⟩).pos p i).2 = (1 - x) * (t.pos p i).2 + x * ((lift t a b e).pos p i).2 :=
      fun p i => rfl
    have pr : ∀ i, (t.pos a i).1 = (t.pos b i).1 → 0 < e * (((line t (lift t a b e) rfl rfl x ⟨x0, x1⟩).pos a i).2 -
        ((line t (lift t a b e) rfl rfl x ⟨x0, x1⟩).pos b i).2) := fun i h => by
      have A := ho.pair_over i h
      have B : 0 < e * (((lift t a b e).pos a i).2 - ((lift t a b e).pos b i).2) := by
        by_cases hi : i = 0 ∨ t.K ≤ i
        · rw [le _ _ hi, le _ _ hi]; exact A
        · rw [la i (by omega) (by omega), lb i (by omega) (by omega)]; simp only; nlinarith
      rw [z, z]
      rcases eq_or_lt_of_le x0 with rfl | x0
      · linarith
      · nlinarith [mul_pos x0 B, mul_nonneg (sub_nonneg.2 x1) A.le]
    have ot : ∀ c, c = a ∨ c = b → ∀ p, p ≠ a → p ≠ b → ∀ i, (t.pos c i).1 = (t.pos p i).1 →
        0 < (1 : ℝ) * (((line t (lift t a b e) rfl rfl x ⟨x0, x1⟩).pos c i).2 - ((line t (lift t a b e) rfl rfl x ⟨x0, x1⟩).pos p i).2) := by
      intro c hc p k1 k2 i h
      have A := ho.above c hc p k1 k2 i h
      have B : (t.pos c i).2 ≤ ((lift t a b e).pos c i).2 := by
        by_cases hi : i = 0 ∨ t.K ≤ i
        · rw [le _ _ hi]
        · have := ho.le_one c hc i
          rcases hc with rfl | rfl
          · rw [la i (by omega) (by omega)]; simp only; linarith
          · rw [lb i (by omega) (by omega)]; simp only; linarith
      rw [z, z, lo p k1 k2]
      nlinarith [mul_nonneg x0 (sub_nonneg.2 B)]
    refine apart_of _ a b (fun j _ => .inl ⟨e, ?_, ?_, ?_⟩) (fun c hc p k1 k2 j _ => .inl ⟨1, ?_, ?_, ?_⟩) fun p p' k1 k2 k3 k4 h j => ?_
    · rw [y, y, y, y]; exact ho.pair_side j
    · rw [y, y]; exact pr j
    · rw [y, y]; exact pr (j + 1)
    · rw [y, y, y, y]; exact ho.side c hc p k1 k2 j
    · rw [y, y]; exact ot c hc p k1 k2 j
    · rw [y, y]; exact ot c hc p k1 k2 (j + 1)
    · rw [y, y]; exact ho.other_y p p' k1 k2 k3 k4 h j
  have fK : (flatBand a b e r).K = (lift t a b e).K := hr.symm
  have fp : (flatBand a b e r).perm = (lift t a b e).perm := hp.symm
  have m2 : ∀ x hx, (line (lift t a b e) (flatBand a b e r) fK fp x hx).Apart := by
    intro x hx
    obtain ⟨x0, x1⟩ := hx
    set X := line (lift t a b e) (flatBand a b e r) fK fp x ⟨x0, x1⟩ with hX
    have za : ∀ i, 0 < i → i < t.K → (X.pos a i).2 = 2 + e := fun i h h' => by
      show (1 - x) * ((lift t a b e).pos a i).2 + x * ((flatBand a b e r).pos a i).2 = _
      rw [la i h h', fa i h h']; ring
    have zb : ∀ i, 0 < i → i < t.K → (X.pos b i).2 = 2 - e := fun i h h' => by
      show (1 - x) * ((lift t a b e).pos b i).2 + x * ((flatBand a b e r).pos b i).2 = _
      rw [lb i h h', fb i h h']; ring
    have zo : ∀ p, p ≠ a → p ≠ b → ∀ i, (X.pos p i).2 ≤ 0 := fun p k1 k2 i => by
      show (1 - x) * ((lift t a b e).pos p i).2 + x * ((flatBand a b e r).pos p i).2 ≤ _
      rw [lo p k1 k2, fo p k1 k2]
      have := ho.other_z p k1 k2 i
      nlinarith
    refine apart_of X a b (fun j hj => sepAt_height X hK hab e (fun i i0 i1 => ?_) hj)
      (fun c hc p k1 k2 j hj => sepAt_height X hK ?_ 1 (fun i i0 i1 => ?_) hj) fun p p' k1 k2 k3 k4 h j => ?_
    · rw [za i i0 i1, zb i i0 i1]; nlinarith
    · rcases hc with rfl | rfl; exacts [k1.symm, k2.symm]
    · have := zo p k1 k2 i
      rcases hc with rfl | rfl
      · rw [za i i0 i1]; linarith
      · rw [zb i i0 i1]; linarith
    · show (1 - x) * ((lift t a b e).pos p' j).1 + x * ((flatBand a b e r).pos p' j).1 <
        (1 - x) * ((lift t a b e).pos p j).1 + x * ((flatBand a b e r).pos p j).1
      rw [lo p k1 k2, fo p k1 k2, lo p' k3 k4, fo p' k3 k4]
      have A := ho.other_y p p' k1 k2 k3 k4 h j
      have B : (p.val : ℝ) < p'.val := by exact_mod_cast h
      simp only [lvl]
      rcases eq_or_lt_of_le x0 with rfl | x0
      · linarith
      · nlinarith [mul_pos x0 (sub_pos.2 B), mul_nonneg (sub_nonneg.2 x1) (sub_nonneg.2 A.le)]
  have q1 : (u * lift t a b e * v).Apart := (hu.mul (line_apart_one m1)).mul hv
  have q2 : (u * flatBand a b e r * v).Apart := (hu.mul (line_apart_one m2)).mul hv
  have s1 := closure_linear u v (s := t) (t := lift t a b e) rfl rfl m1 hu hv h1 q1
  have s2 := closure_linear u v (s := lift t a b e) (t := flatBand a b e r) fK fp m2 hu hv q1 q2
  have s3 := closure_stutter u v (s := flatBand a b e r) (t := bandTile a b (2 + e) (2 - e)) 1 r (by show 1 ≤ 2; norm_num) rfl rfl
    (fun _ _ => rfl) q2 h2
  exact .trans _ _ _ s1 (.trans _ _ _ s2 s3)

end Tile

/-! ## Lists of bands -/

/-- **A band** between the strand positions `g` and `g + d + 1`, with the sign of its crossing. -/
structure Band (n : ℕ) where
  /-- The first strand position. -/
  g : ℕ
  /-- The number of strand positions strictly between the two. -/
  d : ℕ
  lt : g + d + 1 < n
  /-- The sign. -/
  positive : Bool

namespace Band

/-- The first strand position. -/
def lo (β : Band n) : Fin n := ⟨β.g, by have := β.lt; omega⟩
/-- The second strand position. -/
def hi (β : Band n) : Fin n := ⟨β.g + β.d + 1, β.lt⟩
/-- The word `σ_g ⋯ σ_{h-1}^{±1} ⋯ σ_g⁻¹`. -/
def word (β : Band n) : BraidWord n := bandWord β.positive β.d β.g β.lt
/-- The sign as a number. -/
noncomputable def sgn (β : Band n) : ℝ := if β.positive then 1 else -1
/-- The height of the middle of the band. -/
noncomputable def height (β : Band n) : ℝ := if β.d = 0 then 0 else 2
/-- The straight band. -/
noncomputable def tile (β : Band n) : Tile n := bandTile β.lo β.hi (β.height + β.sgn) (β.height - β.sgn)

lemma sgn_or (β : Band n) : β.sgn = 1 ∨ β.sgn = -1 := by unfold sgn; split_ifs; exacts [.inl rfl, .inr rfl]

lemma lo_ne_hi (β : Band n) : β.lo ≠ β.hi := fun h => by have := congrArg Fin.val h; simp only [lo, hi] at this; omega

lemma tile_apart (β : Band n) : β.tile.Apart := by
  have h1 : β.height = 0 ∨ β.height = 2 := by unfold height; split_ifs; exacts [.inl rfl, .inr rfl]
  refine Tile.bandTile_apart β.lo_ne_hi ?_ ?_ ?_ <;> rcases h1 with h | h <;> rcases β.sgn_or with k | k <;> rw [h, k] <;> norm_num

/-- **The word of a band may be replaced by the straight band.** -/
theorem closure_band (u v : Tile n) (β : Band n) (hu : u.Apart) (hv : v.Apart) :
    DeltaEquiv ((u * wordTile β.word * v).closure ((hu.mul (wordTile_apart _)).mul hv))
      ((u * β.tile * v).closure ((hu.mul β.tile_apart).mul hv)) := by
  obtain ⟨g, d, h, e⟩ := β
  rcases d with _ | d
  · have : wordTile (Band.word ⟨g, 0, h, e⟩) = Band.tile ⟨g, 0, h, e⟩ := by
      refine (wordTile_single _).trans ?_
      simp only [tile, height, if_true, zero_add, zero_sub]; rfl
    have k : ∀ (s t : Tile n) (hs : s.Apart) (ht : t.Apart), s = t → DeltaEquiv (s.closure hs) (t.closure ht) := by
      rintro s _ hs ht rfl; exact .refl _
    exact k _ _ _ _ (by rw [this])
  · obtain ⟨h1, h2⟩ := over_bandWord e (d + 1) g h
    have k : Band.tile ⟨g, d + 1, h, e⟩ = bandTile (lo ⟨g, d + 1, h, e⟩) (hi ⟨g, d + 1, h, e⟩) (2 + if e then 1 else -1) (2 - if e then 1 else -1) := by
      simp only [tile, height, if_neg (Nat.succ_ne_zero d)]; rfl
    have := Tile.closure_pull u v (lo_ne_hi ⟨g, d + 1, h, e⟩) (e := if e then 1 else -1) (sgn_or ⟨g, d + 1, h, e⟩)
      (by show 2 ≤ 2 * _; rw [length_bandWord]; omega) h1 h2 hu hv ((hu.mul (wordTile_apart _)).mul hv)
      (k ▸ (hu.mul (tile_apart ⟨g, d + 1, h, e⟩)).mul hv)
    have e' : ∀ (s t : Tile n) (hs : s.Apart) (ht : t.Apart), s = t → DeltaEquiv (s.closure hs) (t.closure ht) := by
      rintro s _ hs ht rfl; exact .refl _
    exact .trans _ _ _ this (e' _ _ _ _ (by rw [k]))

/-- The tile of a list of bands. -/
noncomputable def tiles (l : List (Band n)) : Tile n := (l.map tile).prod

/-- The word of a list of bands. -/
def words (l : List (Band n)) : BraidWord n := l.flatMap word

lemma tiles_apart (l : List (Band n)) : (tiles l).Apart := by
  induction l with
  | nil => exact Tile.apart_one
  | cons β l ih => rw [tiles, List.map_cons, List.prod_cons]; exact β.tile_apart.mul ih

private lemma closure_words (l : List (Band n)) : ∀ (u : Tile n) (hu : u.Apart),
    DeltaEquiv ((u * wordTile (words l)).closure (hu.mul (wordTile_apart _))) ((u * tiles l).closure (hu.mul (tiles_apart l))) := by
  have k : ∀ {s t s' t' : Tile n} {hs : s.Apart} {ht : t.Apart} (e : s = s') (e' : t = t'),
      DeltaEquiv (s'.closure (e ▸ hs)) (t'.closure (e' ▸ ht)) → DeltaEquiv (s.closure hs) (t.closure ht) := by
    rintro s t _ _ hs ht rfl rfl h; exact h
  induction l with
  | nil =>
    intro u hu
    have : wordTile (words ([] : List (Band n))) = tiles [] := by
      refine Tile.ext rfl ?_ rfl
      funext p j
      exact (wordTile []).pos_last p j (Nat.zero_le _)
    refine k (by rw [this]) rfl (.refl _)
  | cons β l ih =>
    intro u hu
    have e1 : u * wordTile (words (β :: l)) = u * wordTile β.word * wordTile (words l) := by
      rw [mul_assoc, ← wordTile_append]; rfl
    have e2 : u * tiles (β :: l) = u * β.tile * tiles l := by
      rw [mul_assoc]; simp only [tiles, List.map_cons, List.prod_cons]
    exact k e1 e2 (.trans _ _ _ (closure_band u _ β hu (wordTile_apart _)) (ih _ (hu.mul β.tile_apart)))

/-- **The closure of the word of a list of bands is the closure of the straight bands.** -/
theorem closureLink_words (l : List (Band n)) : DeltaEquiv (closureLink (words l)) ((tiles l).closure (tiles_apart l)) := by
  have k : ∀ {s t s' t' : Tile n} {hs : s.Apart} {ht : t.Apart} (e : s = s') (e' : t = t'),
      DeltaEquiv (s'.closure (e ▸ hs)) (t'.closure (e' ▸ ht)) → DeltaEquiv (s.closure hs) (t.closure ht) := by
    rintro s t _ _ hs ht rfl rfl h; exact h
  exact .trans _ _ _ (closureLink_tile _) (k (one_mul _).symm (one_mul _).symm (closure_words l 1 Tile.apart_one))

end Band

end QOU.MathlibExt.PL
