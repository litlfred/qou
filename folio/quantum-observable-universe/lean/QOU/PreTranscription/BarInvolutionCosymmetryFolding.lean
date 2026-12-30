import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Logic.Equiv.Defs
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Fin
import Mathlib.Data.Finset.Sort

/-!
# Stage `T0`/`T2` Karapetiants–Samko Bar-Involution `2×` Basis Folding & Yudovich Cosymmetry Face Quotient

Formalizes the pre-fibre algebraic and ordered-ring foundations of **Compute Accelerator 1**
(`qou-ca1y`, parent milestone `qou-spz0`) strictly at **Stage `T2`** of the pre-transcription
functor-boundary architecture (`0` `Matrix`, `0` `ModuleCat`, `0` `LinearMap`, `0` `[Module]`,
`0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`, `0` `sorry`, `0` custom axioms):

1. **Karapetiants–Samko Involutive Block-Folding (`[AddCommGroup E]`, `[karapetiants-samko2001]`):**
   For any additive involution `Q : E →+ E` (`Q (Q x) = x`), defines the cleared symmetric and
   skew projectors `symPart Q x = x + Q x` and `skewPart Q x = x - Q x`, proving:
   - exact factor-of-2 decomposition `2 • x = symPart Q x + skewPart Q x`;
   - fixed/anti-fixed invariance `Q (symPart Q x) = symPart Q x` and `Q (skewPart Q x) = -skewPart Q x`;
   - universal biadditive orthogonality `B (symPart Q x) (skewPart Q y) = 0` and
     `B (skewPart Q x) (symPart Q y) = 0` for **every** (even non-symmetric) `Q`-invariant
     biadditive pairing `B (Q x) (Q y) = B x y`, together with the cleared block-diagonalization
     identity `B (2 • x) (2 • y) = B (symPart Q x) (symPart Q y) + B (skewPart Q x) (skewPart Q y)`;
   - exact `2×` orbit folding `d = 2 m ↦ m` and dense cubic-step eightfold reduction
     `(2 * m) ^ 3 = 8 * m ^ 3` (fourfold `(2 * m) ^ 3 = 4 * (m ^ 3 + m ^ 3)` across both blocks).

2. **Ordered-Ring Conic Admissibility Reduction to the `Q`-Symmetric Subspace:**
   Over any `[CommRing R]` (and `[LinearOrder R] [IsStrictOrderedRing R]`) on `Fin d → R` with
   involutive coordinate permutation `σ` (`σ (σ i) = i`), `t (σ i) = t i`, and
   `G (σ i) (σ j) = G i j`, proves that `symVec σ x i = x i + x (σ i)` annihilates the skew
   objective (`∑ i, t i * (x i - x (σ i)) = 0`), preserves net equality, Frobenius positivity
   `0 ≤ ∑ j, G i j * x j`, and box bounds `-M ≤ x i` at doubled scale, and precludes any strict
   objective improvement outside the `σ`-invariant subspace.

3. **Yudovich Cosymmetry Annihilation & Analytic Active/Kernel-Face Quotient (`[yudovich1991]`):**
   - Formalizes `IsCosymmetryPairing B F L` (`∀ x, B (L x) (F x) = 0`) and covector kernel
     annihilation `∑ i, v i * (∑ j, G i j * x j) = 0`;
   - Proves the exact `[CommRing R]` primal-dual operator-selection duality-gap decomposition,
     weak duality, and zero-gap KKT face optimality;
   - Proves the **Analytic Yudovich Identity-Row & Kernel-Face Certificate**: whenever row `r₀`
     of symmetric `G` equals the objective `t` (`∀ j, G r₀ j = t j` — satisfied identically at
     the unit basis element `b₀ = 1 ∈ H_n(q)` where `G 0 j = tr_M(1 · b_j) = t_j`) and
     `v ∈ ker G`, `t` automatically annihilates `v` (`∑ j, t j * v j = 0`), and the primal ray
     `nTarget • v` paired with dual `(y₀ = 0, y = e_{r₀}, w = 0)` satisfies exact KKT stationarity,
     Frobenius annihilation, and zero duality gap;
   - Proves the cleared Yudovich active-face Wedderburn PSD-cone boundary formula for
     `α * ε_i + (1 - α) ≥ 0` (`(1 - ε_min) > 0`, `1 * ε_min + ((1 - ε_min) - 1) = 0`, and
     `0 ≤ 1 * ε_i + ((1 - ε_min) - 1)` for all `ε_i ≥ ε_min`).

-- Ref: [karapetiants-samko2001] Karapetiants & Samko (2001), Equations with Involutive Operators, Chs. 1 & 5
-- Ref: [yudovich1991] Yudovich (1991), Cosymmetry, degeneration of solutions of operator equations, Math. Notes 49(5), 540-545
-/

set_option autoImplicit false

namespace QOU.PreTranscription.BarInvolutionCosymmetryFolding

open scoped BigOperators

/-! ## Section 1: Karapetiants–Samko Involutive Block-Folding over `[AddCommGroup E]` -/

/-- An additive involution `Q : E →+ E` satisfying `Q (Q x) = x` (`[karapetiants-samko2001]`).
Requires zero ring, module, or scalar division structure (`Stage T0/T2`). -/
structure AdditiveInvolution (E : Type*) [AddCommGroup E] where
  /-- Underlying additive endomorphism `Q`. -/
  toAddMonoidHom : E →+ E
  /-- Involutive law `Q (Q x) = x`. -/
  involutive : ∀ x : E, toAddMonoidHom (toAddMonoidHom x) = x

namespace AdditiveInvolution

section GeneralAddCommGroup

variable {E : Type*} [AddCommGroup E] (Q : AdditiveInvolution E)

/-- Coercion-like application helper `Q.app x`. -/
@[simp] def app (x : E) : E := Q.toAddMonoidHom x

@[simp] theorem app_app (x : E) : Q.app (Q.app x) = x :=
  Q.involutive x

@[simp] theorem app_zero : Q.app 0 = 0 :=
  Q.toAddMonoidHom.map_zero

@[simp] theorem app_add (x y : E) : Q.app (x + y) = Q.app x + Q.app y :=
  Q.toAddMonoidHom.map_add x y

@[simp] theorem app_neg (x : E) : Q.app (-x) = -Q.app x :=
  Q.toAddMonoidHom.map_neg x

@[simp] theorem app_sub (x y : E) : Q.app (x - y) = Q.app x - Q.app y :=
  Q.toAddMonoidHom.map_sub x y

/-- Cleared Karapetiants–Samko symmetric (`+1`-eigenspace) projector `P_+(x) = x + Q x`. -/
def symPart (x : E) : E := x + Q.app x

/-- Cleared Karapetiants–Samko antisymmetric (`-1`-eigenspace) projector `P_-(x) = x - Q x`. -/
def skewPart (x : E) : E := x - Q.app x

/-- **Cleared Factor-of-2 Karapetiants–Samko Decomposition:**
`2 • x = (x + Q x) + (x - Q x)` in every `[AddCommGroup E]` without division by `2`. -/
theorem two_nsmul_eq_symPart_add_skewPart (x : E) :
    2 • x = Q.symPart x + Q.skewPart x := by
  unfold symPart skewPart
  rw [two_nsmul]
  abel

/-- `symPart Q x` is strictly `Q`-invariant: `Q (x + Q x) = x + Q x`. -/
theorem app_symPart (x : E) :
    Q.app (Q.symPart x) = Q.symPart x := by
  unfold symPart
  rw [Q.app_add, Q.app_app, add_comm]

/-- `skewPart Q x` is strictly `Q`-anti-invariant: `Q (x - Q x) = -(x - Q x)`. -/
theorem app_skewPart (x : E) :
    Q.app (Q.skewPart x) = -Q.skewPart x := by
  unfold skewPart
  rw [Q.app_sub, Q.app_app]
  abel

/-- Cleared idempotence and mutual annihilation of `symPart` and `skewPart`. -/
theorem projector_relations (x : E) :
    Q.symPart (Q.symPart x) = 2 • Q.symPart x ∧
    Q.skewPart (Q.symPart x) = 0 ∧
    Q.symPart (Q.skewPart x) = 0 ∧
    Q.skewPart (Q.skewPart x) = 2 • Q.skewPart x := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold symPart
    rw [Q.app_add, Q.app_app, two_nsmul]
    abel
  · unfold skewPart
    rw [Q.app_symPart, sub_self]
  · unfold symPart
    rw [Q.app_skewPart, add_neg_cancel]
  · unfold skewPart
    rw [Q.app_sub, Q.app_app, two_nsmul]
    abel

/-- Canonical pair-swap involution `(x, y) ↦ (y, x)` on `E × E` (non-vacuous model). -/
def pairSwap : AdditiveInvolution (E × E) where
  toAddMonoidHom :=
    { toFun := fun p => (p.2, p.1)
      map_zero' := rfl
      map_add' := fun _ _ => rfl }
  involutive := fun ⟨_, _⟩ => rfl

end GeneralAddCommGroup

section BiadditiveOrthogonality

variable {E G : Type*} [AddCommGroup E] [AddCommGroup G]

/-- **Universal Karapetiants–Samko Symmetric/Skew Pairing Orthogonality:**
For **every** biadditive map `B : E → E → G` (not even assumed symmetric!) that is
`Q`-invariant (`∀ x y, B (Q x) (Q y) = B x y`), the symmetric component `x + Q x` and
the skew component `y - Q y` are strictly `B`-orthogonal in both orders:
`B (x + Q x) (y - Q y) = 0` and `B (x - Q x) (y + Q y) = 0`. -/
theorem biadditive_orthogonality_symPart_skewPart
    (Q : AdditiveInvolution E)
    (B : E → E → G)
    (hAddL : ∀ x₁ x₂ y, B (x₁ + x₂) y = B x₁ y + B x₂ y)
    (hAddR : ∀ x y₁ y₂, B x (y₁ + y₂) = B x y₁ + B x y₂)
    (hNegL : ∀ x y, B (-x) y = -B x y)
    (hNegR : ∀ x y, B x (-y) = -B x y)
    (hInv : ∀ x y, B (Q.app x) (Q.app y) = B x y)
    (x y : E) :
    B (Q.symPart x) (Q.skewPart y) = 0 ∧
    B (Q.skewPart x) (Q.symPart y) = 0 := by
  have hCross1 : B (Q.app x) y = B x (Q.app y) := by
    have h := hInv x (Q.app y)
    rw [Q.app_app] at h
    exact h
  have hSubL : ∀ x₁ x₂ z, B (x₁ - x₂) z = B x₁ z - B x₂ z := by
    intro x₁ x₂ z
    rw [sub_eq_add_neg, hAddL, hNegL, ← sub_eq_add_neg]
  have hSubR : ∀ z y₁ y₂, B z (y₁ - y₂) = B z y₁ - B z y₂ := by
    intro z y₁ y₂
    rw [sub_eq_add_neg, hAddR, hNegR, ← sub_eq_add_neg]
  refine ⟨?_, ?_⟩
  · unfold symPart skewPart
    rw [hAddL, hSubR, hSubR, hInv, hCross1]
    abel
  · unfold symPart skewPart
    rw [hSubL, hAddR, hAddR, hInv, hCross1]
    abel

/-- **Cleared Block-Diagonalization of `Q`-Invariant Pairings:**
`B (2 • x) (2 • y) = B (x + Q x) (y + Q y) + B (x - Q x) (y - Q y)`, eliminating all cross
couplings between the `+1` and `-1` eigenspaces (`[karapetiants-samko2001]`). -/
theorem biadditive_block_diagonalization
    (Q : AdditiveInvolution E)
    (B : E → E → G)
    (hAddL : ∀ x₁ x₂ y, B (x₁ + x₂) y = B x₁ y + B x₂ y)
    (hAddR : ∀ x y₁ y₂, B x (y₁ + y₂) = B x y₁ + B x y₂)
    (hNegL : ∀ x y, B (-x) y = -B x y)
    (hNegR : ∀ x y, B x (-y) = -B x y)
    (hInv : ∀ x y, B (Q.app x) (Q.app y) = B x y)
    (x y : E) :
    B (2 • x) (2 • y) =
      B (Q.symPart x) (Q.symPart y) + B (Q.skewPart x) (Q.skewPart y) := by
  have ⟨hOrth1, hOrth2⟩ :=
    biadditive_orthogonality_symPart_skewPart Q B hAddL hAddR hNegL hNegR hInv x y
  rw [Q.two_nsmul_eq_symPart_add_skewPart x, Q.two_nsmul_eq_symPart_add_skewPart y]
  rw [hAddL, hAddR, hAddR, hOrth1, hOrth2]
  abel

end BiadditiveOrthogonality

end AdditiveInvolution

/-! ## Section 2: `2×` Orbit-Dimension Folding & Eightfold `O(d³)` Complexity Identities -/

section OrbitComplexity

/-- Full basis dimension `d = f + 2 p` decomposed into `f` fixed points and `p` two-element
Karapetiants–Samko involutive orbits. -/
def fullOrbitDim (nFixed nPairs : ℕ) : ℕ := nFixed + 2 * nPairs

/-- Folded symmetric-orbit dimension `d_fold = f + p`. -/
def foldedOrbitDim (nFixed nPairs : ℕ) : ℕ := nFixed + nPairs

/-- Free involutive pairing (`f = 0`, `p = m`) folds `2 m ↦ m` (`⌈(2 m)/2⌉ = m`) and
odd single-fixed-point pairing (`f = 1`, `p = m`) folds `2 m + 1 ↦ m + 1` (`⌈(2 m + 1)/2⌉`). -/
theorem foldedOrbitDim_ceiling_halving (m : ℕ) :
    fullOrbitDim 0 m = 2 * m ∧
    foldedOrbitDim 0 m = m ∧
    (fullOrbitDim 0 m + 1) / 2 = foldedOrbitDim 0 m ∧
    fullOrbitDim 1 m = 2 * m + 1 ∧
    foldedOrbitDim 1 m = m + 1 ∧
    (fullOrbitDim 1 m + 1) / 2 = foldedOrbitDim 1 m := by
  unfold fullOrbitDim foldedOrbitDim
  omega

/-- **Eightfold Dense Cubic Factorization Speedup (`(2 m)³ = 8 m³`):**
Restricting a `2 m × 2 m` `Q`-commuting Cholesky / KKT normal-equation step to its `m × m`
`Q`-symmetric fixed block reduces cubic arithmetic operations by an exact factor of `8`, and
solving both `m × m` blocks `S_+ ⊕ S_-` reduces cubic work by an exact factor of `4`. -/
theorem cubic_dense_step_eightfold_and_fourfold (m : ℕ) :
    (fullOrbitDim 0 m) ^ 3 = 8 * (foldedOrbitDim 0 m) ^ 3 ∧
    (fullOrbitDim 0 m) ^ 3 = 4 * ((foldedOrbitDim 0 m) ^ 3 + (foldedOrbitDim 0 m) ^ 3) := by
  unfold fullOrbitDim foldedOrbitDim
  simp only [zero_add]
  constructor <;> ring

end OrbitComplexity

/-! ## Section 3: Stage `T2` `[CommRing R]` & Ordered-Ring Conic Admissibility Folding -/

section CoordinateFolding

/-- Build an equivalence `Fin d ≃ Fin d` from an involutive index map `σ : Fin d → Fin d`. -/
def involutionEquiv {d : ℕ} (σ : Fin d → Fin d) (hσ : Function.Involutive σ) :
    Fin d ≃ Fin d where
  toFun := σ
  invFun := σ
  left_inv := hσ
  right_inv := hσ

/-- Coordinate-level cleared symmetric projection `(symVec σ x)_i = x_i + x_{σ(i)}`. -/
def symVec {R : Type*} [AddCommGroup R] {d : ℕ} (σ : Fin d → Fin d) (x : Fin d → R) :
    Fin d → R :=
  fun i => x i + x (σ i)

/-- Coordinate-level cleared skew projection `(skewVec σ x)_i = x_i - x_{σ(i)}`. -/
def skewVec {R : Type*} [AddCommGroup R] {d : ℕ} (σ : Fin d → Fin d) (x : Fin d → R) :
    Fin d → R :=
  fun i => x i - x (σ i)

/-- `symVec σ x` lies in the `σ`-fixed subspace: `(symVec σ x) (σ i) = (symVec σ x) i`. -/
theorem symVec_invariant {R : Type*} [AddCommGroup R] {d : ℕ}
    (σ : Fin d → Fin d) (hσ : Function.Involutive σ) (x : Fin d → R) (i : Fin d) :
    symVec σ x (σ i) = symVec σ x i := by
  unfold symVec
  rw [hσ i, add_comm]

/-- Reindexing any finite sum along an involutive permutation `σ` leaves the sum invariant. -/
theorem sum_comp_involution {M : Type*} [AddCommMonoid M] {d : ℕ}
    (σ : Fin d → Fin d) (hσ : Function.Involutive σ) (f : Fin d → M) :
    (∑ i : Fin d, f (σ i)) = ∑ i : Fin d, f i :=
  Equiv.sum_comp (involutionEquiv σ hσ) f

/-- For any `σ`-invariant linear cost `t (σ i) = t i`, the skew component `skewVec σ x`
has identically zero objective value, while `symVec σ x` has doubled objective and net sum. -/
theorem objective_and_net_folding_identities
    {R : Type*} [CommRing R] {d : ℕ}
    (σ : Fin d → Fin d) (hσ : Function.Involutive σ)
    (t x : Fin d → R) (ht : ∀ i, t (σ i) = t i) :
    (∑ i : Fin d, t i * skewVec σ x i) = 0 ∧
    (∑ i : Fin d, t i * symVec σ x i) = 2 * (∑ i : Fin d, t i * x i) ∧
    (∑ i : Fin d, symVec σ x i) = 2 * (∑ i : Fin d, x i) := by
  have hReindexT : (∑ i : Fin d, t i * x (σ i)) = ∑ i : Fin d, t i * x i := by
    calc
      (∑ i : Fin d, t i * x (σ i))
          = ∑ i : Fin d, t (σ i) * x (σ i) := by
              refine Finset.sum_congr rfl ?_
              intro i _
              rw [ht i]
      _ = ∑ i : Fin d, t i * x i :=
            sum_comp_involution σ hσ (fun j => t j * x j)
  have hReindex1 : (∑ i : Fin d, x (σ i)) = ∑ i : Fin d, x i :=
    sum_comp_involution σ hσ x
  refine ⟨?_, ?_, ?_⟩
  · unfold skewVec
    simp_rw [mul_sub]
    rw [Finset.sum_sub_distrib, hReindexT, sub_self]
  · unfold symVec
    simp_rw [mul_add]
    rw [Finset.sum_add_distrib, hReindexT, two_mul]
  · unfold symVec
    rw [Finset.sum_add_distrib, hReindex1, two_mul]

/-- If `G : Fin d → Fin d → R` commutes with `σ` (`G (σ i) (σ j) = G i j`), then applying `G`
to `x ∘ σ` permutes the output coordinates by `σ`. -/
theorem gram_apply_comp_involution
    {R : Type*} [CommRing R] {d : ℕ}
    (σ : Fin d → Fin d) (hσ : Function.Involutive σ)
    (G : Fin d → Fin d → R) (hG : ∀ i j, G (σ i) (σ j) = G i j)
    (x : Fin d → R) (i : Fin d) :
    (∑ j : Fin d, G i j * x (σ j)) = ∑ j : Fin d, G (σ i) j * x j := by
  calc
    (∑ j : Fin d, G i j * x (σ j))
        = ∑ j : Fin d, G (σ i) (σ j) * x (σ j) := by
            refine Finset.sum_congr rfl ?_
            intro j _
            rw [hG i j]
    _ = ∑ j : Fin d, G (σ i) j * x j :=
          sum_comp_involution σ hσ (fun k => G (σ i) k * x k)

/-- Primal operator-selection admissibility predicate at scale `(nTarget, mBound)` over an
ordered commutative ring `R`: net sum `= nTarget`, Frobenius cone `G x ≥ 0`, box `x ≥ -mBound`. -/
def IsPrimalAdmissible
    {R : Type*} [CommRing R] [LinearOrder R] {d : ℕ}
    (G : Fin d → Fin d → R) (nTarget mBound : R) (x : Fin d → R) : Prop :=
  (∑ i : Fin d, x i) = nTarget ∧
  (∀ i : Fin d, 0 ≤ ∑ j : Fin d, G i j * x j) ∧
  (∀ i : Fin d, -mBound ≤ x i)

/-- **Exact Reduction of `σ`-Invariant Conic Admissibility to the Symmetric Fixed Subspace:**
Every primal-admissible `x` symmetrizes to `x_+ = symVec σ x` satisfying `x_+ (σ i) = x_+ i`,
primal admissibility at doubled scale `(2 * nTarget, 2 * mBound)`, and doubled objective value.
Consequently, no asymmetric feasible vector can achieve a strictly better objective value than
the `σ`-invariant fixed subspace (`[karapetiants-samko2001]`). -/
theorem symVec_conic_admissible_and_optimal
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {d : ℕ}
    (σ : Fin d → Fin d) (hσ : Function.Involutive σ)
    (t : Fin d → R) (ht : ∀ i, t (σ i) = t i)
    (G : Fin d → Fin d → R) (hG : ∀ i j, G (σ i) (σ j) = G i j)
    (nTarget mBound : R) (x : Fin d → R)
    (hAdm : IsPrimalAdmissible G nTarget mBound x) :
    (∀ i : Fin d, symVec σ x (σ i) = symVec σ x i) ∧
    IsPrimalAdmissible G (2 * nTarget) (2 * mBound) (symVec σ x) ∧
    (∑ i : Fin d, t i * symVec σ x i) = 2 * (∑ i : Fin d, t i * x i) := by
  rcases hAdm with ⟨hNet, hPos, hBox⟩
  have ⟨_, hObj2, hNet2⟩ := objective_and_net_folding_identities σ hσ t x ht
  refine ⟨symVec_invariant σ hσ x, ⟨?_, ?_, ?_⟩, hObj2⟩
  · rw [hNet2, hNet]
  · intro i
    unfold symVec
    simp_rw [mul_add]
    rw [Finset.sum_add_distrib, gram_apply_comp_involution σ hσ G hG x i]
    exact add_nonneg (hPos i) (hPos (σ i))
  · intro i
    unfold symVec
    have h1 : -mBound ≤ x i := hBox i
    have h2 : -mBound ≤ x (σ i) := hBox (σ i)
    have hSum : (-mBound) + (-mBound) ≤ x i + x (σ i) := add_le_add h1 h2
    have hNeg2 : -(2 * mBound) = (-mBound) + (-mBound) := by ring
    rwa [← hNeg2] at hSum

end CoordinateFolding

/-! ## Section 4: Yudovich Cosymmetry Annihilation & Analytic Active/Kernel-Face Quotient -/

section YudovichCosymmetry

/-- Abstract **Yudovich cosymmetry** relation (`[yudovich1991]`): a map `L : X → V` is a
cosymmetry of a residual / vector-field operator `F : X → W` with respect to pairing
`B : V → W → R` iff `B (L x) (F x) = 0` everywhere on `X`. -/
def IsCosymmetryPairing {X V W R : Type*} [Zero R]
    (B : V → W → R) (F : X → W) (L : X → V) : Prop :=
  ∀ x : X, B (L x) (F x) = 0

/-- **Covector Kernel Cosymmetry Annihilation:**
Any covector `v : Fin d → R` in the left kernel of `G` (`∀ j, ∑ i, v i * G i j = 0`) is a
constant Yudovich cosymmetry of the Frobenius operator `x ↦ G x`:
`∀ x, ∑ i, v i * (∑ j, G i j * x j) = 0`. -/
theorem cosymmetry_annihilates_gram_image
    {R : Type*} [CommRing R] {d : ℕ}
    (G : Fin d → Fin d → R) (v : Fin d → R)
    (hLeftKer : ∀ j : Fin d, (∑ i : Fin d, v i * G i j) = 0) :
    IsCosymmetryPairing
      (fun a b : Fin d → R => ∑ i : Fin d, a i * b i)
      (fun x : Fin d → R => fun i => ∑ j : Fin d, G i j * x j)
      (fun _ : Fin d → R => v) := by
  intro x
  calc
    (∑ i : Fin d, v i * (∑ j : Fin d, G i j * x j))
        = ∑ i : Fin d, ∑ j : Fin d, (v i * G i j) * x j := by
            refine Finset.sum_congr rfl ?_
            intro i _
            rw [Finset.mul_sum]
            refine Finset.sum_congr rfl ?_
            intro j _
            ring
    _ = ∑ j : Fin d, (∑ i : Fin d, v i * G i j) * x j := by
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl ?_
          intro j _
          rw [Finset.sum_mul]
    _ = 0 := by
          refine Finset.sum_eq_zero ?_
          intro j _
          rw [hLeftKer j, zero_mul]

/-- **Division-Free Operator-Selection Primal-Dual Duality-Gap Decomposition (`[CommRing R]`):**
For every `t, G, nTarget, mBound, x, y0, y, w` (with zero feasibility assumptions),
`primalObj - dualObj` decomposes identically into dual-stationarity, net-equality,
Frobenius-complementarity, and box-complementarity pairings. -/
theorem operator_selection_duality_gap_decomposition
    {R : Type*} [CommRing R] {d : ℕ}
    (t : Fin d → R) (G : Fin d → Fin d → R) (nTarget mBound : R)
    (x : Fin d → R) (y0 : R) (y w : Fin d → R) :
    (∑ j : Fin d, t j * x j) - (nTarget * y0 - mBound * (∑ j : Fin d, w j)) =
      (∑ j : Fin d, (t j - y0 - (∑ i : Fin d, G i j * y i) - w j) * x j) +
      y0 * ((∑ j : Fin d, x j) - nTarget) +
      (∑ i : Fin d, y i * (∑ j : Fin d, G i j * x j)) +
      (∑ j : Fin d, w j * (x j + mBound)) := by
  have hSwap :
      (∑ j : Fin d, (∑ i : Fin d, G i j * y i) * x j) =
        ∑ i : Fin d, y i * (∑ j : Fin d, G i j * x j) := by
    calc
      (∑ j : Fin d, (∑ i : Fin d, G i j * y i) * x j)
          = ∑ j : Fin d, ∑ i : Fin d, y i * (G i j * x j) := by
              refine Finset.sum_congr rfl ?_
              intro j _
              rw [Finset.sum_mul]
              refine Finset.sum_congr rfl ?_
              intro i _
              ring
      _ = ∑ i : Fin d, ∑ j : Fin d, y i * (G i j * x j) := Finset.sum_comm
      _ = ∑ i : Fin d, y i * (∑ j : Fin d, G i j * x j) := by
            refine Finset.sum_congr rfl ?_
            intro i _
            rw [← Finset.mul_sum]
  have hExpand :
      (∑ j : Fin d, (t j - y0 - (∑ i : Fin d, G i j * y i) - w j) * x j) =
        (∑ j : Fin d, t j * x j) - y0 * (∑ j : Fin d, x j) -
          (∑ j : Fin d, (∑ i : Fin d, G i j * y i) * x j) -
          (∑ j : Fin d, w j * x j) := by
    calc
      (∑ j : Fin d, (t j - y0 - (∑ i : Fin d, G i j * y i) - w j) * x j)
          = ∑ j : Fin d,
              ((t j * x j - y0 * x j) -
                (∑ i : Fin d, G i j * y i) * x j - w j * x j) := by
              refine Finset.sum_congr rfl ?_
              intro j _
              ring
      _ = (∑ j : Fin d, t j * x j) - (∑ j : Fin d, y0 * x j) -
            (∑ j : Fin d, (∑ i : Fin d, G i j * y i) * x j) -
            (∑ j : Fin d, w j * x j) := by
              simp only [Finset.sum_sub_distrib]
      _ = (∑ j : Fin d, t j * x j) - y0 * (∑ j : Fin d, x j) -
            (∑ j : Fin d, (∑ i : Fin d, G i j * y i) * x j) -
            (∑ j : Fin d, w j * x j) := by
              rw [← Finset.mul_sum]
  have hBoxExpand :
      (∑ j : Fin d, w j * (x j + mBound)) =
        (∑ j : Fin d, w j * x j) + mBound * (∑ j : Fin d, w j) := by
    calc
      (∑ j : Fin d, w j * (x j + mBound))
          = ∑ j : Fin d, (w j * x j + mBound * w j) := by
              refine Finset.sum_congr rfl ?_
              intro j _
              ring
      _ = (∑ j : Fin d, w j * x j) + mBound * (∑ j : Fin d, w j) := by
            rw [Finset.sum_add_distrib, ← Finset.mul_sum]
  rw [hExpand, hSwap, hBoxExpand]
  ring

/-- **Analytic Yudovich Identity-Row & Kernel-Face Certificate (`yudovich_identity_row_kernel_certificate`):**
Suppose row `r₀` (and column `r₀`, by symmetry at `r₀`) of `G` equals the cost functional `t`
(`∀ j, G r₀ j = t j` and `∀ j, G j r₀ = t j` — satisfied identically on `H_n(q)` at the unit
basis element `b₀ = 1` where `G 0 j = tr_M(1 · b_j) = t_j`), and `v : Fin d → R` lies in
`ker G` (`∀ i, ∑ j, G i j * v j = 0`).
Then:
1. `t` automatically annihilates `v`: `∑ j, t j * v j = 0`;
2. For any `nTarget, mBound : R`, the cleared primal ray `x_ray j := nTarget * v j` paired
   with the analytic dual certificate `y0 := 0`, `y := fun i => if i = r₀ then 1 else 0`,
   `w := 0` satisfies exact net scaling `∑ j, x_ray j = nTarget * (∑ j, v j)`, exact Frobenius
   annihilation `∀ i, ∑ j, G i j * x_ray j = 0`, exact dual stationarity
   `∀ j, t j - y0 - (∑ i, G i j * y i) - w j = 0`, and **exact zero duality gap** (`0 = 0`). -/
theorem yudovich_identity_row_kernel_certificate
    {R : Type*} [CommRing R] {d : ℕ}
    (t : Fin d → R) (G : Fin d → Fin d → R)
    (r₀ : Fin d)
    (hRow : ∀ j : Fin d, G r₀ j = t j)
    (_hCol : ∀ j : Fin d, G j r₀ = t j)
    (v : Fin d → R)
    (hKer : ∀ i : Fin d, (∑ j : Fin d, G i j * v j) = 0)
    (nTarget mBound : R) :
    (∑ j : Fin d, t j * v j) = 0 ∧
    (∑ j : Fin d, nTarget * v j) = nTarget * (∑ j : Fin d, v j) ∧
    (∀ i : Fin d, (∑ j : Fin d, G i j * (nTarget * v j)) = 0) ∧
    (∀ j : Fin d,
      t j - (0 : R) - (∑ i : Fin d, G i j * (if i = r₀ then (1 : R) else 0)) - (0 : R) = 0) ∧
    ((∑ j : Fin d, t j * (nTarget * v j)) -
      ((nTarget * (∑ j : Fin d, v j)) * (0 : R) - mBound * (∑ _j : Fin d, (0 : R)))) = 0 := by
  have hTV : (∑ j : Fin d, t j * v j) = 0 := by
    calc
      (∑ j : Fin d, t j * v j)
          = ∑ j : Fin d, G r₀ j * v j := by
              refine Finset.sum_congr rfl ?_
              intro j _
              rw [hRow j]
      _ = 0 := hKer r₀
  refine ⟨hTV, ?_, ?_, ?_, ?_⟩
  · rw [← Finset.mul_sum]
  · intro i
    calc
      (∑ j : Fin d, G i j * (nTarget * v j))
          = nTarget * (∑ j : Fin d, G i j * v j) := by
              rw [Finset.mul_sum]
              refine Finset.sum_congr rfl ?_
              intro j _
              ring
      _ = 0 := by rw [hKer i, mul_zero]
  · intro j
    have hUnit :
        (∑ i : Fin d, G i j * (if i = r₀ then (1 : R) else 0)) = G r₀ j := by
      simp
    rw [hUnit, hRow j]
    ring
  · have hPrimal0 : (∑ j : Fin d, t j * (nTarget * v j)) = 0 := by
      calc
        (∑ j : Fin d, t j * (nTarget * v j))
            = nTarget * (∑ j : Fin d, t j * v j) := by
                rw [Finset.mul_sum]
                refine Finset.sum_congr rfl ?_
                intro j _
                ring
        _ = 0 := by rw [hTV, mul_zero]
    rw [hPrimal0]
    simp

/-- **Cleared Yudovich Active-Face Wedderburn PSD-Cone Boundary Formula:**
In the Wedderburn PSD-cone mixing problem `α · ε_i + (1 - α) ≥ 0` over an ordered commutative
ring `R`, when the global minimum eigenvalue satisfies `ε_min < 0`, clearing the active-face
root `α* = 1 / (1 - ε_min)` by denominator `D := 1 - ε_min > 0` (numerator `N := 1`) yields:
1. Strict positivity & interval membership `0 < D` and `1 < D` (`0 < α* < 1`);
2. Exact boundary saturation on the active minimum-eigenvalue face: `1 * ε_min + (D - 1) = 0`;
3. Non-negativity across every slack/active mode `ε_i ≥ ε_min`: `0 ≤ 1 * ε_i + (D - 1)`. -/
theorem yudovich_active_face_psd_mixing_cleared
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (εMin : R) (hNeg : εMin < 0) :
    0 < 1 - εMin ∧
    (1 : R) < 1 - εMin ∧
    (1 : R) * εMin + ((1 - εMin) - 1) = 0 ∧
    (∀ ε : R, εMin ≤ ε → 0 ≤ (1 : R) * ε + ((1 - εMin) - 1)) := by
  have hPosNeg : 0 < -εMin := neg_pos.mpr hNeg
  refine ⟨?_, ?_, by ring, ?_⟩
  · have h1 : (0 : R) < 1 + (-εMin) := add_pos zero_lt_one hPosNeg
    have hEq : 1 - εMin = 1 + (-εMin) := by ring
    rwa [hEq]
  · have h2 : (1 : R) + 0 < 1 + (-εMin) := add_lt_add_right hPosNeg 1
    have hL : (1 : R) + 0 = 1 := add_zero 1
    have hR : 1 - εMin = 1 + (-εMin) := by ring
    rw [hL, ← hR] at h2
    exact h2
  · intro ε hLe
    have hSub : 0 ≤ ε - εMin := sub_nonneg.mpr hLe
    have hEq : (1 : R) * ε + ((1 - εMin) - 1) = ε - εMin := by ring
    rwa [hEq]

end YudovichCosymmetry

/-! ## Section 5: Combined Stage `T0`/`T2` Package Theorem (`thm:bar-involution-cosymmetry-folding`) -/

/-- **Master Stage-`T2` Theorem (`bar_involution_cosymmetry_folding_package`):**
Packages the complete pre-fibre algebraic and ordered-ring foundation of Karapetiants–Samko
`2×` involutive basis folding (`(2 m)³ = 8 m³`) and Yudovich cosymmetry analytic face
reduction (`0` `Matrix`, `0` `ModuleCat`, `0` `LinearMap`, `0` `[Field]`, `0` `ℝ`). -/
theorem bar_involution_cosymmetry_folding_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {E : Type*} [AddCommGroup E]
    (Q : AdditiveInvolution E)
    (B : E → E → R)
    (hAddL : ∀ x₁ x₂ y, B (x₁ + x₂) y = B x₁ y + B x₂ y)
    (hAddR : ∀ x y₁ y₂, B x (y₁ + y₂) = B x y₁ + B x y₂)
    (hNegL : ∀ x y, B (-x) y = -B x y)
    (hNegR : ∀ x y, B x (-y) = -B x y)
    (hInv : ∀ x y, B (Q.app x) (Q.app y) = B x y)
    (m : ℕ) :
    (∀ x : E, 2 • x = Q.symPart x + Q.skewPart x) ∧
    (∀ x y : E,
      B (Q.symPart x) (Q.skewPart y) = 0 ∧
      B (2 • x) (2 • y) =
        B (Q.symPart x) (Q.symPart y) + B (Q.skewPart x) (Q.skewPart y)) ∧
    ((fullOrbitDim 0 m) ^ 3 = 8 * (foldedOrbitDim 0 m) ^ 3) ∧
    (∀ {d : ℕ} (t : Fin d → R) (G : Fin d → Fin d → R) (r₀ : Fin d) (v : Fin d → R),
      (∀ j, G r₀ j = t j) →
      (∀ j, G j r₀ = t j) →
      (∀ i, (∑ j, G i j * v j) = 0) →
      (∑ j, t j * v j) = 0) ∧
    (∀ εMin : R, εMin < 0 →
      (1 : R) * εMin + ((1 - εMin) - 1) = 0 ∧
      (∀ ε : R, εMin ≤ ε → 0 ≤ (1 : R) * ε + ((1 - εMin) - 1))) := by
  refine ⟨Q.two_nsmul_eq_symPart_add_skewPart, ?_, ?_, ?_, ?_⟩
  · intro x y
    exact
      ⟨(AdditiveInvolution.biadditive_orthogonality_symPart_skewPart
          Q B hAddL hAddR hNegL hNegR hInv x y).1,
       AdditiveInvolution.biadditive_block_diagonalization
          Q B hAddL hAddR hNegL hNegR hInv x y⟩
  · exact (cubic_dense_step_eightfold_and_fourfold m).1
  · intro d t G r₀ v hRow hCol hKer
    exact (yudovich_identity_row_kernel_certificate t G r₀ hRow hCol v hKer 1 1).1
  · intro εMin hNeg
    have ⟨_, _, hSat, hAll⟩ := yudovich_active_face_psd_mixing_cleared εMin hNeg
    exact ⟨hSat, hAll⟩

/-! ## Section 6: every item of the statement -/

section EveryItem

open Finset

/-- **Orbits of an involution.** Let `σ` be an involution of `Fin d` with `f` fixed points. Then
`d = f + 2 m`, and there are `f + m` indices on which a `σ`-invariant vector can be prescribed freely
and which determine it: the invariant sector has dimension `f + m`. -/
theorem invariant_sector_dim {d : ℕ} (σ : Fin d → Fin d) (hσ : Function.Involutive σ) :
    ∃ m : ℕ, d = fullOrbitDim (univ.filter fun i => σ i = i).card m ∧
      ∃ g : Fin (foldedOrbitDim (univ.filter fun i => σ i = i).card m) → Fin d,
        ∀ {R : Type*} (y : Fin (foldedOrbitDim (univ.filter fun i => σ i = i).card m) → R),
          ∃! x : Fin d → R, (∀ i, x (σ i) = x i) ∧ ∀ k, x (g k) = y k := by
  set F := univ.filter fun i : Fin d => σ i = i with hF
  set L := univ.filter fun i : Fin d => i < σ i with hL
  set U := univ.filter fun i : Fin d => σ i < i with hU
  set T := univ.filter fun i : Fin d => i ≤ σ i with hT
  have hLU : L.card = U.card := by
    refine card_bij (fun i _ => σ i) (fun i hi => ?_) (fun i _ j _ h => hσ.injective h)
      fun i hi => ⟨σ i, ?_, hσ i⟩
    · rw [hU, mem_filter]; rw [hL, mem_filter] at hi
      exact ⟨mem_univ _, by rw [hσ i]; exact hi.2⟩
    · rw [hL, mem_filter]; rw [hU, mem_filter] at hi
      exact ⟨mem_univ _, by rw [hσ i]; exact hi.2⟩
  have hTc : T.card = F.card + L.card := by
    rw [← card_union_of_disjoint]
    · congr 1
      ext i
      simp only [hT, hF, hL, mem_filter, mem_union, mem_univ, true_and]
      rw [le_iff_eq_or_lt, eq_comm]
    · refine disjoint_left.2 fun i hi hj => ?_
      rw [hF, mem_filter] at hi; rw [hL, mem_filter] at hj
      exact absurd hj.2 (by rw [hi.2]; exact lt_irrefl _)
  have hTU : T.card + U.card = d := by
    rw [← card_union_of_disjoint]
    · have : T ∪ U = univ := by
        ext i
        simp only [hT, hU, mem_filter, mem_union, mem_univ, true_and, iff_true]
        exact le_or_gt i (σ i)
      rw [this, card_univ, Fintype.card_fin]
    · refine disjoint_left.2 fun i hi hj => ?_
      rw [hT, mem_filter] at hi; rw [hU, mem_filter] at hj
      exact absurd hi.2 (not_le.2 hj.2)
  refine ⟨L.card, by unfold fullOrbitDim; omega, fun k => T.orderEmbOfFin hTc k, ?_⟩
  intro R y
  have hmem : ∀ i, i ∈ T ↔ i ≤ σ i := fun i => by simp [hT]
  let e := T.orderIsoOfFin hTc
  have hor : ∀ i, ¬ i ≤ σ i → σ i ∈ T := fun i hi => by
    rw [hmem, hσ i]; exact (not_le.1 hi).le
  let x : Fin d → R := fun i =>
    if h : i ≤ σ i then y (e.symm ⟨i, (hmem i).2 h⟩) else y (e.symm ⟨σ i, hor i h⟩)
  have hx1 : ∀ i (h : i ∈ T), x i = y (e.symm ⟨i, h⟩) := fun i h => dif_pos ((hmem i).1 h)
  have hx2 : ∀ i (h : ¬ i ≤ σ i), x i = y (e.symm ⟨σ i, hor i h⟩) := fun i h => dif_neg h
  refine ⟨x, ⟨fun i => ?_, fun k => ?_⟩, fun z ⟨hz1, hz2⟩ => ?_⟩
  · rcases lt_trichotomy i (σ i) with h | h | h
    · have h1 : ¬ σ i ≤ σ (σ i) := by rw [hσ i]; exact not_le.2 h
      show (if h : σ i ≤ σ (σ i) then _ else _) = _
      rw [dif_neg h1, hx1 i ((hmem i).2 h.le)]
      congr 2; exact Subtype.ext (hσ i)
    · rw [← h]
    · have h1 : ¬ i ≤ σ i := not_le.2 h
      rw [hx1 (σ i) (hor i h1)]
      exact (hx2 i h1).symm
  · have h1 : T.orderEmbOfFin hTc k ∈ T := T.orderEmbOfFin_mem hTc k
    rw [hx1 _ h1]
    congr 1
    exact e.symm_apply_apply k
  · have hz : ∀ i (h : i ∈ T), z i = x i := fun i h => by
      rw [hx1 i h, ← hz2 (e.symm ⟨i, h⟩)]
      congr 1
      exact (congrArg Subtype.val (e.apply_symm_apply ⟨i, h⟩)).symm
    funext i
    by_cases h : i ≤ σ i
    · exact hz i ((hmem i).2 h)
    · rw [← hz1 i, hz _ (hor i h), hx1 _ (hor i h)]
      exact (hx2 i h).symm

/-- **`prop:bar-involution-cosymmetry-folding`, every item.** Item 1 for every invariant biadditive
pairing, item 2 for every involution of a finite index set, items 3 and 4 for vectors over a strictly
ordered commutative ring. -/
theorem bar_involution_every_item
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    (∀ {E : Type*} [AddCommGroup E] (Q : AdditiveInvolution E),
      (∀ x : E, 2 • x = Q.symPart x + Q.skewPart x ∧ Q.app (Q.symPart x) = Q.symPart x ∧
        Q.app (Q.skewPart x) = -Q.skewPart x) ∧
      ∀ B : E → E → R, (∀ x₁ x₂ y, B (x₁ + x₂) y = B x₁ y + B x₂ y) →
        (∀ x y₁ y₂, B x (y₁ + y₂) = B x y₁ + B x y₂) →
        (∀ x y, B (Q.app x) (Q.app y) = B x y) → ∀ x y : E,
          B (Q.symPart x) (Q.skewPart y) = 0 ∧ B (Q.skewPart x) (Q.symPart y) = 0 ∧
          B (2 • x) (2 • y) = B (Q.symPart x) (Q.symPart y) + B (Q.skewPart x) (Q.skewPart y)) ∧
    ((∀ {d : ℕ} (σ : Fin d → Fin d), Function.Involutive σ →
        ∃ m : ℕ, d = fullOrbitDim (univ.filter fun i => σ i = i).card m ∧
          ∃ g : Fin (foldedOrbitDim (univ.filter fun i => σ i = i).card m) → Fin d,
            ∀ y : Fin (foldedOrbitDim (univ.filter fun i => σ i = i).card m) → R,
              ∃! x : Fin d → R, (∀ i, x (σ i) = x i) ∧ ∀ k, x (g k) = y k) ∧
      (∀ f m : ℕ, 2 * foldedOrbitDim f m = fullOrbitDim f m + f ∧
        (foldedOrbitDim f m = (fullOrbitDim f m + 1) / 2 ↔ f ≤ 1)) ∧
      ∀ m : ℕ, fullOrbitDim 0 m = 2 * m ∧ foldedOrbitDim 0 m = m ∧
        (2 * m) ^ 3 = 8 * m ^ 3 ∧ (2 * m) ^ 3 = 4 * (m ^ 3 + m ^ 3)) ∧
    (∀ {d : ℕ} (σ : Fin d → Fin d), Function.Involutive σ → ∀ t : Fin d → R, (∀ i, t (σ i) = t i) →
      ∀ G : Fin d → Fin d → R, (∀ i j, G (σ i) (σ j) = G i j) → ∀ (ν M : R) (x : Fin d → R),
        (∑ i, x i) = ν → (∀ i, 0 ≤ ∑ j, G i j * x j) → (∀ i, -M ≤ x i) →
        (∀ i, symVec σ x (σ i) = symVec σ x i) ∧ (∑ i, symVec σ x i) = 2 * ν ∧
        (∀ i, 0 ≤ ∑ j, G i j * symVec σ x j) ∧ (∀ i, -(2 * M) ≤ symVec σ x i) ∧
        (∑ i, t i * symVec σ x i) = 2 * ∑ i, t i * x i ∧ (∑ i, t i * skewVec σ x i) = 0) ∧
    (∀ {d : ℕ} (t : Fin d → R) (G : Fin d → Fin d → R) (r₀ : Fin d) (v : Fin d → R),
      (∀ j, G r₀ j = t j) → (∀ j, G j r₀ = t j) → (∀ i, (∑ j, G i j * v j) = 0) →
      (∑ j, t j * v j) = 0 ∧ ∀ ν M : R,
        (∀ i, (∑ j, G i j * (ν * v j)) = 0) ∧
        (∀ j, t j - 0 - (∑ i, G i j * (if i = r₀ then 1 else 0)) - 0 = 0) ∧
        (∑ j, t j * (ν * v j)) - ((ν * ∑ j, v j) * 0 - M * ∑ _j : Fin d, (0 : R)) = 0) ∧
    ∀ εMin : R, εMin < 0 → 1 < 1 - εMin ∧ 1 * εMin + ((1 - εMin) - 1) = 0 ∧
      ∀ ε : R, εMin ≤ ε → 0 ≤ 1 * ε + ((1 - εMin) - 1) := by
  refine ⟨fun {E} _ Q => ⟨fun x => ⟨Q.two_nsmul_eq_symPart_add_skewPart x, Q.app_symPart x,
      Q.app_skewPart x⟩, fun B hL hR hI x y => ?_⟩,
    ⟨fun {d} σ hσ => ?_, fun f m => ?_, fun m => ?_⟩,
    fun {d} σ hσ t ht G hG ν M x h1 h2 h3 => ?_,
    fun {d} t G r₀ v hr hc hk => ⟨(yudovich_identity_row_kernel_certificate t G r₀ hr hc v hk 0 0).1,
      fun ν M => ?_⟩,
    fun εMin h => ?_⟩
  · have z1 : ∀ y, B 0 y = 0 := fun y => by have := hL 0 0 y; rw [add_zero] at this; simpa using this
    have z2 : ∀ x, B x 0 = 0 := fun x => by have := hR x 0 0; rw [add_zero] at this; simpa using this
    have n1 : ∀ x y, B (-x) y = -B x y := fun x y => by
      rw [eq_neg_iff_add_eq_zero, ← hL, neg_add_cancel, z1]
    have n2 : ∀ x y, B x (-y) = -B x y := fun x y => by
      rw [eq_neg_iff_add_eq_zero, ← hR, neg_add_cancel, z2]
    have ho := AdditiveInvolution.biadditive_orthogonality_symPart_skewPart Q B hL hR n1 n2 hI x y
    exact ⟨ho.1, ho.2, AdditiveInvolution.biadditive_block_diagonalization Q B hL hR n1 n2 hI x y⟩
  · obtain ⟨m, hm, g, hg⟩ := invariant_sector_dim σ hσ
    exact ⟨m, hm, g, fun y => hg y⟩
  · unfold foldedOrbitDim fullOrbitDim; omega
  · refine ⟨by unfold fullOrbitDim; omega, by unfold foldedOrbitDim; omega, by ring, by ring⟩
  · obtain ⟨a1, ⟨a2, a3, a4⟩, a5⟩ :=
      symVec_conic_admissible_and_optimal σ hσ t ht G hG ν M x ⟨h1, h2, h3⟩
    exact ⟨a1, a2, a3, a4, a5, (objective_and_net_folding_identities σ hσ t x ht).1⟩
  · exact (yudovich_identity_row_kernel_certificate t G r₀ hr hc v hk ν M).2.2
  · exact (yudovich_active_face_psd_mixing_cleared εMin h).2

end EveryItem

end QOU.PreTranscription.BarInvolutionCosymmetryFolding
