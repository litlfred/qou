/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Group.Basic

/-!
# Inversion of a triple intertwines the Hurwitz action with the mirror-and-swap

Audit: `docs/audits/2026-12-13-braid-mirror-vs-bring-reflection.md` (P4). On triples `(a, b, c)`
in any group, the Hurwitz moves are

* `s0 (a, b, c) = (a b a⁻¹, a, c)`, `s0Inv (a, b, c) = (b, b⁻¹ a b, c)`,
* `s1 (a, b, c) = (a, b c b⁻¹, b)`, `s1Inv (a, b, c) = (a, c, c⁻¹ b c)`

(the same moves as `QOU.BringsSurface.HurwitzDartWalkAndChevalleyWeilA5`). The map
`Φ (a, b, c) = (c⁻¹, b⁻¹, a⁻¹)` inverts and reverses the triple; on monodromy triples of a
dessin it gives the complex-conjugate dessin (Jones–Wolfart 2016 §§2–3). We prove

* `phi_s0 : Φ ∘ s0 = s1Inv ∘ Φ` and `phi_s1 : Φ ∘ s1 = s0Inv ∘ Φ` (and their inverse forms),
* `phi_involutive`, and `phi_prod`: the product of `Φ t` is the inverse of the product of `t`,
  so `Φ` preserves the condition `a b c = 1`.

So `Φ` intertwines a braid `β` with `σ₀ ↦ σ₁⁻¹, σ₁ ↦ σ₀⁻¹` applied to `β`: the braid mirror
followed by the swap `σ₀ ↔ σ₁` (which is conjugation by the half twist). Composing with the half
twist `Δ` removes the swap: `deltaPhi_s0`, `deltaPhi_s1` say that `Δ ∘ Φ` intertwines each
generator with its inverse, i.e. the braid mirror itself. On Bring's orbit the probe finds that
the mirror's permutation is exactly `conj (flipA · c₀) ∘ Δ ∘ Φ`. The probe shows that
this exact identity on triples does **not** pass to the mod-2 walk classes on Bring's surface:
the walk class is not equivariant under the reflection (scope (a), for that construction).

Tier A (no `QOU.*` imports). Any `Group`, sorry-free, no empirical input.
-/

namespace MathlibExt.HurwitzInversionMirror

variable {G : Type*} [Group G]

/-- Hurwitz move `σ₀`. -/
def s0 (t : G × G × G) : G × G × G := (t.1 * t.2.1 * t.1⁻¹, t.1, t.2.2)

/-- Hurwitz move `σ₀⁻¹`. -/
def s0Inv (t : G × G × G) : G × G × G := (t.2.1, t.2.1⁻¹ * t.1 * t.2.1, t.2.2)

/-- Hurwitz move `σ₁`. -/
def s1 (t : G × G × G) : G × G × G := (t.1, t.2.1 * t.2.2 * t.2.1⁻¹, t.2.1)

/-- Hurwitz move `σ₁⁻¹`. -/
def s1Inv (t : G × G × G) : G × G × G := (t.1, t.2.2, t.2.2⁻¹ * t.2.1 * t.2.2)

/-- Inversion and reversal of a triple. -/
def phi (t : G × G × G) : G × G × G := (t.2.2⁻¹, t.2.1⁻¹, t.1⁻¹)

/-- Product of a triple. -/
def prod3 (t : G × G × G) : G := t.1 * t.2.1 * t.2.2

theorem s0_s0Inv (t : G × G × G) : s0 (s0Inv t) = t := by
  obtain ⟨a, b, c⟩ := t
  simp [s0, s0Inv, mul_assoc]

theorem s1_s1Inv (t : G × G × G) : s1 (s1Inv t) = t := by
  obtain ⟨a, b, c⟩ := t
  simp [s1, s1Inv, mul_assoc]

theorem phi_s0 (t : G × G × G) : phi (s0 t) = s1Inv (phi t) := by
  obtain ⟨a, b, c⟩ := t
  simp [phi, s0, s1Inv, mul_assoc]

theorem phi_s1 (t : G × G × G) : phi (s1 t) = s0Inv (phi t) := by
  obtain ⟨a, b, c⟩ := t
  simp [phi, s1, s0Inv, mul_assoc]

theorem phi_s0Inv (t : G × G × G) : phi (s0Inv t) = s1 (phi t) := by
  obtain ⟨a, b, c⟩ := t
  simp [phi, s0Inv, s1, mul_assoc]

theorem phi_s1Inv (t : G × G × G) : phi (s1Inv t) = s0 (phi t) := by
  obtain ⟨a, b, c⟩ := t
  simp [phi, s1Inv, s0, mul_assoc]

theorem phi_involutive (t : G × G × G) : phi (phi t) = t := by
  obtain ⟨a, b, c⟩ := t
  simp [phi]

theorem phi_prod (t : G × G × G) : prod3 (phi t) = (prod3 t)⁻¹ := by
  obtain ⟨a, b, c⟩ := t
  simp [phi, prod3, mul_assoc]

theorem phi_prod_eq_one {t : G × G × G} (h : prod3 t = 1) : prod3 (phi t) = 1 := by
  rw [phi_prod, h, inv_one]

/-- The half twist `Δ = σ₀ σ₁ σ₀`, acting as `s0` first, then `s1`, then `s0`. -/
def delta (t : G × G × G) : G × G × G := s0 (s1 (s0 t))

/-- `Δ ∘ Φ` intertwines `σ₀` with `σ₀⁻¹`: the braid mirror. -/
theorem deltaPhi_s0 (t : G × G × G) : delta (phi (s0 t)) = s0Inv (delta (phi t)) := by
  obtain ⟨a, b, c⟩ := t
  simp [delta, phi, s0, s1, s0Inv, mul_assoc]

/-- `Δ ∘ Φ` intertwines `σ₁` with `σ₁⁻¹`: the braid mirror. -/
theorem deltaPhi_s1 (t : G × G × G) : delta (phi (s1 t)) = s1Inv (delta (phi t)) := by
  obtain ⟨a, b, c⟩ := t
  simp [delta, phi, s1, s1Inv, s0, mul_assoc]

end MathlibExt.HurwitzInversionMirror
