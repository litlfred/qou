/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.UnrollSimple
import BraidKnotOctonion.PLListPolygon
import BraidKnotOctonion.PLVertexSlide
import BraidKnotOctonion.Topology.PL.Braiding.Count
import Mathlib.Algebra.BigOperators.Fin

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# A graded braided link is an angular closed braid

A braided link is **graded** (`PolygonalLink.IsGraded`) when no vertex direction lies strictly
inside the cone of any edge. Then the link *is* an angular closed braid, up to relabelling: it
is `passClosure M σ (angVert d D)` with its components permuted and re-indexed.

## The construction

Write `ray i j` for the `ℓ¹`-unit horizontal direction of vertex `j` of component `i`.

* **Determinism.** Two vertices on one ray have their successors on one ray
  (`sameRay_of_empty`): both successor cones are empty.
* So the rays of component `0` repeat with a period `M`, the least `m > 0` with
  `ray 0 m = ray 0 0`, and `ray 0 0, …, ray 0 (M - 1)` are distinct.
* **Covering.** The cones `[ray 0 k, ray 0 (k + 1))` cover the plane
  (`exists_mem_cone_of_cycle`); a vertex direction lies in one and, the cone being empty, on its
  starting ray. So every vertex of every component sits on one of the `M` rays, and following a
  component steps through them in order.
* Each component `i` has a vertex `s i` on the first ray, and its vertex count is `w i * M`:
  `w i` passes. The strands are the pairs `(i, q)`, `q < w i`, numbered by `finSigmaFinEquiv`;
  `σ` advances `q` cyclically. Vertex `k` of pass `(i, q)` is vertex `s i + q M + k` of
  component `i`, written `angVert d D` with `d k = ray 0 k` and `D` its projective data.
* The pieces of the passes are the edges of the link, so they are jointly injective; the
  closure's component through a strand of block `i` is component `i` re-indexed.

## What is a DEFINITION here

* `hor v` — the horizontal part `(v 0, v 1)`.
* `PolygonalLink.IsGraded L` — braided, and no vertex direction strictly inside an edge cone.

## What is a THEOREM here

* `PolygonalLink.IsGraded.exists_angular` — **a graded braided link with a component is
  Δ-equivalent (by one relabelling) to the closure of an angular closed braid** whose data are
  positive, whose directions turn positively and once around the axis, and whose strands are
  slab-distinct.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GenBraid (period period_pos reps repOf repOf_mem)

/-- The horizontal part of a point of `ℝ³`. -/
def hor (v : Fin 3 → ℝ) : ℝ × ℝ := (v 0, v 1)

lemma turn_eq_det2 (a b : Fin 3 → ℝ) : turn a b = det2 (hor a) (hor b) := rfl

namespace PolygonalLink

/-- **A graded braided link**: braided, and no vertex direction lies strictly inside the cone of
an edge. -/
def IsGraded (L : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop :=
  L.IsBraided ∧ ∀ (i : Fin L.k) (e : Fin ((L.comp i).n + 1)) (j : Fin L.k)
    (c : Fin ((L.comp j).n + 1)),
    ¬ (0 < turn ((L.comp i).v e) ((L.comp j).v c) ∧
      0 < turn ((L.comp j).v c) ((L.comp i).v ((L.comp i).next e)))

end PolygonalLink

/-! ## 1. Positive rescaling and `nrm` -/

lemma l1_smul_nrm {v : ℝ × ℝ} (hv : v ≠ 0) : v = (|v.1| + |v.2|) • nrm v := by
  rw [nrm, smul_smul, mul_inv_cancel₀ (l1_pos hv).ne', one_smul]

lemma det2_nrm (a b : ℝ × ℝ) :
    det2 (nrm a) (nrm b) = (|a.1| + |a.2|)⁻¹ * (|b.1| + |b.2|)⁻¹ * det2 a b := by
  rw [nrm, nrm, det2_smul_left, det2_smul_right]; ring

lemma det2_nrm_pos_iff {a b : ℝ × ℝ} (ha : a ≠ 0) (hb : b ≠ 0) :
    0 < det2 (nrm a) (nrm b) ↔ 0 < det2 a b := by
  rw [det2_nrm]
  have h1 := inv_pos.2 (l1_pos ha)
  have h2 := inv_pos.2 (l1_pos hb)
  constructor
  · intro h; exact pos_of_mul_pos_right h (mul_pos h1 h2).le
  · intro h; positivity

lemma det2_nrm_left_pos_iff {a b : ℝ × ℝ} (ha : a ≠ 0) :
    0 < det2 (nrm a) b ↔ 0 < det2 a b := by
  rw [nrm, det2_smul_left]
  have h1 := inv_pos.2 (l1_pos ha)
  constructor
  · intro h; exact pos_of_mul_pos_right h h1.le
  · intro h; positivity

lemma det2_nrm_right_pos_iff {a b : ℝ × ℝ} (hb : b ≠ 0) :
    0 < det2 a (nrm b) ↔ 0 < det2 a b := by
  rw [nrm, det2_smul_right]
  have h1 := inv_pos.2 (l1_pos hb)
  constructor
  · intro h; exact pos_of_mul_pos_right h h1.le
  · intro h; positivity

lemma nrm_ne_zero {v : ℝ × ℝ} (hv : v ≠ 0) : nrm v ≠ 0 := by
  intro h
  have := nrm_l1 hv
  rw [h] at this
  simp at this

/-! ## 2. Vertices with natural-number indices -/

namespace Unroll

variable (L : PolygonalLink ℝ (Fin 3 → ℝ))

/-- The number of vertices of component `i`. -/
def cnt (i : Fin L.k) : ℕ := (L.comp i).n + 1

lemma cnt_pos (i : Fin L.k) : 0 < cnt L i := Nat.succ_pos _

/-- Vertex `j` of component `i`, read cyclically. -/
def vx (i : Fin L.k) (j : ℕ) : Fin 3 → ℝ :=
  (L.comp i).v ⟨j % cnt L i, Nat.mod_lt _ (cnt_pos L i)⟩

lemma vx_mod (i : Fin L.k) (j : ℕ) : vx L i (j % cnt L i) = vx L i j := by
  simp only [vx, Nat.mod_mod]

lemma vx_add_mul (i : Fin L.k) (j t : ℕ) : vx L i (j + t * cnt L i) = vx L i j := by
  simp only [vx, Nat.add_mul_mod_self_right]

lemma vx_fin (i : Fin L.k) (e : Fin ((L.comp i).n + 1)) : vx L i e.val = (L.comp i).v e := by
  simp only [vx]; congr 1; exact Fin.ext (Nat.mod_eq_of_lt e.isLt)

lemma vx_succ (i : Fin L.k) (j : ℕ) :
    vx L i (j + 1) =
      (L.comp i).v ((L.comp i).next ⟨j % cnt L i, Nat.mod_lt _ (cnt_pos L i)⟩) := by
  simp only [vx]
  congr 1
  apply Fin.ext
  rw [Polygon.next_val]
  simp only [cnt]
  have h := Nat.mod_lt j (show 0 < (L.comp i).n + 1 by omega)
  split_ifs with hj
  · rw [Nat.add_mod, hj]
    simp
  · rw [Nat.add_mod]
    have : j % ((L.comp i).n + 1) + 1 < (L.comp i).n + 1 := by omega
    rw [Nat.mod_eq_of_lt (show 1 < (L.comp i).n + 1 by have := (L.comp i).two_le; omega),
      Nat.mod_eq_of_lt this]

/-- The `ℓ¹`-unit horizontal direction of a vertex. -/
noncomputable def ray (i : Fin L.k) (j : ℕ) : ℝ × ℝ := nrm (hor (vx L i j))

lemma ray_mod (i : Fin L.k) (j : ℕ) : ray L i (j % cnt L i) = ray L i j := by
  simp only [ray, vx_mod]

variable {L} (hL : L.IsGraded)
include hL

lemma hor_ne (i : Fin L.k) (j : ℕ) : hor (vx L i j) ≠ 0 := by
  intro h
  exact (hL.1 i).not_mem_axis _ ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩

lemma ray_l1 (i : Fin L.k) (j : ℕ) : |(ray L i j).1| + |(ray L i j).2| = 1 :=
  nrm_l1 (hor_ne hL i j)

lemma ray_ne (i : Fin L.k) (j : ℕ) : ray L i j ≠ 0 := nrm_ne_zero (hor_ne hL i j)

lemma ray_step (i : Fin L.k) (j : ℕ) : 0 < det2 (ray L i j) (ray L i (j + 1)) := by
  rw [ray, ray, det2_nrm_pos_iff (hor_ne hL i j) (hor_ne hL i (j + 1)), vx_succ, ← turn_eq_det2]
  have := hL.1 i ⟨j % cnt L i, Nat.mod_lt _ (cnt_pos L i)⟩
  rwa [show (L.comp i).v ⟨j % cnt L i, _⟩ = vx L i j from rfl] at this

lemma ray_empty (i : Fin L.k) (j : ℕ) (i' : Fin L.k) (j' : ℕ) :
    ¬ (0 < det2 (ray L i j) (ray L i' j') ∧ 0 < det2 (ray L i' j') (ray L i (j + 1))) := by
  rw [ray, ray, ray, det2_nrm_pos_iff (hor_ne hL i j) (hor_ne hL i' j'),
    det2_nrm_pos_iff (hor_ne hL i' j') (hor_ne hL i (j + 1)), vx_succ, ← turn_eq_det2,
    ← turn_eq_det2]
  have := hL.2 i ⟨j % cnt L i, Nat.mod_lt _ (cnt_pos L i)⟩ i'
    ⟨j' % cnt L i', Nat.mod_lt _ (cnt_pos L i')⟩
  rwa [show (L.comp i).v ⟨j % cnt L i, _⟩ = vx L i j from rfl,
    show (L.comp i').v ⟨j' % cnt L i', _⟩ = vx L i' j' from rfl] at this

/-- **Determinism**: two vertices on one ray have their successors on one ray. -/
lemma ray_succ_eq {i i' : Fin L.k} {j j' : ℕ} (h : ray L i j = ray L i' j') :
    ray L i (j + 1) = ray L i' (j' + 1) := by
  have hq := ray_step hL i j
  have hq' := ray_step hL i' j'
  rw [← h] at hq'
  have h1 := ray_empty hL i j i' (j' + 1)
  have h2 := ray_empty hL i' j' i (j + 1)
  rw [← h] at h2
  obtain ⟨c, hc, he⟩ := sameRay_of_empty hq hq' h1 h2
  exact (nrm_eq_of_sameRay (ray_l1 hL i (j + 1)) (ray_l1 hL i' (j' + 1)) hc he).symm

lemma ray_add_eq {i i' : Fin L.k} {j j' : ℕ} (h : ray L i j = ray L i' j') (t : ℕ) :
    ray L i (j + t) = ray L i' (j' + t) := by
  induction t with
  | zero => simpa using h
  | succ t ih => exact ray_succ_eq hL ih

/-! ## 3. The period of the rays of the first component -/

variable (hk : 0 < L.k)

/-- The first component. -/
def i0 : Fin L.k := ⟨0, hk⟩

lemma exists_period : ∃ m, 0 < m ∧ ray L (i0 hk) m = ray L (i0 hk) 0 :=
  ⟨cnt L (i0 hk), cnt_pos L _, by rw [← ray_mod, Nat.mod_self]⟩

/-- **The number of sectors**: the period of the rays of the first component. -/
noncomputable def per : ℕ := Nat.find (exists_period hL hk)

lemma per_pos : 0 < per hL hk := (Nat.find_spec (exists_period hL hk)).1

lemma ray_per : ray L (i0 hk) (per hL hk) = ray L (i0 hk) 0 :=
  (Nat.find_spec (exists_period hL hk)).2

lemma ray_add_per (j : ℕ) : ray L (i0 hk) (j + per hL hk) = ray L (i0 hk) j := by
  have := ray_add_eq hL (ray_per hL hk) j
  rwa [Nat.add_comm, Nat.zero_add] at this

lemma ray_mod_per (j : ℕ) : ray L (i0 hk) (j % per hL hk) = ray L (i0 hk) j := by
  conv_rhs => rw [← Nat.mod_add_div j (per hL hk)]
  induction j / per hL hk with
  | zero => simp
  | succ q ih => rw [Nat.mul_succ, ← Nat.add_assoc, ray_add_per, ih]

lemma ray_inj {j j' : ℕ} (hj : j < per hL hk) (hj' : j' < per hL hk)
    (h : ray L (i0 hk) j = ray L (i0 hk) j') : j = j' := by
  by_contra hne
  rcases Nat.lt_or_gt_of_ne hne with hlt | hlt
  · have := ray_add_eq hL h (per hL hk - j')
    rw [show j' + (per hL hk - j') = per hL hk by omega, ray_per] at this
    exact Nat.find_min (exists_period hL hk) (show j + (per hL hk - j') < per hL hk by omega)
      ⟨by omega, this⟩
  · have := ray_add_eq hL h.symm (per hL hk - j)
    rw [show j + (per hL hk - j) = per hL hk by omega, ray_per] at this
    exact Nat.find_min (exists_period hL hk) (show j' + (per hL hk - j) < per hL hk by omega)
      ⟨by omega, this⟩

/-- **Every vertex lies on one of the first component's rays.** -/
lemma exists_ray_eq (i : Fin L.k) (j : ℕ) :
    ∃ t, t < per hL hk ∧ ray L i j = ray L (i0 hk) t := by
  obtain ⟨t, ht, h1, h2⟩ := exists_mem_cone_of_cycle (per_pos hL hk) (ray L (i0 hk))
    (ray_add_per hL hk) (ray_step hL (i0 hk)) (ray_ne hL i j)
  refine ⟨t, ht, ?_⟩
  have hem := ray_empty hL (i0 hk) t i j
  have h0 : det2 (ray L (i0 hk) t) (ray L i j) = 0 := by
    rcases h2.lt_or_eq with h | h
    · exact absurd ⟨h, h1⟩ hem
    · exact h.symm
  obtain ⟨c, hc, he⟩ := eq_smul_of_det2_eq_zero (ray_step hL (i0 hk) t) h0 h1
  exact nrm_eq_of_sameRay (ray_l1 hL _ _) (ray_l1 hL _ _) hc he

/-- Every component has a vertex on the first ray. -/
lemma exists_start (i : Fin L.k) : ∃ s, ray L i s = ray L (i0 hk) 0 := by
  obtain ⟨t, ht, h⟩ := exists_ray_eq hL hk i 0
  refine ⟨per hL hk - t, ?_⟩
  have := ray_add_eq hL h (per hL hk - t)
  rwa [Nat.zero_add, show t + (per hL hk - t) = per hL hk by omega, ray_per] at this

/-- The start of component `i`: a vertex on the first ray. -/
noncomputable def start (i : Fin L.k) : ℕ := (exists_start hL hk i).choose

lemma ray_start_add (i : Fin L.k) (t : ℕ) :
    ray L i (start hL hk i + t) = ray L (i0 hk) t := by
  have := ray_add_eq hL (exists_start hL hk i).choose_spec t
  rwa [Nat.zero_add] at this

lemma per_dvd (i : Fin L.k) : per hL hk ∣ cnt L i := by
  have e : ray L i (start hL hk i + cnt L i) = ray L i (start hL hk i + 0) := by
    simp only [ray, Nat.add_zero]
    rw [show start hL hk i + cnt L i = start hL hk i + 1 * cnt L i by ring, vx_add_mul]
  rw [ray_start_add, ray_start_add, ← ray_mod_per hL hk] at e
  exact Nat.dvd_of_mod_eq_zero (ray_inj hL hk (Nat.mod_lt _ (per_pos hL hk)) (per_pos hL hk) e)

lemma three_le_per : 3 ≤ per hL hk := by
  have h0 := ray_step hL (i0 hk) 0
  have h1 := ray_step hL (i0 hk) 1
  by_contra hlt
  push_neg at hlt
  interval_cases h : per hL hk
  · exact absurd h (per_pos hL hk).ne'
  · have := ray_add_per hL hk 0
    rw [h, Nat.zero_add] at this
    rw [this, det2_self] at h0
    exact lt_irrefl _ h0
  · have e2 : ray L (i0 hk) 2 = ray L (i0 hk) 0 := by
      have := ray_add_per hL hk 0; rwa [h, Nat.zero_add] at this
    rw [e2, det2_swap] at h1
    linarith

/-! ## 4. The strands and their passes -/

/-- The number of passes of component `i`. -/
noncomputable def w (i : Fin L.k) : ℕ := cnt L i / per hL hk

lemma w_mul (i : Fin L.k) : w hL hk i * per hL hk = cnt L i :=
  Nat.div_mul_cancel (per_dvd hL hk i)

lemma w_pos (i : Fin L.k) : 0 < w hL hk i := by
  have h1 := w_mul hL hk i
  have h2 := cnt_pos L i
  refine Nat.pos_of_ne_zero fun h => ?_
  rw [h, Nat.zero_mul] at h1
  omega

/-- The number of strands. -/
noncomputable def nS : ℕ := ∑ i, w hL hk i

/-- Strands are numbered by component and pass. -/
noncomputable def strandEquiv : ((i : Fin L.k) × Fin (w hL hk i)) ≃ Fin (nS hL hk) :=
  finSigmaFinEquiv

/-- The strand permutation: the next pass of the same component. -/
noncomputable def sig : Equiv.Perm (Fin (nS hL hk)) :=
  (strandEquiv hL hk).symm.trans
    ((Equiv.sigmaCongrRight fun i => finRotate (w hL hk i)).trans (strandEquiv hL hk))

omit hL in
lemma finRotate_pow_val {m : ℕ} (q : Fin m) (t : ℕ) :
    (((finRotate m) ^ t) q).val = (q.val + t) % m := by
  induction t with
  | zero => simp [Nat.mod_eq_of_lt q.isLt]
  | succ t ih =>
    rw [pow_succ', Equiv.Perm.mul_apply]
    rcases m with _ | m
    · exact q.elim0
    · rw [finRotate_apply, Fin.val_add, ih]
      simp only [Fin.val_one', Nat.add_mod_mod, Nat.mod_add_mod, ← Nat.add_assoc]

lemma sig_pow (i : Fin L.k) (q : Fin (w hL hk i)) (t : ℕ) :
    ((sig hL hk) ^ t) (strandEquiv hL hk ⟨i, q⟩) =
      strandEquiv hL hk ⟨i, ((finRotate (w hL hk i)) ^ t) q⟩ := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [pow_succ', Equiv.Perm.mul_apply, ih, pow_succ', Equiv.Perm.mul_apply]
    simp [sig]

/-- The block of a strand. -/
noncomputable def blk (p : Fin (nS hL hk)) : Fin L.k := ((strandEquiv hL hk).symm p).1

/-- The pass index of a strand within its block. -/
noncomputable def pss (p : Fin (nS hL hk)) : ℕ := ((strandEquiv hL hk).symm p).2.val

lemma pss_lt (p : Fin (nS hL hk)) : pss hL hk p < w hL hk (blk hL hk p) :=
  ((strandEquiv hL hk).symm p).2.isLt

/-- Vertex `k` of the pass of strand `p`, as a vertex of the link. -/
noncomputable def pv (p : Fin (nS hL hk)) (k : ℕ) : Fin 3 → ℝ :=
  vx L (blk hL hk p) (start hL hk (blk hL hk p) + pss hL hk p * per hL hk + k)

/-- The directions of the sectors. -/
noncomputable def dir (k : ℕ) : ℝ × ℝ := ray L (i0 hk) k

omit hL in
lemma dir_def (k : ℕ) : dir hk k = ray L (i0 hk) k := rfl

/-- The projective data of the strands. -/
noncomputable def dat (p : Fin (nS hL hk)) (k : ℕ) : ℝ × ℝ :=
  ((|(pv hL hk p k) 0| + |(pv hL hk p k) 1|)⁻¹,
    (|(pv hL hk p k) 0| + |(pv hL hk p k) 1|)⁻¹ * (pv hL hk p k) 2)

lemma ray_pv (p : Fin (nS hL hk)) (k : ℕ) :
    nrm (hor (pv hL hk p k)) = dir hk k := by
  rw [pv, ← ray, Nat.add_assoc, ray_start_add, dir, ← ray_mod_per hL hk, ← ray_mod_per hL hk k]
  congr 1
  rw [Nat.add_comm, Nat.add_mul_mod_self_right]

lemma angVert_eq (p : Fin (nS hL hk)) (k : ℕ) :
    angVert (dir hk) (dat hL hk) p k = pv hL hk p k := by
  have hne := hor_ne hL (blk hL hk p)
    (start hL hk (blk hL hk p) + pss hL hk p * per hL hk + k)
  have hv : hor (pv hL hk p k) ≠ 0 := hne
  have hl := l1_pos hv
  have hsm := l1_smul_nrm hv
  rw [ray_pv] at hsm
  have hl' : (|(pv hL hk p k) 0| + |(pv hL hk p k) 1|) = |(hor (pv hL hk p k)).1| +
      |(hor (pv hL hk p k)).2| := rfl
  rw [← hl'] at hl hsm
  have hinv : ((|(pv hL hk p k) 0| + |(pv hL hk p k) 1|)⁻¹)⁻¹ =
      |(pv hL hk p k) 0| + |(pv hL hk p k) 1| := inv_inv _
  ext c
  fin_cases c
  · simp only [angVert, dat, Matrix.cons_val_zero, Fin.zero_eta]
    rw [hinv]
    have := congrArg Prod.fst hsm
    simp only [Prod.smul_fst, smul_eq_mul, hor] at this
    exact this.symm
  · simp only [angVert, dat, Matrix.cons_val_one, Matrix.head_cons, Fin.mk_one]
    rw [hinv]
    have := congrArg Prod.snd hsm
    simp only [Prod.smul_snd, smul_eq_mul, hor] at this
    exact this.symm
  · simp only [angVert, dat, Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons]
    show (|(pv hL hk p k) 0| + |(pv hL hk p k) 1|)⁻¹⁻¹ *
      ((|(pv hL hk p k) 0| + |(pv hL hk p k) 1|)⁻¹ * (pv hL hk p k) 2) = pv hL hk p k 2
    rw [hinv, ← mul_assoc, mul_inv_cancel₀ hl.ne', one_mul]

lemma angVert_fun : angVert (dir hk) (dat hL hk) = pv hL hk :=
  funext fun p => funext fun k => angVert_eq hL hk p k

/-! ## 5. Strands are runs of the link's vertices -/

lemma strand_blk (i : Fin L.k) (q : Fin (w hL hk i)) :
    blk hL hk (strandEquiv hL hk ⟨i, q⟩) = i := by
  simp [blk]

lemma strand_pss (i : Fin L.k) (q : Fin (w hL hk i)) :
    pss hL hk (strandEquiv hL hk ⟨i, q⟩) = q.val := by
  rw [pss, Equiv.symm_apply_apply]

/-- **Following a strand `t` passes on** steps `t` passes along its component. -/
lemma pv_pow (i : Fin L.k) (q : Fin (w hL hk i)) (t k : ℕ) :
    pv hL hk (((sig hL hk) ^ t) (strandEquiv hL hk ⟨i, q⟩)) k =
      vx L i (start hL hk i + (q.val + t) * per hL hk + k) := by
  rw [sig_pow, pv, strand_blk, strand_pss, finRotate_pow_val]
  have hc := w_mul hL hk i
  conv_rhs => rw [← Nat.mod_add_div (q.val + t) (w hL hk i)]
  rw [show start hL hk i + ((q.val + t) % w hL hk i + w hL hk i * ((q.val + t) / w hL hk i)) *
      per hL hk + k = (start hL hk i + ((q.val + t) % w hL hk i) * per hL hk + k) +
      ((q.val + t) / w hL hk i) * (w hL hk i * per hL hk) by ring, hc, vx_add_mul]

lemma pv_next (p : Fin (nS hL hk)) {k : ℕ} (hk' : k < per hL hk) :
    passNext (per hL hk) (sig hL hk) (pv hL hk) p k = pv hL hk p (k + 1) := by
  unfold passNext
  split_ifs with h
  · rfl
  · obtain ⟨⟨i, q⟩, rfl⟩ := (strandEquiv hL hk).surjective p
    have h1 := pv_pow hL hk i q 1 0
    have h0 := pv_pow hL hk i q 0 (k + 1)
    rw [pow_one] at h1
    rw [pow_zero, Equiv.Perm.one_apply] at h0
    rw [h1, h0]
    congr 1
    rw [show k + 1 = per hL hk by omega]
    ring

/-- **The pieces of the passes are the edges of the link.** -/
lemma piece_eq (i : Fin L.k) (q : Fin (w hL hk i)) {k : ℕ} (hk' : k < per hL hk) (u : ℝ) :
    passPiece (per hL hk) (sig hL hk) (pv hL hk) (strandEquiv hL hk ⟨i, q⟩) k u =
      (L.comp i).seg ⟨(start hL hk i + q.val * per hL hk + k) % cnt L i,
        Nat.mod_lt _ (cnt_pos L i)⟩ u := by
  rw [passPiece, pv_next hL hk _ hk', Polygon.seg, ← vx_succ]
  have h0 := pv_pow hL hk i q 0 k
  have h1 := pv_pow hL hk i q 0 (k + 1)
  rw [pow_zero, Equiv.Perm.one_apply, Nat.add_zero] at h0 h1
  rw [h0, h1, ← Nat.add_assoc]
  rfl

omit hL in
lemma seg_mem_carrier (P : Polygon ℝ (Fin 3 → ℝ)) (e : Fin (P.n + 1)) {u : ℝ}
    (hu : u ∈ Ico (0 : ℝ) 1) : P.seg e u ∈ P.carrier :=
  mem_iUnion.2 ⟨e, ⟨1 - u, u, by linarith [hu.2], hu.1, by ring, rfl⟩⟩

/-- **The passes are jointly injective**: their pieces are the edges of a link. -/
theorem passInjective_pv : PassInjective (per hL hk) (sig hL hk) (pv hL hk) := by
  intro p p' k k' u u' hk1 hk2 hu hu' h
  obtain ⟨⟨i, q⟩, rfl⟩ := (strandEquiv hL hk).surjective p
  obtain ⟨⟨i', q'⟩, rfl⟩ := (strandEquiv hL hk).surjective p'
  rw [piece_eq hL hk i q hk1, piece_eq hL hk i' q' hk2] at h
  by_cases hii : i = i'
  · subst hii
    obtain ⟨he, rfl⟩ := Polygon.pieceInjective_of_isSimple _ (L.simple i) _ _ _ _ hu hu' h
    have he' : (start hL hk i + (q.val * per hL hk + k)) % cnt L i =
        (start hL hk i + (q'.val * per hL hk + k')) % cnt L i := by
      have := congrArg Fin.val he
      simpa only [Nat.add_assoc] using this
    have hc := w_mul hL hk i
    have hq1 : q.val * per hL hk + k < cnt L i := by
      rw [← hc]
      have : q.val + 1 ≤ w hL hk i := q.isLt
      nlinarith
    have hq2 : q'.val * per hL hk + k' < cnt L i := by
      rw [← hc]
      have : q'.val + 1 ≤ w hL hk i := q'.isLt
      nlinarith
    have heq := Nat.ModEq.add_left_cancel' _ he'
    rw [Nat.ModEq, Nat.mod_eq_of_lt hq1, Nat.mod_eq_of_lt hq2] at heq
    have hP := per_pos hL hk
    have hkk : k = k' := by
      have := congrArg (· % per hL hk) heq
      simp only [Nat.mul_comm _ (per hL hk), Nat.mul_add_mod, Nat.mod_eq_of_lt hk1,
        Nat.mod_eq_of_lt hk2] at this
      exact this
    subst hkk
    have hqq : q = q' := by
      apply Fin.ext
      have := congrArg (· / per hL hk) heq
      simp only [Nat.mul_comm _ (per hL hk), Nat.mul_add_div hP, Nat.div_eq_of_lt hk1] at this
      simpa using this
    exact ⟨by rw [hqq], rfl, rfl⟩
  · exfalso
    exact Set.disjoint_left.1 (L.disjoint hii) (seg_mem_carrier _ _ hu)
      (h ▸ seg_mem_carrier _ _ hu')

/-! ## 6. The angular data -/

lemma dat_pos (p : Fin (nS hL hk)) (k : ℕ) : 0 < (dat hL hk p k).1 :=
  inv_pos.2 (l1_pos (hor_ne hL (blk hL hk p)
    (start hL hk (blk hL hk p) + pss hL hk p * per hL hk + k)))

lemma angDirNext_dir {k : ℕ} (hk' : k < per hL hk) :
    angDirNext (per hL hk) (dir hk) k = dir hk (k + 1) := by
  unfold angDirNext
  split_ifs with h
  · rfl
  · rw [dir_def, dir_def, show k + 1 = per hL hk by omega, ray_per]

lemma dir_step {k : ℕ} (hk' : k < per hL hk) :
    0 < det2 (dir hk k) (angDirNext (per hL hk) (dir hk) k) := by
  rw [angDirNext_dir hL hk hk']
  exact ray_step hL _ k

lemma sector_aux {k k' : ℕ} (hk1 : k < per hL hk) (hk2 : k' < per hL hk)
    (h1 : 0 < det2 (dir hk k') (dir hk (k + 1))) (h2 : 0 ≤ det2 (dir hk k) (dir hk k')) :
    k = k' := by
  have h0 : det2 (dir hk k) (dir hk k') = 0 := by
    rcases h2.lt_or_eq with h | h
    · exact absurd ⟨h, h1⟩ (ray_empty hL (i0 hk) k (i0 hk) k')
    · exact h.symm
  obtain ⟨c, hc, he⟩ := eq_smul_of_det2_eq_zero (ray_step hL (i0 hk) k) h0 h1
  exact (ray_inj hL hk hk2 hk1 (nrm_eq_of_sameRay (ray_l1 hL _ _) (ray_l1 hL _ _) hc he)).symm

theorem sectorsDisjoint_dir : SectorsDisjoint (per hL hk) (dir hk) := by
  intro k k' hk1 hk2 α β α' β' hα hβ hα' hβ' h
  rw [angDirNext_dir hL hk hk1, angDirNext_dir hL hk hk2] at h
  have hs1 := ray_step hL (i0 hk) k
  have hs2 := ray_step hL (i0 hk) k'
  have hx1 := (mem_cone_iff hs1).1 ⟨α, β, hα, hβ, rfl⟩
  have hx2 := (mem_cone_iff hs2).1 ⟨α', β', hα', hβ', h⟩
  rcases cone_overlap hs1 hs2 hx1 hx2 with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact sector_aux hL hk hk1 hk2 h1 h2
  · exact (sector_aux hL hk hk2 hk1 h1 h2).symm

/-! ## 7. The relabelling -/

lemma blk_pow (p : Fin (nS hL hk)) (t : ℕ) : blk hL hk (((sig hL hk) ^ t) p) = blk hL hk p := by
  obtain ⟨⟨i, q⟩, rfl⟩ := (strandEquiv hL hk).surjective p
  rw [sig_pow, strand_blk, strand_blk]

lemma sameCycle_iff (p p' : Fin (nS hL hk)) :
    (sig hL hk).SameCycle p p' ↔ blk hL hk p = blk hL hk p' := by
  constructor
  · intro h
    obtain ⟨t, -, rfl⟩ := h.exists_nat_pow_eq
    exact (blk_pow hL hk p t).symm
  · obtain ⟨⟨i, q⟩, rfl⟩ := (strandEquiv hL hk).surjective p
    obtain ⟨⟨i', q'⟩, rfl⟩ := (strandEquiv hL hk).surjective p'
    rw [strand_blk, strand_blk]
    rintro rfl
    refine ⟨((q'.val + w hL hk i - q.val : ℕ) : ℤ), ?_⟩
    rw [zpow_natCast, sig_pow]
    congr 2
    apply Fin.ext
    rw [finRotate_pow_val, show q.val + (q'.val + w hL hk i - q.val) = q'.val + 1 * w hL hk i by
      have := q.isLt; omega, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt q'.isLt]

lemma period_strand (i : Fin L.k) (q : Fin (w hL hk i)) :
    period (sig hL hk) (strandEquiv hL hk ⟨i, q⟩) = w hL hk i := by
  have hw := w_pos hL hk i
  have hfix : ∀ t, (((sig hL hk) ^ t) (strandEquiv hL hk ⟨i, q⟩) = strandEquiv hL hk ⟨i, q⟩ ↔
      (q.val + t) % w hL hk i = q.val % w hL hk i) := by
    intro t
    rw [sig_pow, (strandEquiv hL hk).apply_eq_iff_eq, Sigma.mk.inj_iff]
    simp only [true_and, heq_eq_eq, Fin.ext_iff, finRotate_pow_val, Nat.mod_eq_of_lt q.isLt]
  have hper : Function.IsPeriodicPt (sig hL hk) (w hL hk i) (strandEquiv hL hk ⟨i, q⟩) := by
    show (⇑(sig hL hk))^[w hL hk i] _ = _
    rw [Equiv.Perm.iterate_eq_pow, hfix, Nat.add_mod_right]
  apply le_antisymm (hper.minimalPeriod_le hw)
  have hm := Function.isPeriodicPt_minimalPeriod (sig hL hk) (strandEquiv hL hk ⟨i, q⟩)
  have hpos := period_pos (sig hL hk) (strandEquiv hL hk ⟨i, q⟩)
  change 0 < Function.minimalPeriod _ _ at hpos
  unfold Function.IsPeriodicPt Function.IsFixedPt at hm
  rw [Equiv.Perm.iterate_eq_pow, hfix] at hm
  have hd := Nat.ModEq.add_left_cancel' q.val (show q.val + _ ≡ q.val + 0 [MOD w hL hk i]
    by unfold Nat.ModEq; simpa only [add_zero] using hm)
  exact Nat.le_of_dvd hpos (Nat.dvd_of_mod_eq_zero (by simpa [Nat.ModEq] using hd))

/-- The block of each cycle. -/
noncomputable def cycBlk (a : Fin (reps (sig hL hk)).card) : Fin L.k :=
  blk hL hk (repOf (sig hL hk) a)

lemma cycBlk_bijective : Function.Bijective (cycBlk hL hk) := by
  constructor
  · intro a b hab
    have hsc := (sameCycle_iff hL hk _ _).2 hab
    have ha := repOf_mem (sig hL hk) a
    have hb := repOf_mem (sig hL hk) b
    simp only [reps, Finset.mem_filter, Finset.mem_univ, true_and] at ha hb
    exact ((reps (sig hL hk)).orderEmbOfFin rfl).injective
      (le_antisymm (ha _ hsc) (hb _ hsc.symm))
  · intro i
    let p := strandEquiv hL hk ⟨i, ⟨0, w_pos hL hk i⟩⟩
    let C := Finset.univ.filter fun s => (sig hL hk).SameCycle p s
    have hC : C.Nonempty := ⟨p, by simp [C, Equiv.Perm.SameCycle.refl]⟩
    have hr : C.min' hC ∈ reps (sig hL hk) := by
      simp only [reps, Finset.mem_filter, Finset.mem_univ, true_and]
      intro s hs
      apply C.min'_le
      have := C.min'_mem hC
      simp only [C, Finset.mem_filter, Finset.mem_univ, true_and] at this ⊢
      exact this.trans hs
    have hr' : C.min' hC ∈ Set.range ((reps (sig hL hk)).orderEmbOfFin rfl) := by
      rw [Finset.range_orderEmbOfFin]; exact hr
    obtain ⟨a, ha⟩ := hr'
    refine ⟨a, ?_⟩
    have hmem := C.min'_mem hC
    simp only [C, Finset.mem_filter, Finset.mem_univ, true_and] at hmem
    have := (sameCycle_iff hL hk _ _).1 hmem
    rw [cycBlk, repOf, ha, ← this, strand_blk]

lemma passComp_eq (a : Fin (reps (sig hL hk)).card) :
    passComp (per hL hk) (sig hL hk) (angVert (dir hk) (dat hL hk)) (repOf (sig hL hk) a) =
      (L.comp (cycBlk hL hk a)).rotateBy
        (start hL hk (cycBlk hL hk a) + pss hL hk (repOf (sig hL hk) a) * per hL hk) := by
  unfold cycBlk
  generalize repOf (sig hL hk) a = rp
  obtain ⟨⟨i, q0⟩, rfl⟩ := (strandEquiv hL hk).surjective rp
  rw [strand_blk, strand_pss]
  have hN := passComp_N (per hL hk) (sig hL hk) (angVert (dir hk) (dat hL hk))
    (three_le_per hL hk) (strandEquiv hL hk ⟨i, q0⟩)
  rw [period_strand, w_mul] at hN
  refine Polygon.ext' (by rw [Polygon.rotateBy_n']; simp only [cnt] at hN; omega) fun j => ?_
  rw [Polygon.rotateBy_v_val]
  show angVert (dir hk) (dat hL hk) (((sig hL hk) ^ (j.val / per hL hk))
    (strandEquiv hL hk ⟨i, q0⟩)) (j.val % per hL hk) = vx L i _
  rw [angVert_eq, pv_pow]
  congr 1
  simp only [Fin.coe_cast, Nat.add_mul]
  linarith [Nat.div_add_mod' j.val (per hL hk)]

/-- **The relabelling**: component `i` of the link is the closure component of its block,
re-indexed to start at the first vertex of its representative pass. -/
theorem move_passClosure :
    Move L (passClosure (per hL hk) (sig hL hk) (angVert (dir hk) (dat hL hk))
      (three_le_per hL hk) (by rw [angVert_fun]; exact passInjective_pv hL hk)) := by
  refine Move.relabel _ _ (Equiv.ofBijective _ (cycBlk_bijective hL hk)).symm
    (fun i => start hL hk i + pss hL hk
      (repOf (sig hL hk) ((Equiv.ofBijective _ (cycBlk_bijective hL hk)).symm i)) * per hL hk)
    fun i => ?_
  have hg : cycBlk hL hk ((Equiv.ofBijective _ (cycBlk_bijective hL hk)).symm i) = i :=
    Equiv.ofBijective_apply_symm_apply _ _ i
  have := passComp_eq hL hk ((Equiv.ofBijective _ (cycBlk_bijective hL hk)).symm i)
  rw [hg] at this
  exact this

end Unroll

open Unroll in
/-- **A graded braided link with a component is an angular closed braid**, up to one
relabelling: positive projective data, directions turning positively around the axis with
pairwise disjoint sectors, slab-distinct strands. -/
theorem PolygonalLink.IsGraded.exists_angular {L : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hL : L.IsGraded) (hk : 0 < L.k) :
    ∃ (n M : ℕ) (hM : 3 ≤ M) (σ : Equiv.Perm (Fin n)) (d : ℕ → ℝ × ℝ)
      (D : Fin n → ℕ → ℝ × ℝ) (h : PassInjective M σ (angVert d D)),
      (∀ p k, k < M → 0 < (D p k).1) ∧ (∀ k, k < M → 0 < det2 (d k) (angDirNext M d k)) ∧
      SectorsDisjoint M d ∧ SlabDistinct M σ D ∧
      DeltaEquiv L (passClosure M σ (angVert d D) hM h) := by
  have hinj : PassInjective (per hL hk) (sig hL hk) (angVert (dir hk) (dat hL hk)) := by
    rw [angVert_fun]; exact passInjective_pv hL hk
  have hY : ∀ p k, k < per hL hk → 0 < (dat hL hk p k).1 := fun p k _ => dat_pos hL hk p k
  exact ⟨nS hL hk, per hL hk, three_le_per hL hk, sig hL hk, dir hk, dat hL hk, hinj, hY,
    fun k hk' => dir_step hL hk hk', sectorsDisjoint_dir hL hk,
    slabDistinct_of_passInjective _ _ _ _ hY hinj,
    Relation.EqvGen.rel _ _ (move_passClosure hL hk)⟩

end QOU.MathlibExt.PL
