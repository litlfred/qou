import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Homothety.EisSmul

/-!
# Points with the same `j` have homothetic lattices: `isLattice_smul`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `isLattice_smul`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

theorem isLattice_smul (h : IsLattice ω) {c : ℂ} (hc : c ≠ 0) :
    IsLattice ((AddMonoidHom.mulLeft c).comp ω) where
  inj := (mul_right_injective₀ hc).comp h.inj
  summable := (h.summable.mul_left (‖c‖ ^ 3)⁻¹).congr fun g => by
    rw [AddMonoidHom.comp_apply, AddMonoidHom.coe_mulLeft, norm_mul, mul_pow, mul_inv]
  cover := by
    obtain ⟨R, hR⟩ := h.cover
    refine ⟨‖c‖ * R, fun z => (hR (c⁻¹ * z)).imp fun g hg => ?_⟩
    rw [AddMonoidHom.comp_apply, AddMonoidHom.coe_mulLeft,
      show z - c * ω g = c * (c⁻¹ * z - ω g) by field_simp, norm_mul]
    exact mul_le_mul_of_nonneg_left hg (norm_nonneg _)

end

end MathlibExt.ModularInvariantOrbits
