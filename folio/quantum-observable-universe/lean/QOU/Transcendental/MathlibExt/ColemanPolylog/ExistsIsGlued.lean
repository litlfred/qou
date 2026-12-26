/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.Defs
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormEqOneOfNear
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormOneSub
import QOU.Transcendental.MathlibExt.ColemanPolylog.Region

/-!
# Gluing the functions of the four regions

Archimedean step: T3 `exists_isGlued`

The regions are disjoint and cover everything.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

/-- There are functions with the prescribed values on the four regions and the value `0` at `1`. -/
theorem exists_isGlued (S : ℕ → K → K) (log : K → K) (L g : ℕ → K → K) :
    ∃ Li, IsGlued S log L g Li := by
  have h (n : ℕ) (z : K) : ∃ v : K, (z = 1 → v = 0) ∧ (‖z‖ < 1 → v = S n z) ∧
      (1 < ‖z‖ → v = inftyShape S log n z) ∧
      (z ≠ 1 → ‖1 - z‖ < 1 → (n = 0 → v = z / (1 - z)) ∧
        ∀ m, n = m + 1 → v = oneShape log m (g m) (z - 1)) ∧
      (‖z‖ = 1 → ‖1 - z‖ = 1 → v = L n z) := by
    by_cases h1 : z = 1
    · subst h1
      exact ⟨0, fun _ => rfl, fun h => absurd h (by simp), fun h => absurd h (by simp),
        fun h => absurd rfl h, fun _ h => absurd h (by simp)⟩
    rcases region z with h | h | ⟨h, h'⟩ | ⟨h, h'⟩
    · have h2 : ‖1 - z‖ = 1 := norm_one_sub h
      exact ⟨S n z, fun h => absurd h h1, fun _ => rfl, fun h' => absurd h' (by linarith),
        fun _ h' => absurd h' (by linarith), fun h' => absurd h' (by linarith)⟩
    · refine ⟨inftyShape S log n z, fun h => absurd h h1, fun h' => absurd h' (by linarith),
        fun _ => rfl, fun _ h' => ?_, fun h' => absurd h' (by linarith)⟩
      have := norm_eq_one_of_near (w := (1 : K)) (by rwa [norm_sub_rev]) (by simp) (z := z)
      linarith
    · cases n with
      | zero =>
        exact ⟨z / (1 - z), fun h => absurd h h1, fun _ => by linarith, fun _ => by linarith,
          fun _ _ => ⟨fun _ => rfl, fun _ h => by omega⟩, fun _ _ => by linarith⟩
      | succ m =>
        refine ⟨oneShape log m (g m) (z - 1), fun h => absurd h h1, fun _ => by linarith,
          fun _ => by linarith, fun _ _ => ⟨fun h => by omega, fun k hk => ?_⟩,
          fun _ _ => by linarith⟩
        obtain rfl : m = k := by omega
        rfl
    · exact ⟨L n z, fun h => absurd h h1, fun _ => by linarith, fun _ => by linarith,
        fun _ _ => by linarith, fun _ _ => rfl⟩
  choose Li hLi using h
  exact ⟨Li, fun n => (hLi n 1).1 rfl, fun n z => (hLi n z).2.1, fun n z => (hLi n z).2.2.1,
    fun z h h' => ((hLi 0 z).2.2.2.1 h h').1 rfl,
    fun n z h h' => ((hLi (n + 1) z).2.2.2.1 h h').2 n rfl, fun n z => (hLi n z).2.2.2.2⟩

end MathlibExt.ColemanPolylog
