/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.StabFamily
import BraidKnotOctonion.Topology.PL.FanDrop
import BraidKnotOctonion.Topology.PL.GenBraid.LiftedWindow
import BraidKnotOctonion.Topology.PL.MoveVertexAt

set_option autoImplicit false

/-!
# Cutting the lifted kink of a stabilised braid

Work in the closure of `stabBraid w b 1`, the stabilised braid with the new strand `N` and its
closing arc lifted to height `H = hgt w b`. Write `Q` for the old strand that ends where `N` crosses
(`endOld w Q = nLo`), `a = k + 2`, `L = w.length`, `M = L + 1` (the `x` of the arcs' start).

Every piece of the closure other than the closing arc of `Q` and the strip of `N` lies in one of
four sets (`piece_mem_fanSets`): the plane `z = 0`, the plane `z = H`, the wall `y = -a` (the last
strip piece of `Q`, climbing to `z = H` along `y = -a`), or the box `x ≤ M - 1`, `|z| ≤ 1` (the
crossings of `w`). That is the hypothesis of the fan of Δ-moves
(`PolygonalLink.reaches_dropFan`).

## What is a DEFINITION here

* `GenBraid.qS w` — the strand `Q`.

## What is a THEOREM here

* `GeomBraid.wordPos_snd_mem` — the word picture has `|z| ≤ 1`.
* `GenBraid.piece_mem_fanSets` — the four sets cover every other piece.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure

/-- **The word picture has `|z| ≤ 1`.** -/
lemma wordPos_snd_mem {n : ℕ} (w : BraidWord n) (p : Fin n) (j : ℕ) :
    -1 ≤ (wordPos w p j).2 ∧ (wordPos w p j).2 ≤ 1 := by
  unfold wordPos stripYZ zeta
  split_ifs <;> norm_num

end GeomBraid

namespace GenBraid

open QOU.BraidKnot QOU.Knot.BraidClosure GeomBraid

variable {k : ℕ} (w : BraidWord (k + 1)) (b : Bool)

/-- The old strand that ends where the new strand crosses. -/
def qS : Fin (k + 2) := (endPerm (inclW w)).symm nLo

lemma endOld_qS : endOld w (qS w) = nLo := (endPerm (inclW w)).apply_symm_apply _

lemma qS_ne_nN : qS w ≠ nN := fun h => by
  have := endOld_qS w
  rw [h, endOld_nN] at this
  exact nLo_ne_nN this.symm

lemma eq_qS_iff (p : Fin (k + 2)) : p = qS w ↔ endOld w p = nLo := by
  constructor
  · rintro rfl; exact endOld_qS w
  · intro h; exact (endPerm (inclW w)).injective (h.trans (endOld_qS w).symm)

lemma one_mem_Icc : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩

/-- The lifted braid. -/
noncomputable abbrev B1 : GenBraidZ (k + 2) (2 * (stabW w b).length) :=
  stabBraid w b 1 (one_mem_Icc)

lemma B1_perm_eq_nN_iff (p : Fin (k + 2)) : (B1 w b).perm p = nN ↔ p = qS w := by
  show endPerm (stabW w b) p = nN ↔ _
  rw [endPerm_stabW, eq_qS_iff, Equiv.swap_apply_eq_iff, Equiv.swap_apply_right]

lemma B1_ζ (r : Fin (k + 2)) : (B1 w b).ζ r = if r = nN then hgt w b else 0 := by
  show (if r = nN then 1 * hgt w b else 0) = _
  rw [one_mul]

lemma B1_x (j : Fin (2 * (stabW w b).length + 1)) : (B1 w b).x j = (j.val : ℝ) / 2 := rfl

lemma B1_x_last : (B1 w b).x (Fin.last _) = (w.length : ℝ) + 1 := by
  rw [B1_x]; simp

/-- The plane `z = 0`, the plane `z = H`, the wall `y = -a` and the box `x ≤ L`, `|z| ≤ 1`. -/
noncomputable abbrev fS : Set (Fin 3 → ℝ) :=
  fanSets (hgt w b) ((k : ℝ) + 2) ((w.length : ℝ) + 1)

/-- **Every piece other than the arc of `Q` and the strip of `N` is in one of the four sets.** -/
theorem piece_mem_fanSets (p : Fin (k + 2)) {kk : ℕ} (hkk : kk < 2 * (stabW w b).length + 5)
    {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) (hN : p ≠ nN ∨ 2 * (stabW w b).length ≤ kk)
    (hQ : p ≠ qS w ∨ kk < 2 * (stabW w b).length) : (B1 w b).pt p kk u ∈ fS w b := by
  obtain ⟨hu0, hu1⟩ := hu
  have hK : 2 * (stabW w b).length = 2 * w.length + 2 := by simp; ring
  by_cases hA : kk < 2 * (stabW w b).length
  · -- a strip piece of an old strand
    have hp : p ≠ nN := hN.resolve_right (by omega)
    have hyz := stabBraid_lerpYZ w b one_mem_Icc p ⟨kk, hA⟩ u
    have c0 : (B1 w b).pt p kk u 0 = (1 - u) * ((kk : ℝ) / 2) + u * (((kk : ℝ) + 1) / 2) := by
      rw [GenBraidZ.pt_strip_zero _ p hA]
      show (1 - u) * (((Fin.castSucc (⟨kk, hA⟩ : Fin _)).val : ℝ) / 2) +
        u * (((Fin.succ (⟨kk, hA⟩ : Fin _)).val : ℝ) / 2) = _
      simp
    have c1 : (B1 w b).pt p kk u 1 =
        (1 - u) * (stabPos w b 1 p kk).1 + u * (stabPos w b 1 p (kk + 1)).1 := by
      rw [GenBraidZ.pt_strip_one _ p hA, hyz]
    have c2 : (B1 w b).pt p kk u 2 =
        (1 - u) * (stabPos w b 1 p kk).2 + u * (stabPos w b 1 p (kk + 1)).2 := by
      rw [GenBraidZ.pt_strip_two _ p hA, hyz]
    rcases lt_or_ge kk (2 * w.length) with hlt | hge
    · -- the crossings of `w`: the box
      right
      show (B1 w b).pt p kk u 0 ≤ _ ∧ -1 ≤ (B1 w b).pt p kk u 2 ∧ (B1 w b).pt p kk u 2 ≤ 1
      rw [c0, c2, stabPos_old_le w b 1 hp hlt.le, stabPos_old_le w b 1 hp (by omega : kk + 1 ≤ _)]
      obtain ⟨h1, h1'⟩ := wordPos_snd_mem (stabW w b) p kk
      obtain ⟨h2, h2'⟩ := wordPos_snd_mem (stabW w b) p (kk + 1)
      have hkL : (kk : ℝ) + 1 ≤ 2 * w.length := by exact_mod_cast hlt
      have e1 := mul_nonneg (sub_nonneg.2 hu1) (by linarith : (0 : ℝ) ≤ (wordPos (stabW w b) p kk).2 + 1)
      have e2 := mul_nonneg hu0 (by linarith : (0 : ℝ) ≤ (wordPos (stabW w b) p (kk + 1)).2 + 1)
      have e3 := mul_nonneg (sub_nonneg.2 hu1) (by linarith : (0 : ℝ) ≤ 1 - (wordPos (stabW w b) p kk).2)
      have e4 := mul_nonneg hu0 (by linarith : (0 : ℝ) ≤ 1 - (wordPos (stabW w b) p (kk + 1)).2)
      have e5 := mul_nonneg hu0 (by linarith : (0 : ℝ) ≤ 2 * w.length - (kk + 1))
      have e6 := mul_nonneg (sub_nonneg.2 hu1) (by linarith : (0 : ℝ) ≤ 2 * w.length - kk)
      refine ⟨by linarith, by linarith, by linarith⟩
    · obtain ⟨i, rfl⟩ : ∃ i, kk = 2 * w.length + i := ⟨kk - 2 * w.length, by omega⟩
      have hi : i ≤ 1 := by omega
      by_cases hq : p = qS w
      · subst hq
        have hq' := endOld_qS w
        have hp' := qS_ne_nN w
        interval_cases i
        · -- `Q` on the first half of the last slab: `z = 0`
          left; left; left
          show (B1 w b).pt _ _ u 2 = 0
          rw [c2, Nat.add_zero, stabPos_Q_tail0 w b 1 hp' hq', stabPos_Q_tail1 w b 1 hp' hq']
          simp
        · -- `Q` climbing along the wall
          left; right
          show (B1 w b).pt _ _ u 1 = -((k : ℝ) + 2)
          rw [c1, stabPos_Q_tail1 w b 1 hp' hq', stabPos_Q_tail2 w b 1 hp' hq']
          simp only; ring
      · -- another strand on the last slab: `z = 0`
        have hq' : endOld w p ≠ nLo := fun h => hq ((eq_qS_iff w p).2 h)
        left; left; left
        show (B1 w b).pt p _ u 2 = 0
        rw [c2, stabPos_other w b 1 hp hq' i (by omega), Nat.add_assoc,
          stabPos_other w b 1 hp hq' (i + 1) (by omega)]
        simp
  · -- a closing arc other than that of `Q`: `z = 0`
    have hp : p ≠ qS w := hQ.resolve_right hA
    left; left; left
    show (B1 w b).pt p kk u 2 = 0
    rw [GenBraidZ.pt_arc_two _ p hA, B1_ζ, if_neg (fun h => hp ((B1_perm_eq_nN_iff w b p).1 h))]

/-! ## The cycle through the crossing -/

section Cycle

open GenBraid (period period_pos pow_eq_of_period pow_period)

/-- The number of pieces of a pass. -/
abbrev KS : ℕ := 2 * (stabW w b).length

lemma B1_perm_apply (p : Fin (k + 2)) :
    (B1 w b).perm p = Equiv.swap nLo nN (endOld w p) := endPerm_stabW w b p

lemma B1_perm_nN : (B1 w b).perm nN = nLo := by
  rw [B1_perm_apply, endOld_nN, Equiv.swap_apply_right]

lemma B1_perm_qS : (B1 w b).perm (qS w) = nN := (B1_perm_eq_nN_iff w b _).2 rfl

lemma two_le_period : 2 ≤ period (B1 w b).perm nLo := by
  have h0 := period_pos (B1 w b).perm nLo
  by_contra hc
  have h1 : period (B1 w b).perm nLo = 1 := by omega
  have := pow_period (B1 w b).perm nLo
  rw [h1, pow_one, B1_perm_apply, Equiv.swap_apply_eq_iff, Equiv.swap_apply_left] at this
  exact nLo_ne_nN ((endPerm (inclW w)).injective (this.trans (endOld_nN w).symm))

lemma pow_period_sub_one : ((B1 w b).perm ^ (period (B1 w b).perm nLo - 1)) nLo = nN := by
  apply (B1 w b).perm.injective
  have h2 := two_le_period w b
  rw [← Equiv.Perm.mul_apply, ← pow_succ', Nat.sub_add_cancel (by omega), pow_period, B1_perm_nN]

lemma pow_period_sub_two : ((B1 w b).perm ^ (period (B1 w b).perm nLo - 2)) nLo = qS w := by
  apply (B1 w b).perm.injective
  have h2 := two_le_period w b
  rw [← Equiv.Perm.mul_apply, ← pow_succ', B1_perm_qS,
    show period (B1 w b).perm nLo - 2 + 1 = period (B1 w b).perm nLo - 1 by omega, pow_period_sub_one]

lemma pow_ne_of_lt {s : ℕ} (hs : s < period (B1 w b).perm nLo - 2) :
    ((B1 w b).perm ^ s) nLo ≠ nN ∧ ((B1 w b).perm ^ s) nLo ≠ qS w := by
  have h2 := two_le_period w b
  constructor
  · intro h
    have := pow_eq_of_period (σ := (B1 w b).perm) (r := nLo) (a := s) (b := period (B1 w b).perm nLo - 1)
      (by omega) (by omega) (h.trans (pow_period_sub_one w b).symm)
    omega
  · intro h
    have := pow_eq_of_period (σ := (B1 w b).perm) (r := nLo) (a := s) (b := period (B1 w b).perm nLo - 2)
      (by omega) (by omega) (h.trans (pow_period_sub_two w b).symm)
    omega

end Cycle

/-! ## The vertices of the component through `nLo` -/

section Verts

open GenBraid (period period_pos pow_eq_of_period pow_period vertN_add)

/-- The vertex list of the component through `nLo`. -/
noncomputable abbrev lN : List (Fin 3 → ℝ) := List.ofFn ((B1 w b).verts (B1 w b).perm nLo)

lemma lN_length : (lN w b).length = period (B1 w b).perm nLo * (KS w b + 5) := by
  simp only [lN, List.length_ofFn, vertN_add]

/-- Vertex `r` of pass `q`. -/
lemma lN_get {q r : ℕ} (hr : r < KS w b + 5) (h : q * (KS w b + 5) + r < (lN w b).length) :
    (lN w b)[q * (KS w b + 5) + r] = (B1 w b).pt (((B1 w b).perm ^ q) nLo) r 0 := by
  simp only [lN, List.getElem_ofFn, GenBraidZ.verts, GenBraidZ.compVerts]
  have hM : 0 < KS w b + 5 := by omega
  rw [show q * (KS w b + 5) + r = r + q * (KS w b + 5) by ring, Nat.add_mul_div_right _ _ hM,
    Nat.add_mul_mod_self_right, Nat.div_eq_of_lt hr, Nat.mod_eq_of_lt hr, zero_add]

/-- The width of the lift. -/
noncomputable abbrev DS : ℝ := (w.length : ℝ) + k + 4

lemma hgt_cases : hgt w b = DS w ∨ hgt w b = -DS w := by
  unfold hgt DS
  rcases sg_lastC_cases (k := k) b with h | h <;> rw [h] <;> [right; left] <;> ring

lemma DS_pos : 0 < DS (k := k) w := hgt_D_pos w

lemma KS_eq : KS w b = 2 * w.length + 2 := by simp [KS]; ring

/-- **The arc of `Q`**: at height `H`, on the side `y ≥ -a`, right of `M - D`. -/
lemma arcQ_vert {j : ℕ} (hj : j < 5) :
    (B1 w b).pt (qS w) (KS w b + j) 0 2 = hgt w b ∧
      -((k : ℝ) + 2) ≤ (B1 w b).pt (qS w) (KS w b + j) 0 1 ∧
      (w.length : ℝ) + 1 - DS w < (B1 w b).pt (qS w) (KS w b + j) 0 0 := by
  have hA : ¬ KS w b + j < 2 * (stabW w b).length := by simp only [KS]; omega
  rw [GenBraidZ.pt_arc_zero _ _ hA, GenBraidZ.pt_arc_one _ _ hA, GenBraidZ.pt_arc_two _ _ hA,
    B1_perm_qS, B1_x_last, lvl_nN, show KS w b + j - 2 * (stabW w b).length = j by simp only [KS]; omega,
    B1_ζ, if_pos rfl]
  unfold DS
  have hk : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  have hL : (0 : ℝ) ≤ w.length := Nat.cast_nonneg _
  interval_cases j <;> simp only [closureRect] <;> refine ⟨trivial, by linarith, by linarith⟩

/-- **The strip of `N`**: at height `H`, on the side `y ≥ -a`, right of `M - D`. -/
lemma stripN_vert {j : ℕ} (hj : j < KS w b) :
    (B1 w b).pt nN j 0 2 = hgt w b ∧ -((k : ℝ) + 2) ≤ (B1 w b).pt nN j 0 1 ∧
      (w.length : ℝ) + 1 - DS w < (B1 w b).pt nN j 0 0 := by
  have hyz := stabBraid_lerpYZ w b one_mem_Icc nN ⟨j, hj⟩ 0
  rw [GenBraidZ.pt_strip_zero _ _ hj, GenBraidZ.pt_strip_one _ _ hj, GenBraidZ.pt_strip_two _ _ hj, hyz]
  simp only [GenBraidZ.xlerp, sub_zero, one_mul, zero_mul, add_zero]
  have hx : (0 : ℝ) ≤ ((Fin.castSucc (⟨j, hj⟩ : Fin _)).val : ℝ) / 2 := by positivity
  have hD := DS_pos w
  unfold DS at hD ⊢
  have hk : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  rcases le_or_gt j (2 * w.length) with hle | hgt'
  · rw [stabPos_nN_le w b 1 hle]
    refine ⟨by ring, by simp, ?_⟩
    show _ < (((Fin.castSucc (⟨j, hj⟩ : Fin _)).val : ℝ) / 2)
    linarith
  · have hj1 : j = 2 * w.length + 1 := by have := KS_eq w b; omega
    subst hj1
    rw [stabPos_nN_tail1]
    refine ⟨by ring, by simp only; linarith, ?_⟩
    show _ < (((Fin.castSucc (⟨2 * w.length + 1, hj⟩ : Fin _)).val : ℝ) / 2)
    linarith

/-- **The apex**: the start of the arc of `N`, at `z = 0`, `x = M`, `y = -(k + 1)`. -/
lemma apex_vert :
    (B1 w b).pt nN (KS w b) 0 2 = 0 ∧ (B1 w b).pt nN (KS w b) 0 0 = (w.length : ℝ) + 1 ∧
      -((k : ℝ) + 2) < (B1 w b).pt nN (KS w b) 0 1 := by
  have hA : ¬ KS w b < 2 * (stabW w b).length := by simp only [KS]; omega
  rw [GenBraidZ.pt_arc_zero _ _ hA, GenBraidZ.pt_arc_one _ _ hA, GenBraidZ.pt_arc_two _ _ hA,
    B1_perm_nN, B1_x_last, lvl_nLo, show KS w b - 2 * (stabW w b).length = 0 by simp only [KS]; omega,
    B1_ζ, if_neg nLo_ne_nN]
  simp only [closureRect]
  refine ⟨trivial, by ring, by linarith⟩

end Verts

/-! ## The fan -/

section FanStep

open GenBraid (period period_pos pow_eq_of_period pow_period vertN_add reps repOf repOf_mem
  exists_rep rep_eq_of_sameCycle)
open PolygonalLink

/-- The lifted closure. -/
noncomputable abbrev LS : PolygonalLink ℝ (Fin 3 → ℝ) :=
  (B1 w b).genClosure (stabBraid_distinct w b one_mem_Icc)

/-- The component through the crossing. -/
noncomputable def mS : Fin (reps (B1 w b).perm).card := (exists_rep (B1 w b).perm nLo).choose

lemma mS_spec : (B1 w b).perm.SameCycle (repOf (B1 w b).perm (mS w b)) nLo :=
  (exists_rep (B1 w b).perm nLo).choose_spec

lemma lN_get_of_eq {i q r : ℕ} (hi : i = q * (KS w b + 5) + r) (hr : r < KS w b + 5)
    (h : i < (lN w b).length) :
    (lN w b)[i] = (B1 w b).pt (((B1 w b).perm ^ q) nLo) r 0 := by
  subst hi; exact lN_get w b hr h

/-- **The pieces other than the arc of `Q` and the strip of `N`.** -/
def WS : Set (Fin 3 → ℝ) :=
  {z | ∃ (p : Fin (k + 2)) (kk : ℕ) (u : ℝ), kk < KS w b + 5 ∧ u ∈ Icc (0 : ℝ) 1 ∧
    (p ≠ nN ∨ KS w b ≤ kk) ∧ (p ≠ qS w ∨ kk < KS w b) ∧ (B1 w b).pt p kk u = z}

lemma WS_subset_fS : WS w b ⊆ fS w b := by
  rintro z ⟨p, kk, u, h1, h2, h3, h4, rfl⟩
  exact piece_mem_fanSets w b p h1 h2 h3 h4

/-- **The other strands of the link are not those of the kink.** -/
lemma rest_strand_ne {a : Fin (reps (B1 w b).perm).card} (ha : a ≠ mS w b) (q : ℕ) :
    ((B1 w b).perm ^ q) (repOf (B1 w b).perm a) ≠ nN ∧
      ((B1 w b).perm ^ q) (repOf (B1 w b).perm a) ≠ qS w := by
  have h0 : (B1 w b).perm.SameCycle (repOf (B1 w b).perm a) (((B1 w b).perm ^ q) (repOf (B1 w b).perm a)) :=
    Equiv.Perm.sameCycle_pow_right.2 (Equiv.Perm.SameCycle.refl _ _)
  have hN : (B1 w b).perm.SameCycle nN nLo := by
    have := (Equiv.Perm.sameCycle_apply_right (f := (B1 w b).perm) (x := nN) (y := nN)).2
      (Equiv.Perm.SameCycle.refl _ _)
    rwa [B1_perm_nN] at this
  have hQ : (B1 w b).perm.SameCycle (qS w) nN := by
    have := (Equiv.Perm.sameCycle_apply_right (f := (B1 w b).perm) (x := qS w) (y := qS w)).2
      (Equiv.Perm.SameCycle.refl _ _)
    rwa [B1_perm_qS] at this
  have key : (B1 w b).perm.SameCycle (repOf (B1 w b).perm a) nLo → False := fun h =>
    ha (rep_eq_of_sameCycle (B1 w b).perm (h.trans (mS_spec w b).symm))
  constructor
  · intro e; rw [e] at h0; exact key (h0.trans hN)
  · intro e; rw [e] at h0; exact key ((h0.trans hQ).trans hN)

/-- **The rest of the link lies in the four sets.** -/
lemma rest_subsetW : (LS w b).rest (mS w b) ⊆ WS w b := by
  intro z hz
  simp only [rest, mem_iUnion, exists_prop] at hz
  obtain ⟨a, ha, hz⟩ := hz
  change z ∈ ((B1 w b).comp (B1 w b).perm (repOf (B1 w b).perm a)).carrier at hz
  obtain ⟨e, he⟩ := mem_iUnion.1 hz
  obtain ⟨u, hu, rfl⟩ := GenBraidZ.edge_comp_subset _ _ e he
  obtain ⟨h1, h2⟩ := rest_strand_ne w b ha (e.val / (KS w b + 5))
  exact ⟨_, _, _, Nat.mod_lt _ (by omega), hu, Or.inl h1, Or.inl h2, rfl⟩

lemma rest_subset : (LS w b).rest (mS w b) ⊆ fS w b := (rest_subsetW w b).trans (WS_subset_fS w b)

/-- **The run of the kink**: the arc of `Q` and the strip of `N`. -/
lemma run_vert {T R : ℕ}
    (hT : T = (period (B1 w b).perm nLo - 2) * (KS w b + 5) + KS w b) (hR : R = T + (KS w b + 5))
    {i : ℕ} (hi : i < (lN w b).length) (h1 : T ≤ i) (h2 : i < R) :
    (lN w b)[i] 2 = hgt w b ∧ -((k : ℝ) + 2) ≤ (lN w b)[i] 1 ∧
      (w.length : ℝ) + 1 - DS w < (lN w b)[i] 0 := by
  have hP := two_le_period w b
  obtain ⟨j, rfl⟩ : ∃ j, i = T + j := ⟨i - T, by omega⟩
  rcases lt_or_ge j 5 with hj | hj
  · rw [lN_get_of_eq w b (q := period (B1 w b).perm nLo - 2) (r := KS w b + j) (by rw [hT]; ring_nf)
      (by omega), pow_period_sub_two]
    exact arcQ_vert w b hj
  · rw [lN_get_of_eq w b (q := period (B1 w b).perm nLo - 1) (r := j - 5)
      (by
        have e : period (B1 w b).perm nLo - 1 = (period (B1 w b).perm nLo - 2) + 1 := by omega
        rw [hT, e]; zify [hj]; ring_nf)
      (by omega), pow_period_sub_one]
    exact stripN_vert w b (by omega)

lemma divmod_of_eq {i q r M : ℕ} (h : i = q * M + r) (hr : r < M) : i / M = q ∧ i % M = r := by
  subst h
  have hM : 0 < M := by omega
  rw [show q * M + r = r + q * M by ring, Nat.add_mul_div_right _ _ hM, Nat.add_mul_mod_self_right,
    Nat.div_eq_of_lt hr, Nat.mod_eq_of_lt hr, zero_add]
  exact ⟨rfl, rfl⟩

/-- **The path left after the run lies in the four sets.** -/
lemma path_subsetW {T R : ℕ}
    (hT : T = (period (B1 w b).perm nLo - 2) * (KS w b + 5) + KS w b) (hR : R = T + (KS w b + 5)) :
    pathCarrier ℝ (((lN w b).rotate R).take (T + 6)) ⊆ WS w b := by
  have hP := two_le_period w b
  intro z hz
  have hz' := Polygon.pathCarrier_rotate_take ((B1 w b).comp (B1 w b).perm nLo) R (T + 6) hz
  obtain ⟨j, ⟨hj1, hjN⟩, hze⟩ := mem_iUnion₂.1 hz'
  obtain ⟨u, hu, rfl⟩ := GenBraidZ.edge_comp_subset _ _ _ hze
  have hN : ((B1 w b).comp (B1 w b).perm nLo).n + 1 =
      (period (B1 w b).perm nLo - 2) * (KS w b + 5) + 2 * (KS w b + 5) := by
    rw [GenBraidZ.comp_N]
    have e : period (B1 w b).perm nLo = (period (B1 w b).perm nLo - 2) + 2 := by omega
    conv_lhs => rw [e]
    ring
  show (B1 w b).pt (((B1 w b).perm ^ (((j + R) % (((B1 w b).comp (B1 w b).perm nLo).n + 1)) /
    (KS w b + 5))) nLo) (((j + R) % (((B1 w b).comp (B1 w b).perm nLo).n + 1)) % (KS w b + 5)) u ∈
    WS w b
  rw [hN]
  set X := (period (B1 w b).perm nLo - 2) * (KS w b + 5) with hX
  rcases lt_or_ge j 5 with hj | hj
  · -- the arc of `N`
    have hi : (j + R) % (X + 2 * (KS w b + 5)) = j + R := Nat.mod_eq_of_lt (by omega)
    obtain ⟨hq, hr⟩ := divmod_of_eq (i := j + R) (q := period (B1 w b).perm nLo - 1)
      (r := KS w b + j) (M := KS w b + 5)
      (by
        have e : period (B1 w b).perm nLo - 1 = (period (B1 w b).perm nLo - 2) + 1 := by omega
        rw [e, add_mul, one_mul, ← hX, hR, hT]; ring) (by omega)
    rw [hi, hq, hr, pow_period_sub_one]
    exact ⟨nN, _, _, by simp only [KS]; omega, hu, Or.inr (by simp only [KS]; omega),
      Or.inl (qS_ne_nN w).symm, rfl⟩
  · -- the passes before `N`
    have hi : (j + R) % (X + 2 * (KS w b + 5)) = j - 5 := by
      rw [show j + R = (j - 5) + (X + 2 * (KS w b + 5)) by omega, Nat.add_mod_right,
        Nat.mod_eq_of_lt (by omega)]
    rw [hi]
    set i := j - 5 with hidef
    have hiT : i < T := by omega
    have hdm := Nat.div_add_mod' i (KS w b + 5)
    have hql : i / (KS w b + 5) ≤ period (B1 w b).perm nLo - 2 := by
      by_contra hc
      have : (period (B1 w b).perm nLo - 2 + 1) * (KS w b + 5) ≤ i / (KS w b + 5) * (KS w b + 5) :=
        Nat.mul_le_mul_right _ (by omega)
      rw [add_mul, one_mul, ← hX] at this
      omega
    have hr := Nat.mod_lt i (show 0 < KS w b + 5 by omega)
    rcases lt_or_eq_of_le hql with hlt | heq
    · obtain ⟨h1, h2⟩ := pow_ne_of_lt w b hlt
      exact ⟨_, _, _, hr, hu, Or.inl h1, Or.inl h2, rfl⟩
    · rw [heq, pow_period_sub_two]
      rw [heq, ← hX] at hdm
      exact ⟨_, _, _, hr, hu, Or.inl (qS_ne_nN w), Or.inr (by simp only [KS] at *; omega), rfl⟩

lemma path_subset {T R : ℕ}
    (hT : T = (period (B1 w b).perm nLo - 2) * (KS w b + 5) + KS w b) (hR : R = T + (KS w b + 5)) :
    pathCarrier ℝ (((lN w b).rotate R).take (T + 6)) ⊆ fS w b :=
  (path_subsetW w b hT hR).trans (WS_subset_fS w b)

/-- **The fan.** The lifted closure reaches the component through the crossing with the arc of
`Q` and the strip of `N` cut away: the list from the start of the arc of `N` round to the start
of the arc of `Q`. -/
theorem reaches_fan {T R : ℕ}
    (hT : T = (period (B1 w b).perm nLo - 2) * (KS w b + 5) + KS w b) (hR : R = T + (KS w b + 5))
    (hRl5 : R + 5 = (lN w b).length) :
    (LS w b).Reaches (mS w b) (Polygon.ofList ℝ ((lN w b)[R] :: (((lN w b).drop (R + 1) ++
      (lN w b).take T) ++ [(lN w b)[T]'(by omega)]))
      (by simp only [List.length_cons, List.length_append, List.length_drop, List.length_take, List.length_singleton]; omega)) := by
  have hP := two_le_period w b
  have hRl : R < (lN w b).length := by omega
  have hTR : T < R := by omega
  have hTl : T < (lN w b).length := by omega
  have hlen := lN_length w b
  -- re-index the component to start at the pass of `nLo`
  obtain ⟨s0, -, hs0⟩ := (mS_spec w b).exists_pow_eq'
  have hm0 : (LS w b).comp (mS w b) = Polygon.ofList ℝ
      (List.ofFn ((B1 w b).verts (B1 w b).perm (repOf (B1 w b).perm (mS w b)))) (by simp) :=
    polyOf_eq_ofList _
  have r1 := (reaches_rotate (LS w b) (mS w b) _ _ hm0 (s0 * (KS w b + 5))).congr
    ((GenBraidZ.ofFn_verts_rotate _ _ _ s0).trans (by rw [hs0]))
  refine r1.trans' fun L1 m1 h1 e1 => ?_
  have r2 := (reaches_rotate L1 m1 (lN w b) _ h1 R).congr (rotate_split (lN w b) hTR hRl)
  refine r2.trans' fun L2 m2 h2 e2 => ?_
  -- the apex
  have hx : (lN w b)[R] = (B1 w b).pt nN (KS w b) 0 := by
    rw [lN_get_of_eq w b (q := period (B1 w b).perm nLo - 1) (r := KS w b)
      (by
        have e : period (B1 w b).perm nLo - 1 = (period (B1 w b).perm nLo - 2) + 1 := by omega
        rw [hR, hT, e]; ring) (by omega), pow_period_sub_one]
  obtain ⟨hx2, hx0, hx1⟩ := apex_vert w b
  rw [← hx] at hx2 hx0 hx1
  have ht : (lN w b).drop (R + 1) ++ (lN w b).take T ≠ [] := by
    intro h
    have := congrArg List.length h
    simp only [List.length_cons, List.length_append, List.length_drop, List.length_take, List.length_singleton] at this
    simp only [List.length_nil] at this; omega
  refine reaches_dropFan (DS_pos w) (hgt_cases w b) _ _ _ ht hx2 hx0 hx1 _ L2 m2 _ h2 ?_ ?_
  · -- the run
    intro p hp
    rcases List.mem_cons.1 hp with rfl | hp
    · exact run_vert w b hT hR hTl le_rfl hTR
    · obtain ⟨j, hj, rfl⟩ := List.mem_iff_getElem.1 hp
      simp only [List.length_drop, List.length_take] at hj
      rw [List.getElem_drop, List.getElem_take]
      exact run_vert w b hT hR _ (by omega) (by omega)
  · -- the path and the rest
    rw [e2, e1]
    refine union_subset ?_ (rest_subset w b)
    have hl : ((lN w b).drop (R + 1) ++ (lN w b).take T).length = T + 4 := by
      simp only [List.length_cons, List.length_append, List.length_drop, List.length_take, List.length_singleton]
      omega
    rw [← take_cons_append_cons, ← rotate_split (lN w b) hTR hRl, hl]
    exact path_subset w b hT hR

end FanStep

/-! ## Near the last slab -/

section Near

open GenBraid (period)

lemma strip_coords (p : Fin (k + 2)) {kk : ℕ} (hA : kk < KS w b) (u : ℝ) :
    (B1 w b).pt p kk u 0 = ((kk : ℝ) + u) / 2 ∧
    (B1 w b).pt p kk u 1 = (1 - u) * (stabPos w b 1 p kk).1 + u * (stabPos w b 1 p (kk + 1)).1 ∧
    (B1 w b).pt p kk u 2 = (1 - u) * (stabPos w b 1 p kk).2 + u * (stabPos w b 1 p (kk + 1)).2 := by
  have hyz := stabBraid_lerpYZ w b one_mem_Icc p ⟨kk, hA⟩ u
  refine ⟨?_, by rw [GenBraidZ.pt_strip_one _ p hA, hyz], by rw [GenBraidZ.pt_strip_two _ p hA, hyz]⟩
  rw [GenBraidZ.pt_strip_zero _ p hA]
  show (1 - u) * (((Fin.castSucc (⟨kk, hA⟩ : Fin _)).val : ℝ) / 2) +
    u * (((Fin.succ (⟨kk, hA⟩ : Fin _)).val : ℝ) / 2) = _
  simp; ring

lemma arc_coords (p : Fin (k + 2)) {kk : ℕ} (hA : ¬ kk < KS w b) (u : ℝ) :
    (B1 w b).pt p kk u 0 =
      (closureRect ((w.length : ℝ) + 1) (lvl ((B1 w b).perm p)) (kk - KS w b) u).1 ∧
    (B1 w b).pt p kk u 1 =
      (closureRect ((w.length : ℝ) + 1) (lvl ((B1 w b).perm p)) (kk - KS w b) u).2 ∧
    (B1 w b).pt p kk u 2 = (B1 w b).ζ ((B1 w b).perm p) := by
  refine ⟨?_, ?_, GenBraidZ.pt_arc_two _ p hA u⟩
  · rw [GenBraidZ.pt_arc_zero _ p hA, B1_x_last]
  · rw [GenBraidZ.pt_arc_one _ p hA, B1_x_last]

lemma B1_perm_eq_nLo_iff (p : Fin (k + 2)) : (B1 w b).perm p = nLo ↔ p = nN := by
  constructor
  · intro h; exact (B1 w b).perm.injective (h.trans (B1_perm_nN w b).symm)
  · rintro rfl; exact B1_perm_nN w b

/-- An old strand off the crossing stays at `y ≥ -k` on the last slab. -/
lemma other_y {p : Fin (k + 2)} (hp : p ≠ nN) (hq : p ≠ qS w) {i : ℕ} (hi : i ≤ 2) :
    (stabPos w b 1 p (2 * w.length + i)).1 = -lvl (endOld w p) ∧
      -(k : ℝ) ≤ -lvl (endOld w p) := by
  have hq' : endOld w p ≠ nLo := fun h => hq ((eq_qS_iff w p).2 h)
  refine ⟨by rw [stabPos_other w b 1 hp hq' i hi], ?_⟩
  have := lvl_le_of_ne hq' (endOld_ne_nN w hp)
  linarith

lemma qS_eq_of_nil (h : w = []) : qS w = nLo := by
  subst h
  apply (endPerm (inclW ([] : BraidWord (k + 1)))).injective
  rw [show endPerm (inclW ([] : BraidWord (k + 1))) (qS []) = nLo from endOld_qS []]
  simp [endPerm, prefixPerm, inclW]

/-- **Near the last slab, below `y = -k`, the pieces are the end of `N`'s arc start or the last
two pieces of `Q`.** -/
theorem near_points {z : Fin 3 → ℝ} (hz : z ∈ WS w b) (h0 : (w.length : ℝ) ≤ z 0)
    (h0' : z 0 ≤ (w.length : ℝ) + 1) (h1 : z 1 < -(k : ℝ)) :
    z = (B1 w b).pt nN (KS w b) 0 ∨
      (∃ u ∈ Icc (0 : ℝ) 1, z = (B1 w b).pt (qS w) (2 * w.length) u) ∨
      (∃ u ∈ Icc (0 : ℝ) 1, z = (B1 w b).pt (qS w) (2 * w.length + 1) u) := by
  obtain ⟨p, kk, u, hkk, hu, hN, hQ, rfl⟩ := hz
  have hK := KS_eq w b
  obtain ⟨hu0, hu1⟩ := hu
  have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  have hL0 : (0 : ℝ) ≤ w.length := Nat.cast_nonneg _
  by_cases hA : kk < KS w b
  · have hp : p ≠ nN := hN.resolve_right (by omega)
    obtain ⟨c0, c1, -⟩ := strip_coords w b p hA u
    rw [c0] at h0 h0'
    rw [c1] at h1
    rcases lt_or_ge kk (2 * w.length) with hlt | hge
    · -- the right end of the slab before: `kk = 2L - 1`, `u = 1`
      have hkk1 : (kk : ℝ) + 1 ≤ 2 * w.length := by exact_mod_cast hlt
      have hu' : u = 1 := by linarith
      have hk' : kk + 1 = 2 * w.length := by
        have : (2 * w.length : ℝ) ≤ kk + 1 := by linarith
        have : 2 * w.length ≤ kk + 1 := by exact_mod_cast this
        omega
      subst hu'
      have e1 := (B1 w b).pt_one_succ p (k := kk) (by simp only [KS] at hA; omega)
      rw [hk'] at e1
      rw [e1]
      by_cases hq : p = qS w
      · subst hq; exact Or.inr (Or.inl ⟨0, ⟨le_rfl, zero_le_one⟩, rfl⟩)
      · exfalso
        obtain ⟨e, hle⟩ := other_y w b hp hq (i := 0) (by norm_num)
        rw [Nat.add_zero] at e
        rw [hk', e] at h1
        linarith
    · obtain ⟨i, rfl⟩ : ∃ i, kk = 2 * w.length + i := ⟨kk - 2 * w.length, by omega⟩
      have hi : i ≤ 1 := by omega
      by_cases hq : p = qS w
      · subst hq
        interval_cases i
        · exact Or.inr (Or.inl ⟨u, ⟨hu0, hu1⟩, by simp only [Nat.add_zero]⟩)
        · exact Or.inr (Or.inr ⟨u, ⟨hu0, hu1⟩, rfl⟩)
      · exfalso
        obtain ⟨e, hle⟩ := other_y w b hp hq (i := i) (by omega)
        obtain ⟨e', -⟩ := other_y w b hp hq (i := i + 1) (by omega)
        rw [Nat.add_assoc, e, e'] at h1
        nlinarith
  · have hp : p ≠ qS w := hQ.resolve_right hA
    obtain ⟨c0, c1, -⟩ := arc_coords w b p hA u
    rw [c0] at h0 h0'
    rw [c1] at h1
    have hj : kk - KS w b < 5 := by simp only [KS] at *; omega
    have hl1 := one_le_lvl ((B1 w b).perm p)
    have hpN : (B1 w b).perm p ≠ nN := fun h => hp ((B1_perm_eq_nN_iff w b p).1 h)
    -- the level of the arc
    have hlev : p ≠ nN → lvl ((B1 w b).perm p) ≤ k := fun h =>
      lvl_le_of_ne (fun e => h ((B1_perm_eq_nLo_iff w b p).1 e)) hpN
    obtain ⟨j, hjdef⟩ : ∃ j, j = kk - KS w b := ⟨_, rfl⟩
    rw [← hjdef] at h0 h0' h1 hj
    interval_cases j
    · simp only [closureRect] at h0 h0' h1
      by_cases hpn : p = nN
      · subst hpn
        have hu' : u = 0 := by nlinarith
        subst hu'
        left
        rw [show kk = KS w b by omega]
      · have := hlev hpn; linarith
    · simp only [closureRect] at h0'; linarith
    · simp only [closureRect] at h1; linarith
    · simp only [closureRect] at h0; linarith
    · simp only [closureRect] at h0 h1
      by_cases hpn : p = nN
      · subst hpn
        rw [B1_perm_nN, lvl_nLo] at h0
        have hL : (w.length : ℝ) = 0 := by nlinarith
        have hu' : u = 1 := by nlinarith
        have hw : w = [] := List.eq_nil_of_length_eq_zero (by exact_mod_cast hL)
        subst hu'
        have e1 := (B1 w b).pt_one_last nN
        rw [show kk = 2 * (stabW w b).length + 4 by simp only [KS] at *; omega, e1, B1_perm_nN,
          ← qS_eq_of_nil w hw]
        refine Or.inr (Or.inl ⟨0, ⟨le_rfl, zero_le_one⟩, ?_⟩)
        have : 2 * w.length = 0 := by simp [hw]
        rw [this]
      · have := hlev hpn; linarith

end Near

/-! ## The last two cuts -/

section LastCuts

lemma Q0_coords (u : ℝ) :
    (B1 w b).pt (qS w) (2 * w.length) u 0 = (w.length : ℝ) + u / 2 ∧
    (B1 w b).pt (qS w) (2 * w.length) u 1 = -((k : ℝ) + 1) - u ∧
    (B1 w b).pt (qS w) (2 * w.length) u 2 = 0 := by
  have hA : 2 * w.length < KS w b := by rw [KS_eq]; omega
  obtain ⟨c0, c1, c2⟩ := strip_coords w b (qS w) hA u
  have h0 := stabPos_Q_tail0 w b 1 (qS_ne_nN w) (endOld_qS w)
  have h1 := stabPos_Q_tail1 w b 1 (qS_ne_nN w) (endOld_qS w)
  rw [c0, c1, c2, h0, h1]
  refine ⟨by push_cast; ring, by ring, by ring⟩

lemma Q1_coords (u : ℝ) :
    (B1 w b).pt (qS w) (2 * w.length + 1) u 0 = (w.length : ℝ) + 1 / 2 + u / 2 ∧
    (B1 w b).pt (qS w) (2 * w.length + 1) u 1 = -((k : ℝ) + 2) ∧
    (B1 w b).pt (qS w) (2 * w.length + 1) u 2 = u * hgt w b := by
  have hA : 2 * w.length + 1 < KS w b := by rw [KS_eq]; omega
  obtain ⟨c0, c1, c2⟩ := strip_coords w b (qS w) hA u
  have h1 := stabPos_Q_tail1 w b 1 (qS_ne_nN w) (endOld_qS w)
  have h2 := stabPos_Q_tail2 w b 1 (qS_ne_nN w) (endOld_qS w)
  rw [c0, c1, c2, h1, h2]
  refine ⟨by push_cast; ring, by ring, by ring⟩

lemma C0_coords :
    (B1 w b).pt nN (KS w b) 0 0 = (w.length : ℝ) + 1 ∧
    (B1 w b).pt nN (KS w b) 0 1 = -((k : ℝ) + 1) ∧ (B1 w b).pt nN (KS w b) 0 2 = 0 := by
  have hA : ¬ KS w b < KS w b := lt_irrefl _
  obtain ⟨c0, c1, c2⟩ := arc_coords w b nN hA 0
  rw [c0, c1, c2, B1_perm_nN, lvl_nLo, Nat.sub_self, B1_ζ, if_neg nLo_ne_nN]
  simp only [closureRect]
  refine ⟨?_, ?_, ?_⟩ <;> first | trivial | ring | simp

lemma A0_eq : (B1 w b).pt (qS w) (KS w b) 0 = (B1 w b).pt (qS w) (2 * w.length + 1) 1 := by
  rw [(B1 w b).pt_one_succ (qS w) (k := 2 * w.length + 1) (by simp; omega)]
  congr 1; rw [KS_eq]

lemma Q1_zero : (B1 w b).pt (qS w) (2 * w.length + 1) 0 = (B1 w b).pt (qS w) (2 * w.length) 1 :=
  ((B1 w b).pt_one_succ (qS w) (k := 2 * w.length) (by simp; omega)).symm

lemma triPt_coord (y x c : Fin 3 → ℝ) (s u : ℝ) (i : Fin 3) :
    triPt y x c (s, u) i = y i + s * (x i - y i) + u * (c i - y i) := by
  simp [triPt]

lemma triPt_mem_left (y x c : Fin 3 → ℝ) {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) :
    triPt y x c (0, u) ∈ segment ℝ y c := by
  rw [segment_eq_image']
  exact ⟨u, hu, by simp [triPt]⟩

lemma triPt_apex (y x c : Fin 3 → ℝ) : triPt y x c ((1 : ℝ), (0 : ℝ)) ∈ segment ℝ c x := by
  convert right_mem_segment ℝ c x using 1
  simp [triPt]

/-- **The climb of `Q`**: the triangle from the top of the climb to the apex. -/
theorem tri1_subset {S : Set (Fin 3 → ℝ)} (hS : S ⊆ WS w b) :
    convexHull ℝ {(B1 w b).pt (qS w) (2 * w.length + 1) 0, (B1 w b).pt nN (KS w b) 0,
      (B1 w b).pt (qS w) (KS w b) 0} ∩ S ⊆
      segment ℝ ((B1 w b).pt (qS w) (2 * w.length + 1) 0) ((B1 w b).pt (qS w) (KS w b) 0) ∪
      segment ℝ ((B1 w b).pt (qS w) (KS w b) 0) ((B1 w b).pt nN (KS w b) 0) := by
  obtain ⟨y0, y1, y2⟩ := Q1_coords w b 0
  obtain ⟨x0, x1, x2⟩ := C0_coords w b
  obtain ⟨c0, c1, c2⟩ := Q1_coords w b 1
  rw [← A0_eq] at c0 c1 c2
  set y := (B1 w b).pt (qS w) (2 * w.length + 1) 0
  set x := (B1 w b).pt nN (KS w b) 0
  set c := (B1 w b).pt (qS w) (KS w b) 0
  rintro z ⟨hz, hzS⟩
  obtain ⟨⟨s, u⟩, ⟨hs, hu, hsu⟩, rfl⟩ := convexHull_triple_subset_image (𝕜 := ℝ) y x c hz
  simp only at hs hu hsu
  have z0 := triPt_coord y x c s u 0
  have z1 := triPt_coord y x c s u 1
  have z2 := triPt_coord y x c s u 2
  rw [y0, x0, c0] at z0; rw [y1, x1, c1] at z1; rw [y2, x2, c2] at z2
  have hD := DS_pos w
  have hH : hgt w b ≠ 0 := by
    rcases hgt_cases w b with h | h <;> rw [h] <;> [exact hD.ne'; exact neg_ne_zero.2 hD.ne']
  rcases near_points w b (hS hzS) (by rw [z0]; nlinarith) (by rw [z0]; nlinarith)
    (by rw [z1]; nlinarith) with h | ⟨v, ⟨hv0, hv1⟩, h⟩ | ⟨v, ⟨hv0, hv1⟩, h⟩
  · -- the apex
    rw [h]; exact Or.inr (right_mem_segment ℝ c x)
  · -- the half-slab before the climb: only its end, `y`
    obtain ⟨v0, -, v2⟩ := Q0_coords w b v
    rw [h] at z0 z2
    rw [v2] at z2
    rw [v0] at z0
    have hu0 : u = 0 := by
      have : u * hgt w b = 0 := by linear_combination -z2
      rcases mul_eq_zero.mp this with h' | h'
      · exact h'
      · exact absurd h' hH
    subst hu0
    have hs0 : s = 0 := by linarith
    subst hs0
    exact Or.inl (triPt_mem_left y x c ⟨le_rfl, zero_le_one⟩)
  · -- the climb itself: the edge `[y, c]`
    obtain ⟨-, v1, -⟩ := Q1_coords w b v
    rw [h, v1] at z1
    have hs0 : s = 0 := by linarith
    subst hs0
    exact Or.inl (triPt_mem_left y x c ⟨hu, by linarith⟩)

/-- **The last half-slab of `Q`**: the triangle from its start to the apex. -/
theorem tri2_subset {S : Set (Fin 3 → ℝ)} (hS : S ⊆ WS w b) :
    convexHull ℝ {(B1 w b).pt (qS w) (2 * w.length) 0, (B1 w b).pt nN (KS w b) 0,
      (B1 w b).pt (qS w) (2 * w.length + 1) 0} ∩ S ⊆
      segment ℝ ((B1 w b).pt (qS w) (2 * w.length) 0) ((B1 w b).pt (qS w) (2 * w.length + 1) 0) ∪
      segment ℝ ((B1 w b).pt (qS w) (2 * w.length + 1) 0) ((B1 w b).pt nN (KS w b) 0) := by
  obtain ⟨y0, y1, y2⟩ := Q0_coords w b 0
  obtain ⟨x0, x1, x2⟩ := C0_coords w b
  obtain ⟨c0, c1, c2⟩ := Q1_coords w b 0
  set y := (B1 w b).pt (qS w) (2 * w.length) 0
  set x := (B1 w b).pt nN (KS w b) 0
  set c := (B1 w b).pt (qS w) (2 * w.length + 1) 0
  rintro z ⟨hz, hzS⟩
  obtain ⟨⟨s, u⟩, ⟨hs, hu, hsu⟩, rfl⟩ := convexHull_triple_subset_image (𝕜 := ℝ) y x c hz
  simp only at hs hu hsu
  have z0 := triPt_coord y x c s u 0
  have z1 := triPt_coord y x c s u 1
  rw [y0, x0, c0] at z0; rw [y1, x1, c1] at z1
  rcases near_points w b (hS hzS) (by rw [z0]; nlinarith) (by rw [z0]; nlinarith)
    (by rw [z1]; nlinarith) with h | ⟨v, ⟨hv0, hv1⟩, h⟩ | ⟨v, ⟨hv0, hv1⟩, h⟩
  · rw [h]; exact Or.inr (right_mem_segment ℝ c x)
  · obtain ⟨v0, v1, -⟩ := Q0_coords w b v
    rw [h] at z0 z1
    rw [v0] at z0
    rw [v1] at z1
    have hs0 : s = 0 := by linarith
    subst hs0
    exact Or.inl (triPt_mem_left y x c ⟨hu, by linarith⟩)
  · obtain ⟨-, v1, -⟩ := Q1_coords w b v
    rw [h, v1] at z1
    have hu1 : u = 1 := by linarith
    have hs0 : s = 0 := by linarith
    subst hu1 hs0
    exact Or.inl (triPt_mem_left y x c ⟨zero_le_one, le_rfl⟩)

end LastCuts

/-! ## The cut chain -/

section Chain

open GenBraid (period)
open PolygonalLink

lemma take_split_two {α : Type*} (l : List α) {n : ℕ} (h2 : 2 ≤ n) (hn : n ≤ l.length) :
    l.take n = l.take (n - 2) ++ [l[n - 2]'(by omega), l[n - 1]'(by omega)] := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 2 := ⟨n - 2, by omega⟩
  have e1 : m + 2 - 2 = m := by omega
  have e2 : m + 2 - 1 = m + 1 := by omega
  simp only [e1, e2]
  rw [List.take_succ_eq_append_getElem (by omega), List.take_succ_eq_append_getElem (by omega),
    List.append_assoc]
  rfl

/-- The midpoint of the last edge. -/
noncomputable def midS (y x : Fin 3 → ℝ) : Fin 3 → ℝ := (2⁻¹ : ℝ) • y + (2⁻¹ : ℝ) • x

lemma midS_mem (y x : Fin 3 → ℝ) : midS y x ∈ openSegment ℝ y x :=
  ⟨2⁻¹, 2⁻¹, by norm_num, by norm_num, by norm_num, rfl⟩

/-- **The cut chain.** After the fan, the two corners of `Q` before its arc are cut and the
midpoint of the closing edge is put back: the component through the crossing becomes the
list from the start of the arc of `N` round to vertex `2L` of `Q`, closed by the midpoint of the
edge from there to the start of the arc of `N`. -/
theorem reaches_cut {T R : ℕ}
    (hT : T = (period (B1 w b).perm nLo - 2) * (KS w b + 5) + KS w b) (hR : R = T + (KS w b + 5))
    (hRl5 : R + 5 = (lN w b).length) :
    (LS w b).Reaches (mS w b) (Polygon.ofList ℝ ((lN w b)[R] :: (((lN w b).drop (R + 1) ++
      (lN w b).take (T - 2)) ++ [(lN w b)[T - 2]'(by omega),
        midS ((lN w b)[T - 2]'(by omega)) ((lN w b)[R]'(by omega))]))
      (by simp only [List.length_cons, List.length_append, List.length_drop, List.length_take,
        List.length_singleton, List.length_nil]; omega)) := by
  have hP := two_le_period w b
  have hRl : R < (lN w b).length := by omega
  have hTR : T < R := by omega
  have hKS := KS_eq w b
  have hT2 : 2 ≤ T := by rw [hT]; omega
  obtain ⟨X, hX⟩ : ∃ X, X = (period (B1 w b).perm nLo - 2) * (KS w b + 5) := ⟨_, rfl⟩
  -- the vertices
  have hx : (lN w b)[R] = (B1 w b).pt nN (KS w b) 0 := by
    rw [lN_get_of_eq w b (q := period (B1 w b).perm nLo - 1) (r := KS w b)
      (by
        have e : period (B1 w b).perm nLo - 1 = (period (B1 w b).perm nLo - 2) + 1 := by omega
        rw [hR, hT, e]; ring) (by omega), pow_period_sub_one]
  have hc : (lN w b)[T]'(by omega) = (B1 w b).pt (qS w) (KS w b) 0 := by
    rw [lN_get_of_eq w b (q := period (B1 w b).perm nLo - 2) (r := KS w b) hT (by omega),
      pow_period_sub_two]
  have hy1 : (lN w b)[T - 1]'(by omega) = (B1 w b).pt (qS w) (2 * w.length + 1) 0 := by
    rw [lN_get_of_eq w b (q := period (B1 w b).perm nLo - 2) (r := 2 * w.length + 1)
      (by rw [← hX] at hT ⊢; omega) (by omega), pow_period_sub_two]
  have hy2 : (lN w b)[T - 2]'(by omega) = (B1 w b).pt (qS w) (2 * w.length) 0 := by
    rw [lN_get_of_eq w b (q := period (B1 w b).perm nLo - 2) (r := 2 * w.length)
      (by rw [← hX] at hT ⊢; omega) (by omega), pow_period_sub_two]
  have e0 : (lN w b)[R] :: (((lN w b).drop (R + 1) ++ (lN w b).take T) ++ [(lN w b)[T]'(by omega)]) =
      (lN w b)[R] :: ((((lN w b).drop (R + 1) ++ (lN w b).take (T - 2)) ++
        [(lN w b)[T - 2]'(by omega)]) ++ [(lN w b)[T - 1]'(by omega), (lN w b)[T]'(by omega)]) := by
    rw [take_split_two (lN w b) hT2 (by omega)]
    simp only [List.append_assoc, List.cons_append, List.singleton_append, List.nil_append]
  set x := (lN w b)[R]
  set c := (lN w b)[T]'(by omega)
  set y1 := (lN w b)[T - 1]'(by omega)
  set y2 := (lN w b)[T - 2]'(by omega)
  set t' := (lN w b).drop (R + 1) ++ (lN w b).take (T - 2)
  have ht' : t' ≠ [] := by
    intro h
    have := congrArg List.length h
    simp only [t', List.length_append, List.length_drop, List.length_nil] at this; omega
  -- the path after the fan lies in the pieces
  have hfan : pathCarrier ℝ (x :: (((lN w b).drop (R + 1) ++ (lN w b).take T) ++ [c])) ⊆ WS w b := by
    have hl : ((lN w b).drop (R + 1) ++ (lN w b).take T).length = T + 4 := by
      simp only [List.length_append, List.length_drop, List.length_take]
      omega
    rw [← take_cons_append_cons, ← rotate_split (lN w b) hTR hRl, hl]
    exact path_subsetW w b hT hR
  rw [e0] at hfan
  have r0 := (reaches_fan w b hT hR hRl5).congr e0
  refine r0.trans' fun L1 m1 h1 e1 => ?_
  -- drop the start of the arc of `Q`
  have hT1 : convexHull ℝ {y1, x, c} ∩ (pathCarrier ℝ (x :: ((t' ++ [y2]) ++ [y1, c])) ∪
      L1.rest m1) ⊆ segment ℝ y1 c ∪ segment ℝ c x := by
    have := tri1_subset w b (union_subset hfan (e1 ▸ rest_subsetW w b))
    rwa [← hy1, ← hx, ← hc] at this
  have r1 := (reaches_drop L1 m1 x y1 c (t' ++ [y2]) (by simp) _ h1 hT1).congr
    (show x :: ((t' ++ [y2]) ++ [y1]) = x :: (t' ++ [y2, y1]) by simp)
  refine r1.trans' fun L2 m2 h2 e2 => ?_
  -- drop vertex `2L + 1` of `Q`
  have hsub : pathCarrier ℝ (x :: (t' ++ [y2, y1])) ⊆
      pathCarrier ℝ (x :: ((t' ++ [y2]) ++ [y1, c])) := by
    have e := pathCarrier_append_cons (𝕜 := ℝ) (x :: (t' ++ [y2])) [c] y1
    have l1 : x :: ((t' ++ [y2]) ++ [y1, c]) = (x :: (t' ++ [y2])) ++ y1 :: [c] := by simp
    have l2 : x :: (t' ++ [y2, y1]) = (x :: (t' ++ [y2])) ++ [y1] := by simp
    rw [l1, l2, e]
    exact subset_union_left
  have hT2' : convexHull ℝ {y2, x, y1} ∩ (pathCarrier ℝ (x :: (t' ++ [y2, y1])) ∪ L2.rest m2) ⊆
      segment ℝ y2 y1 ∪ segment ℝ y1 x := by
    have := tri2_subset w b (union_subset (hsub.trans hfan) ((e2.trans e1) ▸ rest_subsetW w b))
    rwa [← hy1, ← hx, ← hy2] at this
  have r2 := reaches_drop L2 m2 x y2 y1 t' ht' _ h2 hT2'
  refine r2.trans' fun L3 m3 h3 _ => ?_
  -- put back the midpoint of the closing edge
  exact reaches_insert L3 m3 x y2 (midS y2 x) t' _ h3 (midS_mem y2 x)

end Chain

end GenBraid

end QOU.MathlibExt.PL
