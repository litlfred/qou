/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.GenBraid.ZeroStretchCont
import QOU.BraidsAndKnots.GenBraid.WordSlab
import BraidKnotOctonion.PLCollinear
import BraidKnotOctonion.Topology.PL.MoveVertexAt

set_option autoImplicit false

/-!
# Braids with no pieces

A braid with no pieces (the braid of the empty word) is closed by nested squares, one at each
level. Its closure is Δ-equivalent to the closure of any braid whose strands stay at their levels,
whatever its number of pieces: insert a corner on the bottom of each square, stretch the squares to
the right (`GeomBraid.deltaEquiv_sLink`), and read the stretched squares as the closure of a braid
with one piece. So repeating a breakpoint (`GenBraid.deltaEquiv_stutter`) needs no piece to repeat
it on (`GenBraid.deltaEquiv_stutter_all`).

## What is a THEOREM here

* `PolygonalLink.deltaEquiv_insertAll` — a collinear corner can be put on the closing edge of every
  component at once.
* `GenBraid.distinct_of_const` — strands that stay at their levels never meet.
* `GenBraid.deltaEquiv_zero` — **the closure of a braid with no pieces is the closure of any braid
  whose strands stay at their levels.**
* `GenBraid.deltaEquiv_stutter_all` — `deltaEquiv_stutter` with no condition on the number of
  pieces.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace PolygonalLink

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- **A collinear corner on the closing edge of every component.** -/
theorem deltaEquiv_insertAll (L : PolygonalLink ℝ E) (c : Fin L.k → E)
    (hc : ∀ i, c i ∈ openSegment ℝ ((L.comp i).v (Fin.last _)) ((L.comp i).v 0)) :
    ∃ L' : PolygonalLink ℝ E, DeltaEquiv L L' ∧ ∃ hk : L.k = L'.k,
      ∀ i, L'.comp (Fin.cast hk i) = (L.comp i).subdivideLast (c i) := by
  have key : ∀ S : Finset (Fin L.k), ∃ L' : PolygonalLink ℝ E, DeltaEquiv L L' ∧
      ∃ hk : L.k = L'.k, ∀ i, L'.comp (Fin.cast hk i) =
        if i ∈ S then (L.comp i).subdivideLast (c i) else L.comp i := by
    intro S
    induction S using Finset.induction_on with
    | empty => exact ⟨L, Relation.EqvGen.refl _, rfl, fun i => by simp⟩
    | insert a S ha ih =>
      obtain ⟨L', hd, hk, hc'⟩ := ih
      have hca : c a ∈ openSegment ℝ ((L'.comp (Fin.cast hk a)).v (Fin.last _))
          ((L'.comp (Fin.cast hk a)).v 0) := by
        rw [hc', if_neg ha]; exact hc a
      refine ⟨L'.insertCollinear (Fin.cast hk a) (c a) hca,
        Relation.EqvGen.trans _ _ _ hd (L'.deltaEquiv_insertCollinear _ _ hca), hk, fun i => ?_⟩
      rw [insertCollinear_comp]
      by_cases hi : i = a
      · subst hi
        rw [Function.update_self, hc', if_neg ha, if_pos (Finset.mem_insert_self _ _)]
      · rw [Function.update_of_ne (fun e => hi (Fin.cast_injective hk e)), hc']
        simp [Finset.mem_insert, hi]
  obtain ⟨L', hd, hk, hc'⟩ := key Finset.univ
  exact ⟨L', hd, hk, fun i => by rw [hc', if_pos (Finset.mem_univ _)]⟩

end PolygonalLink

namespace GenBraid

open GeomBraid PolygonalLink

variable {n : ℕ}

/-- **Strands that stay at their levels never meet.** -/
lemma distinct_of_const {K : ℕ} (B : GenBraid n K) (h : ∀ p i, B.pos p i = (-lvl p, 0)) :
    B.Distinct := by
  rw [distinct_iff]
  intro j u _ p p' e
  rw [h, h, h, h] at e
  have := congrArg Prod.fst e
  simp only [Prod.smul_mk, Prod.fst_add, smul_eq_mul] at this
  apply lvl_injective
  linarith

/-- The level of component `a`. -/
noncomputable def compLvl (σ : Equiv.Perm (Fin n)) (a : Fin (reps σ).card) : ℝ := lvl (repOf σ a)

lemma compLvl_injective (σ : Equiv.Perm (Fin n)) : Function.Injective (compLvl σ) :=
  fun _ _ h => ((reps σ).orderEmbOfFin rfl).injective (lvl_injective h)

lemma half_lt_compLvl (σ : Equiv.Perm (Fin n)) (a : Fin (reps σ).card) :
    (2⁻¹ : ℝ) < compLvl σ a := by
  have := one_le_lvl (repOf σ a)
  unfold compLvl; linarith

lemma half_pos' : (0 : ℝ) < 2⁻¹ := by norm_num

lemma period_one (r : Fin n) : period (1 : Equiv.Perm (Fin n)) r = 1 := by
  show Function.minimalPeriod _ _ = 1
  rw [Equiv.Perm.coe_one]
  exact Function.minimalPeriod_id

/-- The link of unstretched squares at the levels of the cycles of `σ`. -/
noncomputable abbrev sq0 (σ : Equiv.Perm (Fin n)) : PolygonalLink ℝ (Fin 3 → ℝ) :=
  sLink (compLvl σ) (compLvl_injective σ) le_rfl half_pos' (half_lt_compLvl σ)

/-- The link of squares stretched by `1 / 2`. -/
noncomputable abbrev sq1 (σ : Equiv.Perm (Fin n)) : PolygonalLink ℝ (Fin 3 → ℝ) :=
  sLink (compLvl σ) (compLvl_injective σ) half_pos'.le half_pos' (half_lt_compLvl σ)

section Zero

variable (B : GenBraid n 0)

lemma perm_eq_one_of_zero : B.perm = 1 := Equiv.ext (B.perm_eq_self_of_K_zero rfl)

lemma compVerts_zero (r : Fin n) (i : ℕ) (hi : i < 5) :
    B.compVerts B.perm r i = ![(closureRect 0 (lvl r) i 0).1, (closureRect 0 (lvl r) i 0).2, 0] := by
  simp only [compVerts]
  rw [perm_eq_one_of_zero, one_pow, Equiv.Perm.one_apply, Nat.mod_eq_of_lt hi,
    B.pt_arc _ (by omega : ¬ i < 0), B.perm_eq_self_of_K_zero rfl, Nat.sub_zero,
    show B.x (Fin.last 0) = 0 from B.x_zero]

lemma period_zero (r : Fin n) : period B.perm r = 1 := by
  rw [perm_eq_one_of_zero]; exact period_one r

/-- **The closure of a braid with no pieces is the link of unstretched squares.** -/
theorem deltaEquiv_zero_sq0 (hB : B.Distinct) : DeltaEquiv (B.genClosure hB) (sq0 B.perm) := by
  set L := B.genClosure hB
  have hN : ∀ r, vertN 0 B.perm r + 2 = 4 := fun r => by
    have := vertN_add (K := 0) B.perm r
    rw [period_zero] at this; omega
  have hlen : ∀ r, vertN 0 B.perm r + 3 = 5 := fun r => by have := hN r; omega
  let c : Fin L.k → Fin 3 → ℝ := fun a => sVerts 0 2⁻¹ (compLvl B.perm a) 5
  have hc : ∀ a, c a ∈ openSegment ℝ ((L.comp a).v (Fin.last _)) ((L.comp a).v 0) := by
    intro a
    have hA := half_lt_compLvl B.perm a
    set A := compLvl B.perm a with hAdef
    have hv4 : (L.comp a).v (Fin.last _) = ![-A, -A, 0] := by
      show B.compVerts B.perm (repOf B.perm a) (vertN 0 B.perm (repOf B.perm a) + 2) = _
      rw [hN, compVerts_zero B _ 4 (by norm_num)]
      simp [closureRect, hAdef, compLvl]
    have hv0 : (L.comp a).v 0 = ![0, -A, 0] := by
      show B.compVerts B.perm (repOf B.perm a) 0 = _
      rw [compVerts_zero B _ 0 (by norm_num)]
      simp [closureRect, hAdef, compLvl]
    rw [hv4, hv0]
    have hA0 : 0 < A := by linarith
    refine ⟨2⁻¹ / A, 1 - 2⁻¹ / A, div_pos (by norm_num) hA0, ?_, by ring, ?_⟩
    · rw [sub_pos, div_lt_one hA0]; exact hA
    · have hAne : compLvl B.perm a ≠ 0 := hA0.ne'
      funext i
      fin_cases i <;> simp [c, sVerts, sRect, hAdef, hAne] <;> (try field_simp) <;> (try ring)
  obtain ⟨L', hd, hk, hc'⟩ := PolygonalLink.deltaEquiv_insertAll L c hc
  refine Relation.EqvGen.trans _ _ _ hd (Relation.EqvGen.rel _ _ (Move.relabel L' (sq0 B.perm)
    (finCongr hk.symm) (fun _ => 0) fun i => ?_))
  obtain ⟨a, rfl⟩ : ∃ a, i = Fin.cast hk a := ⟨Fin.cast hk.symm i, by simp⟩
  rw [hc']
  show polyOf ℝ (sVerts 0 2⁻¹ (compLvl B.perm (Fin.cast hk.symm (Fin.cast hk a)))) = _
  have e : Fin.cast hk.symm (Fin.cast hk a) = a := by simp
  rw [e]
  show _ = ((polyOf ℝ (B.verts B.perm (repOf B.perm a))).subdivideLast (c a)).rotateBy 0
  rw [polyOf_eq_ofList, polyOf_eq_ofList, Polygon.ofList_subdivideLast, Polygon.ofList_rotateBy]
  refine Polygon.ofList_congr _ ?_
  rw [List.rotate_zero]
  apply List.ext_getElem
  · simp only [List.length_ofFn, List.length_append, List.length_singleton, hlen]
  · intro j h1 h2
    simp only [List.length_ofFn] at h1
    rw [List.getElem_ofFn]
    rcases lt_or_ge j 5 with hj | hj
    · rw [List.getElem_append_left (by simp only [List.length_ofFn, hlen]; exact hj),
        List.getElem_ofFn]
      show _ = B.compVerts B.perm (repOf B.perm a) j
      rw [compVerts_zero B _ j hj]
      interval_cases j <;> simp [sVerts, sRect, closureRect, compLvl]
    · have hj5 : j = 5 := by omega
      subst hj5
      rw [List.getElem_append_right (by simp only [List.length_ofFn, hlen]; omega)]
      simp [c, hlen]

end Zero

section One

/-- **The closure of a one-piece braid whose strands stay at their levels is the link of squares
stretched by `1 / 2`.** -/
theorem deltaEquiv_one_sq1 (B : GenBraid n 1) (hB : B.Distinct)
    (hpos : ∀ p i, B.pos p i = (-lvl p, 0)) (σ : Equiv.Perm (Fin n)) (hσ : B.perm = σ) :
    DeltaEquiv (B.genClosure hB) (sq1 σ) := by
  subst hσ
  have hfix : ∀ p, B.perm p = p := fun p => by
    have h := B.pos_last p
    rw [hpos] at h
    have := congrArg Prod.fst h
    simp only [neg_inj] at this
    exact (lvl_injective this).symm
  have hone : B.perm = 1 := Equiv.ext hfix
  -- the same braid with the breakpoint at `1 / 2`
  let Bh : GenBraid n 1 :=
    { x := fun j => (j.val : ℝ) / 2
      x_strictMono := fun a c h => by
        have : (a.val : ℝ) < c.val := by exact_mod_cast h
        simp only; linarith
      x_zero := by simp
      pos := B.pos
      perm := B.perm
      pos_zero := B.pos_zero
      pos_last := B.pos_last
      pos_fst_le := B.pos_fst_le }
  have hBh : Bh.Distinct := distinct_of_const Bh hpos
  refine Relation.EqvGen.trans _ _ _ (deltaEquiv_of_pos_eq B Bh rfl rfl hB hBh) ?_
  have hper : ∀ r, period Bh.perm r = 1 := fun r => by
    show period B.perm r = 1
    rw [hone]; exact period_one r
  have hlen : ∀ r, vertN 1 Bh.perm r + 3 = 6 := fun r => by
    have := vertN_add (K := 1) Bh.perm r
    rw [hper] at this; omega
  have hv : ∀ r (i : ℕ) (hi : i < 6), Bh.compVerts Bh.perm r i =
      if i = 0 then ![0, -lvl r, 0] else
        ![(closureRect 2⁻¹ (lvl r) (i - 1) 0).1, (closureRect 2⁻¹ (lvl r) (i - 1) 0).2, 0] := by
    intro r i hi
    simp only [compVerts]
    have hpw : (Bh.perm ^ (i / 6)) r = r := by
      show (B.perm ^ (i / 6)) r = r
      rw [hone, one_pow]; rfl
    rw [hpw, Nat.mod_eq_of_lt hi]
    split_ifs with h0
    · subst h0
      rw [Bh.pt_strip r (by norm_num : 0 < 1)]
      simp only [xlerp_zero, lerpYZ_zero]
      show ![((0 : ℕ) : ℝ) / 2, (B.pos r 0).1, (B.pos r 0).2] = _
      rw [B.pos_zero]; simp
    · have hxl : Bh.x (Fin.last 1) = 2⁻¹ := by
        show ((Fin.last 1).val : ℝ) / 2 = _
        norm_num
      rw [Bh.pt_arc r (by omega : ¬ i < 1), hxl]
      show ![_, _, 0] = ![(closureRect 2⁻¹ (lvl r) (i - 1) 0).1, _, 0]
      rw [show Bh.perm r = r from hfix r]
  refine Relation.EqvGen.rel _ _ (Move.relabel (Bh.genClosure hBh) (sq1 Bh.perm) (Equiv.refl _)
    (fun _ => 1) fun a => ?_)
  show polyOf ℝ (sVerts 2⁻¹ 2⁻¹ (compLvl Bh.perm a)) = (polyOf ℝ (Bh.verts Bh.perm (repOf Bh.perm a))).rotateBy 1
  rw [polyOf_eq_ofList, polyOf_eq_ofList, Polygon.ofList_rotateBy]
  refine Polygon.ofList_congr _ ?_
  apply List.ext_getElem
  · simp only [List.length_ofFn, List.length_rotate, hlen]
  · intro j h1 h2
    simp only [List.length_ofFn] at h1
    rw [List.getElem_ofFn, List.getElem_rotate, List.getElem_ofFn]
    simp only [List.length_ofFn, hlen]
    show _ = Bh.compVerts Bh.perm (repOf Bh.perm a) ((j + 1) % 6)
    rw [hv _ _ (Nat.mod_lt _ (by norm_num))]
    interval_cases j <;> simp [sVerts, sRect, closureRect, compLvl] <;> ring_nf

end One

/-- **The closure of a braid with no pieces is the closure of any one-piece braid whose strands
stay at their levels.** -/
theorem deltaEquiv_zero (B₀ : GenBraid n 0) (h₀ : B₀.Distinct) (B₁ : GenBraid n 1)
    (h₁ : B₁.Distinct) (hpos : ∀ p i, B₁.pos p i = (-lvl p, 0)) (hperm : B₁.perm = B₀.perm) :
    DeltaEquiv (B₀.genClosure h₀) (B₁.genClosure h₁) :=
  Relation.EqvGen.trans _ _ _ (deltaEquiv_zero_sq0 B₀ h₀)
    (Relation.EqvGen.trans _ _ _
      (deltaEquiv_sLink (compLvl B₀.perm) (compLvl_injective _) half_pos' (half_lt_compLvl _)
        half_pos'.le)
      (Relation.EqvGen.symm _ _ (deltaEquiv_one_sq1 B₁ h₁ hpos B₀.perm hperm)))

lemma stutIdx_zero {r : ℕ} (i : Fin (0 + r + 1)) : stutIdx 0 le_rfl r i = 0 :=
  Fin.ext (by have := i.isLt; rw [stutIdx_val, Fin.val_zero]; split_ifs <;> omega)

/-- **`deltaEquiv_stutter` with no condition on the number of pieces.** -/
theorem deltaEquiv_stutter_all {K : ℕ} (B : GenBraid n K) (hB : B.Distinct) (b : ℕ) (hb : b ≤ K)
    (r : ℕ) (B' : GenBraid n (K + r)) (hB' : B'.Distinct)
    (hpos : ∀ p i, B'.pos p i = B.pos p (stutIdx b hb r i)) (hperm : B'.perm = B.perm) :
    DeltaEquiv (B.genClosure hB) (B'.genClosure hB') := by
  rcases Nat.eq_zero_or_pos K with hK | hK
  · subst hK
    obtain rfl : b = 0 := by omega
    have hc' : ∀ p i, B'.pos p i = (-lvl p, 0) := fun p i => by
      rw [hpos, stutIdx_zero, B.pos_zero]
    rcases Nat.eq_zero_or_pos r with hr | hr
    · subst hr
      refine deltaEquiv_of_pos_eq B B' (funext fun p => funext fun i => ?_) hperm hB hB'
      rw [hc']
      have : i = 0 := Fin.ext (by have := i.isLt; omega)
      rw [this, B.pos_zero]
    · let B1 := B.stutter 0 le_rfl 1
      have hc1 : ∀ p i, B1.pos p i = (-lvl p, 0) := fun p i => by
        show B.pos p (stutIdx 0 le_rfl 1 i) = _
        rw [stutIdx_zero, B.pos_zero]
      have hB1 : B1.Distinct := distinct_of_const B1 hc1
      refine Relation.EqvGen.trans _ _ _ (deltaEquiv_zero B hB B1 hB1 hc1 rfl) ?_
      refine deltaEquiv_stutter' B1 hB1 (by norm_num) 0 (Nat.zero_le _) (r - 1) (by omega) B' hB'
        (fun p i => ?_) hperm
      rw [hc', hc1]
  · exact deltaEquiv_stutter B hB hK b hb r B' hB' hpos hperm

/-- `deltaEquiv_stutter_all` for a braid with `K' = K + r` pieces. -/
theorem deltaEquiv_stutter_all' {K K' : ℕ} (B : GenBraid n K) (hB : B.Distinct) (b : ℕ)
    (hb : b ≤ K) (r : ℕ) (h : K + r = K') (B' : GenBraid n K') (hB' : B'.Distinct)
    (hpos : ∀ p i, B'.pos p i = B.pos p (stutIdx b hb r (Fin.cast (by omega) i)))
    (hperm : B'.perm = B.perm) :
    DeltaEquiv (B.genClosure hB) (B'.genClosure hB') := by
  subst h
  exact deltaEquiv_stutter_all B hB b hb r B' hB' hpos hperm

end GenBraid

end QOU.MathlibExt.PL
