import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds

/-!
# `BorromeanVolume`, step 1 of 18: `borromeanDen_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanVolume` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 borromeanDen_pos
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- The Borromean denominator `D(N,l) = ∏_{j=l+1, j≠N}^{2l+1} (2 sin(πj/N))²`.
    No mirror bookkeeping needed: squaring absorbs the sign of `sin` past
    `j = N`. -/
noncomputable def borromeanDen (N l : ℕ) : ℝ :=
  ∏ j ∈ (Finset.Icc (l + 1) (2 * l + 1)).erase N,
    (2 * Real.sin (π * j / N)) ^ 2

/-- One surviving term of the Borromean Kashaev sum. -/
noncomputable def borromeanTerm (N l : ℕ) : ℝ :=
  kashaevProd N l ^ 3 / borromeanDen N l

/-- The Borromean Kashaev invariant at the `N`-th root of unity, as the
    positive sum over the surviving range `2l+1 ≥ N` (see file header for
    provenance and epistemic status). -/
noncomputable def borromeanKashaev (N : ℕ) : ℝ :=
  ∑ l ∈ Finset.Icc (N / 2) (N - 1), borromeanTerm N l

/-- Every denominator factor index is a non-multiple of `N` in `(0, 2N)`,
    so its sine is nonzero and the squared factor strictly positive. -/
theorem borromeanDen_pos {N l : ℕ} (hN : 1 ≤ N) (hl : l ≤ N - 1) :
    0 < borromeanDen N l := by
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast hN
  unfold borromeanDen
  apply Finset.prod_pos
  intro j hj
  obtain ⟨hjne, hjmem⟩ := Finset.mem_erase.mp hj
  obtain ⟨hj1, hj2⟩ := Finset.mem_Icc.mp hjmem
  have hj0 : 1 ≤ j := by omega
  have hjN : j ≤ 2 * N - 1 := by omega
  have hsin : Real.sin (π * j / N) ≠ 0 := by
    rcases lt_or_gt_of_ne (show j ≠ N from hjne) with hlt | hgt
    · -- 1 ≤ j < N: the angle is in (0, π), sine positive
      have hj' : (1:ℝ) ≤ (j:ℝ) := by exact_mod_cast hj0
      have hjN' : (j:ℝ) < (N:ℝ) := by exact_mod_cast hlt
      have : 0 < Real.sin (π * j / N) := by
        apply Real.sin_pos_of_pos_of_lt_pi
        · positivity
        · rw [div_lt_iff₀ hNpos]
          nlinarith
      exact this.ne'
    · -- N < j ≤ 2N−1: the angle is in (π, 2π), sine negative
      have hjN' : (N:ℝ) < (j:ℝ) := by exact_mod_cast hgt
      have hj2N : (j:ℝ) ≤ 2 * (N:ℝ) - 1 := by
        have h : ((j:ℕ):ℝ) ≤ ((2 * N - 1 : ℕ):ℝ) := by exact_mod_cast hjN
        push_cast [Nat.cast_sub (by omega : 1 ≤ 2 * N)] at h
        linarith
      have hkey : Real.sin (π * j / N)
          = -Real.sin (π * (j - N : ℝ) / N) := by
        rw [show π * (j:ℝ) / N = π * ((j:ℝ) - N) / N + π by
          field_simp
          ring]
        rw [Real.sin_add_pi]
      have hneg : 0 < Real.sin (π * ((j:ℝ) - N) / N) := by
        apply Real.sin_pos_of_pos_of_lt_pi
        · have : (0:ℝ) < (j:ℝ) - N := by linarith
          positivity
        · rw [div_lt_iff₀ hNpos]
          nlinarith
      rw [hkey]
      exact (neg_neg_of_pos hneg).ne
  have h2s : 2 * Real.sin (π * j / N) ≠ 0 := by
    intro h
    exact hsin (by linarith [h] : Real.sin (π * j / N) = 0)
  exact pow_two_pos_of_ne_zero h2s
end QOU.Knot.FigureEightVolume
