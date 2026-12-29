import QOU.Transcendental.MathlibExt.KhesinClosed.SplitOne.LegLoopMem

/-!
# The linking number of a loop with a closed orbit

The orbit of `y`, closed by a path through a middle point, is a loop (`isLoop_unitOrbit`). Its
linking number with a loop `a` that does not meet the curves of `y` is the sum of the linking
numbers with the unit loops, with the loop of the remaining time and with a quadrilateral
(`split_one`).

Archimedean step: T1 split_one angle along a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]
variable [MeasurableSpace M] {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}
  {μ : ThreeForm I M} (hk : SmoothChart I k) (hρ : Legs I ν k ρ)

include hk hρ in
/-- **The linking number of a loop with a closed orbit.** -/
theorem split_one [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    {g : ℝ → M → M} (h0 : ∀ x, g 0 x = x) (hadd : ∀ s t x, g (s + t) x = g s (g t x))
    (hgs : ∀ p x, PiecewiseC1 I (orb g p x) 1) (A B z : R3) {T : ℝ} (hT : 0 < T) {N : ℕ}
    (hN : (N : ℝ) < T) {a : ℝ → M} (ha : IsLoop I a) {y : M}
    (hay : ∀ s ∈ Icc (0 : ℝ) 1, a s ∉ trc g k ρ A B z T N y) {n : ℤ}
    (hn : Link μ a (unitOrbit g (midPath k ρ A B) T y) n) :
    ∃ (m : Fin (N + 1) → ℤ) (e : ℤ),
      (∀ j : Fin (N + 1), Link μ a (legLoop g (cone k ρ z) (tm T N j) (g (j : ℕ) y)) (m j)) ∧
        Link μ a (qloop k ρ A B z (g T y) y) e ∧ n = ∑ j, m j + e := by
  have hC := isPath_cone hk hρ z
  have hc := isPath_midPath hk hρ A B
  have ap : ∀ {c : ℝ → M}, (∀ s ∈ Icc (0 : ℝ) 1, c s ∈ trc g k ρ A B z T N y) → Apart a c :=
    fun h s hs t ht e => hay s hs (e ▸ h t ht)
  have lm := fun j => legLoop_mem (k := k) (ρ := ρ) hadd A B z hT hN y (j := j)
  have loops : ∀ p w, IsLoop I (legLoop g (cone k ρ z) p w) := fun p w =>
    ⟨piecewiseC1_jn (hgs _ _) (piecewiseC1_jn (hC _).2.2 (piecewiseC1_rev (hC _).2.2) (by
      rw [(hC _).2.1, rev, sub_zero, (hC _).2.1])) (by rw [jn_zero, (hC _).1, orb, mul_one]),
        legLoop_closed h0 (fun x => (hC x).1) _ _⟩
  choose m hm using fun j : Fin (N + 1) => exists_link hI hμ ha (loops (tm T N j) (g (j : ℕ) y))
    (ap (lm j (Nat.lt_succ_iff.1 j.2)))
  obtain ⟨e, he⟩ := exists_link hI hμ ha (isLoop_qloop hk A B z (g T y) y)
    (ap (qloop_mem hρ h0 A B z T N y))
  have ac : ∀ i, Apart a (crv g k ρ A B z T N i y) := fun i => ap (mem_trc i y)
  have aC : ∀ j ≤ N, Apart a (cone k ρ z (g j y)) := fun j hj =>
    ac (Sum.inl ⟨j, Nat.lt_succ_iff.2 hj⟩)
  have aC0 : Apart a (cone k ρ z y) := by
    have := aC 0 (Nat.zero_le _); rwa [Nat.cast_zero, h0] at this
  have hel : IsLoop I (errLoop (midPath k ρ A B) (cone k ρ z) (g T y) y) :=
    ⟨piecewiseC1_jn (hc _ _).2.2 (piecewiseC1_jn (hC _).2.2 (piecewiseC1_rev (hC _).2.2) (by
      rw [(hC _).2.1, rev, sub_zero, (hC _).2.1])) (by rw [jn_zero, (hC _).1, (hc _ _).2.1]),
        errLoop_closed (fun x y => (hc x y).1) (fun x => (hC x).1) _ _⟩
  obtain ⟨e', he'⟩ := exists_link hI hμ ha hel (fun s hs => jn_mem (A := {x | a s ≠ x})
    (fun t ht => ac (Sum.inr 2) s hs t ht) (jn_mem (fun t ht => aC0 s hs t ht)
      (rev_mem fun t ht => ac (Sum.inr 1) s hs t ht)))
  have hee : e' = e := link_err hk hρ hI hμ ha (ac (Sum.inr 2)) aC0 (ac (Sum.inr 1)) he' he
  refine ⟨m, e, hm, he, ?_⟩
  have t1 : ∀ j : Fin N, tm T N j = 1 := fun j => if_pos j.2
  have t2 : tm T N N = T - N := if_neg (lt_irrefl _)
  have h1 := split_link hI hμ h0 hadd hgs hc hC hT hN ha
    (isLoop_unitOrbit h0 hc hT (hgs T y)) (ac (Sum.inr 0)) aC (ac (Sum.inr 1)) (ac (Sum.inr 2)) hn
      (l := fun j => m j.castSucc) (r := m (Fin.last N)) (fun j => by
        have := hm j.castSucc
        rwa [show ((j.castSucc : Fin (N + 1)) : ℕ) = j from rfl, t1] at this) (by
          have := hm (Fin.last N)
          rw [Fin.val_last, t2] at this; exact this) he'
  rw [h1, Fin.sum_univ_castSucc, hee]

end

end MathlibExt.KhesinClosed
