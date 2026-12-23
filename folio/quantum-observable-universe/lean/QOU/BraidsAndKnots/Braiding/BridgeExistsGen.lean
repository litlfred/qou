/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.BridgeAssemble
import BraidKnotOctonion.Topology.PL.Braiding.BridgeEmpty
import BraidKnotOctonion.Topology.PL.Braiding.UnrollRefine
import QOU.Transcendental.BraidKnotOctonion.Braiding.BridgePathIsotopy
import QOU.BraidsAndKnots.Braiding.BridgePhaseClosure
import QOU.BraidsAndKnots.Braiding.ExistsBraided

set_option autoImplicit false

/-!
# Every polygonal link is the closure of a generic braid

A braided link is Δ-equivalent to a good angular closed braid
(`PolygonalLink.IsBraided.exists_angular`). A good angular closed braid is Δ-equivalent to the
closure of a generic braid (`Bridge.exists_genClosure_of_angGood`), by this chain of moves:

1. scale directions and data together (the vertices do not move);
2. cut every pass by seven more half-planes just after the first (a refinement);
3. along one straight path, move the directions on the perimeter of the `ℓ¹` circle to those of
   the standard closed braid of a generic braid, and the first six new columns of data to the
   standard values on `Z = 0`, ordered by a shear (angular isotopy);
4. re-start every pass at the sixth new column and rename the strands by the shear order;
5. the result is the angular closed braid `angVert (dirS B) (datS B)` of the generic braid `B`
   read off the data (`Bridge.tgtBraid`), which the bending family joins to the closure of `B`
   (`Bridge.genClosure_deltaEquiv_angS`).

With `PolygonalLink.exists_braided` this gives the existence of a generic braid for every
polygonal link.

## What is a THEOREM here

* `Bridge.exists_genClosure_of_angGood` — **a good angular closed braid is Δ-equivalent to the
  closure of a generic braid.**
* `Bridge.exists_genClosure_of_braided` — **a braided polygonal link is Δ-equivalent to the
  closure of a generic braid.**
* `Bridge.exists_genClosure` — **every polygonal link is Δ-equivalent to the closure of a
  generic braid.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (lvl)

namespace Bridge

variable {n : ℕ}

/-- **A good angular closed braid is Δ-equivalent to the closure of a generic braid.** -/
theorem exists_genClosure_of_angGood {M : ℕ} (hM : 3 ≤ M) {σ : Equiv.Perm (Fin n)}
    {d : ℕ → ℝ × ℝ} {D : Fin n → ℕ → ℝ × ℝ} (h : AngGood M σ d D) :
    ∃ (K : ℕ) (B : GenBraid n K) (hB : B.Distinct),
      DeltaEquiv (passClosure M σ (angVert d D) hM h.passInjective) (B.genClosure hB) := by
  have hM2 : 2 ≤ M := by omega
  -- 1. scale
  have hμ := scl_pos h.Y
  have h1 := h.scale hμ
  have hle : ∀ p k, k < M → (scaleDat (scl M D) D p k).1 ≤ 1 / 4 :=
    fun p k hk => scale_le h.Y p hk
  have e1 := deltaEquiv_of_eq hM (angVert_scale hμ.ne').symm h.passInjective h1.passInjective
  set d1 := scaleDir (scl M D) d
  set D1 := scaleDat (scl M D) D
  -- 2. insert seven half-planes
  have hs := insS_mem h1 hM2
  have hR : AngGood (M + 7) σ (insE D1 d1) (insR D1) := h1.insIter hM2 hs 7
  have e2 := deltaEquiv_angVert_iter hM hs h1 7
  -- 3. the straight path
  set m : ℝ := 4 * (n + 1) with hmdef
  have hm : 4 * ((n : ℝ) + 1) ≤ m := le_rfl
  have hm4 : (4 : ℝ) ≤ m := by have : (0 : ℝ) ≤ n := Nat.cast_nonneg n; linarith
  have hl0 := exists_isLift (by omega) hR.det hR.sec
  have hl1 := isLift_tdirU (K := M + 2) (m := m) (by omega) (by linarith)
  have hg : ∀ t ∈ Icc (0 : ℝ) 1, AngGood (M + 7) σ
      (dirPath (liftLam (insE D1 d1)) (liftTh (M + 7) (insE D1 d1)) (μu (M + 2) m) (Θu (M + 2)) t)
      (datPath (insR D1) (colT h1 hM2 m) t) :=
    fun t ht => angGood_path h1 hM2 hm hR (hl0.convex hl1 ht) ht
  have e3 := deltaEquiv_angVert_of_paths (M + 7) (by omega) σ _ _ _ _ _ _ hg
  have hG1 : AngGood (M + 7) σ (tdirU (M + 2) m) (colT h1 hM2 m) := by
    have := hg 1 ⟨zero_le_one, le_rfl⟩
    rw [datPath_one] at this
    exact ⟨this.Y, hl1.det_pos, hl1.sectorsDisjoint, this.slab⟩
  have e30 := deltaEquiv_passClosure_of_lt (M + 7) (by omega) σ
    (V := angVert (insE D1 d1) (insR D1))
    (W := angVert (dirPath (liftLam (insE D1 d1)) (liftTh (M + 7) (insE D1 d1)) (μu (M + 2) m)
      (Θu (M + 2)) 0) (datPath (insR D1) (colT h1 hM2 m) 0))
    (fun p k hk => by rw [datPath_zero]; unfold angVert; rw [dirPath_zero, ← hl0.eq k hk])
    hR.passInjective (hg 0 ⟨le_rfl, zero_le_one⟩).passInjective
  have e31 := deltaEquiv_passClosure_of_lt (M + 7) (by omega) σ
    (V := angVert (dirPath (liftLam (insE D1 d1)) (liftTh (M + 7) (insE D1 d1)) (μu (M + 2) m)
      (Θu (M + 2)) 1) (datPath (insR D1) (colT h1 hM2 m) 1))
    (W := angVert (tdirU (M + 2) m) (colT h1 hM2 m))
    (fun p k hk => by rw [datPath_one]; unfold angVert; rw [dirPath_one, ← hl1.eq k hk])
    (hg 1 ⟨zero_le_one, le_rfl⟩).passInjective hG1.passInjective
  -- 4. re-start and rename
  have e4 := deltaEquiv_passClosure_rotV (by omega : 3 ≤ M + 7) (show 6 < M + 7 by omega)
    hG1.passInjective
  have e5 := deltaEquiv_passClosure_relV (by omega : 3 ≤ M + 7) (rk h1 hM2)⁻¹
    (passInjective_rotV (show 6 < M + 7 by omega) hG1.passInjective)
  have hfun : relV (rk h1 hM2)⁻¹ (rotV (M + 7) 6 σ (angVert (tdirU (M + 2) m) (colT h1 hM2 m))) =
      angVert (rotDir (M + 7) 6 (tdirU (M + 2) m)) (finU h1 hM2 m) := by
    rw [rotV_angVert, relV_angVert]; rfl
  have hPI : PassInjective (M + 7) (finPerm h1 hM2)
      (angVert (rotDir (M + 7) 6 (tdirU (M + 2) m)) (finU h1 hM2 m)) := by
    rw [← hfun]
    exact passInjective_relV _ (passInjective_rotV (show 6 < M + 7 by omega) hG1.passInjective)
  have e45 := deltaEquiv_of_eq (by omega) hfun
    (passInjective_relV _ (passInjective_rotV (show 6 < M + 7 by omega) hG1.passInjective)) hPI
  -- 5. the generic braid
  have hU : ∀ p j, 0 < j → j < M + 2 → (finU h1 hM2 m p j).1 ≤ 1 / 2 := by
    intro p j hj0 hj
    obtain ⟨q, c, hc, hc', e⟩ := finU_strip h1 hM2 m p hj0 hj
    rw [e]; linarith [(insR_bounds h1 hM2 hle q hc hc').2]
  have hGB : Good (tgtBraid (M + 2) (by omega) m hm4 (finPerm h1 hM2) (finU h1 hM2 m) hU) :=
    tgtBraid_good (fun q => by rw [hmdef]; exact lvl_lt_half q)
      (fun p j _ hj => finU_pos h1 hM2 hm hR p (by omega))
  have hslabU : SlabDistinct (M + 2 + 5) (finPerm h1 hM2) (finU h1 hM2 m) :=
    slabDistinct_of_passInjective _ _ _ _ (fun p k hk => finU_pos h1 hM2 hm hR p hk) hPI
  have hB := tgtBraid_distinct (hK := by omega) (hm := hm4) (hU := hU) hm4 (finU_zero h1 hM2 m)
    (finU_K h1 hM2 m) hslabU
  set B := tgtBraid (M + 2) (by omega) m hm4 (finPerm h1 hM2) (finU h1 hM2 m) hU with hBdef
  refine ⟨M + 2, B, hB, ?_⟩
  have e6 := deltaEquiv_passClosure_of_lt (M + 7) (by omega) (finPerm h1 hM2)
    (V := angVert (rotDir (M + 7) 6 (tdirU (M + 2) m)) (finU h1 hM2 m))
    (W := angVert (dirS B) (datS B))
    (fun p k hk => by
      rw [hBdef, dirS_tgtBraid]; unfold angVert
      rw [datS_tgtBraid hm4 hGB (finU_zero h1 hM2 m) (finU_K h1 hM2 m)
        (fun q k hk1 hk2 => finU_corner h1 hM2 m q hk1 hk2) p hk, rotDir_tdirU hM2 m hk])
    hPI (angS_passInjective hGB hB)
  have e7 := Relation.EqvGen.symm _ _ (genClosure_deltaEquiv_angS B hGB hB)
  exact e1.trans _ _ _ (e2.trans _ _ _ (e30.trans _ _ _ (e3.trans _ _ _ (e31.trans _ _ _
    (e4.trans _ _ _ (e5.trans _ _ _ (e45.trans _ _ _ (e6.trans _ _ _ e7))))))))

/-- **A braided polygonal link is Δ-equivalent to the closure of a generic braid.** -/
theorem exists_genClosure_of_braided (L : PolygonalLink ℝ (Fin 3 → ℝ)) (h : L.IsBraided) :
    ∃ (n K : ℕ) (B : GenBraid n K) (hB : B.Distinct), DeltaEquiv L (B.genClosure hB) := by
  by_cases hk : L.k = 0
  · exact ⟨0, 0, emptyBraid, emptyBraid_distinct, deltaEquiv_genClosure_empty L hk⟩
  obtain ⟨n, M, hM, σ, d, D, hpi, h1, h2, h3, h4, h5⟩ := PolygonalLink.IsBraided.exists_angular h (by omega)
  obtain ⟨K, B, hB, e⟩ := exists_genClosure_of_angGood hM (⟨h1, h2, h3, h4⟩ : AngGood M σ d D)
  exact ⟨n, K, B, hB, h5.trans _ _ _ e⟩

/-- **Every polygonal link is Δ-equivalent to the closure of a generic braid.** -/
theorem exists_genClosure (L : PolygonalLink ℝ (Fin 3 → ℝ)) :
    ∃ (n K : ℕ) (B : GenBraid n K) (hB : B.Distinct), DeltaEquiv L (B.genClosure hB) := by
  obtain ⟨L', e, hb⟩ := PolygonalLink.exists_braided L
  obtain ⟨n, K, B, hB, e'⟩ := exists_genClosure_of_braided L' hb
  exact ⟨n, K, B, hB, e.trans _ _ _ e'⟩

end Bridge

end QOU.MathlibExt.PL
