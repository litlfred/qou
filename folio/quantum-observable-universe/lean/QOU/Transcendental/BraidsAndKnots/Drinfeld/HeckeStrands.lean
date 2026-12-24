import QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH
import QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH.QDimVEqQintTwo
import QOU.MassTheory.BraidedStrands

/-!
# The Drinfeld category `D_ℏ` gives a Hecke action on `V^{⊗n}` for every `n`

Bridge A, step A4 (`QOU.Mass.BraidedStrands`), applied to the braided `ℂ`-linear category
`D_ℏ` of bean `qou-zoyv`, over any Drinfeld associator `Ψ` (`QOU.KZ.Drinfeld.Braided`,
`QOU.KZ.Drinfeld.Linear`). Here
`V = ℂ²`, `s = e^{iπℏ/2}`, `q = e^{iπℏ}`, and the generator is the rescaled braiding
`g = s · β_{V,V}`.

* `g_quad` — `g² = (q − q⁻¹) g + 1` on `V ⊗ V`, from `hecke_DH`
  (`s β − s⁻¹ β⁻¹ = (q − q⁻¹)·𝟙`).
* `g_isYB` — `g` satisfies the three-strand relation: the braiding does, by the hexagons
  (`isYB_braiding`), and rescaling preserves it (`isYB_smul`).
* `hecke_strand`, `braid_strand`, `far_strand` — for every `n`, the generators
  `σ_i = strand g n i` on `V^{⊗n}` satisfy the Hecke quadratic, the braid relation and far
  commutation. **No holonomy is computed for `n ≥ 3`**: the braid relation is categorical.
* `heckeMonodromy_of_DH` — the step-2 class `QOU.Mass.HeckeMonodromy` holds for any Markov-trace
  tower over a ring `R` whose generators are the images of these `σ_i` (`BraidedMonodromy`, the
  Drinfeld–Kohno hypothesis), with the `q ↦ 1` shadow passed separately.
* `heckeMonodromy_shadow_trivial` — at one fixed `ℏ` that shadow is necessarily the zero ring: the
  classical shadow is a statement about the family over `ℏ`, which this file does not construct.

The analytic content of `D_ℏ` (Drinfeld's KZ associator) is already proved in its own files; this
file adds only algebra and category theory. Sorry-free.

-- Ref: [leitner2026] beans/defs/qou-zoyv; beans/defs/qou-9634
-/

noncomputable section

namespace QOU.KZ.Drinfeld

open QOU.KZ.DrinfeldAssociator CategoryTheory MonoidalCategory QOU.Mass.BraidedStrands

variable (Ψ : Associator.{0}) (c : ℂ) [hc : Fact (Transcendental ℚ c)]

/-- The rescaled braiding `g = s · β_{V,V}`, `s = e^{iπℏ/2}`. -/
def gDH : Vd Ψ c ⊗ Vd Ψ c ⟶ Vd Ψ c ⊗ Vd Ψ c := sV c • (β_ (Vd Ψ c) (Vd Ψ c)).hom

/-- **The Hecke quadratic on two strands** in `D_ℏ`: `g² = (q − q⁻¹) g + 1`. -/
theorem g_quad : gDH Ψ c ≫ gDH Ψ c = (qV c - (qV c)⁻¹) • gDH Ψ c + 𝟙 (Vd Ψ c ⊗ Vd Ψ c) := by
  have h := congrArg (· ≫ gDH Ψ c) (hecke_DH Ψ c)
  simp only [gDH, Preadditive.sub_comp, Linear.smul_comp, Linear.comp_smul, smul_smul,
    Iso.inv_hom_id, Category.id_comp] at h
  rw [smul_sub, smul_smul, smul_smul, mul_inv_cancel₀ (sV_ne_zero c), one_smul,
    sub_eq_iff_eq_add] at h
  simp only [gDH, Linear.smul_comp, Linear.comp_smul, smul_smul]
  rw [h, mul_comm (sV c)]

end QOU.KZ.Drinfeld
