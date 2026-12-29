/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ExistsStart
import QOU.Transcendental.MathlibExt.ColemanPolylog.ExistsStep
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasDerivAtU
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsPolylogSeriesIndexZero
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormOneSub

/-!
# The functions `Li_n^{(p)}`

Archimedean step: T3 `exists_frob`

Start with `exists_start` and repeat `exists_step`. No logarithm enters, which is why `Li_n^{(p)}`
does not depend on the branch.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

/-- There are functions `G_n`, rigid in `u = 1 / (1 - z)` on the disc of radius `p^{1/(p-1)}` and
zero at `u = 0`, with `G_0 = z / (1 - z) - z^p / (1 - z^p)`, `G_n = S_n(z) - p^{-n} S_n(z^p)` for
`‖z‖ < 1`, and `z dG_{n+1}/dz = G_n`. -/
theorem exists_frob {S : ℕ → K → K} (hS₀ : IsPolylogSeries S) {R : ℝ} (hR : 1 < R)
    (hRp : R ^ (p - 1) = p) :
    ∃ G : ℕ → K → K, (∀ n, Rig R (G n)) ∧ (∀ n, G n 0 = 0) ∧
      (∀ z, ‖(1 - z)⁻¹‖ < R → z ≠ 1 → G 0 (1 - z)⁻¹ = z / (1 - z) - z ^ p / (1 - z ^ p)) ∧
      (∀ n z, ‖z‖ < 1 →
        G n (1 - z)⁻¹ = S n z - ((p : K) ^ n)⁻¹ * S n (z ^ p)) ∧
      ∀ n z, ‖(1 - z)⁻¹‖ < R → z ≠ 0 → z ≠ 1 →
        HasDerivAt (fun z => G (n + 1) (1 - z)⁻¹) (G n (1 - z)⁻¹ / z) z := by
  obtain ⟨G0, h1, h2, h3⟩ := exists_start (K := K) hR hRp
  have h4 (z : K) (hz : ‖z‖ < 1) :
      G0 (1 - z)⁻¹ = S 0 z - ((p : K) ^ 0)⁻¹ * S 0 (z ^ p) := by
    have hz' : ‖z ^ p‖ < 1 := by
      rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg z) hz hp.out.ne_zero
    rw [h3 z (by rw [norm_inv, norm_one_sub hz, inv_one]; exact hR)
      (by rintro rfl; simp at hz), hS₀.index_zero hz, hS₀.index_zero hz']
    simp [div_eq_mul_inv]
  obtain ⟨G, hG0, hP, hQ⟩ := exists_seq_of_step
    (P := fun n (G : K → K) => Rig R G ∧ G 0 = 0 ∧ ∀ z, ‖z‖ < 1 →
      G (1 - z)⁻¹ = S n z - ((p : K) ^ n)⁻¹ * S n (z ^ p))
    (Q := fun n G G' => ∀ u, ‖u‖ < R → u ≠ 0 → u ≠ 1 → HasDerivAt G' (G u / (u * (u - 1))) u)
    (a := G0) ⟨h1, h2, h4⟩ (fun n G h => exists_step hS₀ hR n h.1 h.2.1 h.2.2)
  refine ⟨G, fun n => (hP n).1, fun n => (hP n).2.1, by rw [hG0]; exact h3, fun n => (hP n).2.2,
    fun n z hz h0 hz1 => ?_⟩
  have h5 : 1 - z ≠ 0 := sub_ne_zero.2 (Ne.symm hz1)
  have h6 : (1 - z)⁻¹ - 1 = z * (1 - z)⁻¹ := by field_simp; ring
  have h7 : (1 - z)⁻¹ ≠ 1 := by
    rw [← sub_ne_zero, h6]; exact mul_ne_zero h0 (inv_ne_zero h5)
  have h8 := HasDerivAt.comp (h₂ := G (n + 1)) (h := fun z : K => (1 - z)⁻¹) z
    (hQ n _ hz (inv_ne_zero h5) h7) (hasDerivAt_u hz1)
  have e : G n (1 - z)⁻¹ / z =
      G n (1 - z)⁻¹ / ((1 - z)⁻¹ * ((1 - z)⁻¹ - 1)) * ((1 - z) ^ 2)⁻¹ := by
    rw [h6]; field_simp
  rw [e]; exact h8

end MathlibExt.ColemanPolylog
