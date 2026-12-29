import MathlibExt.HolonomyBraiding.Relations
import MathlibExt.HolonomyBraiding.PeriodSums
import Mathlib.LinearAlgebra.Pi
import Mathlib.LinearAlgebra.Determinant

/-!
# The intertwining relation for `x₁`

The relation for the coefficients of the `R`-matrix which expresses that it intertwines the
automorphism of the Weyl algebra on `x₁`.

-- Ref: [mcphail-snyder-reshetikhin2025] C. McPhail-Snyder, N. Reshetikhin, *The holonomy
-- braiding for `U_ξ(sl₂)` in terms of geometric quantum dilogarithms*, arXiv:2509.02354v2,
-- Proposition 2.3 and §4.1.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.HolonomyBraiding

variable {R : Type*} [CommRing R] {N : ℕ} {ψ : AddChar (ZMod N) Rˣ}

/-- The relation for `x₁`. -/
theorem Coloring.rel_x₁ [NeZero N] (C : Coloring ψ) (ν : Rˣ) (n₁ n₂ p₁ p₂ : ZMod N) :
    (C.rmat ν (n₁ - 1) n₂ p₁ p₂ : R) * C.a₁ =
      C.rmat ν n₁ n₂ (p₁ + 1) p₂ * C.a₁' - (C.b₁' * ψ p₁ : Rˣ) * ((C.b₂' * ψ p₂)⁻¹ : Rˣ) *
        (C.m₁ * (C.rmat ν n₁ n₂ p₁ (p₂ + 1) * C.a₂' - C.rmat ν n₁ n₂ p₁ p₂ * (C.m₂⁻¹ : Rˣ)) -
          C.a₁' * (C.rmat ν n₁ n₂ (p₁ + 1) (p₂ + 1) * C.a₂' -
            C.rmat ν n₁ n₂ (p₁ + 1) p₂ * (C.m₂⁻¹ : Rˣ))) := by
  have h1 := C.rec₁ ν n₁ n₂ p₁ (p₂ + 1)
  have h2 := C.rec₁ ν n₁ n₂ (p₁ + 1) (p₂ + 1)
  have h3 := C.rec₂ ν n₁ n₂ p₁ p₂
  have h4 := C.rec₄ ν (n₁ - 1) n₂ p₁ p₂
  have hu : IsUnit ((C.wN : R) * (1 - C.zN * ψ (p₂ + 1 - n₁))) := by
    exact (Units.isUnit_units_mul (C.LN (p₂ + 1 - n₁)) _).1 (C.hN (p₂ + 1 - n₁) ▸ Units.isUnit _)
  refine hu.mul_left_injective ?_
  rw [add_sub_cancel_right] at h1 h2
  rw [sub_add_cancel, show p₂ - (n₁ - 1) = p₂ + 1 - n₁ by ring,
    show n₂ - (n₁ - 1) - 1 = n₂ - n₁ by ring] at h4
  rw [show p₂ + 1 - (p₁ + 1) = p₂ - p₁ by ring] at h2
  have h5 : (ψ (p₂ + 1) : R) = ψ p₂ * ψ 1 := by rw [AddChar.map_add_eq_mul, Units.val_mul]
  simp only [LogCrossing.wN, LogCrossing.zN, LogCrossing.wE, LogCrossing.zE, LogCrossing.wS,
    LogCrossing.zS, LogCrossing.wW, LogCrossing.zW, LogCrossing.a₁, LogCrossing.a₁',
    LogCrossing.a₂', psi_sub, h5, div_eq_mul_inv, mul_inv, Units.val_mul] at h1 h2 h3 h4 ⊢
  have e1 := C.k.mul_inv
  have e2 := C.gS.mul_inv
  have e3 := C.b₁'.mul_inv
  have e4 := (ψ p₁).mul_inv
  have e5 := C.m₂.mul_inv
  have e6 := C.m₁.mul_inv
  have e7 := C.gE.mul_inv
  have e8 := C.gN.mul_inv
  have e9 := C.gW.mul_inv
  have f1 := C.b₁.mul_inv
  have f2 := C.b₂'.mul_inv
  have f3 := (ψ p₂).mul_inv
  have f4 := (ψ n₁).mul_inv
  generalize (C.rmat ν n₁ n₂ p₁ p₂ : R) = r at *
  generalize (C.rmat ν n₁ n₂ (p₁ + 1) p₂ : R) = s at *
  generalize (C.rmat ν n₁ n₂ p₁ (p₂ + 1) : R) = r' at *
  generalize (C.rmat ν n₁ n₂ (p₁ + 1) (p₂ + 1) : R) = s' at *
  generalize (C.rmat ν (n₁ - 1) n₂ p₁ p₂ : R) = t at *
  have k1 :
    ((C.gS : R) * (C.gE⁻¹ : Rˣ)) * ((C.k : R) * (C.gN⁻¹ : Rˣ) * (1 - C.b₂' * (C.b₁⁻¹ : Rˣ) * (ψ
      p₂ * ψ 1 * ((ψ n₁)⁻¹ : Rˣ)))) + ((C.b₁' : R) * ψ p₁ * ((C.b₂'⁻¹ : Rˣ) * ((ψ p₂)⁻¹ : Rˣ))) *
      (((C.gS : R) * (C.gE⁻¹ : Rˣ)) * (((C.gE : R) * (C.gN⁻¹ : Rˣ)) * ((C.k : R) * ((C.gE⁻¹ : Rˣ)
      * (C.m₂⁻¹ : Rˣ)) * (1 - C.b₂' * C.m₂ * (C.b₁'⁻¹ : Rˣ) * (ψ p₂ * ((ψ p₁)⁻¹ : Rˣ)))) - ((C.k
      : R) * (C.gN⁻¹ : Rˣ) * (1 - C.b₂' * (C.b₁⁻¹ : Rˣ) * (ψ p₂ * ψ 1 * ((ψ n₁)⁻¹ : Rˣ)))) *
      ((C.m₂⁻¹ : Rˣ) : R))) = ((C.gS : R) * (C.gN⁻¹ : Rˣ) * ψ 1 * C.b₁' * ψ p₁ * (C.b₁⁻¹ : Rˣ) *
      ((ψ n₁)⁻¹ : Rˣ)) * ((C.k : R) * ((C.gE⁻¹ : Rˣ) * (C.m₂⁻¹ : Rˣ)) * (1 - C.b₂' * C.m₂ *
      (C.b₁'⁻¹ : Rˣ) * (ψ p₂ * ((ψ p₁)⁻¹ : Rˣ)))) := by
    clear h1 h2 h3 h4 h5 hu
    grind
  have k2 :
    ((C.gW : R) * (C.gN⁻¹ : Rˣ)) * ((ψ 1 : R) * (C.k * C.m₁ * (C.gW⁻¹ : Rˣ) * (1 - C.b₂ *
      ((C.b₁⁻¹ : Rˣ) * (C.m₁⁻¹ : Rˣ)) * (ψ n₂ * ((ψ n₁)⁻¹ : Rˣ))))) = ((C.gS : R) * (C.gN⁻¹ : Rˣ)
      * ψ 1 * C.b₁' * ψ p₁ * (C.b₁⁻¹ : Rˣ) * ((ψ n₁)⁻¹ : Rˣ)) * ((C.k : R) * C.m₁ * ((C.gS⁻¹ :
      Rˣ) * (C.m₂⁻¹ : Rˣ)) * (1 - C.b₂ * C.m₂ * ((C.b₁'⁻¹ : Rˣ) * (C.m₁⁻¹ : Rˣ)) * (ψ n₂ * ((ψ
      p₁)⁻¹ : Rˣ)))) - ((C.b₁' : R) * ψ p₁ * ((C.b₂'⁻¹ : Rˣ) * ((ψ p₂)⁻¹ : Rˣ))) * (C.m₁ *
      (((C.gE : R) * (C.gN⁻¹ : Rˣ)) * ((C.k : R) * ((C.gE⁻¹ : Rˣ) * (C.m₂⁻¹ : Rˣ)) * (1 - C.b₂' *
      C.m₂ * (C.b₁'⁻¹ : Rˣ) * (ψ p₂ * ψ 1 * ((ψ p₁)⁻¹ : Rˣ)))) - ((C.k : R) * (C.gN⁻¹ : Rˣ) * (1
      - C.b₂' * (C.b₁⁻¹ : Rˣ) * (ψ p₂ * ψ 1 * ((ψ n₁)⁻¹ : Rˣ)))) * ((C.m₂⁻¹ : Rˣ) : R))) := by
    clear h1 h2 h3 h4 h5 hu k1
    grind
  linear_combination
    -((C.gW : R) * (C.gN⁻¹ : Rˣ)) * h4 + r * k2 - s * k1 - ((C.gS : R) * (C.gN⁻¹ : Rˣ) * ψ 1 *
      C.b₁' * ψ p₁ * (C.b₁⁻¹ : Rˣ) * ((ψ n₁)⁻¹ : Rˣ)) * h3 + ((C.b₁' : R) * ψ p₁ * ((C.b₂'⁻¹ :
      Rˣ) * ((ψ p₂)⁻¹ : Rˣ))) * C.m₁ * ((C.gE : R) * (C.gN⁻¹ : Rˣ)) * h1 - ((C.b₁' : R) * ψ p₁ *
      ((C.b₂'⁻¹ : Rˣ) * ((ψ p₂)⁻¹ : Rˣ))) * ((C.gS : R) * (C.gE⁻¹ : Rˣ)) * ((C.gE : R) * (C.gN⁻¹
      : Rˣ)) * h2

end MathlibExt.HolonomyBraiding
