/-
  Copyright (c) 2026 litlfred. All rights reserved.
  Audit: docs/audits/2026-12-18-muon-g2-six-step.md (follow-up F2)

  Two kinematic facts behind the "miracles" of the muon g − 2 measurement
  (Hertzog–Hoferichter, arXiv:2512.16980, §2.1), stated ring-first.

  * `precession_gamma_cancels` (miracle 2): with cyclotron frequency `ω_c = −k/γ` and spin
    frequency `ω_s = −h k − (1 − γ) k / γ` (here `k = qB/m`, `h = g/2`), the difference is
    `ω_s − ω_c = −(h − 1) k` for every `γ`. Division is cleared: `γ` is a unit with inverse `γi`.
    At `h = 1` (g = 2) the spin turns exactly with the momentum.
  * `magic_gamma` (miracle 3): the electric-field coefficient `a − 1/(γ² − 1)` vanishes iff
    `a (γ² − 1) = 1`, stated without division.
  * `spin_vector_equivariant`, `spin_vector_sign`: the spin vector `ψ ψᵀ` of a spinor `ψ` moves by
    `A (ψψᵀ) Aᵀ` (the symmetric square, the vector representation of `SL₂`), and `−A` moves it the
    same way. So the vector sees only the image of the lift; which of the two spin lifts carries
    the spinor is invisible to it. This is the sense in which `g = 2` says "the spinor is moved by
    a lift of the orbital flow": nothing in the kinematics fixes the anomaly `h − 1`.

  2×2 kernels are 4-tuples `(a, b, c, d)` for `[[a, b], [c, d]]`; nothing uses ℝ, a division,
  or `Matrix`.
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

namespace QOU.StandardModel.SpinLiftKinematics

variable {R : Type*} [CommRing R]

/-- **Miracle 2 (γ cancels).** `ω_s − ω_c = −(h − 1)·k` for every unit `γ`. -/
theorem precession_gamma_cancels (k h γ γi : R) (hγ : γ * γi = 1) :
    (-(h * k) - (1 - γ) * k * γi) - (-(k * γi)) = -((h - 1) * k) := by
  linear_combination k * hγ

/-- At `g = 2` (`h = 1`) the anomalous precession vanishes. -/
theorem precession_dirac (k γ γi : R) (hγ : γ * γi = 1) :
    (-((1 : R) * k) - (1 - γ) * k * γi) - (-(k * γi)) = 0 := by
  linear_combination k * hγ

/-- **Miracle 3 (magic γ), division-free.** With `u` a unit inverse of `γ² − 1`, the electric
coefficient `a − u` is zero iff `a (γ² − 1) = 1`. -/
theorem magic_gamma (a γ u : R) (hu : (γ ^ 2 - 1) * u = 1) :
    a - u = 0 ↔ a * (γ ^ 2 - 1) = 1 := by
  constructor
  · intro h
    have : a = u := sub_eq_zero.mp h
    rw [this, mul_comm]; exact hu
  · intro h
    have : a = u := by
      calc a = a * ((γ ^ 2 - 1) * u) := by rw [hu, mul_one]
        _ = (a * (γ ^ 2 - 1)) * u := by ring
        _ = u := by rw [h, one_mul]
    rw [this, sub_self]

/-- A 2×2 kernel as `(a, b, c, d)`. -/
abbrev K2 (R : Type*) := R × R × R × R

/-- Product of 2×2 kernels. -/
def mul2 (A B : K2 R) : K2 R :=
  (A.1 * B.1 + A.2.1 * B.2.2.1, A.1 * B.2.1 + A.2.1 * B.2.2.2,
   A.2.2.1 * B.1 + A.2.2.2 * B.2.2.1, A.2.2.1 * B.2.1 + A.2.2.2 * B.2.2.2)

/-- Transpose. -/
def tr2T (A : K2 R) : K2 R := (A.1, A.2.2.1, A.2.1, A.2.2.2)

/-- Negation. -/
def neg2 (A : K2 R) : K2 R := (-A.1, -A.2.1, -A.2.2.1, -A.2.2.2)

/-- A kernel applied to a spinor. -/
def act (A : K2 R) (ψ : R × R) : R × R := (A.1 * ψ.1 + A.2.1 * ψ.2, A.2.2.1 * ψ.1 + A.2.2.2 * ψ.2)

/-- The spin vector `ψ ψᵀ` (a symmetric 2×2 kernel: the vector representation of `SL₂`). -/
def spinVec (ψ : R × R) : K2 R := (ψ.1 * ψ.1, ψ.1 * ψ.2, ψ.2 * ψ.1, ψ.2 * ψ.2)

/-- **The spin vector moves by the image of the lift:** `(Aψ)(Aψ)ᵀ = A (ψψᵀ) Aᵀ`. -/
theorem spin_vector_equivariant (A : K2 R) (ψ : R × R) :
    spinVec (act A ψ) = mul2 (mul2 A (spinVec ψ)) (tr2T A) := by
  obtain ⟨a, b, c, d⟩ := A
  obtain ⟨x, y⟩ := ψ
  simp only [spinVec, act, mul2, tr2T, Prod.mk.injEq]
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- **Both spin lifts look the same to the vector:** `−A` moves the spin vector as `A` does. -/
theorem spin_vector_sign (A : K2 R) (ψ : R × R) :
    spinVec (act (neg2 A) ψ) = spinVec (act A ψ) := by
  obtain ⟨a, b, c, d⟩ := A
  obtain ⟨x, y⟩ := ψ
  simp only [spinVec, act, neg2, Prod.mk.injEq]
  refine ⟨by ring, by ring, by ring, by ring⟩

end QOU.StandardModel.SpinLiftKinematics
