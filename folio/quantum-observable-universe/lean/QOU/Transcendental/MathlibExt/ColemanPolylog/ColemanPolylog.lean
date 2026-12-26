/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ColemanCommon

/-!
# Coleman's theorem on `p`-adic polylogarithms

Archimedean step: T3 `coleman_polylog`

Existence and uniqueness are in `coleman_common`. The Frobenius combination is the same function
`G_n` for every branch.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

/-- **Coleman's theorem on `p`-adic polylogarithms**, over a complete ultrametric field over `ℚ_p`
as in `IsColemanField`. For every branch of the logarithm there is exactly one sequence `Li_n` with
the properties (1), (2) and (3) (the value at the excluded point `1` is set to `0`), and the
function `Li_n(z) - p^{-n} Li_n(z^p)` on `‖z - 1‖ > p^{-1/(p-1)}` does not depend on the branch.

The statement needs a field: `Li_0(z) = z / (1 - z)` has to be defined at every `z ≠ 1`, and the
residue discs are the classes of the relation `‖z - w‖ < 1` for a multiplicative norm. Neither makes
sense over a general commutative ring. -/
theorem coleman_polylog (hF : IsColemanField p K) :
    (∀ log : K → K, IsLogBranch log →
      ∃! Li : ℕ → K → K, IsColemanSystem p log Li ∧ ∀ n, Li n 1 = 0) ∧
    ∀ log log' : K → K, IsLogBranch log → IsLogBranch log' →
      ∀ Li Li' : ℕ → K → K, IsColemanSystem p log Li → IsColemanSystem p log' Li' →
        ∀ n z, (p : ℝ) ^ (-(1 / ((p : ℝ) - 1))) < ‖z - 1‖ →
          Li n z - 1 / (p : K) ^ n * Li n (z ^ p) =
            Li' n z - 1 / (p : K) ^ n * Li' n (z ^ p) := by
  obtain ⟨G, hG⟩ := coleman_common (K := K) hF
  have hρ : (0 : ℝ) < (p : ℝ) ^ (-(1 / ((p : ℝ) - 1))) :=
    Real.rpow_pos_of_pos (by exact_mod_cast hp.out.pos) _
  have key (log : K → K) (hl : IsLogBranch log) (Li : ℕ → K → K) (h : IsColemanSystem p log Li)
      (n : ℕ) (z : K) (hz : (p : ℝ) ^ (-(1 / ((p : ℝ) - 1))) < ‖z - 1‖) :
      Li n z - 1 / (p : K) ^ n * Li n (z ^ p) = G n (1 - z)⁻¹ := by
    obtain ⟨L, -, h2, h3⟩ := hG log hl
    have hz1 : z ≠ 1 := by
      rintro rfl; rw [sub_self, norm_zero] at hz; exact absurd hz (not_lt.2 hρ.le)
    rw [h2 Li h n z hz1, h2 Li h n (z ^ p) (h3 n z hz).1, (h3 n z hz).2]
  refine ⟨fun log hl => ?_, fun log log' hl hl' Li Li' h h' n z hz => by
    rw [key log hl Li h n z hz, key log' hl' Li' h' n z hz]⟩
  obtain ⟨L, h1, h2, -⟩ := hG log hl
  refine ⟨L, h1, fun Li' h' => ?_⟩
  funext n z
  by_cases hz : z = 1
  · rw [hz, h'.2 n, h1.2 n]
  · exact h2 Li' h'.1 n z hz

end MathlibExt.ColemanPolylog
