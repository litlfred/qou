import Mathlib.GroupTheory.PresentedGroup
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.LinearAlgebra.Matrix.Trace
import QOU.Observations.ConnectingBraidCatMap
import QOU.MassTheory.FigureEightGluingFromMonodromy

/-!
# From the words `e`, `μ`, `C0` to the `m004` (`4₁`) monodromy & algebraic edge equations

Words in `B₃` (generators `σ₀ σ₁`):
`e = σ₀σ₁σ₀`, `μ = σ₀⁴σ₁⁻¹`, the Whitehead word `C0 = σ₀²σ₁⁻¹σ₀σ₁⁻¹`, `V = σ₀σ₁⁻¹`
(`V` is the fourth term of the photon `γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`).
The connecting braid is `g = μ e⁻¹`.

## Algebraic core (`0` `ℝ` imports, `0` transcendental imports)

1. `B₃` is defined as the presented group `⟨σ₀, σ₁ | σ₀σ₁σ₀ = σ₁σ₀σ₁⟩`, and
   `ρ : B₃ →* SL(2, ℤ)`, `σ₀ ↦ R = [[1,1],[0,1]]`, `σ₁ ↦ L⁻¹ = [[1,0],[-1,1]]`, is constructed.
2. `g = σ₀² V σ₀⁻²` in `B₃` (`g_conj_V`); `ρ g = [[4,-5],[1,-1]]`, trace `3`, and
   `ρ g = R² (RL) R⁻²` (`rho_g_conj_RL`), `RL = [[2,1],[1,1]]` the cat map; likewise for
   `g⁻¹ = e μ⁻¹` and `e⁻¹ μ = e⁻¹ g e`, and non-Anosov trace values for `C0 e⁻¹` and `C0 μ⁻¹`.
3. Over any commutative ring `K`, the regular shape `z` (`z² − z + 1 = 0`) solves Thurston's integer
   `m004` edge equations (`m004_edge_equations_regular`), `RL` coincides with the Stallings
   monodromy (`RL_eq_stallings_monodromy`), and edge 0 of `m004Exp` is the inverse of the
   monodromy-derived edge equation (`m004_edge0_eq_monodromy_edge_inv`).
4. Under Markov-move closure hypotheses (`ClosureCitations`), `closure(g⁻¹)` and `closure(g)`
   equal the unknot (`closure_g_inv_unknot`, `closure_g_unknot`).

The Casson–Rivin volume maximisation (`2·Cl₂(π/3) = Vol(4₁)`) and `PuncturedTorusBundleCitations`
live in `QOU.Transcendental.Observations.ConnectorVol41ChainReal`.
(C1), that conjugate monodromies give homeomorphic bundles, is proved in
`QOU.Observations.MappingTorus` and `QOU.Transcendental.Observations.MappingTorusHomeomorph`;
the layered triangulation of `RL` is computed in `QOU.Observations.LayeredTriangulation`.

-- Ref: [gueritaud2006] F. Guéritaud, Geom. Topol. 10 (2006) 1239-1284
-- Ref: [thurston1978] Ch. 4
-- Ref: [birman1974] Thm 2.3 (Markov's theorem)
-- Ref: [markov1936]
-/

namespace QOU.Observations.ConnectorVol41Chain

open Matrix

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
def c0 : B3 := σ0 ^ 2 * σ1⁻¹ * σ0 * σ1⁻¹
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

theorem coe_ρ_c0 : (ρ c0 : Matrix (Fin 2) (Fin 2) ℤ) = !![8, 5; 3, 2] := by
  have : ρ c0 = R ^ 2 * Li⁻¹ * R * Li⁻¹ := by simp [c0]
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

/-! #### `C0`: the quotient images are not Anosov -/

/-- `ρ(C0 e⁻¹) = [[5,-8],[2,-3]]`. -/
theorem coe_ρ_c0_einv : (ρ (c0 * e⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![5, -8; 2, -3] := by
  rw [map_mul, map_inv, SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_inv, coe_ρ_c0,
    coe_ρ_e, adjugate_fin_two_of]
  ext i j; fin_cases i <;> fin_cases j <;> simp

/-- `tr ρ(C0 e⁻¹) = 2`: parabolic. -/
theorem trace_ρ_c0_einv : trace (ρ (c0 * e⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = 2 := by
  rw [coe_ρ_c0_einv]; simp [trace_fin_two_of]

/-- `ρ(C0 μ⁻¹) = [[3,-7],[1,-2]]`. -/
theorem coe_ρ_c0_muinv : (ρ (c0 * μ⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![3, -7; 1, -2] := by
  rw [map_mul, map_inv, SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_inv, coe_ρ_c0,
    coe_ρ_μ, adjugate_fin_two_of]
  ext i j; fin_cases i <;> fin_cases j <;> simp

/-- `tr ρ(C0 μ⁻¹) = 1`: elliptic. -/
theorem trace_ρ_c0_muinv : trace (ρ (c0 * μ⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = 1 := by
  rw [coe_ρ_c0_muinv]; simp [trace_fin_two_of]

/-- Trace is a conjugacy invariant in `SL(2, ℤ)`. -/
theorem trace_conj (A P : SpecialLinearGroup (Fin 2) ℤ) :
    trace ((P * A * P⁻¹ : SpecialLinearGroup (Fin 2) ℤ) : Matrix (Fin 2) (Fin 2) ℤ)
      = trace (A : Matrix (Fin 2) (Fin 2) ℤ) := by
  rw [SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_mul, Matrix.trace_mul_cycle,
    ← SpecialLinearGroup.coe_mul, inv_mul_cancel, SpecialLinearGroup.coe_one, Matrix.one_mul]

/-! ### Algebraic `m004` Thurston edge equations & monodromy cross-check (`[CommRing K]`)

Over a commutative ring, `x⁻¹` is `Ring.inverse x` (the inverse over a field). -/

/-- SnapPy `m004` (`4₁` figure-eight knot complement) 2-tetrahedron, 2-edge integer gluing
multiplicities (`edge₀ : 2α₁ + β₁ + α₂ + 2γ₂`, `edge₁ : β₁ + 2γ₁ + α₂ + 2β₂`). -/
def m004Exp : Fin 2 → Fin 2 → Fin 3 → ℕ :=
  ![![![2, 1, 0], ![1, 0, 2]], ![![0, 1, 2], ![1, 2, 0]]]

/-- The regular shape `z` (`z² − z + 1 = 0`, all three shape parameters equal to `z`)
solves Thurston's edge equations `∏ᵢⱼ zᵢⱼ^{m004Exp k i j} = 1` over any commutative ring. -/
theorem m004_edge_equations_regular {K : Type*} [CommRing K] (z : K) (hz : z ^ 2 - z + 1 = 0)
    (k : Fin 2) :
    ∏ i : Fin 2, ∏ j : Fin 3,
      (![z, Ring.inverse (1 - z), 1 - Ring.inverse z] j) ^ (m004Exp k i j) = 1 := by
  obtain ⟨_, h3, h2, h1⟩ := QOU.Observations.ConnectingBraidCatMap.fig8_shape z hz
  have h6 : z ^ 6 = 1 := by
    have : z ^ 6 = (z ^ 3) ^ 2 := by ring
    rw [this, h3]; norm_num
  fin_cases k <;>
    simp [Fin.prod_univ_two, Fin.prod_univ_three, m004Exp, h1, h2] <;>
    (rw [← h6]; ring)

/-- The cat map here is the Stallings monodromy `R·L` of `FigureEightGluingFromMonodromy`. -/
theorem RL_eq_stallings_monodromy :
    (RL : Matrix (Fin 2) (Fin 2) ℤ) =
      QOU.Mass.FigureEightGluingFromMonodromy.R * QOU.Mass.FigureEightGluingFromMonodromy.L := by
  rw [coe_RL, QOU.Mass.FigureEightGluingFromMonodromy.stallings_monodromy_eq]

/-- Rect form of edge 0 of `m004Exp` at shapes `a`, `b`, with the shape-parameter
convention `(z, 1/(1−z), 1 − 1/z)` of `m004_edge_equations_regular`. -/
theorem m004_edge0_rect {K : Type*} [CommRing K] (a b : K) :
    ∏ i : Fin 2, ∏ j : Fin 3,
      (![![a, Ring.inverse (1 - a), 1 - Ring.inverse a],
        ![b, Ring.inverse (1 - b), 1 - Ring.inverse b]] i j) ^ (m004Exp 0 i j)
      = a ^ 2 * Ring.inverse (1 - a) * (b * (1 - Ring.inverse b) ^ 2) := by
  simp [Fin.prod_univ_two, Fin.prod_univ_three, m004Exp]

/-- **Edge 0 of `m004` is the inverse of the monodromy-derived edge equation**
`z₀ z₁ (1 − z₀)(1 − z₁)` at `z₀ = 1 − 1/a`, `z₁ = 1/(1 − b)`, for all shapes
`a`, `b`, `1 − a`, `1 − b` units (over a field: `a ∉ {0, 1}`, `b ∉ {0, 1}`). So the two edge-0
equations have the same solution set. -/
theorem m004_edge0_eq_monodromy_edge_inv {K : Type*} [CommRing K] {a b : K}
    (ha0 : IsUnit a) (ha1 : IsUnit (1 - a)) (hb0 : IsUnit b) (hb1 : IsUnit (1 - b)) :
    (a ^ 2 * Ring.inverse (1 - a) * (b * (1 - Ring.inverse b) ^ 2)) *
      ((1 - Ring.inverse a) * Ring.inverse (1 - b) * (1 - (1 - Ring.inverse a)) *
        (1 - Ring.inverse (1 - b))) = 1 := by
  have e1 : a * Ring.inverse a = 1 := Ring.mul_inverse_cancel _ ha0
  have e2 : (1 - a) * Ring.inverse (1 - a) = 1 := Ring.mul_inverse_cancel _ ha1
  have e3 : b * Ring.inverse b = 1 := Ring.mul_inverse_cancel _ hb0
  have e4 : (1 - b) * Ring.inverse (1 - b) = 1 := Ring.mul_inverse_cancel _ hb1
  set u := Ring.inverse a; set v := Ring.inverse (1 - a)
  set w := Ring.inverse b; set x := Ring.inverse (1 - b)
  have hu : 1 - u = -((1 - a) * u) := by linear_combination -e1
  have hw : 1 - w = -((1 - b) * w) := by linear_combination -e3
  have hx : 1 - x = -(b * x) := by linear_combination -e4
  rw [show (1 : K) - (1 - u) = u by ring, hu, hw, hx]
  linear_combination (a * u + 1) * ((1 - a) * v) * (b * w) ^ 2 * ((1 - b) * x) ^ 2 * e1 +
    (b * w) ^ 2 * ((1 - b) * x) ^ 2 * e2 + (b * w + 1) * ((1 - b) * x) ^ 2 * e3 +
    ((1 - b) * x + 1) * e4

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

/-! ### The monodromy part of the cited topology

The punctured-torus bundle inputs that concern only the monodromy: conjugate monodromies
give the same bundle, and the bundle of `RL` is the figure-eight knot complement. With
them, every monodromy conjugate to `RL` has the figure-eight bundle; this is group theory
in `SL(2, ℤ)`. The volume and triangulation inputs are added in
`QOU.Transcendental.Observations.ConnectorVol41ChainReal` (`PuncturedTorusBundleCitations`). -/

/-- The monodromy inputs of the chain: a bundle map on `SL(2, ℤ)` and the figure-eight
knot complement. -/
structure PuncturedTorusBundleConj (M : Type*) where
  bundle : SpecialLinearGroup (Fin 2) ℤ → M
  fig8 : M
  /-- (C1) Bundles of conjugate monodromies coincide. **Proved**: mapping tori of conjugate
  monodromies are homeomorphic (`QOU.Observations.MappingTori.mappingTorus_invariant_conj`), so
  any `bundle` that is a homeomorphism invariant satisfies this field
  (`PuncturedTorusBundleCitations.ofInvariant`). It stays a field so that the abstract
  non-vacuity models of `PuncturedTorusBundleCitations` can be checked. -/
  bundle_conj : ∀ A P : SpecialLinearGroup (Fin 2) ℤ, bundle (P * A * P⁻¹) = bundle A
  /-- Cited result: the bundle with monodromy `RL` is `S³ ∖ 4₁`.
  Locator: [gueritaud2006] App. B, proof of Thm B.1, p. 1278. -/
  bundle_RL_fig8 : bundle RL = fig8

namespace PuncturedTorusBundleConj

variable {M : Type*} (C : PuncturedTorusBundleConj M)

/-- Bundles of conjugate monodromies coincide. -/
theorem bundle_eq_of_isConj {A B : SpecialLinearGroup (Fin 2) ℤ} (h : IsConj A B) :
    C.bundle B = C.bundle A := by
  obtain ⟨P, hP⟩ := isConj_iff.mp h
  rw [← hP, C.bundle_conj]

/-- The bundle of `g` is the figure-eight knot complement, under (C0)+(C1). -/
theorem bundle_g_eq_fig8 : C.bundle (ρ g) = C.fig8 := by
  rw [C.bundle_eq_of_isConj rho_g_isConj_RL, C.bundle_RL_fig8]

end PuncturedTorusBundleConj

end QOU.Observations.ConnectorVol41Chain
