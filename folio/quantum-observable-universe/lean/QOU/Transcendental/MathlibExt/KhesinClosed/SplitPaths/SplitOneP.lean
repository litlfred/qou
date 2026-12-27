import QOU.Transcendental.MathlibExt.KhesinClosed.SplitPaths.IsLoopErrLoop

/-!
# Closed orbits for a general system of paths: `split_oneP`

One step towards `split_paths`; see `SplitPaths.lean`.

Archimedean step: T1 the angle along a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]
variable {g : ℝ → M → M} {c : M → M → ℝ → M} {C C' : M → ℝ → M}
variable [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M] {μ : ThreeForm I M}
  (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
  (h0 : ∀ x, g 0 x = x) (hadd : ∀ s t x, g (s + t) x = g s (g t x))
  (hgs : ∀ p x, PiecewiseC1 I (orb g p x) 1) (hc : ∀ x y, IsPath I (c x y) x y)
include hI hμ h0 hadd hgs hc

/-- **The linking number of a loop with an orbit that is closed by a path.** -/
theorem split_oneP {m : M} (hC : ∀ x, IsPath I (C x) x m) {T : ℝ} (hT : 0 < T) {N : ℕ}
    (hN : (N : ℝ) < T) {a : ℝ → M} (ha : IsLoop I a) {y : M}
    (hay : ∀ i, Apart a (crvP g c C T N i y)) {n : ℤ} (hn : Link μ a (unitOrbit g c T y) n) :
    ∃ (m : Fin (N + 1) → ℤ) (e : ℤ),
      (∀ j : Fin (N + 1), Link μ a (legLoop g C (tm T N j) (g (j : ℕ) y)) (m j)) ∧
        Link μ a (errLoop c C (g T y) y) e ∧ n = ∑ j, m j + e := by
  have ap : ∀ {e : ℝ → M}, (∀ S : Set M, (∀ i, ∀ s ∈ Icc (0 : ℝ) 1, crvP g c C T N i y s ∈ S) →
      ∀ s ∈ Icc (0 : ℝ) 1, e s ∈ S) → Apart a e := fun h s hs =>
    h {x | a s ≠ x} fun i t ht => hay i s hs t ht
  choose m hm using fun j : Fin (N + 1) => exists_link hI hμ ha
    (isLoop_legLoop h0 hgs hC (tm T N j) (g (j : ℕ) y))
      (ap fun S hS => legLoop_memP hadd hT hN y hS (Nat.lt_succ_iff.1 j.2))
  obtain ⟨e, he⟩ := exists_link hI hμ ha (isLoop_errLoop hc hC (g T y) y)
    (ap fun S hS => errLoop_memP h0 y hS)
  refine ⟨m, e, hm, he, ?_⟩
  have t1 : ∀ j : Fin N, tm T N j = 1 := fun j => if_pos j.2
  have t2 : tm T N N = T - N := if_neg (lt_irrefl _)
  have h1 := split_link hI hμ h0 hadd hgs hc hC hT hN ha
    (isLoop_unitOrbit h0 hc hT (hgs T y)) (hay (Sum.inr 0))
      (fun j hj => hay (Sum.inl ⟨j, Nat.lt_succ_iff.2 hj⟩)) (hay (Sum.inr 1)) (hay (Sum.inr 2)) hn
      (l := fun j => m j.castSucc) (r := m (Fin.last N)) (fun j => by
        have := hm j.castSucc
        rwa [show ((j.castSucc : Fin (N + 1)) : ℕ) = j from rfl, t1] at this) (by
          have := hm (Fin.last N)
          rw [Fin.val_last, t2] at this; exact this) he
  rw [h1, Fin.sum_univ_castSucc]

end

end MathlibExt.KhesinClosed
