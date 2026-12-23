/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.MetricSpace.IsometricSMul
import MathlibExt.CuspChains.Orbits

/-!
# Systems of disjoint horoballs

A group `Γ` acts on a metric space `Y` and on a set `S` of cusps. For a cusp `c` let `β c y` be the
signed distance from `y` to a horoball at `c`, negative inside. `Horo β` states what the smearing
argument uses: the functions are permuted by `Γ`, change by at most the distance of two points, can be
raised and lowered at unit speed, the horoballs are disjoint, and the part of `Y` outside all horoballs
is compact modulo `Γ`.

Archimedean step: T3 Horo.exists_le
-/

set_option autoImplicit false

namespace MathlibExt.CuspChains

/-- Signed distance functions to disjoint horoballs, cocompact outside the horoballs. -/
structure Horo (Γ : Type) {S Y : Type} [Group Γ] [MulAction Γ S] [MetricSpace Y] [MulAction Γ Y]
    (β : S → Y → ℝ) : Prop where
  inv : ∀ (γ : Γ) c y, β (γ • c) (γ • y) = β c y
  lip : ∀ c y y', β c y ≤ β c y' + dist y y'
  ray : ∀ c y (t : ℝ), ∃ y', dist y y' ≤ |t| ∧ β c y' = β c y + t
  disj : ∀ c c' y, β c y < 0 → β c' y < 0 → c = c'
  thick : ∃ A : Set Y, IsCompact A ∧ ∀ y, (∀ c, 0 ≤ β c y) → ∃ γ : Γ, γ • y ∈ A

variable {Γ S Y : Type} [Group Γ] [MulAction Γ S] [MetricSpace Y] [MulAction Γ Y] {β : S → Y → ℝ}

theorem Horo.exists_le (H : Horo Γ β) (y : Y) : ∃ r, ∀ c, -r ≤ β c y := by
  by_cases h : ∃ c, β c y < 0
  · obtain ⟨c, hc⟩ := h
    refine ⟨-β c y, fun c' => ?_⟩
    rw [neg_neg]
    by_cases h' : β c' y < 0
    · rw [H.disj c' c y h' hc]
    · exact hc.le.trans (not_lt.1 h')
  · exact ⟨0, fun c => by simpa using not_lt.1 fun hc => h ⟨c, hc⟩⟩

/-- A point on one horosphere lies in no horoball. -/
theorem Horo.nonneg_of_eq_zero (H : Horo Γ β) {c : S} {y : Y} (hy : β c y = 0) (c' : S) :
    0 ≤ β c' y := by
  by_contra hn
  have hn := not_le.1 hn
  obtain ⟨z, hz, hzc⟩ := H.ray c y (β c' y / 2)
  have h1 : β c z < 0 := by rw [hzc, hy]; linarith
  have h2 : β c' z < 0 := by
    have := H.lip c' z y
    rw [abs_of_neg (show β c' y / 2 < 0 by linarith)] at hz
    rw [dist_comm] at this
    linarith
  rw [H.disj c' c z h2 h1, hy] at hn
  exact lt_irrefl _ hn

end MathlibExt.CuspChains
