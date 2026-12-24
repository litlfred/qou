/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.SeifertSurface
import QOU.BraidsAndKnots.GenBraid.BandIsotopy

set_option autoImplicit false

/-!
# The surface of a list of bands

A list of `m` bands between strand positions of `n` strands gives an embedded oriented surface: `n` nested cones, joined by the bands. Its
boundary is, up to Δ-equivalence, the closure of the product of the conjugates `σ_g ⋯ σ_{h-1}^{±1} ⋯ σ_g⁻¹` (`Band.surface`), and its Euler
characteristic is `n - m`. So `2 g = 2 - n + m - μ` bounds the Seifert genus of the closure, for `μ` components and connected bands
(`Band.seifertGenus_words_le`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open QOU.BraidKnot QOU.Knot.BraidClosure Seifert GeomBraid

variable {n : ℕ}

/-- An arc of the closure is the boundary edge of its level. -/
lemma bd_arc_of {m : ℕ} (D : Crossings n m) (q : Fin n) (j : Fin 5) :
    (D.pos (D.bd (q, ⟨2 * m + j.val, by omega⟩)).1,
      D.pos (D.bd (q, ⟨2 * m + j.val, by omega⟩)).2) =
    (GenBraid.rotV m 1 0 (lvl q) j, GenBraid.rotV m 1 0 (lvl q) (j + 1)) := by
  have e : D.bd (q, ⟨2 * m + j.val, by omega⟩) =
      (rim q ⟨2 * m + j.val, by omega⟩, rim q (⟨2 * m + j.val, by omega⟩ + 1)) := by
    unfold Crossings.bd; rw [dif_neg (by simp only; omega)]
  have h : ¬ 2 * m + j.val < 2 * m := by omega
  have hx : (flat n m).x (Fin.last (2 * m)) = m := by simp [flat]
  rw [e]
  refine Prod.ext ?_ ?_
  · show rimPt q _ = _
    unfold rimPt
    rw [(flat n m).pt_arc q h, hx, Nat.add_sub_cancel_left]
    fin_cases j <;> ext i <;> fin_cases i <;> simp [closureRect, GenBraid.rotV, flat]
  · show rimPt q (_ + 1) = _
    rw [rimPt_succ, (flat n m).pt_arc q h, hx, Nat.add_sub_cancel_left]
    fin_cases j <;> ext i <;> fin_cases i <;> simp [closureRect, GenBraid.rotV, flat] <;> ring

namespace Band

variable (l : List (Band n))

/-- The bands as crossings of the surface. -/
noncomputable def crossings : Crossings n l.length where
  g s := (l.get s).g
  h s := (l.get s).g + (l.get s).d + 1
  hgh s := by omega
  hh s := (l.get s).lt
  sg s := (l.get s).sgn
  hsg s := (l.get s).sgn_or
  z s := (l.get s).height
  hz s := by
    unfold height
    split_ifs with h
    · exact .inl ⟨rfl, by rw [h]⟩
    · exact .inr (by norm_num)

lemma tiles_K : (tiles l).K = 2 * l.length := by
  induction l with
  | nil => rfl
  | cons β l ih =>
    have : (tiles (β :: l)).K = 2 + (tiles l).K := by simp only [tiles, List.map_cons, List.prod_cons]; rfl
    rw [this, ih, List.length_cons]; ring

/-- The positions of the strands at the breakpoints of band `s`. -/
lemma tiles_pos : ∀ (l : List (Band n)) (s : ℕ) (hs : s < l.length) (b : ℕ) (_ : b ≤ 2) (p : Fin n),
    (tiles l).pos p (2 * s + b) = (l[s]).tile.pos ((tiles (l.take s)).perm p) b := by
  intro l
  induction l with
  | nil => intro s hs; simp at hs
  | cons β l ih =>
    intro s hs b hb p
    have e : ∀ l : List (Band n), tiles (β :: l) = β.tile * tiles l := fun l => by simp only [tiles, List.map_cons, List.prod_cons]
    rw [e]
    rcases s with _ | s
    · rw [Tile.mul_pos_le _ _ (by show _ ≤ 2; omega)]; simp only [Nat.mul_zero, Nat.zero_add]; rfl
    · have : 2 * (s + 1) + b = β.tile.K + (2 * s + b) := by show _ = 2 + _; ring
      rw [this, Tile.mul_pos_add, ih s (by simpa using hs) b hb, List.take_succ_cons, e]; rfl

lemma crossings_lo (s : Fin l.length) : (crossings l).lo s = (l.get s).lo := rfl
lemma crossings_hi (s : Fin l.length) : (crossings l).hi s = (l.get s).hi := rfl

/-- A half piece of a band is the boundary edge of its level. -/
lemma bd_strip (s : Fin l.length) (q : Fin n) (b : Fin 2) :
    ((crossings l).pos ((crossings l).bd (if b = 0 then q else (l.get s).tile.perm q, Crossings.col s b.castSucc)).1,
      (crossings l).pos ((crossings l).bd (if b = 0 then q else (l.get s).tile.perm q, Crossings.col s b.castSucc)).2) =
    (![(s.val : ℝ) + b.val / 2, ((l.get s).tile.pos q b.val).1, ((l.get s).tile.pos q b.val).2],
      ![(s.val : ℝ) + (b.val + 1) / 2, ((l.get s).tile.pos q (b.val + 1)).1, ((l.get s).tile.pos q (b.val + 1)).2]) := by
  set D := crossings l with hD
  set β := l.get s with hβ
  obtain ⟨e0, e1, e2, e3⟩ := D.bd_eval s
  have v : ∀ {a b c a' b' c' : ℝ}, a = a' → b = b' → c = c' → ![a, b, c] = ![a', b', c'] := by rintro _ _ _ _ _ _ rfl rfl rfl; rfl
  have hne := β.lo_ne_hi
  have L : lvl β.lo = (β.g : ℝ) + 1 := rfl
  have H : lvl β.hi = (β.g : ℝ) + 1 + (β.d + 1) := by
    show ((β.g + β.d + 1 : ℕ) : ℝ) + 1 = _; push_cast; ring
  have slo : β.tile.perm β.lo = β.hi := Equiv.swap_apply_left _ _
  have shi : β.tile.perm β.hi = β.lo := Equiv.swap_apply_right _ _
  have P0 : ∀ q, β.tile.pos q 0 = (-lvl q, 0) := β.tile.pos_zero
  have P2 : ∀ q, β.tile.pos q 2 = (-lvl (β.tile.perm q), 0) := fun q => β.tile.pos_last q 2 le_rfl
  have P1l : β.tile.pos β.lo 1 = (-(lvl β.lo + lvl β.hi) / 2, β.height + β.sgn) := by simp [tile, bandTile]
  have P1h : β.tile.pos β.hi 1 = (-(lvl β.lo + lvl β.hi) / 2, β.height - β.sgn) := by simp [tile, bandTile, hne.symm]
  have go : ∀ {x : Fin n × Fin (2 * l.length + 5)} {a c : Fin 8} {A B : ℝ × ℝ} {k : ℕ}, D.bd x = (D.loc s a, D.loc s c) →
      Crossings.X a = k / 2 → Crossings.X c = (k + 1) / 2 →
      A = (-((β.g : ℝ) + 1) - (β.d + 1) * Crossings.Y a, β.height * Crossings.W a + β.sgn * Crossings.Z a) →
      B = (-((β.g : ℝ) + 1) - (β.d + 1) * Crossings.Y c, β.height * Crossings.W c + β.sgn * Crossings.Z c) →
      (D.pos (D.bd x).1, D.pos (D.bd x).2) = (![(s.val : ℝ) + k / 2, A.1, A.2], ![(s.val : ℝ) + (k + 1) / 2, B.1, B.2]) := by
    have hd : (D.h s : ℝ) - D.g s = β.d + 1 := by
      show ((β.g + β.d + 1 : ℕ) : ℝ) - (β.g : ℝ) = _; push_cast; ring
    rintro x a c _ _ k e h1 h2 rfl rfl
    rw [e]
    simp only [Crossings.pos_loc, h1, h2, hd]
    rfl
  by_cases h1 : q = β.lo
  · subst h1
    fin_cases b
    · refine go (k := (0 : ℕ)) e0 (by simp [Crossings.X]) (by simp [Crossings.X]) ?_ ?_
      · refine (P0 _).trans (Prod.ext ?_ ?_) <;> simp [Crossings.Y, Crossings.Z, Crossings.W, L]
      · refine P1l.trans (Prod.ext ?_ ?_) <;> simp [Crossings.Y, Crossings.Z, Crossings.W, L, H]
        ring
    · have e : ((if (1 : Fin 2) = 0 then β.lo else β.tile.perm β.lo), Crossings.col s (Fin.castSucc (1 : Fin 2))) =
          (D.hi s, Crossings.col s 1) := by rw [if_neg (by decide), slo]; rfl
      refine go (k := (1 : ℕ)) ((congrArg D.bd e).trans e3) (by simp [Crossings.X]) (by simp [Crossings.X]) ?_ ?_
      · refine P1l.trans (Prod.ext ?_ ?_) <;> simp [Crossings.Y, Crossings.Z, Crossings.W, L, H]
        ring
      · refine (P2 _).trans (Prod.ext ?_ ?_) <;> simp [Crossings.Y, Crossings.Z, Crossings.W, slo, H]
        ring
  by_cases h2 : q = β.hi
  · subst h2
    fin_cases b
    · refine go (k := (0 : ℕ)) e2 (by simp [Crossings.X]) (by simp [Crossings.X]) ?_ ?_
      · refine (P0 _).trans (Prod.ext ?_ ?_) <;> simp [Crossings.Y, Crossings.Z, Crossings.W, H]
        ring
      · refine P1h.trans (Prod.ext ?_ ?_) <;> simp [Crossings.Y, Crossings.Z, Crossings.W, L, H] <;> ring
    · have e : ((if (1 : Fin 2) = 0 then β.hi else β.tile.perm β.hi), Crossings.col s (Fin.castSucc (1 : Fin 2))) =
          (D.lo s, Crossings.col s 1) := by rw [if_neg (by decide), shi]; rfl
      refine go (k := (1 : ℕ)) ((congrArg D.bd e).trans e1) (by simp [Crossings.X]) (by simp [Crossings.X]) ?_ ?_
      · refine P1h.trans (Prod.ext ?_ ?_) <;> simp [Crossings.Y, Crossings.Z, Crossings.W, L, H] <;> ring
      · refine (P2 _).trans (Prod.ext ?_ ?_) <;> simp [Crossings.Y, Crossings.Z, Crossings.W, shi, L]
  · have hsw : β.tile.perm q = q := Equiv.swap_apply_of_ne_of_ne h1 h2
    have Pq : ∀ j, β.tile.pos q j = (-lvl q, 0) := fun j => by
      simp only [tile, bandTile, if_neg h1, if_neg h2, Equiv.swap_apply_of_ne_of_ne h1 h2, ite_self]
    rw [hsw, ite_self, Pq, Pq]
    obtain ⟨c1, c2⟩ := Crossings.col_succ s
    have flat : D.bd (q, Crossings.col s b.castSucc) = (rim q (Crossings.col s b.castSucc), rim q (Crossings.col s b.castSucc + 1)) := by
      have ci : ∀ {s' : Fin l.length} {j j' : Fin 3}, j.val < 2 → j'.val < 2 → Crossings.col s j = Crossings.col s' j' → s = s' := by
        intro s' j j' a b h
        have := congrArg Fin.val h
        simp only [Crossings.col] at this
        exact Fin.ext (by omega)
      have hb : b.castSucc.val < 2 := b.isLt
      rcases Crossings.bd_cases (D := D) (q, Crossings.col s b.castSucc) with ⟨s', e⟩ | ⟨s', e⟩ | ⟨s', e⟩ | ⟨s', e⟩ | ⟨e, -⟩
      · obtain ⟨e1, e2⟩ := Prod.mk.inj e
        obtain rfl := ci hb (by decide) e2; exact (h1 e1).elim
      · obtain ⟨e1, e2⟩ := Prod.mk.inj e
        obtain rfl := ci hb (by decide) e2; exact (h1 e1).elim
      · obtain ⟨e1, e2⟩ := Prod.mk.inj e
        obtain rfl := ci hb (by decide) e2; exact (h2 e1).elim
      · obtain ⟨e1, e2⟩ := Prod.mk.inj e
        obtain rfl := ci hb (by decide) e2; exact (h2 e1).elim
      · exact e
    rw [flat]
    have p : ∀ j : Fin 3, D.pos (rim q (Crossings.col s j)) = ![(s.val : ℝ) + j.val / 2, -lvl q, 0] := fun j => Crossings.rimPt_col q s j
    fin_cases b
    · refine Prod.ext ((p 0).trans (v rfl rfl rfl)) ?_
      show D.pos (rim q (Crossings.col s 0 + 1)) = _
      rw [c1]; exact (p 1).trans (v (by simp) rfl rfl)
    · refine Prod.ext ((p 1).trans (v rfl rfl rfl)) ?_
      show D.pos (rim q (Crossings.col s 1 + 1)) = _
      rw [c2]; exact (p 2).trans (v (by simp) rfl rfl)

/-- **The boundary edges are the edges of the closure of the straight bands.** -/
theorem closure_dedges : ((tiles l).closure (tiles_apart l)).dedges =
    {e | ∃ x, e = ((crossings l).pos ((crossings l).bd x).1, (crossings l).pos ((crossings l).bd x).2)} := by
  have hK := tiles_K l
  have hx : (tiles l).braid.x (Fin.last (tiles l).K) = l.length := by
    show (((tiles l).K : ℕ) : ℝ) / 2 = _; rw [hK]; push_cast; ring
  have str : ∀ (p : Fin n) (s : Fin l.length) (b : Fin 2) (h : 2 * s.val + b.val < (tiles l).K),
      ((tiles l).braid.stripS (p, ⟨2 * s.val + b.val, h⟩), (tiles l).braid.stripT (p, ⟨2 * s.val + b.val, h⟩)) =
        (![(s.val : ℝ) + b.val / 2, ((l.get s).tile.pos ((tiles (l.take s)).perm p) b.val).1,
            ((l.get s).tile.pos ((tiles (l.take s)).perm p) b.val).2],
          ![(s.val : ℝ) + (b.val + 1) / 2, ((l.get s).tile.pos ((tiles (l.take s)).perm p) (b.val + 1)).1,
            ((l.get s).tile.pos ((tiles (l.take s)).perm p) (b.val + 1)).2]) := by
    intro p s b h
    have a1 := tiles_pos l s.val s.isLt b.val (by omega) p
    have a2 := tiles_pos l s.val s.isLt (b.val + 1) (by omega) p
    refine Prod.ext ?_ ?_
    · show ![((2 * s.val + b.val : ℕ) : ℝ) / 2, ((tiles l).pos p (2 * s.val + b.val)).1, ((tiles l).pos p (2 * s.val + b.val)).2] = _
      rw [a1]; push_cast; congr 1; ring
    · show ![((2 * s.val + b.val + 1 : ℕ) : ℝ) / 2, ((tiles l).pos p (2 * s.val + b.val + 1)).1,
        ((tiles l).pos p (2 * s.val + b.val + 1)).2] = _
      rw [Nat.add_assoc, a2]; push_cast; congr 1; ring
  rw [Tile.closure, GenBraid.genClosure_dedges _ 1, hx]
  ext e
  constructor
  · rintro ⟨⟨p, ⟨k, hk⟩⟩ | ⟨q, j⟩, rfl⟩
    · obtain ⟨s, b, rfl⟩ : ∃ (s : Fin l.length) (b : Fin 2), k = 2 * s.val + b.val :=
        ⟨⟨k / 2, by omega⟩, ⟨k % 2, Nat.mod_lt _ (by norm_num)⟩, by simp only; omega⟩
      exact ⟨_, (str p s b hk).trans (bd_strip l s ((tiles (l.take s)).perm p) b).symm⟩
    · exact ⟨_, (bd_arc_of (crossings l) q j).symm⟩
  · rintro ⟨⟨r, ⟨k, hk⟩⟩, rfl⟩
    by_cases h : k < 2 * l.length
    · obtain ⟨s, b, rfl⟩ : ∃ (s : Fin l.length) (b : Fin 2), k = 2 * s.val + b.val :=
        ⟨⟨k / 2, by omega⟩, ⟨k % 2, Nat.mod_lt _ (by norm_num)⟩, by simp only; omega⟩
      obtain ⟨q, hq⟩ : ∃ q, (if b = 0 then q else (l.get s).tile.perm q) = r := by
        by_cases hb : b = 0
        · exact ⟨r, if_pos hb⟩
        · exact ⟨(l.get s).tile.perm.symm r, by rw [if_neg hb, Equiv.apply_symm_apply]⟩
      have h1 := bd_strip l s q b
      rw [hq] at h1
      refine ⟨Sum.inl ((tiles (l.take s)).perm.symm q, ⟨2 * s.val + b.val, hK ▸ h⟩), ?_⟩
      have h2 := str ((tiles (l.take s)).perm.symm q) s b (hK ▸ h)
      rw [Equiv.apply_symm_apply] at h2
      exact h2.trans h1.symm
    · obtain ⟨j, rfl⟩ : ∃ j : Fin 5, k = 2 * l.length + j.val := ⟨⟨k - 2 * l.length, by omega⟩, by simp only; omega⟩
      exact ⟨Sum.inr (r, j), (bd_arc_of (crossings l) r j).symm⟩

/-- **The surface of a list of bands**: nested cones, joined by the bands. -/
noncomputable def surface : SeifertSurface ((tiles l).closure (tiles_apart l)) := (crossings l).surface _ (closure_dedges l)

/-- **Its Euler characteristic**: strands minus bands. -/
theorem surface_euler : (surface l).euler = n - l.length := Crossings.surface_euler _

/-- It is connected when the bands connect the strand positions. -/
theorem surface_connected (hn : 0 < n) (h : ∀ p q : Fin n, Relation.EqvGen (fun a b => ∃ β ∈ l, a = β.lo ∧ b = β.hi) p q) :
    (surface l).Connected :=
  Crossings.surface_connected _ hn fun p q => (h p q).mono fun _ _ ⟨_, hβ, h1, h2⟩ => by
    obtain ⟨s, rfl⟩ := List.get_of_mem hβ
    exact ⟨s, h1, h2⟩

/-- **A bound for the genus of the closure of a band word.** -/
theorem seifertGenus_words_le (hn : 0 < n) (h : ∀ p q : Fin n, Relation.EqvGen (fun a b => ∃ β ∈ l, a = β.lo ∧ b = β.hi) p q) {g : ℕ}
    (hg : 2 * g + n + components (words l) = l.length + 2) : seifertGenus (closureLink (words l)) ≤ g := by
  have e := closureLink_words l
  refine seifertGenus_le e (surface l) ⟨surface_connected l hn h, ?_⟩
  have hk : ((tiles l).closure (tiles_apart l)).k = components (words l) := by
    rw [← closureLink_k_eq_components]; exact (DeltaEquiv.card_eq e).symm
  rw [surface_euler, hk]
  have : (2 * g + n + components (words l) : ℤ) = l.length + 2 := by exact_mod_cast hg
  linarith

end Band

end QOU.MathlibExt.PL
