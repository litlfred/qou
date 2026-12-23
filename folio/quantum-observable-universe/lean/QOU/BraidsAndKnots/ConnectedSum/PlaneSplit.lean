/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.Basic
import QOU.BraidsAndKnots.ConnectedSum.SideMark

set_option autoImplicit false

/-!
# Two closed braids side by side, split by a plane

Let `B₁` be a braid on `k + 1` strands and `B₂` a braid on `b + 1` strands. Put the side closure
of `B₂` next to that of `B₁`, so that the last strand of `B₁` and the first strand of `B₂` lie in
the same plane `y = -(k + 1)`. The right side of the closing arc of the last strand of `B₁` and
the left side of the closing arc of the first strand of `B₂` are then the same segment, run
through in opposite directions. Dropping it from both closures joins them to one link.

The plane `x - y = m + k + 1`, `m` the length of `B₁`, contains this segment. Everything else of
`B₁` has `x ≤ m` and `y ≥ -(k + 1)`, everything else of `B₂` has `x ≥ m` and `y ≤ -(k + 1)`, so
the plane meets the joined link in the two ends of the segment only.

## What is a DEFINITION here

* `GenBraid.shiftVec m k` : the translation that puts `B₂` next to `B₁`.
* `GenBraid.JoinEdges B₁ B₂ H` : the directed edges of the joined link.

## What is a THEOREM here

* `EdgeSystem.translate`, `EdgeSystem.deltaEquiv_translate` : translating an edge system gives a
  Δ-equivalent link.
* `GenBraid.exists_splitAt` : **a plane splits a link with the joined edges into the closures of
  `B₁` and `B₂`**, and the edges that close the two sides correspond to the closing arcs of the last
  strand of `B₁` and of the first strand of `B₂`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (lvl one_le_lvl lvl_injective)

namespace EdgeSystem

/-- **Translating an edge system gives a Δ-equivalent link.** -/
theorem deltaEquiv_translate {E I : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [Finite I]
    {s t : I → E} (h : EdgeSystem ℝ s t) (e : E) {L L' : PolygonalLink ℝ E}
    (hL : L.dedges = edgeSet s t)
    (hL' : L'.dedges = edgeSet (fun i => s i + e) (fun i => t i + e)) : DeltaEquiv L L' := by
  refine deltaEquiv_of_family (fun x i => s i + x.1 • e) (fun x i => t i + x.1 • e)
    (fun i => by fun_prop) (fun i => by fun_prop) (fun x => h.translate _) ?_ ?_
  · rw [hL]; simp
  · rw [hL']; simp

end EdgeSystem

namespace GenBraid

variable {k b K₁ K₂ : ℕ}

/-- The translation that puts the second braid next to the first. -/
def shiftVec (m : ℝ) (k : ℕ) : Fin 3 → ℝ := ![m, -(k : ℝ), 0]

/-- The arcs of the side closure of `B` with height `H`. -/
def sideArc {n K : ℕ} (B : GenBraid n K) (H : ℝ) : Fin n → ℕ → ℝ × ℝ :=
  fun _ => arc₃ 0 (B.x (Fin.last K)) H

/-- **The directed edges of the joined link**: those of the two side closures, the second one
translated, without the segment they share. -/
def JoinEdges (B₁ : GenBraid (k + 1) K₁) (B₂ : GenBraid (b + 1) K₂) (H : ℝ) :
    Set ((Fin 3 → ℝ) × (Fin 3 → ℝ)) :=
  {e | ∃ i ≠ Sum.inr (Fin.last k, 0), e = (B₁.sideS 3 (B₁.sideArc H) i, B₁.sideT 3 (B₁.sideArc H) i)} ∪
  {e | ∃ i ≠ Sum.inr (0, 2), e = (B₂.sideS 3 (B₂.sideArc H) i + shiftVec (B₁.x (Fin.last K₁)) k,
    B₂.sideT 3 (B₂.sideArc H) i + shiftVec (B₁.x (Fin.last K₁)) k)}

/-- **A plane splits the joined link into the closures of the two braids**, and the edges closed by
it correspond to the closing arcs of the last strand of `B₁` and of the first strand of `B₂`. The
strands of `B₁` stay on the side of its last strand (`hl`). -/
theorem exists_splitAt (B₁ : GenBraid (k + 1) K₁) (B₂ : GenBraid (b + 1) K₂) (hK₁ : 0 < K₁)
    (hK₂ : 0 < K₂) (h₁ : B₁.Distinct) (h₂ : B₂.Distinct) {H : ℝ} (hH0 : 0 < H)
    (hH₁ : ∀ p j, (B₁.pos p j).2 < H) (hH₂ : ∀ p j, (B₂.pos p j).2 < H)
    (hl : ∀ p j, -((k : ℝ) + 1) ≤ (B₁.pos p j).1) :
    ∃ (L L₁ L₂ : PolygonalLink ℝ (Fin 3 → ℝ)) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) (p q : Fin 3 → ℝ),
      L.dedges = JoinEdges B₁ B₂ H ∧ SplitAt φ c p q L L₁ L₂ ∧
      DeltaEquiv (B₁.genClosure h₁) L₁ ∧ DeltaEquiv (B₂.genClosure h₂) L₂ ∧
      HostEquiv (B₁.genClosure h₁) (B₁.closeS (Fin.last k)) (B₁.closeT (Fin.last k)) L₁ q p ∧
      HostEquiv (B₂.genClosure h₂) (B₂.closeS 0) (B₂.closeT 0) L₂ p q := by
  set m := B₁.x (Fin.last K₁) with hmdef
  have hm : 0 < m := x_last_pos hK₁
  have hm₂ : 0 < B₂.x (Fin.last K₂) := x_last_pos hK₂
  set v := shiftVec m k
  have E₁ := edgeSystem_side₃ hK₁ h₁ hH0 hH₁
  have E₂ := edgeSystem_side₃ hK₂ h₂ hH0 hH₂
  have E₂' := E₂.translate v
  let φ := subYX (𝕜 := ℝ)
  have hφ : ∀ x : Fin 3 → ℝ, φ x = x 0 - x 1 := fun x => rfl
  let q : Fin 3 → ℝ := ![m, -((k : ℝ) + 1), 0]
  let p : Fin 3 → ℝ := ![m, -((k : ℝ) + 1), H]
  let i₀ : (Fin (k + 1) × Fin K₁) ⊕ (Fin (k + 1) × Fin 3) := Sum.inr (Fin.last k, 0)
  let j₀ : (Fin (b + 1) × Fin K₂) ⊕ (Fin (b + 1) × Fin 3) := Sum.inr (0, 2)
  have hi : B₁.sideS 3 (B₁.sideArc H) i₀ = q ∧ B₁.sideT 3 (B₁.sideArc H) i₀ = p := by
    constructor <;> ext x <;> fin_cases x <;>
      simp [i₀, sideS, sideT, sideArc, arcS, arcT, arcPt, arc₃, q, p, lvl, hmdef]
  have hj : B₂.sideS 3 (B₂.sideArc H) j₀ + v = p ∧ B₂.sideT 3 (B₂.sideArc H) j₀ + v = q := by
    constructor <;> ext x <;> fin_cases x <;>
      simp [j₀, sideS, sideT, sideArc, arcS, arcT, arcPt, arc₃, q, p, lvl, v, shiftVec] <;> ring
  have hlast : ∀ r : Fin (k + 1), lvl r ≤ (k : ℝ) + 1 := fun r => by
    have : (r.val : ℝ) ≤ k := by exact_mod_cast Nat.lt_succ_iff.1 r.isLt
    unfold lvl; linarith
  have hlast' : ∀ r : Fin (k + 1), lvl r = (k : ℝ) + 1 → r = Fin.last k := fun r h =>
    lvl_injective (h.trans (by simp [lvl]))
  have hfirst' : ∀ r : Fin (b + 1), lvl r = 1 → r = 0 := fun r h =>
    lvl_injective (h.trans (by simp [lvl]))
  -- the first braid lies in the half-space `x - y ≤ m + k + 1`
  have side₁ : ∀ i ≠ i₀, ∀ x ∈ segment ℝ (B₁.sideS 3 (B₁.sideArc H) i)
      (B₁.sideT 3 (B₁.sideArc H) i), φ x ≤ m + (k + 1) ∧ (φ x = m + (k + 1) → x = p ∨ x = q) := by
    rintro (⟨r, j⟩ | ⟨r, j⟩) hne x hx
    · have a1 : φ (B₁.stripS (r, j)) < m + (k + 1) := by
        have h1 := (B₁.x_lt_succ j).trans_le (B₁.x_le_last _)
        have h2 := hl r j.castSucc
        show B₁.x j.castSucc - (B₁.pos r j.castSucc).1 < _
        linarith
      have a2 : φ (B₁.stripT (r, j)) ≤ m + (k + 1) := by
        have h1 := B₁.x_le_last j.succ
        have h2 := hl r j.succ
        show B₁.x j.succ - (B₁.pos r j.succ).1 ≤ _
        linarith
      refine segment_side a1.le a2 (fun h => absurd h a1.ne) (fun h => Or.inr ?_)
        (fun h => a1.ne h.1) hx
      have h1 := B₁.x_le_last j.succ
      have h2 := hl r j.succ
      have h3 : B₁.x j.succ - (B₁.pos r j.succ).1 = m + (k + 1) := h
      have h4 : j.succ = Fin.last K₁ := B₁.x_strictMono.injective (by linarith)
      have h5 : B₁.stripT (r, j) = B₁.vtx r (Fin.last K₁) := by rw [← h4]; rfl
      rw [h5, vtx_last]
      have h6 : (B₁.pos r (Fin.last K₁)).1 = -((k : ℝ) + 1) := by rw [← h4]; linarith
      rw [B₁.pos_last] at h6
      rw [show -lvl (B₁.perm r) = -((k : ℝ) + 1) from h6]
      rfl
    · have hr := hlast r
      have e0 : ∀ w : ℝ × ℝ, φ (arcPt (-lvl r) w) = w.1 + lvl r := fun w => by
        rw [hφ]; simp
      have top : lvl r = (k : ℝ) + 1 → arcPt (-lvl r) (m, H) = p := fun h => by rw [h]; rfl
      fin_cases j
      · -- the right side of an inner arc
        have hr' : lvl r < (k : ℝ) + 1 := lt_of_le_of_ne hr fun h =>
          hne (by rw [hlast' r h]; rfl)
        have a : ∀ z, φ (arcPt (-lvl r) (m, z)) < m + (k + 1) := fun z => by
          rw [e0]; simpa using hr'
        exact segment_side (a 0).le (a H).le (fun h => absurd h (a 0).ne)
          (fun h => absurd h (a H).ne) (fun h => (a 0).ne h.1) hx
      · have a1 : φ (arcPt (-lvl r) (m, H)) ≤ m + (k + 1) := by rw [e0]; simpa using hr
        have a2 : φ (arcPt (-lvl r) (0, H)) < m + (k + 1) := by rw [e0]; simp only; linarith
        exact segment_side a1 a2.le
          (fun h => Or.inl (top (by rw [e0] at h; simp only at h; linarith)))
          (fun h => absurd h a2.ne) (fun h => a2.ne h.2) hx
      · have a : ∀ z, φ (arcPt (-lvl r) (0, z)) < m + (k + 1) := fun z => by
          rw [e0]; simp only; linarith
        exact segment_side (a H).le (a 0).le (fun h => absurd h (a H).ne)
          (fun h => absurd h (a 0).ne) (fun h => (a 0).ne h.2) hx
  -- the second braid lies in the half-space `m + k + 1 ≤ x - y`
  have side₂ : ∀ i ≠ j₀, ∀ x ∈ segment ℝ (B₂.sideS 3 (B₂.sideArc H) i + v)
      (B₂.sideT 3 (B₂.sideArc H) i + v),
      m + (k + 1) ≤ φ x ∧ (φ x = m + (k + 1) → x = p ∨ x = q) := by
    intro i hi x hx
    -- pass to `-φ`
    suffices h : (-φ) x ≤ -(m + (k + 1)) ∧ ((-φ) x = -(m + (k + 1)) → x = p ∨ x = q) by
      have h1 : -φ x ≤ -(m + (k + 1)) := h.1
      exact ⟨by linarith, fun h' => h.2 (by show -φ x = _; rw [h'])⟩
    have hv : ∀ x : Fin 3 → ℝ, (-φ) (x + v) = -(x 0 - x 1 + (m + k)) := fun x => by
      show -((x + v) 0 - (x + v) 1) = _
      simp [v, shiftVec]; ring
    rcases i with ⟨r, j⟩ | ⟨r, j⟩
    · have a1 : (-φ) (B₂.stripS (r, j) + v) ≤ -(m + (k + 1)) := by
        rw [hv]
        have h1 := B₂.x_nonneg j.castSucc
        have h2 := B₂.pos_fst_le r j.castSucc
        show -(B₂.x j.castSucc - (B₂.pos r j.castSucc).1 + (m + k)) ≤ _
        linarith
      have a2 : (-φ) (B₂.stripT (r, j) + v) < -(m + (k + 1)) := by
        rw [hv]
        have h1 := (B₂.x_nonneg j.castSucc).trans_lt (B₂.x_lt_succ j)
        have h2 := B₂.pos_fst_le r j.succ
        show -(B₂.x j.succ - (B₂.pos r j.succ).1 + (m + k)) < _
        linarith
      refine segment_side a1 a2.le (fun h => Or.inr ?_) (fun h => absurd h a2.ne)
        (fun h => a2.ne h.2) hx
      rw [hv] at h
      have h1 := B₂.x_nonneg j.castSucc
      have h2 := B₂.pos_fst_le r j.castSucc
      have h3 : -(B₂.x j.castSucc - (B₂.pos r j.castSucc).1 + (m + k)) = -(m + (k + 1)) := h
      have h4 : j.castSucc = 0 := B₂.x_strictMono.injective (by rw [B₂.x_zero]; linarith)
      have h5 : B₂.stripS (r, j) = B₂.vtx r 0 := by rw [← h4]; rfl
      have h6 : (B₂.pos r 0).1 = -1 := by rw [← h4]; linarith
      rw [B₂.pos_zero] at h6
      rw [h5, vtx_zero, show -lvl r = -1 from h6]
      ext x; fin_cases x <;> simp [arcPt, v, shiftVec, q]
    · have hr := one_le_lvl r
      have e0 : ∀ w : ℝ × ℝ, (-φ) (arcPt (-lvl r) w + v) = -(w.1 + lvl r + (m + k)) := fun w => by
        rw [hv]; simp
      have top : lvl r = 1 → arcPt (-lvl r) (0, H) + v = p := fun h => by
        rw [h]; ext x; fin_cases x <;> simp [arcPt, v, shiftVec, p]
      fin_cases j
      · have a : ∀ z, (-φ) (arcPt (-lvl r) (B₂.x (Fin.last K₂), z) + v) < -(m + (k + 1)) :=
          fun z => by rw [e0]; simp only; linarith
        exact segment_side (a 0).le (a H).le (fun h => absurd h (a 0).ne)
          (fun h => absurd h (a H).ne) (fun h => (a 0).ne h.1) hx
      · have a1 : (-φ) (arcPt (-lvl r) (B₂.x (Fin.last K₂), H) + v) < -(m + (k + 1)) := by
          rw [e0]; simp only; linarith
        have a2 : (-φ) (arcPt (-lvl r) (0, H) + v) ≤ -(m + (k + 1)) := by
          rw [e0]; simp only; linarith
        exact segment_side a1.le a2 (fun h => absurd h a1.ne)
          (fun h => Or.inl (top (by rw [e0] at h; simp only at h; linarith)))
          (fun h => a1.ne h.1) hx
      · have hr' : 1 < lvl r := lt_of_le_of_ne hr fun h =>
          hi (by rw [hfirst' r h.symm]; rfl)
        have a : ∀ z, (-φ) (arcPt (-lvl r) (0, z) + v) < -(m + (k + 1)) := fun z => by
          rw [e0]; simp only; linarith
        exact segment_side (a H).le (a 0).le (fun h => absurd h (a H).ne)
          (fun h => absurd h (a 0).ne) (fun h => (a 0).ne h.2) hx
  -- the joined link and the two side closures
  obtain ⟨L, hL⟩ := (EdgeSystem.join E₁ E₂' φ (m + (k + 1)) i₀ j₀ hi hj side₁ side₂).exists_link
  obtain ⟨L₁, hL₁⟩ := E₁.exists_link
  obtain ⟨L₂, hL₂⟩ := E₂.exists_link
  obtain ⟨L₂', hL₂'⟩ := E₂'.exists_link
  set A : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ)) :=
    {e | ∃ i ≠ i₀, e = (B₁.sideS 3 (B₁.sideArc H) i, B₁.sideT 3 (B₁.sideArc H) i)} with hA
  set B : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ)) :=
    {e | ∃ i ≠ j₀, e = (B₂.sideS 3 (B₂.sideArc H) i + v, B₂.sideT 3 (B₂.sideArc H) i + v)} with hB
  have hLe : L.dedges = A ∪ B := by
    rw [hL]
    ext e
    constructor
    · rintro ⟨⟨i, hi⟩ | ⟨i, hi⟩, rfl⟩
      · exact Or.inl ⟨i, hi, rfl⟩
      · exact Or.inr ⟨i, hi, rfl⟩
    · rintro (⟨i, hi, rfl⟩ | ⟨i, hi, rfl⟩)
      · exact ⟨Sum.inl ⟨i, hi⟩, rfl⟩
      · exact ⟨Sum.inr ⟨i, hi⟩, rfl⟩
  have H₁ : HostEquiv (B₁.genClosure h₁) (B₁.closeS (Fin.last k)) (B₁.closeT (Fin.last k)) L₁ q p := by
    have := hostEquiv_side₃ hK₁ h₁ hH0 hH₁ hL₁ (Fin.last k) 0
    exact hi.1 ▸ hi.2 ▸ this
  have H₂ : HostEquiv (B₂.genClosure h₂) (B₂.closeS 0) (B₂.closeT 0) L₂' p q := by
    have := (hostEquiv_side₃ hK₂ h₂ hH0 hH₂ hL₂ 0 2).trans
      (E₂.hostEquiv_translate v hL₂ hL₂' j₀)
    exact hj.1 ▸ hj.2 ▸ this
  refine ⟨L, L₁, L₂', φ, m + (k + 1), p, q, hLe, ⟨A, B, ?_, ?_, ?_, ?_, ?_, hLe, ?_, ?_⟩,
    deltaEquiv_side₃ hK₁ h₁ hH0 hH₁ hL₁,
    Relation.EqvGen.trans _ _ _ (deltaEquiv_side₃ hK₂ h₂ hH0 hH₂ hL₂)
      (E₂.deltaEquiv_translate v hL₂ hL₂'), H₁, H₂⟩
  · intro h
    exact hH0.ne' (congrFun h 2)
  · show m - -((k : ℝ) + 1) = _; ring
  · show m - -((k : ℝ) + 1) = _; ring
  · rintro _ ⟨i, hi, rfl⟩
    exact side₁ i hi
  · rintro _ ⟨i, hi, rfl⟩
    exact side₂ i hi
  · rw [hL₁]
    ext e
    constructor
    · rintro ⟨i, rfl⟩
      by_cases h : i = i₀
      · left; rw [h]; exact Prod.ext hi.1 hi.2
      · exact Or.inr ⟨i, h, rfl⟩
    · rintro (rfl | ⟨i, -, rfl⟩)
      · exact ⟨i₀, Prod.ext hi.1 hi.2⟩
      · exact ⟨i, rfl⟩
  · rw [hL₂']
    ext e
    constructor
    · rintro ⟨i, rfl⟩
      by_cases h : i = j₀
      · left; rw [h]; exact Prod.ext hj.1 hj.2
      · exact Or.inr ⟨i, h, rfl⟩
    · rintro (rfl | ⟨i, -, rfl⟩)
      · exact ⟨j₀, Prod.ext hj.1 hj.2⟩
      · exact ⟨i, rfl⟩

end GenBraid

end QOU.MathlibExt.PL
