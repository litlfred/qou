import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.WindingNoRev

/-!
# Crossing numbers and winding numbers add up over edges: `windingNo_pieces`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 windingNo_pieces
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

section wind

variable [T2Space M] {k : OpenPartialHomeomorph M R3} (hk : k.target = univ) {a : ℝ} {η : ℝ → R3}
  (hη : GaussLinking.ClosedCurve a η) {e e' : ℝ → M}
include hk hη

/-- The winding number adds up over pieces. -/
theorem windingNo_pieces (he : ContinuousOn e (Icc 0 1))
    (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc 0 a, e s ≠ k.symm (η t)) {K : ℕ} {t : ℕ → ℝ}
    (t0 : t 0 = 0) (tK : t K = 1) (ht : ∀ j, t j ∈ Icc (0 : ℝ) 1) (hlt : ∀ j < K, t j < t (j + 1)) :
    windingNo k a η e 1 = ∑ j ∈ Finset.range K, windingNo k a η (piece e (t j) (t (j + 1))) 1 := by
  have key : ∀ n ≤ K, IsVar (fun s => circleMap k a η (e s)) 0 (t n)
      (∑ j ∈ Finset.range n, 2 * Real.pi * windingNo k a η (piece e (t j) (t (j + 1))) 1) :=
    fun n => by
      induction n with
      | zero =>
        intro _
        rw [t0, Finset.range_zero, Finset.sum_empty]
        obtain ⟨θ, hθ⟩ := exp_surj (circleMap k a η (e 0))
        exact ⟨fun _ => θ, continuousOn_const, fun u hu => by
          rw [hθ, le_antisymm hu.2 hu.1], sub_self _⟩
      | succ n ih =>
        intro hn
        have h1 := hlt n (by omega)
        have hvu := sub_pos.2 h1
        rw [Finset.sum_range_succ]
        refine IsVar.add (ht n).1 h1.le (ih (by omega)) ?_
        have hpm : ∀ s ∈ Icc (0 : ℝ) 1, t n + s * (t (n + 1) - t n) ∈ Icc (0 : ℝ) 1 :=
            fun s hs => by
          have h2 := piece_mem h1.le hs
          exact ⟨(ht n).1.trans h2.1, h2.2.trans (ht (n + 1)).2⟩
        have h3 := isVar_windingNo hk hη (e := piece e (t n) (t (n + 1)))
          (he.comp (by fun_prop) hpm) fun s hs => hd _ (hpm s hs)
        refine (h3.comp (σ := fun r => (r - t n) / (t (n + 1) - t n)) (by fun_prop)
          (fun u hu => ⟨div_nonneg (by linarith [hu.1]) hvu.le,
            (div_le_one hvu).2 (by linarith [hu.2])⟩) (by simp) (div_self hvu.ne')).congr
          fun u _ => ?_
        have h4 : t n + (u - t n) / (t (n + 1) - t n) * (t (n + 1) - t n) = u := by
          rw [div_mul_cancel₀ _ hvu.ne']; ring
        rw [piece, h4]
  have h := key K le_rfl
  rw [tK, ← Finset.mul_sum] at h
  exact windingNo_of_isVar h

end wind

end MathlibExt.KhesinClosed
