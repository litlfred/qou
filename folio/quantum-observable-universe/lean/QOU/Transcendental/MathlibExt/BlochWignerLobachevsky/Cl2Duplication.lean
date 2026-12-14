import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.DupTermOdd

/-!
# `BlochWignerLobachevsky`, step 9 of 16: `Cl_2_duplication`

Split from `QOU.Transcendental.MathlibExt.BlochWignerLobachevsky` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerLobachevsky.lean`.

Archimedean step: T1 Cl_2_duplication
-/

namespace BlochWignerLobachevsky
open _root_.ClausenFunctionMathlibFiller
open Complex

/-- **The Clausen duplication formula.**

    Cl₂(2θ) = 2·Cl₂(θ) − 2·Cl₂(π − θ)

Proved from the Fourier series by the parity split described above. This is
what `ClausenDuplication` was isolating; with it in hand the general
`BlochWigner_lob` can be checked against the corpus's own unit-circle knots
rather than only against numerics. -/
-- Ref: [zagier1986]
theorem Cl_2_duplication (θ : ℝ) :
    Cl_2 (2 * θ) = 2 * Cl_2 θ - 2 * Cl_2 (Real.pi - θ) := by
  have hsθ := summable_clausen θ
  have hsπ := summable_clausen (Real.pi - θ)
  -- collapse the two series into one, termwise
  have step1 : 2 * Cl_2 θ - 2 * Cl_2 (Real.pi - θ) = ∑' k, dupTerm θ k := by
    unfold Cl_2
    rw [← tsum_mul_left, ← tsum_mul_left,
      ← Summable.tsum_sub (hsθ.mul_left 2) (hsπ.mul_left 2)]
    refine tsum_congr fun k => ?_
    unfold dupTerm
    rw [sin_succ_mul_pi_sub k θ]
    ring
  -- split on parity: the even part is identically zero
  have hse : Summable (fun m => dupTerm θ (2 * m)) := by
    simp only [dupTerm_even]; exact summable_zero
  have hso : Summable (fun m => dupTerm θ (2 * m + 1)) := by
    simp only [dupTerm_odd]; exact summable_clausen (2 * θ)
  have hsplit := tsum_even_add_odd hse hso
  rw [step1, ← hsplit]
  simp only [dupTerm_even, dupTerm_odd, tsum_zero, zero_add]
  unfold Cl_2
  rfl

end BlochWignerLobachevsky
