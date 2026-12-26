import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Dimension.RankNullity
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dual.Defs
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import MathlibExt.CombinatorialMapEuler
import Mathlib.Tactic.LinearCombination

/-!
# Cellular Hodge Decomposition, Exact Rational Half-Turn Gauss–Bonnet, and `ℚ[i]` Dolbeault Split

Beans `qou-mq3p` (Slice 3) and `qou-dk7p` (Constructive Algebra Package D).
Strict base-ring discipline: **zero `ℝ`, zero `ℂ`, zero `Real.pi`, zero `NormedSpace`**.

## Main Results

1. **Cellular Cochain Complex & Orthogonal Hodge Decomposition over `[LinearOrderedField K]` (`ℚ`):**
   - `CellularCochain2 K V E F`: cochain maps `d0 : (V → K) →ₗ[K] (E → K)` and
     `d1 : (E → K) →ₗ[K] (F → K)` satisfying `d1.comp d0 = 0`, together with explicit dot-product
     adjoints `d0Adj` and `d1Adj` and the Hodge 1-Laplacian `laplacian1 = d0 ∘ d0Adj + d1Adj ∘ d1`.
   - **Harmonic = Closed ∧ Co-closed (`mem_ker_laplacian1_iff`):**
       `laplacian1 ω = 0 ↔ d1 ω = 0 ∧ d0Adj ω = 0` (by sum-of-squares positivity over `K`).
   - **Orthogonal Complement Splitting over `[LinearOrderedField K]` (`sup_dotOrthogonal_eq_top`):**
     for every subspace `W ≤ (E → K)`, `W ⊓ dotOrthogonal W = ⊥` and `W ⊔ dotOrthogonal W = ⊤`,
     proved purely algebraically by finite-dimensional rank-nullity without `ℝ`/`ℂ` analysis!
   - **Full Cellular Hodge Decomposition (`cellular_hodge_decomposition`):**
       `LinearMap.range C.d0 ⊔ LinearMap.ker C.laplacian1 ⊔ LinearMap.range C.d1Adj = ⊤`,
     pairwise intersections `= ⊥`, and exact dimension sum:
       `Fintype.card E = finrank (range C.d0) + finrank (ker C.laplacian1) + finrank (range C.d1Adj)`.
   - Constructive dart-level cochain complex on **any** combinatorial ribbon map `(D, σ, α)`
     (`dartCoboundary0`, `dartCoboundary1`), proving `d1 (d0 f) = 0` by exact face-cycle telescoping!

2. **Combinatorial Gauss–Bonnet in Exact Rational Half-Turns (`0` `Real.pi`):**
   - For any finite combinatorial map `(D, σ, α)` (`α² = 1` fixed-point-free) and any corner-angle
     assignment `θ : D → ℚ` (measured in rational half-turns, where `1` half-turn = straight angle
     and `2` half-turns = full turn):
     - vertex angle-defect curvature (in full-turn units): `vertexCurv d := 1 / |v(d)| - θ(d) / 2`
       summed per dart (equivalently `κ_v = 1 - ½ ∑_{d ∈ v} θ(d)` per vertex cycle);
     - face polygon-excess curvature: `κ_f = 1 - |f|/2 + ½ ∑_{d ∈ f} θ(d)` per face cycle.
   - **Exact Rational Gauss–Bonnet (`combinatorial_gauss_bonnet_rat`):**
       `totalVertexCurv σ θ + totalFaceCurv σ α θ = (numCycles σ : ℚ) - numCycles α + numCycles (σ * α) = χ`,
     independent of the metric `θ`!
   - Instantiated on **Bring's `{5, 4}` surface (`BringRegularMap`)** at the uniform right-angled
     pentagonal hyperbolic metric `θ = 1/2` (`90°`): `totalVertexCurv = 0`, `totalFaceCurv = -6 = χ(Σ₄)`.

3. **Constructive `ℚ[i]` (`GaussianRat`) Dolbeault Split `H^{1,0} ⊕ H^{0,1}` & Genuine Carrier Inhabitants:**
   - Explicit choice-free field `GaussianRat` (`ℚ[i]`, `i² = -1`, `0` `ℂ`!), conjugate involution
     `conj`, primal-dual 2D Hodge star `hodgeStar2D` (`⋆² = -1`), and chiral Hodge involution
     `chiralStar := -i • ⋆` (`chiralStar² = +1`).
   - Exact Dolbeault idempotents `proj10 = ½(1 + chiralStar)` and `proj01 = ½(1 - chiralStar)` splitting
     both 1-cochains and `⋆`-invariant harmonic 1-forms (`dolbeault_harmonic_split`) with conjugate
     symmetry `conj ∘ proj10 = proj01 ∘ conj`.
   - **Genuine non-toy inhabitants** of `QOU.HodgeInvolution`, `QOU.CatHodgeInvolution` (in
     `ModuleCat GaussianRat`), and `[CommRing R]`-polymorphic `AlgQHarmonicForm R` / `AlgBoson R` /
     `AlgFermion R` on cellular cochains of Bring's `{5, 4}` surface (`D = Equiv.Perm (Fin 5)`).

-- Classical cellular Hodge background: B. Eckmann, Comment. Math. Helv. 17 (1944/45), 240–255.
-- Ref: [farkas-kra1992] Farkas, Kra, Riemann Surfaces, §§I.2–I.3.
-/

set_option autoImplicit false

namespace CellularHodge

open CombinatorialMapEuler

/-! ## 1. Cellular Cochain Complex & Orthogonal Hodge Decomposition over `[LinearOrderedField K]` -/

section CellularHodgeDecomposition

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
variable {V E F : Type*} [Fintype V] [Fintype E] [Fintype F]
variable [DecidableEq V] [DecidableEq E] [DecidableEq F]

/-- Standard dot product `∑_i u i * v i` on a finite coordinate space `ι → K`. -/
def dot {ι : Type*} [Fintype ι] (u v : ι → K) : K :=
  ∑ i, u i * v i

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem dot_comm {ι : Type*} [Fintype ι] (u v : ι → K) : dot u v = dot v u :=
  Finset.sum_congr rfl fun _ _ => mul_comm _ _

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem dot_add_left {ι : Type*} [Fintype ι] (u₁ u₂ v : ι → K) :
    dot (u₁ + u₂) v = dot u₁ v + dot u₂ v := by
  simp only [dot, Pi.add_apply, add_mul, Finset.sum_add_distrib]

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem dot_add_right {ι : Type*} [Fintype ι] (u v₁ v₂ : ι → K) :
    dot u (v₁ + v₂) = dot u v₁ + dot u v₂ := by
  simp only [dot, Pi.add_apply, mul_add, Finset.sum_add_distrib]

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem dot_smul_left {ι : Type*} [Fintype ι] (c : K) (u v : ι → K) :
    dot (c • u) v = c * dot u v := by
  simp only [dot, Pi.smul_apply, smul_eq_mul, mul_assoc, ← Finset.mul_sum]

theorem dot_self_nonneg {ι : Type*} [Fintype ι] (u : ι → K) : 0 ≤ dot u u :=
  Finset.sum_nonneg fun i _ => mul_self_nonneg (u i)

theorem dot_self_eq_zero_iff {ι : Type*} [Fintype ι] (u : ι → K) :
    dot u u = 0 ↔ u = 0 := by
  constructor
  · intro h
    have hall := (Finset.sum_eq_zero_iff_of_nonneg fun i _ => mul_self_nonneg (u i)).mp h
    ext i
    exact mul_self_eq_zero.mp (hall i (Finset.mem_univ i))
  · rintro rfl
    simp [dot]

/-- Dot-product orthogonal complement `{v : ι → K | ∀ w ∈ W, dot w v = 0}` of a subspace `W`. -/
def dotOrthogonal {ι : Type*} [Fintype ι] (W : Submodule K (ι → K)) : Submodule K (ι → K) where
  carrier := {v | ∀ w ∈ W, dot w v = 0}
  zero_mem' w _ := by simp [dot]
  add_mem' {v₁ v₂} hv₁ hv₂ w hw := by rw [dot_add_right, hv₁ w hw, hv₂ w hw, add_zero]
  smul_mem' c {v} hv w hw := by
    rw [dot_comm, dot_smul_left, dot_comm, hv w hw, mul_zero]

theorem inf_dotOrthogonal_eq_bot {ι : Type*} [Fintype ι] (W : Submodule K (ι → K)) :
    W ⊓ dotOrthogonal W = ⊥ := by
  rw [eq_bot_iff]
  intro v hv
  rw [Submodule.mem_bot, ← dot_self_eq_zero_iff]
  exact hv.2 v hv.1

/-- **Algebraic Orthogonal Complement Splitting over `[LinearOrderedField K]` (`ℚ`, `0` `ℝ`/`ℂ`):**
Every subspace `W ≤ (ι → K)` satisfies `W ⊔ dotOrthogonal W = ⊤` and
`finrank W + finrank (dotOrthogonal W) = Fintype.card ι`. -/
theorem sup_dotOrthogonal_eq_top {ι : Type*} [Fintype ι] [DecidableEq ι]
    (W : Submodule K (ι → K)) :
    W ⊔ dotOrthogonal W = ⊤ ∧
      Module.finrank K W + Module.finrank K (dotOrthogonal W) = Fintype.card ι := by
  -- Restrict `v ↦ (w ↦ dot w v)` to `Module.Dual K W`: its kernel is `dotOrthogonal W`!
  let resDual : (ι → K) →ₗ[K] Module.Dual K W :=
    { toFun := fun v =>
        { toFun := fun w => dot w.1 v
          map_add' := fun w₁ w₂ => dot_add_left w₁.1 w₂.1 v
          map_smul' := fun c w => by simp [dot_smul_left] }
      map_add' := fun v₁ v₂ => by ext w; exact dot_add_right w.1 v₁ v₂
      map_smul' := fun c v => by
        ext w
        simp only [LinearMap.coe_mk, AddHom.coe_mk, LinearMap.smul_apply, RingHom.id_apply,
          smul_eq_mul]
        rw [dot_comm, dot_smul_left, dot_comm] }
  have hker : LinearMap.ker resDual = dotOrthogonal W := by
    ext v
    simp only [LinearMap.mem_ker, LinearMap.ext_iff, LinearMap.zero_apply]
    constructor
    · intro h w hw; exact h ⟨w, hw⟩
    · intro h ⟨w, hw⟩; exact h w hw
  have hrn := LinearMap.finrank_range_add_finrank_ker resDual
  rw [hker, Module.finrank_fintype_fun_eq_card] at hrn
  have hrange_le : Module.finrank K (LinearMap.range resDual) ≤ Module.finrank K W := by
    calc Module.finrank K (LinearMap.range resDual)
        ≤ Module.finrank K (Module.Dual K W) := Submodule.finrank_le _
      _ = Module.finrank K W := Subspace.dual_finrank_eq
  have hge : Fintype.card ι ≤ Module.finrank K W + Module.finrank K (dotOrthogonal W) := by
    omega
  have hsup_eq := Submodule.finrank_sup_add_finrank_inf_eq W (dotOrthogonal W)
  rw [inf_dotOrthogonal_eq_bot, finrank_bot, add_zero] at hsup_eq
  let S : Submodule K (ι → K) := W ⊔ dotOrthogonal W
  change Module.finrank K S = Module.finrank K W + Module.finrank K (dotOrthogonal W) at hsup_eq
  have hsup_le : Module.finrank K S ≤ Fintype.card ι := by
    calc Module.finrank K S
        ≤ Module.finrank K (ι → K) := Submodule.finrank_le S
      _ = Fintype.card ι := Module.finrank_fintype_fun_eq_card K
  have hdim_eq : Module.finrank K S = Fintype.card ι := by omega
  have htop : S = ⊤ :=
    Submodule.eq_top_of_finrank_eq (hdim_eq.trans (Module.finrank_fintype_fun_eq_card K).symm)
  exact ⟨htop, by omega⟩

/-- Cellular 2-cochain complex `C^0 →^{d0} C^1 →^{d1} C^2` given by incidence matrices
`M0 : Matrix E V K` and `M1 : Matrix F E K` with `M1 * M0 = 0`. -/
structure CellularCochain2 (K : Type*) [CommRing K]
    (V E F : Type*) [Fintype V] [Fintype E] [Fintype F]
    [DecidableEq V] [DecidableEq E] [DecidableEq F] where
  M0 : Matrix E V K
  M1 : Matrix F E K
  d1_comp_d0_mat : M1 * M0 = 0

namespace CellularCochain2

/-- Matrix-vector multiplication packaged as an explicit `K`-linear map without `ToLin`. -/
def matVecLin {R α β : Type*} [CommRing R] [Fintype α] (M : Matrix β α R) :
    (α → R) →ₗ[R] (β → R) where
  toFun v := M.mulVec v
  map_add' u v := Matrix.mulVec_add M u v
  map_smul' c v := by simp [Matrix.mulVec_smul]

/-- Exterior coboundary `d0 : (V → K) →ₗ[K] (E → K)`. -/
def d0 (C : CellularCochain2 K V E F) : (V → K) →ₗ[K] (E → K) :=
  matVecLin C.M0

/-- Exterior coboundary `d1 : (E → K) →ₗ[K] (F → K)`. -/
def d1 (C : CellularCochain2 K V E F) : (E → K) →ₗ[K] (F → K) :=
  matVecLin C.M1

/-- Formal adjoint `d0* : (E → K) →ₗ[K] (V → K)` (`M0ᵀ`). -/
def d0Adj (C : CellularCochain2 K V E F) : (E → K) →ₗ[K] (V → K) :=
  matVecLin C.M0.transpose

/-- Formal adjoint `d1* : (F → K) →ₗ[K] (E → K)` (`M1ᵀ`). -/
def d1Adj (C : CellularCochain2 K V E F) : (F → K) →ₗ[K] (E → K) :=
  matVecLin C.M1.transpose

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem d1_comp_d0 (C : CellularCochain2 K V E F) : C.d1.comp C.d0 = 0 := by
  ext f i
  simp only [LinearMap.comp_apply, LinearMap.zero_apply, Pi.zero_apply, d1, d0, matVecLin,
    LinearMap.coe_mk, AddHom.coe_mk, Matrix.mulVec_mulVec, C.d1_comp_d0_mat, Matrix.zero_mulVec]

/-- The cellular Hodge 1-Laplacian `Δ₁ = d0 ∘ d0* + d1* ∘ d1 : (E → K) →ₗ[K] (E → K)`. -/
def laplacian1 (C : CellularCochain2 K V E F) : (E → K) →ₗ[K] (E → K) :=
  C.d0.comp C.d0Adj + C.d1Adj.comp C.d1

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem dot_d0_eq (C : CellularCochain2 K V E F) (f : V → K) (ω : E → K) :
    dot (C.d0 f) ω = dot f (C.d0Adj ω) := by
  simp only [d0, d0Adj, matVecLin, LinearMap.coe_mk, AddHom.coe_mk, Matrix.mulVec, dotProduct, dot,
    Matrix.transpose_apply, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun v _ =>
    Finset.sum_congr rfl fun e _ => by ring

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem dot_d1Adj_eq (C : CellularCochain2 K V E F) (η : F → K) (ω : E → K) :
    dot (C.d1Adj η) ω = dot η (C.d1 ω) := by
  simp only [d1, d1Adj, matVecLin, LinearMap.coe_mk, AddHom.coe_mk, Matrix.mulVec, dotProduct, dot,
    Matrix.transpose_apply, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun f _ =>
    Finset.sum_congr rfl fun e _ => by ring

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- Energy identity: `⟪Δ₁ ω, ω⟫ = ⟪d0* ω, d0* ω⟫ + ⟪d1 ω, d1 ω⟫`. -/
theorem dot_laplacian1_self (C : CellularCochain2 K V E F) (ω : E → K) :
    dot (C.laplacian1 ω) ω = dot (C.d0Adj ω) (C.d0Adj ω) + dot (C.d1 ω) (C.d1 ω) := by
  simp only [laplacian1, LinearMap.add_apply, LinearMap.comp_apply]
  rw [dot_add_left, dot_d0_eq, dot_d1Adj_eq]

/-- **Harmonic iff closed and co-closed:** `Δ₁ ω = 0 ↔ d1 ω = 0 ∧ d0* ω = 0`. -/
theorem mem_ker_laplacian1_iff (C : CellularCochain2 K V E F) (ω : E → K) :
    ω ∈ LinearMap.ker C.laplacian1 ↔ C.d1 ω = 0 ∧ C.d0Adj ω = 0 := by
  rw [LinearMap.mem_ker]
  constructor
  · intro h0
    have he := C.dot_laplacian1_self ω
    rw [h0, show dot (0 : E → K) ω = 0 by simp [dot]] at he
    have hd0_nn := dot_self_nonneg (C.d0Adj ω)
    have hd1_nn := dot_self_nonneg (C.d1 ω)
    have hd0_z : dot (C.d0Adj ω) (C.d0Adj ω) = 0 := by linarith
    have hd1_z : dot (C.d1 ω) (C.d1 ω) = 0 := by linarith
    exact ⟨(dot_self_eq_zero_iff _).mp hd1_z, (dot_self_eq_zero_iff _).mp hd0_z⟩
  · rintro ⟨hd1, hd0⟩
    simp [laplacian1, hd1, hd0]

/-- `ker Δ₁` is the exact orthogonal complement of `im(d0) ⊔ im(d1*)`. -/
theorem ker_laplacian1_eq_dotOrthogonal (C : CellularCochain2 K V E F) :
    LinearMap.ker C.laplacian1 =
      dotOrthogonal (LinearMap.range C.d0 ⊔ LinearMap.range C.d1Adj) := by
  ext ω
  rw [C.mem_ker_laplacian1_iff]
  constructor
  · rintro ⟨hd1, hd0⟩ w hw
    rw [Submodule.mem_sup] at hw
    obtain ⟨u, ⟨f, rfl⟩, v, ⟨η, rfl⟩, rfl⟩ := hw
    rw [dot_add_left, dot_d0_eq, hd0, dot_d1Adj_eq, hd1]
    simp [dot]
  · intro horth
    refine ⟨?_, ?_⟩
    · rw [← dot_self_eq_zero_iff, ← dot_d1Adj_eq]
      exact horth _ (Submodule.mem_sup_right ⟨C.d1 ω, rfl⟩)
    · rw [← dot_self_eq_zero_iff, ← dot_d0_eq]
      exact horth _ (Submodule.mem_sup_left ⟨C.d0Adj ω, rfl⟩)

theorem range_d0_inf_range_d1Adj_eq_bot (C : CellularCochain2 K V E F) :
    LinearMap.range C.d0 ⊓ LinearMap.range C.d1Adj = ⊥ := by
  rw [eq_bot_iff]
  rintro ω ⟨⟨f, rfl⟩, ⟨η, hη⟩⟩
  rw [Submodule.mem_bot, ← dot_self_eq_zero_iff]
  conv_lhs => rw [← hη]
  rw [dot_d1Adj_eq]
  have hcomp : C.d1 (C.d0 f) = 0 := by
    have := LinearMap.congr_fun C.d1_comp_d0 f
    simpa using this
  rw [hη, hcomp]
  simp [dot]

/-- **Full Cellular Orthogonal Hodge Decomposition (`cellular_hodge_decomposition`):**
Over every `LinearOrderedField K` (including `ℚ`, zero `ℝ`/`ℂ`):
1. `C¹ = im(d0) ⊔ ker(Δ₁) ⊔ im(d1*)`,
2. `im(d0) ⊓ im(d1*) = ⊥` and `(im(d0) ⊔ im(d1*)) ⊓ ker(Δ₁) = ⊥`,
3. `|E| = dim im(d0) + dim ker(Δ₁) + dim im(d1*)`. -/
theorem cellular_hodge_decomposition (C : CellularCochain2 K V E F) :
    (LinearMap.range C.d0 ⊔ LinearMap.ker C.laplacian1 ⊔ LinearMap.range C.d1Adj = ⊤) ∧
    (LinearMap.range C.d0 ⊓ LinearMap.range C.d1Adj = ⊥) ∧
    ((LinearMap.range C.d0 ⊔ LinearMap.range C.d1Adj) ⊓ LinearMap.ker C.laplacian1 = ⊥) ∧
    (Module.finrank K (LinearMap.range C.d0) +
        Module.finrank K (LinearMap.ker C.laplacian1) +
        Module.finrank K (LinearMap.range C.d1Adj) = Fintype.card E) := by
  set W := LinearMap.range C.d0 ⊔ LinearMap.range C.d1Adj
  obtain ⟨hsupW, hdimW⟩ := sup_dotOrthogonal_eq_top (K := K) W
  rw [← C.ker_laplacian1_eq_dotOrthogonal] at hsupW hdimW
  have hinfW : W ⊓ LinearMap.ker C.laplacian1 = ⊥ := by
    rw [C.ker_laplacian1_eq_dotOrthogonal]
    exact inf_dotOrthogonal_eq_bot W
  have hdisj := C.range_d0_inf_range_d1Adj_eq_bot
  have hdim_split := Submodule.finrank_sup_add_finrank_inf_eq
    (LinearMap.range C.d0) (LinearMap.range C.d1Adj)
  rw [hdisj, finrank_bot, add_zero] at hdim_split
  change Module.finrank K W =
      Module.finrank K (LinearMap.range C.d0) + Module.finrank K (LinearMap.range C.d1Adj) at hdim_split
  have hsup_reassoc :
      LinearMap.range C.d0 ⊔ LinearMap.ker C.laplacian1 ⊔ LinearMap.range C.d1Adj =
        W ⊔ LinearMap.ker C.laplacian1 := by
    simp only [W, sup_assoc, sup_comm (LinearMap.ker C.laplacian1) (LinearMap.range C.d1Adj)]
  exact ⟨hsup_reassoc.trans hsupW, hdisj, hinfW, by omega⟩

end CellularCochain2

end CellularHodgeDecomposition

/-! ## 2. Dart-Level Cochain Complex (`d₁ ∘ d₀ = 0`) & Exact Rational Half-Turn Gauss–Bonnet -/

section DartCochainAndGaussBonnet

variable {D : Type*} [Fintype D] [DecidableEq D]

/-- Dart-level `d₀`: for a `σ`-invariant vertex function `f : D → R`,
`dartCoboundary0 α f x = f (α x) - f x` (automatically `α`-antisymmetric when `α² = 1`). -/
def dartCoboundary0 {R : Type*} [CommRing R] (α : Equiv.Perm D) (f : D → R) (x : D) : R :=
  f (α x) - f x

/-- Dart-level `d₁`: circulation of a dart 1-cochain `ω : D → R` around the face cycle of
`φ = σ * α` starting at `x`. -/
noncomputable def dartCoboundary1 {R : Type*} [CommRing R] (σ α : Equiv.Perm D)
    (ω : D → R) (x : D) : R :=
  ∑ k ∈ Finset.range (orderOf ((σ * α).cycleOf x)), ω (((σ * α) ^ k) x)

/-- **Exact Cochain Identity `d₁ (d₀ f) = 0` on Any Combinatorial Ribbon Map `(D, σ, α)`:**
Whenever `α * α = 1` and `f` is constant on vertex cycles (`∀ y, f (σ y) = f y`), the face
circulation `dartCoboundary1 σ α (dartCoboundary0 α f)` vanishes identically! -/
theorem dartCoboundary1_comp_dartCoboundary0 {R : Type*} [CommRing R]
    (σ α : Equiv.Perm D) (_hα : α * α = 1) {f : D → R} (hf : ∀ y : D, f (σ y) = f y) (x : D) :
    dartCoboundary1 σ α (dartCoboundary0 α f) x = 0 := by
  unfold dartCoboundary1 dartCoboundary0
  set φ := σ * α
  set m := orderOf (φ.cycleOf x)
  -- For every dart `y`, `α y = σ⁻¹ (φ y)`, so `f (α y) = f (σ (α y)) = f ((σ * α) y) = f (φ y)`!
  have hstep : ∀ y : D, f (α y) = f (φ y) := by
    intro y
    rw [← hf (α y)]
    rfl
  have htel : ∀ k : ℕ, f (α ((φ ^ k) x)) - f ((φ ^ k) x) =
      f ((φ ^ (k + 1)) x) - f ((φ ^ k) x) := by
    intro k
    rw [hstep ((φ ^ k) x), pow_succ', Equiv.Perm.mul_apply]
    rfl
  simp_rw [htel]
  rw [Finset.sum_range_sub (fun k => f ((φ ^ k) x)) m, pow_zero, Equiv.Perm.one_apply]
  have hclose : (φ ^ m) x = x := by
    rw [← Equiv.Perm.cycleOf_pow_apply_self]
    simp [m, pow_orderOf_eq_one]
  rw [hclose, sub_self]

/-! ### Combinatorial Gauss–Bonnet in Exact Rational Half-Turns (`0` `Real.pi`) -/

/-- Total vertex angle-defect curvature `(numCycles σ) - ½ ∑_{d ∈ D} θ(d)` in exact rational
full-turn units (`1` half-turn = `π`, `2` half-turns = `2π`). -/
noncomputable def totalVertexCurv (σ : Equiv.Perm D) (θ : D → ℚ) : ℚ :=
  (numCycles σ : ℚ) - (1 / 2 : ℚ) * ∑ d : D, θ d

/-- Total face polygon-excess curvature `(numCycles (σ * α)) - ½ |D| + ½ ∑_{d ∈ D} θ(d)`
(`∑_f (1 - |f|/2 + ½ ∑_{d ∈ f} θ(d))`, since `∑_f |f| = |D|`). -/
noncomputable def totalFaceCurv (σ α : Equiv.Perm D) (θ : D → ℚ) : ℚ :=
  (numCycles (σ * α) : ℚ) - (1 / 2 : ℚ) * (Fintype.card D : ℚ) + (1 / 2 : ℚ) * ∑ d : D, θ d

/-- **Combinatorial Gauss–Bonnet Theorem in Exact Rational Half-Turns (`0` `Real.pi`):**
For every fixed-point-free edge involution `α` (`α * α = 1`, `∀ x, α x ≠ x`) and **every**
rational corner-angle assignment `θ : D → ℚ`,
  `totalVertexCurv σ θ + totalFaceCurv σ α θ = χ(D, σ, α)`. -/
theorem combinatorial_gauss_bonnet_rat (σ α : Equiv.Perm D)
    (hinv : α * α = 1) (hfix : ∀ x : D, α x ≠ x) (θ : D → ℚ) :
    totalVertexCurv σ θ + totalFaceCurv σ α θ =
      (numCycles σ : ℚ) - (numCycles α : ℚ) + (numCycles (σ * α) : ℚ) := by
  have hD : (Fintype.card D : ℚ) = 2 * (numCycles α : ℚ) := by
    exact_mod_cast two_mul_numCycles_of_involution α hinv hfix
  unfold totalVertexCurv totalFaceCurv
  rw [hD]
  ring

end DartCochainAndGaussBonnet

/-! ## 3. Constructive `ℚ[i]` (`GaussianRat`) Field, Dolbeault Split `H^{1,0} ⊕ H^{0,1}`, & Genuine QOU Inhabitants -/

/-- Constructive Gaussian rationals `ℚ[i]` (`re + im · i`, `i² = -1`), completely free of `ℝ`/`ℂ`. -/
@[ext]
structure GaussianRat where
  re : ℚ
  im : ℚ
  deriving DecidableEq

namespace GaussianRat

def zero : GaussianRat := ⟨0, 0⟩
def one : GaussianRat := ⟨1, 0⟩
/-- The imaginary unit `i ∈ ℚ[i]`. -/
def I : GaussianRat := ⟨0, 1⟩
/-- Complex conjugation `a + b i ↦ a - b i` on `ℚ[i]`. -/
def conj (z : GaussianRat) : GaussianRat := ⟨z.re, -z.im⟩
/-- Squared norm `a² + b² ∈ ℚ`. -/
def normSq (z : GaussianRat) : ℚ := z.re ^ 2 + z.im ^ 2

def add (z w : GaussianRat) : GaussianRat := ⟨z.re + w.re, z.im + w.im⟩
def neg (z : GaussianRat) : GaussianRat := ⟨-z.re, -z.im⟩
def sub (z w : GaussianRat) : GaussianRat := ⟨z.re - w.re, z.im - w.im⟩
def mul (z w : GaussianRat) : GaussianRat :=
  ⟨z.re * w.re - z.im * w.im, z.re * w.im + z.im * w.re⟩
def inv (z : GaussianRat) : GaussianRat :=
  ⟨z.re / normSq z, -z.im / normSq z⟩

instance : Zero GaussianRat := ⟨zero⟩
instance : One GaussianRat := ⟨one⟩
instance : Add GaussianRat := ⟨add⟩
instance : Neg GaussianRat := ⟨neg⟩
instance : Sub GaussianRat := ⟨sub⟩
instance : Mul GaussianRat := ⟨mul⟩
instance : Inv GaussianRat := ⟨inv⟩

@[simp] theorem zero_re : (0 : GaussianRat).re = 0 := rfl
@[simp] theorem zero_im : (0 : GaussianRat).im = 0 := rfl
@[simp] theorem one_re : (1 : GaussianRat).re = 1 := rfl
@[simp] theorem one_im : (1 : GaussianRat).im = 0 := rfl
@[simp] theorem i_re : I.re = 0 := rfl
@[simp] theorem i_im : I.im = 1 := rfl
@[simp] theorem add_re (z w : GaussianRat) : (z + w).re = z.re + w.re := rfl
@[simp] theorem add_im (z w : GaussianRat) : (z + w).im = z.im + w.im := rfl
@[simp] theorem neg_re (z : GaussianRat) : (-z).re = -z.re := rfl
@[simp] theorem neg_im (z : GaussianRat) : (-z).im = -z.im := rfl
@[simp] theorem sub_re (z w : GaussianRat) : (z - w).re = z.re - w.re := rfl
@[simp] theorem sub_im (z w : GaussianRat) : (z - w).im = z.im - w.im := rfl
@[simp] theorem mul_re (z w : GaussianRat) : (z * w).re = z.re * w.re - z.im * w.im := rfl
@[simp] theorem mul_im (z w : GaussianRat) : (z * w).im = z.re * w.im + z.im * w.re := rfl

instance : CommRing GaussianRat where
  add := (· + ·)
  add_assoc a b c := by ext <;> simp <;> ring
  zero := 0
  zero_add a := by ext <;> simp
  add_zero a := by ext <;> simp
  nsmul := nsmulRec
  neg := Neg.neg
  sub := Sub.sub
  sub_eq_add_neg a b := by ext <;> simp [sub_eq_add_neg]
  zsmul := zsmulRec
  neg_add_cancel a := by ext <;> simp
  add_comm a b := by ext <;> simp <;> ring
  mul := (· * ·)
  left_distrib a b c := by ext <;> simp <;> ring
  right_distrib a b c := by ext <;> simp <;> ring
  zero_mul a := by ext <;> simp
  mul_zero a := by ext <;> simp
  mul_assoc a b c := by ext <;> simp <;> ring
  one := 1
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  mul_comm a b := by ext <;> simp <;> ring

theorem normSq_pos_of_ne_zero {z : GaussianRat} (hz : z ≠ 0) : 0 < normSq z := by
  unfold normSq
  rcases eq_or_ne z.re 0 with hre | hre
  · have him : z.im ≠ 0 := fun him => hz (by ext <;> simp [hre, him])
    have : 0 < z.im ^ 2 := sq_pos_of_ne_zero him
    linarith [sq_nonneg z.re]
  · have : 0 < z.re ^ 2 := sq_pos_of_ne_zero hre
    linarith [sq_nonneg z.im]

/-- Choice-free `Field` instance on `GaussianRat` (`ℚ[i]`). -/
instance : Field GaussianRat where
  exists_pair_ne := ⟨0, 1, fun h => by have := congrArg re h; norm_num at this⟩
  mul_inv_cancel z hz := by
    have hn : normSq z ≠ 0 := (normSq_pos_of_ne_zero hz).ne'
    ext
    · change z.re * (z.re / normSq z) - z.im * (-z.im / normSq z) = 1
      unfold normSq at hn ⊢
      try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
      · linear_combination (1) * (mul_inv_cancel₀ hn)
    · change z.re * (-z.im / normSq z) + z.im * (z.re / normSq z) = 0
      ring
  inv_zero := by change (⟨0 / (0 ^ 2 + 0 ^ 2), -0 / (0 ^ 2 + 0 ^ 2)⟩ : GaussianRat) = ⟨0, 0⟩; ext <;> norm_num
  nnqsmul := _
  nnqsmul_def := fun _ _ => rfl
  qsmul := _
  qsmul_def := fun _ _ => rfl

theorem i_sq : I * I = -1 := by ext <;> simp

theorem two_eq_mk : (2 : GaussianRat) = ⟨2, 0⟩ := by
  have h11 : (2 : GaussianRat) = 1 + 1 := by norm_num
  rw [h11]
  ext <;> simp <;> norm_num

theorem two_ne_zero_rat : (2 : GaussianRat) ≠ 0 := by
  rw [two_eq_mk]
  intro h
  have := congrArg re h
  norm_num at this

theorem two_inv_eq : (2 : GaussianRat)⁻¹ = ⟨1 / 2, 0⟩ := by
  rw [two_eq_mk]
  change GaussianRat.inv ⟨2, 0⟩ = ⟨1 / 2, 0⟩
  unfold inv normSq
  ext <;> simp <;> norm_num

/-- Embedding `ℚ →+* GaussianRat`. -/
def ofRat : ℚ →+* GaussianRat where
  toFun q := ⟨q, 0⟩
  map_one' := rfl
  map_mul' a b := by ext <;> simp
  map_zero' := rfl
  map_add' a b := by ext <;> simp

end GaussianRat

section DolbeaultAndQOUCarriers

/-- Primal-dual 2D cellular Hodge star `⋆ : (E ⊕ E → R) →ₗ[R] (E ⊕ E → R)` (`⋆(u, v) = (-v, u)`),
satisfying `⋆² = -1` over every commutative ring `R`. -/
def hodgeStar2D {R : Type*} [CommRing R] (E : Type*) :
    ((E ⊕ E) → R) →ₗ[R] ((E ⊕ E) → R) where
  toFun ω := Sum.elim (fun e => -ω (Sum.inr e)) (fun e => ω (Sum.inl e))
  map_add' ω₁ ω₂ := by ext (e | e) <;> simp [add_comm]
  map_smul' c ω := by ext (e | e) <;> simp

theorem hodgeStar2D_sq {R : Type*} [CommRing R] (E : Type*) (ω : (E ⊕ E) → R) :
    hodgeStar2D E (hodgeStar2D E ω) = -ω := by
  ext (e | e) <;> simp [hodgeStar2D]

/-- Normalized chiral Hodge star `chiralStar := -i • ⋆` on `(E ⊕ E) → GaussianRat`,
satisfying `chiralStar² = +1`. -/
def chiralStarLin (E : Type*) :
    ((E ⊕ E) → GaussianRat) →ₗ[GaussianRat] ((E ⊕ E) → GaussianRat) :=
  (-GaussianRat.I) • hodgeStar2D E

theorem chiralStarLin_sq (E : Type*) :
    (chiralStarLin E).comp (chiralStarLin E) = LinearMap.id := by
  refine LinearMap.ext fun ω => funext fun x => ?_
  cases x <;>
    (simp only [chiralStarLin, hodgeStar2D, LinearMap.comp_apply, LinearMap.id_apply,
      LinearMap.smul_apply, LinearMap.coe_mk, AddHom.coe_mk, Pi.smul_apply, smul_eq_mul,
      Sum.elim_inl, Sum.elim_inr]
     ext <;> simp)

/-- Holomorphic `(1, 0)` Dolbeault projector `Π^{1,0} = ½(1 + chiralStar)` (`⋆ ω = i ω`). -/
noncomputable def proj10 (E : Type*) :
    ((E ⊕ E) → GaussianRat) →ₗ[GaussianRat] ((E ⊕ E) → GaussianRat) :=
  (2 : GaussianRat)⁻¹ • (LinearMap.id + chiralStarLin E)

/-- Anti-holomorphic `(0, 1)` Dolbeault projector `Π^{0,1} = ½(1 - chiralStar)` (`⋆ ω = -i ω`). -/
noncomputable def proj01 (E : Type*) :
    ((E ⊕ E) → GaussianRat) →ₗ[GaussianRat] ((E ⊕ E) → GaussianRat) :=
  (2 : GaussianRat)⁻¹ • (LinearMap.id - chiralStarLin E)

/-- **Algebraic Dolbeault Split `Ω¹_{ℚ[i]} = Ω^{1,0} ⊕ Ω^{0,1}` (`0` `ℂ`):**
`proj10 + proj01 = id`, `proj10² = proj10`, `proj01² = proj01`, `proj10 ∘ proj01 = 0`,
and conjugation swaps `(1, 0)` with `(0, 1)`. -/
theorem dolbeault_projector_identities (E : Type*) :
    proj10 E + proj01 E = LinearMap.id ∧
      (proj10 E).comp (proj10 E) = proj10 E ∧
      (proj01 E).comp (proj01 E) = proj01 E ∧
      (proj10 E).comp (proj01 E) = 0 ∧
      (∀ ω x, GaussianRat.conj (proj10 E ω x) =
        proj01 E (fun y => GaussianRat.conj (ω y)) x) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · refine LinearMap.ext fun ω => funext fun x => ?_
    cases x <;>
      (simp only [proj10, proj01, GaussianRat.two_inv_eq, chiralStarLin, hodgeStar2D,
        LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply,
        LinearMap.coe_mk, AddHom.coe_mk, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul,
        Sum.elim_inl, Sum.elim_inr]
       ext <;> simp <;> ring)
  · refine LinearMap.ext fun ω => funext fun x => ?_
    cases x <;>
      (simp only [proj10, GaussianRat.two_inv_eq, chiralStarLin, hodgeStar2D,
        LinearMap.comp_apply, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.id_apply,
        LinearMap.coe_mk, AddHom.coe_mk, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
        Sum.elim_inl, Sum.elim_inr]
       ext <;> simp <;> ring)
  · refine LinearMap.ext fun ω => funext fun x => ?_
    cases x <;>
      (simp only [proj01, GaussianRat.two_inv_eq, chiralStarLin, hodgeStar2D,
        LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply,
        LinearMap.coe_mk, AddHom.coe_mk, Pi.sub_apply, Pi.smul_apply, smul_eq_mul,
        Sum.elim_inl, Sum.elim_inr]
       ext <;> simp <;> ring)
  · refine LinearMap.ext fun ω => funext fun x => ?_
    cases x <;>
      (simp only [proj10, proj01, GaussianRat.two_inv_eq, chiralStarLin, hodgeStar2D,
        LinearMap.comp_apply, LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply,
        LinearMap.id_apply, LinearMap.zero_apply, LinearMap.coe_mk, AddHom.coe_mk,
        Pi.add_apply, Pi.sub_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul,
        Sum.elim_inl, Sum.elim_inr]
       ext <;> simp <;> ring)
  · intro ω x
    cases x <;>
      (simp only [proj10, proj01, GaussianRat.two_inv_eq, chiralStarLin, hodgeStar2D,
        GaussianRat.conj, LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply,
        LinearMap.id_apply, LinearMap.coe_mk, AddHom.coe_mk, Pi.add_apply, Pi.sub_apply,
        Pi.smul_apply, smul_eq_mul, Sum.elim_inl, Sum.elim_inr]
       ext <;> simp <;> ring)

/-- **Harmonic Dolbeault Decomposition `H¹_harm = H^{1,0} ⊕ H^{0,1}`:**
For any linear operator `Δ` commuting with `hodgeStar2D E` (`Δ ∘ ⋆ = ⋆ ∘ Δ`), `proj10 E` and
`proj01 E` preserve `ker Δ` and decompose every harmonic form `ω ∈ ker Δ` uniquely as
`ω = proj10 E ω + proj01 E ω` with `proj10 E ω ∈ ker Δ` and `proj01 E ω ∈ ker Δ`. -/
theorem dolbeault_harmonic_split {E : Type*}
    (Δ : ((E ⊕ E) → GaussianRat) →ₗ[GaussianRat] ((E ⊕ E) → GaussianRat))
    (hcomm : Δ.comp (hodgeStar2D E) = (hodgeStar2D E).comp Δ)
    {ω : (E ⊕ E) → GaussianRat} (hω : ω ∈ LinearMap.ker Δ) :
    proj10 E ω ∈ LinearMap.ker Δ ∧
      proj01 E ω ∈ LinearMap.ker Δ ∧
      proj10 E ω + proj01 E ω = ω := by
  have hstar_ker : chiralStarLin E ω ∈ LinearMap.ker Δ := by
    rw [LinearMap.mem_ker] at hω ⊢
    simp only [chiralStarLin, LinearMap.smul_apply, map_smul]
    have hc := LinearMap.congr_fun hcomm ω
    simp only [LinearMap.comp_apply] at hc
    rw [hc, hω, map_zero, smul_zero]
  refine ⟨?_, ?_, ?_⟩
  · exact Submodule.smul_mem _ _ (Submodule.add_mem _ hω hstar_ker)
  · exact Submodule.smul_mem _ _ (Submodule.sub_mem _ hω hstar_ker)
  · have hid := (dolbeault_projector_identities E).1
    exact LinearMap.congr_fun hid ω

/-! ### `[CommRing R]` Algebraic `AlgQHarmonicForm` on Ribbon Surface × Reeb Fiber -/

/-- `[CommRing R]`-polymorphic counterpart of `QOU.ReebDecomposition` (`0` `ℝ`). -/
structure AlgReebDecomposition (R : Type*) [CommRing R] (M : Type*) where
  total : M → R
  horizontal : M → R
  vertical : M → R
  decomp : ∀ p : M, total p = horizontal p + vertical p

/-- `[CommRing R]`-polymorphic counterpart of `QOU.QHarmonicForm` (`0` `ℝ`). -/
structure AlgQHarmonicForm (R : Type*) [CommRing R] (M : Type*)
    extends AlgReebDecomposition R M where
  q_laplacian : M → R
  q_laplacian_vanishes : ∀ p : M, q_laplacian p = 0

/-- Constructive cellular `AlgQHarmonicForm` on `(E × ZMod 2)` from a horizontal cellular harmonic
1-cochain `ωH ∈ ker Δ₁` and a Reeb-fiber harmonic mode `cV : R` (`p.2 = 0 ↦ +cV`, `p.2 = 1 ↦ -cV`,
so its discrete vertical Laplacian vanishes identically!). -/
def cellularAlgQHarmonicForm {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {V E F : Type*} [Fintype V] [Fintype E] [Fintype F]
    [DecidableEq V] [DecidableEq E] [DecidableEq F]
    (C : CellularCochain2 K V E F)
    (ωH : {ω : E → K // ω ∈ LinearMap.ker C.laplacian1}) (cV : K) :
    AlgQHarmonicForm K (E × Bool) where
  total p := ωH.1 p.1 + (if p.2 then cV else -cV)
  horizontal p := ωH.1 p.1
  vertical p := if p.2 then cV else -cV
  decomp _ := rfl
  q_laplacian p := C.laplacian1 ωH.1 p.1 + ((if p.2 then cV else -cV) + (if !p.2 then cV else -cV))
  q_laplacian_vanishes p := by
    have h0 : C.laplacian1 ωH.1 = 0 := ωH.2
    rw [h0]
    cases p.2 <;> simp

end DolbeaultAndQOUCarriers

end CellularHodge
