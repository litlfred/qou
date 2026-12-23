/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.Conjugation
import QOU.BraidsAndKnots.GenBraid.ZeroPieces
import BraidKnotOctonion.Topology.PL.GenBraid.PerturbedWord
import QOU.Transcendental.BraidKnotOctonion.Braiding.BridgePhaseIsotopy

set_option autoImplicit false

/-!
# The closure of a word, bent into an angular closed braid

The closure of a braid word `w` is Δ-equivalent to the angular closed braid obtained by bending
`bentBraid w (1 / 4) c` with `c = 2 n + 1`:

1. the closure is the closure of its generic braid, and adding one still piece at the end and
   stretching the breakpoints to `x j = c j` gives `bentBraid w 0 c` (`deltaEquiv_stutter_all'`);
2. moving each crossing off its breakpoint, `ε` from `0` to `1 / 4`, is a straight-line family of
   level closures (`LevelClosure.deltaEquiv_mix`) whose strands never meet
   (`bentBraid_distinct`);
3. the strands of `bentBraid w (1 / 4) c` stay at `y ≥ -n > -c / 2`, so the bending family of
   `Bridge` applies (`Bridge.genClosure_deltaEquiv_angS`).

## What is a THEOREM here

* `GeomBraid.deltaEquiv_bentBraid` — steps 1 and 2.
* `GeomBraid.bentBraid_good` — the hypotheses of the bending family.
* `GeomBraid.deltaEquiv_bentAng` — **the closure of `w` is Δ-equivalent to the bent closure.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure LevelClosure

variable {n : ℕ} (w : BraidWord n)

lemma quarter_mem : (1 / 4 : ℝ) ∈ Icc (0 : ℝ) (1 / 4) := ⟨by norm_num, le_rfl⟩

lemma zero_mem : (0 : ℝ) ∈ Icc (0 : ℝ) (1 / 4) := ⟨le_rfl, by norm_num⟩

/-- The stretch `c = 2 n + 1`. -/
noncomputable def cS (n : ℕ) : ℝ := 2 * n + 1

lemma cS_pos (n : ℕ) : 0 < cS n := by unfold cS; positivity

/-- **Steps 1 and 2**: the closure of `w` is Δ-equivalent to the closure of `bentBraid w (1/4)`. -/
theorem deltaEquiv_bentBraid {c : ℝ} (hc : 0 < c) :
    DeltaEquiv (closureLink w)
      ((bentBraid w (1 / 4) quarter_mem c hc).genClosure (bentBraid_distinct w _ _ c hc)) := by
  have hK : 0 < 2 * w.length + 1 := by omega
  -- step 1
  have d1 : DeltaEquiv (closureLink w)
      ((bentBraid w 0 zero_mem c hc).genClosure (bentBraid_distinct w _ _ c hc)) := by
    rw [closureLink_eq_genClosure]
    refine GenBraid.deltaEquiv_stutter_all' (geomBraid w) (geomBraid_distinct w) (2 * w.length) le_rfl 1
      rfl _ _ (fun p i => ?_) rfl
    rw [bentBraid_pos, bentPos_zero_eps]
    show wordPos _ _ _ = wordPos _ _ _
    congr 1
    rw [GenBraid.stutIdx_val]
    simp only [Fin.coe_cast]
    have := i.isLt
    split_ifs <;> omega
  -- step 2
  set B₀ := bentBraid w 0 zero_mem c hc
  set B₁ := bentBraid w (1 / 4) quarter_mem c hc
  have hεt : ∀ t ∈ Icc (0 : ℝ) 1, (1 - t) * 0 + t * (1 / 4) ∈ Icc (0 : ℝ) (1 / 4) :=
    fun t ht => ⟨by nlinarith [ht.1], by nlinarith [ht.2]⟩
  have hmix : ∀ t (ht : t ∈ Icc (0 : ℝ) 1), mixP t B₀.pos B₁.pos =
      (bentBraid w ((1 - t) * 0 + t * (1 / 4)) (hεt t ht) c hc).pos := by
    intro t ht
    funext p j
    simp only [mixP, B₀, B₁, bentBraid_pos, bentPos]
    rw [pertYZ_mix]
  have hD : ∀ t ∈ Icc (0 : ℝ) 1, Distinct (mixP t B₀.pos B₁.pos) := by
    intro t ht; rw [hmix t ht]; exact bentBraid_distinct w _ _ c hc
  have hsep : ∀ t ∈ Icc (0 : ℝ) 1,
      ArcSep (mixF t (lvl (n := n)) lvl) (mixF t (fun _ : Fin n => (0 : ℝ)) fun _ => 0) := by
    intro t _ r r' h _
    apply lvl_injective
    simp only [mixF] at h
    linear_combination h
  have hlv : ∀ r : Fin n, 0 < lvl r := fun r => by linarith [one_le_lvl r]
  refine Relation.EqvGen.trans _ _ _ d1 ?_
  exact LevelClosure.deltaEquiv_mix hK B₀.x_strictMono B₀.x_zero B₀.perm B₀.pos_zero B₁.pos_zero
    B₀.pos_last B₁.pos_last B₀.pos_fst_le B₁.pos_fst_le hlv hlv hsep hD
    (GenBraid.genClosure_dedges_level _ _) (GenBraid.genClosure_dedges_level _ _)

/-- The moved picture stays at `y ≥ -n` at the breakpoints. -/
lemma pertYZ_fst_ge {ε : ℝ} (hε : ε ∈ Icc (0 : ℝ) (1 / 4)) (s : ℕ) (q : Fin n) (b : ℕ) :
    -(n : ℝ) ≤ (pertYZ w ε s q b 0).1 := by
  unfold pertYZ
  generalize (if h : s < w.length then crossingSwap (w.get ⟨s, h⟩) q else q) = q1
  have h1 : lvl q ≤ n := by unfold lvl; exact_mod_cast Nat.succ_le_of_lt q.isLt
  have h2 : lvl q1 ≤ n := by unfold lvl; exact_mod_cast Nat.succ_le_of_lt q1.isLt
  obtain ⟨e0, e1⟩ := hε
  split_ifs
  · simp only; linarith
  · simp only
    nlinarith

/-- **The bent braid satisfies the hypotheses of the bending family.** -/
theorem bentBraid_good : Bridge.Good (bentBraid w (1 / 4) quarter_mem (cS n) (cS_pos n)) where
  K_pos := by omega
  pos_gt p j := by
    rw [bentBraid_pos]
    have := pertYZ_fst_ge w quarter_mem (min j.val (2 * w.length) / 2)
      (prefixPerm w (min j.val (2 * w.length) / 2) p) (min j.val (2 * w.length) % 2)
    show -((cS n * ((Fin.last (2 * w.length + 1)).val : ℝ)) / 2) < _
    unfold bentPos
    simp only [Fin.val_last, cS] at this ⊢
    have h0 : (0 : ℝ) ≤ n := Nat.cast_nonneg _
    have h1 : (1 : ℝ) ≤ ((2 * w.length + 1 : ℕ) : ℝ) := by exact_mod_cast (by omega)
    nlinarith

/-- **The closure of `w` is Δ-equivalent to the bent closure**, the angular closed braid at the end
of the bending family of `bentBraid w (1 / 4) (2 n + 1)`. -/
theorem deltaEquiv_bentAng :
    DeltaEquiv (closureLink w)
      (passClosure (2 * w.length + 1 + 5) (endPerm w)
        (angVert (Bridge.dirS (bentBraid w (1 / 4) quarter_mem (cS n) (cS_pos n)))
          (Bridge.datS (bentBraid w (1 / 4) quarter_mem (cS n) (cS_pos n)))) (by omega)
        (Bridge.angS_passInjective (bentBraid_good w) (bentBraid_distinct w _ _ _ _))) :=
  Relation.EqvGen.trans _ _ _ (deltaEquiv_bentBraid w (cS_pos n))
    (Bridge.genClosure_deltaEquiv_angS _ (bentBraid_good w) _)

end GeomBraid

end QOU.MathlibExt.PL
