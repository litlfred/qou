import QOU.Observations.ConnectorVol41Chain
import QOU.Transcendental.Observations.LayeredRLSliceMax
import QOU.Transcendental.Observations.MappingTorusHomeomorph
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume

/-!
# Transcendental Casson–Rivin Volume Layer of `ConnectorVol41Chain` (`Vol(4₁) = 2·Cl₂(π/3)`)

Isolates the `Real.pi` / `Lob(π/3)` / `Cl₂(π/3)` Casson–Rivin volume maximisation and
`PuncturedTorusBundleCitations` behind `QOU/Transcendental/` (`qou-dk7p`), building on the
purely algebraic `B₃` and `SL(2, ℤ)` core in `QOU.Observations.ConnectorVol41Chain`.

Status of the topological inputs of `PuncturedTorusBundleCitations`:

* (C1) conjugate monodromies give the same bundle: **proved**
  (`QOU.Observations.MappingTori.mappingTorus_invariant_conj`, for the mapping torus of any
  continuous group action on the fibre). A `bundle` that is a homeomorphism invariant of the
  mapping torus needs no `bundle_conj` input (`PuncturedTorusBundleCitations.ofInvariant`).
* (C2) the `RL` bundle is `S³ ∖ 4₁`: cited.
* (C3) the layered triangulation: its gluing data is **computed and proved** to be the `m004`
  gluing up to relabelling (`QOU.Observations.LayeredTriangulation.layeredExp_RL_relabel`,
  carried to the angle slices by `layeredRL_slice_max`); what stays cited is only that the
  layered complex triangulates its bundle (`triangulates_layered_RL`).
* (C5) Casson–Rivin: cited.

-- Ref: [gueritaud2006] F. Guéritaud, Geom. Topol. 10 (2006) 1239-1284
-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, Thm 1.2
-- Ref: [thurston1978] Ch. 4
-/

namespace QOU.Observations.ConnectorVol41Chain

open Matrix QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice QOU.MathlibExt

theorem m004GluingData_exp_eq_m004Exp : m004GluingData.exp = m004Exp := rfl

/-! ### The `m004` volume maximum -/

/-- `6 Λ(π/3) = 2·Cl₂(π/3)`. -/
theorem six_Lob_pi_div_three :
    6 * BlochWignerLobachevsky.Lob (Real.pi / 3) = 2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) := by
  have h := BlochWignerLobachevsky.three_Lob_pi_div_three
  unfold BlochWignerLobachevsky.Lob
  linarith

/-- The regular structure maximises the Casson–Rivin functional on the `m004` slice
(non-strict form, every feasible point). -/
theorem m004_reg_is_max {θ : Fin 2 → Fin 3 → ℝ}
    (hθ : θ ∈ posTriangulationAngles 2 ∩
      (gluingAngleAffineSlice m004GluingData : Set (Fin 2 → Fin 3 → ℝ))) :
    cassonRivinVolume θ ≤ cassonRivinVolume m004RegAngles := by
  by_cases h : θ = m004RegAngles
  · rw [h]
  · exact (m004_regular_strict_global_maximizer hθ h).le

/-- Every maximiser on the `m004` slice is the regular structure, and the maximum is
`2·Cl₂(π/3) = VOL_4_1`. -/
theorem m004_max_value {θ : Fin 2 → Fin 3 → ℝ}
    (hθ : θ ∈ posTriangulationAngles 2 ∩
      (gluingAngleAffineSlice m004GluingData : Set (Fin 2 → Fin 3 → ℝ)))
    (hmax : ∀ θ' ∈ posTriangulationAngles 2 ∩
      (gluingAngleAffineSlice m004GluingData : Set (Fin 2 → Fin 3 → ℝ)),
        cassonRivinVolume θ' ≤ cassonRivinVolume θ) :
    θ = m004RegAngles ∧ cassonRivinVolume θ = 2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) := by
  have hreg : θ = m004RegAngles := by
    by_contra hne
    have hlt := m004_regular_strict_global_maximizer hθ hne
    have hle := hmax _ m004RegAngles_mem
    linarith
  refine ⟨hreg, ?_⟩
  rw [hreg, cassonRivinVolume_m004RegAngles, six_Lob_pi_div_three]

theorem m004_max_eq_VOL_4_1 :
    cassonRivinVolume m004RegAngles = QOU.Knot.FigureEightVolume.VOL_4_1 := by
  rw [cassonRivinVolume_m004RegAngles, six_Lob_pi_div_three]; rfl

open QOU.Observations.LayeredTriangulation (LR RL_isConj_LR)

/-! ### Cited topology, as named hypotheses -/

/-- The topological inputs of the chain, each a named hypothesis citing its source. -/
structure PuncturedTorusBundleCitations (M : Type*) where
  bundle : SpecialLinearGroup (Fin 2) ℤ → M
  fig8 : M
  vol : M → ℝ
  Triangulates : ∀ {n e : ℕ}, GluingData n e → M → Prop
  /-- (C1) Bundles of conjugate monodromies coincide. **Proved**: mapping tori of conjugate
  monodromies are homeomorphic (`QOU.Observations.MappingTori.mappingTorus_invariant_conj`), so
  any `bundle` that is a homeomorphism invariant satisfies this field
  (`PuncturedTorusBundleCitations.ofInvariant`). It stays a field so that the abstract
  non-vacuity models below can be checked. -/
  bundle_conj : ∀ A P : SpecialLinearGroup (Fin 2) ℤ, bundle (P * A * P⁻¹) = bundle A
  /-- Cited result: the bundle with monodromy `RL` is `S³ ∖ 4₁`.
  Locator: [gueritaud2006] App. B, proof of Thm B.1, p. 1278. -/
  bundle_RL_fig8 : bundle RL = fig8
  /-- (C3) Cited result, narrowed: the Floyd–Hatcher layered complex of the word `RL` is an
  ideal triangulation of the bundle of its closing map `LR`. Its gluing data is not cited: it is
  computed by `layeredExp` and proved to be the `m004` gluing (`layeredExp_RL_relabel`), and
  its face pairings are checked (`layer_RL_facesMatch`), so the edge classes are the slope
  classes. What is cited is that the face-paired complex is homeomorphic to the bundle.
  Locator: [gueritaud2006] §3.2, p. 1243-1244. -/
  triangulates_layered_RL : Triangulates layeredRLGluingData (bundle LR)
  /-- Cited result (Casson–Rivin): a positive angle structure maximising the volume functional is
  the complete hyperbolic structure, and the hyperbolic volume is that maximum.
  Locator: [futer-gueritaud-angled] Thm 1.2; [gueritaud2006] proof of Thm B.1; [rivin1994]. -/
  casson_rivin : ∀ {n e : ℕ} (G : GluingData n e) (m : M) (θ : Fin n → Fin 3 → ℝ),
    Triangulates G m →
    θ ∈ posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)) →
    (∀ θ' ∈ posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)),
      cassonRivinVolume θ' ≤ cassonRivinVolume θ) →
    vol m = cassonRivinVolume θ

namespace PuncturedTorusBundleCitations

variable {M : Type*} (C : PuncturedTorusBundleCitations M)

/-- Bundles of conjugate monodromies coincide. -/
theorem bundle_eq_of_isConj {A B : SpecialLinearGroup (Fin 2) ℤ} (h : IsConj A B) :
    C.bundle B = C.bundle A := by
  obtain ⟨P, hP⟩ := isConj_iff.mp h
  rw [← hP, C.bundle_conj]

/-- `vol (bundle RL) = 2·Cl₂(π/3)`, from (C1) + (C3) + (C5) + the proved maximum on the layered
`RL` slice. -/
theorem vol_bundle_RL :
    C.vol (C.bundle RL) = 2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) := by
  rw [← C.bundle_eq_of_isConj RL_isConj_LR,
    C.casson_rivin layeredRLGluingData _ m004RegAngles C.triangulates_layered_RL
      layeredRL_slice_max.1 layeredRL_slice_max.2,
    cassonRivinVolume_m004RegAngles, six_Lob_pi_div_three]

/-- **The connecting braid `g = μ e⁻¹` has bundle volume `2·Cl₂(π/3) = Vol(4₁)`**,
conditional on the cited (C1)-(C3). -/
theorem vol_bundle_g :
    C.vol (C.bundle (ρ g)) = 2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) := by
  rw [C.bundle_eq_of_isConj rho_g_isConj_RL, C.vol_bundle_RL]

theorem vol_bundle_g_eq_VOL_4_1 :
    C.vol (C.bundle (ρ g)) = QOU.Knot.FigureEightVolume.VOL_4_1 := C.vol_bundle_g

/-- The same for `g⁻¹ = e μ⁻¹`. -/
theorem vol_bundle_g_inv :
    C.vol (C.bundle (ρ g⁻¹)) = 2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) := by
  rw [C.bundle_eq_of_isConj rho_g_inv_isConj_RL, C.vol_bundle_RL]

/-- The same for `e⁻¹ μ`. -/
theorem vol_bundle_einv_mu :
    C.vol (C.bundle (ρ (e⁻¹ * μ))) = 2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) := by
  rw [C.bundle_eq_of_isConj rho_einv_mu_isConj_RL, C.vol_bundle_RL]

/-- The bundle of `g` is the figure-eight knot complement, under (C0)+(C1). -/
theorem bundle_g_eq_fig8 : C.bundle (ρ g) = C.fig8 := by
  rw [C.bundle_eq_of_isConj rho_g_isConj_RL, C.bundle_RL_fig8]

end PuncturedTorusBundleCitations

open QOU.Observations.MappingTori in
/-- **(C1) discharged**: a `PuncturedTorusBundleCitations` whose `bundle` is a homeomorphism
invariant of the mapping torus of a continuous action of `SL(2, ℤ)` on a fibre `X` (the
punctured torus is one) needs no `bundle_conj` input: it is `mappingTorus_invariant_conj`. -/
def PuncturedTorusBundleCitations.ofInvariant {M : Type*}
    (X : Type*) [TopologicalSpace X] [MulAction (SpecialLinearGroup (Fin 2) ℤ) X]
    [ContinuousConstSMul (SpecialLinearGroup (Fin 2) ℤ) X]
    {T : Type*} [TopologicalSpace T] (s : T → T)
    (bundle : SpecialLinearGroup (Fin 2) ℤ → M)
    (hinv : ∀ A B : SpecialLinearGroup (Fin 2) ℤ,
      Nonempty (MappingTorus (fun x : X => A • x) s ≃ₜ MappingTorus (fun x : X => B • x) s) →
        bundle A = bundle B)
    (fig8 : M) (vol : M → ℝ) (Triangulates : ∀ {n e : ℕ}, GluingData n e → M → Prop)
    (bundle_RL_fig8 : bundle RL = fig8)
    (triangulates_layered_RL : Triangulates layeredRLGluingData (bundle LR))
    (casson_rivin : ∀ {n e : ℕ} (G : GluingData n e) (m : M) (θ : Fin n → Fin 3 → ℝ),
      Triangulates G m →
      θ ∈ posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)) →
      (∀ θ' ∈ posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)),
        cassonRivinVolume θ' ≤ cassonRivinVolume θ) →
      vol m = cassonRivinVolume θ) :
    PuncturedTorusBundleCitations M where
  bundle := bundle
  fig8 := fig8
  vol := vol
  Triangulates := Triangulates
  bundle_conj A P := mappingTorus_invariant_conj s bundle hinv A P
  bundle_RL_fig8 := bundle_RL_fig8
  triangulates_layered_RL := triangulates_layered_RL
  casson_rivin := casson_rivin

/-- **Non-vacuity**: the citation bundle is satisfiable, using only proved facts
(`m004_max_value`) for the triangulation field. -/
theorem citations_nonempty : Nonempty (PuncturedTorusBundleCitations Unit) :=
  ⟨{ bundle := fun _ => ()
     fig8 := ()
     vol := fun _ => 2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)
     Triangulates := fun {n _} G _ => ∀ θ : Fin n → Fin 3 → ℝ,
        θ ∈ posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)) →
        (∀ θ' ∈ posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)),
          cassonRivinVolume θ' ≤ cassonRivinVolume θ) →
        cassonRivinVolume θ = 2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)
     bundle_conj := fun _ _ => rfl
     bundle_RL_fig8 := rfl
     triangulates_layered_RL := fun _ hθ hmax => by
        rw [le_antisymm (layeredRL_slice_max.2 _ hθ) (hmax _ layeredRL_slice_max.1),
          cassonRivinVolume_m004RegAngles, six_Lob_pi_div_three]
     casson_rivin := fun _ _ θ hT hθ hmax => (hT θ hθ hmax).symm }⟩

/-! ### `τ`: zero volume under the hyperbolisation obstruction -/

/-- Cited result: a once-punctured-torus bundle whose monodromy has `|tr| ≤ 2` admits no
complete hyperbolic metric, with `vol = 0` on non-hyperbolic manifolds.
Locator: [gueritaud2006] §1, p. 1240. -/
def NonAnosovCitation {M : Type*} (C : PuncturedTorusBundleCitations M) : Prop :=
  ∀ A : SpecialLinearGroup (Fin 2) ℤ,
    |trace (A : Matrix (Fin 2) (Fin 2) ℤ)| ≤ 2 → C.vol (C.bundle A) = 0

theorem vol_bundle_τ_einv {M : Type*} (C : PuncturedTorusBundleCitations M)
    (h : NonAnosovCitation C) : C.vol (C.bundle (ρ (τ * e⁻¹))) = 0 :=
  h _ (by rw [trace_ρ_τ_einv]; norm_num)

theorem vol_bundle_τ_muinv {M : Type*} (C : PuncturedTorusBundleCitations M)
    (h : NonAnosovCitation C) : C.vol (C.bundle (ρ (τ * μ⁻¹))) = 0 :=
  h _ (by rw [trace_ρ_τ_muinv]; norm_num)

/-- **Joint non-vacuity**: the citation bundle together with the non-Anosov citation is
satisfiable (model: `bundle A` records whether `|tr A| > 2`). -/
theorem citations_with_nonAnosov_nonempty :
    ∃ C : PuncturedTorusBundleCitations Bool, NonAnosovCitation C :=
  ⟨{ bundle := fun A => decide (2 < |trace (A : Matrix (Fin 2) (Fin 2) ℤ)|)
     fig8 := true
     vol := fun b => if b then 2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) else 0
     Triangulates := fun {n _} G m => m = true ∧ ∀ θ : Fin n → Fin 3 → ℝ,
        θ ∈ posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)) →
        (∀ θ' ∈ posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)),
          cassonRivinVolume θ' ≤ cassonRivinVolume θ) →
        cassonRivinVolume θ = 2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)
     bundle_conj := fun A P => by simp only [trace_conj]
     bundle_RL_fig8 := decide_eq_true (by rw [trace_RL]; norm_num)
     triangulates_layered_RL := ⟨by
          obtain ⟨P, hP⟩ := isConj_iff.mp RL_isConj_LR
          rw [← hP]; simp only [trace_conj]
          exact decide_eq_true (by rw [trace_RL]; norm_num),
        fun _ hθ hmax => by
          rw [le_antisymm (layeredRL_slice_max.2 _ hθ) (hmax _ layeredRL_slice_max.1),
            cassonRivinVolume_m004RegAngles, six_Lob_pi_div_three]⟩
     casson_rivin := fun _ m θ hT hθ hmax => by
        obtain ⟨rfl, h⟩ := hT
        simp only [if_true]
        exact (h θ hθ hmax).symm },
   fun A hA => by
     have : ¬ 2 < |trace (A : Matrix (Fin 2) (Fin 2) ℤ)| := not_lt.mpr hA
     simp [this]⟩

end QOU.Observations.ConnectorVol41Chain
