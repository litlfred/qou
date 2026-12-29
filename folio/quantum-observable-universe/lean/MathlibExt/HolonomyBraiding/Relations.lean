import MathlibExt.HolonomyBraiding.Crossing

/-!
# The intertwining relations for the `R`-matrix

The relations for the coefficients of the `R`-matrix which express that it intertwines the
automorphism of the Weyl algebra on `y₁⁻¹` and `y₂`, and its inverse on the same elements.

-- Ref: [mcphail-snyder-reshetikhin2025] C. McPhail-Snyder, N. Reshetikhin, *The holonomy
-- braiding for `U_ξ(sl₂)` in terms of geometric quantum dilogarithms*, arXiv:2509.02354v2,
-- §4.1.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.HolonomyBraiding

variable {R : Type*} [CommRing R] {N : ℕ} {ψ : AddChar (ZMod N) Rˣ} (C : Coloring ψ) (ν : Rˣ)

theorem psi_sub (a b : ZMod N) : ((ψ (a - b) : Rˣ) : R) = ψ a * ((ψ b)⁻¹ : Rˣ) := by
  rw [AddChar.map_sub_eq_div, div_eq_mul_inv, Units.val_mul]

/-- The relation for `y₁⁻¹`. -/
theorem Coloring.rel_y₁ (n₁ n₂ p₁ p₂ : ZMod N) :
    (C.rmat ν n₁ n₂ p₁ p₂ : R) * ((C.b₁ * ψ n₁)⁻¹ : Rˣ) =
      C.rmat ν n₁ n₂ p₁ p₂ * ((C.b₂' * ψ p₂)⁻¹ : Rˣ) +
      C.rmat ν n₁ n₂ p₁ (p₂ - 1) * ((C.a₂'⁻¹ : Rˣ) *
        (((C.b₁' * ψ p₁)⁻¹ : Rˣ) - (C.m₂⁻¹ : Rˣ) * ((C.b₂' * ψ p₂)⁻¹ : Rˣ))) := by
  have h := C.rec₁ ν n₁ n₂ p₁ p₂
  simp only [LogCrossing.wN, LogCrossing.zN, LogCrossing.wE, LogCrossing.zE, LogCrossing.a₂',
    psi_sub, div_eq_mul_inv, mul_inv, inv_inv, Units.val_mul] at h ⊢
  have e1 := C.k.mul_inv
  have e2 := C.gN.mul_inv
  have e3 := C.b₂'.mul_inv
  have e4 := (ψ p₂).mul_inv
  have e5 := C.m₂.mul_inv
  generalize (C.rmat ν n₁ n₂ p₁ p₂ : R) = r at *
  generalize (C.rmat ν n₁ n₂ p₁ (p₂ - 1) : R) = r' at *
  grind

/-- The relation for `y₂`. -/
theorem Coloring.rel_y₂ (n₁ n₂ p₁ p₂ : ZMod N) :
    (C.rmat ν n₁ n₂ p₁ p₂ : R) * (C.b₂ * ψ n₂ : Rˣ) =
      C.rmat ν n₁ n₂ p₁ p₂ * ((C.m₁ / C.m₂ : Rˣ) * (C.b₁' * ψ p₁ : Rˣ)) +
      C.rmat ν n₁ n₂ (p₁ + 1) p₂ * (C.a₁' *
        ((C.b₂' * ψ p₂ : Rˣ) - (C.m₂⁻¹ : Rˣ) * (C.b₁' * ψ p₁ : Rˣ))) := by
  have h := C.rec₂ ν n₁ n₂ p₁ p₂
  simp only [LogCrossing.wS, LogCrossing.zS, LogCrossing.wE, LogCrossing.zE, LogCrossing.a₁',
    psi_sub, div_eq_mul_inv, mul_inv, Units.val_mul] at h ⊢
  have e1 := C.k.mul_inv
  have e2 := C.gS.mul_inv
  have e3 := C.b₁'.mul_inv
  have e4 := (ψ p₁).mul_inv
  have e5 := C.m₂.mul_inv
  have e6 := C.m₁.mul_inv
  have e7 := C.gE.mul_inv
  generalize (C.rmat ν n₁ n₂ p₁ p₂ : R) = r at *
  generalize (C.rmat ν n₁ n₂ (p₁ + 1) p₂ : R) = r' at *
  grind

/-- The relation for the preimage of `y₁⁻¹`. -/
theorem Coloring.rel_y₁' (n₁ n₂ p₁ p₂ : ZMod N) :
    (C.rmat ν n₁ n₂ p₁ p₂ : R) * ((C.b₁' * ψ p₁)⁻¹ : Rˣ) =
      C.rmat ν n₁ n₂ p₁ p₂ * ((C.m₁ / C.m₂ : Rˣ) * ((C.b₂ * ψ n₂)⁻¹ : Rˣ)) +
      C.rmat ν n₁ (n₂ - 1) p₁ p₂ * (C.a₂ *
        (((C.b₁ * ψ n₁)⁻¹ : Rˣ) - C.m₁ * ((C.b₂ * ψ (n₂ - 1))⁻¹ : Rˣ))) := by
  have h := C.rec₃ ν n₁ n₂ p₁ p₂
  have h3 := psi_one (ψ := ψ) n₂
  have h5 : (((ψ (n₂ - 1))⁻¹ : Rˣ) : R) = ((ψ n₂)⁻¹ : Rˣ) * ψ 1 := by
    rw [AddChar.map_sub_eq_div, inv_div, div_eq_mul_inv, Units.val_mul, mul_comm]
  rw [show n₂ - n₁ - 1 = n₂ - 1 - n₁ by ring] at h
  simp only [LogCrossing.wS, LogCrossing.zS, LogCrossing.wW, LogCrossing.zW, LogCrossing.a₂,
    psi_sub, h5, div_eq_mul_inv, mul_inv, Units.val_mul] at h h3 ⊢
  have e1 := C.k.mul_inv
  have e2 := C.gS.mul_inv
  have e3 := C.b₂.mul_inv
  have e4 := (ψ n₂).mul_inv
  have e5 := C.m₂.mul_inv
  have e6 := C.m₁.mul_inv
  have e7 := C.gW.mul_inv
  have e8 := (ψ (1 : ZMod N)).mul_inv
  generalize (C.rmat ν n₁ n₂ p₁ p₂ : R) = r at *
  generalize (C.rmat ν n₁ (n₂ - 1) p₁ p₂ : R) = r' at *
  grind

/-- The relation for the preimage of `y₂`. -/
theorem Coloring.rel_y₂' (n₁ n₂ p₁ p₂ : ZMod N) :
    (C.rmat ν n₁ n₂ p₁ p₂ : R) * (C.b₂' * ψ p₂ : Rˣ) =
      C.rmat ν n₁ n₂ p₁ p₂ * (C.b₁ * ψ n₁ : Rˣ) +
      C.rmat ν (n₁ + 1) n₂ p₁ p₂ * ((C.a₁⁻¹ : Rˣ) *
        ((C.b₂ * ψ n₂ : Rˣ) - C.m₁ * (C.b₁ * ψ (n₁ + 1) : Rˣ))) := by
  have h := C.rec₄ ν n₁ n₂ p₁ p₂
  have h3 := psi_one (ψ := ψ) (n₁ + 1)
  rw [add_sub_cancel_right] at h3
  rw [show n₂ - n₁ - 1 = n₂ - (n₁ + 1) by ring] at h
  simp only [LogCrossing.wN, LogCrossing.zN, LogCrossing.wW, LogCrossing.zW, LogCrossing.a₁,
    psi_sub, div_eq_mul_inv, mul_inv, inv_inv, Units.val_mul] at h h3 ⊢
  have e1 := C.k.mul_inv
  have e2 := C.gN.mul_inv
  have e3 := C.b₁.mul_inv
  have e4 := (ψ (n₁ + 1)).mul_inv
  have e6 := C.m₁.mul_inv
  have e7 := C.gW.mul_inv
  have e8 := (ψ (1 : ZMod N)).mul_inv
  have e9 := (ψ n₁).mul_inv
  generalize (C.rmat ν n₁ n₂ p₁ p₂ : R) = r at *
  generalize (C.rmat ν (n₁ + 1) n₂ p₁ p₂ : R) = r' at *
  grind

end MathlibExt.HolonomyBraiding
