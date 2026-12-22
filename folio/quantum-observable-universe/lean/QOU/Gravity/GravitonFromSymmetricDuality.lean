import QOU.Core.HiggsVacuumResidual

/-!
# QOU.Gravity.GravitonFromSymmetricDuality — a graviton idempotent from one premise

Content block: `def:graviton` (`knots-particles-confinement/graviton.md`), bean `qou-l0k8`.

`def:graviton` asks for an idempotent `g` on the two-vacuum object `Y = X ⊗ X` with

* `g ≫ g = g`, `g ≠ 0`;
* `g` lies under the symmetric residual square `s = (r ⊗ r) ≫ P₊`:
  `g ≫ s = g` and `s ≫ g = g`;
* `g` is orthogonal to the two-vacuum idempotent `E = e ⊗ e`;
* `g` is orthogonal to the trace part `P₀` of the symmetric square.

The corpus does not construct `P₀`. This file shows that **one datum** constructs
both `P₀` and `g`: a point / copoint pair `η : U ⟶ Y`, `ε : Y ⟶ U` with
`η ≫ ε = d • 𝟙 U` with `d` a unit (inverse `d⁻¹` given), both fixed by `s` (the coevaluation of the residual
lies in its symmetric square). Then `P₀ := d⁻¹ • (ε ≫ η)` is the existing
`UnitPointCopoint.proj`, and `g := s - P₀` satisfies every equation above
(`SymmetricResidualDuality.graviton_*`). Nonvanishing is reduced to a trace:
`tr g = tr s - tr (𝟙 U)` (`tr_graviton`), so `g ≠ 0` whenever
`tr s ≠ tr (𝟙 U)` (`graviton_ne_zero_of_tr`).

The datum is recorded as the structure `SymmetricResidualDuality`. **No instance
is given for `X = A^{(H)}`**: per the owner ruling of 2026-12-05 the graviton
stays undefined and its existence a conjecture. The theorem is the conditional
statement "a symmetric self-duality of the residual square gives a graviton".

No monoidal structure, rigidity or trace construction is used: `s` and `E` enter
only through the idempotent relations listed as hypotheses, which the symmetric
monoidal case supplies (`residSq_symPart_idem` and naturality). Base ring: an
arbitrary commutative ring `K` (§7c, ring-first), no archimedean input, no measured value.
-/

namespace QOU.Gravity

open CategoryTheory QOU.QuantumObservableUniverses

universe v u

variable {K : Type*} [CommRing K] {C : Type u} [Category.{v} C] [Preadditive C] [Linear K C]

/-- The single premise: a symmetric residual square `s`, the two-vacuum idempotent
`E` orthogonal to it, and a point / copoint pair through `U` whose point and copoint
are fixed by `s` (the coevaluation of the residual lies in its symmetric square). -/
structure SymmetricResidualDuality (U Y : C) where
  /-- The symmetric residual square `s = (r ⊗ r) ≫ P₊`. -/
  s : Y ⟶ Y
  /-- The two-vacuum idempotent `E = e ⊗ e`. -/
  E : Y ⟶ Y
  s_idem : s ≫ s = s
  s_comp_E : s ≫ E = 0
  E_comp_s : E ≫ s = 0
  /-- The trace-part datum `(η, ε, d)`. -/
  P : UnitPointCopoint K U Y
  pt_comp_s : P.pt ≫ s = P.pt
  s_comp_copt : s ≫ P.copt = P.copt

namespace SymmetricResidualDuality

variable {U Y : C} (D : SymmetricResidualDuality (K := K) U Y)

/-- The trace part `P₀ = d⁻¹ • (ε ≫ η)`. -/
def P0 : Y ⟶ Y := D.P.proj

/-- The graviton candidate `g = s - P₀`. -/
def graviton : Y ⟶ Y := D.s - D.P0

theorem P0_idem : D.P0 ≫ D.P0 = D.P0 := D.P.proj_idem

/-- `s ≫ P₀ = P₀`. -/
theorem s_comp_P0 : D.s ≫ D.P0 = D.P0 := by
  unfold P0 UnitPointCopoint.proj
  rw [Linear.comp_smul, ← Category.assoc, D.s_comp_copt]

/-- `P₀ ≫ s = P₀`. -/
theorem P0_comp_s : D.P0 ≫ D.s = D.P0 := by
  unfold P0 UnitPointCopoint.proj
  rw [Linear.smul_comp, Category.assoc, D.pt_comp_s]

theorem graviton_idem : D.graviton ≫ D.graviton = D.graviton := by
  unfold graviton
  simp only [Preadditive.sub_comp, Preadditive.comp_sub, D.s_idem, D.s_comp_P0, D.P0_comp_s,
    D.P0_idem]
  abel

theorem graviton_comp_s : D.graviton ≫ D.s = D.graviton := by
  unfold graviton
  rw [Preadditive.sub_comp, D.s_idem, D.P0_comp_s]

theorem s_comp_graviton : D.s ≫ D.graviton = D.graviton := by
  unfold graviton
  rw [Preadditive.comp_sub, D.s_idem, D.s_comp_P0]

theorem graviton_comp_P0 : D.graviton ≫ D.P0 = 0 := by
  unfold graviton
  rw [Preadditive.sub_comp, D.s_comp_P0, D.P0_idem, sub_self]

theorem P0_comp_graviton : D.P0 ≫ D.graviton = 0 := by
  unfold graviton
  rw [Preadditive.comp_sub, D.P0_comp_s, D.P0_idem, sub_self]

/-- `P₀ ≫ E = 0`: the trace part is orthogonal to the two-vacuum idempotent. -/
theorem P0_comp_E : D.P0 ≫ D.E = 0 := by
  rw [← D.P0_comp_s, Category.assoc, D.s_comp_E, Limits.comp_zero]

theorem E_comp_P0 : D.E ≫ D.P0 = 0 := by
  rw [← D.s_comp_P0, ← Category.assoc, D.E_comp_s, Limits.zero_comp]

theorem graviton_comp_E : D.graviton ≫ D.E = 0 := by
  unfold graviton
  rw [Preadditive.sub_comp, D.s_comp_E, D.P0_comp_E, sub_self]

theorem E_comp_graviton : D.E ≫ D.graviton = 0 := by
  unfold graviton
  rw [Preadditive.comp_sub, D.E_comp_s, D.E_comp_P0, sub_self]

/-- Every equation of `def:graviton` except `g ≠ 0`, from the one premise. -/
theorem graviton_equations :
    D.graviton ≫ D.graviton = D.graviton ∧
    D.graviton ≫ D.s = D.graviton ∧ D.s ≫ D.graviton = D.graviton ∧
    D.graviton ≫ D.E = 0 ∧ D.E ≫ D.graviton = 0 ∧
    D.graviton ≫ D.P0 = 0 ∧ D.P0 ≫ D.graviton = 0 :=
  ⟨D.graviton_idem, D.graviton_comp_s, D.s_comp_graviton, D.graviton_comp_E,
    D.E_comp_graviton, D.graviton_comp_P0, D.P0_comp_graviton⟩

/-- For any cyclic trace, `tr g = tr s - tr (𝟙 U)`. -/
theorem tr_graviton (T : CyclicTrace K C) : T.tr D.graviton = T.tr D.s - T.tr (𝟙 U) := by
  unfold graviton P0
  rw [T.tr_sub, D.P.tr_proj]

/-- Nonvanishing reduces to a trace inequality: if `tr s ≠ tr (𝟙 U)`, then `g ≠ 0`. -/
theorem graviton_ne_zero_of_tr (T : CyclicTrace K C) (h : T.tr D.s ≠ T.tr (𝟙 U)) :
    D.graviton ≠ 0 := by
  intro hg
  apply h
  have h0 : T.tr (0 : Y ⟶ Y) = 0 := by
    have := T.tr_smul (0 : K) (0 : Y ⟶ Y)
    rwa [zero_smul, zero_mul] at this
  have := D.tr_graviton T
  rw [hg, h0] at this
  exact (sub_eq_zero.mp this.symm)

/-- Converse obstruction: if the trace part exhausts the symmetric residual square
(`P₀ = s`, as happens when the residual has rank one), the candidate vanishes. -/
theorem graviton_eq_zero_of_P0_eq_s (h : D.P0 = D.s) : D.graviton = 0 := by
  unfold graviton
  rw [h, sub_self]

end SymmetricResidualDuality

end QOU.Gravity
