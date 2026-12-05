/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLPolygonalLink
import QOU.Core.PLPolygonParam
import Mathlib.Topology.Algebra.Order.Floor
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Homeomorph.Defs

set_option autoImplicit false

/-!
# Ambient isotopy of polygonal links (issue #8902, stage 2, part 3)

Owner ruling 2026-11-21: stage 2 compares Δ-equivalence with **topological** ambient isotopy
first; a PL version and the proof that the two agree come later.

## What is a DEFINITION here

* `hat x = max 0 (1 - |x|)` — the tent function.
* `Polygon.param P : ℝ → E` — the standard parametrization of a polygon, of period `1`:
  on `[k/N, (k+1)/N]` (`N = n + 1` vertices) it runs linearly from `v k` to `v (k+1)`. It is
  written as `∑ₖ hat (N · fract t - k) • w k` with `w = v 0, …, v n, v 0`, so continuity is a
  finite sum of continuous terms.
* `OrientedReparam φ` — `φ : ℝ → ℝ` continuous, strictly increasing, `φ (t + 1) = φ t + 1`:
  the lift of an orientation-preserving homeomorphism of the circle.
* `AmbientIsotopy L L'` — a family `H t` (`t ∈ [0, 1]`) of homeomorphisms of `E`, with
  `(t, x) ↦ H t x` and `(t, x) ↦ (H t)⁻¹ x` both continuous (a level-preserving homeomorphism
  of `[0, 1] × E`), `H 0 = id`, and a bijection `e` of components such that `H 1 ∘ param (L.comp i)` is an
  orientation-preserving reparametrization of `param (L'.comp (e i))`.
* `AmbientIsotopic L L'` — such an isotopy exists.

## What is a THEOREM here

* `continuous_hat`, `Polygon.continuous_param` — the parametrization is continuous.
* `Polygon.param_add_one`, `Polygon.param_zero` — it has period `1` and starts at `v 0`.
* `Polygon.pathRaw_piece`, `Polygon.range_param` — on `[i/N, (i+1)/N]` it is the segment from
  `v i` to `v (i+1)`, and its image is exactly the polygon's point set.
* `OrientedReparam.comp`, `.surjective`, `.symm` — oriented reparametrizations compose, are
  onto, and have oriented inverses.
* `AmbientIsotopic.refl`, `.symm`, `.trans` — ambient isotopy is an equivalence relation.
  Transitivity runs both isotopies at once, `t ↦ K t ∘ H t`; symmetry uses `t ↦ H (1 - t) ∘ (H 1)⁻¹`.
* `Polygon.param_rotate`, `Polygon.param_rotateBy` — re-indexing shifts the parameter by `r / N`.
* `AmbientIsotopy.ofRelabel`, `AmbientIsotopic.of_relabel` — **a `relabel` move is an ambient
  isotopy** (with `H t = id`).

## What is NOT proved here

* That a `delta` move is an ambient isotopy: proved in `PLDeltaMove.lean`
  (`DeltaEquiv.ambientIsotopic`), and as a PL ambient isotopy in `PLDeltaPoly.lean`.
* That ambient isotopic links are Δ-equivalent (the converse; open in this PR).
-/

namespace QOU.MathlibExt.PL

open Set Int

/-! The tent function `hat`, the parametrization `Polygon.param` and all of their algebraic
properties (`pathRaw_piece`, `range_param`, `param_rotate`, …) live in
`QOU.Core.PLPolygonParam`; they use only the ordered field `ℝ` and its floor. Only the
continuity statements stay here. -/

export QOU.Core.PLPolygonParam (hat hat_zero hat_of_one_le_abs hat_of_mem_Icc
  hat_sub_one_of_mem_Icc)

theorem continuous_hat : Continuous hat :=
  continuous_const.max (continuous_const.sub continuous_abs)

variable {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
  [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]

namespace Polygon

export QOU.Core.PLPolygonParam (closedV pathRaw param pathRaw_zero pathRaw_one param_add_one
  param_zero closedV_castSucc closedV_succ pathRaw_piece range_param exists_piece param_add_int
  param_rotate rotateBy_n param_rotateBy)

variable (P : Polygon ℝ E)

theorem continuous_pathRaw : Continuous P.pathRaw :=
  continuous_finset_sum _ fun _ _ =>
    (continuous_hat.comp ((continuous_const.mul continuous_id).sub continuous_const)).smul
      continuous_const

theorem continuous_param : Continuous P.param :=
  ContinuousOn.comp_fract'' P.continuous_pathRaw.continuousOn
    (by rw [pathRaw_zero, pathRaw_one])

end Polygon

/-- The lift of an orientation-preserving homeomorphism of the circle `ℝ / ℤ`. -/
structure OrientedReparam (φ : ℝ → ℝ) : Prop where
  continuous : Continuous φ
  strictMono : StrictMono φ
  add_one : ∀ t, φ (t + 1) = φ t + 1

namespace OrientedReparam

theorem id : OrientedReparam id :=
  ⟨continuous_id, strictMono_id, fun _ => rfl⟩

theorem comp {φ ψ : ℝ → ℝ} (hψ : OrientedReparam ψ) (hφ : OrientedReparam φ) :
    OrientedReparam (ψ ∘ φ) :=
  ⟨hψ.continuous.comp hφ.continuous, hψ.strictMono.comp hφ.strictMono,
    fun t => by simp [hφ.add_one, hψ.add_one]⟩

theorem add_const (c : ℝ) : OrientedReparam (fun t => t + c) :=
  ⟨continuous_id.add continuous_const, fun _ _ h => by simpa using h, fun t => by ring⟩

variable {φ : ℝ → ℝ} (h : OrientedReparam φ)
include h

lemma add_nat (t : ℝ) (n : ℕ) : φ (t + n) = φ t + n := by
  induction n with
  | zero => simp
  | succ n ih =>
    push_cast
    rw [← add_assoc, h.add_one, ih, add_assoc]

lemma sub_nat (t : ℝ) (n : ℕ) : φ (t - n) = φ t - n := by
  have := h.add_nat (t - n) n
  rw [sub_add_cancel] at this
  linarith

/-- An oriented reparametrization is onto. -/
theorem surjective : Function.Surjective φ := by
  intro y
  set n := ⌈|y - φ 0|⌉₊
  have hn : |y - φ 0| ≤ n := Nat.le_ceil _
  have h1 := h.sub_nat 0 n
  have h2 := h.add_nat 0 n
  rw [zero_sub] at h1
  rw [zero_add] at h2
  obtain ⟨hl, hr⟩ := abs_le.mp hn
  exact intermediate_value_univ (-(n : ℝ)) n h.continuous ⟨by linarith, by linarith⟩

/-- The order isomorphism `ℝ ≃o ℝ` defined by an oriented reparametrization. -/
noncomputable def toOrderIso : ℝ ≃o ℝ :=
  StrictMono.orderIsoOfSurjective φ h.strictMono h.surjective

/-- **The inverse of an oriented reparametrization is one.** -/
theorem symm : OrientedReparam h.toOrderIso.symm :=
  ⟨h.toOrderIso.symm.continuous, h.toOrderIso.symm.strictMono, fun t => by
    apply h.strictMono.injective
    have e1 : ∀ s, φ (h.toOrderIso.symm s) = s := fun s => h.toOrderIso.apply_symm_apply s
    rw [h.add_one, e1, e1]⟩

lemma apply_symm (s : ℝ) : φ (h.toOrderIso.symm s) = s := h.toOrderIso.apply_symm_apply s

end OrientedReparam

/-- **A topological ambient isotopy** carrying the oriented link `L` onto `L'`. -/
structure AmbientIsotopy (L L' : PolygonalLink ℝ E) where
  /-- The homeomorphism at time `t`. -/
  H : unitInterval → E ≃ₜ E
  /-- Joint continuity in time and space. -/
  continuous : Continuous fun p : unitInterval × E => H p.1 p.2
  /-- Joint continuity of the inverses. -/
  continuous_symm : Continuous fun p : unitInterval × E => (H p.1).symm p.2
  /-- The isotopy starts at the identity. -/
  start : ∀ x, H 0 x = x
  /-- How the components correspond. -/
  e : Fin L.k ≃ Fin L'.k
  /-- At time `1`, each component goes onto its partner, preserving orientation. -/
  finish : ∀ i, ∃ φ : ℝ → ℝ, OrientedReparam φ ∧
    ∀ t, H 1 ((L.comp i).param t) = (L'.comp (e i)).param (φ t)

/-- Two oriented polygonal links are **ambient isotopic**. -/
def AmbientIsotopic (L L' : PolygonalLink ℝ E) : Prop := Nonempty (AmbientIsotopy L L')

omit [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in
/-- The identity isotopy. -/
def AmbientIsotopy.refl (L : PolygonalLink ℝ E) : AmbientIsotopy L L where
  H := fun _ => Homeomorph.refl E
  continuous := continuous_snd
  continuous_symm := continuous_snd
  start := fun _ => rfl
  e := Equiv.refl _
  finish := fun _ => ⟨id, OrientedReparam.id, fun _ => rfl⟩

omit [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in
/-- **Every link is ambient isotopic to itself.** -/
theorem AmbientIsotopic.refl (L : PolygonalLink ℝ E) : AmbientIsotopic L L :=
  ⟨AmbientIsotopy.refl L⟩

omit [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in
/-- The reversed isotopy `t ↦ H (1 - t) ∘ (H 1)⁻¹`. -/
def AmbientIsotopy.symm {L L' : PolygonalLink ℝ E} (I : AmbientIsotopy L L') :
    AmbientIsotopy L' L := by
  refine { H := fun t => (I.H 1).symm.trans (I.H (unitInterval.symm t))
           continuous := ?_
           continuous_symm := ?_
           start := ?_
           e := I.e.symm
           finish := ?_ }
  · exact I.continuous.comp ((unitInterval.continuous_symm.comp continuous_fst).prodMk
      ((I.H 1).symm.continuous.comp continuous_snd))
  · exact (I.H 1).continuous.comp (I.continuous_symm.comp
      ((unitInterval.continuous_symm.comp continuous_fst).prodMk continuous_snd))
  · intro x
    simp
  · intro j
    obtain ⟨φ, hφ, hH⟩ := I.finish (I.e.symm j)
    rw [Equiv.apply_symm_apply] at hH
    refine ⟨hφ.toOrderIso.symm, hφ.symm, fun t => ?_⟩
    have := hH (hφ.toOrderIso.symm t)
    rw [hφ.apply_symm] at this
    simp only [Homeomorph.trans_apply, unitInterval.symm_one, I.start]
    rw [← this, Homeomorph.symm_apply_apply]

omit [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in
/-- **Ambient isotopy is symmetric.** Run the isotopy backwards and undo its end. -/
theorem AmbientIsotopic.symm {L L' : PolygonalLink ℝ E} (h : AmbientIsotopic L L') :
    AmbientIsotopic L' L :=
  let ⟨I⟩ := h; ⟨I.symm⟩

omit [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in
/-- Both isotopies run at once, `t ↦ J.H t ∘ I.H t`. -/
def AmbientIsotopy.trans {L L' L'' : PolygonalLink ℝ E} (I : AmbientIsotopy L L')
    (J : AmbientIsotopy L' L'') : AmbientIsotopy L L'' := by
  refine { H := fun t => (I.H t).trans (J.H t)
           continuous := ?_
           continuous_symm := ?_
           start := ?_
           e := I.e.trans J.e
           finish := ?_ }
  · exact J.continuous.comp (continuous_fst.prodMk I.continuous)
  · exact I.continuous_symm.comp (continuous_fst.prodMk J.continuous_symm)
  · intro x
    simp [I.start, J.start]
  · intro i
    obtain ⟨φ, hφ, hH⟩ := I.finish i
    obtain ⟨ψ, hψ, hK⟩ := J.finish (I.e i)
    exact ⟨ψ ∘ φ, hψ.comp hφ, fun t => by
      simp only [Homeomorph.trans_apply, hH, hK, Equiv.trans_apply, Function.comp]⟩

omit [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in
/-- **Ambient isotopy is transitive.** Run both isotopies at once and compose. -/
theorem AmbientIsotopic.trans {L L' L'' : PolygonalLink ℝ E} (h : AmbientIsotopic L L')
    (h' : AmbientIsotopic L' L'') : AmbientIsotopic L L'' :=
  let ⟨I⟩ := h; let ⟨J⟩ := h'; ⟨I.trans J⟩

omit [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in
/-- **The ambient isotopy of a relabelling**: `H t = id`; re-indexing a polygon only shifts its
parameter. -/
def AmbientIsotopy.ofRelabel {L L' : PolygonalLink ℝ E} (e : Fin L.k ≃ Fin L'.k)
    (r : Fin L.k → ℕ) (h : ∀ i, L'.comp (e i) = (L.comp i).rotateBy (r i)) :
    AmbientIsotopy L L' :=
  { H := fun _ => Homeomorph.refl E
    continuous := continuous_snd
    continuous_symm := continuous_snd
    start := fun _ => rfl
    e := e
    finish := fun i => ⟨fun t => t + -((r i : ℝ) / ((L.comp i).n + 1)),
      OrientedReparam.add_const _, fun t => by
        rw [h i, Polygon.param_rotateBy]
        simp⟩ }

omit [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in
/-- **A relabelling is an ambient isotopy**, with `H t = id`. -/
theorem AmbientIsotopic.of_relabel {L L' : PolygonalLink ℝ E} (e : Fin L.k ≃ Fin L'.k)
    (r : Fin L.k → ℕ) (h : ∀ i, L'.comp (e i) = (L.comp i).rotateBy (r i)) :
    AmbientIsotopic L L' :=
  ⟨AmbientIsotopy.ofRelabel e r h⟩

end QOU.MathlibExt.PL
