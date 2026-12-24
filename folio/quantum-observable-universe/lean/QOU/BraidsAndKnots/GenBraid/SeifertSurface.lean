/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.ClosedBraidSurface
import BraidKnotOctonion.Topology.PL.BraidClosureComponents
import QOU.BraidsAndKnots.ConnectedSum.SideClosure

set_option autoImplicit false

/-!
# The Seifert surface of a closed braid

The closure of a braid word `w` on `n` strands bounds an embedded oriented triangulated surface (`braidSurface`): `n` nested cones, joined
by a twisted band at each letter. Its Euler characteristic is `n - ℓ(w)` (`braidSurface_euler`). When every generator occurs in `w`
it is connected, so the Seifert genus of the closure is at most `g` with `2 g = 2 - n + ℓ(w) - μ`, for `μ` components
(`seifertGenus_closureLink_le`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure Seifert

variable {n : ℕ} (w : BraidWord n)

/-- The crossings of a braid word. -/
def wordCrossings : Crossings n w.length where
  g s := (w.get s).gen.val
  h s := (w.get s).gen.val + 1
  hgh s := Nat.lt_succ_self _
  hh s := by have := (w.get s).gen.isLt; omega
  sg s := sgn s.isLt
  hsg s := by unfold sgn; split_ifs <;> simp
  z _ := 0
  hz _ := Or.inl ⟨rfl, rfl⟩

lemma word_lo (s : Fin w.length) : (wordCrossings w).lo s = loIdx (w.get s).gen := rfl
lemma word_hi (s : Fin w.length) : (wordCrossings w).hi s = hiIdx (w.get s).gen := rfl

/-- A half piece of a crossing is the boundary edge of its level: the level before the crossing for the first half, the one after it for
the second half. -/
lemma bd_strip (s : Fin w.length) (q : Fin n) (b : Fin 2) :
    ((wordCrossings w).pos ((wordCrossings w).bd (if b = 0 then q else crossingSwap (w.get s) q, Crossings.col s b.castSucc)).1,
      (wordCrossings w).pos ((wordCrossings w).bd (if b = 0 then q else crossingSwap (w.get s) q, Crossings.col s b.castSucc)).2) =
    (![(s.val : ℝ) + b.val / 2, (stripYZ w s.val q b.val 0).1, (stripYZ w s.val q b.val 0).2],
      ![(s.val : ℝ) + (b.val + 1) / 2, (stripYZ w s.val q b.val 1).1, (stripYZ w s.val q b.val 1).2]) := by
  set D := wordCrossings w with hD
  obtain ⟨e0, e1, e2, e3⟩ := D.bd_eval s
  have v : ∀ {a b c a' b' c' : ℝ}, a = a' → b = b' → c = c' → ![a, b, c] = ![a', b', c'] := by rintro _ _ _ _ _ _ rfl rfl rfl; rfl
  have hg : (D.g s : ℝ) = (w.get s).gen.val := rfl
  have hs : D.sg s = sgn s.isLt := rfl
  have hd : (D.h s : ℝ) - D.g s = 1 := by show (((w.get s).gen.val + 1 : ℕ) : ℝ) - (w.get s).gen.val = 1; push_cast; ring
  have hz : D.z s = 0 := rfl
  have slo : crossingSwap (w.get s) (loIdx (w.get s).gen) = D.hi s := by simp [crossingSwap, hD, word_hi]
  have shi : crossingSwap (w.get s) (hiIdx (w.get s).gen) = D.lo s := by simp [crossingSwap, hD, word_lo]
  have go : ∀ {x : Fin n × Fin (2 * w.length + 5)} {a c : Fin 8} {A B : ℝ × ℝ} {β : ℕ}, D.bd x = (D.loc s a, D.loc s c) →
      Crossings.X a = β / 2 → Crossings.X c = (β + 1) / 2 →
      A = (-(((w.get s).gen.val : ℝ) + 1) - Crossings.Y a, sgn s.isLt * Crossings.Z a) →
      B = (-(((w.get s).gen.val : ℝ) + 1) - Crossings.Y c, sgn s.isLt * Crossings.Z c) →
      (D.pos (D.bd x).1, D.pos (D.bd x).2) = (![(s.val : ℝ) + β / 2, A.1, A.2], ![(s.val : ℝ) + (β + 1) / 2, B.1, B.2]) := by
    rintro x a c _ _ β e h1 h2 rfl rfl
    rw [e]
    simp only [Crossings.pos_loc, h1, h2, hd, hs, hz, one_mul, zero_mul, zero_add]
    simp only [hg]
  by_cases h1 : q = loIdx (w.get s).gen
  · subst h1
    fin_cases b
    · refine go (β := (0 : ℕ)) e0 (by simp [Crossings.X]) (by simp [Crossings.X]) ?_ ?_
      · refine (stripYZ_lo s.isLt 0 0).trans (Prod.ext ?_ ?_) <;> simp [Crossings.Y, Crossings.Z]
      · refine (stripYZ_lo s.isLt 0 1).trans (Prod.ext ?_ ?_) <;> simp [Crossings.Y, Crossings.Z]
    · have e : ((if (1 : Fin 2) = 0 then loIdx (w.get s).gen else crossingSwap (w.get s) (loIdx (w.get s).gen)),
          Crossings.col s (Fin.castSucc (1 : Fin 2))) = (D.hi s, Crossings.col s 1) := by rw [if_neg (by decide), slo]; rfl
      refine go (β := (1 : ℕ)) ((congrArg D.bd e).trans e3) (by simp [Crossings.X]) (by simp [Crossings.X]) ?_ ?_
      · refine (stripYZ_lo s.isLt 1 0).trans (Prod.ext ?_ ?_) <;> simp [Crossings.Y, Crossings.Z]
      · refine (stripYZ_lo s.isLt 1 1).trans (Prod.ext ?_ ?_) <;> simp [Crossings.Y, Crossings.Z] <;> ring
  by_cases h2 : q = hiIdx (w.get s).gen
  · subst h2
    fin_cases b
    · refine go (β := (0 : ℕ)) e2 (by simp [Crossings.X]) (by simp [Crossings.X]) ?_ ?_
      · refine (stripYZ_hi s.isLt 0 0).trans (Prod.ext ?_ ?_) <;> simp [Crossings.Y, Crossings.Z] <;> ring
      · refine (stripYZ_hi s.isLt 0 1).trans (Prod.ext ?_ ?_) <;> simp [Crossings.Y, Crossings.Z] <;> ring
    · have e : ((if (1 : Fin 2) = 0 then hiIdx (w.get s).gen else crossingSwap (w.get s) (hiIdx (w.get s).gen)),
          Crossings.col s (Fin.castSucc (1 : Fin 2))) = (D.lo s, Crossings.col s 1) := by rw [if_neg (by decide), shi]; rfl
      refine go (β := (1 : ℕ)) ((congrArg D.bd e).trans e1) (by simp [Crossings.X]) (by simp [Crossings.X]) ?_ ?_
      · refine (stripYZ_hi s.isLt 1 0).trans (Prod.ext ?_ ?_) <;> simp [Crossings.Y, Crossings.Z]
      · refine (stripYZ_hi s.isLt 1 1).trans (Prod.ext ?_ ?_) <;> simp [Crossings.Y, Crossings.Z]
  · have hsw : crossingSwap (w.get s) q = q := Equiv.swap_apply_of_ne_of_ne h1 h2
    rw [hsw, ite_self, stripYZ_other s.isLt _ _ h1 h2, stripYZ_other s.isLt _ _ h1 h2]
    obtain ⟨c1, c2⟩ := Crossings.col_succ s
    have flat : D.bd (q, Crossings.col s b.castSucc) = (rim q (Crossings.col s b.castSucc), rim q (Crossings.col s b.castSucc + 1)) := by
      have ci : ∀ {s' : Fin w.length} {j j' : Fin 3}, j.val < 2 → j'.val < 2 → Crossings.col s j = Crossings.col s' j' → s = s' := by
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

/-- An arc of the closure is the boundary edge of its level. -/
lemma bd_arc (q : Fin n) (j : Fin 5) :
    ((wordCrossings w).pos ((wordCrossings w).bd (q, ⟨2 * w.length + j.val, by omega⟩)).1,
      (wordCrossings w).pos ((wordCrossings w).bd (q, ⟨2 * w.length + j.val, by omega⟩)).2) =
    (GenBraid.rotV w.length 1 0 (lvl q) j, GenBraid.rotV w.length 1 0 (lvl q) (j + 1)) := by
  have e : (wordCrossings w).bd (q, ⟨2 * w.length + j.val, by omega⟩) =
      (rim q ⟨2 * w.length + j.val, by omega⟩, rim q (⟨2 * w.length + j.val, by omega⟩ + 1)) := by
    unfold Crossings.bd; rw [dif_neg (by simp only; omega)]
  have h : ¬ 2 * w.length + j.val < 2 * w.length := by omega
  have hx : (flat n w.length).x (Fin.last (2 * w.length)) = w.length := by simp [flat]
  rw [e]
  refine Prod.ext ?_ ?_
  · show rimPt q _ = _
    unfold rimPt
    rw [(flat n w.length).pt_arc q h, hx, Nat.add_sub_cancel_left]
    fin_cases j <;> ext i <;> fin_cases i <;> simp [closureRect, GenBraid.rotV, flat]
  · show rimPt q (_ + 1) = _
    rw [rimPt_succ, (flat n w.length).pt_arc q h, hx, Nat.add_sub_cancel_left]
    fin_cases j <;> ext i <;> fin_cases i <;> simp [closureRect, GenBraid.rotV, flat] <;> ring

/-- **The boundary edges are the edges of the closed braid.** -/
theorem closureLink_dedges : (closureLink w).dedges =
    {e | ∃ x, e = ((wordCrossings w).pos ((wordCrossings w).bd x).1, (wordCrossings w).pos ((wordCrossings w).bd x).2)} := by
  have hx : (geomBraid w).x (Fin.last (2 * w.length)) = w.length := by rw [geomBraid_x, Fin.val_last]; push_cast; ring
  have str : ∀ (p : Fin n) (s : Fin w.length) (b : Fin 2) (h : 2 * s.val + b.val < 2 * w.length),
      ((geomBraid w).stripS (p, ⟨2 * s.val + b.val, h⟩), (geomBraid w).stripT (p, ⟨2 * s.val + b.val, h⟩)) =
        (![(s.val : ℝ) + b.val / 2, (stripYZ w s.val (prefixPerm w s.val p) b.val 0).1, (stripYZ w s.val (prefixPerm w s.val p) b.val 0).2],
          ![(s.val : ℝ) + (b.val + 1) / 2, (stripYZ w s.val (prefixPerm w s.val p) b.val 1).1,
            (stripYZ w s.val (prefixPerm w s.val p) b.val 1).2]) := by
    intro p s b h
    have d1 : (2 * s.val + b.val) / 2 = s.val := by omega
    have d2 : (2 * s.val + b.val) % 2 = b.val := by omega
    have a1 : (geomBraid w).pos p (⟨2 * s.val + b.val, h⟩ : Fin (2 * w.length)).castSucc =
        stripYZ w s.val (prefixPerm w s.val p) b.val 0 := by
      rw [geomBraid_pos]; simp only [wordPos, Fin.coe_castSucc, d1, d2]
    have a2 : (geomBraid w).pos p (⟨2 * s.val + b.val, h⟩ : Fin (2 * w.length)).succ =
        stripYZ w s.val (prefixPerm w s.val p) b.val 1 := by
      have := stripYZ_one_eq_wordPos w p h
      rw [d1, d2] at this
      rw [this, geomBraid_pos]; rfl
    refine Prod.ext ?_ ?_
    · simp only [GenBraid.stripS, GenBraid.vtx, a1, geomBraid_x, Fin.coe_castSucc]
      push_cast; congr 1; ring
    · simp only [GenBraid.stripT, GenBraid.vtx, a2, geomBraid_x, Fin.val_succ]
      push_cast; congr 1; ring
  rw [closureLink_eq_genClosure, GenBraid.genClosure_dedges _ 1, hx]
  ext e
  constructor
  · rintro ⟨⟨p, ⟨k, hk⟩⟩ | ⟨q, j⟩, rfl⟩
    · obtain ⟨s, b, rfl⟩ : ∃ (s : Fin w.length) (b : Fin 2), k = 2 * s.val + b.val :=
        ⟨⟨k / 2, by omega⟩, ⟨k % 2, Nat.mod_lt _ (by norm_num)⟩, by simp only; omega⟩
      exact ⟨_, (str p s b hk).trans (bd_strip w s (prefixPerm w s.val p) b).symm⟩
    · exact ⟨_, (bd_arc w q j).symm⟩
  · rintro ⟨⟨l, ⟨k, hk⟩⟩, rfl⟩
    by_cases h : k < 2 * w.length
    · obtain ⟨s, b, rfl⟩ : ∃ (s : Fin w.length) (b : Fin 2), k = 2 * s.val + b.val :=
        ⟨⟨k / 2, by omega⟩, ⟨k % 2, Nat.mod_lt _ (by norm_num)⟩, by simp only; omega⟩
      obtain ⟨q, hq⟩ : ∃ q, (if b = 0 then q else crossingSwap (w.get s) q) = l := by
        by_cases hb : b = 0
        · exact ⟨l, if_pos hb⟩
        · exact ⟨(crossingSwap (w.get s)).symm l, by rw [if_neg hb, Equiv.apply_symm_apply]⟩
      have h1 := bd_strip w s q b
      rw [hq] at h1
      refine ⟨Sum.inl ((prefixPerm w s.val).symm q, ⟨2 * s.val + b.val, h⟩), ?_⟩
      have h2 := str ((prefixPerm w s.val).symm q) s b h
      rw [Equiv.apply_symm_apply] at h2
      exact h2.trans h1.symm
    · obtain ⟨j, rfl⟩ : ∃ j : Fin 5, k = 2 * w.length + j.val := ⟨⟨k - 2 * w.length, by omega⟩, by simp only; omega⟩
      exact ⟨Sum.inr (l, j), (bd_arc w l j).symm⟩

/-- **The Seifert surface of a closed braid**: nested cones, joined by a twisted band for each letter. -/
noncomputable def braidSurface : SeifertSurface (closureLink w) := (wordCrossings w).surface _ (closureLink_dedges w)

/-- **Its Euler characteristic**: strands minus letters. -/
theorem braidSurface_euler : (braidSurface w).euler = n - w.length := Crossings.surface_euler _

/-- It is connected when every generator occurs. -/
theorem braidSurface_connected (hn : 0 < n) (hw : ∀ i : Fin (n - 1), ∃ c ∈ w, c.gen = i) : (braidSurface w).Connected := by
  refine Crossings.surface_connected _ hn ?_
  have key : ∀ (l : ℕ) (hl : l < n), Relation.EqvGen (fun a b => ∃ s, a = (wordCrossings w).lo s ∧ b = (wordCrossings w).hi s) ⟨l, hl⟩ ⟨0, hn⟩ := by
    intro l
    induction l with
    | zero => exact fun _ => .refl _
    | succ l ih =>
      intro hl
      obtain ⟨c, hc, h⟩ := hw ⟨l, by omega⟩
      obtain ⟨s, rfl⟩ := List.get_of_mem hc
      refine .trans _ _ _ (.symm _ _ (.rel _ _ ⟨s, ?_, ?_⟩)) (ih (by omega))
      · exact Fin.ext (congrArg Fin.val h).symm
      · exact Fin.ext (congrArg (fun x : Fin (n - 1) => x.val + 1) h).symm
  exact fun l l' => .trans _ _ _ (key l l.2) (.symm _ _ (key l' l'.2))

/-- **A bound for the genus of a closed braid.** -/
theorem seifertGenus_closureLink_le (hn : 0 < n) (hw : ∀ i : Fin (n - 1), ∃ c ∈ w, c.gen = i) {g : ℕ}
    (hg : 2 * g + n + components w = w.length + 2) : seifertGenus (closureLink w) ≤ g := by
  refine seifertGenus_le (Relation.EqvGen.refl _) (braidSurface w) ⟨braidSurface_connected w hn hw, ?_⟩
  rw [braidSurface_euler, closureLink_k_eq_components]
  have : (2 * g + n + components w : ℤ) = w.length + 2 := by exact_mod_cast hg
  linarith

end QOU.MathlibExt.PL.GeomBraid
