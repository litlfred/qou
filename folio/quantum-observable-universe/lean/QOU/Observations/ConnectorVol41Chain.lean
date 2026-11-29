import Mathlib.GroupTheory.PresentedGroup
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.LinearAlgebra.Matrix.Trace
import QOU.Observations.ConnectingBraidCatMap
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import QOU.MassTheory.FigureEightGluingFromMonodromy

/-!
# From the ruled lepton words to `Vol(4₁) = 2·Cl₂(π/3)`: what is proved, what is cited

Ruled words in `B₃` (generators `σ₀ σ₁`):
`e = σ₀σ₁σ₀`, `μ = σ₀⁴σ₁⁻¹`, `τ = σ₀²σ₁⁻¹σ₀σ₁⁻¹`, `V = σ₀σ₁⁻¹`
(`V` is the fourth term of the photon `γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`).
The connecting braid is `g = μ e⁻¹`.

## The chain

1. **Proved.** `B₃` is defined here as the presented group `⟨σ₀, σ₁ | σ₀σ₁σ₀ = σ₁σ₀σ₁⟩`,
   and `ρ : B₃ →* SL(2, ℤ)`, `σ₀ ↦ R = [[1,1],[0,1]]`, `σ₁ ↦ L⁻¹ = [[1,0],[-1,1]]`, is
   constructed (the braid relation is checked in `SL(2, ℤ)`).
2. **Proved.** `g = σ₀² V σ₀⁻²` in `B₃` (`g_conj_V`); `ρ g = [[4,-5],[1,-1]]`, trace 3, and
   `ρ g = R² (RL) R⁻²` (`rho_g_conj_RL`), `RL = [[2,1],[1,1]]` the cat map.
   The same for `g⁻¹ = e μ⁻¹` (trace 3, conjugate to `(RL)⁻¹` by `R²` and to `RL` because
   `RL` and `(RL)⁻¹` are conjugate in `SL(2, ℤ)` by `ρ e`), and for `e⁻¹ μ = e⁻¹ g e`.
3. **Proved.** On the `m004` gluing slice the regular angle structure (all angles `π/3`)
   is the unique strict maximiser of the Casson–Rivin functional, with value
   `6 Λ(π/3) = 2·Cl₂(π/3) = VOL_4_1` (`m004_max_value`; reuses
   `m004_regular_strict_global_maximizer` and `three_Lob_pi_div_three`).
   The regular shape also solves Thurston's edge equations of that gluing data
   (`m004_edge_equations_regular`).
4. **Cited** (named hypotheses of `PuncturedTorusBundleCitations`, never axioms):
   (C1) mapping tori of conjugate monodromies are diffeomorphic;
   (C2) the monodromy (Floyd–Hatcher) layered triangulation of the `RL` bundle is the
   `m004` gluing `m004GluingData`;
   (C3) Casson–Rivin: on an ideal triangulation of a cusped orientable 3-manifold, a
   positive angle structure maximising the volume functional gives the complete
   hyperbolic structure, so the hyperbolic volume equals that maximum.
   Also cited, but **not used** by the volume theorem: (C0) the `RL` bundle is `S³ ∖ 4₁`.
   **Status of (C2), checked 2026-11-29.** `QOU.Mass.FigureEightGluingFromMonodromy`
   (bean `qou-n2cl`) proves the algebraic identities of the monodromy derivation: its
   Stallings monodromy `R·L` is this file's `RL` (`RL_eq_stallings_monodromy`), and the edge
   equation `z₀ z₁ (1 − z₀)(1 − z₁) = 1` it derives is, after the shape relabelling
   `z₀ = 1 − 1/a`, `z₁ = 1/(1 − b)`, the inverse of edge 0 of `m004GluingData`
   (`m004_edge0_eq_monodromy_edge_inv`). It does **not** prove the topological statement
   (C2) asserts — that the layered ideal triangulation of the bundle *has* this gluing —
   which that file itself leaves to the Python probe. So (C2) stays a cited field.
5. **Conditional theorem** (`vol_bundle_g` and twins): under (C1)–(C3),
   `vol (bundle (ρ g)) = 2·Cl₂(π/3)`; likewise for `g⁻¹` and `e⁻¹μ`.

The identification of `ρ` with the Birman–Hilden map `B₃ → MCG(T₁,₁) ≅ SL(2, ℤ)` is what
makes "the bundle of `ρ g`" a statement about the braid; that identification is the
reading under which `bundle` below is meaningful, and is cited, not proved.

`PuncturedTorusBundleCitations` is shown satisfiable (`citations_nonempty`), and jointly
with (C4) (`citations_with_nonAnosov_nonempty`), so the conditional theorems are not vacuous.

Side result (`τ`): `ρ(τ e⁻¹) = [[5,-8],[2,-3]]` (trace 2, parabolic) and
`ρ(τ μ⁻¹) = [[3,-7],[1,-2]]` (trace 1, elliptic). Under the further cited
hyperbolisation obstruction (C4, `NonAnosovCitation`), both bundles have volume 0.

Closure of `g⁻¹` (and of `g`): proved conjugate in `B₃` to `V⁻¹ = σ₁σ₀⁻¹` resp. `V`;
that the closure of `σ₁σ₀⁻¹` (resp. `σ₀σ₁⁻¹`) is the unknot is cited (C5, Markov
destabilisation), as is conjugation invariance of closure.

No measured value, no `q₀`.

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements, Geom. Topol. 10 (2006) 1239-1284 (arXiv math/0406242v4)
-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic structures, Thm 1.2
-- Ref: [thurston1978] Ch. 4
-- Ref: [birman1974] Thm 2.3 (Markov's theorem)
-- Ref: [markov1936]
-/

namespace QOU.Observations.ConnectorVol41Chain

open Matrix QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice QOU.MathlibExt

/-! ### `B₃` as a presented group -/

/-- The two Artin generators. -/
inductive Gen | s0 | s1
  deriving DecidableEq

/-- The braid relation `σ₀σ₁σ₀ (σ₁σ₀σ₁)⁻¹`. -/
def braidRel : Set (FreeGroup Gen) :=
  {FreeGroup.of Gen.s0 * FreeGroup.of Gen.s1 * FreeGroup.of Gen.s0 *
    (FreeGroup.of Gen.s1 * FreeGroup.of Gen.s0 * FreeGroup.of Gen.s1)⁻¹}

/-- The 3-strand braid group `⟨σ₀, σ₁ | σ₀σ₁σ₀ = σ₁σ₀σ₁⟩`. -/
abbrev B3 := PresentedGroup braidRel

/-- `σ₀`. -/
def σ0 : B3 := PresentedGroup.of Gen.s0
/-- `σ₁`. -/
def σ1 : B3 := PresentedGroup.of Gen.s1

theorem braid_relation : σ0 * σ1 * σ0 = σ1 * σ0 * σ1 := by
  have h := PresentedGroup.one_of_mem (rels := braidRel) (Set.mem_singleton _)
  simp only [map_mul, map_inv] at h
  exact mul_inv_eq_one.mp h

/-- Ruled words. -/
def e : B3 := σ0 * σ1 * σ0
def μ : B3 := σ0 ^ 4 * σ1⁻¹
def τ : B3 := σ0 ^ 2 * σ1⁻¹ * σ0 * σ1⁻¹
/-- `V = σ₀σ₁⁻¹`, the photon's fourth term. -/
def V : B3 := σ0 * σ1⁻¹
/-- The connecting braid `g = μ e⁻¹`. -/
def g : B3 := μ * e⁻¹

/-- `g = σ₀² V σ₀⁻²` in `B₃`. -/
theorem g_conj_V : g = σ0 ^ 2 * V * (σ0 ^ 2)⁻¹ :=
  QOU.Observations.ConnectingBraidCatMap.connecting_eq_conj σ0 σ1 braid_relation

theorem g_isConj_V : IsConj V g :=
  isConj_iff.mpr ⟨σ0 ^ 2, g_conj_V.symm⟩

/-- `g⁻¹ = e μ⁻¹`. -/
theorem g_inv_eq : g⁻¹ = e * μ⁻¹ := by simp [g]

/-- `g⁻¹ = σ₀² V⁻¹ σ₀⁻²`, and `V⁻¹ = σ₁σ₀⁻¹`. -/
theorem g_inv_conj_V_inv : g⁻¹ = σ0 ^ 2 * V⁻¹ * (σ0 ^ 2)⁻¹ := by
  rw [g_conj_V]; group

theorem V_inv_eq : V⁻¹ = σ1 * σ0⁻¹ := by simp [V]

theorem g_inv_isConj_V_inv : IsConj V⁻¹ g⁻¹ :=
  isConj_iff.mpr ⟨σ0 ^ 2, g_inv_conj_V_inv.symm⟩

/-- `e⁻¹ μ = e⁻¹ g e`, so `e⁻¹μ` is conjugate to `g`. -/
theorem einv_mu_eq : e⁻¹ * μ = e⁻¹ * g * e⁻¹⁻¹ := by rw [g]; group

theorem einv_mu_isConj_g : IsConj g (e⁻¹ * μ) :=
  isConj_iff.mpr ⟨e⁻¹, einv_mu_eq.symm⟩

/-! ### `ρ : B₃ →* SL(2, ℤ)` -/

/-- `R = [[1,1],[0,1]]`. -/
def R : SpecialLinearGroup (Fin 2) ℤ := ⟨!![1, 1; 0, 1], by simp [det_fin_two_of]⟩
/-- `L = [[1,0],[1,1]]`. -/
def L : SpecialLinearGroup (Fin 2) ℤ := ⟨!![1, 0; 1, 1], by simp [det_fin_two_of]⟩
/-- `L⁻¹ = [[1,0],[-1,1]]`, the image of `σ₁`. -/
def Li : SpecialLinearGroup (Fin 2) ℤ := ⟨!![1, 0; -1, 1], by simp [det_fin_two_of]⟩

@[simp] theorem coe_R : (R : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 1; 0, 1] := rfl
@[simp] theorem coe_L : (L : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 0; 1, 1] := rfl
@[simp] theorem coe_Li : (Li : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 0; -1, 1] := rfl

theorem Li_eq : Li = L⁻¹ := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [SpecialLinearGroup.coe_inv, adjugate_fin_two_of]

/-- The generator map on the free group. -/
def gen : Gen → SpecialLinearGroup (Fin 2) ℤ
  | .s0 => R
  | .s1 => Li

theorem gen_rel : ∀ r ∈ braidRel, FreeGroup.lift gen r = 1 := by
  intro r hr
  simp only [braidRel, Set.mem_singleton_iff] at hr
  subst hr
  simp only [map_mul, map_inv, FreeGroup.lift_apply_of, gen]
  rw [mul_inv_eq_one]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [SpecialLinearGroup.coe_mul]

/-- `ρ : B₃ →* SL(2, ℤ)`, `σ₀ ↦ R`, `σ₁ ↦ L⁻¹`. -/
def ρ : B3 →* SpecialLinearGroup (Fin 2) ℤ := PresentedGroup.toGroup gen_rel

@[simp] theorem ρ_σ0 : ρ σ0 = R := PresentedGroup.toGroup.of gen_rel
@[simp] theorem ρ_σ1 : ρ σ1 = Li := PresentedGroup.toGroup.of gen_rel

/-- The cat map `RL = [[2,1],[1,1]]`. -/
def RL : SpecialLinearGroup (Fin 2) ℤ := R * L

@[simp] theorem coe_RL : (RL : Matrix (Fin 2) (Fin 2) ℤ) = !![2, 1; 1, 1] := by
  simp [RL, SpecialLinearGroup.coe_mul]

theorem trace_RL : trace (RL : Matrix (Fin 2) (Fin 2) ℤ) = 3 := by
  simp [trace_fin_two_of]

/-- Matrix-entry computation tactic for words in `R`, `L⁻¹`. -/
macro "sl2_compute" : tactic =>
  `(tactic| (ext i j; fin_cases i <;> fin_cases j <;>
      simp [SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_inv, SpecialLinearGroup.coe_pow,
        adjugate_fin_two_of, Matrix.mul_fin_two, pow_succ]))

theorem coe_ρ_e : (ρ e : Matrix (Fin 2) (Fin 2) ℤ) = !![0, 1; -1, 0] := by
  have : ρ e = R * Li * R := by simp [e]
  rw [this]
  ext i j; fin_cases i <;> fin_cases j <;> simp [SpecialLinearGroup.coe_mul]

theorem coe_ρ_μ : (ρ μ : Matrix (Fin 2) (Fin 2) ℤ) = !![5, 4; 1, 1] := by
  have : ρ μ = R ^ 4 * Li⁻¹ := by simp [μ]
  rw [this]; sl2_compute

theorem coe_ρ_τ : (ρ τ : Matrix (Fin 2) (Fin 2) ℤ) = !![8, 5; 3, 2] := by
  have : ρ τ = R ^ 2 * Li⁻¹ * R * Li⁻¹ := by simp [τ]
  rw [this]; sl2_compute

theorem coe_ρ_V : (ρ V : Matrix (Fin 2) (Fin 2) ℤ) = !![2, 1; 1, 1] := by
  have : ρ V = R * Li⁻¹ := by simp [V]
  rw [this]; sl2_compute

/-- `ρ V = RL`: the photon's fourth term maps to the cat map itself. -/
theorem ρ_V : ρ V = RL := by
  ext i j; rw [coe_ρ_V, coe_RL]

/-- `ρ g = [[4,-5],[1,-1]]`. -/
theorem coe_ρ_g : (ρ g : Matrix (Fin 2) (Fin 2) ℤ) = !![4, -5; 1, -1] := by
  rw [g, map_mul, map_inv, SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_inv, coe_ρ_μ,
    coe_ρ_e, adjugate_fin_two_of]
  ext i j; fin_cases i <;> fin_cases j <;> simp

theorem trace_ρ_g : trace (ρ g : Matrix (Fin 2) (Fin 2) ℤ) = 3 := by
  rw [coe_ρ_g]; simp [trace_fin_two_of]

/-- `ρ g = R² (RL) R⁻²`. -/
theorem rho_g_conj_RL : ρ g = R ^ 2 * RL * (R ^ 2)⁻¹ := by
  rw [g_conj_V, map_mul, map_mul, map_inv, map_pow, ρ_σ0, ρ_V]

theorem rho_g_isConj_RL : IsConj RL (ρ g) := isConj_iff.mpr ⟨R ^ 2, rho_g_conj_RL.symm⟩

/-! #### `g⁻¹ = e μ⁻¹` -/

theorem coe_ρ_g_inv : (ρ g⁻¹ : Matrix (Fin 2) (Fin 2) ℤ) = !![-1, 5; -1, 4] := by
  rw [map_inv, SpecialLinearGroup.coe_inv, coe_ρ_g, adjugate_fin_two_of]
  ext i j; fin_cases i <;> fin_cases j <;> simp

theorem trace_ρ_g_inv : trace (ρ g⁻¹ : Matrix (Fin 2) (Fin 2) ℤ) = 3 := by
  rw [coe_ρ_g_inv]; simp [trace_fin_two_of]

/-- `(RL)⁻¹ = [[1,-1],[-1,2]]`. -/
theorem coe_RL_inv : ((RL⁻¹ : SpecialLinearGroup (Fin 2) ℤ) : Matrix (Fin 2) (Fin 2) ℤ)
    = !![1, -1; -1, 2] := by
  rw [SpecialLinearGroup.coe_inv, coe_RL, adjugate_fin_two_of]

/-- `ρ g⁻¹ = R² (RL)⁻¹ R⁻²`: directly conjugate to the INVERSE cat map. -/
theorem rho_g_inv_conj_RL_inv : ρ g⁻¹ = R ^ 2 * RL⁻¹ * (R ^ 2)⁻¹ := by
  rw [map_inv, rho_g_conj_RL]; group

/-- `RL` and `(RL)⁻¹` are conjugate in `SL(2, ℤ)`, by `ρ e = [[0,1],[-1,0]]`. -/
theorem RL_conj_RL_inv : ρ e * RL * (ρ e)⁻¹ = RL⁻¹ := by
  ext i j
  rw [SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_inv,
    coe_ρ_e, coe_RL, coe_RL_inv, adjugate_fin_two_of]
  fin_cases i <;> fin_cases j <;> simp

theorem RL_isConj_RL_inv : IsConj RL RL⁻¹ := isConj_iff.mpr ⟨ρ e, RL_conj_RL_inv⟩

/-- `ρ g⁻¹` is conjugate to `(RL)⁻¹` (by `R²`) and hence also to `RL`. -/
theorem rho_g_inv_isConj_RL : IsConj RL (ρ g⁻¹) :=
  RL_isConj_RL_inv.trans (isConj_iff.mpr ⟨R ^ 2, rho_g_inv_conj_RL_inv.symm⟩)

/-- `ρ (e⁻¹ μ)` is conjugate to `RL`. -/
theorem rho_einv_mu_isConj_RL : IsConj RL (ρ (e⁻¹ * μ)) :=
  rho_g_isConj_RL.trans (ρ.map_isConj einv_mu_isConj_g)

/-! #### `τ`: the quotient images are not Anosov -/

/-- `ρ(τ e⁻¹) = [[5,-8],[2,-3]]`. -/
theorem coe_ρ_τ_einv : (ρ (τ * e⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![5, -8; 2, -3] := by
  rw [map_mul, map_inv, SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_inv, coe_ρ_τ,
    coe_ρ_e, adjugate_fin_two_of]
  ext i j; fin_cases i <;> fin_cases j <;> simp

/-- `tr ρ(τ e⁻¹) = 2`: parabolic. -/
theorem trace_ρ_τ_einv : trace (ρ (τ * e⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = 2 := by
  rw [coe_ρ_τ_einv]; simp [trace_fin_two_of]

/-- `ρ(τ μ⁻¹) = [[3,-7],[1,-2]]`. -/
theorem coe_ρ_τ_muinv : (ρ (τ * μ⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![3, -7; 1, -2] := by
  rw [map_mul, map_inv, SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_inv, coe_ρ_τ,
    coe_ρ_μ, adjugate_fin_two_of]
  ext i j; fin_cases i <;> fin_cases j <;> simp

/-- `tr ρ(τ μ⁻¹) = 1`: elliptic. -/
theorem trace_ρ_τ_muinv : trace (ρ (τ * μ⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = 1 := by
  rw [coe_ρ_τ_muinv]; simp [trace_fin_two_of]

/-! ### The `m004` volume maximum -/

/-- `6 Λ(π/3) = 2·Cl₂(π/3)`. -/
theorem six_Lob_pi_div_three :
    6 * QOU.Archimedean.Lob (Real.pi / 3) = 2 * QOU.Archimedean.Cl_2 (Real.pi / 3) := by
  have h := QOU.Archimedean.three_Lob_pi_div_three
  unfold QOU.Archimedean.Lob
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
    θ = m004RegAngles ∧ cassonRivinVolume θ = 2 * QOU.Archimedean.Cl_2 (Real.pi / 3) := by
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

/-- The regular shape `z` (`z² − z + 1 = 0`, all three shape parameters equal to `z`)
solves Thurston's edge equations `∏ᵢⱼ zᵢⱼ^{exp k i j} = 1` of `m004GluingData`. -/
theorem m004_edge_equations_regular {K : Type*} [Field K] (z : K) (hz : z ^ 2 - z + 1 = 0)
    (k : Fin 2) :
    ∏ i : Fin 2, ∏ j : Fin 3,
      (![z, (1 - z)⁻¹, 1 - z⁻¹] j) ^ (m004GluingData.exp k i j) = 1 := by
  obtain ⟨_, h3, h2, h1⟩ := QOU.Observations.ConnectingBraidCatMap.fig8_shape z hz
  have h6 : z ^ 6 = 1 := by
    have : z ^ 6 = (z ^ 3) ^ 2 := by ring
    rw [this, h3]; norm_num
  fin_cases k <;>
    simp [Fin.prod_univ_two, Fin.prod_univ_three, m004GluingData, h1, h2] <;>
    (rw [← h6]; ring)

/-! ### Cross-check against the monodromy derivation (`qou-n2cl`) -/

/-- The cat map here is the Stallings monodromy `R·L` of `FigureEightGluingFromMonodromy`. -/
theorem RL_eq_stallings_monodromy :
    (RL : Matrix (Fin 2) (Fin 2) ℤ) =
      QOU.Mass.FigureEightGluingFromMonodromy.R * QOU.Mass.FigureEightGluingFromMonodromy.L := by
  rw [coe_RL, QOU.Mass.FigureEightGluingFromMonodromy.stallings_monodromy_eq]

/-- Rect form of edge 0 of `m004GluingData` at shapes `a`, `b`, with the shape-parameter
convention `(z, 1/(1−z), 1 − 1/z)` of `m004_edge_equations_regular`. -/
theorem m004_edge0_rect {K : Type*} [Field K] (a b : K) :
    ∏ i : Fin 2, ∏ j : Fin 3,
      (![![a, (1 - a)⁻¹, 1 - a⁻¹], ![b, (1 - b)⁻¹, 1 - b⁻¹]] i j) ^ (m004GluingData.exp 0 i j)
      = a ^ 2 * (1 - a)⁻¹ * (b * (1 - b⁻¹) ^ 2) := by
  simp [Fin.prod_univ_two, Fin.prod_univ_three, m004GluingData]

/-- **Edge 0 of `m004GluingData` is the inverse of the monodromy-derived edge equation**
`z₀ z₁ (1 − z₀)(1 − z₁)` at `z₀ = 1 − 1/a`, `z₁ = 1/(1 − b)`, for all shapes
`a ∉ {0, 1}`, `b ∉ {0, 1}`. So the two edge-0 equations have the same solution set. -/
theorem m004_edge0_eq_monodromy_edge_inv {K : Type*} [Field K] {a b : K}
    (ha0 : a ≠ 0) (ha1 : a ≠ 1) (hb0 : b ≠ 0) (hb1 : b ≠ 1) :
    (a ^ 2 * (1 - a)⁻¹ * (b * (1 - b⁻¹) ^ 2)) *
      ((1 - a⁻¹) * (1 - b)⁻¹ * (1 - (1 - a⁻¹)) * (1 - (1 - b)⁻¹)) = 1 := by
  have h1a : (1 : K) - a ≠ 0 := sub_ne_zero.mpr (Ne.symm ha1)
  have h1b : (1 : K) - b ≠ 0 := sub_ne_zero.mpr (Ne.symm hb1)
  field_simp
  ring

/-! ### Cited topology, as named hypotheses -/

/-- The topological inputs of the chain, each a named hypothesis citing its source.
`M` is a type of (diffeomorphism classes of) cusped 3-manifolds; `bundle A` is the
once-punctured-torus bundle with monodromy `A ∈ SL(2, ℤ) ≅ MCG(T₁,₁)`; `vol` is the
hyperbolic volume; `Triangulates G m` says `G` is the edge-gluing data of an ideal
triangulation of the orientable cusped manifold `m`. -/
structure PuncturedTorusBundleCitations (M : Type*) where
  bundle : SpecialLinearGroup (Fin 2) ℤ → M
  fig8 : M
  vol : M → ℝ
  Triangulates : ∀ {n e : ℕ}, GluingData n e → M → Prop
  /-- Cited result: mapping tori of conjugate monodromies are diffeomorphic, so the
  once-punctured-torus bundle depends only on the `SL(2, ℤ)`-conjugacy class of the
  monodromy. Locator: [gueritaud2006] §1, p. 1239-1240 ("well-defined up to
  diffeomorphism") and §2, Prop. 2.1, p. 1241. -/
  bundle_conj : ∀ A P : SpecialLinearGroup (Fin 2) ℤ, bundle (P * A * P⁻¹) = bundle A
  /-- Cited result: the bundle with monodromy `RL` is the figure-eight knot complement
  `S³ ∖ 4₁` (the `n = 1` case of "the `(RL)ⁿ` bundles are `n`-fold cyclic covers of the
  figure-8 knot complement"). Locator: [gueritaud2006] App. B, proof of Thm B.1,
  p. 1278 (preprint arXiv math/0406242v4 p. 41). Not used by `vol_bundle_g`. -/
  bundle_RL_fig8 : bundle RL = fig8
  /-- Cited result: the monodromy (Floyd–Hatcher) layered ideal triangulation of the
  `RL` bundle has two tetrahedra with edge-gluing data `m004GluingData` (SnapPy census
  `m004`). Locator: [gueritaud2006] §3 (layered triangulation, `(RL)` gives 2
  tetrahedra), [thurston1978] Ch. 4 §4.3 (figure-eight gluing). -/
  triangulates_RL : Triangulates m004GluingData (bundle RL)
  /-- Cited result (Casson–Rivin): for an ideal triangulation of an orientable cusped
  3-manifold, a positive angle structure that maximises the volume functional is the
  complete hyperbolic structure, and the hyperbolic volume is that maximum.
  Locator: [futer-gueritaud-angled] Thm 1.2 (and Thm 1.1), pp. 1-2;
  [gueritaud2006] proof of Thm B.1, p. 1278 ("the volume of the complete hyperbolic
  structure is the global maximum of V"); [rivin1994]. -/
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

/-- `vol (bundle RL) = 2·Cl₂(π/3)`, from (C2) + (C3) + the proved `m004` maximum. -/
theorem vol_bundle_RL :
    C.vol (C.bundle RL) = 2 * QOU.Archimedean.Cl_2 (Real.pi / 3) := by
  rw [C.casson_rivin m004GluingData _ m004RegAngles C.triangulates_RL m004RegAngles_mem
    (fun θ' h => m004_reg_is_max h), cassonRivinVolume_m004RegAngles, six_Lob_pi_div_three]

/-- **The connecting braid `g = μ e⁻¹` has bundle volume `2·Cl₂(π/3) = Vol(4₁)`**,
conditional on the cited (C1)-(C3). -/
theorem vol_bundle_g :
    C.vol (C.bundle (ρ g)) = 2 * QOU.Archimedean.Cl_2 (Real.pi / 3) := by
  rw [C.bundle_eq_of_isConj rho_g_isConj_RL, C.vol_bundle_RL]

theorem vol_bundle_g_eq_VOL_4_1 :
    C.vol (C.bundle (ρ g)) = QOU.Knot.FigureEightVolume.VOL_4_1 := C.vol_bundle_g

/-- The same for `g⁻¹ = e μ⁻¹`. -/
theorem vol_bundle_g_inv :
    C.vol (C.bundle (ρ g⁻¹)) = 2 * QOU.Archimedean.Cl_2 (Real.pi / 3) := by
  rw [C.bundle_eq_of_isConj rho_g_inv_isConj_RL, C.vol_bundle_RL]

/-- The same for `e⁻¹ μ`. -/
theorem vol_bundle_einv_mu :
    C.vol (C.bundle (ρ (e⁻¹ * μ))) = 2 * QOU.Archimedean.Cl_2 (Real.pi / 3) := by
  rw [C.bundle_eq_of_isConj rho_einv_mu_isConj_RL, C.vol_bundle_RL]

/-- The bundle of `g` is the figure-eight knot complement, under (C0)+(C1). -/
theorem bundle_g_eq_fig8 : C.bundle (ρ g) = C.fig8 := by
  rw [C.bundle_eq_of_isConj rho_g_isConj_RL, C.bundle_RL_fig8]

end PuncturedTorusBundleCitations

/-- **Non-vacuity**: the citation bundle is satisfiable, using only proved facts
(`m004_max_value`) for the triangulation field. -/
theorem citations_nonempty : Nonempty (PuncturedTorusBundleCitations Unit) :=
  ⟨{ bundle := fun _ => ()
     fig8 := ()
     vol := fun _ => 2 * QOU.Archimedean.Cl_2 (Real.pi / 3)
     Triangulates := fun {n _} G _ => ∀ θ : Fin n → Fin 3 → ℝ,
        θ ∈ posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)) →
        (∀ θ' ∈ posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)),
          cassonRivinVolume θ' ≤ cassonRivinVolume θ) →
        cassonRivinVolume θ = 2 * QOU.Archimedean.Cl_2 (Real.pi / 3)
     bundle_conj := fun _ _ => rfl
     bundle_RL_fig8 := rfl
     triangulates_RL := fun _ hθ hmax => (m004_max_value hθ hmax).2
     casson_rivin := fun _ _ θ hT hθ hmax => (hT θ hθ hmax).symm }⟩

/-! ### `τ`: zero volume under the hyperbolisation obstruction -/

/-- Cited result: a once-punctured-torus bundle whose monodromy has `|tr| ≤ 2` admits no
complete hyperbolic metric (trace in `{-1,0,1}`: finite order, Seifert fibred; trace
`±2`: an invariant curve gives an incompressible torus or Klein bottle), and `vol` is
taken to be `0` on non-hyperbolic manifolds (equivalently `v₃ ·` Gromov norm).
Locator: [gueritaud2006] §1, p. 1240 ("The converse of Theorem 1.1 is true"). The
"volume 0" convention is a definitional choice, not part of the cited theorem. -/
def NonAnosovCitation {M : Type*} (C : PuncturedTorusBundleCitations M) : Prop :=
  ∀ A : SpecialLinearGroup (Fin 2) ℤ,
    |trace (A : Matrix (Fin 2) (Fin 2) ℤ)| ≤ 2 → C.vol (C.bundle A) = 0

theorem vol_bundle_τ_einv {M : Type*} (C : PuncturedTorusBundleCitations M)
    (h : NonAnosovCitation C) : C.vol (C.bundle (ρ (τ * e⁻¹))) = 0 :=
  h _ (by rw [trace_ρ_τ_einv]; norm_num)

theorem vol_bundle_τ_muinv {M : Type*} (C : PuncturedTorusBundleCitations M)
    (h : NonAnosovCitation C) : C.vol (C.bundle (ρ (τ * μ⁻¹))) = 0 :=
  h _ (by rw [trace_ρ_τ_muinv]; norm_num)

/-- Trace is a conjugacy invariant in `SL(2, ℤ)`. -/
theorem trace_conj (A P : SpecialLinearGroup (Fin 2) ℤ) :
    trace ((P * A * P⁻¹ : SpecialLinearGroup (Fin 2) ℤ) : Matrix (Fin 2) (Fin 2) ℤ)
      = trace (A : Matrix (Fin 2) (Fin 2) ℤ) := by
  rw [SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_mul, Matrix.trace_mul_cycle,
    ← SpecialLinearGroup.coe_mul, inv_mul_cancel, SpecialLinearGroup.coe_one, Matrix.one_mul]

/-- **Joint non-vacuity**: the citation bundle together with the non-Anosov citation is
satisfiable (model: `bundle A` records whether `|tr A| > 2`). -/
theorem citations_with_nonAnosov_nonempty :
    ∃ C : PuncturedTorusBundleCitations Bool, NonAnosovCitation C :=
  ⟨{ bundle := fun A => decide (2 < |trace (A : Matrix (Fin 2) (Fin 2) ℤ)|)
     fig8 := true
     vol := fun b => if b then 2 * QOU.Archimedean.Cl_2 (Real.pi / 3) else 0
     Triangulates := fun {n _} G m => m = true ∧ ∀ θ : Fin n → Fin 3 → ℝ,
        θ ∈ posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)) →
        (∀ θ' ∈ posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)),
          cassonRivinVolume θ' ≤ cassonRivinVolume θ) →
        cassonRivinVolume θ = 2 * QOU.Archimedean.Cl_2 (Real.pi / 3)
     bundle_conj := fun A P => by simp only [trace_conj]
     bundle_RL_fig8 := decide_eq_true (by rw [trace_RL]; norm_num)
     triangulates_RL := ⟨decide_eq_true (by rw [trace_RL]; norm_num),
        fun _ hθ hmax => (m004_max_value hθ hmax).2⟩
     casson_rivin := fun _ m θ hT hθ hmax => by
        obtain ⟨rfl, h⟩ := hT
        simp only [if_true]
        exact (h θ hθ hmax).symm },
   fun A hA => by
     have : ¬ 2 < |trace (A : Matrix (Fin 2) (Fin 2) ℤ)| := not_lt.mpr hA
     simp [this]⟩

/-! ### Closure of `g⁻¹` -/

/-- Cited inputs for braid closure. `closure w` is the closure of `w ∈ B₃` as a link
(up to isotopy) in `S³`. -/
structure ClosureCitations (K : Type*) where
  closure : B3 → K
  unknot : K
  /-- Cited result: closure is a conjugacy invariant (Markov move I).
  Locator: [birman1974] Thm 2.3; [markov1936]. -/
  closure_conj : ∀ a w : B3, closure (a * w * a⁻¹) = closure w
  /-- Cited result: the closure of `σ₁σ₀⁻¹ ∈ B₃` is the unknot (two Markov
  destabilisations: `σ₁σ₀⁻¹ ∈ B₃ ⇝ σ₀⁻¹ ∈ B₂ ⇝ 1 ∈ B₁`). Locator: [birman1974] Thm 2.3. -/
  closure_V_inv : closure (σ1 * σ0⁻¹) = unknot
  /-- Cited result: the closure of `σ₀σ₁⁻¹ ∈ B₃` is the unknot (same two
  destabilisations). Locator: [birman1974] Thm 2.3. -/
  closure_V : closure (σ0 * σ1⁻¹) = unknot

/-- **`closure(g⁻¹)` is the unknot**, from the proved conjugacy `g⁻¹ ~ σ₁σ₀⁻¹`. -/
theorem closure_g_inv_unknot {K : Type*} (C : ClosureCitations K) :
    C.closure g⁻¹ = C.unknot := by
  rw [g_inv_conj_V_inv, C.closure_conj, V_inv_eq, C.closure_V_inv]

theorem closure_g_unknot {K : Type*} (C : ClosureCitations K) :
    C.closure g = C.unknot := by
  rw [g_conj_V, C.closure_conj]; exact C.closure_V

end QOU.Observations.ConnectorVol41Chain
