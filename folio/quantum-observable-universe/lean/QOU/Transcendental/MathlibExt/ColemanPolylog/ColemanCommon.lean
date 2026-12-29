/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ExistsFrob
import QOU.Transcendental.MathlibExt.ColemanPolylog.ExistsIsPolylogSeries
import QOU.Transcendental.MathlibExt.ColemanPolylog.ExistsSystem
import QOU.Transcendental.MathlibExt.ColemanPolylog.RadiusSpec
import QOU.Transcendental.MathlibExt.ColemanPolylog.SystemUnique

/-!
# Existence, uniqueness and a common Frobenius function

Archimedean step: T3 `coleman_common`

Take the `G_n` of `exists_frob`, which are built without a logarithm.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

/-- There are functions `G_n`, the same for all branches, such that for every branch the system
`Li_n` exists, is unique, and satisfies `Li_n(z) - p^{-n} Li_n(z^p) = G_n(1 / (1 - z))` for `‖z - 1‖
> p^{-1/(p-1)}`. -/
theorem coleman_common (hF : IsColemanField p K) :
    ∃ G : ℕ → K → K, ∀ log : K → K, IsLogBranch log →
      ∃ Li : ℕ → K → K, (IsColemanSystem p log Li ∧ ∀ n, Li n 1 = 0) ∧
        (∀ Li', IsColemanSystem p log Li' → ∀ n z, z ≠ 1 → Li' n z = Li n z) ∧
        ∀ n z, (p : ℝ) ^ (-(1 / ((p : ℝ) - 1))) < ‖z - 1‖ → z ^ p ≠ 1 ∧
          Li n z - 1 / (p : K) ^ n * Li n (z ^ p) = G n (1 - z)⁻¹ := by
  obtain ⟨R, hR, hRp, hRn⟩ := radius_spec p
  obtain ⟨S, hS₀⟩ := exists_isPolylogSeries p K
  obtain ⟨G, hG, hG0, hGz, hS, hd⟩ := exists_frob hS₀ hR hRp
  have hρ : (0 : ℝ) < (p : ℝ) ^ (-(1 / ((p : ℝ) - 1))) :=
    Real.rpow_pos_of_pos (by exact_mod_cast hp.out.pos) _
  refine ⟨G, fun log hl => ?_⟩
  have hx₀ : ∃ x₀ : K, x₀ ≠ 0 ∧ ‖x₀‖ < 1 ∧ ‖x₀⁻¹‖ < R := by
    obtain ⟨x, h1, h2⟩ := hF.dense R⁻¹ 1 (by positivity) (inv_lt_one_of_one_lt₀ hR)
    have hx : 0 < ‖x‖ := (by positivity : (0 : ℝ) < R⁻¹).trans h1
    exact ⟨x, norm_pos_iff.1 hx, h2, by rw [norm_inv]; exact inv_lt_of_inv_lt₀ (by linarith) h1⟩
  have hroot (z : K) (h1 : ‖(1 - z)⁻¹‖ < R) (h2 : z ≠ 1) : z ^ p ≠ 1 :=
    (log_frob hl hR hRp hG hG0 hGz hd z h1 h2).1
  obtain ⟨Li, h1, h2, h3⟩ := exists_system hS₀ hl hF.roots hR hRp hRn hx₀ hG hG0 hGz hS hd
  refine ⟨Li, ⟨h1, h2⟩, fun Li' h' n z hz =>
    system_unique hl hF.roots hF.dense hF.residue hR hRn hroot h' h1 n z hz, fun n z hz => ?_⟩
  have hz1 : z ≠ 1 := by
    rintro rfl; rw [sub_self, norm_zero] at hz; exact absurd hz (not_lt.2 hρ.le)
  have hzR : ‖(1 - z)⁻¹‖ < R := by
    rw [norm_inv, norm_sub_rev, hRn]
    exact (inv_lt_inv₀ (hρ.trans hz) hρ).2 hz
  exact ⟨hroot z hzR hz1, by rw [one_div]; exact h3 n z hzR hz1⟩

end MathlibExt.ColemanPolylog
