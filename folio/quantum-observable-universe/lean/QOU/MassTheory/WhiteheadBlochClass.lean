import QOU.MassTheory.PreArchimedeanBloch

/-!
# The Whitehead link Bloch class `4[ζ]`, `ζ² = −1`

The Whitehead link complement is one regular ideal octahedron, which cuts into four
ideal tetrahedra of shape `i` (Thurston). Its Bloch class is therefore `4[i]`. This
file defines `whiteheadClass ζ = 4[ζ]` over any commutative ring and proves it lies in `B(F)`
when `ζ² = −1` and `2` is a unit:

  `δ(4[ζ]) = 4 · (ζ ∧ (1 − ζ)) = ζ⁴ ∧ (1 − ζ) = 1 ∧ (1 − ζ) = 0`.

No `⊗ ℚ` is needed, because `ζ` is a root of unity of order dividing `4`. That
the complement is four ideal tetrahedra of shape `i` is proved in
`QOU/Transcendental/WhiteheadComplement/BlochClass.lean` (`whitehead_blochClass`),
and via layered gluing in `QOU.Transcendental.LayeredGluing.Whitehead`
(`whitehead_complement`, `whitehead_shape`).

Pre-Archimedean: no `ℝ`, `ℂ`, limit or regulator.

-- Ref: [thurston1978] The geometry and topology of three-manifolds
-/

namespace QOU.Archimedean.WhiteheadBloch

open QOU.Archimedean.PreArchimedeanBloch

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]

noncomputable section

/-- **The Whitehead class** `4[ζ]`. -/
def whiteheadClass (ζ : F) : PreBloch F := 4 • (QuotientAddGroup.mk (gen ζ) : PreBloch F)

/-- A square root of `−1` is a unit: `ζ · (−ζ) = 1`. -/
theorem isUnit_of_sq_eq_neg_one {ζ : F} (h : ζ ^ 2 = -1) : IsUnit ζ :=
  IsUnit.of_mul_eq_one (-ζ) (by linear_combination -h)

/-- If `ζ² = −1` then `4 · u(ζ) = 0` in `F^×` written additively. -/
theorem four_nsmul_u {ζ : F} (h : ζ ^ 2 = -1) : (4 : ℕ) • u ζ = 0 := by
  have h0 := isUnit_of_sq_eq_neg_one h
  obtain ⟨U, rfl⟩ := h0
  rw [u_units, ← ofMul_pow]
  have : U ^ 4 = 1 := by
    ext
    simp only [Units.val_pow_eq_pow_val, Units.val_one]
    rw [show (U : F) ^ 4 = ((U : F) ^ 2) ^ 2 by ring, h]; norm_num
  rw [this, ofMul_one]

/-- **`4[ζ] ∈ B(F)`** when `ζ² = −1` and `2` is a unit (over a field: `2 ≠ 0`, via `isUnit_iff_ne_zero`). -/
theorem whiteheadClass_mem_blochGroup {ζ : F} (h : ζ ^ 2 = -1) (h2 : IsUnit (2 : F)) :
    whiteheadClass ζ ∈ BlochGroup F := by
  have h0 := isUnit_of_sq_eq_neg_one h
  have h1 : IsUnit (1 - ζ) := by
    have e : (1 - ζ) * (1 + ζ) = 2 := by linear_combination -h
    exact isUnit_of_mul_isUnit_left (e ▸ h2)
  simp only [whiteheadClass, BlochGroup, AddMonoidHom.mem_ker, map_nsmul, deltaP_mk]
  rw [delta_gen _ h0 h1, ← AddMonoidHom.nsmul_apply, ← map_nsmul, four_nsmul_u h, map_zero,
    AddMonoidHom.zero_apply]

end

end QOU.Archimedean.WhiteheadBloch
