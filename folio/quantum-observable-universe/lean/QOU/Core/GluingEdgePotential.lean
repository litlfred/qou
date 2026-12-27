import QOU.Core.GluingFlags
import QOU.Core.AngledGluingCorner
import QOU.Core.AngledGluingTangent
import MathlibExt.DihedralPotential

/-!
# Potentials around the edges of a gluing

A cochain on the edge pairs of the tetrahedra whose sum around every edge vanishes is the change, under a change of the face, of a function on the
flags that does not change across a face.

-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for
--   hyperbolic 3-manifolds*, §4.
-/

set_option autoImplicit false

namespace QOU.Core.GluingFlags

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.AngledGluing Equiv Finset Function

variable {n : ℕ} {G : Gluing n}

/-- The flag of the edge `σ 0, σ 1`, that leaves through the face opposite `σ 2`. -/
def edgeFlag (x : TetFlag n) : Flag n := (x.1, x.2 2, x.2 3)

theorem edgeFlag_ne (x : TetFlag n) : (edgeFlag x).2.1 ≠ (edgeFlag x).2.2 := fun e => absurd (x.2.injective e) (by decide)

/-- Once around the edge. -/
def turn (h : G.WellFormed) (x : TetFlag n) : TetFlag n := step h 3 (step h 2 x)

theorem edgeFlag_turn (h : G.WellFormed) (x : TetFlag n) : edgeFlag (turn h x) = G.next (edgeFlag x) := by
  obtain ⟨i, σ⟩ := x
  have a : (σ * swap 2 3 : Perm (Fin 4)) 3 = σ 2 := by simp
  have b : (σ * swap 2 3 : Perm (Fin 4)) 2 = σ 3 := by simp
  show ((G.partner i ((σ * swap 2 3 : Perm (Fin 4)) 3)).1, G.perm i ((σ * swap 2 3 : Perm (Fin 4)) 3) ((σ * swap 2 3 : Perm (Fin 4)) 2), G.perm i ((σ * swap 2 3 : Perm (Fin 4)) 3) ((σ * swap 2 3 : Perm (Fin 4)) 3)) =
    ((G.partner i (σ 2)).1, G.perm i (σ 2) (σ 3), G.perm i (σ 2) (σ 2))
  rw [a, b]

theorem sgn_turn (h : G.WellFormed) (x : TetFlag n) : sgn (turn h x) = sgn x := by
  rw [turn, sgn_step, sgn_step, neg_neg]

theorem iterate_turn (h : G.WellFormed) (x : TetFlag n) (k : ℕ) : edgeFlag ((turn h)^[k] x) = G.next^[k] (edgeFlag x) ∧ sgn ((turn h)^[k] x) = sgn x := by
  induction k with
  | zero => exact ⟨rfl, rfl⟩
  | succ k ih => rw [iterate_succ_apply', iterate_succ_apply', edgeFlag_turn, sgn_turn, ih.1, ih.2]; exact ⟨rfl, rfl⟩

theorem eq_of_edgeFlag {x y : TetFlag n} (h : edgeFlag x = edgeFlag y) (hs : sgn x = sgn y) : x = y := by
  obtain ⟨i, σ⟩ := x
  obtain ⟨j, τ⟩ := y
  simp only [edgeFlag, Prod.mk.injEq] at h
  obtain ⟨rfl, h2, h3⟩ := h
  have key : ∀ σ τ : Perm (Fin 4), σ 2 = τ 2 → σ 3 = τ 3 → Perm.sign σ = Perm.sign τ → σ = τ := by decide
  rw [key σ τ h2 h3 (Units.ext hs)]

theorem minimalPeriod_turn (h : G.WellFormed) (x : TetFlag n) : minimalPeriod (turn h) x = minimalPeriod G.next (edgeFlag x) := by
  refine minimalPeriod_eq_minimalPeriod_iff.2 fun k => ⟨fun e => ?_, fun e => eq_of_edgeFlag ?_ (iterate_turn h x k).2⟩
  · show G.next^[k] _ = _
    rw [← (iterate_turn h x k).1, show (turn h)^[k] x = x from e]
  · rw [(iterate_turn h x k).1]
    exact e

/-- **The potential around the edges.** -/
theorem exists_edge_potential (h : G.WellFormed) {M : Type*} [AddCommGroup M] (half : Bijective fun m : M => m + m) {c : Fin n × Fin 3 → M}
    (hc : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G c φ = 0) :
    ∃ u : TetFlag n → M, (∀ x, u (step h 3 x) = u x) ∧ (∀ x, u (step h 2 x) = u x + sgn x • c (edgeKey (edgeFlag x))) ∧ ∀ x, u (step h 0 x) = -u x := by
  have hs : ∀ a b : Fin 4, edgeLabel a b = edgeLabel b a := by decide
  refine MathlibExt.DihedralPotential.exists_potential half (step_step h 0) (step_step h 2) (step_step h 3) (fun x => ?_) (fun x => ?_) (fun x => ?_)
    (fun x => ?_) (fun x => ?_) fun x => ?_
  · refine Prod.ext rfl ?_
    show x.2 * swap 2 3 * swap 0 1 = x.2 * swap 0 1 * swap 2 3
    rw [mul_assoc, mul_assoc]
    exact congrArg _ (by decide)
  · obtain ⟨i, σ⟩ := x
    have a : (σ * swap 0 1 : Perm (Fin 4)) 3 = σ 3 := by simp [swap_apply_of_ne_of_ne (show (3 : Fin 4) ≠ 0 by decide) (show (3 : Fin 4) ≠ 1 by decide)]
    show ((G.partner i (σ 3)).1, permEquiv h i (σ 3) * σ * swap 0 1) =
      ((G.partner i ((σ * swap 0 1 : Perm (Fin 4)) 3)).1, permEquiv h i ((σ * swap 0 1 : Perm (Fin 4)) 3) * (σ * swap 0 1))
    rw [a, mul_assoc]
  · rw [sgn_step, neg_smul]
    refine congrArg (fun t => -(sgn x • c (x.1, t))) ?_
    show edgeLabel ((x.2 * swap 2 3 : Perm (Fin 4)) 2) ((x.2 * swap 2 3 : Perm (Fin 4)) 3) = edgeLabel (x.2 2) (x.2 3)
    simp only [Perm.mul_apply, swap_apply_left, swap_apply_right]
    exact hs _ _
  · rw [sgn_step, neg_smul]
    refine congrArg (fun t => -(sgn x • c (x.1, t))) ?_
    show edgeLabel ((x.2 * swap 0 1 : Perm (Fin 4)) 2) ((x.2 * swap 0 1 : Perm (Fin 4)) 3) = edgeLabel (x.2 2) (x.2 3)
    simp only [Perm.mul_apply, swap_apply_of_ne_of_ne (show (2 : Fin 4) ≠ 0 by decide) (show (2 : Fin 4) ≠ 1 by decide),
      swap_apply_of_ne_of_ne (show (3 : Fin 4) ≠ 0 by decide) (show (3 : Fin 4) ≠ 1 by decide)]
  · show 0 < minimalPeriod (turn h) x
    rw [minimalPeriod_turn]
    exact minimalPeriod_pos_of_mem_periodicPts ((G.next_injective h).mem_periodicPts _)
  · show ∑ j ∈ range (minimalPeriod (turn h) x), sgn ((turn h)^[j] x) • c (edgeKey (edgeFlag ((turn h)^[j] x))) = 0
    simp only [iterate_turn, ← smul_sum]
    rw [minimalPeriod_turn, ← cycleSum_eq_sum_range]
    exact (congrArg _ (hc _ (edgeFlag_ne x))).trans (smul_zero _)

end QOU.Core.GluingFlags
