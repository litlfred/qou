import Mathlib.MeasureTheory.Group.FundamentalDomain
import QOU.Transcendental.MassTheory.HyperbolicMobiusAction
import QOU.Transcendental.MassTheory.IdealTetVolumeChimneyBridge
import QOU.Transcendental.MassTheory.HyperbolicQuotient

/-!
# The hyperbolic volume of `H³/Γ`

Bean `qou-b84o` parked `Vol(5₂)` because Lean had no **definition** of the hyperbolic
volume of a 3-manifold, only of a triangulation (`IdealTriangulation.volume = Σ D(zᵢ)`).
This file gives one, for every manifold of the form `H³/Γ` with `Γ` a countable subgroup
of `SL(2, ℂ)` — which, by the uniformization of complete hyperbolic 3-manifolds, is every
orientable one (Thurston; Ratcliffe §8), cusped knot complements included.

**The definition.** `SL(2, ℂ)` acts on `Fin 3 → ℝ` by the Poincaré extension on `H³` and
by the identity off it (`mobiusAction`; the action of
`QOU.Transcendental.MassTheory.HyperbolicMobiusAction`). For a countable `Γ ≤ SL(2, ℂ)`,

    quotientVolume Γ  :=  MeasureTheory.covolume Γ (Fin 3 → ℝ) hypVolume,

Mathlib's covolume: the `hypVolume` of a fundamental domain for `Γ`, `0` if `Γ` has none.

* `smulInvariantMeasure` — `Γ` preserves `hypVolume`. Discharged by
  `hypVolume_poincareExt_image` (the whole of `SL(2, ℂ)` preserves it), not assumed.
* `hypVolume_eq_of_isFundamentalDomain` — **any two fundamental domains have the same
  volume** (`IsFundamentalDomain.measure_eq`), so the definition does not depend on a
  choice; `quotientVolume_eq` — the covolume IS that common value.
* `quotientVolume_eq_sum` — if the fundamental domain is a finite union of pieces that
  overlap only in null sets, the volume is the sum of the pieces' volumes.
* `hypVolume_placedIdealTet`, `quotientVolume_eq_sum_lob`, `quotientVolume_eq_sum_D` —
  **the bridge to the triangulation volume**: an ideal tetrahedron placed in `H³` by an
  element of `SL(2, ℂ)` (the image of Milnor's normalized chimney) has volume
  `Λ(α) + Λ(β) + Λ(γ)` (Milnor, `OrthoschemeTiling.hypVolume_chimney_inscribedTriangle`),
  equal to `D(z)` for an acute shape `z` (`IdealTetVolumeChimneyBridge`). So a fundamental
  domain made of placed ideal tetrahedra gives `Vol(H³/Γ) = Σ Λ-sums = Σ D(zᵢ)`.
* `isFundamentalDomain_slab`, `quotientVolume_parabolicZ` — **non-vacuity**: the rank-1
  parabolic group `{T(n) : n ∈ ℤ}` has the unit slab as a fundamental domain, so the
  hypotheses of the theorems above are satisfiable.

**What is NOT here.** That a given knot complement is `H³/Γ` for a given `Γ` (Riley,
Thurston), Mostow rigidity (that the number depends on the manifold only), and the
statement that a specific union of tetrahedra is a fundamental domain (Poincaré's
polyhedron theorem). The knot-specific statements, conditional on the last of these as a
named hypothesis, are in `QOU.Transcendental.MassTheory.KnotComplementVolume`.

Archimedean (ℝ, ℂ): Lebesgue measure, fundamental domains, `Λ` — §7c.

No `sorry`, no axiom, no empirical input.

-- Ref: [ratcliffe] §6.6 (fundamental domains), §8.1 (`H³/Γ`), §11.2 (Poincaré's theorem)
-- Ref: [thurston1978] Ch. 6–7 (volume of hyperbolic 3-manifolds; ideal triangulations)
-- Ref: [milnor1982] (the volume of an ideal tetrahedron)
-/

namespace QOU.Archimedean.HyperbolicManifoldVolume

open MeasureTheory Set
open scoped Pointwise
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- `SL(2, ℂ)`. -/
abbrev SL2C := Matrix.SpecialLinearGroup (Fin 2) ℂ

/-! ## §1 — the action of `SL(2, ℂ)` on `Fin 3 → ℝ` -/

/-- The Poincaré extension on `H³`, the identity off it. -/
noncomputable def mobiusSMul (g : SL2C) (p : Fin 3 → ℝ) : Fin 3 → ℝ :=
  if 0 < p 2 then poincareExt (g : Matrix (Fin 2) (Fin 2) ℂ) p else p

theorem mobiusSMul_of_mem {g : SL2C} {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) :
    mobiusSMul g p = poincareExt g p := if_pos hp

theorem mobiusSMul_of_not_mem {g : SL2C} {p : Fin 3 → ℝ} (hp : p ∉ upperHalfSpace) :
    mobiusSMul g p = p := if_neg hp

theorem mobiusSMul_mem_iff (g : SL2C) (p : Fin 3 → ℝ) :
    mobiusSMul g p ∈ upperHalfSpace ↔ p ∈ upperHalfSpace := by
  by_cases hp : p ∈ upperHalfSpace
  · rw [mobiusSMul_of_mem hp]; exact iff_of_true (poincareExt_mapsTo g.2 hp) hp
  · rw [mobiusSMul_of_not_mem hp]

/-- **`SL(2, ℂ)` acts on `Fin 3 → ℝ`** by the Poincaré extension on `H³`. -/
noncomputable def mobiusAction : MulAction SL2C (Fin 3 → ℝ) where
  smul := mobiusSMul
  one_smul p := by
    show mobiusSMul 1 p = p
    by_cases hp : p ∈ upperHalfSpace
    · rw [mobiusSMul_of_mem hp, Matrix.SpecialLinearGroup.coe_one, poincareExt_one]
    · exact mobiusSMul_of_not_mem hp
  mul_smul g h p := by
    show mobiusSMul (g * h) p = mobiusSMul g (mobiusSMul h p)
    by_cases hp : p ∈ upperHalfSpace
    · rw [mobiusSMul_of_mem hp, mobiusSMul_of_mem hp, mobiusSMul_of_mem
        (poincareExt_mapsTo h.2 hp), Matrix.SpecialLinearGroup.coe_mul,
        poincareExt_mul g.2 h.2 hp]
    · rw [mobiusSMul_of_not_mem hp, mobiusSMul_of_not_mem hp, mobiusSMul_of_not_mem hp]

attribute [local instance] mobiusAction

theorem smul_def (g : SL2C) (p : Fin 3 → ℝ) : g • p = mobiusSMul g p := rfl

theorem measurable_smul (g : SL2C) : Measurable fun p : Fin 3 → ℝ => g • p := by
  classical
  have hiso := isVolumeIsometry_poincareExt g.2
  have hEq : (fun p : Fin 3 → ℝ => g • p) =
      upperHalfSpace.piecewise (poincareExt (g : Matrix (Fin 2) (Fin 2) ℂ)) id := by
    funext p
    by_cases hp : p ∈ upperHalfSpace
    · rw [piecewise_eq_of_mem _ _ _ hp, smul_def, mobiusSMul_of_mem hp]
    · rw [piecewise_eq_of_notMem _ _ _ hp, smul_def, mobiusSMul_of_not_mem hp]; rfl
  rw [hEq]
  exact hiso.continuousOn.measurable_piecewise continuousOn_id measurableSet_upperHalfSpace

/-- `g • A ∩ H³ = poincareExt g '' (A ∩ H³)`. -/
theorem smul_set_inter (g : SL2C) (A : Set (Fin 3 → ℝ)) :
    (g • A) ∩ upperHalfSpace = poincareExt (g : Matrix (Fin 2) (Fin 2) ℂ) '' (A ∩ upperHalfSpace) := by
  ext q
  constructor
  · rintro ⟨⟨p, hpA, rfl⟩, hq⟩
    have hp : p ∈ upperHalfSpace := (mobiusSMul_mem_iff g p).mp hq
    exact ⟨p, ⟨hpA, hp⟩, (mobiusSMul_of_mem hp).symm⟩
  · rintro ⟨p, ⟨hpA, hp⟩, rfl⟩
    exact ⟨⟨p, hpA, mobiusSMul_of_mem hp⟩, poincareExt_mapsTo g.2 hp⟩

/-- **`SL(2, ℂ)` preserves `hypVolume`** in the sense Mathlib's fundamental-domain theory
consumes: preimages of measurable sets have the same volume. -/
theorem hypVolume_preimage_smul (g : SL2C) {A : Set (Fin 3 → ℝ)} (hA : MeasurableSet A) :
    hypVolume ((fun p => g • p) ⁻¹' A) = hypVolume A := by
  rw [Set.preimage_smul, ← measure_inter_conull hypVolume_compl_eq_zero, smul_set_inter,
    hypVolume_poincareExt_image (g⁻¹).2 (hA.inter measurableSet_upperHalfSpace)
      inter_subset_right, measure_inter_conull hypVolume_compl_eq_zero]

/-! ## §2 — a countable subgroup, its fundamental domains and its covolume -/

variable (Γ : Subgroup SL2C)

/-- The discrete σ-algebra on a subgroup (a Kleinian group is discrete). -/
instance instMeasurableSpace : MeasurableSpace Γ := ⊤

instance : DiscreteMeasurableSpace Γ := ⟨fun _ => MeasurableSpace.measurableSet_top⟩

instance instMeasurableSMul : MeasurableSMul Γ (Fin 3 → ℝ) where
  measurable_const_smul g := measurable_smul (g : SL2C)
  measurable_smul_const _ := Measurable.of_discrete

instance instSMulInvariantMeasure : SMulInvariantMeasure Γ (Fin 3 → ℝ) hypVolume where
  measure_preimage_smul g _ hA := hypVolume_preimage_smul (g : SL2C) hA

/-- **The hyperbolic volume of `H³/Γ`**: the `hypVolume` of a fundamental domain for `Γ`
(Mathlib's `covolume`; `0` if there is none). -/
noncomputable def quotientVolume : ENNReal := covolume Γ (Fin 3 → ℝ) hypVolume

/-- **Well-definedness.** Any two fundamental domains for a countable `Γ` have the same
hyperbolic volume. -/
theorem hypVolume_eq_of_isFundamentalDomain [Countable Γ] {D₁ D₂ : Set (Fin 3 → ℝ)}
    (h₁ : IsFundamentalDomain Γ D₁ hypVolume) (h₂ : IsFundamentalDomain Γ D₂ hypVolume) :
    hypVolume D₁ = hypVolume D₂ :=
  h₁.measure_eq h₂

/-- **The quotient volume is the volume of any fundamental domain.** -/
theorem quotientVolume_eq [Countable Γ] {D : Set (Fin 3 → ℝ)}
    (hD : IsFundamentalDomain Γ D hypVolume) : quotientVolume Γ = hypVolume D :=
  hD.covolume_eq_volume hypVolume

/-- **A fundamental domain cut into finitely many pieces.** If the pieces are
null-measurable and overlap only in null sets, the quotient volume is the sum of their
volumes. -/
theorem quotientVolume_eq_sum [Countable Γ] {ι : Type*} [Fintype ι] (P : ι → Set (Fin 3 → ℝ))
    (hP : ∀ i, NullMeasurableSet (P i) hypVolume)
    (hdisj : Pairwise fun i j => AEDisjoint hypVolume (P i) (P j))
    (hD : IsFundamentalDomain Γ (⋃ i, P i) hypVolume) :
    quotientVolume Γ = ∑ i, hypVolume (P i) := by
  rw [quotientVolume_eq Γ hD, measure_iUnion₀ hdisj hP, tsum_fintype]

/-! ## §3 — ideal tetrahedra placed in `H³` -/

theorem chimney_subset_upperHalfSpace (T : Set (ℝ × ℝ)) (R : ℝ) :
    chimney T R ⊆ upperHalfSpace := fun _ hp =>
  lt_of_le_of_lt (Real.sqrt_nonneg _) hp.2

/-- **An ideal tetrahedron placed by `g ∈ SL(2, ℂ)`**: the image under the Poincaré
extension of `g` of Milnor's normalized ideal tetrahedron with vertex `∞` and dihedral
angles `(α, β, γ)` — the chimney over the triangle inscribed in the unit circle
(`IdealTetEqChimney.idealTet_eq_chimney` identifies that chimney with the ideal
tetrahedron with those four vertices). Every ideal tetrahedron arises this way, since
`SL(2, ℂ)` is transitive on triples of points at infinity. -/
noncomputable def placedIdealTet (g : SL2C) (t α β γ : ℝ) : Set (Fin 3 → ℝ) :=
  poincareExt (g : Matrix (Fin 2) (Fin 2) ℂ) '' chimney (inscribedTriangle 1 t α β γ) 1

theorem measurableSet_placedIdealTet (g : SL2C) (t α β γ : ℝ) :
    MeasurableSet (placedIdealTet g t α β γ) :=
  (isVolumeIsometry_poincareExt g.2).measurableSet_image
    (measurableSet_chimney (measurableSet_inscribedTriangle 1 t α β γ) 1)
    (chimney_subset_upperHalfSpace _ _)

/-- **Milnor's formula for a placed ideal tetrahedron.** Its hyperbolic volume is
`Λ(α) + Λ(β) + Λ(γ)`, by `SL(2, ℂ)`-invariance and
`OrthoschemeTiling.hypVolume_chimney_inscribedTriangle`. -/
theorem hypVolume_placedIdealTet (g : SL2C) (t : ℝ) {α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ0 : 0 < γ)
    (hα : α < Real.pi / 2) (hβ : β < Real.pi / 2) (hγ : γ < Real.pi / 2)
    (hsum : α + β + γ = Real.pi) :
    hypVolume (placedIdealTet g t α β γ) = ENNReal.ofReal (Lob α + Lob β + Lob γ) := by
  rw [placedIdealTet, hypVolume_poincareExt_image g.2
    (measurableSet_chimney (measurableSet_inscribedTriangle 1 t α β γ) 1)
    (chimney_subset_upperHalfSpace _ _)]
  exact hypVolume_chimney_inscribedTriangle one_pos hα0 hβ0 hγ0 hα hβ hγ hsum

/-- The ideal tetrahedron of shape `z` (dihedral angles `arg z`, `arg 1/(1−z)`,
`arg (1 − 1/z)`), placed by `g`. -/
noncomputable def placedShapeTet (g : SL2C) (t : ℝ) (z : ℂ) : Set (Fin 3 → ℝ) :=
  placedIdealTet g t (tetAngle₁ z) (tetAngle₂ z) (tetAngle₃ z)

/-- **A placed ideal tetrahedron of acute shape `z` has volume `D(z)`** (Bloch–Wigner). -/
theorem hypVolume_placedShapeTet (g : SL2C) (t : ℝ) {z : ℂ} (hz : 0 < z.im)
    (hα : tetAngle₁ z < Real.pi / 2) (hβ : tetAngle₂ z < Real.pi / 2)
    (hγ : tetAngle₃ z < Real.pi / 2) :
    hypVolume (placedShapeTet g t z) = ENNReal.ofReal (BlochWigner_lob z) := by
  rw [placedShapeTet, placedIdealTet, hypVolume_poincareExt_image g.2
    (measurableSet_chimney (measurableSet_inscribedTriangle 1 t _ _ _) 1)
    (chimney_subset_upperHalfSpace _ _)]
  exact QOU.Archimedean.IdealTetVolumeChimneyBridge.blochWigner_lob_eq_hypVolume_chimney
    z t hz hα hβ hγ

/-- **Volume of `H³/Γ` from an ideal-tetrahedron fundamental domain (Milnor form).** If
finitely many placed ideal tetrahedra, with acute angles summing to `π`, overlap only in
null sets and their union is a fundamental domain for `Γ`, then
`Vol(H³/Γ) = Σᵢ (Λ(αᵢ) + Λ(βᵢ) + Λ(γᵢ))` (each summand read in `ℝ≥0∞`). -/
theorem quotientVolume_eq_sum_lob [Countable Γ] {ι : Type*} [Fintype ι]
    (g : ι → SL2C) (t α β γ : ι → ℝ)
    (hα0 : ∀ i, 0 < α i) (hβ0 : ∀ i, 0 < β i) (hγ0 : ∀ i, 0 < γ i)
    (hα : ∀ i, α i < Real.pi / 2) (hβ : ∀ i, β i < Real.pi / 2) (hγ : ∀ i, γ i < Real.pi / 2)
    (hsum : ∀ i, α i + β i + γ i = Real.pi)
    (hdisj : Pairwise fun i j => AEDisjoint hypVolume
      (placedIdealTet (g i) (t i) (α i) (β i) (γ i)) (placedIdealTet (g j) (t j) (α j) (β j) (γ j)))
    (hD : IsFundamentalDomain Γ (⋃ i, placedIdealTet (g i) (t i) (α i) (β i) (γ i)) hypVolume) :
    quotientVolume Γ = ∑ i, ENNReal.ofReal (Lob (α i) + Lob (β i) + Lob (γ i)) := by
  rw [quotientVolume_eq_sum Γ _ (fun i => (measurableSet_placedIdealTet _ _ _ _ _).nullMeasurableSet)
    hdisj hD]
  exact Finset.sum_congr rfl fun i _ =>
    hypVolume_placedIdealTet (g i) (t i) (hα0 i) (hβ0 i) (hγ0 i) (hα i) (hβ i) (hγ i) (hsum i)

/-- **Volume of `H³/Γ` from an ideal-tetrahedron fundamental domain (Bloch–Wigner form).**
`Vol(H³/Γ) = Σᵢ D(zᵢ)` when the fundamental domain is a union of placed ideal tetrahedra
of acute shapes `zᵢ`, overlapping only in null sets. -/
theorem quotientVolume_eq_sum_D [Countable Γ] {ι : Type*} [Fintype ι]
    (g : ι → SL2C) (t : ι → ℝ) (z : ι → ℂ) (hz : ∀ i, 0 < (z i).im)
    (hα : ∀ i, tetAngle₁ (z i) < Real.pi / 2) (hβ : ∀ i, tetAngle₂ (z i) < Real.pi / 2)
    (hγ : ∀ i, tetAngle₃ (z i) < Real.pi / 2)
    (hdisj : Pairwise fun i j => AEDisjoint hypVolume
      (placedShapeTet (g i) (t i) (z i)) (placedShapeTet (g j) (t j) (z j)))
    (hD : IsFundamentalDomain Γ (⋃ i, placedShapeTet (g i) (t i) (z i)) hypVolume) :
    quotientVolume Γ = ∑ i, ENNReal.ofReal (BlochWigner_lob (z i)) := by
  rw [quotientVolume_eq_sum Γ _ (fun i => (measurableSet_placedIdealTet _ _ _ _ _).nullMeasurableSet)
    hdisj hD]
  exact Finset.sum_congr rfl fun i _ =>
    hypVolume_placedShapeTet (g i) (t i) (hz i) (hα i) (hβ i) (hγ i)


/-! ## §4 — non-vacuity: the rank-1 parabolic group and its slab

The theorems above are conditional on a fundamental domain. This section exhibits one,
for the group of parabolic translations `T(n) : w ↦ w + n`, `n ∈ ℤ`, so that the
hypotheses are known to be satisfiable. (The resulting quotient is a rank-1 cusp, not a
finite-volume manifold; its volume is not computed here.) -/

/-- `n ↦ T(n)`, a homomorphism `ℤ → SL(2, ℂ)`. -/
noncomputable def parabolicZ : Multiplicative ℤ →* SL2C where
  toFun n := ⟨translation ((Multiplicative.toAdd n : ℤ) : ℂ), det_translation _⟩
  map_one' := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [translation]
  map_mul' a b := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [translation, Matrix.mul_apply, Fin.sum_univ_two, add_comm]

/-- The parabolic group `{T(n) : n ∈ ℤ}`. -/
noncomputable def parabolicGroup : Subgroup SL2C := parabolicZ.range

instance : Countable parabolicGroup := by
  haveI : Countable (Multiplicative ℤ) := inferInstanceAs (Countable ℤ)
  have : Countable (Set.range parabolicZ) := (Set.countable_range _).to_subtype
  exact this

theorem parabolicZ_smul (n : Multiplicative ℤ) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) :
    parabolicZ n • p = horiz ((Multiplicative.toAdd n : ℤ) : ℂ) + p := by
  rw [smul_def, mobiusSMul_of_mem hp]
  show poincareExt (translation _) p = _
  rw [poincareExt_translation]

theorem parabolicZ_smul_zero (n : Multiplicative ℤ) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) :
    (parabolicZ n • p) 0 = (Multiplicative.toAdd n : ℤ) + p 0 := by
  rw [parabolicZ_smul n hp]; simp [horiz]

/-- **The unit slab `0 ≤ x < 1` is a fundamental domain for the parabolic group.** -/
theorem isFundamentalDomain_slab :
    IsFundamentalDomain parabolicGroup QOU.Archimedean.HyperbolicQuotient.slab hypVolume where
  nullMeasurableSet := QOU.Archimedean.HyperbolicQuotient.measurableSet_slab.nullMeasurableSet
  ae_covers := by
    have hae : ∀ᵐ x ∂hypVolume, x ∈ upperHalfSpace :=
      measure_eq_zero_iff_ae_notMem.mp hypVolume_compl_eq_zero |>.mono fun x hx => by
        simpa using hx
    filter_upwards [hae] with x hx
    refine ⟨⟨parabolicZ (Multiplicative.ofAdd (-⌊x 0⌋)), ⟨_, rfl⟩⟩, ?_⟩
    show (parabolicZ (Multiplicative.ofAdd (-⌊x 0⌋)) • x) 0 ∈ Set.Ico (0 : ℝ) 1
    rw [parabolicZ_smul_zero _ hx]
    simp only [toAdd_ofAdd, Int.cast_neg, Set.mem_Ico]
    constructor
    · linarith [Int.floor_le (x 0)]
    · linarith [Int.lt_floor_add_one (x 0)]
  aedisjoint := by
    rintro ⟨g, m, rfl⟩ ⟨h, n, rfl⟩ hgh
    refine measure_mono_null ?_ hypVolume_compl_eq_zero
    rintro q ⟨⟨p₁, hp₁, hq₁⟩, ⟨p₂, hp₂, hq₂⟩⟩ hq
    apply hgh
    have hq₁' : (parabolicZ m) • p₁ = q := hq₁
    have hq₂' : (parabolicZ n) • p₂ = q := hq₂
    have h₁ : p₁ ∈ upperHalfSpace := (mobiusSMul_mem_iff _ _).mp (hq₁' ▸ hq)
    have h₂ : p₂ ∈ upperHalfSpace := (mobiusSMul_mem_iff _ _).mp (hq₂' ▸ hq)
    have e₁ := parabolicZ_smul_zero m h₁
    have e₂ := parabolicZ_smul_zero n h₂
    rw [hq₁'] at e₁; rw [hq₂'] at e₂
    have s₁ : p₁ 0 ∈ Set.Ico (0 : ℝ) 1 := hp₁
    have s₂ : p₂ 0 ∈ Set.Ico (0 : ℝ) 1 := hp₂
    have hmn : (Multiplicative.toAdd m : ℤ) = Multiplicative.toAdd n := by
      have hlt : ((Multiplicative.toAdd m : ℤ) : ℝ) < (Multiplicative.toAdd n : ℤ) + 1 := by
        linarith [s₁.1, s₂.2]
      have hgt : ((Multiplicative.toAdd n : ℤ) : ℝ) < (Multiplicative.toAdd m : ℤ) + 1 := by
        linarith [s₁.2, s₂.1]
      have a : (Multiplicative.toAdd m : ℤ) < Multiplicative.toAdd n + 1 := by exact_mod_cast hlt
      have b : (Multiplicative.toAdd n : ℤ) < Multiplicative.toAdd m + 1 := by exact_mod_cast hgt
      omega
    have : m = n := hmn
    subst this; rfl

/-- **Non-vacuity.** The quotient volume of `H³/{T(n)}` is computed by the slab: the
definition applies to an exhibited group with an exhibited fundamental domain. -/
theorem quotientVolume_parabolicGroup :
    quotientVolume parabolicGroup = hypVolume QOU.Archimedean.HyperbolicQuotient.slab :=
  quotientVolume_eq parabolicGroup isFundamentalDomain_slab

end QOU.Archimedean.HyperbolicManifoldVolume
