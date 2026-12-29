import QOU.Core.HiggsVacuumResidual
import Mathlib.CategoryTheory.Preadditive.Biproducts
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Module.Torsion.Field

/-!
# QOU.QuantumObservableUniverses.NSymTraceAlgebra — what `tr_F(e_sym^EW · e_H)` can be

Content block: `conj:g-action-on-aether`
(`quantum-observable-universes/g-action-on-substrate.md`), section
"The closed form for 𝒩_sym(q): an open identification".

The block writes `𝒩_sym = tr_F(e_sym^EW · e_H)` and records two readings of the
host. This file proves what the trace algebra allows, for any additive,
`K`-homogeneous, cyclic trace (`CyclicTrace`, from `HiggsVacuumResidual.lean`) on a
`K`-linear category, `K` a commutative ring (§7c: no archimedean input).

* **Direct sums.** `tr (𝟙 (X ⊞ Y)) = tr (𝟙 X) + tr (𝟙 Y)`
  (`CyclicTrace.tr_id_biprod`), derived from cyclicity alone. An endomorphism
  supported on one summand keeps its trace (`tr_onLeft`, `tr_onRight`), and two
  endomorphisms supported on different summands compose to `0`, so the trace of
  their composite is `0` (`onLeft_comp_onRight`, `tr_onLeft_comp_onRight`).

* **The composite with `e_H`.** For a vacuum point / copoint pair through `U`
  (`e_H = t⁻¹ • (ϱ* ≫ ϱ)`) and any endomorphism `f` of the same object with
  `ϱ ≫ f ≫ ϱ* = s • 𝟙 U`, `tr (f ≫ e_H) = t⁻¹ * s * tr (𝟙 U)`
  (`PointCopoint.tr_comp_proj`): the vacuum matrix element of `f`, independent of
  `tr (𝟙 X)`. If `f` is an idempotent commuting with `e_H`, then `s (s - t)` kills
  `𝟙 U` (`PointCopoint.vacuum_coeff_smul_eq_zero`); if moreover `K` has no zero divisors
  and acts faithfully on `𝟙 U`, `s = 0` or `s = t` (`PointCopoint.vacuum_coeff_dichotomy`), so
  `tr (f ≫ e_H) ∈ {0, tr (𝟙 U)}`, which is `{0, 1}` for the Higgs datum with a
  unit-normalised trace (`VacuumPairing.tr_comp_proj_zero_or_one`).

* **Tensor products.** For a trace that is in addition multiplicative on `⊗`
  (`MonoidalCyclicTrace`, a hypothesis, which `Matrix.trace` satisfies via
  `Matrix.trace_kronecker`), `tr (𝟙 (X ⊗ Y)) = tr (𝟙 X) * tr (𝟙 Y)` and, for the
  unit-normalised Higgs datum, `tr (f ⊗ e_H) = tr f`
  (`VacuumPairing.tr_tensor_proj`).

Consequence (stated in the write-up
`docs/audits/2026-11-20-nsym-host-trace-route.md`, proved here only in the form
above): read as a composite, `tr_F(e_sym^EW · e_H)` is a vacuum expectation
value and lies in `{0, 1}` whenever the two idempotents commute; it is never a
product or a sum of host `q`-dimensions. A `q`-dimension of the electroweak image
arises only from the tensor reading, and then it equals `tr_F(e_sym^EW)`, whose
value is additive or multiplicative according to whether the electroweak host is
a direct sum or a tensor product. That second choice is not decided here.

The trace is a hypothesis; the pivotal trace of `Rep(SU_q(2))` is not constructed.
-/

namespace QOU.QuantumObservableUniverses

open CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory

universe v u

section Biprod

variable {K : Type*} [CommRing K] {C : Type u} [Category.{v} C] [Preadditive C] [Linear K C]
variable (T : CyclicTrace K C)

namespace CyclicTrace

theorem tr_zero {Y : C} : T.tr (0 : Y ⟶ Y) = 0 := by
  have h := T.tr_smul (0 : K) (0 : Y ⟶ Y)
  rwa [zero_smul, zero_mul] at h

/-- `dim` is additive on biproducts, from cyclicity alone. -/
theorem tr_id_biprod (X Y : C) [HasBinaryBiproduct X Y] :
    T.tr (𝟙 (X ⊞ Y)) = T.tr (𝟙 X) + T.tr (𝟙 Y) := by
  rw [← biprod.total, T.tr_add, T.tr_comp_comm biprod.fst biprod.inl,
    T.tr_comp_comm biprod.snd biprod.inr, biprod.inl_fst, biprod.inr_snd]

end CyclicTrace

variable {X Y : C} [HasBinaryBiproduct X Y]

/-- An endomorphism of `X`, extended by `0` to `X ⊞ Y`. -/
noncomputable def onLeft (e : X ⟶ X) : X ⊞ Y ⟶ X ⊞ Y := biprod.fst ≫ e ≫ biprod.inl

/-- An endomorphism of `Y`, extended by `0` to `X ⊞ Y`. -/
noncomputable def onRight (e : Y ⟶ Y) : X ⊞ Y ⟶ X ⊞ Y := biprod.snd ≫ e ≫ biprod.inr

theorem tr_onLeft (e : X ⟶ X) : T.tr (onLeft (Y := Y) e) = T.tr e := by
  unfold onLeft
  rw [T.tr_comp_comm, Category.assoc, biprod.inl_fst, Category.comp_id]

theorem tr_onRight (e : Y ⟶ Y) : T.tr (onRight (X := X) e) = T.tr e := by
  unfold onRight
  rw [T.tr_comp_comm, Category.assoc, biprod.inr_snd, Category.comp_id]

/-- Endomorphisms supported on different summands compose to `0`. -/
theorem onLeft_comp_onRight (e : X ⟶ X) (e' : Y ⟶ Y) :
    onLeft (Y := Y) e ≫ onRight (X := X) e' = 0 := by
  simp [onLeft, onRight]

/-- **Direct-sum reading.** The composite trace of endomorphisms (in particular
idempotents) on different summands is `0`, whatever their own traces are. -/
theorem tr_onLeft_comp_onRight (e : X ⟶ X) (e' : Y ⟶ Y) :
    T.tr (onLeft (Y := Y) e ≫ onRight (X := X) e') = 0 := by
  rw [onLeft_comp_onRight, CyclicTrace.tr_zero]

end Biprod

section Vacuum

variable {K : Type*} [CommRing K] {C : Type u} [Category.{v} C] [Preadditive C] [Linear K C]
variable (T : CyclicTrace K C)

namespace PointCopoint

variable {U X : C} (P : PointCopoint K U X)

/-- **Composite reading.** `tr (f ≫ e_H)` is the vacuum matrix element of `f`
times `t⁻¹ tr (𝟙 U)`; `tr (𝟙 X)` does not enter. -/
theorem tr_comp_proj (f : X ⟶ X) (s : K) (hs : P.pt ≫ f ≫ P.copt = s • 𝟙 U) :
    T.tr (f ≫ P.proj) = P.scalarInv * s * T.tr (𝟙 U) := by
  unfold proj
  rw [Linear.comp_smul, T.tr_smul, ← Category.assoc, T.tr_comp_comm, ← Category.assoc,
    Category.assoc, hs, T.tr_smul, mul_assoc]

/-- **The vacuum matrix element satisfies `s² = t s`** on the unit. If `f` is idempotent, commutes
with `e_H`, and has vacuum matrix element `s`, then `s (s - t)` kills `𝟙 U`. -/
theorem vacuum_coeff_smul_eq_zero (f : X ⟶ X) (hf : f ≫ f = f)
    (hc : f ≫ P.proj = P.proj ≫ f) (s : K) (hs : P.pt ≫ f ≫ P.copt = s • 𝟙 U) :
    (s * (s - P.scalar)) • 𝟙 U = 0 := by
  have hpt : P.pt ≫ f ≫ P.copt ≫ P.pt = s • P.pt := by
    rw [← Category.assoc f, ← Category.assoc P.pt, hs, Linear.smul_comp, Category.id_comp]
  -- `ϱ ≫ f = ϱ ≫ e_H ≫ f = ϱ ≫ f ≫ e_H = (t⁻¹ s) • ϱ`.
  have h1 : P.pt ≫ f = (P.scalarInv * s) • P.pt := by
    calc P.pt ≫ f = P.pt ≫ P.proj ≫ f := by rw [← Category.assoc, P.pt_comp_proj]
      _ = P.pt ≫ f ≫ P.proj := by rw [hc]
      _ = _ := by rw [proj, Linear.comp_smul, Linear.comp_smul, hpt, smul_smul]
  have h2 : P.pt ≫ f ≫ P.copt = (P.scalarInv * s * (P.scalarInv * s)) • P.pt ≫ P.copt := by
    rw [← hf, Category.assoc, ← Category.assoc P.pt, h1, Linear.smul_comp,
      ← Category.assoc P.pt, h1, Linear.smul_comp, smul_smul]
  rw [hs, P.pt_comp_copt, smul_smul] at h2
  have h3 := congrArg (fun g => P.scalar • g) h2
  simp only [smul_smul] at h3
  rw [show s * (s - P.scalar) = P.scalar * (P.scalarInv * s * (P.scalarInv * s) * P.scalar) -
    P.scalar * s by linear_combination (-(s ^ 2) * (P.scalarInv * P.scalar + 1)) * P.scalarInv_mul,
    sub_smul, ← h3, sub_self]

/-- **Dichotomy.** If moreover `K` has no zero divisors and acts faithfully on `𝟙 U`, then `s = 0`
or `s = t`. -/
theorem vacuum_coeff_dichotomy [NoZeroDivisors K] (hU : ∀ a : K, a • 𝟙 U = 0 → a = 0)
    (f : X ⟶ X) (hf : f ≫ f = f)
    (hc : f ≫ P.proj = P.proj ≫ f) (s : K) (hs : P.pt ≫ f ≫ P.copt = s • 𝟙 U) :
    s = 0 ∨ s = P.scalar :=
  (mul_eq_zero.mp (hU _ (P.vacuum_coeff_smul_eq_zero f hf hc s hs))).imp_right sub_eq_zero.mp

/-- **Composite reading, value.** For a commuting idempotent,
`tr (f ≫ e_H) ∈ {0, tr (𝟙 U)}`. -/
theorem tr_comp_proj_dichotomy [NoZeroDivisors K] (hU : ∀ a : K, a • 𝟙 U = 0 → a = 0)
    (f : X ⟶ X) (hf : f ≫ f = f)
    (hc : f ≫ P.proj = P.proj ≫ f) (s : K) (hs : P.pt ≫ f ≫ P.copt = s • 𝟙 U) :
    T.tr (f ≫ P.proj) = 0 ∨ T.tr (f ≫ P.proj) = T.tr (𝟙 U) := by
  rw [P.tr_comp_proj T f s hs]
  rcases P.vacuum_coeff_dichotomy hU f hf hc s hs with h | h
  · left; rw [h, mul_zero, zero_mul]
  · right; rw [h, P.scalarInv_mul, one_mul]

end PointCopoint

/-- **Higgs case.** With a unit-normalised trace, the composite reading of
`tr_F(e_sym · e_H)` takes the value `0` or `1` for every idempotent `e_sym`
commuting with `e_H`. -/
theorem VacuumPairing.tr_comp_proj_zero_or_one [NoZeroDivisors K] [MonoidalCategory C] {X : C}
    (P : VacuumPairing K X) (h1 : T.tr (𝟙 (𝟙_ C)) = 1) (f : X ⟶ X) (hf : f ≫ f = f)
    (hc : f ≫ P.proj = P.proj ≫ f) (s : K) (hs : P.pt ≫ f ≫ P.copt = s • 𝟙 (𝟙_ C)) :
    T.tr (f ≫ P.proj) = 0 ∨ T.tr (f ≫ P.proj) = 1 := by
  have hU (a : K) (ha : a • 𝟙 (𝟙_ C) = 0) : a = 0 := by
    rw [← mul_one a, ← h1, ← T.tr_smul, ha, CyclicTrace.tr_zero]
  rw [← h1]
  exact P.tr_comp_proj_dichotomy T hU f hf hc s hs

end Vacuum

section Tensor

variable (K : Type*) [CommRing K] (C : Type u) [Category.{v} C] [Preadditive C] [Linear K C]
  [MonoidalCategory C]

/-- A cyclic trace that is multiplicative on `⊗` (the property of the categorical
trace of a spherical `K`-linear category). A hypothesis, not a construction. -/
structure MonoidalCyclicTrace extends CyclicTrace K C where
  /-- Multiplicativity on tensor products of endomorphisms. -/
  tr_tensor : ∀ {Y Z : C} (f : Y ⟶ Y) (g : Z ⟶ Z), tr (f ⊗ₘ g) = tr f * tr g

variable {K C}
variable (T : MonoidalCyclicTrace K C)

/-- `dim` is multiplicative on `⊗`. -/
theorem MonoidalCyclicTrace.tr_id_tensor (X Y : C) :
    T.tr (𝟙 (X ⊗ Y)) = T.tr (𝟙 X) * T.tr (𝟙 Y) := by
  rw [← id_tensorHom_id, T.tr_tensor]

/-- **Tensor reading.** With a unit-normalised trace, `tr (f ⊗ e_H) = tr f`:
the Higgs factor contributes `1`, and the value is the trace of `f` on its own
host. -/
theorem VacuumPairing.tr_tensor_proj {X Y : C} (P : VacuumPairing K X)
    (h1 : T.tr (𝟙 (𝟙_ C)) = 1) (f : Y ⟶ Y) :
    T.tr (f ⊗ₘ P.proj) = T.tr f := by
  rw [T.tr_tensor, VacuumPairing.tr_proj_eq_one P T.toCyclicTrace h1, mul_one]

end Tensor

end QOU.QuantumObservableUniverses
