import QOU.Transcendental.MathlibExt.HalfPlaneGrowth
import QOU.Transcendental.MathlibExt.PerronSum

/-!
# Zero-free half-planes bound summatory functions

Step of `QOU.Transcendental.MathlibExt.SummatoryContinuation`; bean qou-pddf.

Archimedean step: T2 isBigO_of_ne_zero
-/

set_option autoImplicit false

namespace SummatoryContinuation

open Filter Topology Asymptotics Set Complex MeasureTheory

/-- **Zero-free half-planes bound summatory functions.** Let `Z` be holomorphic without zeros
on `Re s > r ≥ 0`, of polynomial growth and close to `1` far to the right, and let `P` be bounded
holomorphic there. If the Dirichlet series of `g` equals `P/Z` on one line of absolute
convergence, then `∑_{k ≤ n} g(k) = O(n^σ)` for every `σ > r`. -/
theorem isBigO_of_ne_zero {g : ℕ → ℂ} {Z P : ℂ → ℂ} {r c σ₁ B : ℝ} (hr : 0 ≤ r) (hrc : r < c)
    (hg : LSeriesSummable g c)
    (hZ : DifferentiableOn ℂ Z {s | r < s.re}) (h0 : ∀ s : ℂ, r < s.re → Z s ≠ 0)
    (hpoly : ∀ σ, r < σ → ∃ C A : ℝ, ∀ s : ℂ, σ ≤ s.re → ‖Z s‖ ≤ C * (1 + |s.im|) ^ A)
    (h1 : ∀ s : ℂ, σ₁ < s.re → ‖Z s - 1‖ ≤ 1 / 2)
    (hP : DifferentiableOn ℂ P {s | r < s.re}) (hPB : ∀ s : ℂ, r < s.re → ‖P s‖ ≤ B)
    (hZg : ∀ s : ℂ, s.re = c → Z s * LSeries g s = P s) {σ : ℝ} (hσ : r < σ) :
    (fun n : ℕ => ∑ k ∈ Finset.Icc 1 n, g k) =O[atTop] fun n : ℕ => (n : ℝ) ^ σ := by
  refine PerronSum.isBigO_sum (F := fun s => P s * (Z s)⁻¹) hr hrc hg (hP.mul (hZ.inv h0))
    (fun s hs => ?_) (fun a ε ha hε => ?_) hσ
  · have := h0 s (hs ▸ hrc)
    change P s * (Z s)⁻¹ = _
    rw [← hZg s hs]; field_simp
  · obtain ⟨C, hC⟩ := HalfPlaneGrowth.norm_le_and_inv_le hZ h0 hpoly h1 ha hε
    refine ⟨B * C, fun s hs => ?_⟩
    have hB : 0 ≤ B := (norm_nonneg _).trans (hPB s (ha.trans_le hs))
    rw [norm_mul, mul_assoc]
    exact mul_le_mul (hPB s (ha.trans_le hs)) (hC s hs).2 (norm_nonneg _) hB

end SummatoryContinuation
