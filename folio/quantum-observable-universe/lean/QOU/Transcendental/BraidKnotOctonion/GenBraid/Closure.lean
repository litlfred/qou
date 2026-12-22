/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.GenBraid.Basic
import BraidKnotOctonion.Topology.PL.CornerPolygon

set_option autoImplicit false

/-!
# The closure of a generic geometric braid

The strand starting at position `p` of a `GenBraid` `B` ends at position `perm p`; its pass is
its `K` strip pieces followed by the `5` sides of the closing arc at the level of `perm p`
(`GenBraid.pt`), and ends where the pass of `perm p` starts. So the passes of `r, π r, π² r, …`
(`π = perm`) close up into one polygon after `period π r` passes, with
`period π r * (K + 5)` vertices. The closure is the polygonal link of these polygons, one for
each cycle of `π`, represented by its least element.

The vertex list of each component is a function `Fin (N + 3) → ℝ³` with `N` depending only on
`π`, `r` and `K` (`verts`, `vertN`), and the component is `polyOf ℝ` of it. So for a family of
braids with fixed `π` and `K` the number of vertices of each component is constant, which is
what the braid isotopy theorem needs.

## What is a DEFINITION here

* `GenBraid.period σ r` — the cycle length of `r` under `σ`.
* `GenBraid.verts B σ r` — the vertices of the passes of `r, σ r, …, σ^(period - 1) r`.
* `GenBraid.comp B σ r` — the polygon `polyOf ℝ (verts B σ r)`.
* `GenBraid.reps σ`, `GenBraid.repOf σ` — the least element of each cycle.
* `GenBraid.genClosure B hB` — the closure, a `PolygonalLink ℝ (Fin 3 → ℝ)`, for `hB : Distinct`.

## What is a THEOREM here

* `GenBraid.comp_seg` — the pieces of a component are pieces of passes.
* `GenBraid.comp_pieceInjective` — each component is simple (from `pt_injective`).
* `GenBraid.genClosure_k`, `GenBraid.genClosure_comp` — the components are the cycles of `perm`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (divmod_last divmod_succ divmod_wrap)

namespace GenBraid

variable {n K : ℕ}

/-! ## 1. Cycles of a permutation -/

/-- The cycle length of `r` under `σ`. -/
noncomputable def period (σ : Equiv.Perm (Fin n)) (r : Fin n) : ℕ := Function.minimalPeriod σ r

lemma period_pos (σ : Equiv.Perm (Fin n)) (r : Fin n) : 0 < period σ r := by
  unfold period
  apply Function.IsPeriodicPt.minimalPeriod_pos (orderOf_pos σ)
  show (σ^[orderOf σ]) r = r
  rw [Equiv.Perm.iterate_eq_pow, pow_orderOf_eq_one]; rfl

lemma pow_eq_of_period {σ : Equiv.Perm (Fin n)} {r : Fin n} {a b : ℕ} (ha : a < period σ r)
    (hb : b < period σ r) (h : (σ ^ a) r = (σ ^ b) r) : a = b := by
  have := Function.iterate_injOn_Iio_minimalPeriod (f := σ) (x := r) ha hb
  simp only [Equiv.Perm.iterate_eq_pow] at this
  exact this h

lemma pow_period (σ : Equiv.Perm (Fin n)) (r : Fin n) : (σ ^ period σ r) r = r := by
  have := Function.iterate_minimalPeriod (f := σ) (x := r)
  rw [Equiv.Perm.iterate_eq_pow] at this
  exact this

open Classical in
/-- Cycle representatives: the least element of each cycle of `σ`. -/
noncomputable def reps (σ : Equiv.Perm (Fin n)) : Finset (Fin n) :=
  Finset.univ.filter fun r => ∀ s, σ.SameCycle r s → r ≤ s

/-- The representative of cycle `a`. -/
noncomputable def repOf (σ : Equiv.Perm (Fin n)) (a : Fin (reps σ).card) : Fin n :=
  (reps σ).orderEmbOfFin rfl a

lemma repOf_mem (σ : Equiv.Perm (Fin n)) (a : Fin (reps σ).card) : repOf σ a ∈ reps σ :=
  Finset.orderEmbOfFin_mem _ _ _

/-! ## 2. The components -/

/-- The number of vertices of the component through `r`, minus `3`. -/
noncomputable def vertN (K : ℕ) (σ : Equiv.Perm (Fin n)) (r : Fin n) : ℕ :=
  period σ r * (K + 5) - 3

lemma vertN_add (σ : Equiv.Perm (Fin n)) (r : Fin n) :
    vertN K σ r + 3 = period σ r * (K + 5) := by
  have := period_pos σ r
  have : 5 ≤ period σ r * (K + 5) := by nlinarith
  unfold vertN; omega

variable (B : GenBraid n K)

/-- The vertex number `i` of the closed walk through the passes of `r, σ r, σ² r, …`. -/
noncomputable def compVerts (σ : Equiv.Perm (Fin n)) (r : Fin n) (i : ℕ) : Fin 3 → ℝ :=
  B.pt ((σ ^ (i / (K + 5))) r) (i % (K + 5)) 0

/-- The vertices of the component through `r`. -/
noncomputable def verts (σ : Equiv.Perm (Fin n)) (r : Fin n) :
    Fin (vertN K σ r + 3) → (Fin 3 → ℝ) :=
  fun i => B.compVerts σ r i.val

/-- **The component through `r`**, as a polygon. -/
noncomputable def comp (σ : Equiv.Perm (Fin n)) (r : Fin n) : Polygon ℝ (Fin 3 → ℝ) :=
  polyOf ℝ (B.verts σ r)

lemma comp_N (σ : Equiv.Perm (Fin n)) (r : Fin n) :
    (B.comp σ r).n + 1 = period σ r * (K + 5) := by
  rw [← vertN_add σ r]; rfl

/-- **The pieces of a component are pieces of passes.** -/
theorem comp_seg (r : Fin n) (i : Fin ((B.comp B.perm r).n + 1)) (u : ℝ) :
    (B.comp B.perm r).seg i u =
      B.pt ((B.perm ^ (i.val / (K + 5))) r) (i.val % (K + 5)) u := by
  have hN := B.comp_N B.perm r
  have hK : 0 < K + 5 := by omega
  have hi := i.isLt
  have hd := period_pos B.perm r
  rw [B.pt_affine _ _ u, Polygon.seg]
  congr 2
  rw [show (B.comp B.perm r).v ((B.comp B.perm r).next i) =
    B.compVerts B.perm r ((B.comp B.perm r).next i).val from rfl, Polygon.next_val]
  have hmod := Nat.mod_lt i.val hK
  split_ifs with hlast
  · -- the last vertex closes up to the first
    obtain ⟨hdv, hm⟩ := divmod_last hK hd (show i.val + 1 = period B.perm r * (K + 5) by omega)
    rw [hdv, hm, show K + 5 - 1 = K + 4 by omega, B.pt_one_last]
    simp only [compVerts, Nat.zero_div, pow_zero, Nat.zero_mod]
    congr 1
    rw [← Equiv.Perm.mul_apply, ← pow_succ', Nat.sub_add_cancel hd, pow_period]
    rfl
  · by_cases hk : i.val % (K + 5) + 1 < K + 5
    · obtain ⟨e1, e2⟩ := divmod_succ hK hk
      simp only [compVerts, e1, e2]
      exact (B.pt_one_succ _ hk).symm
    · obtain ⟨e1, e2⟩ := divmod_wrap hK (by omega : i.val % (K + 5) + 1 = K + 5)
      have hm : i.val % (K + 5) = K + 4 := by omega
      simp only [compVerts, e1, e2, hm]
      rw [B.pt_one_last, pow_succ', Equiv.Perm.mul_apply]

lemma div_lt_period (r : Fin n) (i : Fin ((B.comp B.perm r).n + 1)) :
    i.val / (K + 5) < period B.perm r := by
  have hN := B.comp_N B.perm r
  have := i.isLt
  rw [Nat.div_lt_iff_lt_mul (by omega)]; omega

/-- **Each component is simple.** -/
theorem comp_pieceInjective (hB : B.Distinct) (r : Fin n) :
    (B.comp B.perm r).PieceInjective := by
  intro i j u u' hu hu' h
  rw [comp_seg, comp_seg] at h
  obtain ⟨hp, hk, rfl⟩ := B.pt_injective hB (Nat.mod_lt _ (by omega))
    (Nat.mod_lt _ (by omega)) hu hu' h
  have hd := pow_eq_of_period (B.div_lt_period r i) (B.div_lt_period r j) hp
  refine ⟨Fin.ext ?_, rfl⟩
  rw [← Nat.div_add_mod i.val (K + 5), ← Nat.div_add_mod j.val (K + 5), hd, hk]

/-! ## 3. The closure -/

/-- **The closure of a generic geometric braid**, a polygonal link in `ℝ³`, for a braid whose
strands never meet. Its components are the cycles of the end permutation `B.perm`, one for
each representative in `reps B.perm`. -/
noncomputable def genClosure (hB : B.Distinct) : PolygonalLink ℝ (Fin 3 → ℝ) :=
  PolygonalLink.ofPieceInjective (reps B.perm).card (fun a => B.comp B.perm (repOf B.perm a))
    (by
      intro a b i j u u' hu hu' h
      rw [comp_seg, comp_seg] at h
      obtain ⟨hp, -, -⟩ := B.pt_injective hB (Nat.mod_lt _ (by omega))
        (Nat.mod_lt _ (by omega)) hu hu' h
      have hsc : B.perm.SameCycle (repOf B.perm a) (repOf B.perm b) := by
        have h0 : B.perm.SameCycle ((B.perm ^ (i.val / (K + 5))) (repOf B.perm a))
            ((B.perm ^ (j.val / (K + 5))) (repOf B.perm b)) := by rw [hp]
        rwa [Equiv.Perm.sameCycle_pow_left, Equiv.Perm.sameCycle_pow_right] at h0
      have ha := repOf_mem B.perm a
      have hb := repOf_mem B.perm b
      simp only [reps, Finset.mem_filter, Finset.mem_univ, true_and] at ha hb
      have : repOf B.perm a = repOf B.perm b := le_antisymm (ha _ hsc) (hb _ hsc.symm)
      exact ((reps B.perm).orderEmbOfFin rfl).injective this)
    (fun a => B.comp_pieceInjective hB _)

@[simp] lemma genClosure_k (hB : B.Distinct) : (B.genClosure hB).k = (reps B.perm).card := rfl

@[simp] lemma genClosure_comp (hB : B.Distinct) (a : Fin (reps B.perm).card) :
    (B.genClosure hB).comp a = B.comp B.perm (repOf B.perm a) := rfl

end GenBraid

end QOU.MathlibExt.PL
