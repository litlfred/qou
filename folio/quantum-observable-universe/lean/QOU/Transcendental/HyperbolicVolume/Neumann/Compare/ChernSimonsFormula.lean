import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SurgeryValue
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.ParityOfBranches

/-!
# The Chern–Simons part of Neumann's Theorem 1

Neumann takes the Chern–Simons part from Yoshida's theorem, that `Vol + i CS + (π/2) Σ λⱼ` is an analytic function of the deformation, and
from Dupont's description of the invariant by the Bloch group. Here there is no analytic continuation: the invariant of each surgery is
computed from its own triangulation. The constant is computed from one surgery, and it is the same for each other one, because the terms that
come from the branches of the logarithms differ by an even number. So the formula holds for all the surgeries, with no path between
them, and with no condition that one of them is complete.

-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for hyperbolic 3-manifolds*, Theorem 1.

Archimedean step: T3 chernSimons_formula
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing
open QOU.Archimedean.HyperbolicManifoldVolume

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {ι : Type*} [Fintype ι]

/-- **The Chern–Simons invariant of every surgery**, with one constant. -/
theorem chernSimons_formula (B : Cusps h ι) {c' c'' : Fin n → ℂ} (hc : IsSolution h B.l B.m c' c'') : ∃ a : ℝ,
    (∀ M : Surgery B, ∀ x, IsChernSimons M.Γ x → ∃ k : ℤ,
      x = a - Real.pi / 2 * ∑ j, (M.lam j).im - (simplicialSum c' c'' M.tiling.shape).re + k * Real.pi ^ 2) ∧
    ((∃ q' q'' : Fin n → ℚ, ∀ i, c' i = q' i ∧ c'' i = q'' i) → ∃ r : ℚ, a = r * Real.pi ^ 2) := by
  obtain ⟨C, hC⟩ := exists_sum_rogQuad h
  by_cases H : ∃ (M : Surgery B) (x : ℝ), IsChernSimons M.Γ x
  · obtain ⟨M₀, x₀, hx₀⟩ := H
    obtain ⟨E₀, N₀, p1, p2, p3, -⟩ := M₀.exists_value hC hc hx₀
    refine ⟨(n * (Real.pi ^ 2 / 6) + C * (Real.pi ^ 2 / 3) + Real.pi ^ 2 / 2 * (∑ i, (N₀ (i, 1) * c' i + N₀ (i, 0) * c'' i) + E₀.L.total N₀) : ℂ).re,
      fun M x hx => ?_, fun ⟨q', q'', hq⟩ => ?_⟩
    · obtain ⟨E, N, h1, h2, h3, j, hj⟩ := M.exists_value hC hc hx
      obtain ⟨r, hr⟩ := E.exists_even E₀ B.basis M.mem.2 M₀.mem.2 hc h1 h2 h3 p1 p2 p3
      refine ⟨j + r, ?_⟩
      have e : (n * (Real.pi ^ 2 / 6) + C * (Real.pi ^ 2 / 3) + Real.pi ^ 2 / 2 * (∑ i, (N (i, 1) * c' i + N (i, 0) * c'' i) + E.L.total N) : ℂ) =
          (n * (Real.pi ^ 2 / 6) + C * (Real.pi ^ 2 / 3) + Real.pi ^ 2 / 2 * (∑ i, (N₀ (i, 1) * c' i + N₀ (i, 0) * c'' i) + E₀.L.total N₀) : ℂ) +
            ((r * Real.pi ^ 2 : ℝ) : ℂ) := by
        push_cast
        linear_combination (Real.pi : ℂ) ^ 2 / 2 * hr
      rw [e, add_re, ofReal_re] at hj
      rw [hj]
      push_cast
      ring
    · refine ⟨n / 6 + C / 3 + 1 / 2 * (∑ i, (N₀ (i, 1) * q' i + N₀ (i, 0) * q'' i) + E₀.L.total N₀), ?_⟩
      rw [← ofReal_re (_ * _)]
      congr 1
      push_cast
      simp only [(hq _).1, (hq _).2]
      ring
  · exact ⟨0, fun M x hx => (H ⟨M, x, hx⟩).elim, fun _ => ⟨0, by simp⟩⟩

end QOU.HyperbolicVolume.Neumann
