import Mathlib.GroupTheory.PresentedGroup
import QOU.Core.RileyParabolicRepresentation
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.BlochWignerNonneg

/-!
# `Vol(4₁)` and `Vol(5₂)` as volumes of `H³/Γ`, conditional on a named fundamental domain

`QOU.Transcendental.MassTheory.HyperbolicManifoldVolume` defines the volume of `H³/Γ`
for a countable `Γ ≤ SL(2, ℂ)` (`quotientVolume`) and proves that a fundamental domain
made of placed ideal tetrahedra gives `Σ Λ-sums = Σ D(zᵢ)`. This file applies it to the
two knots whose volumes the corpus carries as closed forms:

    VOL_4_1 = 2 Cl₂(π/3) = 2 · 3Λ(π/3)            (FigureEightVolume)
    VOL_5_2 = 3 D(y₁),  y₁³ − 2y₁² + 3y₁ − 1 = 0     (FiveTwoVolumeConstant)

## The groups

Riley's parabolic representations (`QOU.Core.RileyParabolicRepresentation`):

* `figureEightKnotGroup` — the presented group `⟨x, y | W x W⁻¹ y⁻¹⟩`, `W = x⁻¹ y x y⁻¹`
  (the two-bridge presentation of `π₁(S³ ∖ 4₁)`), and `rileyHolonomy₄₁` — its
  homomorphism to `SL(2, ℂ)`, `x ↦ [[1, 1], [0, 1]]`, `y ↦ [[1, 0], [−ω, 1]]`,
  `ω = e^{2πi/3}`. That this is a homomorphism is PROVED (`figureEight_relation` at
  `ω² + ω + 1 = 0`). `rileyGroup₄₁` is its image; its entries lie in `ℤ[ω]`.
* `rileyGroup₅₂ u` — likewise for `5₂`, `W = x y x⁻¹ y⁻¹ x y`, at a root `u` of
  `u³ − u² + 2u − 1` (`fiveTwo_relation`).

## The named hypotheses (no instance is provided; providing one would be a defect)

* `FigureEightFundamentalDomain` — the two regular ideal tetrahedra
  `T₁ = (∞, −ω, 0, 1)`, `T₂ = (∞, −1, 0, ω)` (placed concretely below as images of
  Milnor's normalized chimney; proved disjoint, `figureEightT₁_disjoint_T₂`) form a
  fundamental domain for `rileyGroup₄₁`. Proved toward it, in `QOU.Core.RileyParabolicRepresentation`: the four
  face pairings on ideal vertices and the two edge cycles of length six with identity
  cycle transformation — the combinatorial hypotheses of Poincaré's polyhedron theorem.
  What stays named: Poincaré's theorem itself (with its completeness and side
  conditions), i.e. that these data yield a fundamental domain.
* `FiveTwoFundamentalDomain u` — three placed ideal tetrahedra of shape `y₁` form a
  fundamental domain for `rileyGroup₅₂ u`. Nothing toward it is proved here.

Neither hypothesis mentions a volume: each is a statement about a group and a region of
`H³`, true by Thurston (`4₁`: Thurston notes Ch. 4; `5₂`: the canonical triangulation),
and falsifiable in principle. Riley's theorem that `π₁(S³ ∖ K) → Γ` is injective, and
Mostow rigidity (that the number is an invariant of the knot), are cited, not
formalized; they are what licenses calling `quotientVolume rileyGroup₄₁` "Vol(4₁)".

## What is proved

* `quotientVolume_figureEight` — under `FigureEightFundamentalDomain`,
  `quotientVolume rileyGroup₄₁ = VOL_4_1 = 2 Cl₂(π/3)`.
* `quotientVolume_fiveTwo` — under `FiveTwoFundamentalDomain u`,
  `quotientVolume (rileyGroup₅₂ u) = VOL_5_2 = 3 D(y₁)`.
* `fiveTwoTriangulation_quotientVolume` — under the same hypothesis, the corpus's
  `FiveTwoTriangulation y₁ vol` holds with `vol` the volume of `H³/rileyGroup₅₂ u`: the
  free real `vol` of bean `qou-b84o` gets a referent, and its field `vol_eq_three_D`
  becomes a consequence of a hypothesis that does not mention volume.
* `fiveTwoShape_acute` — the three dihedral angles of `y₁` are acute (from Vieta:
  `Re y₁ = 1 − t/2 ∈ (1/2, 1)` and `|y₁|² = 1/t > 1` for the real root `t ∈ (0, 1)`), which
  is what Milnor's chimney formula needs.

Archimedean (ℝ, ℂ): `√3`, `Λ`, the hyperbolic measure — §7c.

No `sorry`, no axiom, no empirical input.

-- Ref: [riley1972] (parabolic representations of two-bridge knot groups)
-- Ref: [thurston1978] Ch. 4 (the figure-eight complement), Ch. 6–7 (volume)
-- Ref: [ratcliffe] §11.2 (Poincaré's polyhedron theorem)
-- Ref: [milnor1982] (the volume of an ideal tetrahedron)
-- Ref: [neumann-zagier1985] (volumes of hyperbolic 3-manifolds; `Σ D(zᵢ)`)
-/

namespace QOU.Archimedean.KnotComplementVolume

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Core.RileyParabolicRepresentation
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.HyperbolicManifoldVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

/-! ## §1 — `ω = e^{2πi/3}` and Riley's `4₁` group -/

/-- `ω = −1/2 + (√3/2) i`. -/
noncomputable def omega : ℂ := ⟨-1 / 2, Real.sqrt 3 / 2⟩

theorem omega_sq_add : omega ^ 2 + omega + 1 = 0 := by
  have h3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  apply Complex.ext <;> simp [omega, pow_two] <;> nlinarith [h3]

/-- Riley's meridian `X` as an element of `SL(2, ℂ)`. -/
def rX : SL2C := ⟨(rileyX : Matrix (Fin 2) (Fin 2) ℂ), det_rileyX⟩

/-- Riley's meridian `Y(u)` as an element of `SL(2, ℂ)`. -/
def rY (u : ℂ) : SL2C := ⟨rileyY u, det_rileyY u⟩

theorem coe_rX_inv : ((rX⁻¹ : SL2C) : Matrix (Fin 2) (Fin 2) ℂ) = rileyXinv := by
  rw [Matrix.SpecialLinearGroup.coe_inv]
  ext i j; fin_cases i <;> fin_cases j <;> simp [rX, rileyX, rileyXinv, Matrix.adjugate_fin_two]

theorem coe_rY_inv (u : ℂ) : (((rY u)⁻¹ : SL2C) : Matrix (Fin 2) (Fin 2) ℂ) = rileyYinv u := by
  rw [Matrix.SpecialLinearGroup.coe_inv]
  ext i j; fin_cases i <;> fin_cases j <;> simp [rY, rileyY, rileyYinv, Matrix.adjugate_fin_two]

/-- Riley's `4₁` relation in `SL(2, ℂ)`. -/
theorem figureEight_relation_SL :
    (rX⁻¹ * rY omega * rX * (rY omega)⁻¹) * rX = rY omega * (rX⁻¹ * rY omega * rX * (rY omega)⁻¹) := by
  apply Subtype.ext
  simp only [Matrix.SpecialLinearGroup.coe_mul, coe_rX_inv, coe_rY_inv]
  exact figureEight_relation omega_sq_add

/-- Riley's `5₂` relation in `SL(2, ℂ)`. -/
theorem fiveTwo_relation_SL {u : ℂ} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    (rX * rY u * rX⁻¹ * (rY u)⁻¹ * rX * rY u) * rX = rY u * (rX * rY u * rX⁻¹ * (rY u)⁻¹ * rX * rY u) := by
  apply Subtype.ext
  simp only [Matrix.SpecialLinearGroup.coe_mul, coe_rX_inv, coe_rY_inv]
  exact fiveTwo_relation hu

/-- A free group on a countable type is countable (it is a quotient of a list type). -/
theorem countable_freeGroup : Countable (FreeGroup (Fin 2)) := by
  unfold FreeGroup; infer_instance

theorem countable_presentedGroup (rels : Set (FreeGroup (Fin 2))) :
    Countable (PresentedGroup rels) := by
  haveI := countable_freeGroup
  exact (QuotientGroup.mk'_surjective _).countable

/-- The relator `W x W⁻¹ y⁻¹` of the two-bridge presentation, `W = x⁻¹ y x y⁻¹`. -/
def figureEightRelator : FreeGroup (Fin 2) :=
  let x := FreeGroup.of (0 : Fin 2)
  let y := FreeGroup.of (1 : Fin 2)
  let W := x⁻¹ * y * x * y⁻¹
  W * x * W⁻¹ * y⁻¹

/-- **The figure-eight knot group** `⟨x, y | W x = y W⟩`. -/
abbrev figureEightKnotGroup := PresentedGroup ({figureEightRelator} : Set (FreeGroup (Fin 2)))

/-- The meridian images. -/
noncomputable def rileyGens (u : ℂ) : Fin 2 → SL2C := ![rX, rY u]

/-- A relation `W X = Y W` in `SL(2, ℂ)` makes the relator vanish. -/
theorem relator_eq_one {W X Y : SL2C} (h : W * X = Y * W) : W * X * W⁻¹ * Y⁻¹ = 1 := by
  rw [h, mul_assoc Y, mul_inv_cancel, mul_one, mul_inv_cancel]

/-- **Riley's holonomy of `4₁`**, a homomorphism from the knot group to `SL(2, ℂ)`: the
relation holds in `SL(2, ℂ)` (`figureEight_relation`, at `ω² + ω + 1 = 0`). -/
noncomputable def rileyHolonomy₄₁ : figureEightKnotGroup →* SL2C :=
  PresentedGroup.toGroup (f := rileyGens omega) (by
    intro r hr
    rw [Set.mem_singleton_iff] at hr
    subst hr
    simp only [figureEightRelator, map_mul, map_inv, FreeGroup.lift_apply_of, rileyGens]
    exact relator_eq_one figureEight_relation_SL)

/-- **Riley's group `Γ₄₁ ≤ SL(2, ℂ)`**, the image of the figure-eight knot group. -/
noncomputable def rileyGroup₄₁ : Subgroup SL2C := rileyHolonomy₄₁.range

instance : Countable rileyGroup₄₁ := by
  haveI := countable_presentedGroup ({figureEightRelator} : Set (FreeGroup (Fin 2)))
  have : Countable (Set.range rileyHolonomy₄₁) := (Set.countable_range _).to_subtype
  exact this

/-! ## §2 — the two regular ideal tetrahedra -/

/-- The placement `z ↦ r z + m`, `r = 1/√3`, as `T(m) Δ(c, c⁻¹)` with `c² = r`. -/
noncomputable def placeAt (m : ℂ) : SL2C :=
  ⟨translation m * diagonal ((Real.sqrt (Real.sqrt 3))⁻¹ : ℂ) ((Real.sqrt (Real.sqrt 3))⁻¹ : ℂ)⁻¹,
    by
      have hc : ((Real.sqrt (Real.sqrt 3))⁻¹ : ℂ) ≠ 0 := by
        have : 0 < Real.sqrt (Real.sqrt 3) := Real.sqrt_pos.mpr (Real.sqrt_pos.mpr (by norm_num))
        exact_mod_cast (inv_pos.mpr this).ne'
      rw [Matrix.det_mul, det_translation, det_diagonal hc, one_mul]⟩

/-- **`T₁ = (∞, −ω, 0, 1)`**: the regular ideal tetrahedron over the triangle `0, 1, −ω`
(circumcentre `1/2 − (√3/6) i`, circumradius `1/√3`, first vertex at angle `π/6`). -/
noncomputable def figureEightT₁ : Set (Fin 3 → ℝ) :=
  placedIdealTet (placeAt ⟨1 / 2, -(Real.sqrt 3 / 6)⟩) (Real.pi / 6)
    (Real.pi / 3) (Real.pi / 3) (Real.pi / 3)

/-- **`T₂ = (∞, −1, 0, ω)`**: the regular ideal tetrahedron over the triangle `−1, 0, ω`
(circumcentre `−1/2 + (√3/6) i`, first vertex at angle `π/2`). -/
noncomputable def figureEightT₂ : Set (Fin 3 → ℝ) :=
  placedIdealTet (placeAt ⟨-(1 / 2), Real.sqrt 3 / 6⟩) (Real.pi / 2)
    (Real.pi / 3) (Real.pi / 3) (Real.pi / 3)

/-! ### `T₁` and `T₂` are disjoint: `T₁` lies below the real axis, `T₂` above -/

theorem placeAt_apply_one (m : ℂ) {q : Fin 3 → ℝ} (hq : q ∈ upperHalfSpace) :
    poincareExt (placeAt m : Matrix (Fin 2) (Fin 2) ℂ) q 1 = m.im + (Real.sqrt 3)⁻¹ * q 1 := by
  have hs : 0 < Real.sqrt (Real.sqrt 3) := Real.sqrt_pos.mpr (Real.sqrt_pos.mpr (by norm_num))
  have hc : ((Real.sqrt (Real.sqrt 3))⁻¹ : ℂ) ≠ 0 := by exact_mod_cast (inv_pos.mpr hs).ne'
  show poincareExt (translation m * QOU.Core.MobiusDivisionRing.diagonal _ _) q 1 = _
  rw [poincareExt_mul (det_translation m) (det_diagonal hc) hq, poincareExt_diagonal hc,
    poincareExt_translation]
  simp only [Pi.add_apply]
  rw [diagLin_apply]
  have h2 : (Real.sqrt (Real.sqrt 3))⁻¹ ^ 2 = (Real.sqrt 3)⁻¹ := by
    rw [inv_pow, Real.sq_sqrt (Real.sqrt_nonneg 3)]
  simp [horiz, ← Complex.ofReal_inv, h2]

theorem mem_chordHalfplane_pi_div_two {w : ℝ × ℝ}
    (hw : w ∈ chordHalfplane 1 (Real.pi / 2) (Real.pi / 3)) : w.2 < 1 / 2 := by
  simpa [chordHalfplane, Real.cos_pi_div_three] using hw

theorem mem_chordHalfplane_three_pi_div_two {w : ℝ × ℝ}
    (hw : w ∈ chordHalfplane 1 (Real.pi / 2 + Real.pi) (Real.pi / 3)) : -(1 / 2) < w.2 := by
  simp [chordHalfplane, Real.cos_pi_div_three, Real.cos_add_pi, Real.sin_add_pi] at hw
  linarith

theorem sqrt_three_div_six : (Real.sqrt 3)⁻¹ * (1 / 2) = Real.sqrt 3 / 6 := by
  have h3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hp : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  field_simp
  nlinarith [h3]

theorem figureEightT₁_subset : figureEightT₁ ⊆ {p | p 1 < 0} := by
  rintro _ ⟨q, hq, rfl⟩
  have hqH := chimney_subset_upperHalfSpace _ _ hq
  have hb : (q 0, q 1) ∈ chordHalfplane 1 (Real.pi / 2) (Real.pi / 3) := by
    have := hq.1.1.1
    rwa [show Real.pi / 6 + Real.pi / 3 = Real.pi / 2 by ring] at this
  have h := mem_chordHalfplane_pi_div_two hb
  show poincareExt _ q 1 < 0
  rw [placeAt_apply_one _ hqH]
  have hp : 0 < (Real.sqrt 3)⁻¹ := inv_pos.mpr (Real.sqrt_pos.mpr (by norm_num))
  have := mul_lt_mul_of_pos_left h hp
  rw [sqrt_three_div_six] at this
  simp only at this ⊢
  linarith

theorem figureEightT₂_subset : figureEightT₂ ⊆ {p | 0 < p 1} := by
  rintro _ ⟨q, hq, rfl⟩
  have hqH := chimney_subset_upperHalfSpace _ _ hq
  have hb : (q 0, q 1) ∈ chordHalfplane 1 (Real.pi / 2 + Real.pi) (Real.pi / 3) := by
    have := hq.1.1.2
    rwa [show Real.pi / 2 + 2 * (Real.pi / 3) + Real.pi / 3 = Real.pi / 2 + Real.pi by ring]
      at this
  have h := mem_chordHalfplane_three_pi_div_two hb
  show 0 < poincareExt _ q 1
  rw [placeAt_apply_one _ hqH]
  have hp : 0 < (Real.sqrt 3)⁻¹ := inv_pos.mpr (Real.sqrt_pos.mpr (by norm_num))
  have := mul_lt_mul_of_pos_left h hp
  rw [mul_neg, sqrt_three_div_six] at this
  simp only at this ⊢
  linarith

/-- **`T₁` and `T₂` are disjoint** (so in particular they overlap in a null set). -/
theorem figureEightT₁_disjoint_T₂ : Disjoint figureEightT₁ figureEightT₂ :=
  Set.disjoint_left.mpr fun p h₁ h₂ =>
    lt_asymm (show p 1 < 0 from figureEightT₁_subset h₁) (show 0 < p 1 from figureEightT₂_subset h₂)

/-- **The named hypothesis for `4₁`** (Poincaré's polyhedron theorem applied to Riley's
face pairings; Thurston notes Ch. 4). A `Prop`-valued class with **no instance**: the
face pairings and edge cycles are proved in `QOU.Core.RileyParabolicRepresentation`;
the conclusion of Poincaré's theorem is not. -/
class FigureEightFundamentalDomain : Prop where
  /-- `T₁ ∪ T₂` is a fundamental domain for Riley's group. -/
  isFundamentalDomain : IsFundamentalDomain rileyGroup₄₁ (figureEightT₁ ∪ figureEightT₂) hypVolume

theorem three_lob_pi_div_three : Lob (Real.pi / 3) + Lob (Real.pi / 3) + Lob (Real.pi / 3)
    = Cl_2 (Real.pi / 3) := by
  have h := three_Lob_pi_div_three
  unfold Lob
  linarith

/-- **`Vol(4₁)`, conditional on the named fundamental domain.** The volume of
`H³/rileyGroup₄₁` is `VOL_4_1 = 2 Cl₂(π/3)`. -/
theorem quotientVolume_figureEight [h : FigureEightFundamentalDomain] :
    quotientVolume rileyGroup₄₁ = ENNReal.ofReal QOU.Knot.FigureEightVolume.VOL_4_1 := by
  have hpi := Real.pi_pos
  have hD : IsFundamentalDomain rileyGroup₄₁
      (⋃ i : Fin 2, ![figureEightT₁, figureEightT₂] i) hypVolume := by
    have : (⋃ i : Fin 2, ![figureEightT₁, figureEightT₂] i) = figureEightT₁ ∪ figureEightT₂ := by
      ext p; simp [Fin.exists_fin_two]
    rw [this]; exact h.isFundamentalDomain
  have hmeas : ∀ i : Fin 2, NullMeasurableSet (![figureEightT₁, figureEightT₂] i) hypVolume := by
    intro i; fin_cases i <;> exact (measurableSet_placedIdealTet _ _ _ _ _).nullMeasurableSet
  have hdisj : Pairwise fun i j : Fin 2 => AEDisjoint hypVolume
      (![figureEightT₁, figureEightT₂] i) (![figureEightT₁, figureEightT₂] j) := by
    intro i j hij
    fin_cases i <;> fin_cases j
    · exact absurd rfl hij
    · exact figureEightT₁_disjoint_T₂.aedisjoint
    · exact figureEightT₁_disjoint_T₂.symm.aedisjoint
    · exact absurd rfl hij
  have hT : ∀ (m : ℂ) (t : ℝ), hypVolume (placedIdealTet (placeAt m) t (Real.pi / 3)
      (Real.pi / 3) (Real.pi / 3)) = ENNReal.ofReal (Cl_2 (Real.pi / 3)) := by
    intro m t
    rw [hypVolume_placedIdealTet _ _ (by positivity) (by positivity) (by positivity)
      (by linarith) (by linarith) (by linarith) (by ring), three_lob_pi_div_three]
  rw [quotientVolume_eq_sum rileyGroup₄₁ _ hmeas hdisj hD, Fin.sum_univ_two]
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
  rw [figureEightT₁, figureEightT₂, hT, hT, ← ENNReal.ofReal_add
    QOU.Knot.Cl_2_pi_div_three_pos.le QOU.Knot.Cl_2_pi_div_three_pos.le,
    QOU.Knot.FigureEightVolume.VOL_4_1]
  ring_nf

/-! ## §3 — `5₂` -/

/-- The `5₂` relator `W x W⁻¹ y⁻¹`, `W = x y x⁻¹ y⁻¹ x y`. -/
def fiveTwoRelator : FreeGroup (Fin 2) :=
  let x := FreeGroup.of (0 : Fin 2)
  let y := FreeGroup.of (1 : Fin 2)
  let W := x * y * x⁻¹ * y⁻¹ * x * y
  W * x * W⁻¹ * y⁻¹

/-- **The `5₂` knot group.** -/
abbrev fiveTwoKnotGroup := PresentedGroup ({fiveTwoRelator} : Set (FreeGroup (Fin 2)))

/-- **Riley's holonomy of `5₂`** at a root `u` of `u³ − u² + 2u − 1`. -/
noncomputable def rileyHolonomy₅₂ {u : ℂ} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    fiveTwoKnotGroup →* SL2C :=
  PresentedGroup.toGroup (f := rileyGens u) (by
    intro r hr
    rw [Set.mem_singleton_iff] at hr
    subst hr
    simp only [fiveTwoRelator, map_mul, map_inv, FreeGroup.lift_apply_of, rileyGens]
    exact relator_eq_one (fiveTwo_relation_SL hu))

/-- **Riley's group `Γ₅₂(u) ≤ SL(2, ℂ)`.** -/
noncomputable def rileyGroup₅₂ {u : ℂ} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) : Subgroup SL2C :=
  (rileyHolonomy₅₂ hu).range

instance {u : ℂ} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) : Countable (rileyGroup₅₂ hu) := by
  haveI := countable_presentedGroup ({fiveTwoRelator} : Set (FreeGroup (Fin 2)))
  have : Countable (Set.range (rileyHolonomy₅₂ hu)) := (Set.countable_range _).to_subtype
  exact this

open QOU.Knot.FiveTwoVolume in
/-- **The three dihedral angles of the `5₂` shape are acute.** -/
theorem fiveTwoShape_acute :
    tetAngle₁ fiveTwoShape < Real.pi / 2 ∧ tetAngle₂ fiveTwoShape < Real.pi / 2 ∧
      tetAngle₃ fiveTwoShape < Real.pi / 2 := by
  set S := saddle
  have hre : 2 * fiveTwoShape.re = 2 - S.t := S.two_re
  have ht0 := S.ht0
  have ht1 := S.ht1
  have hns : Complex.normSq fiveTwoShape * S.t = 1 := by
    have h := congrArg Complex.re S.hprod
    rw [Complex.mul_conj] at h
    simpa [Complex.ofReal_mul] using h
  have hz : fiveTwoShape ≠ 0 := S.ne_zero
  have hnpos : 0 < Complex.normSq fiveTwoShape := Complex.normSq_pos.mpr hz
  refine ⟨?_, ?_, ?_⟩
  · unfold tetAngle₁
    exact Complex.arg_lt_pi_div_two_iff.mpr (Or.inl (by linarith))
  · unfold tetAngle₂
    refine Complex.arg_lt_pi_div_two_iff.mpr (Or.inl ?_)
    rw [one_div, Complex.inv_re]
    apply div_pos
    · simp; linarith
    · exact Complex.normSq_pos.mpr S.one_sub_ne_zero
  · unfold tetAngle₃
    refine Complex.arg_lt_pi_div_two_iff.mpr (Or.inl ?_)
    rw [Complex.sub_re, Complex.one_re, one_div, Complex.inv_re, sub_pos,
      div_lt_one hnpos]
    -- `Re y₁ = 1 − t/2 < 1 < 1/t = |y₁|²`
    have : 1 < Complex.normSq fiveTwoShape := by
      by_contra hle
      push_neg at hle
      nlinarith
    linarith

/-- **The named hypothesis for `5₂`**: three placed ideal tetrahedra of shape `y₁`,
overlapping in null sets, form a fundamental domain for Riley's group. No instance. -/
class FiveTwoFundamentalDomain {u : ℂ} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) : Prop where
  exists_domain : ∃ (g : Fin 3 → SL2C) (t : Fin 3 → ℝ),
    (Pairwise fun i j => AEDisjoint hypVolume
      (placedShapeTet (g i) (t i) QOU.Knot.FiveTwoVolume.fiveTwoShape)
      (placedShapeTet (g j) (t j) QOU.Knot.FiveTwoVolume.fiveTwoShape)) ∧
    IsFundamentalDomain (rileyGroup₅₂ hu)
      (⋃ i, placedShapeTet (g i) (t i) QOU.Knot.FiveTwoVolume.fiveTwoShape) hypVolume

open QOU.Knot.FiveTwoVolume in
/-- **`Vol(5₂)`, conditional on the named fundamental domain.** The volume of
`H³/rileyGroup₅₂` is `VOL_5_2 = 3 D(y₁)`. -/
theorem quotientVolume_fiveTwo {u : ℂ} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0)
    [h : FiveTwoFundamentalDomain hu] :
    quotientVolume (rileyGroup₅₂ hu) = ENNReal.ofReal VOL_5_2 := by
  obtain ⟨g, t, hdisj, hD⟩ := h.exists_domain
  obtain ⟨h1, h2, h3⟩ := fiveTwoShape_acute
  rw [quotientVolume_eq_sum_D (rileyGroup₅₂ hu) g t (fun _ => fiveTwoShape)
    (fun _ => fiveTwoShape_im_pos) (fun _ => h1) (fun _ => h2) (fun _ => h3) hdisj hD]
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, VOL_5_2, nsmul_eq_mul,
    ENNReal.ofReal_mul (by norm_num)]
  norm_num

open QOU.Knot.FiveTwoVolume in
/-- **`FiveTwoTriangulation` with `vol` given a referent.** Under the named fundamental
domain hypothesis, the corpus's class `FiveTwoTriangulation y₁ vol` holds with `vol` the
hyperbolic volume of `H³/rileyGroup₅₂` — no longer a free real. -/
theorem fiveTwoTriangulation_quotientVolume {u : ℂ} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0)
    [FiveTwoFundamentalDomain hu] :
    FiveTwoTriangulation fiveTwoShape (quotientVolume (rileyGroup₅₂ hu)).toReal where
  shape_im_pos := fiveTwoShape_im_pos
  shape_root := by
    have := fiveTwoShape_cubic
    simp only [fiveTwoSaddleCubic]
    linear_combination this
  vol_eq_three_D := by
    rw [quotientVolume_fiveTwo hu, ENNReal.toReal_ofReal]
    · rfl
    · exact mul_nonneg (by norm_num)
        (QOU.Archimedean.BlochWignerNonneg.blochWigner_lob_nonneg fiveTwoShape_im_pos)

end QOU.Archimedean.KnotComplementVolume
