import QOU.Transcendental.MathlibExt.KhesinClosed.SplitOne.QloopMem

/-!
# The linking number of a loop with a closed orbit: `legLoop_mem`

One step towards `split_one`; see `SplitOne.lean`.

Archimedean step: T1 legLoop_mem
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

omit [MeasurableSpace M] in
/-- The unit loops lie on the curves. -/
lemma legLoop_mem {g : ℝ → M → M} (hadd : ∀ s t x, g (s + t) x = g s (g t x)) (A B z : R3) {T : ℝ}
    (hT : 0 < T) {N : ℕ} (hN : (N : ℝ) < T) (y : M) {j : ℕ} (hj : j ≤ N) : ∀ s ∈ Icc (0 : ℝ) 1,
      legLoop g (cone k ρ z) (tm T N j) (g j y) s ∈ trc g k ρ A B z T N y := by
  have a0 := mem_trc (g := g) (k := k) (ρ := ρ) (A := A) (B := B) (z := z) (T := T) (N := N)
    (Sum.inr 0) y
  have a1 := mem_trc (g := g) (k := k) (ρ := ρ) (A := A) (B := B) (z := z) (T := T) (N := N)
    (Sum.inr 1) y
  have a2 : ∀ i ≤ N, ∀ s ∈ Icc (0 : ℝ) 1, cone k ρ z (g i y) s ∈ trc g k ρ A B z T N y :=
    fun i hi => mem_trc (g := g) (k := k) (ρ := ρ) (A := A) (B := B) (z := z) (T := T) (N := N)
      (Sum.inl ⟨i, Nat.lt_succ_iff.2 hi⟩) y
  have hjr : (j : ℝ) ≤ N := Nat.cast_le.2 hj
  have h3 : 0 ≤ tm T N j ∧ tm T N j + j ≤ T := by
    unfold tm; split_ifs with h
    · have : ((j + 1 : ℕ) : ℝ) ≤ N := Nat.cast_le.2 h
      push_cast at this
      exact ⟨zero_le_one, by linarith⟩
    · exact ⟨by linarith, by linarith⟩
  refine jn_mem (fun s hs => ?_) (jn_mem ?_ (rev_mem (a2 j hj)))
  · have h1 : orb g (tm T N j) (g j y) s = orb g T y ((tm T N j * s + j) / T) := by
      simp only [orb]; rw [← hadd, mul_div_cancel₀ _ hT.ne']
    rw [h1]
    refine a0 _ ⟨div_nonneg (add_nonneg (mul_nonneg h3.1 hs.1) (Nat.cast_nonneg _)) hT.le,
      (div_le_one hT).2 ?_⟩
    have := mul_le_of_le_one_right h3.1 hs.2
    linarith [h3.2]
  · rw [← hadd]
    unfold tm; split_ifs with h
    · have e : (1 : ℝ) + j = (j + 1 : ℕ) := by push_cast; ring
      rw [e]; exact a2 _ h
    · have e : T - N + j = T := by
        rw [le_antisymm hj (not_lt.1 h)]; ring
      rw [e]; exact a1

end

end MathlibExt.KhesinClosed
