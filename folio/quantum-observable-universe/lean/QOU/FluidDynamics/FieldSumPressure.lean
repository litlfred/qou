import QOU.FluidDynamics.DiscreteQuantumPressure
import ToricConicOpt.ChainReaction
import Mathlib.Algebra.Star.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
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
  sources, as an identity among the corner blocks `L_BB, L_BU, L_UB, L_UU` and charge columns in
  any ring `E` (for Hecke-valued charges, blocks over the Hecke algebra): the boundary sees the
  Schur complement and the effective charge `J_B − L_BU M J_U`, exactly.
* `trace_effCharge` — a trace that commutes with the scalar blocks commutes with the reduction:
  the traced effective charge is the effective charge of the traced charges.
* `schur_pivot_field`, `schur_quadratic_increment` — adding one site `v` to a region, in a ring
  with involution: the new field at `v` satisfies `s · x_v = −b*φ`, and `J*X = J*φ − (φ*b) x_v`;
  when the `1 × 1` corner commutes this is `s · (J*X) = s · (J*φ) + (b*φ)²`, division-free, with
  `s` the Schur pivot.
* `walk` — the `n`-step walk sum `(Bⁿ)(x, y) = Σ B(x, j₁) ⋯ B(j_{n−1}, y)` of a kernel `B`;
  `walk_eq_zero_of_not_reach` — it vanishes unless `y` is reached from `x` in exactly `n`
  steps (`ChainReaction.Reach`).
* `green_causal` — the exact, division-free causal truncation: if `(c − B) G = 1` and `y` is
  not reached from `x` in fewer than `N` steps, then `c^N · G(x, y) = Σ_j Bᴺ(x, j) G(j, y)`.
* `heatKernel_mem_span` — divided powers: the heat kernel `Σ_n γ_n(t) Bⁿ(x, y)` lies in the
  ideal spanned by `γ_n(t)`, `n ≥ d`, when `y` is not reached from `x` in fewer than `d` steps;
  `heatKernel_mem_ideal` — it lies in `I` once `d ≥ 1`.

Ring-first (2026-12-11): no `Matrix` and no module of charges; kernels are functions
`V → V → K`, block identities live in a ring.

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

open Finset QOU.FluidDynamics.DiscreteQuantumPressure QOU.Optimization.ChainReaction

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

variable {E : Type*} [Ring E]

/-- **Elimination of an interior block that carries sources.** If the interior equations
`L_UU φ_U + L_UB φ_B = J_U` hold and `M` is a left inverse of `L_UU`, the current into the
boundary is the Schur complement acting on `φ_B` plus the transported interior charge. -/
theorem block_elimination_with_sources (L_BB L_BU L_UB L_UU M phiB phiU JU : E)
    (hM : M * L_UU = 1) (hInt : L_UU * phiU + L_UB * phiB = JU) :
    L_BB * phiB + L_BU * phiU = (L_BB - L_BU * M * L_UB) * phiB + L_BU * M * JU := by
  have hphiU : phiU = M * JU - M * L_UB * phiB := by
    rw [← hInt, mul_add, ← mul_assoc, hM, one_mul, mul_assoc]; abel
  rw [hphiU]; noncomm_ring

/-- The effective boundary charge of a reduced unit: `J_B − L_BU M J_U`. -/
def effCharge (L_BU M JB JU : E) : E := JB - L_BU * M * JU

/-- **Exactness of the cutoff.** If moreover the boundary current is `J_B`, the boundary field
solves the reduced (Schur-complement) system with the effective charge, whatever the interior. -/
theorem reduced_system (L_BB L_BU L_UB L_UU M phiB phiU JB JU : E) (hM : M * L_UU = 1)
    (hInt : L_UU * phiU + L_UB * phiB = JU) (hBd : L_BB * phiB + L_BU * phiU = JB) :
    (L_BB - L_BU * M * L_UB) * phiB = effCharge L_BU M JB JU := by
  rw [effCharge, ← hBd, block_elimination_with_sources L_BB L_BU L_UB L_UU M phiB phiU JU hM hInt]
  abel

/-- **The trace commutes with the reduction.** If `tr` is additive and commutes with left
multiplication by the scalar block `L_BU M`, the traced effective charge is the effective
charge of the traced charges. -/
theorem trace_effCharge (tr : E →+ E) (L_BU M JB JU : E)
    (htr : tr (L_BU * M * JU) = L_BU * M * tr JU) :
    tr (effCharge L_BU M JB JU) = effCharge L_BU M (tr JB) (tr JU) := by
  rw [effCharge, effCharge, map_sub, htr]

end Kron

/-! ## §3 Adding one site: the Schur pivot (algebraic part of the Gaussian bridge) -/

section Bridge

variable {E : Type*} [Ring E] [StarRing E]

/-- **The new field at the added site.** Region block `A` (with left inverse `M`), coupling
column `b` of the new site `v` to the region, diagonal `d`. Let `A φ = J` and `A w = b`, and
let `(X, x_v)` solve the enlarged system with no charge at `v`. With the Schur pivot
`s = d − b* w`, `s · x_v = −(b* φ)` and `X = φ − w x_v`. -/
theorem schur_pivot_field (A M b J φ w X d xv : E) (hM : M * A = 1)
    (hφ : A * φ = J) (hw : A * w = b)
    (h1 : A * X + b * xv = J) (h2 : star b * X + d * xv = 0) :
    (d - star b * w) * xv = -(star b * φ) ∧ X = φ - w * xv := by
  have hX : X = φ - w * xv := by
    have e : A * (X - (φ - w * xv)) = 0 := by
      rw [mul_sub, mul_sub, hφ, ← mul_assoc, hw]
      rw [← h1]; abel
    have := congrArg (M * ·) e
    simp only [← mul_assoc, hM, one_mul, mul_zero] at this
    exact sub_eq_zero.mp this
  refine ⟨?_, hX⟩
  rw [hX] at h2
  have : star b * φ - star b * w * xv + d * xv = 0 := by
    rw [← h2]; noncomm_ring
  rw [sub_mul]
  exact eq_neg_of_add_eq_zero_left (by rw [← this]; abel)

/-- **The quadratic increment.** If moreover `A` is self-adjoint, then
`J* X = J* φ − (φ* b) x_v`. -/
theorem schur_quadratic_field (A M b J φ w X d xv : E) (hM : M * A = 1) (hA : star A = A)
    (hφ : A * φ = J) (hw : A * w = b)
    (h1 : A * X + b * xv = J) (h2 : star b * X + d * xv = 0) :
    star J * X = star J * φ - (star φ * b) * xv := by
  obtain ⟨-, hX⟩ := schur_pivot_field A M b J φ w X d xv hM hφ hw h1 h2
  have hJw : star J * w = star φ * b := by
    rw [← hφ, star_mul, hA, mul_assoc, hw]
  rw [hX, mul_sub, ← mul_assoc, hJw]

/-- **The quadratic increment, division-free.** When the `1 × 1` corner commutes (`s` commutes
with `φ* b`) and is self-adjoint (`φ* b = b* φ`), `s · (J* X) = s · (J* φ) + (b* φ)²`: the
quadratic form `JᵀGJ` grows by `(b·φ)²/s`. -/
theorem schur_quadratic_increment (A M b J φ w X d xv : E) (hM : M * A = 1) (hA : star A = A)
    (hφ : A * φ = J) (hw : A * w = b)
    (h1 : A * X + b * xv = J) (h2 : star b * X + d * xv = 0)
    (hc : (d - star b * w) * (star φ * b) = (star φ * b) * (d - star b * w))
    (hsym : star φ * b = star b * φ) :
    (d - star b * w) * (star J * X) = (d - star b * w) * (star J * φ) + (star b * φ) ^ 2 := by
  obtain ⟨hs, -⟩ := schur_pivot_field A M b J φ w X d xv hM hφ hw h1 h2
  have e : (d - star b * w) * (star φ * b * xv) = -(star b * φ) ^ 2 := by
    rw [← mul_assoc, hc, mul_assoc, hs, hsym, mul_neg, sq]
  rw [schur_quadratic_field A M b J φ w X d xv hM hA hφ hw h1 h2, mul_sub, e, sub_neg_eq_add]

end Bridge

/-! ## §4 The causal cone: locality of walks, exact truncation, divided powers -/

section Causal

variable {R : Type*} [CommRing R] {V : Type*} [Fintype V] [DecidableEq V]

/-- The `n`-step walk sum of a kernel `B : V → V → R`:
`walk B n x y = Σ_{j₁,…} B(x, j₁) ⋯ B(j_{n−1}, y)`, built by appending the last step. -/
def walk (B : V → V → R) : ℕ → V → V → R
  | 0, x, y => if x = y then 1 else 0
  | n + 1, x, y => ∑ j, walk B n x j * B j y

/-- Adjacency of a kernel: a nonzero entry. -/
def adjOf (B : V → V → R) (x y : V) : Prop := B x y ≠ 0

omit [Fintype V] [DecidableEq V] in
/-- `Reach` is monotone in the target set. -/
theorem reach_mono {ι : Type*} (adj : ι → ι → Prop) {D D' : ι → Prop} (h : ∀ i, D i → D' i) :
    ∀ (n : ℕ) (i : ι), Reach adj D n i → Reach adj D' n i := by
  intro n
  induction n with
  | zero => exact h
  | succ n ih => rintro i ⟨j, hj, hr⟩; exact ⟨j, hj, ih j hr⟩

omit [Fintype V] [DecidableEq V] in
/-- Reaching `D` in `n + 1` steps is reaching, in `n` steps, a vertex with an edge into `D`. -/
theorem reach_succ_iff {ι : Type*} (adj : ι → ι → Prop) (D : ι → Prop) :
    ∀ (n : ℕ) (i : ι), Reach adj D (n + 1) i ↔ Reach adj (fun j => ∃ z, adj j z ∧ D z) n i := by
  intro n
  induction n with
  | zero => intro i; exact Iff.rfl
  | succ n ih =>
    intro i
    constructor
    · rintro ⟨j, hj, hr⟩; exact ⟨j, hj, (ih j).1 hr⟩
    · rintro ⟨j, hj, hr⟩; exact ⟨j, hj, (ih j).2 hr⟩

/-- **Locality of walks.** `Bⁿ(x, y) = 0` unless `y` is reached from `x` in exactly `n`
steps of `B`. -/
theorem walk_eq_zero_of_not_reach (B : V → V → R) :
    ∀ (n : ℕ) (x y : V), ¬ Reach (adjOf B) (· = y) n x → walk B n x y = 0 := by
  intro n
  induction n with
  | zero =>
    intro x y hx
    simp only [Reach] at hx
    simp [walk, hx]
  | succ n ih =>
    intro x y hx
    rw [reach_succ_iff] at hx
    simp only [walk]
    refine sum_eq_zero fun j _ => ?_
    by_cases hj : B j y = 0
    · simp [hj]
    · rw [ih x j (fun hr => hx (reach_mono _ (fun i hi => ⟨y, hi ▸ hj, rfl⟩) n x hr)), zero_mul]

/-- **Exact causal truncation, division-free.** If `(c − B) G = 1` as kernels and `y` is not
reached from `x` in fewer than `N` steps, then `c^N · G(x, y) = Σ_j Bᴺ(x, j) G(j, y)`: the field
at `x` of a charge at `y` is exactly the `N`-step propagated field. -/
theorem green_causal (B G : V → V → R) (c : R)
    (hG : ∀ x y, c * G x y - ∑ j, B x j * G j y = if x = y then 1 else 0)
    (N : ℕ) (x y : V) (hfar : ∀ n < N, ¬ Reach (adjOf B) (· = y) n x) :
    c ^ N * G x y = ∑ j, walk B N x j * G j y := by
  have key : ∀ n, c ^ n * G x y =
      ∑ j, walk B n x j * G j y + ∑ i ∈ range n, c ^ (n - 1 - i) * walk B i x y := by
    intro n
    induction n with
    | zero => simp [walk]
    | succ n ih =>
      have hstep : ∀ j, c * G j y = ∑ k, B j k * G k y + (if j = y then 1 else 0) := by
        intro j; linear_combination hG j y
      have e1 : c * ∑ j, walk B n x j * G j y
          = ∑ k, walk B (n + 1) x k * G k y + walk B n x y := by
        calc c * ∑ j, walk B n x j * G j y = ∑ j, walk B n x j * (c * G j y) := by
              rw [mul_sum]; exact sum_congr rfl fun _ _ => by ring
          _ = ∑ j, walk B n x j * (∑ k, B j k * G k y + (if j = y then 1 else 0)) := by
              simp only [hstep]
          _ = ∑ k, (∑ j, walk B n x j * B j k) * G k y + walk B n x y := by
              simp only [mul_add, sum_add_distrib, mul_ite, mul_one, mul_zero, sum_ite_eq',
                mem_univ, if_true, mul_sum, sum_mul]
              rw [sum_comm]
              congr 1
              exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring
          _ = ∑ k, walk B (n + 1) x k * G k y + walk B n x y := rfl
      have e2 : c * ∑ i ∈ range n, c ^ (n - 1 - i) * walk B i x y + walk B n x y
          = ∑ i ∈ range (n + 1), c ^ (n + 1 - 1 - i) * walk B i x y := by
        rw [sum_range_succ, mul_sum, Nat.add_sub_cancel, Nat.sub_self, pow_zero, one_mul]
        congr 1
        refine sum_congr rfl fun i hi => ?_
        have : n - i = n - 1 - i + 1 := by have := mem_range.1 hi; omega
        rw [this, pow_succ]; ring
      rw [pow_succ', mul_assoc, ih, mul_add, e1, ← e2]; ring
  rw [key N, add_eq_left]
  refine sum_eq_zero fun i hi => ?_
  rw [walk_eq_zero_of_not_reach B i x y (hfar i (mem_range.1 hi)), mul_zero]

variable {I : Ideal R} (hI : DividedPowers I)

/-- The heat kernel truncated at order `N`, in divided powers: `Σ_{n<N} γ_n(t) Bⁿ(x, y)`. -/
def heatKernel (B : V → V → R) (t : R) (N : ℕ) (x y : V) : R :=
  ∑ n ∈ range N, hI.dpow n t * walk B n x y

/-- **Causal cone in divided powers.** If `y` is not reached from `x` in fewer than `d`
steps, the heat kernel at `(x, y)` lies in the ideal spanned by `γ_n(t)`, `n ≥ d`:
the influence of a source `d` causal steps away enters at divided-power level `d`. -/
theorem heatKernel_mem_span (B : V → V → R) (t : R) (N d : ℕ) (x y : V)
    (hfar : ∀ n < d, ¬ Reach (adjOf B) (· = y) n x) :
    heatKernel hI B t N x y ∈ Ideal.span {a | ∃ n, d ≤ n ∧ a = hI.dpow n t} := by
  rw [heatKernel]
  refine _root_.sum_mem fun n _ => ?_
  by_cases hn : n < d
  · rw [walk_eq_zero_of_not_reach B n x y (hfar n hn), mul_zero]; exact Ideal.zero_mem _
  · exact Ideal.mul_mem_right _ _ (Ideal.subset_span ⟨n, by omega, rfl⟩)

/-- Once the source is at least one causal step away and `t ∈ I`, the heat-kernel entry
lies in the divided-power ideal `I`. -/
theorem heatKernel_mem_ideal (B : V → V → R) (t : R) (ht : t ∈ I) (N d : ℕ) (hd : 1 ≤ d)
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

/-! ## §6 The page in one statement -/

/-- **The shunt of a quantum-dimension amplitude.** If `∑_B κ_AB δ_B = d δ_A` and `δ_A` is a unit,
then `δ` has no source at `A` exactly when `m² = d - deg A`. -/
theorem shunt_forced {K : Type*} [CommRing K] {V : Type*} [Fintype V] (κ : V → V → K) (m2 d : K)
    (δ : V → K) (A : V) (hδ : ∑ B, κ A B * δ B = d * δ A) (hA : IsUnit (δ A)) :
    screened κ m2 δ A = 0 ↔ m2 = d - ∑ B, κ A B := by
  have e : screened κ m2 δ A = (m2 - (d - ∑ B, κ A B)) * δ A := by
    simp only [screened, lap, mul_sub, sum_sub_distrib, hδ, ← sum_mul]; ring
  rw [e, hA.mul_left_eq_zero, sub_eq_zero]

/-- **Every item (a) to (f) of the page.** -/
theorem field_sum_every_item {V : Type*} [Fintype V] [DecidableEq V] :
    -- (a) the Madelung pressure of a field sum; the shunt of a quantum-dimension amplitude
    (∀ {K : Type*} [CommRing K] (κ : V → V → K) (m2 : K) (P J : V → K) (A : V), IsUnit (P A) →
      screened κ m2 P A = J A → qp κ P A = J A * Ring.inverse (P A) - m2 ∧
        (J A = 0 → qp κ P A = -m2 ∧ ∀ d, m2 = d - 2 → qp κ P A = 2 - d)) ∧
    (∀ {K : Type*} [CommRing K] (κ : V → V → K) (m2 d : K) (δ : V → K) (A : V),
      ∑ B, κ A B * δ B = d * δ A → IsUnit (δ A) →
        (screened κ m2 δ A = 0 ↔ m2 = d - ∑ B, κ A B)) ∧
    -- (b) the total field of unit charges; the minimum principle; the bound
    (∀ {K : Type*} [CommRing K] (κ : V → V → K) (m2 : K) (G : V → V → K),
      (∀ y A, screened κ m2 (G y) A = if A = y then 1 else 0) →
      (∀ φ : V → K, (∀ A, screened κ m2 φ A = 0) → φ = 0) →
      (∀ x, m2 * ∑ y, G y x = 1) ∧
      ∀ J P : V → K, (∀ A, screened κ m2 P A = J A) → ∀ x, P x = ∑ y, G y x * J y) ∧
    (∀ {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (κ : V → V → K),
      (∀ A B, 0 ≤ κ A B) → ∀ m2 : K, 0 < m2 →
      (∀ φ : V → K, (∀ A, 0 ≤ screened κ m2 φ A) → ∀ A, 0 ≤ φ A) ∧
      (∀ (P : V → K) (M : K), (∀ A, |screened κ m2 P A| ≤ M) → ∀ A, m2 * |P A| ≤ M) ∧
      -- (c) the truncation to a causal cone
      ∀ (P P' J J' : V → K), (∀ A, screened κ m2 P A = J A) → (∀ A, screened κ m2 P' A = J' A) →
        ∀ M : K, (∀ A, |J A - J' A| ≤ M) → ∀ D : K, (∀ A, ∑ B, κ A B ≤ D) → 0 ≤ D →
        ∀ (k : ℕ) (A : V), ¬ Reach (causalAdj κ) (fun B => J B - J' B ≠ 0) k A →
          m2 * (D + m2) ^ k * |P A - P' A| ≤ D ^ k * M) ∧
    -- (d) walks, the Green kernel and the heat kernel in divided powers
    (∀ {R : Type*} [CommRing R] (B : V → V → R),
      (∀ (n : ℕ) (x y : V), ¬ Reach (adjOf B) (· = y) n x → walk B n x y = 0) ∧
      (∀ (G : V → V → R) (c : R),
        (∀ x y, c * G x y - ∑ j, B x j * G j y = if x = y then 1 else 0) →
        ∀ (N : ℕ) (x y : V), (∀ n < N, ¬ Reach (adjOf B) (· = y) n x) →
          c ^ N * G x y = ∑ j, walk B N x j * G j y) ∧
      ∀ {I : Ideal R} (hI : DividedPowers I) (t : R) (N d : ℕ) (x y : V),
        (∀ n < d, ¬ Reach (adjOf B) (· = y) n x) →
        heatKernel hI B t N x y ∈ Ideal.span {a | ∃ n, d ≤ n ∧ a = hI.dpow n t} ∧
        (t ∈ I → 1 ≤ d → heatKernel hI B t N x y ∈ I)) ∧
    -- (e) elimination of an interior that carries sources, and the trace
    (∀ {E : Type*} [Ring E] (L_BB L_BU L_UB L_UU M phiB phiU JB JU : E), M * L_UU = 1 →
      (L_UU * phiU + L_UB * phiB = JU → L_BB * phiB + L_BU * phiU = JB →
        (L_BB - L_BU * M * L_UB) * phiB = JB - L_BU * M * JU) ∧
      ∀ tr : E →+ E, (∀ x, tr (L_BU * M * x) = L_BU * M * tr x) →
        tr (JB - L_BU * M * JU) = tr JB - L_BU * M * tr JU) ∧
    -- (f) one more vertex
    ∀ {E : Type*} [Ring E] [StarRing E] (A M b J φ w X d xv : E), M * A = 1 → star A = A →
      A * φ = J → A * w = b → A * X + b * xv = J → star b * X + d * xv = 0 →
      (d - star b * w) * xv = -(star b * φ) ∧
      star J * X = star J * φ - (star φ * b) * xv ∧
      ((d - star b * w) * (star φ * b) = (star φ * b) * (d - star b * w) →
        star φ * b = star b * φ →
        (d - star b * w) * (star J * X) = (d - star b * w) * (star J * φ) + (star b * φ) ^ 2) := by
  refine ⟨fun {K} _ κ m2 P J A hA h => ⟨qp_fieldSum κ m2 P J A hA h, fun hJ =>
      ⟨qp_fieldSum_of_source_eq_zero κ m2 P J A hA h hJ, fun d hd => ?_⟩⟩,
    fun {K} _ κ m2 d δ A hδ hA => shunt_forced κ m2 d δ A hδ hA,
    fun {K} _ κ m2 G hG hinj => ⟨rowSum_mul_shunt κ m2 G hG hinj, fun J P hP x => ?_⟩,
    fun {K} _ _ _ κ hκ m2 hm => ⟨screened_nonneg κ hκ m2 hm, shunt_mul_abs_le κ hκ m2 hm,
      fun P P' J J' hP hP' M hM D hD hD0 k A hf =>
        causal_truncation κ hκ m2 hm P P' J J' hP hP' M hM D hD hD0 k A hf⟩,
    fun {R} _ B => ⟨walk_eq_zero_of_not_reach B, fun G c hG N x y h => green_causal B G c hG N x y h,
      fun {I} hI t N d x y h => ⟨heatKernel_mem_span hI B t N d x y h, fun ht hd =>
        heatKernel_mem_ideal hI B t ht N d hd x y h⟩⟩,
    fun {E} _ L_BB L_BU L_UB L_UU M phiB phiU JB JU hM => ⟨fun h1 h2 =>
      reduced_system L_BB L_BU L_UB L_UU M phiB phiU JB JU hM h1 h2, fun tr htr =>
      trace_effCharge tr L_BU M JB JU (htr JU)⟩,
    fun {E} _ _ A M b J φ w X d xv hM hA hφ hw h1 h2 =>
      ⟨(schur_pivot_field A M b J φ w X d xv hM hφ hw h1 h2).1,
        schur_quadratic_field A M b J φ w X d xv hM hA hφ hw h1 h2, fun hc hs =>
        schur_quadratic_increment A M b J φ w X d xv hM hA hφ hw h1 h2 hc hs⟩⟩
  · subst hd; exact qp_fieldSum_bulk κ d P J A hA h hJ
  · have hs : ∀ (T : Finset V) (A : V), screened κ m2 (fun B => ∑ y ∈ T, G y B * J y) A =
        ∑ y ∈ T, screened κ m2 (G y) A * J y := by
      intro T A
      induction T using Finset.induction_on with
      | empty => simp [screened_const]
      | insert z T hz ih =>
        have e : (fun B => ∑ y ∈ insert z T, G y B * J y) =
            (fun B => J z * G z B) + fun B => ∑ y ∈ T, G y B * J y := by
          funext B; rw [sum_insert hz, Pi.add_apply, mul_comm]
        rw [e, screened_add, ih, screened_smul, sum_insert hz, mul_comm]
    have h0 := hinj (P - fun B => ∑ y, G y B * J y) fun A => by
      rw [screened_sub, hP, hs]; simp [hG]
    exact sub_eq_zero.mp (congrFun h0 x)

end QOU.FluidDynamics.FieldSumPressure
