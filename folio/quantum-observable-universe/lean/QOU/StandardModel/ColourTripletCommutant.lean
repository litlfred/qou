import QOU.StandardModel.OctonionCubeRootPhase

/-!
# QOU.StandardModel.ColourTripletCommutant — the octonion triple has no room for flavour

Bean `qou-x08k` (flavour fundamental `W` from the aether), follow-up to
`OctonionCubeRootPhase`: is the octonionic cube-root phase the **flavour** phase?

## Results (base ring `ℚ`, exact linear algebra)

* `D₁_isDer`, `S₁`, `T₁_apply` — a third explicit element of the colour stabiliser
  `𝔰𝔲(3) ⊂ Der(𝕆)` of `e₁`, beside `S₀, S₄` from `OctonionColourTripletComplexType`.
* `commutant_matrix` — **the commutant of colour is `ℚ[J]`.**  A rational operator on `ℚ⁶` that
  commutes with the three colour generators `T₀, T₁, T₄` is `a·1 + b·J6`.
* `commutant_end` — the same statement for linear endomorphisms, against the actual
  `su3ToEndTriplet` images.
* `commutant_commutative` — any two operators commuting with colour commute with each other.
  So a **non-abelian** flavour algebra (in particular `𝔰𝔲(3)_f`) cannot act on the octonionic
  colour triple commuting with colour.
* `no_cubeRoot_phase_in_commutant` — over `ℚ` the commutant contains no nontrivial cube root of
  unity at all (combines `commutant_end` with `colourTriple_no_rational_cubeRoot_phase`).

## Answer to the question

The phase `Ω = ½(√3·J − 1)` of `OctonionCubeRootPhase` lies in the commutant, so it is a
function of `J`, i.e. of **colour's own** complex structure: it is the centre (`N`-ality) of
colour `SU(3)`, not of a second group.  A flavour `SU(3)` commuting with colour cannot live on
the same six-dimensional carrier, since the commutant there is the commutative field `ℚ(J)`.
So, **on this carrier, the octonion phase is the colour phase, and flavour needs a different
carrier** (a tensor factor or another fibre, i.e. the multi-fibre route).  What the two share is
only the abstract `ℤ/3` grading forced by any degree-3 volume form
(`FlavourCentralPhase.phase_pow_of_volume`), not an operator.

Scope: commuting with colour is the standard requirement that flavour and colour be
independent symmetries; a flavour action that does not commute with colour is not excluded here.
-/

namespace QOU.StandardModel.ColourTripletCommutant

open QOU.MathlibExt.OctonionDerivations QOU.StandardModel
  QOU.StandardModel.ColourTripletComplexType QOU.StandardModel.OctonionCubeRootPhase

/-! ## Operators from kernels

A coordinate kernel `M : m → n → R` gives the operator `kop M : (n → R) →ₗ[R] (m → R)`;
`ent X i j` reads an entry back.  -/

section Kernel

set_option linter.unusedSectionVars false

variable {R : Type*} [CommRing R]
variable {m n p m' n' : Type*} [Fintype n] [Fintype p] [Fintype n']

/-- The operator with kernel `M`: `(kop M v) a = Σ_b M a b · v b`. -/
def kop (M : m → n → R) : (n → R) →ₗ[R] (m → R) :=
  LinearMap.pi fun a => ∑ b, M a b • LinearMap.proj b

theorem kop_apply (M : m → n → R) (v : n → R) (a : m) : kop M v a = ∑ b, M a b * v b := by
  simp [kop, LinearMap.sum_apply]

variable [DecidableEq n] [DecidableEq p] [DecidableEq n']

/-- The `(i, j)` entry of an operator on coordinate spaces: the `i`-th coordinate of `X eⱼ`. -/
def ent (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) : R := X (Pi.single j 1) i

theorem ent_kop (M : m → n → R) (i : m) (j : n) : ent (kop M) i j = M i j := by
  simp [ent, kop_apply, Pi.single_apply]

theorem single_eq_smul (k : n) (c : R) :
    (Pi.single k c : n → R) = c • (Pi.single k (1 : R) : n → R) := by
  ext i; simp [Pi.single_apply]

/-- Every operator is the operator of its entries. -/
theorem apply_eq_sum (X : (n → R) →ₗ[R] (m → R)) (v : n → R) (i : m) :
    X v i = ∑ k, ent X i k * v k := by
  conv_lhs => rw [← Finset.univ_sum_single v, map_sum]
  rw [Finset.sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [single_eq_smul, LinearMap.map_smul, Pi.smul_apply, smul_eq_mul, mul_comm, ent]

/-- Two operators with the same entries are equal. -/
theorem ext_ent {X Y : (n → R) →ₗ[R] (m → R)} (h : ∀ i j, ent X i j = ent Y i j) : X = Y :=
  LinearMap.ext fun v => funext fun i => by rw [apply_eq_sum, apply_eq_sum]; simp only [h]

theorem ent_comp (X : (n → R) →ₗ[R] (m → R)) (Y : (p → R) →ₗ[R] (n → R)) (i : m) (j : p) :
    ent (X ∘ₗ Y) i j = ∑ k, ent X i k * ent Y k j := by
  rw [ent, LinearMap.comp_apply, apply_eq_sum]; rfl

theorem ent_add (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X + Y) i j = ent X i j + ent Y i j := rfl

theorem ent_sub (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X - Y) i j = ent X i j - ent Y i j := rfl

theorem ent_neg (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (-X) i j = -ent X i j := rfl

theorem ent_smul (c : R) (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (c • X) i j = c * ent X i j := rfl

theorem ent_zero (i : m) (j : n) : ent (0 : (n → R) →ₗ[R] (m → R)) i j = 0 := rfl

theorem ent_one (i j : n) : ent (1 : Module.End R (n → R)) i j = if i = j then 1 else 0 := by
  simp [ent, Pi.single_apply]

theorem ent_mul (X Y : Module.End R (n → R)) (i j : n) :
    ent (X * Y) i j = ∑ k, ent X i k * ent Y k j :=
  ent_comp X Y i j

end Kernel


/-! ## A third colour generator -/

/-- Third stabiliser element (support on `e₂ … e₇`). -/
def D₁ : Module.End ℚ (Fin 8 → ℚ) :=
  kop ![![(0 : ℚ), 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, -1, 0, 0, 0, 0], ![0, 0, 1, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, -1], ![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 1, 0, 0, 0]]

theorem D₁_isDer (u v : Fin 8 → ℚ) :
    D₁ (octMul u v) = octMul (D₁ u) v + octMul u (D₁ v) := by
  funext k
  fin_cases k <;> simp [D₁, octMul, kop_apply, Fin.sum_univ_eight] <;> ring

theorem D₁_mem_Der𝕆 : D₁ ∈ Der𝕆 := by
  rw [Der𝕆, MathlibExt.DerivationRankNullity.mem_ker_leibnizDefect_iff]
  intro x y
  simpa using D₁_isDer x y

/-- `D₁` as an element of `su3 stdIm`. -/
def S₁ : ↥(su3 stdIm) :=
  ⟨⟨D₁, D₁_mem_Der𝕆⟩, by
    rw [mem_su3_iff]
    funext k
    fin_cases k <;> simp [D₁, stdIm, kop_apply, Fin.sum_univ_eight]⟩

/-- The triplet restriction of `S₁`. -/
def T₁ : Module.End ℚ (Fin 6 → ℚ) := su3ToEndTriplet S₁

theorem T₁_apply (x : Fin 6 → ℚ) : T₁ x = ![-x 1, x 0, -x 5, 0, 0, x 2] := by
  funext k
  fin_cases k <;>
    simp [T₁, S₁, D₁, su3ToEndTriplet_apply, π6, emb6, kop_apply, Fin.sum_univ_eight]

/-! ## Kernel operators of the three generators and of `J6` -/

def A₀ : Module.End ℚ (Fin 6 → ℚ) :=
  kop ![![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (-1 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (-1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)]]

def A₁ : Module.End ℚ (Fin 6 → ℚ) :=
  kop ![![(0 : ℚ), (-1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (-1 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)]]

def A₄ : Module.End ℚ (Fin 6 → ℚ) :=
  kop ![![(0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (-1 : ℚ)], ![(-1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)]]

def AJ : Module.End ℚ (Fin 6 → ℚ) :=
  kop ![![(0 : ℚ), (0 : ℚ), (-1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (-1 : ℚ)], ![(1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (-1 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)]]

/-! ## The commutant, in coordinates -/

set_option maxHeartbeats 4000000 in
/-- **The commutant of colour is `ℚ[J]`** (matrix form). -/
theorem commutant_matrix (X : Module.End ℚ (Fin 6 → ℚ))
    (h0 : X * A₀ = A₀ * X) (h1 : X * A₁ = A₁ * X) (h4 : X * A₄ = A₄ * X) :
    X = ent X 0 0 • (1 : Module.End ℚ (Fin 6 → ℚ)) + ent X 2 0 • AJ := by
  have e0 : ent X 0 4 + ent X 4 0 = 0 := by
    have := congrArg (fun T => ent T 0 0) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e1 : ent X 4 1 = 0 := by
    have := congrArg (fun T => ent T 0 1) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e2 : -ent X 0 3 + ent X 4 2 = 0 := by
    have := congrArg (fun T => ent T 0 2) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e3 : ent X 0 2 + ent X 4 3 = 0 := by
    have := congrArg (fun T => ent T 0 3) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e4 : -ent X 0 0 + ent X 4 4 = 0 := by
    have := congrArg (fun T => ent T 0 4) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e5 : ent X 4 5 = 0 := by
    have := congrArg (fun T => ent T 0 5) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e6 : ent X 1 4 = 0 := by
    have := congrArg (fun T => ent T 1 0) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e7 : -ent X 1 3 = 0 := by
    have := congrArg (fun T => ent T 1 2) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e8 : ent X 1 2 = 0 := by
    have := congrArg (fun T => ent T 1 3) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e9 : -ent X 1 0 = 0 := by
    have := congrArg (fun T => ent T 1 4) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e10 : ent X 2 4 - ent X 3 0 = 0 := by
    have := congrArg (fun T => ent T 2 0) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e11 : -ent X 3 1 = 0 := by
    have := congrArg (fun T => ent T 2 1) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e12 : -ent X 2 3 - ent X 3 2 = 0 := by
    have := congrArg (fun T => ent T 2 2) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e13 : ent X 2 2 - ent X 3 3 = 0 := by
    have := congrArg (fun T => ent T 2 3) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e14 : -ent X 2 0 - ent X 3 4 = 0 := by
    have := congrArg (fun T => ent T 2 4) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e15 : -ent X 3 5 = 0 := by
    have := congrArg (fun T => ent T 2 5) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e16 : ent X 2 0 + ent X 3 4 = 0 := by
    have := congrArg (fun T => ent T 3 0) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e17 : ent X 2 1 = 0 := by
    have := congrArg (fun T => ent T 3 1) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e18 : ent X 2 2 - ent X 3 3 = 0 := by
    have := congrArg (fun T => ent T 3 2) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e19 : ent X 2 3 + ent X 3 2 = 0 := by
    have := congrArg (fun T => ent T 3 3) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e20 : ent X 2 4 - ent X 3 0 = 0 := by
    have := congrArg (fun T => ent T 3 4) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e21 : ent X 2 5 = 0 := by
    have := congrArg (fun T => ent T 3 5) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e22 : -ent X 0 0 + ent X 4 4 = 0 := by
    have := congrArg (fun T => ent T 4 0) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e23 : -ent X 0 1 = 0 := by
    have := congrArg (fun T => ent T 4 1) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e24 : -ent X 0 2 - ent X 4 3 = 0 := by
    have := congrArg (fun T => ent T 4 2) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e25 : -ent X 0 3 + ent X 4 2 = 0 := by
    have := congrArg (fun T => ent T 4 3) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e26 : -ent X 0 4 - ent X 4 0 = 0 := by
    have := congrArg (fun T => ent T 4 4) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e27 : -ent X 0 5 = 0 := by
    have := congrArg (fun T => ent T 4 5) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e28 : ent X 5 4 = 0 := by
    have := congrArg (fun T => ent T 5 0) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e29 : -ent X 5 3 = 0 := by
    have := congrArg (fun T => ent T 5 2) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e30 : ent X 5 2 = 0 := by
    have := congrArg (fun T => ent T 5 3) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e31 : -ent X 5 0 = 0 := by
    have := congrArg (fun T => ent T 5 4) h0
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₀] at this; linarith
  have e32 : ent X 0 1 + ent X 1 0 = 0 := by
    have := congrArg (fun T => ent T 0 0) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e33 : -ent X 0 0 + ent X 1 1 = 0 := by
    have := congrArg (fun T => ent T 0 1) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e34 : ent X 0 5 + ent X 1 2 = 0 := by
    have := congrArg (fun T => ent T 0 2) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e35 : ent X 1 3 = 0 := by
    have := congrArg (fun T => ent T 0 3) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e36 : ent X 1 4 = 0 := by
    have := congrArg (fun T => ent T 0 4) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e37 : -ent X 0 2 + ent X 1 5 = 0 := by
    have := congrArg (fun T => ent T 0 5) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e38 : -ent X 0 0 + ent X 1 1 = 0 := by
    have := congrArg (fun T => ent T 1 0) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e39 : -ent X 0 1 - ent X 1 0 = 0 := by
    have := congrArg (fun T => ent T 1 1) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e40 : -ent X 0 2 + ent X 1 5 = 0 := by
    have := congrArg (fun T => ent T 1 2) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e41 : -ent X 0 3 = 0 := by
    have := congrArg (fun T => ent T 1 3) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e42 : -ent X 0 4 = 0 := by
    have := congrArg (fun T => ent T 1 4) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e43 : -ent X 0 5 - ent X 1 2 = 0 := by
    have := congrArg (fun T => ent T 1 5) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e44 : ent X 2 1 + ent X 5 0 = 0 := by
    have := congrArg (fun T => ent T 2 0) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e45 : -ent X 2 0 + ent X 5 1 = 0 := by
    have := congrArg (fun T => ent T 2 1) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e46 : ent X 2 5 + ent X 5 2 = 0 := by
    have := congrArg (fun T => ent T 2 2) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e47 : ent X 5 3 = 0 := by
    have := congrArg (fun T => ent T 2 3) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e48 : ent X 5 4 = 0 := by
    have := congrArg (fun T => ent T 2 4) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e49 : -ent X 2 2 + ent X 5 5 = 0 := by
    have := congrArg (fun T => ent T 2 5) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e50 : ent X 3 1 = 0 := by
    have := congrArg (fun T => ent T 3 0) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e51 : -ent X 3 0 = 0 := by
    have := congrArg (fun T => ent T 3 1) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e52 : ent X 3 5 = 0 := by
    have := congrArg (fun T => ent T 3 2) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e53 : -ent X 3 2 = 0 := by
    have := congrArg (fun T => ent T 3 5) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e54 : ent X 4 1 = 0 := by
    have := congrArg (fun T => ent T 4 0) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e55 : -ent X 4 0 = 0 := by
    have := congrArg (fun T => ent T 4 1) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e56 : ent X 4 5 = 0 := by
    have := congrArg (fun T => ent T 4 2) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e57 : -ent X 4 2 = 0 := by
    have := congrArg (fun T => ent T 4 5) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e58 : -ent X 2 0 + ent X 5 1 = 0 := by
    have := congrArg (fun T => ent T 5 0) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e59 : -ent X 2 1 - ent X 5 0 = 0 := by
    have := congrArg (fun T => ent T 5 1) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e60 : -ent X 2 2 + ent X 5 5 = 0 := by
    have := congrArg (fun T => ent T 5 2) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e61 : -ent X 2 3 = 0 := by
    have := congrArg (fun T => ent T 5 3) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e62 : -ent X 2 4 = 0 := by
    have := congrArg (fun T => ent T 5 4) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e63 : -ent X 2 5 - ent X 5 2 = 0 := by
    have := congrArg (fun T => ent T 5 5) h1
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₁] at this; linarith
  have e64 : -ent X 0 2 - ent X 2 0 = 0 := by
    have := congrArg (fun T => ent T 0 0) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e65 : ent X 0 5 - ent X 2 1 = 0 := by
    have := congrArg (fun T => ent T 0 1) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e66 : ent X 0 0 - ent X 2 2 = 0 := by
    have := congrArg (fun T => ent T 0 2) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e67 : -ent X 2 3 = 0 := by
    have := congrArg (fun T => ent T 0 3) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e68 : -ent X 2 4 = 0 := by
    have := congrArg (fun T => ent T 0 4) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e69 : -ent X 0 1 - ent X 2 5 = 0 := by
    have := congrArg (fun T => ent T 0 5) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e70 : -ent X 1 2 + ent X 5 0 = 0 := by
    have := congrArg (fun T => ent T 1 0) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e71 : ent X 1 5 + ent X 5 1 = 0 := by
    have := congrArg (fun T => ent T 1 1) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e72 : ent X 1 0 + ent X 5 2 = 0 := by
    have := congrArg (fun T => ent T 1 2) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e73 : ent X 5 3 = 0 := by
    have := congrArg (fun T => ent T 1 3) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e74 : ent X 5 4 = 0 := by
    have := congrArg (fun T => ent T 1 4) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e75 : -ent X 1 1 + ent X 5 5 = 0 := by
    have := congrArg (fun T => ent T 1 5) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e76 : ent X 0 0 - ent X 2 2 = 0 := by
    have := congrArg (fun T => ent T 2 0) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e77 : ent X 0 1 + ent X 2 5 = 0 := by
    have := congrArg (fun T => ent T 2 1) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e78 : ent X 0 2 + ent X 2 0 = 0 := by
    have := congrArg (fun T => ent T 2 2) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e79 : ent X 0 3 = 0 := by
    have := congrArg (fun T => ent T 2 3) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e80 : ent X 0 4 = 0 := by
    have := congrArg (fun T => ent T 2 4) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e81 : ent X 0 5 - ent X 2 1 = 0 := by
    have := congrArg (fun T => ent T 2 5) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e82 : -ent X 3 2 = 0 := by
    have := congrArg (fun T => ent T 3 0) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e83 : ent X 3 5 = 0 := by
    have := congrArg (fun T => ent T 3 1) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e84 : ent X 3 0 = 0 := by
    have := congrArg (fun T => ent T 3 2) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e85 : -ent X 3 1 = 0 := by
    have := congrArg (fun T => ent T 3 5) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e86 : -ent X 4 2 = 0 := by
    have := congrArg (fun T => ent T 4 0) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e87 : ent X 4 5 = 0 := by
    have := congrArg (fun T => ent T 4 1) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e88 : ent X 4 0 = 0 := by
    have := congrArg (fun T => ent T 4 2) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e89 : -ent X 4 1 = 0 := by
    have := congrArg (fun T => ent T 4 5) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e90 : -ent X 1 0 - ent X 5 2 = 0 := by
    have := congrArg (fun T => ent T 5 0) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e91 : -ent X 1 1 + ent X 5 5 = 0 := by
    have := congrArg (fun T => ent T 5 1) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e92 : -ent X 1 2 + ent X 5 0 = 0 := by
    have := congrArg (fun T => ent T 5 2) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e93 : -ent X 1 3 = 0 := by
    have := congrArg (fun T => ent T 5 3) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e94 : -ent X 1 4 = 0 := by
    have := congrArg (fun T => ent T 5 4) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  have e95 : -ent X 1 5 - ent X 5 1 = 0 := by
    have := congrArg (fun T => ent T 5 5) h4
    simp [ent_mul, ent_kop, Fin.sum_univ_six, A₄] at this; linarith
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j <;> simp [AJ, ent_add, ent_smul, ent_one, ent_kop] <;> linarith

/-! ## Bridge to the actual colour action -/

theorem T₀_eq_A₀ : T₀ = A₀ :=
  LinearMap.ext fun x => funext fun k => by
    fin_cases k <;> simp [T₀_apply, A₀, kop_apply, Fin.sum_univ_six]

theorem T₁_eq_A₁ : T₁ = A₁ :=
  LinearMap.ext fun x => funext fun k => by
    fin_cases k <;> simp [T₁_apply, A₁, kop_apply, Fin.sum_univ_six]

theorem T₄_eq_A₄ : T₄ = A₄ :=
  LinearMap.ext fun x => funext fun k => by
    fin_cases k <;> simp [T₄_apply, A₄, kop_apply, Fin.sum_univ_six]

theorem J6_eq_AJ : J6 = AJ :=
  LinearMap.ext fun x => funext fun k => by
    fin_cases k <;> simp [J6_apply, AJ, kop_apply, Fin.sum_univ_six]

/-- **The commutant of colour is `ℚ[J6]`** (operator form): an endomorphism of the colour
triple commuting with the colour generators `T₀, T₁, T₄` is `a • 1 + b • J6`. -/
theorem commutant_end (M : Module.End ℚ (Fin 6 → ℚ))
    (h0 : M * T₀ = T₀ * M) (h1 : M * T₁ = T₁ * M) (h4 : M * T₄ = T₄ * M) :
    ∃ a b : ℚ, M = a • 1 + b • J6 := by
  rw [T₀_eq_A₀] at h0
  rw [T₁_eq_A₁] at h1
  rw [T₄_eq_A₄] at h4
  exact ⟨ent M 0 0, ent M 2 0, by rw [J6_eq_AJ]; exact commutant_matrix M h0 h1 h4⟩

/-- **Operators commuting with colour commute with each other.**  The commutant is
commutative, so no non-abelian flavour algebra acts on the octonionic colour triple
commuting with colour. -/
theorem commutant_commutative (M N : Module.End ℚ (Fin 6 → ℚ))
    (hM0 : M * T₀ = T₀ * M) (hM1 : M * T₁ = T₁ * M) (hM4 : M * T₄ = T₄ * M)
    (hN0 : N * T₀ = T₀ * N) (hN1 : N * T₁ = T₁ * N) (hN4 : N * T₄ = T₄ * N) :
    M * N = N * M := by
  obtain ⟨a, b, rfl⟩ := commutant_end M hM0 hM1 hM4
  obtain ⟨c, d, rfl⟩ := commutant_end N hN0 hN1 hN4
  have hJ : Commute J6 J6 := Commute.refl _
  apply Commute.eq
  apply Commute.add_left <;> apply Commute.add_right <;>
    first
    | exact ((Commute.one_left _).smul_left _).smul_right _
    | exact ((Commute.one_right _).smul_left _).smul_right _
    | exact (hJ.smul_left _).smul_right _

/-- **No cube-root phase commutes with colour over `ℚ`.** -/
theorem no_cubeRoot_phase_in_commutant (M : Module.End ℚ (Fin 6 → ℚ))
    (h0 : M * T₀ = T₀ * M) (h1 : M * T₁ = T₁ * M) (h4 : M * T₄ = T₄ * M) :
    M * M + M + 1 ≠ 0 := by
  obtain ⟨a, b, rfl⟩ := commutant_end M h0 h1 h4
  exact colourTriple_no_rational_cubeRoot_phase a b

end QOU.StandardModel.ColourTripletCommutant
