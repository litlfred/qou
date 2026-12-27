import QOU.Transcendental.MathlibExt.KhesinClosed.SplitTwo

/-!
# Closed orbits for a general system of paths: `legLoop_memP`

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

/-- The curves of the orbit of `x`, closed by the path `c`. -/
def crvP (g : ℝ → M → M) (c : M → M → ℝ → M) (C : M → ℝ → M) (T : ℝ) (N : ℕ) :
    Fin (N + 1) ⊕ Fin 3 → M → ℝ → M :=
  Sum.elim (fun j x => C (g (j : ℕ) x))
    ![fun x => orb g T x, fun x => C (g T x), fun x => c (g T x) x]

variable {g : ℝ → M → M} {c : M → M → ℝ → M} {C C' : M → ℝ → M}

omit [MetricSpace M] [ChartedSpace H M] in
/-- A set that contains the curves contains the unit loops. -/
lemma legLoop_memP (hadd : ∀ s t x, g (s + t) x = g s (g t x)) {T : ℝ}
    (hT : 0 < T) {N : ℕ} (hN : (N : ℝ) < T) (y : M) {S : Set M}
    (hS : ∀ i, ∀ s ∈ Icc (0 : ℝ) 1, crvP g c C T N i y s ∈ S) {j : ℕ} (hj : j ≤ N) :
    ∀ s ∈ Icc (0 : ℝ) 1, legLoop g C (tm T N j) (g j y) s ∈ S := by
  have a0 := hS (Sum.inr 0)
  have a1 := hS (Sum.inr 1)
  have a2 : ∀ i ≤ N, ∀ s ∈ Icc (0 : ℝ) 1, C (g i y) s ∈ S :=
    fun i hi => hS (Sum.inl ⟨i, Nat.lt_succ_iff.2 hi⟩)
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
