/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

/-!
# Division-Free Magnus Expansion, Discrete Chen Iterated-Sum Algebra, and Drinfeld–Kohno Associator Braid Conjugation (`qou-oaex`, `qou-0yxl`, `qou-5ufw`)

Pure-algebraic Tier-A formalization over general `[Ring A]` and `[CommRing R]` (`0 sorry`,
`0` custom axioms, `0 [Field]`, `0 Real.*`, `0` `QOU.*` upward imports) of Pillars 1 & 2 of the
algebraic exponential / holonomy / associator programme:

1. **§1 — Pillar 1a: Divided-Power Exponential Jet Ring `EGFJet3 A` & All-`N` Discrete Magnus Expansion (`[Ring A]`):**
   - Constructs the cubic exponential / divided-power jet ring `EGFJet3 A` (`(c₀, c₁, c₂, c₃)`
     representing `c₀ + c₁ ε + c₂ ε²/2! + c₃ ε³/3!`) with binomial multiplication
     `(a * b)_n = ∑_{k=0}^n C(n, k) a_k b_{n-k}` (`instRingEGFJet3` over any `[Ring A]`).
   - Defines `expEGF3 X = ⟨1, X, X², X³⟩`, proving `expEGF3 X * expEGF3 (-X) = 1` with **unit**
     constant term `1` and **zero** division in arbitrary characteristic.
   - Proves by induction on `N : ℕ` (using the Jacobi identity to telescope triple commutators!)
     the **All-`N` Denominator-Free Discrete Transfer-Matrix Magnus Theorem** for the ordered
     product `orderedExpProd X N = expEGF3 (X 0) * ⋯ * expEGF3 (X (N - 1))`:
     - `orderedExpProd_c0`: `(orderedExpProd X N).c0 = 1`;
     - `orderedExpProd_c1_eq_magnus1`: `(orderedExpProd X N).c1 = ∑_{i < N} X i`;
     - `orderedExpProd_c2_eq_magnus2`:
       `(orderedExpProd X N).c2 = (magnus1 X N)² + magnus2Two X N`, where
       `magnus2Two X N = ∑_{0 ≤ i < j < N} [X i, X j]` (`2 Ω₂`);
     - `orderedExpProd_two_mul_c3_eq_magnus3`:
       `2 * (orderedExpProd X N).c3 = 2 * (magnus1 X N)³ + 3 * (magnus1 X N * magnus2Two X N + magnus2Two X N * magnus1 X N) + magnus3Twelve X N`,
       where `magnus3Twelve X N` (`12 Ω₃`) combines the `1/12` Dynkin pair self-commutators and
       `1/6` Magnus triple Lie commutators `[X i, [X j, X k]] + [[X i, X j], X k]`.

2. **§2 — Pillar 1b: Discrete Chen Iterated Sums, Functorial Path Concatenation, & Hoffman Quasi-Shuffle / Ree–Chen Shuffle (`[Semiring A]` / `[CommRing R]`):**
   - Defines discrete iterated simplex sums `chenSum X w a b` over `a ≤ t₁ < t₂ < ⋯ < t_r < b`.
   - Proves **Chen's Multiplicative Path-Concatenation Identity** (`chenSum_concat`) over any
     (possibly non-commutative) `[Semiring A]`: for `a ≤ b ≤ c`,
     `chenSum X w a c = ∑_{(u, v) ∈ wordSplits w} chenSum X u a b * chenSum X v b c`.
   - Proves the **Hoffman Discrete Quasi-Shuffle Product Identity** (`chenIterSum_mul_eq_quasiShuffle`)
     over `[CommRing R]`: `chenIterSum u a b * chenIterSum v a b` equals the sum over all
     quasi-shuffles (`<`, `>`, and diagonal collision `=`), and specializes to the exact
     **Ree–Chen Shuffle Identity** (`chenIterSum_mul_eq_reeShuffle_of_orthog`) whenever step
     supports or square-zero 1-forms have vanishing pointwise diagonal collisions.

3. **§3 — Pillar 2: Drinfeld–Kohno Semidirect Quasi-Yang–Baxter Equivalence & Division-Free Cubic Associator Conjugation (`[Ring A]` / `[CommRing R]`):**
   - Proves at the **exact monoid/group semidirect level** (`braidRel_iff_quasiYBE`) that for any
     `Sym3`-equivariant monoid `M` and invertible associator `Φ ∈ Mˣ`, the conjugated braid
     generators `σ₁ = (R₁₂, s₀₁)` and `σ₂ = Φ⁻¹ * (R₂₃, s₁₂) * Φ` satisfy `σ₁ * σ₂ * σ₁ = σ₂ * σ₁ * σ₂`
     **if and only if** the quasi-Yang–Baxter equation holds in `M`.
   - Proves at the **division-free cubic `EGFJet3 A` KZ chord level** (`drinfeld_associator_braid_relation_deg3`)
     that for **every** `[Ring A]` and **every** `Sym3`-equivariant 3-strand Drinfeld–Kohno chord
     datum `D : ThreeStrandDKSpec A`, setting `R₁₂ = (expEGF3 (3 * t₀₁), s₀₁)`,
     `R₂₃ = (expEGF3 (3 * t₁₂), s₁₂)`, and `Φ = (⟨1, 0, 3 * [t₀₁, t₁₂], 0⟩, e)` (representing
     Drinfeld's rational associator jet `1 + (1/24) h² [t₁₂, t₂₃] + 0 · h³` cleared of denominators
     via `X = 3 t`!) satisfies `Φ * Φ⁻¹ = 1` AND **`σ₁ * σ₂ * σ₁ = σ₂ * σ₁ * σ₂` identically
     through cubic order (`c₀, c₁, c₂, c₃`)**!
   - Proves **`unconjugated_braid_defect_deg2`**: without `Φ`, `(σ₁ * R₂₃ * σ₁).jet.c2 - (R₂₃ * σ₁ * R₂₃).jet.c2 = -18 * [t₀₁, t₁₂]`,
     and instantiates `ThreeStrandDKSpec (Matrix (Fin 2) (Fin 2) R)` on the integral `GL₂(ℤ)`
     standard representation of `S₃` where `-18 * [t₀₁, t₁₂] ≠ 0` over `ℤ` (`matrixSym3DK_unconjugated_ne`).

-- Ref: [blanes-casas-oteo-ros2009] S. Blanes, F. Casas, J. A. Oteo, J. Ros, The Magnus expansion and some of its applications, Phys. Rep. 470 (2009), arXiv:0810.5488.
-- Ref: [drinfeld1990] V. G. Drinfeld, Quasi-Hopf algebras, Leningrad Math. J. 1 (1990), 1419–1457.
-- Ref: [drinfeld1991] V. G. Drinfeld, On quasitriangular quasi-Hopf algebras and on a group that is closely connected with Gal(Q̄/Q), Leningrad Math. J. 2 (1991), 829–860.
-- Ref: [kohno1987] T. Kohno, Monodromy representations of braid groups and Yang–Baxter equations, Ann. Inst. Fourier 37 (1987), 139–160.
-- Ref: [barnatan1995] D. Bar-Natan, On the Vassiliev knot invariants, Topology 34 (1995), 423–472.
-- Ref: [kassel1995] C. Kassel, Quantum Groups, GTM 155, Springer (1995).
-/

set_option autoImplicit false

namespace MathlibExt.MagnusChenAndAssociatorConjugation

open scoped BigOperators

/-! ## §1. Divided-Power Exponential Jet Ring `EGFJet3 A` & All-`N` Discrete Magnus Expansion -/

section MagnusExpansion

/-- Lie commutator `[x, y] = x * y - y * x` in any associative ring `A`.

    TODO upstream: `Mathlib.Algebra.Lie.OfAssociative` — shorthand associative commutator helper. -/
def lieComm {A : Type*} [Ring A] (x y : A) : A :=
  x * y - y * x

/-- Jacobi identity `[x, [y, z]] + [y, [z, x]] + [z, [x, y]] = 0` in any associative ring `A`.

    TODO upstream: `Mathlib.Algebra.Lie.OfAssociative` — associative Jacobi identity. -/
theorem lieComm_jacobi {A : Type*} [Ring A] (x y z : A) :
    lieComm x (lieComm y z) + lieComm y (lieComm z x) + lieComm z (lieComm x y) = 0 := by
  unfold lieComm
  noncomm_ring

/-- Antisymmetry `lieComm y x = -lieComm x y` in any associative ring `A`.

    TODO upstream: `Mathlib.Algebra.Lie.OfAssociative` — skew-symmetry of `lieComm`. -/
theorem lieComm_swap {A : Type*} [Ring A] (x y : A) :
    lieComm y x = -lieComm x y := by
  unfold lieComm
  noncomm_ring

/-- Symmetric Jacobi rearrangement `[x, [y, z]] + [y, [x, z]] = 2 * [x, [y, z]] - [[x, y], z]`.

    TODO upstream: `Mathlib.Algebra.Lie.OfAssociative` — symmetrized adjoint identity. -/
theorem lieComm_symm_adj {A : Type*} [Ring A] (x y z : A) :
    lieComm x (lieComm y z) + lieComm y (lieComm x z) =
      2 * lieComm x (lieComm y z) - lieComm (lieComm x y) z := by
  unfold lieComm
  noncomm_ring

/-- Cubic divided-power / exponential-generating-function jet carrier `EGFJet3 A`, where
`⟨c0, c1, c2, c3⟩` represents `c0 + c1 ε + c2 ε²/2! + c3 ε³/3!` without denominators over any type `A`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.Basic` — truncated divided-power jet ring. -/
@[ext]
structure EGFJet3 (A : Type*) where
  /-- Degree-0 slot (`1`). -/
  c0 : A
  /-- Degree-1 slot (`ε`). -/
  c1 : A
  /-- Degree-2 divided-power slot (`ε² / 2!`). -/
  c2 : A
  /-- Degree-3 divided-power slot (`ε³ / 3!`). -/
  c3 : A
  deriving DecidableEq

/-- `Zero` on `EGFJet3 A`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.Basic` — `Zero` on `EGFJet3`. -/
instance instZeroEGFJet3 {A : Type*} [Ring A] : Zero (EGFJet3 A) where
  zero := ⟨0, 0, 0, 0⟩

/-- `One` on `EGFJet3 A`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.Basic` — `One` on `EGFJet3`. -/
instance instOneEGFJet3 {A : Type*} [Ring A] : One (EGFJet3 A) where
  one := ⟨1, 0, 0, 0⟩

/-- Pointwise addition on `EGFJet3 A`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.Basic` — `Add` on `EGFJet3`. -/
instance instAddEGFJet3 {A : Type*} [Ring A] : Add (EGFJet3 A) where
  add x y := ⟨x.c0 + y.c0, x.c1 + y.c1, x.c2 + y.c2, x.c3 + y.c3⟩

/-- Pointwise negation on `EGFJet3 A`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.Basic` — `Neg` on `EGFJet3`. -/
instance instNegEGFJet3 {A : Type*} [Ring A] : Neg (EGFJet3 A) where
  neg x := ⟨-x.c0, -x.c1, -x.c2, -x.c3⟩

/-- Binomial / Hurwitz divided-power multiplication `(x * y)_n = ∑_{k=0}^n C(n, k) x_k y_{n-k}` on
`EGFJet3 A` over **any** `[Ring A]`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.Basic` — Hurwitz product on `EGFJet3`. -/
instance instMulEGFJet3 {A : Type*} [Ring A] : Mul (EGFJet3 A) where
  mul x y :=
    ⟨x.c0 * y.c0,
     x.c0 * y.c1 + x.c1 * y.c0,
     x.c0 * y.c2 + 2 * (x.c1 * y.c1) + x.c2 * y.c0,
     x.c0 * y.c3 + 3 * (x.c1 * y.c2) + 3 * (x.c2 * y.c1) + x.c3 * y.c0⟩

@[simp] private theorem egf_zero_c0 {A : Type*} [Ring A] : (0 : EGFJet3 A).c0 = 0 := rfl
@[simp] private theorem egf_zero_c1 {A : Type*} [Ring A] : (0 : EGFJet3 A).c1 = 0 := rfl
@[simp] private theorem egf_zero_c2 {A : Type*} [Ring A] : (0 : EGFJet3 A).c2 = 0 := rfl
@[simp] private theorem egf_zero_c3 {A : Type*} [Ring A] : (0 : EGFJet3 A).c3 = 0 := rfl
@[simp] private theorem egf_one_c0 {A : Type*} [Ring A] : (1 : EGFJet3 A).c0 = 1 := rfl
@[simp] private theorem egf_one_c1 {A : Type*} [Ring A] : (1 : EGFJet3 A).c1 = 0 := rfl
@[simp] private theorem egf_one_c2 {A : Type*} [Ring A] : (1 : EGFJet3 A).c2 = 0 := rfl
@[simp] private theorem egf_one_c3 {A : Type*} [Ring A] : (1 : EGFJet3 A).c3 = 0 := rfl
@[simp] private theorem egf_add_c0 {A : Type*} [Ring A] (x y : EGFJet3 A) : (x + y).c0 = x.c0 + y.c0 := rfl
@[simp] private theorem egf_add_c1 {A : Type*} [Ring A] (x y : EGFJet3 A) : (x + y).c1 = x.c1 + y.c1 := rfl
@[simp] private theorem egf_add_c2 {A : Type*} [Ring A] (x y : EGFJet3 A) : (x + y).c2 = x.c2 + y.c2 := rfl
@[simp] private theorem egf_add_c3 {A : Type*} [Ring A] (x y : EGFJet3 A) : (x + y).c3 = x.c3 + y.c3 := rfl
@[simp] private theorem egf_neg_c0 {A : Type*} [Ring A] (x : EGFJet3 A) : (-x).c0 = -x.c0 := rfl
@[simp] private theorem egf_neg_c1 {A : Type*} [Ring A] (x : EGFJet3 A) : (-x).c1 = -x.c1 := rfl
@[simp] private theorem egf_neg_c2 {A : Type*} [Ring A] (x : EGFJet3 A) : (-x).c2 = -x.c2 := rfl
@[simp] private theorem egf_neg_c3 {A : Type*} [Ring A] (x : EGFJet3 A) : (-x).c3 = -x.c3 := rfl
@[simp] private theorem egf_mul_c0 {A : Type*} [Ring A] (x y : EGFJet3 A) :
    (x * y).c0 = x.c0 * y.c0 := rfl
@[simp] private theorem egf_mul_c1 {A : Type*} [Ring A] (x y : EGFJet3 A) :
    (x * y).c1 = x.c0 * y.c1 + x.c1 * y.c0 := rfl
@[simp] private theorem egf_mul_c2 {A : Type*} [Ring A] (x y : EGFJet3 A) :
    (x * y).c2 = x.c0 * y.c2 + 2 * (x.c1 * y.c1) + x.c2 * y.c0 := rfl
@[simp] private theorem egf_mul_c3 {A : Type*} [Ring A] (x y : EGFJet3 A) :
    (x * y).c3 = x.c0 * y.c3 + 3 * (x.c1 * y.c2) + 3 * (x.c2 * y.c1) + x.c3 * y.c0 := rfl

/-- Genuine `Ring` structure on `EGFJet3 A` over any (possibly non-commutative) `[Ring A]`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.Basic` — `Ring` instance on `EGFJet3`. -/
instance instRingEGFJet3 {A : Type*} [Ring A] : Ring (EGFJet3 A) where
  add_assoc a b c := by ext <;> exact add_assoc _ _ _
  zero_add a := by ext <;> exact zero_add _
  add_zero a := by ext <;> exact add_zero _
  nsmul n x := ⟨n • x.c0, n • x.c1, n • x.c2, n • x.c3⟩
  nsmul_zero x := by ext <;> exact zero_nsmul _
  nsmul_succ n x := by ext <;> exact succ_nsmul _ n
  zsmul z x := ⟨z • x.c0, z • x.c1, z • x.c2, z • x.c3⟩
  zsmul_zero' x := by ext <;> exact zero_zsmul _
  zsmul_succ' n x := by ext <;> exact SubNegMonoid.zsmul_succ' n _
  zsmul_neg' n x := by ext <;> exact SubNegMonoid.zsmul_neg' n _
  neg_add_cancel a := by ext <;> exact neg_add_cancel _
  add_comm a b := by ext <;> exact add_comm _ _
  zero_mul a := by ext <;> simp
  mul_zero a := by ext <;> simp
  mul_assoc a b c := by ext <;> simp <;> noncomm_ring
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  left_distrib a b c := by ext <;> simp <;> noncomm_ring
  right_distrib a b c := by ext <;> simp <;> noncomm_ring

/-- Divided-power formal exponential `expEGF3 X = ⟨1, X, X², X³⟩` in `EGFJet3 A`, requiring
**zero** division over any `[Ring A]`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.Basic` — truncated formal exponential in
    `EGFJet3`. -/
def expEGF3 {A : Type*} [Ring A] (X : A) : EGFJet3 A :=
  ⟨1, X, X * X, X * X * X⟩

/-- **Exact Cubic Inverse Law (`expEGF3 X * expEGF3 (-X) = 1` over any `[Ring A]`):**
unlike polynomial truncation in `A[ε]/(ε⁴)`, the divided-power jet ring `EGFJet3 A` satisfies
`expEGF3 X * expEGF3 (-X) = 1` with **unit** constant term `1` and **zero** scalar denominators.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.Basic` — unit invertibility of `expEGF3`. -/
theorem expEGF3_mul_neg {A : Type*} [Ring A] (X : A) :
    expEGF3 X * expEGF3 (-X) = 1 ∧ expEGF3 (-X) * expEGF3 X = 1 := by
  constructor <;>
  · ext
    · simp [expEGF3]
    · simp [expEGF3]
    · simp only [expEGF3, egf_mul_c2, egf_one_c2]; noncomm_ring
    · simp only [expEGF3, egf_mul_c3, egf_one_c3]; noncomm_ring

/-- Two-step Baker–Campbell–Hausdorff / Magnus identity in `EGFJet3 A` over any `[Ring A]`:
for `S = X + Y`, `M₂ = [X, Y]` (`= 2 Ω₂`), and `M₃ = [X, [X, Y]] + [Y, [Y, X]]` (`= 12 Ω₃`),
`(expEGF3 X * expEGF3 Y).c1 = S`, `(expEGF3 X * expEGF3 Y).c2 = S² + M₂`, and
`2 * (expEGF3 X * expEGF3 Y).c3 = 2 * S³ + 3 * (S * M₂ + M₂ * S) + M₃`.

    TODO upstream: `Mathlib.Algebra.Lie.BakerCampbellHausdorff` — division-free cubic BCH identity. -/
theorem bch_deg3_egf {A : Type*} [Ring A] (X Y : A) :
    let T := expEGF3 X * expEGF3 Y
    let S := X + Y
    let M₂ := lieComm X Y
    let M₃ := lieComm X (lieComm X Y) + lieComm Y (lieComm Y X)
    T.c0 = 1 ∧
      T.c1 = S ∧
      T.c2 = S * S + M₂ ∧
      2 * T.c3 = 2 * (S * S * S) + 3 * (S * M₂ + M₂ * S) + M₃ := by
  dsimp only [expEGF3, lieComm]
  refine ⟨one_mul 1, ?_, ?_, ?_⟩
  · change 1 * Y + X * 1 = X + Y; noncomm_ring
  · change 1 * (Y * Y) + 2 * (X * Y) + (X * X) * 1 = _; noncomm_ring
  · change 2 * (1 * (Y * Y * Y) + 3 * (X * (Y * Y)) + 3 * ((X * X) * Y) + (X * X * X) * 1) = _
    noncomm_ring

/-- Time-ordered transfer matrix `orderedExpProd X N = expEGF3 (X 0) * ⋯ * expEGF3 (X (N - 1))`
in `EGFJet3 A`.

    TODO upstream: `Mathlib.Algebra.Lie.BakerCampbellHausdorff` — discrete time-ordered exponential
    product. -/
def orderedExpProd {A : Type*} [Ring A] (X : ℕ → A) : ℕ → EGFJet3 A
  | 0 => 1
  | N + 1 => orderedExpProd X N * expEGF3 (X N)

/-- First Magnus generator `magnus1 X N = ∑_{i < N} X i` (`Ω₁`).

    TODO upstream: `Mathlib.Algebra.Lie.BakerCampbellHausdorff` — degree-1 discrete Magnus sum. -/
def magnus1 {A : Type*} [Ring A] (X : ℕ → A) (N : ℕ) : A :=
  ∑ i ∈ Finset.range N, X i

/-- Doubled second Magnus generator `magnus2Two X N = ∑_{j < N} ∑_{i < j} [X i, X j]` (`2 Ω₂`).

    TODO upstream: `Mathlib.Algebra.Lie.BakerCampbellHausdorff` — cleared degree-2 discrete Magnus
    commutator sum. -/
def magnus2Two {A : Type*} [Ring A] (X : ℕ → A) (N : ℕ) : A :=
  ∑ j ∈ Finset.range N, ∑ i ∈ Finset.range j, lieComm (X i) (X j)

/-- Twelve-times third Magnus generator `magnus3Twelve X N` (`12 Ω₃`):
combines the `1/12` Dynkin pair self-commutators `∑_{i < j < N} ([X i, [X i, X j]] + [X j, [X j, X i]])`
and `2 * ∑_{i < j < k < N} ([X i, [X j, X k]] + [[X i, X j], X k])` (`= 12 * (1/6) ∑_{i<j<k} ...`).

    TODO upstream: `Mathlib.Algebra.Lie.BakerCampbellHausdorff` — cleared degree-3 discrete Magnus
    iterated-commutator sum. -/
def magnus3Twelve {A : Type*} [Ring A] (X : ℕ → A) (N : ℕ) : A :=
  (∑ j ∈ Finset.range N, ∑ i ∈ Finset.range j,
      (lieComm (X i) (lieComm (X i) (X j)) + lieComm (X j) (lieComm (X j) (X i)))) +
    2 * (∑ k ∈ Finset.range N, ∑ j ∈ Finset.range k, ∑ i ∈ Finset.range j,
      (lieComm (X i) (lieComm (X j) (X k)) + lieComm (lieComm (X i) (X j)) (X k)))

/-- Step recurrence for `magnus1`: `magnus1 X (N + 1) = magnus1 X N + X N`.

    TODO upstream: `Mathlib.Algebra.Lie.BakerCampbellHausdorff` — step recurrence of `magnus1`. -/
theorem magnus1_succ {A : Type*} [Ring A] (X : ℕ → A) (N : ℕ) :
    magnus1 X (N + 1) = magnus1 X N + X N :=
  Finset.sum_range_succ _ N

/-- Step recurrence for `magnus2Two`: `magnus2Two X (N + 1) = magnus2Two X N + [magnus1 X N, X N]`.

    TODO upstream: `Mathlib.Algebra.Lie.BakerCampbellHausdorff` — step recurrence of `magnus2Two`. -/
theorem magnus2Two_succ {A : Type*} [Ring A] (X : ℕ → A) (N : ℕ) :
    magnus2Two X (N + 1) = magnus2Two X N + lieComm (magnus1 X N) (X N) := by
  unfold magnus2Two magnus1
  rw [Finset.sum_range_succ]
  congr 1
  unfold lieComm
  rw [Finset.sum_mul, Finset.mul_sum, ← Finset.sum_sub_distrib]

/-- **Jacobi-Telescoped Step Recurrence for `magnus3Twelve` (`[Ring A]`):**
`magnus3Twelve X (N + 1) = magnus3Twelve X N + [S, [S, Y]] + [Y, [Y, S]] + 3 * [M₂, Y]`
where `S = magnus1 X N`, `M₂ = magnus2Two X N`, and `Y = X N`.

    TODO upstream: `Mathlib.Algebra.Lie.BakerCampbellHausdorff` — Jacobi-telescoped recurrence of
    degree-3 discrete Magnus generator. -/
theorem magnus3Twelve_succ {A : Type*} [Ring A] (X : ℕ → A) (N : ℕ) :
    magnus3Twelve X (N + 1) =
      magnus3Twelve X N +
        lieComm (magnus1 X N) (lieComm (magnus1 X N) (X N)) +
        lieComm (X N) (lieComm (X N) (magnus1 X N)) +
        3 * lieComm (magnus2Two X N) (X N) := by
  set Y := X N
  have hS_sq : ∀ m : ℕ,
      lieComm (magnus1 X m) (lieComm (magnus1 X m) Y) =
        (∑ i ∈ Finset.range m, lieComm (X i) (lieComm (X i) Y)) +
          (2 * ∑ j ∈ Finset.range m, ∑ i ∈ Finset.range j, lieComm (X i) (lieComm (X j) Y)) -
          lieComm (magnus2Two X m) Y := by
    intro m
    induction m with
    | zero =>
      simp [magnus1, magnus2Two, lieComm]
    | succ r ih =>
      have hlin_l : ∀ a b z : A, lieComm (a + b) z = lieComm a z + lieComm b z := by
        intro a b z; unfold lieComm; noncomm_ring
      have hlin_r : ∀ a b z : A, lieComm z (a + b) = lieComm z a + lieComm z b := by
        intro a b z; unfold lieComm; noncomm_ring
      rw [magnus1_succ, magnus2Two_succ, hlin_l (magnus1 X r) (X r) Y,
        hlin_r _ _ (magnus1 X r + X r), hlin_l (magnus1 X r) (X r),
        hlin_l (magnus1 X r) (X r), ih, hlin_l (magnus2Two X r)]
      have hcross : lieComm (magnus1 X r) (lieComm (X r) Y) +
          lieComm (X r) (lieComm (magnus1 X r) Y) =
          2 * (∑ i ∈ Finset.range r, lieComm (X i) (lieComm (X r) Y)) -
            lieComm (lieComm (magnus1 X r) (X r)) Y := by
        have h1 : lieComm (magnus1 X r) (lieComm (X r) Y) =
            ∑ i ∈ Finset.range r, lieComm (X i) (lieComm (X r) Y) := by
          unfold magnus1 lieComm
          rw [Finset.sum_mul, Finset.mul_sum, ← Finset.sum_sub_distrib]
        have h2 : lieComm (X r) (lieComm (magnus1 X r) Y) =
            ∑ i ∈ Finset.range r, lieComm (X r) (lieComm (X i) Y) := by
          unfold magnus1 lieComm
          simp only [Finset.sum_mul, Finset.mul_sum, mul_sub, sub_mul, ← Finset.sum_sub_distrib]
        have h3 : lieComm (lieComm (magnus1 X r) (X r)) Y =
            ∑ i ∈ Finset.range r, lieComm (lieComm (X i) (X r)) Y := by
          unfold magnus1 lieComm
          simp only [Finset.sum_mul, Finset.mul_sum, mul_sub, sub_mul, ← Finset.sum_sub_distrib]
        rw [h1, h2, h3, ← Finset.sum_add_distrib, Finset.mul_sum, ← Finset.sum_sub_distrib]
        refine Finset.sum_congr rfl fun i _ => ?_
        exact lieComm_symm_adj (X i) (X r) Y
      have hcross' :
          lieComm (X r) (lieComm (magnus1 X r) Y) =
            2 * (∑ i ∈ Finset.range r, lieComm (X i) (lieComm (X r) Y)) -
              lieComm (lieComm (magnus1 X r) (X r)) Y -
              lieComm (magnus1 X r) (lieComm (X r) Y) := by
        rw [← hcross]
        abel
      rw [Finset.sum_range_succ _ r, Finset.sum_range_succ _ r, hcross']
      noncomm_ring
  unfold magnus3Twelve
  rw [Finset.sum_range_succ _ N, Finset.sum_range_succ _ N]
  have hpair_split :
      (∑ i ∈ Finset.range N, (lieComm (X i) (lieComm (X i) Y) + lieComm Y (lieComm Y (X i)))) =
      (∑ i ∈ Finset.range N, lieComm (X i) (lieComm (X i) Y)) +
        lieComm Y (lieComm Y (magnus1 X N)) := by
    rw [Finset.sum_add_distrib]
    congr 1
    unfold magnus1 lieComm
    simp only [Finset.sum_mul, Finset.mul_sum, mul_sub, sub_mul, ← Finset.sum_sub_distrib]
  have htriple_split :
      (∑ j ∈ Finset.range N, ∑ i ∈ Finset.range j,
        (lieComm (X i) (lieComm (X j) Y) + lieComm (lieComm (X i) (X j)) Y)) =
      (∑ j ∈ Finset.range N, ∑ i ∈ Finset.range j, lieComm (X i) (lieComm (X j) Y)) +
        lieComm (magnus2Two X N) Y := by
    simp_rw [Finset.sum_add_distrib]
    congr 1
    unfold magnus2Two lieComm
    simp only [Finset.sum_mul, Finset.mul_sum, mul_sub, sub_mul, ← Finset.sum_sub_distrib]
  rw [hpair_split, htriple_split, hS_sq N]
  noncomm_ring

/-- **All-`N` Denominator-Free Discrete Transfer-Matrix Magnus Theorem (`[Ring A]`, `0 [Field]`):**
For every associative ring `A`, every step sequence `X : ℕ → A`, and every horizon `N : ℕ`, the
time-ordered exponential product `T = orderedExpProd X N` equals `exp(Ω₁ + Ω₂ + Ω₃ + ⋯)` in
`EGFJet3 A`, with exact division-free components:
- `T.c0 = 1`,
- `T.c1 = magnus1 X N` (`Ω₁ = ∑_{i < N} X_i`),
- `T.c2 = (magnus1 X N)² + magnus2Two X N` (`2 Ω₂ = ∑_{i < j < N} [X_i, X_j]`),
- `2 * T.c3 = 2 * (magnus1 X N)³ + 3 * (magnus1 X N * magnus2Two X N + magnus2Two X N * magnus1 X N) + magnus3Twelve X N`.

    TODO upstream: `Mathlib.Algebra.Lie.BakerCampbellHausdorff` — all-`N` discrete Magnus theorem
    through cubic order over `[Ring A]`. -/
theorem orderedExpProd_magnus_deg3 {A : Type*} [Ring A] (X : ℕ → A) (N : ℕ) :
    let T := orderedExpProd X N
    let S := magnus1 X N
    let M₂ := magnus2Two X N
    let M₃ := magnus3Twelve X N
    T.c0 = 1 ∧
      T.c1 = S ∧
      T.c2 = S * S + M₂ ∧
      2 * T.c3 = 2 * (S * S * S) + 3 * (S * M₂ + M₂ * S) + M₃ := by
  induction N with
  | zero =>
    simp [orderedExpProd, magnus1, magnus2Two, magnus3Twelve]
  | succ m ih =>
    rcases ih with ⟨hc0, hc1, hc2, hc3⟩
    dsimp only [orderedExpProd]
    set Tm := orderedExpProd X m
    set S := magnus1 X m
    set M₂ := magnus2Two X m
    set M₃ := magnus3Twelve X m
    set Y := X m
    have hc0' : (Tm * expEGF3 Y).c0 = 1 := by
      change Tm.c0 * 1 = 1
      rw [hc0, one_mul]
    have hc1' : (Tm * expEGF3 Y).c1 = magnus1 X (m + 1) := by
      change Tm.c0 * Y + Tm.c1 * 1 = _
      rw [hc0, hc1, magnus1_succ]
      noncomm_ring
    have hc2' : (Tm * expEGF3 Y).c2 =
        magnus1 X (m + 1) * magnus1 X (m + 1) + magnus2Two X (m + 1) := by
      change Tm.c0 * (Y * Y) + 2 * (Tm.c1 * Y) + Tm.c2 * 1 = _
      rw [hc0, hc1, hc2, magnus1_succ, magnus2Two_succ]
      unfold lieComm
      noncomm_ring
    have hc3' : 2 * (Tm * expEGF3 Y).c3 =
        2 * (magnus1 X (m + 1) * magnus1 X (m + 1) * magnus1 X (m + 1)) +
          3 * (magnus1 X (m + 1) * magnus2Two X (m + 1) +
            magnus2Two X (m + 1) * magnus1 X (m + 1)) +
          magnus3Twelve X (m + 1) := by
      have hmul3 : 2 * (Tm * expEGF3 Y).c3 =
          2 * (Tm.c0 * (Y * Y * Y)) + 6 * (Tm.c1 * (Y * Y)) + 6 * (Tm.c2 * Y) +
            (2 * Tm.c3) * 1 := by
        change 2 * (Tm.c0 * (Y * Y * Y) + 3 * (Tm.c1 * (Y * Y)) + 3 * (Tm.c2 * Y) +
          Tm.c3 * 1) = _
        noncomm_ring
      rw [hmul3, hc0, hc1, hc2, hc3, magnus1_succ, magnus2Two_succ, magnus3Twelve_succ]
      unfold lieComm
      noncomm_ring
    exact ⟨hc0', hc1', hc2', hc3'⟩

end MagnusExpansion

/-! ## §2. Discrete Chen Iterated Sums, Functorial Concatenation, & Hoffman Quasi-Shuffle -/

section ChenIteratedSums

/-- Discrete Chen iterated simplex sum `chenSum X w a b` of a word `w : List L` over strict
integer times `a ≤ t₁ < t₂ < ⋯ < t_r < b` in any `[Semiring A]`.

    TODO upstream: `Mathlib.Algebra.FreeAlgebra` — discrete Chen iterated path sum. -/
def chenSum {L A : Type*} [Semiring A] (X : ℕ → L → A) : List L → ℕ → ℕ → A
  | [], _, _ => 1
  | l :: ws, a, b => ∑ t ∈ Finset.Ico a b, X t l * chenSum X ws (t + 1) b

/-- All ordered deconcatenations `(u, v)` of a word `w : List L` such that `u ++ v = w`.

    TODO upstream: `Mathlib.Data.List.Inits` — ordered word deconcatenations for coproduct. -/
def wordSplits {L : Type*} : List L → List (List L × List L)
  | [] => [([], [])]
  | l :: ws => ([], l :: ws) :: (wordSplits ws).map (fun p => (l :: p.1, p.2))

/-- Every pair `(u, v) ∈ wordSplits w` satisfies `u ++ v = w`.

    TODO upstream: `Mathlib.Data.List.Inits` — correctness of `wordSplits`. -/
theorem append_eq_of_mem_wordSplits {L : Type*} {w : List L} {p : List L × List L}
    (hp : p ∈ wordSplits w) : p.1 ++ p.2 = w := by
  induction w generalizing p with
  | nil =>
    simp only [wordSplits, List.mem_singleton] at hp
    subst hp
    rfl
  | cons l ws ih =>
    simp only [wordSplits, List.mem_cons, List.mem_map] at hp
    rcases hp with rfl | ⟨q, hq, rfl⟩
    · rfl
    · simp [ih hq]

/-- Helper interchanging `∑ t ∈ s` with `(xs.map ...).sum` in any `[Semiring A]`.

    TODO upstream: `Mathlib.Algebra.BigOperators.Group.Finset.Basic` — `Finset.sum` vs `List.sum`. -/
private theorem sum_Ico_list_sum_mul {α A : Type*} [Semiring A]
    (s : Finset ℕ) (f : ℕ → A) (xs : List α) (g : ℕ → α → A) (h : α → A) :
    (∑ t ∈ s, f t * (xs.map (fun p => g t p * h p)).sum) =
      (xs.map (fun p => (∑ t ∈ s, f t * g t p) * h p)).sum := by
  induction xs with
  | nil => simp
  | cons x rest ih =>
    simp only [List.map_cons, List.sum_cons, mul_add, Finset.sum_add_distrib, ih,
      Finset.sum_mul, mul_assoc]

private theorem sum_Ico_succ_top_local {M : Type*} [AddCommMonoid M]
    {a b : ℕ} (hab : a ≤ b) (f : ℕ → M) :
    (∑ t ∈ Finset.Ico a (b + 1), f t) = (∑ t ∈ Finset.Ico a b, f t) + f b := by
  have hIco : Finset.Ico a (b + 1) = insert b (Finset.Ico a b) := by
    ext t
    simp only [Finset.mem_Ico, Finset.mem_insert]
    omega
  have hnot : b ∉ Finset.Ico a b := by
    simp only [Finset.mem_Ico]
    omega
  rw [hIco, Finset.sum_insert hnot, add_comm]

private theorem sum_Ico_consecutive_local {M : Type*} [AddCommMonoid M]
    (f : ℕ → M) {a b c : ℕ} (hab : a ≤ b) (hbc : b ≤ c) :
    (∑ t ∈ Finset.Ico a b, f t) + (∑ t ∈ Finset.Ico b c, f t) =
      ∑ t ∈ Finset.Ico a c, f t := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hbc
  induction k with
  | zero =>
    simp
  | succ m ih =>
    rw [show b + (m + 1) = (b + m) + 1 by omega,
      sum_Ico_succ_top_local (Nat.le_add_right b m) f,
      sum_Ico_succ_top_local (le_trans hab (Nat.le_add_right b m)) f,
      ← add_assoc, ih (Nat.le_add_right b m)]

/-- **Chen's Multiplicative Path-Concatenation Identity (`[Semiring A]`, non-commutative!):**
For all `a ≤ b ≤ c` and every word `w : List L`,
`chenSum X w a c = ∑_{(u, v) ∈ wordSplits w} chenSum X u a b * chenSum X v b c`,
proving that the formal Chen generating series `T(a, c) = T(a, b) * T(b, c)` is a functorial
multiplicative transfer operator on intervals.

    TODO upstream: `Mathlib.Algebra.FreeAlgebra` — Chen path-concatenation coproduct identity. -/
theorem chenSum_concat {L A : Type*} [Semiring A] (X : ℕ → L → A) (w : List L)
    {a b c : ℕ} (hab : a ≤ b) (hbc : b ≤ c) :
    chenSum X w a c =
      ((wordSplits w).map (fun p => chenSum X p.1 a b * chenSum X p.2 b c)).sum := by
  induction w generalizing a with
  | nil =>
    simp [chenSum, wordSplits]
  | cons l ws ih =>
    simp only [chenSum, wordSplits, List.map_cons, List.sum_cons, one_mul, List.map_map]
    rw [← sum_Ico_consecutive_local _ hab hbc, add_comm]
    congr 1
    have hstep :
        (∑ t ∈ Finset.Ico a b, X t l * chenSum X ws (t + 1) c) =
        ∑ t ∈ Finset.Ico a b, X t l *
          ((wordSplits ws).map (fun p => chenSum X p.1 (t + 1) b * chenSum X p.2 b c)).sum := by
      refine Finset.sum_congr rfl fun t ht => ?_
      have htb : t + 1 ≤ b := (Finset.mem_Ico.mp ht).2
      rw [ih htb]
    rw [hstep]
    exact sum_Ico_list_sum_mul (Finset.Ico a b) (fun t => X t l) (wordSplits ws)
      (fun t p => chenSum X p.1 (t + 1) b) (fun p => chenSum X p.2 b c)

/-- Scalar discrete iterated sum `chenIterSum u a b` of a list `u : List (ℕ → R)` of discrete
1-forms over `[CommRing R]`.

    TODO upstream: `Mathlib.RingTheory.Shuffles` — discrete iterated sum of scalar sequences. -/
def chenIterSum {R : Type*} [CommRing R] : List (ℕ → R) → ℕ → ℕ → R
  | [], _, _ => 1
  | f :: fs, a, b => ∑ t ∈ Finset.Ico a b, f t * chenIterSum fs (t + 1) b

/-- **Hoffman Quasi-Shuffle Product (`quasiShuffle`)** on words `List (ℕ → R)`, combining left-first
(`<`), right-first (`>`), and pointwise-product diagonal collision (`=`) merges.

    TODO upstream: `Mathlib.RingTheory.Shuffles` — Hoffman quasi-shuffle product on words. -/
def quasiShuffle {R : Type*} [CommRing R] :
    List (ℕ → R) → List (ℕ → R) → List (List (ℕ → R))
  | [], v => [v]
  | f :: fs, [] => [f :: fs]
  | f :: fs, g :: gs =>
      (quasiShuffle fs (g :: gs)).map (fun w => f :: w) ++
        ((quasiShuffle (f :: fs) gs).map (fun w => g :: w) ++
          (quasiShuffle fs gs).map (fun w => (fun t => f t * g t) :: w))
termination_by u v => u.length + v.length

/-- Pure **Ree–Chen Shuffle Product (`reeShuffle`)** on words `List (ℕ → R)` (omitting diagonal
collisions).

    TODO upstream: `Mathlib.RingTheory.Shuffles` — Ree–Chen shuffle product on words. -/
def reeShuffle {α : Type*} : List α → List α → List (List α)
  | [], v => [v]
  | f :: fs, [] => [f :: fs]
  | f :: fs, g :: gs =>
      (reeShuffle fs (g :: gs)).map (fun w => f :: w) ++
        (reeShuffle (f :: fs) gs).map (fun w => g :: w)
termination_by u v => u.length + v.length

/-- Trichotomy decomposition of a product of two sums over `Finset.Ico a b` into `s < t`, `t < s`,
and the diagonal `s = t`.

    TODO upstream: `Mathlib.Data.Finset.Interval` — square-to-simplex trichotomy on `Finset.Ico`. -/
private theorem sum_Ico_mul_sum_Ico_trichotomy {R : Type*} [CommRing R]
    (a b : ℕ) (F G : ℕ → R) :
    (∑ s ∈ Finset.Ico a b, F s) * (∑ t ∈ Finset.Ico a b, G t) =
      (∑ s ∈ Finset.Ico a b, ∑ t ∈ Finset.Ico (s + 1) b, F s * G t) +
        (∑ t ∈ Finset.Ico a b, ∑ s ∈ Finset.Ico (t + 1) b, F s * G t) +
        (∑ t ∈ Finset.Ico a b, F t * G t) := by
  by_cases hab : a ≤ b
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hab
    induction k with
    | zero =>
      simp
    | succ m ih =>
      have hstep : ∀ (x : ℕ) (H : ℕ → R), x ≤ a + m →
          ∑ t ∈ Finset.Ico x (a + (m + 1)), H t =
            (∑ t ∈ Finset.Ico x (a + m), H t) + H (a + m) := by
        intro x H hx
        rw [show a + (m + 1) = (a + m) + 1 by omega, sum_Ico_succ_top_local hx]
      have hle : a ≤ a + m := Nat.le_add_right a m
      have ih' := ih hle
      rw [hstep a F hle, hstep a G hle, hstep a (fun t => F t * G t) hle,
        hstep a (fun s => ∑ t ∈ Finset.Ico (s + 1) (a + (m + 1)), F s * G t) hle,
        hstep a (fun t => ∑ s ∈ Finset.Ico (t + 1) (a + (m + 1)), F s * G t) hle]
      have htop_empty : Finset.Ico ((a + m) + 1) (a + (m + 1)) = ∅ :=
        Finset.Ico_eq_empty (by omega)
      rw [htop_empty, Finset.sum_empty, Finset.sum_empty]
      have hinner1 :
          (∑ s ∈ Finset.Ico a (a + m), ∑ t ∈ Finset.Ico (s + 1) (a + (m + 1)), F s * G t) =
          (∑ s ∈ Finset.Ico a (a + m), ∑ t ∈ Finset.Ico (s + 1) (a + m), F s * G t) +
            (∑ s ∈ Finset.Ico a (a + m), F s * G (a + m)) := by
        rw [← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun s hs => ?_
        exact hstep (s + 1) (fun t => F s * G t) (Finset.mem_Ico.mp hs).2
      have hinner2 :
          (∑ t ∈ Finset.Ico a (a + m), ∑ s ∈ Finset.Ico (t + 1) (a + (m + 1)), F s * G t) =
          (∑ t ∈ Finset.Ico a (a + m), ∑ s ∈ Finset.Ico (t + 1) (a + m), F s * G t) +
            (∑ t ∈ Finset.Ico a (a + m), F (a + m) * G t) := by
        rw [← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun t ht => ?_
        exact hstep (t + 1) (fun s => F s * G t) (Finset.mem_Ico.mp ht).2
      rw [hinner1, hinner2, ← Finset.sum_mul, ← Finset.mul_sum]
      calc ((∑ t ∈ Finset.Ico a (a + m), F t) + F (a + m)) *
              ((∑ t ∈ Finset.Ico a (a + m), G t) + G (a + m))
          = (∑ t ∈ Finset.Ico a (a + m), F t) * (∑ t ∈ Finset.Ico a (a + m), G t) +
              (∑ t ∈ Finset.Ico a (a + m), F t) * G (a + m) +
              F (a + m) * (∑ t ∈ Finset.Ico a (a + m), G t) + F (a + m) * G (a + m) := by ring
        _ = _ := by rw [ih']; ring
  · have hempty : Finset.Ico a b = ∅ := Finset.Ico_eq_empty (by omega)
    simp [hempty]

/-- Interchanging `∑ t ∈ s, h t * (xs.map (eval (t + 1))).sum` with `(xs.map (eval_cons)).sum`.

    TODO upstream: `Mathlib.RingTheory.Shuffles` — sum interchange for `chenIterSum`. -/
private theorem sum_Ico_chenIterSum_cons {R : Type*} [CommRing R]
    (a b : ℕ) (h : ℕ → R) (xs : List (List (ℕ → R))) :
    (∑ t ∈ Finset.Ico a b, h t * (xs.map (fun w => chenIterSum w (t + 1) b)).sum) =
      (xs.map (fun w => chenIterSum (h :: w) a b)).sum := by
  induction xs with
  | nil => simp
  | cons w rest ih =>
    simp only [List.map_cons, List.sum_cons, mul_add, Finset.sum_add_distrib, ih, chenIterSum]

/-- **Hoffman Discrete Quasi-Shuffle Identity (`[CommRing R]`, `0 [Field]`):**
For any two words `u, v : List (ℕ → R)` and any interval `[a, b)`,
`chenIterSum u a b * chenIterSum v a b = ∑_{w ∈ quasiShuffle u v} chenIterSum w a b`.

    TODO upstream: `Mathlib.RingTheory.Shuffles` — Hoffman quasi-shuffle algebra homomorphism of
    discrete iterated sums. -/
theorem chenIterSum_mul_eq_quasiShuffle {R : Type*} [CommRing R]
    (u v : List (ℕ → R)) (a b : ℕ) :
    chenIterSum u a b * chenIterSum v a b =
      ((quasiShuffle u v).map (fun w => chenIterSum w a b)).sum := by
  match u, v with
  | [], v =>
    simp [chenIterSum, quasiShuffle]
  | f :: fs, [] =>
    simp [chenIterSum, quasiShuffle]
  | f :: fs, g :: gs =>
    rw [quasiShuffle]
    simp only [chenIterSum, List.map_append, List.sum_append, List.map_map]
    rw [sum_Ico_mul_sum_Ico_trichotomy]
    have hlt1 :
        (∑ s ∈ Finset.Ico a b, ∑ t ∈ Finset.Ico (s + 1) b,
          (f s * chenIterSum fs (s + 1) b) * (g t * chenIterSum gs (t + 1) b)) =
        ((quasiShuffle fs (g :: gs)).map (fun w => chenIterSum (f :: w) a b)).sum := by
      rw [← sum_Ico_chenIterSum_cons a b f (quasiShuffle fs (g :: gs))]
      refine Finset.sum_congr rfl fun s _ => ?_
      rw [← chenIterSum_mul_eq_quasiShuffle fs (g :: gs) (s + 1) b]
      simp only [chenIterSum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun t _ => by ring
    have hlt2 :
        (∑ t ∈ Finset.Ico a b, ∑ s ∈ Finset.Ico (t + 1) b,
          (f s * chenIterSum fs (s + 1) b) * (g t * chenIterSum gs (t + 1) b)) =
        ((quasiShuffle (f :: fs) gs).map (fun w => chenIterSum (g :: w) a b)).sum := by
      rw [← sum_Ico_chenIterSum_cons a b g (quasiShuffle (f :: fs) gs)]
      refine Finset.sum_congr rfl fun t _ => ?_
      rw [← chenIterSum_mul_eq_quasiShuffle (f :: fs) gs (t + 1) b]
      simp only [chenIterSum, Finset.mul_sum, Finset.sum_mul]
      refine Finset.sum_congr rfl fun s _ => by ring
    have hdiag :
        (∑ t ∈ Finset.Ico a b,
          (f t * chenIterSum fs (t + 1) b) * (g t * chenIterSum gs (t + 1) b)) =
        ((quasiShuffle fs gs).map
          (fun w => chenIterSum ((fun t => f t * g t) :: w) a b)).sum := by
      rw [← sum_Ico_chenIterSum_cons a b (fun t => f t * g t) (quasiShuffle fs gs)]
      refine Finset.sum_congr rfl fun t _ => ?_
      rw [← chenIterSum_mul_eq_quasiShuffle fs gs (t + 1) b]
      ring
    rw [hlt1, hlt2, hdiag]
    change _ = ((quasiShuffle fs (g :: gs)).map (fun w => chenIterSum (f :: w) a b)).sum +
      (((quasiShuffle (f :: fs) gs).map (fun w => chenIterSum (g :: w) a b)).sum +
        ((quasiShuffle fs gs).map (fun w => chenIterSum ((fun t => f t * g t) :: w) a b)).sum)
    abel
termination_by u.length + v.length

/-- **Ree–Chen Shuffle Limit Theorem (`[CommRing R]`):**
Whenever the letters of `u` and `v` have pointwise orthogonal / separated step supports on `[a, b)`
(`∀ f ∈ u, ∀ g ∈ v, ∀ t ∈ Finset.Ico a b, f t * g t = 0`, capturing subdivided steps and
square-zero 1-forms), all diagonal collision terms in `quasiShuffle u v` vanish and
`chenIterSum u a b * chenIterSum v a b = ∑_{w ∈ reeShuffle u v} chenIterSum w a b`.

    TODO upstream: `Mathlib.RingTheory.Shuffles` — reduction of `quasiShuffle` to `reeShuffle`
    under vanishing diagonal collisions. -/
theorem chenIterSum_mul_eq_reeShuffle_of_orthog {R : Type*} [CommRing R]
    (u v : List (ℕ → R)) (a b : ℕ)
    (horth : ∀ f ∈ u, ∀ g ∈ v, ∀ t ∈ Finset.Ico a b, f t * g t = 0) :
    chenIterSum u a b * chenIterSum v a b =
      ((reeShuffle u v).map (fun w => chenIterSum w a b)).sum := by
  match u, v with
  | [], v =>
    simp [chenIterSum, reeShuffle]
  | f :: fs, [] =>
    simp [chenIterSum, reeShuffle]
  | f :: fs, g :: gs =>
    rw [reeShuffle]
    simp only [chenIterSum, List.map_append, List.sum_append, List.map_map]
    rw [sum_Ico_mul_sum_Ico_trichotomy]
    have hlt1 :
        (∑ s ∈ Finset.Ico a b, ∑ t ∈ Finset.Ico (s + 1) b,
          (f s * chenIterSum fs (s + 1) b) * (g t * chenIterSum gs (t + 1) b)) =
        ((reeShuffle fs (g :: gs)).map (fun w => chenIterSum (f :: w) a b)).sum := by
      rw [← sum_Ico_chenIterSum_cons a b f (reeShuffle fs (g :: gs))]
      refine Finset.sum_congr rfl fun s hs => ?_
      have horth1 : ∀ f' ∈ fs, ∀ g' ∈ g :: gs, ∀ t ∈ Finset.Ico (s + 1) b, f' t * g' t = 0 := by
        intro f' hf' g' hg' t ht
        have hts : t ∈ Finset.Ico a b :=
          Finset.mem_Ico.mpr ⟨le_trans (Finset.mem_Ico.mp hs).1
            (le_trans (Nat.le_succ s) (Finset.mem_Ico.mp ht).1), (Finset.mem_Ico.mp ht).2⟩
        exact horth f' (List.mem_cons_of_mem f hf') g' hg' t hts
      rw [← chenIterSum_mul_eq_reeShuffle_of_orthog fs (g :: gs) (s + 1) b horth1]
      simp only [chenIterSum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun t _ => by ring
    have hlt2 :
        (∑ t ∈ Finset.Ico a b, ∑ s ∈ Finset.Ico (t + 1) b,
          (f s * chenIterSum fs (s + 1) b) * (g t * chenIterSum gs (t + 1) b)) =
        ((reeShuffle (f :: fs) gs).map (fun w => chenIterSum (g :: w) a b)).sum := by
      rw [← sum_Ico_chenIterSum_cons a b g (reeShuffle (f :: fs) gs)]
      refine Finset.sum_congr rfl fun t ht => ?_
      have horth2 : ∀ f' ∈ f :: fs, ∀ g' ∈ gs, ∀ s ∈ Finset.Ico (t + 1) b, f' s * g' s = 0 := by
        intro f' hf' g' hg' s hs
        have hst : s ∈ Finset.Ico a b :=
          Finset.mem_Ico.mpr ⟨le_trans (Finset.mem_Ico.mp ht).1
            (le_trans (Nat.le_succ t) (Finset.mem_Ico.mp hs).1), (Finset.mem_Ico.mp hs).2⟩
        exact horth f' hf' g' (List.mem_cons_of_mem g hg') s hst
      rw [← chenIterSum_mul_eq_reeShuffle_of_orthog (f :: fs) gs (t + 1) b horth2]
      simp only [chenIterSum, Finset.mul_sum, Finset.sum_mul]
      refine Finset.sum_congr rfl fun s _ => by ring
    have hdiag :
        (∑ t ∈ Finset.Ico a b,
          (f t * chenIterSum fs (t + 1) b) * (g t * chenIterSum gs (t + 1) b)) = 0 := by
      refine Finset.sum_eq_zero fun t ht => ?_
      have hfg : f t * g t = 0 :=
        horth f (List.mem_cons_self ..) g (List.mem_cons_self ..) t ht
      calc (f t * chenIterSum fs (t + 1) b) * (g t * chenIterSum gs (t + 1) b)
          = (f t * g t) * (chenIterSum fs (t + 1) b * chenIterSum gs (t + 1) b) := by ring
        _ = 0 := by rw [hfg, zero_mul]
    rw [hlt1, hlt2, hdiag, add_zero]
    rfl
termination_by u.length + v.length

end ChenIteratedSums

/-! ## §3. Drinfeld–Kohno Semidirect Quasi-YBE & Cubic Associator Braid Conjugation (`[Ring A]`) -/

section DrinfeldAssociatorBraidConjugation

/-- Explicit 6-element symmetric group `S₃` on strands `{0, 1, 2}` (`rfl`-reducible multiplication
table, avoiding slow tactic unfolding during cubic non-commutative jet reductions).

    TODO upstream: `Mathlib.GroupTheory.SpecificGroups.Symmetric` — explicit 6-element `S₃` carrier. -/
inductive Sym3 : Type
  | e : Sym3
  | s01 : Sym3
  | s12 : Sym3
  | s02 : Sym3
  | c012 : Sym3
  | c021 : Sym3
  deriving DecidableEq, Repr

namespace Sym3

/-- Group multiplication on `Sym3` (`(p * q)(i) = p(q(i))`, where `c012 = s01 * s12` sends
`0 ↦ 1 ↦ 0`? Concretely on `(0,1,2)`: `s01 = (0 1)`, `s12 = (1 2)`, `s02 = (0 2)`,
`c012 = s01 * s12 = (0 1 2)` (`0↦0↦1`? `(0 1)(1 2)`: `0↦1`, `1↦2`, `2↦0`? Check: `(1 2)` maps
`0↦0, 1↦2, 2↦1`, then `(0 1)` maps `0↦1, 2↦2, 1↦0`, i.e., `0↦1↦2↦0`!), `c021 = s12 * s01`).

    TODO upstream: `Mathlib.GroupTheory.SpecificGroups.Symmetric` — multiplication on `Sym3`. -/
def mul : Sym3 → Sym3 → Sym3
  | .e, q => q
  | p, .e => p
  | .s01, .s01 => .e
  | .s01, .s12 => .c012
  | .s01, .s02 => .c021
  | .s01, .c012 => .s12
  | .s01, .c021 => .s02
  | .s12, .s01 => .c021
  | .s12, .s12 => .e
  | .s12, .s02 => .c012
  | .s12, .c012 => .s02
  | .s12, .c021 => .s01
  | .s02, .s01 => .c012
  | .s02, .s12 => .c021
  | .s02, .s02 => .e
  | .s02, .c012 => .s01
  | .s02, .c021 => .s12
  | .c012, .s01 => .s02
  | .c012, .s12 => .s01
  | .c012, .s02 => .s12
  | .c012, .c012 => .c021
  | .c012, .c021 => .e
  | .c021, .s01 => .s12
  | .c021, .s12 => .s02
  | .c021, .s02 => .s01
  | .c021, .c012 => .e
  | .c021, .c021 => .c012

/-- Inverse on `Sym3`.

    TODO upstream: `Mathlib.GroupTheory.SpecificGroups.Symmetric` — inverse on `Sym3`. -/
def inv : Sym3 → Sym3
  | .e => .e
  | .s01 => .s01
  | .s12 => .s12
  | .s02 => .s02
  | .c012 => .c021
  | .c021 => .c012

/-- `Group` instance on `Sym3`, verified exhaustively by `cases ... <;> rfl`.

    TODO upstream: `Mathlib.GroupTheory.SpecificGroups.Symmetric` — `Group` instance on `Sym3`. -/
instance instGroupSym3 : Group Sym3 where
  mul := mul
  one := .e
  inv := inv
  mul_assoc a b c := by cases a <;> cases b <;> cases c <;> rfl
  one_mul a := by cases a <;> rfl
  mul_one a := by cases a <;> rfl
  inv_mul_cancel a := by cases a <;> rfl

@[simp] theorem mul_def (p q : Sym3) : p * q = mul p q := rfl
@[simp] theorem inv_def (p : Sym3) : p⁻¹ = inv p := rfl

end Sym3

/-- Semidirect product `SemidirectSym3 M = M × Sym3` for a monoid `M` equipped with a monoid
action `act : Sym3 → (M →* M)`, with `(u, p) * (v, q) = (u * act p v, p * q)`.

    TODO upstream: `Mathlib.GroupTheory.SemidirectProduct` — monoid semidirect product over `Sym3`. -/
@[ext]
structure SemidirectSym3 (M : Type*) where
  /-- Pure-braid / algebra factor in `M`. -/
  val : M
  /-- Strand-permutation factor in `Sym3`. -/
  perm : Sym3
  deriving DecidableEq

/-- **Exact Monoid Semidirect Equivalence (`σ₁ σ₂ σ₁ = σ₂ σ₁ σ₂ ↔ Quasi-Yang–Baxter`):**
Let `M` be any monoid acted on by `Sym3` via monoid endomorphisms (`act_one`, `act_mul`), let
`R₁₂, R₂₃ ∈ M`, and let `Φ ∈ Mˣ` be an invertible associator. Define inside `SemidirectSym3 M`:
- `σ₁ = (R₁₂, s₀₁)`,
- `σ₂ = (↑Φ⁻¹, e) * (R₂₃, s₁₂) * (↑Φ, e) = (↑Φ⁻¹ * R₂₃ * act s₁₂ ↑Φ, s₁₂)`.

Then the Artin 3-strand braid relation `σ₁ * σ₂ * σ₁ = σ₂ * σ₁ * σ₂` holds **if and only if**
the quasi-Yang–Baxter equation holds in `M`:
`↑Φ * R₁₂ * act s₀₁ ↑Φ⁻¹ * act s₀₁ R₂₃ * act c₀₁₂ ↑Φ * act c₀₁₂ R₁₂ =
 R₂₃ * act s₁₂ ↑Φ * act s₁₂ R₁₂ * act c₀₂₁ ↑Φ⁻¹ * act c₀₂₁ R₂₃ * act s₀₂ ↑Φ`.

    TODO upstream: `Mathlib.Algebra.Category.MonCat.Basic` — equivalence of Drinfeld-conjugated
    braid relation and quasi-Yang–Baxter equation. -/
theorem braidRel_iff_quasiYBE {M : Type*} [Monoid M]
    (act : Sym3 → (M →* M))
    (act_one : ∀ x : M, act 1 x = x)
    (act_mul : ∀ (p q : Sym3) (x : M), act (p * q) x = act p (act q x))
    (R₁₂ R₂₃ : M) (Φ : Mˣ) :
    let mulSD : SemidirectSym3 M → SemidirectSym3 M → SemidirectSym3 M :=
      fun u v => ⟨u.val * act u.perm v.val, u.perm * v.perm⟩
    let σ₁ : SemidirectSym3 M := ⟨R₁₂, .s01⟩
    let σ₂ : SemidirectSym3 M := mulSD (mulSD ⟨↑Φ⁻¹, .e⟩ ⟨R₂₃, .s12⟩) ⟨↑Φ, .e⟩
    mulSD σ₁ (mulSD σ₂ σ₁) = mulSD σ₂ (mulSD σ₁ σ₂) ↔
      (Φ : M) * R₁₂ * act .s01 ↑Φ⁻¹ * act .s01 R₂₃ * act .c012 ↑Φ * act .c012 R₁₂ =
        R₂₃ * act .s12 ↑Φ * act .s12 R₁₂ * act .c021 ↑Φ⁻¹ * act .c021 R₂₃ * act .s02 ↑Φ := by
  intro mulSD σ₁ σ₂
  have hpermL : Sym3.s01 * ((Sym3.e * Sym3.s12 * Sym3.e) * Sym3.s01) = Sym3.s02 := rfl
  have hpermR : (Sym3.e * Sym3.s12 * Sym3.e) * (Sym3.s01 * (Sym3.e * Sym3.s12 * Sym3.e)) =
      Sym3.s02 := rfl
  have hσ₂_val : σ₂.val = ↑Φ⁻¹ * R₂₃ * act .s12 ↑Φ := by
    dsimp only [σ₂, mulSD]
    have he : Sym3.e = 1 := rfl
    rw [he, act_one, one_mul]
  have hσ₂_perm : σ₂.perm = .s12 := rfl
  have hlhs_val : (mulSD σ₁ (mulSD σ₂ σ₁)).val =
      R₁₂ * act .s01 ↑Φ⁻¹ * act .s01 R₂₃ * act .c012 ↑Φ * act .c012 R₁₂ := by
    dsimp only [mulSD, σ₁]
    rw [hσ₂_val, hσ₂_perm]
    simp only [map_mul, ← act_mul, Sym3.mul_def, Sym3.mul, mul_assoc]
  have hrhs_val : (mulSD σ₂ (mulSD σ₁ σ₂)).val =
      ↑Φ⁻¹ * (R₂₃ * act .s12 ↑Φ * act .s12 R₁₂ * act .c021 ↑Φ⁻¹ * act .c021 R₂₃ *
        act .s02 ↑Φ) := by
    dsimp only [mulSD, σ₁]
    rw [hσ₂_val, hσ₂_perm]
    simp only [map_mul, ← act_mul, Sym3.mul_def, Sym3.mul, mul_assoc]
  constructor
  · intro h
    have hv := congrArg SemidirectSym3.val h
    rw [hlhs_val, hrhs_val] at hv
    have hm := congrArg ((Φ : M) * ·) hv
    simp only [← mul_assoc] at hm ⊢
    rw [Units.mul_inv, one_mul] at hm
    exact hm
  · intro hqybe
    apply SemidirectSym3.ext
    · rw [hlhs_val, hrhs_val]
      have hm := congrArg ((↑Φ⁻¹ : M) * ·) hqybe
      simp only [← mul_assoc] at hm ⊢
      rw [Units.inv_mul, one_mul] at hm
      exact hm
    · exact hpermL.trans hpermR.symm

/-- `Sym3`-equivariant 3-strand Drinfeld–Kohno chord datum in any associative ring `A`:
three symmetric chord generators `t01, t02, t12 : A` satisfying the two infinitesimal 4T
commutation relations (`[t01, t02 + t12] = 0`, `[t12, t01 + t02] = 0`) and `Sym3`-equivariance
under `s01` and `s12`.

    TODO upstream: `Mathlib.Algebra.Lie.DrinfeldKohno` — 3-strand `S₃`-equivariant Drinfeld–Kohno
    chord specification. -/
structure ThreeStrandDKSpec (A : Type*) [Ring A] where
  /-- Chord generator between strands `0` and `1`. -/
  t01 : A
  /-- Chord generator between strands `0` and `2`. -/
  t02 : A
  /-- Chord generator between strands `1` and `2`. -/
  t12 : A
  /-- Ring action of `Sym3` on `A`. -/
  act : Sym3 → (A →+* A)
  /-- Identity permutation acts trivially. -/
  act_e : ∀ x : A, act .e x = x
  /-- `act` is a group homomorphism from `Sym3` to `A →+* A`. -/
  act_mul : ∀ (p q : Sym3) (x : A), act (p * q) x = act p (act q x)
  /-- `s01` fixes `t01`. -/
  act_s01_t01 : act .s01 t01 = t01
  /-- `s01` swaps `t12 ↦ t02`. -/
  act_s01_t12 : act .s01 t12 = t02
  /-- `s12` fixes `t12`. -/
  act_s12_t12 : act .s12 t12 = t12
  /-- `s12` swaps `t01 ↦ t02`. -/
  act_s12_t01 : act .s12 t01 = t02
  /-- Infinitesimal 4T relation `[t01, t02 + t12] = 0`. -/
  fourTerm_01 : Commute t01 (t02 + t12)
  /-- Infinitesimal 4T relation `[t12, t01 + t02] = 0`. -/
  fourTerm_12 : Commute t12 (t01 + t02)

namespace ThreeStrandDKSpec

variable {A : Type*} [Ring A] (D : ThreeStrandDKSpec A)

/-- Total 3-strand Casimir `casimir = t01 + t02 + t12`.

    TODO upstream: `Mathlib.Algebra.Lie.DrinfeldKohno` — 3-strand Drinfeld–Kohno Casimir. -/
def casimir : A :=
  D.t01 + D.t02 + D.t12

/-- `s01` sends `t02 ↦ t12` (since `s01 * s01 = e`).

    TODO upstream: `Mathlib.Algebra.Lie.DrinfeldKohno` — involution law of `act .s01`. -/
theorem act_s01_t02 : D.act .s01 D.t02 = D.t12 := by
  rw [← D.act_s01_t12, ← D.act_mul]
  exact D.act_e D.t12

/-- `s12` sends `t02 ↦ t01` (since `s12 * s12 = e`).

    TODO upstream: `Mathlib.Algebra.Lie.DrinfeldKohno` — involution law of `act .s12`. -/
theorem act_s12_t02 : D.act .s12 D.t02 = D.t01 := by
  rw [← D.act_s12_t01, ← D.act_mul]
  exact D.act_e D.t01

/-- `D.casimir` commutes with `t01`.

    TODO upstream: `Mathlib.Algebra.Lie.DrinfeldKohno` — Casimir centrality on `t01`. -/
theorem commute_t01_casimir : D.t01 * D.casimir = D.casimir * D.t01 := by
  have hc : Commute D.t01 (D.t01 + (D.t02 + D.t12)) :=
    (Commute.refl D.t01).add_right D.fourTerm_01
  have heq : D.casimir = D.t01 + (D.t02 + D.t12) := by unfold casimir; abel
  rw [heq]
  exact hc.eq

/-- `D.casimir` commutes with `t12`.

    TODO upstream: `Mathlib.Algebra.Lie.DrinfeldKohno` — Casimir centrality on `t12`. -/
theorem commute_t12_casimir : D.t12 * D.casimir = D.casimir * D.t12 := by
  have hc : Commute D.t12 ((D.t01 + D.t02) + D.t12) :=
    D.fourTerm_12.add_right (Commute.refl D.t12)
  have heq : D.casimir = (D.t01 + D.t02) + D.t12 := rfl
  rw [heq]
  exact hc.eq

/-- Induced componentwise action of `Sym3` on `EGFJet3 A`.

    TODO upstream: `Mathlib.Algebra.Lie.DrinfeldKohno` — `Sym3` action on `EGFJet3 A`. -/
def actJet3 (p : Sym3) (x : EGFJet3 A) : EGFJet3 A :=
  ⟨D.act p x.c0, D.act p x.c1, D.act p x.c2, D.act p x.c3⟩

/-- Semidirect product multiplication on `SemidirectSym3 (EGFJet3 A)`.

    TODO upstream: `Mathlib.Algebra.Lie.DrinfeldKohno` — semidirect multiplication on
    `EGFJet3 A × Sym3`. -/
def mulSD (u v : SemidirectSym3 (EGFJet3 A)) : SemidirectSym3 (EGFJet3 A) :=
  ⟨u.val * D.actJet3 u.perm v.val, u.perm * v.perm⟩

/-- Unconjugated first crossing generator `R₁₂ = (expEGF3 (3 * t01), s01)` (scaled by `3` so that
Drinfeld's rational associator `1 + (1/6) [(h/2) t₀₁, (h/2) t₁₂]` clears all denominators inside
`EGFJet3 A`!).

    TODO upstream: `Mathlib.Algebra.Lie.DrinfeldKohno` — division-free KZ crossing `R₁₂`. -/
def r12 : SemidirectSym3 (EGFJet3 A) :=
  ⟨expEGF3 (3 * D.t01), .s01⟩

/-- Unconjugated second crossing generator `R₂₃ = (expEGF3 (3 * t12), s12)`.

    TODO upstream: `Mathlib.Algebra.Lie.DrinfeldKohno` — division-free KZ crossing `R₂₃`. -/
def r23 : SemidirectSym3 (EGFJet3 A) :=
  ⟨expEGF3 (3 * D.t12), .s12⟩

/-- **Division-Free Rational Drinfeld Associator 3-Jet**
`drinfeldPhi = (⟨1, 0, 3 * [t01, t12], 0⟩, e)` in `SemidirectSym3 (EGFJet3 A)`:
since `c2` carries `ε²/2!`, `c2 = 3 * [t01, t12]` equals `(3/2) [t01, t12] ε² = (1/6) [3 t01, 3 t12] ε²`
(`= (1/24) h² [t₁₂, t₂₃]` under `3 t = (h/2) t_KZ`), with vanishing cubic correction `c3 = 0`.

    TODO upstream: `Mathlib.Algebra.Lie.DrinfeldKohno` — division-free cubic Drinfeld associator jet. -/
def drinfeldPhi : SemidirectSym3 (EGFJet3 A) :=
  ⟨⟨1, 0, 3 * lieComm D.t01 D.t12, 0⟩, .e⟩

/-- Inverse Drinfeld associator 3-jet `drinfeldPhiInv = (⟨1, 0, -(3 * [t01, t12]), 0⟩, e)`.

    TODO upstream: `Mathlib.Algebra.Lie.DrinfeldKohno` — inverse cubic Drinfeld associator jet. -/
def drinfeldPhiInv : SemidirectSym3 (EGFJet3 A) :=
  ⟨⟨1, 0, -(3 * lieComm D.t01 D.t12), 0⟩, .e⟩

/-- **Exact Two-Sided Invertibility of `drinfeldPhi` over ANY `[Ring A]` (`0 [Field]`):**
`mulSD drinfeldPhi drinfeldPhiInv = ⟨1, .e⟩` and `mulSD drinfeldPhiInv drinfeldPhi = ⟨1, .e⟩`.

    TODO upstream: `Mathlib.Algebra.Lie.DrinfeldKohno` — unit invertibility of `drinfeldPhi`. -/
theorem drinfeldPhi_mul_inv :
    D.mulSD D.drinfeldPhi D.drinfeldPhiInv = ⟨1, .e⟩ ∧
      D.mulSD D.drinfeldPhiInv D.drinfeldPhi = ⟨1, .e⟩ := by
  constructor <;>
  · apply SemidirectSym3.ext
    · ext
      · simp [mulSD, drinfeldPhi, drinfeldPhiInv, actJet3, D.act_e]
      · simp [mulSD, drinfeldPhi, drinfeldPhiInv, actJet3, D.act_e]
      · simp only [mulSD, drinfeldPhi, drinfeldPhiInv, actJet3, egf_mul_c2, egf_one_c2, D.act_e]
        noncomm_ring
      · simp only [mulSD, drinfeldPhi, drinfeldPhiInv, actJet3, egf_mul_c3, egf_one_c3, D.act_e]
        noncomm_ring
    · rfl

/-- First braid generator `σ₁ = R₁₂`.

    TODO upstream: `Mathlib.Algebra.Lie.DrinfeldKohno` — first KZ braid generator `σ₁`. -/
def sigma1 : SemidirectSym3 (EGFJet3 A) :=
  D.r12

/-- Associator-conjugated second braid generator `σ₂ = Φ⁻¹ * R₂₃ * Φ`.

    TODO upstream: `Mathlib.Algebra.Lie.DrinfeldKohno` — associator-conjugated KZ braid generator `σ₂`. -/
def sigma2 : SemidirectSym3 (EGFJet3 A) :=
  D.mulSD (D.mulSD D.drinfeldPhiInv D.r23) D.drinfeldPhi

/-- **Unconjugated Yang–Baxter Failure at Degree 2 (`unconjugated_braid_defect_deg2`):**
Without the Drinfeld associator (`Φ = 1`), the naive `R`-matrices `σ₁ = R₁₂` and `R₂₃` satisfy
`(R₁₂ * R₂₃ * R₁₂).val.c2 - (R₂₃ * R₁₂ * R₂₃).val.c2 = -18 * [t01, t12]`, failing the Artin braid
relation whenever `18 * [t01, t12] ≠ 0`!

    TODO upstream: `Mathlib.Algebra.Lie.DrinfeldKohno` — degree-2 braid anomaly of unconjugated
    KZ `R`-matrices. -/
theorem unconjugated_braid_defect_deg2 :
    (D.mulSD D.r12 (D.mulSD D.r23 D.r12)).val.c2 -
      (D.mulSD D.r23 (D.mulSD D.r12 D.r23)).val.c2 =
        -(18 * lieComm D.t01 D.t12) := by
  have ht02 : D.t02 = D.casimir - D.t01 - D.t12 := by unfold casimir; abel
  have hact_c012_t01 : D.act .c012 D.t01 = D.t12 := by
    have hc : Sym3.s01 * Sym3.s12 = Sym3.c012 := rfl
    rw [← hc, D.act_mul, D.act_s12_t01, D.act_s01_t02]
  have hact_c021_t12 : D.act .c021 D.t12 = D.t01 := by
    have hc : Sym3.s12 * Sym3.s01 = Sym3.c021 := rfl
    rw [← hc, D.act_mul, D.act_s01_t12, D.act_s12_t02]
  have h2 : ∀ x : A, (2 : A) * x = x + x := fun _ => by noncomm_ring
  have h3 : ∀ x : A, (3 : A) * x = x + x + x := fun _ => by noncomm_ring
  have h18 : ∀ x : A, (18 : A) * x = (3 : A) * ((3 : A) * ((2 : A) * x)) := fun _ => by noncomm_ring
  have hOA : D.t01 * D.casimir = D.casimir * D.t01 := D.commute_t01_casimir
  have hOB : D.t12 * D.casimir = D.casimir * D.t12 := D.commute_t12_casimir
  simp only [mulSD, r12, r23, actJet3, expEGF3, lieComm,
    egf_mul_c0, egf_mul_c1, egf_mul_c2, Sym3.mul_def, Sym3.mul,
    map_one, map_add, map_mul, map_ofNat, ← D.act_mul]
  simp only [D.act_s01_t12, D.act_s12_t01, hact_c012_t01, hact_c021_t12, ht02, h18, h2, h3]
  simp only [one_mul, mul_one, mul_add, add_mul, mul_sub, sub_mul, ← mul_assoc, hOA, hOB]
  abel

/-- Explicit cubic expansion of the Drinfeld-conjugated generator `D.sigma2 = Φ⁻¹ * R₂₃ * Φ`.

    TODO upstream: `Mathlib.Algebra.Lie.DrinfeldKohno` — cubic jet of `Φ⁻¹ R₂₃ Φ`. -/
theorem sigma2_eq :
    D.sigma2 =
      ⟨⟨1, 3 * D.t12,
        (3 * D.t12) * (3 * D.t12) - 6 * lieComm D.t01 D.t12,
        (3 * D.t12) * (3 * D.t12) * (3 * D.t12) -
          27 * (D.t12 * lieComm D.t01 D.t12 + lieComm D.t01 D.t12 * D.t12)⟩, .s12⟩ := by
  have hact_comm : D.act .s12 (lieComm D.t01 D.t12) = -lieComm D.t01 D.t12 := by
    have h4 : D.t12 * (D.t01 + D.t02) = (D.t01 + D.t02) * D.t12 := D.fourTerm_12.eq
    calc D.act .s12 (lieComm D.t01 D.t12)
        = D.t02 * D.t12 - D.t12 * D.t02 := by
          unfold lieComm
          simp only [map_sub, map_mul, D.act_s12_t01, D.act_s12_t12]
      _ = (D.t01 + D.t02) * D.t12 - D.t12 * (D.t01 + D.t02) - (D.t01 * D.t12 - D.t12 * D.t01) := by
          noncomm_ring
      _ = -lieComm D.t01 D.t12 := by
          rw [h4]
          unfold lieComm
          noncomm_ring
  apply SemidirectSym3.ext
  · refine EGFJet3.ext ?_ ?_ ?_ ?_
    · simp only [sigma2, mulSD, r23, drinfeldPhi, drinfeldPhiInv, actJet3, expEGF3,
        egf_mul_c0, D.act_e, map_one, one_mul]
    · simp only [sigma2, mulSD, r23, drinfeldPhi, drinfeldPhiInv, actJet3, expEGF3,
        egf_mul_c0, egf_mul_c1, D.act_e, map_zero, map_one, mul_zero, one_mul, mul_one,
        add_zero, zero_add]
    · simp only [sigma2, mulSD, r23, drinfeldPhi, drinfeldPhiInv, actJet3, expEGF3,
        egf_mul_c0, egf_mul_c1, egf_mul_c2, Sym3.mul_def, Sym3.mul, D.act_e,
        map_zero, map_one, map_mul, map_ofNat, hact_comm,
        zero_mul, mul_zero, one_mul, mul_one, add_zero]
      noncomm_ring
    · simp only [sigma2, mulSD, r23, drinfeldPhi, drinfeldPhiInv, actJet3, expEGF3,
        egf_mul_c0, egf_mul_c1, egf_mul_c2, egf_mul_c3, Sym3.mul_def, Sym3.mul, D.act_e,
        map_zero, map_one, map_mul, map_ofNat, hact_comm,
        zero_mul, mul_zero, one_mul, mul_one, add_zero, zero_add]
      noncomm_ring
  · rfl

/-- **Division-Free Cubic Drinfeld–Kohno Associator Braid Theorem (`[Ring A]`, `0 [Field]`):**
For **every** (possibly non-commutative) `[Ring A]` and **every** `D : ThreeStrandDKSpec A`,
conjugating `R₂₃` by `drinfeldPhi` (`σ₁ = R₁₂`, `σ₂ = Φ⁻¹ * R₂₃ * Φ`) satisfies the exact Artin
3-strand braid relation
`mulSD σ₁ (mulSD σ₂ σ₁) = mulSD σ₂ (mulSD σ₁ σ₂)`
**identically through cubic order (`c0, c1, c2, c3` in `EGFJet3 A` and `Sym3`)**!

    TODO upstream: `Mathlib.Algebra.Lie.DrinfeldKohno` — cubic Drinfeld–Kohno associator braid
    theorem over arbitrary `[Ring A]`. -/
theorem drinfeld_associator_braid_relation_deg3 :
    D.mulSD D.sigma1 (D.mulSD D.sigma2 D.sigma1) =
      D.mulSD D.sigma2 (D.mulSD D.sigma1 D.sigma2) := by
  rw [D.sigma2_eq]
  have ht02 : D.t02 = D.casimir - D.t01 - D.t12 := by unfold casimir; abel
  have hOA : D.t01 * D.casimir = D.casimir * D.t01 := D.commute_t01_casimir
  have hOB : D.t12 * D.casimir = D.casimir * D.t12 := D.commute_t12_casimir
  have hOA_r : ∀ z : A, D.t01 * (D.casimir * z) = D.casimir * (D.t01 * z) := fun z => by
    rw [← mul_assoc, hOA, mul_assoc]
  have hOB_r : ∀ z : A, D.t12 * (D.casimir * z) = D.casimir * (D.t12 * z) := fun z => by
    rw [← mul_assoc, hOB, mul_assoc]
  have hO2 : (2 : A) * D.casimir = D.casimir * 2 := by noncomm_ring
  have hO3 : (3 : A) * D.casimir = D.casimir * 3 := by noncomm_ring
  have hO6 : (6 : A) * D.casimir = D.casimir * 6 := by noncomm_ring
  have hO2_r : ∀ z : A, (2 : A) * (D.casimir * z) = D.casimir * (2 * z) := fun z => by
    rw [← mul_assoc, hO2, mul_assoc]
  have hO3_r : ∀ z : A, (3 : A) * (D.casimir * z) = D.casimir * (3 * z) := fun z => by
    rw [← mul_assoc, hO3, mul_assoc]
  have hO6_r : ∀ z : A, (6 : A) * (D.casimir * z) = D.casimir * (6 * z) := fun z => by
    rw [← mul_assoc, hO6, mul_assoc]
  apply SemidirectSym3.ext
  · refine EGFJet3.ext ?_ ?_ ?_ ?_
    · simp only [sigma1, mulSD, r12, actJet3, expEGF3, egf_mul_c0, map_one, one_mul]
    · simp only [sigma1, mulSD, r12, actJet3, expEGF3, egf_mul_c0, egf_mul_c1,
        map_one, map_add, map_mul, map_ofNat, one_mul, mul_one,
        D.act_s01_t02, D.act_s01_t12, D.act_s12_t01, D.act_s12_t02]
      rw [ht02]
      noncomm_ring
    · simp only [sigma1, mulSD, r12, actJet3, expEGF3, lieComm,
        egf_mul_c0, egf_mul_c1, egf_mul_c2,
        map_one, map_add, map_sub, map_mul, map_ofNat, one_mul, mul_one,
        D.act_s01_t01, D.act_s01_t02, D.act_s01_t12,
        D.act_s12_t01, D.act_s12_t02]
      rw [ht02]
      simp only [mul_add, mul_sub, sub_mul, mul_assoc, hO3, hOA, hOA_r, hOB_r]
      noncomm_ring
    · simp only [sigma1, mulSD, r12, actJet3, expEGF3, lieComm,
        egf_mul_c0, egf_mul_c1, egf_mul_c2, egf_mul_c3,
        map_one, map_add, map_sub, map_mul, map_ofNat, one_mul, mul_one,
        D.act_s01_t01, D.act_s01_t02, D.act_s01_t12,
        D.act_s12_t01, D.act_s12_t02]
      rw [ht02]
      simp only [mul_add, mul_sub, sub_mul, mul_assoc,
        hO2_r, hO3, hO3_r, hO6_r, hOA, hOB, hOA_r, hOB_r]
      noncomm_ring
  · rfl

end ThreeStrandDKSpec

/-! ### Concrete Non-Vacuous `GL₂(ℤ)` Standard `S₃` Realization in `Matrix (Fin 2) (Fin 2) R` -/

private theorem mat2_ext {R : Type*} {M N : Matrix (Fin 2) (Fin 2) R}
    (h00 : M 0 0 = N 0 0) (h01 : M 0 1 = N 0 1)
    (h10 : M 1 0 = N 1 0) (h11 : M 1 1 = N 1 1) : M = N := by
  ext ⟨i, hi⟩ ⟨j, hj⟩
  rcases i with _ | _ | i <;> rcases j with _ | _ | j
  · exact h00
  · exact h01
  · omega
  · exact h10
  · exact h11
  · omega
  all_goals omega

private theorem sum_fin2 {R : Type*} [AddCommMonoid R] (f : Fin 2 → R) :
    (∑ k : Fin 2, f k) = f 0 + f 1 := by
  have huniv : (Finset.univ : Finset (Fin 2)) = {0, 1} := by decide
  rw [huniv, Finset.sum_pair (by decide : (0 : Fin 2) ≠ 1)]

/-- Explicit `2 × 2` matrix constructor without vector-cons notation overhead.

    TODO upstream: `Mathlib.Data.Matrix.Basic` — direct `Fin 2 × Fin 2` constructor. -/
def mat2 {R : Type*} (a b c d : R) : Matrix (Fin 2) (Fin 2) R :=
  fun i j => if i = 0 then (if j = 0 then a else b) else (if j = 0 then c else d)

@[simp] private theorem mat2_00 {R : Type*} (a b c d : R) : mat2 a b c d 0 0 = a := rfl
@[simp] private theorem mat2_01 {R : Type*} (a b c d : R) : mat2 a b c d 0 1 = b := rfl
@[simp] private theorem mat2_10 {R : Type*} (a b c d : R) : mat2 a b c d 1 0 = c := rfl
@[simp] private theorem mat2_11 {R : Type*} (a b c d : R) : mat2 a b c d 1 1 = d := rfl

/-- Reflection matrix `s01Mat = mat2 (-1) 1 0 1` of `(0 1)` in the 2-dimensional standard
representation of `S₃` over `[CommRing R]`.

    TODO upstream: `Mathlib.RepresentationTheory.Basic` — integral `GL₂(ℤ)` `S₃` reflection `(0 1)`. -/
def sym3MatS01 (R : Type*) [CommRing R] : Matrix (Fin 2) (Fin 2) R :=
  mat2 (-1) 1 0 1

/-- Reflection matrix `s12Mat = mat2 1 0 1 (-1)` of `(1 2)` in the 2-dimensional standard
representation of `S₃` over `[CommRing R]`.

    TODO upstream: `Mathlib.RepresentationTheory.Basic` — integral `GL₂(ℤ)` `S₃` reflection `(1 2)`. -/
def sym3MatS12 (R : Type*) [CommRing R] : Matrix (Fin 2) (Fin 2) R :=
  mat2 1 0 1 (-1)

/-- Reflection matrix `s02Mat = mat2 0 (-1) (-1) 0` of `(0 2)` in the 2-dimensional standard
representation of `S₃` over `[CommRing R]`.

    TODO upstream: `Mathlib.RepresentationTheory.Basic` — integral `GL₂(ℤ)` `S₃` reflection `(0 2)`. -/
def sym3MatS02 (R : Type*) [CommRing R] : Matrix (Fin 2) (Fin 2) R :=
  mat2 0 (-1) (-1) 0

/-- Explicit `GL₂(R)` matrix representation `Sym3 → Matrix (Fin 2) (Fin 2) R`.

    TODO upstream: `Mathlib.RepresentationTheory.Basic` — 2D standard representation of `Sym3`. -/
def sym3StdMat (R : Type*) [CommRing R] : Sym3 → Matrix (Fin 2) (Fin 2) R
  | .e => 1
  | .s01 => sym3MatS01 R
  | .s12 => sym3MatS12 R
  | .s02 => sym3MatS02 R
  | .c012 => mat2 0 (-1) 1 (-1)
  | .c021 => mat2 (-1) 1 (-1) 0

/-- Multiplicativity `sym3StdMat R (p * q) = sym3StdMat R p * sym3StdMat R q` over any `[CommRing R]`.

    TODO upstream: `Mathlib.RepresentationTheory.Basic` — multiplicativity of `sym3StdMat`. -/
theorem sym3StdMat_mul (R : Type*) [CommRing R] (p q : Sym3) :
    sym3StdMat R (p * q) = sym3StdMat R p * sym3StdMat R q := by
  cases p <;> cases q <;>
  · refine mat2_ext ?_ ?_ ?_ ?_ <;>
      simp [sym3StdMat, sym3MatS01, sym3MatS12, sym3MatS02, Sym3.mul,
        Matrix.mul_apply, sum_fin2, Matrix.one_apply]

/-- Right-inverse identity `sym3StdMat R p * sym3StdMat R p⁻¹ = 1`.

    TODO upstream: `Mathlib.RepresentationTheory.Basic` — invertibility of `sym3StdMat`. -/
theorem sym3StdMat_mul_inv (R : Type*) [CommRing R] (p : Sym3) :
    sym3StdMat R p * sym3StdMat R p⁻¹ = 1 := by
  rw [← sym3StdMat_mul, mul_inv_cancel]
  rfl

/-- Conjugation ring automorphism of `Sym3` on `Matrix (Fin 2) (Fin 2) R`.

    TODO upstream: `Mathlib.RepresentationTheory.Basic` — adjoint `Sym3` action on `2 × 2` matrices. -/
def sym3MatConjHom (R : Type*) [CommRing R] (p : Sym3) :
    Matrix (Fin 2) (Fin 2) R →+* Matrix (Fin 2) (Fin 2) R where
  toFun M := sym3StdMat R p * M * sym3StdMat R p⁻¹
  map_one' := by rw [mul_one, sym3StdMat_mul_inv]
  map_mul' M N := by
    calc sym3StdMat R p * (M * N) * sym3StdMat R p⁻¹
        = sym3StdMat R p * M * (sym3StdMat R p⁻¹ * sym3StdMat R p) * N * sym3StdMat R p⁻¹ := by
          rw [← sym3StdMat_mul, inv_mul_cancel]
          change _ = sym3StdMat R p * M * 1 * N * sym3StdMat R p⁻¹
          simp only [mul_one, mul_assoc]
      _ = (sym3StdMat R p * M * sym3StdMat R p⁻¹) * (sym3StdMat R p * N * sym3StdMat R p⁻¹) := by
          simp only [mul_assoc]
  map_zero' := by simp
  map_add' M N := by noncomm_ring

@[simp] private theorem sym3MatConjHom_apply (R : Type*) [CommRing R] (p : Sym3)
    (M : Matrix (Fin 2) (Fin 2) R) :
    sym3MatConjHom R p M = sym3StdMat R p * M * sym3StdMat R p⁻¹ :=
  rfl

/-- **Concrete Non-Vacuous `ThreeStrandDKSpec` on `Matrix (Fin 2) (Fin 2) R` (`[CommRing R]`):**
realizes `(t01, t02, t12)` as the three `GL₂(ℤ)` reflections `(sym3MatS01 R, sym3MatS02 R, sym3MatS12 R)`,
whose sum vanishes (`t01 + t02 + t12 = 0`) and whose pairwise commutator `[t01, t12]` is non-zero!

    TODO upstream: `Mathlib.Algebra.Lie.DrinfeldKohno` — concrete `2 × 2` matrix realization of
    `ThreeStrandDKSpec`. -/
def matrixSym3DKSpec (R : Type*) [CommRing R] : ThreeStrandDKSpec (Matrix (Fin 2) (Fin 2) R) where
  t01 := sym3MatS01 R
  t02 := sym3MatS02 R
  t12 := sym3MatS12 R
  act := sym3MatConjHom R
  act_e M := by
    change (1 : Matrix (Fin 2) (Fin 2) R) * M * 1 = M
    rw [one_mul, mul_one]
  act_mul p q M := by
    change sym3StdMat R (p * q) * M * sym3StdMat R (p * q)⁻¹ =
      sym3StdMat R p * (sym3StdMat R q * M * sym3StdMat R q⁻¹) * sym3StdMat R p⁻¹
    rw [mul_inv_rev, sym3StdMat_mul, sym3StdMat_mul]
    simp only [mul_assoc]
  act_s01_t01 := by
    refine mat2_ext ?_ ?_ ?_ ?_ <;>
      simp [sym3StdMat, sym3MatS01, Sym3.inv, Matrix.mul_apply, sum_fin2]
  act_s01_t12 := by
    refine mat2_ext ?_ ?_ ?_ ?_ <;>
      simp [sym3StdMat, sym3MatS01, sym3MatS12, sym3MatS02, Sym3.inv,
        Matrix.mul_apply, sum_fin2]
  act_s12_t12 := by
    refine mat2_ext ?_ ?_ ?_ ?_ <;>
      simp [sym3StdMat, sym3MatS12, Sym3.inv, Matrix.mul_apply, sum_fin2]
  act_s12_t01 := by
    refine mat2_ext ?_ ?_ ?_ ?_ <;>
      simp [sym3StdMat, sym3MatS01, sym3MatS12, sym3MatS02, Sym3.inv,
        Matrix.mul_apply, sum_fin2]
  fourTerm_01 := by
    have hsum : sym3MatS02 R + sym3MatS12 R = -sym3MatS01 R := by
      refine mat2_ext ?_ ?_ ?_ ?_ <;> simp [sym3MatS01, sym3MatS02, sym3MatS12]
    rw [hsum]
    exact (Commute.refl (sym3MatS01 R)).neg_right
  fourTerm_12 := by
    have hsum : sym3MatS01 R + sym3MatS02 R = -sym3MatS12 R := by
      refine mat2_ext ?_ ?_ ?_ ?_ <;> simp [sym3MatS01, sym3MatS02, sym3MatS12]
    rw [hsum]
    exact (Commute.refl (sym3MatS12 R)).neg_right

/-- **Concrete Non-Vacuity over `ℤ` (`matrixSym3DK_unconjugated_ne_and_conjugated_eq`):**
On `matrixSym3DKSpec ℤ`:
1. the unconjugated `R`-matrices **strictly fail** the Artin braid relation (`R₁₂ R₂₃ R₁₂ ≠ R₂₃ R₁₂ R₂₃`,
   with `(0, 0)` degree-2 defect `-18 ≠ 0`);
2. the Drinfeld-associator-conjugated generators `σ₁, σ₂` **satisfy** `σ₁ σ₂ σ₁ = σ₂ σ₁ σ₂`
   through cubic order!

    TODO upstream: `Mathlib.Algebra.Lie.DrinfeldKohno` — non-triviality of Drinfeld associator
    conjugation over `ℤ`. -/
theorem matrixSym3DK_unconjugated_ne_and_conjugated_eq :
    let D := matrixSym3DKSpec ℤ
    D.mulSD D.r12 (D.mulSD D.r23 D.r12) ≠ D.mulSD D.r23 (D.mulSD D.r12 D.r23) ∧
      D.mulSD D.sigma1 (D.mulSD D.sigma2 D.sigma1) =
        D.mulSD D.sigma2 (D.mulSD D.sigma1 D.sigma2) := by
  dsimp only
  refine ⟨?_, (matrixSym3DKSpec ℤ).drinfeld_associator_braid_relation_deg3⟩
  intro heq
  have hc2 : ((matrixSym3DKSpec ℤ).mulSD (matrixSym3DKSpec ℤ).r12
      ((matrixSym3DKSpec ℤ).mulSD (matrixSym3DKSpec ℤ).r23 (matrixSym3DKSpec ℤ).r12)).val.c2 -
      ((matrixSym3DKSpec ℤ).mulSD (matrixSym3DKSpec ℤ).r23
        ((matrixSym3DKSpec ℤ).mulSD (matrixSym3DKSpec ℤ).r12 (matrixSym3DKSpec ℤ).r23)).val.c2 = 0 :=
    sub_eq_zero.mpr (congrArg (fun x => x.val.c2) heq)
  rw [(matrixSym3DKSpec ℤ).unconjugated_braid_defect_deg2] at hc2
  have h2 : ∀ X : Matrix (Fin 2) (Fin 2) ℤ, (2 : Matrix (Fin 2) (Fin 2) ℤ) * X = X + X :=
    fun _ => by noncomm_ring
  have h3 : ∀ X : Matrix (Fin 2) (Fin 2) ℤ, (3 : Matrix (Fin 2) (Fin 2) ℤ) * X = X + X + X :=
    fun _ => by noncomm_ring
  have h18 : ∀ X : Matrix (Fin 2) (Fin 2) ℤ,
      (18 : Matrix (Fin 2) (Fin 2) ℤ) * X =
        (3 : Matrix (Fin 2) (Fin 2) ℤ) * ((3 : Matrix (Fin 2) (Fin 2) ℤ) *
          ((2 : Matrix (Fin 2) (Fin 2) ℤ) * X)) :=
    fun _ => by noncomm_ring
  let M : Matrix (Fin 2) (Fin 2) ℤ := -(18 * lieComm (sym3MatS01 ℤ) (sym3MatS12 ℤ))
  have hM0 : M 0 0 = 0 := congr_fun (congr_fun hc2 0) 0
  have hMval : M 0 0 = (-18 : ℤ) := by
    dsimp only [M]
    rw [h18, h3, h3, h2]
    simp [lieComm, sym3MatS01, sym3MatS12, Matrix.mul_apply, sum_fin2]
  rw [hMval] at hM0
  exact absurd hM0 (by decide)

end DrinfeldAssociatorBraidConjugation

end MathlibExt.MagnusChenAndAssociatorConjugation
