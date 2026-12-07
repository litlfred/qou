import QOU.FluidDynamics.DiscreteQuantumPressure
import ToricConicOpt.ChainReaction
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.RingTheory.DividedPowers.Basic
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NoncommRing

/-!
# The field-sum quantum pressure on an electrical network

Owner question, 2026-12-07 (thread "Restate quantum pressure and explore the field-sum
version"): the quantum pressure at a point as the sum, over all particles in the aether, of
their attractive and repulsive fields; finite because the fields decay, so a given precision
needs only a causally connected region; with confinement levels as the cutoffs.

Setting. A finite vertex type `V`, conductances `κ : V → V → K`, a shunt `m2` from every
vertex to ground, and signed particle sources `J : V → K`. The **screened operator** is
`(−Δ + m²)φ`, with `lap` the Laplacian of `QOU.FluidDynamics.DiscreteQuantumPressure`. The
**field-sum pressure** is the solution `P` of `(−Δ + m²)P = J`; with `G = (−Δ + m²)⁻¹` it is
`P x = Σ_i G(x, x_i) J_i`, the sum over all particles of the field each makes at `x`.

Ring level (`[CommRing K]`, no inverse of a numeral, no order):
* `qp_fieldSum` — the Madelung pressure of the field sum: `Q_A(P) = J_A · P_A⁻¹ − m²`.
* `qp_fieldSum_of_source_eq_zero` — off the particles `Q_A(P) = −m²`, a constant (Bohm's
  balance `qp_eq_of_stationary` with potential `m²` and energy `0`).
* `rowSum_mul_shunt` — the total field of a unit charge at every site is `1/m²`:
  `m² · Σ_y G(x, y) = 1`, given uniqueness.
* `block_elimination_with_sources` — Kron/Gröbner elimination of an interior block that carries
  sources: the boundary sees the Schur complement and the effective charge
  `J_B − L_BU M J_U`, exactly. Charges may lie in any module (`act`), for instance a Hecke
  algebra over the conductance ring.
* `trace_effCharge` — any linear trace commutes with the reduction: the traced effective
  charge is the effective charge of the traced charges.
* `schur_pivot_field`, `schur_quadratic_increment` — adding one site `v` to a region: the new
  field at `v` satisfies `s · P'_v = −b·φ` and the quadratic form grows by `(b·φ)²/s`, stated
  division-free as `s · (J·X) = s · (J·φ) + (b·φ)²`, with `s` the Schur pivot.
* `det_addSite` — the determinant grows by the Schur pivot (`Matrix.det_fromBlocks₁₁`).
* `pow_apply_eq_zero_of_not_reach` — `(Bⁿ)(x, y) = 0` unless `y` is reached from `x` in exactly
  `n` steps (`ChainReaction.Reach`).
* `green_causal` — the exact, division-free causal truncation: if `(c − B) G = 1` and `y` is
  not reached from `x` in fewer than `N` steps, then `c^N · G(x, y) = (B^N G)(x, y)`.
* `heatKernel_mem_span` — divided powers: the entry `(x, y)` of the heat kernel
  `Σ_n γ_n(t) Bⁿ` lies in the ideal spanned by `γ_n(t)`, `n ≥ d`, when `y` is not reached
  from `x` in fewer than `d` steps; `heatKernel_mem_ideal` — it lies in `I` once `d ≥ 1`.

Ordered-ring level (`[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`, no division, no `ℝ`):
* `screened_nonneg` — minimum principle: `κ ≥ 0`, `m² > 0` and `(−Δ + m²)φ ≥ 0` give `φ ≥ 0`.
* `shunt_mul_abs_le` — `m² |φ| ≤ M` when `|(−Δ + m²)φ| ≤ M` (finiteness, bound A).
* `causal_decay` — if the sources vanish on the past cone of depth `k` at `A`, then
  `m² (D + m²)^k |φ_A| ≤ D^k M`, `D` a bound on the weighted degree (bound B).
* `causal_truncation` — two particle configurations that agree on the past cone of depth `k`
  give field-sum pressures within `D^k M / (m² (D + m²)^k)`, stated division-free.

What is NOT claimed: no identification of the network with physical space, no value of `m²`,
`D` or any source, and nothing about the paper's thermodynamic `Z_q` (a sum over knot
configurations). The Gaussian specialisation enters only through the algebraic Schur identities
of the bridge section; its logarithms belong to the archimedean layer and are not stated here.
-/

set_option linter.unusedSectionVars false

namespace QOU.FluidDynamics.FieldSumPressure

open Finset Matrix QOU.FluidDynamics.DiscreteQuantumPressure QOU.Optimization.ChainReaction

/-! ## §1 Ring level: the screened operator and the Madelung identity -/

section Ring

variable {K : Type*} [CommRing K] {V : Type*} [Fintype V]

/-- The screened operator `(−Δ + m²)φ`. -/
def screened (κ : V → V → K) (m2 : K) (φ : V → K) (A : V) : K := -lap κ φ A + m2 * φ A

theorem screened_add (κ : V → V → K) (m2 : K) (φ ψ : V → K) (A : V) :
    screened κ m2 (φ + ψ) A = screened κ m2 φ A + screened κ m2 ψ A := by
  simp only [screened, lap, Pi.add_apply]
  have : ∑ x, κ A x * (φ x + ψ x - (φ A + ψ A))
      = ∑ x, κ A x * (φ x - φ A) + ∑ x, κ A x * (ψ x - ψ A) := by
    rw [← sum_add_distrib]; exact sum_congr rfl fun _ _ => by ring
  rw [this]; ring

theorem screened_smul (κ : V → V → K) (m2 c : K) (φ : V → K) (A : V) :
    screened κ m2 (fun B => c * φ B) A = c * screened κ m2 φ A := by
  simp only [screened, lap, mul_add, mul_neg, mul_sum]
  rw [show ∑ x, κ A x * (c * φ x - c * φ A) = ∑ x, c * (κ A x * (φ x - φ A)) from
    sum_congr rfl fun _ _ => by ring]
  ring

theorem screened_sub (κ : V → V → K) (m2 : K) (φ ψ : V → K) (A : V) :
    screened κ m2 (φ - ψ) A = screened κ m2 φ A - screened κ m2 ψ A := by
  have h := screened_add κ m2 ψ (φ - ψ) A
  simp only [add_sub_cancel] at h
  linear_combination (-1 : K) * h

/-- A constant has no Laplacian: the screened operator multiplies it by `m²`. -/
theorem screened_const (κ : V → V → K) (m2 c : K) (A : V) :
    screened κ m2 (fun _ => c) A = m2 * c := by
  simp [screened, lap]

/-- **The Madelung pressure of the field sum.** If `(−Δ + m²)P = J` at `A` and `P_A` is a
unit, then `Q_A(P) = J_A · P_A⁻¹ − m²`. -/
theorem qp_fieldSum (κ : V → V → K) (m2 : K) (P J : V → K) (A : V) (hA : IsUnit (P A))
    (h : screened κ m2 P A = J A) :
    qp κ P A = J A * Ring.inverse (P A) - m2 := by
  have h1 : P A * Ring.inverse (P A) = 1 := Ring.mul_inverse_cancel _ hA
  unfold qp
  have h' : -lap κ P A = J A - m2 * P A := by unfold screened at h; linear_combination h
  rw [h']
  linear_combination (-m2) * h1

/-- **Off the particles the pressure is the constant `−m²`.** This is Bohm's balance
`qp_eq_of_stationary` with the uniform potential `m²` and energy `0`. -/
theorem qp_fieldSum_of_source_eq_zero (κ : V → V → K) (m2 : K) (P J : V → K) (A : V)
    (hA : IsUnit (P A)) (h : screened κ m2 P A = J A) (hJ : J A = 0) :
    qp κ P A = -m2 := by
  have := qp_eq_of_stationary κ P (fun _ => m2) 0 A hA (by
    unfold screened at h; rw [hJ] at h; linear_combination h)
  simpa using this

/-- With the shunt `m² = d − 2` (for `U_q(sl₂)`, `d = [2]_q`, see `two_sub_qtwo`), the
constant off the particles is `2 − d`, the bulk value of the fusion graph. -/
theorem qp_fieldSum_bulk (κ : V → V → K) (d : K) (P J : V → K) (A : V)
    (hA : IsUnit (P A)) (h : screened κ (d - 2) P A = J A) (hJ : J A = 0) :
    qp κ P A = 2 - d := by
  rw [qp_fieldSum_of_source_eq_zero κ (d - 2) P J A hA h hJ]; ring

/-- **Unit total field.** Let `G y` be the field of a unit charge at `y`
(`(−Δ + m²)(G y) = 1_y`) and let the screened operator have trivial kernel. Then the total
field at every site of unit charges everywhere is `1/m²`: `m² · Σ_y G(x, y) = 1`. -/
theorem rowSum_mul_shunt [DecidableEq V] (κ : V → V → K) (m2 : K) (G : V → V → K)
    (hG : ∀ y A, screened κ m2 (G y) A = if A = y then 1 else 0)
    (hinj : ∀ φ : V → K, (∀ A, screened κ m2 φ A = 0) → φ = 0) (x : V) :
    m2 * ∑ y, G y x = 1 := by
  set s : V → K := fun A => ∑ y, G y A with hs
  have hsum : ∀ (T : Finset V) A, screened κ m2 (fun B => ∑ y ∈ T, G y B) A
      = ∑ y ∈ T, screened κ m2 (G y) A := by
    intro T A
    induction T using Finset.induction_on with
    | empty => simp [screened_const]
    | insert a T ha ih =>
      simp only [sum_insert ha]
      rw [show (fun B => G a B + ∑ y ∈ T, G y B) = G a + (fun B => ∑ y ∈ T, G y B) from rfl,
        screened_add, ih]
  have hs1 : ∀ A, screened κ m2 s A = 1 := by
    intro A
    rw [hs, hsum, sum_congr rfl fun y _ => hG y A]
    simp
  have h0 := hinj (fun A => m2 * s A - 1) (fun A => by
    rw [show (fun A => m2 * s A - 1) = (fun B => m2 * s B) - (fun _ => (1 : K)) from rfl,
      screened_sub, screened_smul, hs1, screened_const]; ring)
  have := congr_fun h0 x
  simp only [Pi.zero_apply, sub_eq_zero] at this
  exact this

end Ring

/-! ## §2 Kron/Gröbner elimination with sources, and the trace -/

section Kron

variable {R : Type*} [CommRing R] {H : Type*} [AddCommGroup H] [Module R H]
variable {B U : Type*} [Fintype B] [DecidableEq B] [Fintype U] [DecidableEq U]

/-- A scalar matrix acting on charges in an `R`-module `H` (for instance a Hecke algebra). -/
def act {m n : Type*} [Fintype n] (A : Matrix m n R) (v : n → H) : m → H :=
  fun i => ∑ j, A i j • v j

theorem act_add {m n : Type*} [Fintype n] (A : Matrix m n R) (v w : n → H) :
    act A (v + w) = act A v + act A w := by
  funext i; simp [act, smul_add, sum_add_distrib]

theorem act_neg {m n : Type*} [Fintype n] (A : Matrix m n R) (v : n → H) :
    act A (-v) = -act A v := by
  funext i; simp [act, sum_neg_distrib]

theorem act_sub_left {m n : Type*} [Fintype n] (A A' : Matrix m n R) (v : n → H) :
    act (A - A') v = act A v - act A' v := by
  funext i; simp [act, sub_smul, sum_sub_distrib]

theorem act_mul {m n p : Type*} [Fintype n] [Fintype p] (A : Matrix m n R) (A' : Matrix n p R)
    (v : p → H) : act (A * A') v = act A (act A' v) := by
  funext i
  simp only [act, mul_apply, sum_smul, smul_sum, smul_smul]
  rw [sum_comm]

theorem act_sub {m n : Type*} [Fintype n] (A : Matrix m n R) (v w : n → H) :
    act A (v - w) = act A v - act A w := by
  funext i; simp [act, smul_sub, sum_sub_distrib]

theorem act_one (v : U → H) : act (1 : Matrix U U R) v = v := by
  funext i
  simp [act, one_apply]

/-- **Elimination of an interior block that carries sources.** If the interior equations
`L_UU φ_U + L_UB φ_B = J_U` hold and `M` is a left inverse of `L_UU`, the current into the
boundary is the Schur complement acting on `φ_B` plus the transported interior charge. -/
theorem block_elimination_with_sources (L_BB : Matrix B B R) (L_BU : Matrix B U R)
    (L_UB : Matrix U B R) (L_UU M : Matrix U U R) (hM : M * L_UU = 1)
    (phiB : B → H) (phiU : U → H) (JU : U → H)
    (hInt : act L_UU phiU + act L_UB phiB = JU) :
    act L_BB phiB + act L_BU phiU
      = act (L_BB - L_BU * M * L_UB) phiB + act (L_BU * M) JU := by
  have hmul : act M (act L_UU phiU + act L_UB phiB) = act M JU := by rw [hInt]
  rw [act_add, ← act_mul, hM, act_one, ← act_mul] at hmul
  have hphiU : phiU = act M JU - act (M * L_UB) phiB := eq_sub_of_add_eq hmul
  rw [hphiU, act_sub, ← act_mul, ← act_mul, act_sub_left, Matrix.mul_assoc]
  abel

/-- The effective boundary charge of a reduced unit: `J_B − L_BU M J_U`. -/
def effCharge (L_BU : Matrix B U R) (M : Matrix U U R) (JB : B → H) (JU : U → H) : B → H :=
  JB - act (L_BU * M) JU

/-- **Exactness of the cutoff.** If moreover the boundary current is `J_B`, the boundary field
solves the reduced (Schur-complement) system with the effective charge, whatever the interior. -/
theorem reduced_system (L_BB : Matrix B B R) (L_BU : Matrix B U R)
    (L_UB : Matrix U B R) (L_UU M : Matrix U U R) (hM : M * L_UU = 1)
    (phiB : B → H) (phiU : U → H) (JB : B → H) (JU : U → H)
    (hInt : act L_UU phiU + act L_UB phiB = JU) (hBd : act L_BB phiB + act L_BU phiU = JB) :
    act (L_BB - L_BU * M * L_UB) phiB = effCharge L_BU M JB JU := by
  rw [effCharge, ← hBd, block_elimination_with_sources L_BB L_BU L_UB L_UU M hM phiB phiU JU hInt]
  abel

/-- A linear trace commutes with a scalar matrix action. -/
theorem trace_act {m n : Type*} [Fintype n] (tr : H →ₗ[R] R) (A : Matrix m n R) (v : n → H)
    (i : m) : tr (act A v i) = (A *ᵥ (fun j => tr (v j))) i := by
  simp [act, mulVec, dotProduct, map_sum, map_smul, smul_eq_mul]

/-- **The trace commutes with the reduction.** The traced effective charge is the effective
charge of the traced charges. -/
theorem trace_effCharge (tr : H →ₗ[R] R) (L_BU : Matrix B U R) (M : Matrix U U R)
    (JB : B → H) (JU : U → H) (b : B) :
    tr (effCharge L_BU M JB JU b)
      = tr (JB b) - ((L_BU * M) *ᵥ (fun j => tr (JU j))) b := by
  rw [effCharge, Pi.sub_apply, map_sub, trace_act]

end Kron

/-! ## §3 Adding one site: the Schur pivot (algebraic part of the Gaussian bridge) -/

section Bridge

variable {R : Type*} [CommRing R] {U : Type*} [Fintype U] [DecidableEq U]

/-- **The new field at the added site.** Region block `A` (with left inverse `M`), coupling
`b` of the new site `v` to the region, diagonal `d`. Let `A φ = J` and `A w = b`, and let
`(X, x_v)` solve the enlarged system with no charge at `v`. With the Schur pivot
`s = d − b·w`, `s · x_v = −(b·φ)`. -/
theorem schur_pivot_field (A M : Matrix U U R) (hM : M * A = 1) (b J φ w X : U → R) (d xv : R)
    (hφ : A *ᵥ φ = J) (hw : A *ᵥ w = b)
    (h1 : A *ᵥ X + xv • b = J) (h2 : b ⬝ᵥ X + d * xv = 0) :
    (d - b ⬝ᵥ w) * xv = -(b ⬝ᵥ φ) ∧ X = φ - xv • w := by
  have hX : X = φ - xv • w := by
    have e : A *ᵥ X = A *ᵥ (φ - xv • w) := by
      rw [mulVec_sub, mulVec_smul, hφ, hw]; exact eq_sub_of_add_eq h1
    have := congrArg (M *ᵥ ·) e
    simpa [mulVec_mulVec, hM] using this
  refine ⟨?_, hX⟩
  rw [hX, dotProduct_sub, dotProduct_smul, smul_eq_mul] at h2
  linear_combination h2

/-- **The quadratic increment, division-free.** If moreover `A` is symmetric, then
`s · (J·X) = s · (J·φ) + (b·φ)²`: the quadratic form `JᵀGJ` grows by `(b·φ)²/s`. -/
theorem schur_quadratic_increment (A M : Matrix U U R) (hM : M * A = 1) (hA : Aᵀ = A)
    (b J φ w X : U → R) (d xv : R)
    (hφ : A *ᵥ φ = J) (hw : A *ᵥ w = b)
    (h1 : A *ᵥ X + xv • b = J) (h2 : b ⬝ᵥ X + d * xv = 0) :
    (d - b ⬝ᵥ w) * (J ⬝ᵥ X) = (d - b ⬝ᵥ w) * (J ⬝ᵥ φ) + (b ⬝ᵥ φ) ^ 2 := by
  obtain ⟨hs, hX⟩ := schur_pivot_field A M hM b J φ w X d xv hφ hw h1 h2
  have hJw : J ⬝ᵥ w = b ⬝ᵥ φ := by
    rw [← hφ, ← hw, dotProduct_comm (A *ᵥ w), dotProduct_mulVec, ← mulVec_transpose, hA,
      dotProduct_comm]
  rw [hX, dotProduct_sub, dotProduct_smul, smul_eq_mul, hJw]
  linear_combination (-(b ⬝ᵥ φ)) * hs

/-- **The determinant grows by the Schur pivot.** -/
theorem det_addSite (A : Matrix U U R) [Invertible A] (b : U → R) (d : R) :
    (Matrix.fromBlocks A (Matrix.of fun i (_ : Unit) => b i) (Matrix.of fun (_ : Unit) j => b j)
        (Matrix.of fun _ _ => d)).det
      = A.det * (d - b ⬝ᵥ (⅟A *ᵥ b)) := by
  rw [Matrix.det_fromBlocks₁₁, Matrix.det_unique (n := Unit)]
  congr 1
  simp only [Matrix.sub_apply, Matrix.mul_apply, Matrix.of_apply, dotProduct, mulVec,
    Matrix.invOf_eq_nonsing_inv, Finset.sum_mul, Finset.mul_sum]
  congr 1
  rw [Finset.sum_comm]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

end Bridge

/-! ## §4 The causal cone: locality of walks, exact truncation, divided powers -/

section Causal

variable {R : Type*} [CommRing R] {V : Type*} [Fintype V] [DecidableEq V]

/-- Adjacency of a matrix: a nonzero entry. -/
def adjOf (B : Matrix V V R) (x y : V) : Prop := B x y ≠ 0

/-- **Locality of walks.** `(Bⁿ)(x, y) = 0` unless `y` is reached from `x` in exactly `n`
steps of `B`. -/
theorem pow_apply_eq_zero_of_not_reach (B : Matrix V V R) (y : V) :
    ∀ (n : ℕ) (x : V), ¬ Reach (adjOf B) (· = y) n x → (B ^ n) x y = 0 := by
  intro n
  induction n with
  | zero =>
    intro x hx
    simp only [Reach] at hx
    simp [hx]
  | succ n ih =>
    intro x hx
    rw [pow_succ', mul_apply]
    refine sum_eq_zero fun j _ => ?_
    by_cases hj : B x j = 0
    · simp [hj]
    · rw [ih j (fun hr => hx ⟨j, hj, hr⟩), mul_zero]

/-- **Exact causal truncation, division-free.** If `(c − B) G = 1` and `y` is not reached
from `x` in fewer than `N` steps, then `c^N · G(x, y) = (B^N G)(x, y)`: the field at `x` of a
charge at `y` is exactly the `N`-step propagated field. -/
theorem green_causal (B G : Matrix V V R) (c : R) (hG : (Matrix.scalar V c - B) * G = 1)
    (N : ℕ) (x y : V) (hfar : ∀ n < N, ¬ Reach (adjOf B) (· = y) n x) :
    c ^ N * G x y = (B ^ N * G) x y := by
  have hcomm : Commute (Matrix.scalar V c) B := Matrix.scalar_commute c (fun _ => Commute.all _ _) B
  have hgeom := hcomm.geom_sum₂_mul N
  set S := ∑ i ∈ range N, Matrix.scalar V c ^ i * B ^ (N - 1 - i) with hS
  -- `S (c − B) G = (c^N − B^N) G`, and `(c − B) G = 1`.
  have key : S = (Matrix.scalar V c ^ N - B ^ N) * G := by
    rw [← hgeom, Matrix.mul_assoc, hG, Matrix.mul_one]
  have hSxy : S x y = 0 := by
    rw [hS, Matrix.sum_apply]
    refine sum_eq_zero fun i hi => ?_
    have hi' : N - 1 - i < N := by have := mem_range.1 hi; omega
    rw [← map_pow, Matrix.scalar_apply, Matrix.diagonal_mul,
      pow_apply_eq_zero_of_not_reach B y _ x (hfar _ hi'), mul_zero]
  have := congrFun (congrFun key x) y
  rw [hSxy, Matrix.sub_mul, Matrix.sub_apply, ← map_pow, Matrix.scalar_apply,
    Matrix.diagonal_mul] at this
  linear_combination (-1 : R) * this

variable {I : Ideal R} (hI : DividedPowers I)

/-- The heat kernel truncated at order `N`, in divided powers: `Σ_{n<N} γ_n(t) Bⁿ`. -/
def heatKernel (B : Matrix V V R) (t : R) (N : ℕ) : Matrix V V R :=
  ∑ n ∈ range N, hI.dpow n t • B ^ n

/-- **Causal cone in divided powers.** If `y` is not reached from `x` in fewer than `d`
steps, the entry `(x, y)` of the heat kernel lies in the ideal spanned by `γ_n(t)`, `n ≥ d`:
the influence of a source `d` causal steps away enters at divided-power level `d`. -/
theorem heatKernel_mem_span (B : Matrix V V R) (t : R) (N d : ℕ) (x y : V)
    (hfar : ∀ n < d, ¬ Reach (adjOf B) (· = y) n x) :
    heatKernel hI B t N x y ∈ Ideal.span {a | ∃ n, d ≤ n ∧ a = hI.dpow n t} := by
  rw [heatKernel, Matrix.sum_apply]
  refine Submodule.sum_mem _ fun n _ => ?_
  rw [Matrix.smul_apply, smul_eq_mul]
  by_cases hn : n < d
  · rw [pow_apply_eq_zero_of_not_reach B y n x (hfar n hn), mul_zero]; exact Ideal.zero_mem _
  · exact Ideal.mul_mem_right _ _ (Ideal.subset_span ⟨n, by omega, rfl⟩)

/-- Once the source is at least one causal step away and `t ∈ I`, the heat-kernel entry
lies in the divided-power ideal `I`. -/
theorem heatKernel_mem_ideal (B : Matrix V V R) (t : R) (ht : t ∈ I) (N d : ℕ) (hd : 1 ≤ d)
    (x y : V) (hfar : ∀ n < d, ¬ Reach (adjOf B) (· = y) n x) :
    heatKernel hI B t N x y ∈ I := by
  have h := heatKernel_mem_span hI B t N d x y hfar
  refine (Ideal.span_le.2 ?_) h
  rintro a ⟨n, hn, rfl⟩
  exact hI.dpow_mem (by omega) ht

end Causal

/-! ## §5 Ordered ring: finiteness and the causal truncation bound -/

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
variable {V : Type*} [Fintype V]

/-- The screened operator written with the degree: `Σ_B κ_AB (φ_A − φ_B) + m² φ_A`. -/
theorem screened_eq (κ : V → V → K) (m2 : K) (φ : V → K) (A : V) :
    screened κ m2 φ A = ∑ B, κ A B * (φ A - φ B) + m2 * φ A := by
  simp only [screened, lap, ← sum_neg_distrib]
  congr 1; exact sum_congr rfl fun _ _ => by ring

/-- **Minimum principle.** Nonnegative conductances, a positive shunt and a nonnegative
screened image force a nonnegative field. -/
theorem screened_nonneg (κ : V → V → K) (hκ : ∀ A B, 0 ≤ κ A B) (m2 : K) (hm : 0 < m2)
    (φ : V → K) (h : ∀ A, 0 ≤ screened κ m2 φ A) (A : V) : 0 ≤ φ A := by
  obtain ⟨x, -, hx⟩ := Finset.exists_min_image univ φ ⟨A, mem_univ A⟩
  have hsum : ∑ B, κ x B * (φ x - φ B) ≤ 0 :=
    sum_nonpos fun B _ => mul_nonpos_of_nonneg_of_nonpos (hκ x B)
      (sub_nonpos.2 (hx B (mem_univ B)))
  have h1 := h x
  rw [screened_eq] at h1
  have : 0 ≤ m2 * φ x := by linarith
  have hx0 : 0 ≤ φ x := nonneg_of_mul_nonneg_right (by linarith) hm
  exact hx0.trans (hx A (mem_univ A))

/-- **Finiteness (bound A).** If `|(−Δ + m²)φ| ≤ M` everywhere, then `m² |φ| ≤ M`. -/
theorem shunt_mul_abs_le (κ : V → V → K) (hκ : ∀ A B, 0 ≤ κ A B) (m2 : K) (hm : 0 < m2)
    (φ : V → K) (M : K) (hM : ∀ A, |screened κ m2 φ A| ≤ M) (A : V) :
    m2 * |φ A| ≤ M := by
  have up : ∀ s : K, s = 1 ∨ s = -1 → 0 ≤ M - m2 * (s * φ A) := by
    intro s hs
    have := screened_nonneg κ hκ m2 hm (fun B => M - m2 * (s * φ B)) (fun C => by
      rw [show (fun B => M - m2 * (s * φ B)) = (fun _ => M) - (fun B => m2 * (s * φ B)) from rfl,
        screened_sub, screened_const, screened_smul, screened_smul]
      have := hM C
      rcases hs with rfl | rfl
      · have := le_abs_self (screened κ m2 φ C); nlinarith
      · have := neg_abs_le (screened κ m2 φ C); nlinarith) A
    simpa using this
  have h1 := up 1 (Or.inl rfl)
  have h2 := up (-1) (Or.inr rfl)
  rcases abs_cases (φ A) with ⟨h, -⟩ | ⟨h, -⟩ <;> rw [h] <;> linarith

/-- **One causal step.** At a site with no source, weighted degree at most `D`, and a scaled
bound `c |φ_B| ≤ N` on every neighbour, the scaled field satisfies
`c (D + m²) |φ_A| ≤ D N`. -/
theorem step_bound (κ : V → V → K) (hκ : ∀ A B, 0 ≤ κ A B) (m2 : K) (hm : 0 < m2)
    (φ J : V → K) (hJ : ∀ A, screened κ m2 φ A = J A) (A : V) (hJA : J A = 0)
    (D : K) (hD : ∑ B, κ A B ≤ D) (c N : K) (hc : 0 ≤ c) (hN : 0 ≤ N)
    (hnb : ∀ B, κ A B ≠ 0 → c * |φ B| ≤ N) :
    c * (D + m2) * |φ A| ≤ D * N := by
  set deg := ∑ B, κ A B with hdeg
  have hdeg0 : 0 ≤ deg := sum_nonneg fun B _ => hκ A B
  -- `(deg + m²) φ_A = Σ κ_AB φ_B`
  have hbal : (deg + m2) * φ A = ∑ B, κ A B * φ B := by
    have := hJ A; rw [hJA, screened_eq] at this
    have e : ∑ B, κ A B * (φ A - φ B) = deg * φ A - ∑ B, κ A B * φ B := by
      rw [hdeg, sum_mul, ← sum_sub_distrib]; exact sum_congr rfl fun _ _ => by ring
    linarith
  have hterm : ∀ B, κ A B * (c * |φ B|) ≤ κ A B * N := by
    intro B
    by_cases hB : κ A B = 0
    · simp [hB]
    · exact mul_le_mul_of_nonneg_left (hnb B hB) (hκ A B)
  have habs : (deg + m2) * (c * |φ A|) ≤ deg * N := by
    have e1 : (deg + m2) * (c * |φ A|) = c * |∑ B, κ A B * φ B| := by
      rw [← hbal, abs_mul, abs_of_nonneg (by linarith : (0 : K) ≤ deg + m2)]; ring
    have e2 : c * |∑ B, κ A B * φ B| ≤ ∑ B, κ A B * (c * |φ B|) := by
      calc c * |∑ B, κ A B * φ B| ≤ c * ∑ B, |κ A B * φ B| :=
            mul_le_mul_of_nonneg_left (abs_sum_le_sum_abs _ _) hc
        _ = ∑ B, κ A B * (c * |φ B|) := by
            rw [mul_sum]; exact sum_congr rfl fun B _ => by
              rw [abs_mul, abs_of_nonneg (hκ A B)]; ring
    have e3 : ∑ B, κ A B * (c * |φ B|) ≤ deg * N := by
      rw [hdeg, sum_mul]; exact sum_le_sum fun B _ => hterm B
    linarith
  have hcφ : 0 ≤ c * |φ A| := mul_nonneg hc (abs_nonneg _)
  -- `c |φ_A| ≤ N`, since `deg/(deg + m²) ≤ 1`.
  have hle : c * |φ A| ≤ N := by
    by_contra hlt
    push_neg at hlt
    have : deg * N < (deg + m2) * (c * |φ A|) := by nlinarith
    linarith
  nlinarith

/-- `Reach` with a reflexive adjacency is monotone in the number of steps. -/
theorem reach_succ_of_reach {ι : Type*} (adj : ι → ι → Prop) (hrefl : ∀ i, adj i i)
    (D : ι → Prop) (t : ℕ) (i : ι) (h : Reach adj D t i) : Reach adj D (t + 1) i :=
  ⟨i, hrefl i, h⟩

theorem not_reach_zero_of_not_reach {ι : Type*} (adj : ι → ι → Prop) (hrefl : ∀ i, adj i i)
    (D : ι → Prop) : ∀ (t : ℕ) (i : ι), ¬ Reach adj D t i → ¬ D i := by
  intro t
  induction t with
  | zero => intro i h; exact h
  | succ t ih => intro i h; exact ih i (fun hr => h (reach_succ_of_reach adj hrefl D t i hr))

/-- The causal adjacency of the network: a conducting edge, or staying put. -/
def causalAdj (κ : V → V → K) (A B : V) : Prop := κ A B ≠ 0 ∨ A = B

/-- **Causal decay (bound B).** Let `(−Δ + m²)φ = J` with `|J| ≤ M`, weighted degrees at most
`D`, and suppose no source lies within `k` causal steps of `A`. Then
`m² (D + m²)^k |φ_A| ≤ D^k M`, that is `|φ_A| ≤ (M/m²) · (D/(D + m²))^k`. -/
theorem causal_decay (κ : V → V → K) (hκ : ∀ A B, 0 ≤ κ A B) (m2 : K) (hm : 0 < m2)
    (φ J : V → K) (hJ : ∀ A, screened κ m2 φ A = J A) (M : K) (hM : ∀ A, |J A| ≤ M)
    (D : K) (hD : ∀ A, ∑ B, κ A B ≤ D) (hD0 : 0 ≤ D) :
    ∀ (k : ℕ) (A : V), ¬ Reach (causalAdj κ) (fun B => J B ≠ 0) k A →
      m2 * (D + m2) ^ k * |φ A| ≤ D ^ k * M := by
  have hrefl : ∀ A, causalAdj κ A A := fun A => Or.inr rfl
  have hM0 : ∀ A, 0 ≤ M := fun A => (abs_nonneg _).trans (hM A)
  intro k
  induction k with
  | zero =>
    intro A _
    simpa using shunt_mul_abs_le κ hκ m2 hm φ M (fun C => by rw [hJ]; exact hM C) A
  | succ k ih =>
    intro A hA
    have hJA : J A = 0 := by
      have := not_reach_zero_of_not_reach (causalAdj κ) hrefl _ (k + 1) A hA
      simpa using this
    have hnb : ∀ B, κ A B ≠ 0 → m2 * (D + m2) ^ k * |φ B| ≤ D ^ k * M := fun B hB =>
      ih B (fun hr => hA ⟨B, Or.inl hB, hr⟩)
    have := step_bound κ hκ m2 hm φ J hJ A hJA D (hD A) (m2 * (D + m2) ^ k) (D ^ k * M)
      (by positivity) (mul_nonneg (pow_nonneg hD0 k) (hM0 A)) hnb
    calc m2 * (D + m2) ^ (k + 1) * |φ A| = m2 * (D + m2) ^ k * (D + m2) * |φ A| := by ring
      _ ≤ D * (D ^ k * M) := this
      _ = D ^ (k + 1) * M := by ring

/-- **Causal truncation.** Two particle configurations `J`, `J'` with `|J − J'| ≤ M` that agree
on the past cone of depth `k` at `A` give field-sum pressures with
`m² (D + m²)^k |P_A − P'_A| ≤ D^k M`. Taking `J'` to be `J` cut off outside the ball of
radius `k`, this is the precision of the truncated sum. -/
theorem causal_truncation (κ : V → V → K) (hκ : ∀ A B, 0 ≤ κ A B) (m2 : K) (hm : 0 < m2)
    (P P' J J' : V → K) (hP : ∀ A, screened κ m2 P A = J A)
    (hP' : ∀ A, screened κ m2 P' A = J' A) (M : K) (hM : ∀ A, |J A - J' A| ≤ M)
    (D : K) (hD : ∀ A, ∑ B, κ A B ≤ D) (hD0 : 0 ≤ D) (k : ℕ) (A : V)
    (hfar : ¬ Reach (causalAdj κ) (fun B => J B - J' B ≠ 0) k A) :
    m2 * (D + m2) ^ k * |P A - P' A| ≤ D ^ k * M :=
  causal_decay κ hκ m2 hm (P - P') (J - J')
    (fun C => by rw [screened_sub, hP, hP', Pi.sub_apply]) M hM D hD hD0 k A hfar

end Ordered

end QOU.FluidDynamics.FieldSumPressure
