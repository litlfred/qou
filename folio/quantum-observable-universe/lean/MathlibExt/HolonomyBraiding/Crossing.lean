import Mathlib.Algebra.Group.AddChar
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

/-!
# Log-coloured crossings and the `R`-matrix

`ω` is given by a character `ψ : ℤ/N → Rˣ`, with `ω ^ n = ψ n`; the base ring `R` is any commutative
ring. A crossing is given by the exponentials `ω ^ x` of its log-parameters `x`, and `IsDilog` is
the recurrence of the cyclic quantum dilogarithm. The normalisation of the dilogarithm is not used,
so the results hold for every solution of the recurrence.

-- Ref: [mcphail-snyder-reshetikhin2025] C. McPhail-Snyder, N. Reshetikhin, *The holonomy
-- braiding for `U_ξ(sl₂)` in terms of geometric quantum dilogarithms*, arXiv:2509.02354v2,
-- §4.1, §4.2, Definition 4.4.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.HolonomyBraiding

variable {R : Type*} [CommRing R] {N : ℕ}

/-- A cyclic quantum dilogarithm with the parameters `z = ω ^ ζ⁰`, `w = ω ^ ζ¹`: a function on
`ℤ/N` with `Λ(n - 1) = Λ(n) ω ^ ζ¹ (1 - ω ^ (ζ⁰ + n))`. -/
def IsDilog (ψ : AddChar (ZMod N) Rˣ) (z w : Rˣ) (L : ZMod N → Rˣ) : Prop :=
  ∀ n, (L (n - 1) : R) = L n * (w * (1 - z * ψ n))

/-- The exponentials `ω ^ x` of the log-parameters `x` of a crossing. -/
structure LogCrossing (R : Type*) [CommRing R] where
  (b₁ b₂ b₁' b₂' m₁ m₂ gN gW gS gE k : Rˣ)

namespace LogCrossing
variable (C : LogCrossing R)
/-- `ω ^ α₁`. -/
def a₁ : Rˣ := C.gW / C.gN
/-- `ω ^ α₂`. -/
def a₂ : Rˣ := C.gS / C.gW
/-- `ω ^ α₁'`. -/
def a₁' : Rˣ := C.gS / C.gE
/-- `ω ^ α₂'`. -/
def a₂' : Rˣ := C.gE / C.gN
/-- `ω ^ ζ_N⁰` at a positive crossing. -/
def zN : Rˣ := C.b₂' / C.b₁
/-- `ω ^ ζ_N¹` at a positive crossing. -/
def wN : Rˣ := C.k / C.gN
/-- `ω ^ ζ_W⁰` at a positive crossing. -/
def zW : Rˣ := C.b₂ / (C.b₁ * C.m₁)
/-- `ω ^ ζ_W¹` at a positive crossing. -/
def wW : Rˣ := C.k * C.m₁ / C.gW
/-- `ω ^ ζ_S⁰` at a positive crossing. -/
def zS : Rˣ := C.b₂ * C.m₂ / (C.b₁' * C.m₁)
/-- `ω ^ ζ_S¹` at a positive crossing. -/
def wS : Rˣ := C.k * C.m₁ / (C.gS * C.m₂)
/-- `ω ^ ζ_E⁰` at a positive crossing. -/
def zE : Rˣ := C.b₂' * C.m₂ / C.b₁'
/-- `ω ^ ζ_E¹` at a positive crossing. -/
def wE : Rˣ := C.k / (C.gE * C.m₂)
end LogCrossing

/-- A positive log-coloured crossing, with the four cyclic quantum dilogarithms. -/
structure Coloring (ψ : AddChar (ZMod N) Rˣ) extends LogCrossing R where
  (LN LW LS LE : ZMod N → Rˣ)
  hN : IsDilog ψ toLogCrossing.zN toLogCrossing.wN LN
  hW : IsDilog ψ toLogCrossing.zW toLogCrossing.wW LW
  hS : IsDilog ψ toLogCrossing.zS toLogCrossing.wS LS
  hE : IsDilog ψ toLogCrossing.zE toLogCrossing.wE LE

variable {ψ : AddChar (ZMod N) Rˣ} (C : Coloring ψ) (ν : Rˣ)

/-- The coefficients of the `R`-matrix. -/
def Coloring.rmat (n₁ n₂ p₁ p₂ : ZMod N) : Rˣ :=
  ν⁻¹ * ((C.zW * C.wW) ^ (N - 1))⁻¹ * ψ (n₂ - n₁) *
    (C.LN (p₂ - n₁) * C.LS (n₂ - p₁) / (C.LW (n₂ - n₁ - 1) * C.LE (p₂ - p₁)))

theorem psi_one (n : ZMod N) : ((ψ (n - 1) : Rˣ) : R) * ψ 1 = ψ n := by
  rw [← Units.val_mul, ← AddChar.map_add_eq_mul, sub_add_cancel]

theorem unit_rel (a b : Rˣ) (c : R) (h : (a : R) = b * c) : ((b⁻¹ : Rˣ) : R) = (a⁻¹ : Rˣ) * c := by
  rw [Units.eq_inv_mul_iff_mul_eq, h, mul_right_comm, Units.mul_inv, one_mul]

/-- The recurrence in `p₂`, without denominators. -/
theorem Coloring.rec₁ (n₁ n₂ p₁ p₂ : ZMod N) :
    (C.rmat ν n₁ n₂ p₁ p₂ : R) * (C.wN * (1 - C.zN * ψ (p₂ - n₁))) =
      C.rmat ν n₁ n₂ p₁ (p₂ - 1) * (C.wE * (1 - C.zE * ψ (p₂ - p₁))) := by
  have h1 := C.hN (p₂ - n₁)
  have h2 := unit_rel _ _ _ (C.hE (p₂ - p₁))
  rw [show p₂ - n₁ - 1 = p₂ - 1 - n₁ by ring] at h1
  rw [show p₂ - p₁ - 1 = p₂ - 1 - p₁ by ring] at h2
  simp only [Coloring.rmat, div_eq_mul_inv, mul_inv, Units.val_mul]
  rw [h1, h2]; ring

/-- The recurrence in `p₁`, without denominators. -/
theorem Coloring.rec₂ (n₁ n₂ p₁ p₂ : ZMod N) :
    (C.rmat ν n₁ n₂ (p₁ + 1) p₂ : R) * (C.wE * (1 - C.zE * ψ (p₂ - p₁))) =
      C.rmat ν n₁ n₂ p₁ p₂ * (C.wS * (1 - C.zS * ψ (n₂ - p₁))) := by
  have h1 := C.hS (n₂ - p₁)
  have h2 := unit_rel _ _ _ (C.hE (p₂ - p₁))
  rw [sub_sub] at h1 h2
  simp only [Coloring.rmat, div_eq_mul_inv, mul_inv, Units.val_mul]
  rw [h1, h2]; ring

/-- The recurrence in `n₁`, without denominators. -/
theorem Coloring.rec₄ (n₁ n₂ p₁ p₂ : ZMod N) :
    (C.rmat ν (n₁ + 1) n₂ p₁ p₂ : R) * (ψ 1 * (C.wW * (1 - C.zW * ψ (n₂ - n₁ - 1)))) =
      C.rmat ν n₁ n₂ p₁ p₂ * (C.wN * (1 - C.zN * ψ (p₂ - n₁))) := by
  have h1 := C.hN (p₂ - n₁)
  have h2 := unit_rel _ _ _ (C.hW (n₂ - n₁ - 1))
  have h3 := psi_one (ψ := ψ) (n₂ - n₁)
  rw [sub_sub] at h1
  rw [show n₂ - n₁ - 1 - 1 = n₂ - (n₁ + 1) - 1 by ring] at h2
  have h4 : n₂ - n₁ - 1 = n₂ - (n₁ + 1) := by ring
  rw [h4] at h3 h2 ⊢
  simp only [Coloring.rmat, div_eq_mul_inv, mul_inv, Units.val_mul]
  rw [h4, h1, h2, ← h3]
  ring

/-- The recurrence in `n₂`, without denominators. -/
theorem Coloring.rec₃ (n₁ n₂ p₁ p₂ : ZMod N) :
    (C.rmat ν n₁ n₂ p₁ p₂ : R) * (C.wS * (1 - C.zS * ψ (n₂ - p₁))) =
      C.rmat ν n₁ (n₂ - 1) p₁ p₂ * (ψ 1 * (C.wW * (1 - C.zW * ψ (n₂ - n₁ - 1)))) := by
  have h1 := C.hS (n₂ - p₁)
  have h2 := unit_rel _ _ _ (C.hW (n₂ - n₁ - 1))
  have h3 := psi_one (ψ := ψ) (n₂ - n₁)
  have h4 : n₂ - n₁ - 1 = n₂ - 1 - n₁ := by ring
  rw [show n₂ - p₁ - 1 = n₂ - 1 - p₁ by ring] at h1
  rw [h4] at h3 h2 ⊢
  simp only [Coloring.rmat, div_eq_mul_inv, mul_inv, Units.val_mul]
  rw [h4, h1, h2, ← h3]
  ring

end MathlibExt.HolonomyBraiding
