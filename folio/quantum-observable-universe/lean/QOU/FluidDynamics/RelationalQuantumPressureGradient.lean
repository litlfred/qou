import QOU.FluidDynamics.DiscreteQuantumPressure
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith

/-!
# Relational quantum-pressure gradient and the reduced Burau chiral transfer matrix

Ref: [leitner2026] Ch. 7, `prop:discrete-quantum-pressure`
(`fluid-dynamics/discrete-quantum-pressure.md`) and
`prop:relational-quantum-pressure-gradient`
(`fluid-dynamics/relational-quantum-pressure-gradient.md`); [madelung1927]; [bohm1952].

This module develops the relational (edge-cochain) calculus of the discrete quantum pressure
`qp κ a A = -(lap κ a A) * Ring.inverse (a A)` over an arbitrary commutative ring `K`, keeping
distinct the first-order logarithmic amplitude-ratio (osmotic velocity) 1-cochain
`osmoticCochain Φ A B = Φ B - Φ A` (exponentiating to `weightRatio a A B = a B * Ring.inverse (a A)`)
and the second-order discrete quantum-pressure gradient (quantum force) 1-cochain
`qpGrad κ a A B = qp κ a B - qp κ a A`. It then connects the boundary and bulk quantum-pressure
formulas `1 - (t + ti)` and `2 - (t + ti) = -t (1 - ti)²` to the trace and characteristic
discriminant of the two-dimensional reduced Burau chiral transfer matrix `V(t, ti)` of `B₃`.

Here `t` (`t * ti = 1`) denotes the quadratic Burau skein parameter satisfying
`(B_i + t • I₂)(B_i - I₂) = 0` on the two-dimensional `(2, 1)` two-row irreducible summand of
`H₃` (projecting out the one-dimensional `[3]` and `[1³]` summands): under the symmetric Hecke
presentation `(T_i - q_{1/2})(T_i + q_{1/2}⁻¹) = 0` one has `t = q_{1/2}²`, whereas under the
asymmetric presentation `(T_i - q)(T_i + 1) = 0` one has `t = q`. No metric, volume, probability
density, or `ℝ` enters.

Main results (all sorry-free, zero custom axioms):

* **Multiplicative state-weight ratio 1-cocycle and osmotic velocity 1-cochain**
  (`weightRatio`, `osmoticCochain`):
  `weightRatio_self`, `weightRatio_inv`, `weightRatio_cocycle`, `weightRatio_smul`,
  `weightRatio_boxProd_left`, `weightRatio_boxProd_right`, `qp_eq_neg_sum_weightRatio`,
  `osmoticCochain_self`, `osmoticCochain_symm`, `osmoticCochain_cocycle`,
  `osmoticCochain_add_const`, `osmoticCochain_closed_walk_sum_zero`, and
  `weightRatio_eq_exp_osmoticCochain`.
* **Discrete quantum-pressure gradient 1-cochain** (`qpGrad κ a A B := qp κ a B - qp κ a A`):
  exact 1-coboundary identities (`qpGrad_self`, `qpGrad_symm`, `qpGrad_cocycle`), telescoping and
  zero circulation around closed walks (`qpGrad_walk_sum`, `qpGrad_closed_walk_sum_zero`),
  global amplitude scale invariance (`qpGrad_smul`), stationary Bohm force balance with global
  eigenvalue cancellation (`qpGrad_stationary_force_balance`), subsystem decoupling on Cartesian
  product graphs (`qpGrad_boxProd_left`, `qpGrad_boxProd_right`), symmetric-graph reciprocity and
  zero net monopole source (`sum_lap_mul_symm`, `sum_mul_qp_diff_eq_zero`,
  `sum_amp_mul_qp_eq_zero`), and invariance under one-vertex harmonic star–mesh elimination
  (`qpGrad_starMesh`).
* **Reduced Burau chiral transfer matrix `V(t, ti)` and discriminant dichotomy**:
  quadratic Burau skein relations (`burauS1_quadratic_skein`, `burauS2_quadratic_skein`),
  `burauS2_mul_inv`, `burau_braid_relation`, `chiralBurauStep_explicit`, `det_chiralBurauStep`,
  `chiralBurauStep_one_cubed`, `trace_chiralBurauStep_eq_boundary_qp`, `trace_shift_eq_bulk_qp`,
  `cayley_hamilton_chiralBurauStep`, `discriminant_chiralBurauStep`,
  `chiralBurauStep_neg_one_eq_arnoldCatMap`, `discriminant_chiralBurauStep_neg`, and over any
  strictly ordered commutative ring `[LinearOrder K] [IsStrictOrderedRing K]` the elliptic
  `q`-spiroid (`elliptic_spiroid_discriminant_neg` for `2 ≤ t + ti < 3`) versus hyperbolic Anosov
  saddle (`hyperbolic_cat_discriminant_pos` for `1 < t + ti`) dichotomy.
* `relational_quantum_pressure_gradient_and_burau_spiroid` — master bundle matching
  `prop:relational-quantum-pressure-gradient` parts (a)–(g) one-to-one.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.RelationalQuantumPressureGradient

open Finset QOU.FluidDynamics.DiscreteQuantumPressure

section WeightRatioAndOsmoticCochain

variable {K : Type*} [CommRing K]

/-- Multiplicative state-weight ratio `r_a(A, B) = a_B / a_A` on directed vertex pairs `(A, B)`. -/
noncomputable def weightRatio {V : Type*} (a : V → K) (A B : V) : K :=
  a B * Ring.inverse (a A)

/-- First-order logarithmic amplitude-ratio (osmotic velocity) 1-cochain `Φ_B - Φ_A`, distinct
from the second-order discrete quantum-pressure gradient `qpGrad κ a A B = Q_B(a) - Q_A(a)`. -/
def osmoticCochain {V : Type*} (Φ : V → K) (A B : V) : K :=
  Φ B - Φ A

/-- Reflexivity of the multiplicative state-weight ratio at a unit amplitude. -/
theorem weightRatio_self {V : Type*} (a : V → K) (A : V) (hA : IsUnit (a A)) :
    weightRatio a A A = 1 :=
  Ring.mul_inverse_cancel (a A) hA

/-- Inversion symmetry `r_a(A, B) * r_a(B, A) = 1` for unit amplitudes at `A` and `B`. -/
theorem weightRatio_inv {V : Type*} (a : V → K) (A B : V)
    (hA : IsUnit (a A)) (hB : IsUnit (a B)) :
    weightRatio a A B * weightRatio a B A = 1 := by
  unfold weightRatio
  have eA : a A * Ring.inverse (a A) = 1 := Ring.mul_inverse_cancel _ hA
  have eB : a B * Ring.inverse (a B) = 1 := Ring.mul_inverse_cancel _ hB
  linear_combination (a B * Ring.inverse (a B)) * eA + eB

/-- Multiplicative 1-cocycle identity `r_a(A, B) * r_a(B, C) = r_a(A, C)` whenever `a B` is a
unit. -/
theorem weightRatio_cocycle {V : Type*} (a : V → K) (A B C : V) (hB : IsUnit (a B)) :
    weightRatio a A B * weightRatio a B C = weightRatio a A C := by
  unfold weightRatio
  have eB : a B * Ring.inverse (a B) = 1 := Ring.mul_inverse_cancel _ hB
  linear_combination (a C * Ring.inverse (a A)) * eB

/-- Global scale invariance of the multiplicative state-weight ratio under a unit scalar `c`. -/
theorem weightRatio_smul {V : Type*} (a : V → K) (c : K) (hc : IsUnit c) (A B : V) :
    weightRatio (fun x => c * a x) A B = weightRatio a A B := by
  unfold weightRatio
  have ec : c * Ring.inverse c = 1 := Ring.mul_inverse_cancel _ hc
  rw [Ring.mul_inverse_rev]
  linear_combination (a B * Ring.inverse (a A)) * ec

/-- Left subsystem factorization on `V × W`: along an edge `(A, A') → (B, A')`, the product
amplitude `a ⊗ u` has weight ratio `r_a(A, B)` independent of `u`. -/
theorem weightRatio_boxProd_left {V W : Type*} (a : V → K) (u : W → K) (A B : V) (A' : W)
    (hA' : IsUnit (u A')) :
    weightRatio (fun p : V × W => a p.1 * u p.2) (A, A') (B, A') = weightRatio a A B := by
  unfold weightRatio
  have eA' : u A' * Ring.inverse (u A') = 1 := Ring.mul_inverse_cancel _ hA'
  rw [Ring.mul_inverse_rev]
  linear_combination (a B * Ring.inverse (a A)) * eA'

/-- Right subsystem factorization on `V × W`: along an edge `(A, A') → (A, B')`, the product
amplitude `a ⊗ u` has weight ratio `r_u(A', B')` independent of `a`. -/
theorem weightRatio_boxProd_right {V W : Type*} (a : V → K) (u : W → K) (A : V) (A' B' : W)
    (hA : IsUnit (a A)) :
    weightRatio (fun p : V × W => a p.1 * u p.2) (A, A') (A, B') = weightRatio u A' B' := by
  unfold weightRatio
  have eA : a A * Ring.inverse (a A) = 1 := Ring.mul_inverse_cancel _ hA
  rw [Ring.mul_inverse_rev]
  linear_combination (u B' * Ring.inverse (u A')) * eA

/-- The discrete quantum pressure at `A` is determined purely by the edge weights `κ A B` and the
multiplicative state-weight ratios `weightRatio a A B`. -/
theorem qp_eq_neg_sum_weightRatio {V : Type*} [Fintype V] (κ : V → V → K) (a : V → K) (A : V)
    (hA : IsUnit (a A)) :
    qp κ a A = -∑ B, κ A B * (weightRatio a A B - 1) :=
  qp_eq_ratio κ a A hA

/-- Vanishing of the osmotic velocity 1-cochain on a self-loop `(A, A)`. -/
theorem osmoticCochain_self {V : Type*} (Φ : V → K) (A : V) :
    osmoticCochain Φ A A = 0 :=
  sub_self _

/-- Skew-symmetry of the osmotic velocity 1-cochain under edge reversal. -/
theorem osmoticCochain_symm {V : Type*} (Φ : V → K) (A B : V) :
    osmoticCochain Φ B A = -osmoticCochain Φ A B := by
  unfold osmoticCochain
  ring

/-- Additive 1-cocycle identity for the osmotic velocity 1-cochain. -/
theorem osmoticCochain_cocycle {V : Type*} (Φ : V → K) (A B C : V) :
    osmoticCochain Φ A B + osmoticCochain Φ B C = osmoticCochain Φ A C := by
  unfold osmoticCochain
  ring

/-- Additive gauge invariance of the osmotic velocity 1-cochain under `Φ ↦ Φ + c`. -/
theorem osmoticCochain_add_const {V : Type*} (Φ : V → K) (c : K) (A B : V) :
    osmoticCochain (fun x => Φ x + c) A B = osmoticCochain Φ A B := by
  unfold osmoticCochain
  ring

/-- Zero circulation of the osmotic velocity 1-cochain around any closed walk `v m = v 0`. -/
theorem osmoticCochain_closed_walk_sum_zero {V : Type*} (Φ : V → K)
    (v : ℕ → V) (m : ℕ) (hclosed : v m = v 0) :
    ∑ k ∈ Finset.range m, osmoticCochain Φ (v k) (v (k + 1)) = 0 := by
  have hwalk : ∀ n : ℕ, ∑ k ∈ Finset.range n, osmoticCochain Φ (v k) (v (k + 1)) =
      Φ (v n) - Φ (v 0) := by
    intro n
    induction n with
    | zero => simp
    | succ k ih =>
      rw [Finset.sum_range_succ, ih]
      unfold osmoticCochain
      ring
  rw [hwalk m, hclosed, sub_self]

/-- Algebraic exponential-logarithm bridge: for any additive-to-multiplicative map `expMap : K → K`
(`expMap (x + y) = expMap x * expMap y`), the amplitude `a_A = expMap (Φ_A)` has multiplicative
state-weight ratio `weightRatio a A B = expMap (osmoticCochain Φ A B)`. -/
theorem weightRatio_eq_exp_osmoticCochain {V : Type*} (expMap : K → K)
    (hadd : ∀ x y : K, expMap (x + y) = expMap x * expMap y)
    (Φ : V → K) (A B : V) (hA : IsUnit (expMap (Φ A))) :
    weightRatio (fun x => expMap (Φ x)) A B = expMap (osmoticCochain Φ A B) := by
  unfold weightRatio osmoticCochain
  dsimp only
  have hsplit : Φ B = (Φ B - Φ A) + Φ A := by ring
  have hB : expMap (Φ B) = expMap (Φ B - Φ A) * expMap (Φ A) := by
    conv_lhs => rw [hsplit]
    exact hadd (Φ B - Φ A) (Φ A)
  have eA : expMap (Φ A) * Ring.inverse (expMap (Φ A)) = 1 := Ring.mul_inverse_cancel _ hA
  rw [hB]
  linear_combination expMap (Φ B - Φ A) * eA

end WeightRatioAndOsmoticCochain

section GradientCochain

variable {K : Type*} [CommRing K]

/-- Discrete quantum-pressure gradient 1-cochain `(∇_rel Q)_{AB} = Q_B(a) - Q_A(a)` along a directed
pair `(A, B)` (the quantum force 1-cochain, distinct from `osmoticCochain`). -/
noncomputable def qpGrad {V : Type*} [Fintype V] (κ : V → V → K) (a : V → K) (A B : V) : K :=
  qp κ a B - qp κ a A

/-- Vanishing of the discrete quantum-pressure gradient on a self-loop `(A, A)`. -/
theorem qpGrad_self {V : Type*} [Fintype V] (κ : V → V → K) (a : V → K) (A : V) :
    qpGrad κ a A A = 0 :=
  sub_self _

/-- Skew-symmetry of the discrete quantum-pressure gradient under edge reversal. -/
theorem qpGrad_symm {V : Type*} [Fintype V] (κ : V → V → K) (a : V → K) (A B : V) :
    qpGrad κ a B A = -qpGrad κ a A B := by
  unfold qpGrad
  ring

/-- Additive 1-cocycle (exact coboundary) identity for `qpGrad`. -/
theorem qpGrad_cocycle {V : Type*} [Fintype V] (κ : V → V → K) (a : V → K) (A B C : V) :
    qpGrad κ a A B + qpGrad κ a B C = qpGrad κ a A C := by
  unfold qpGrad
  ring

/-- Path independence: summing `qpGrad` along any walk `v 0, v 1, …, v m` telescopes to the
endpoint pressure difference `Q_{v_m}(a) - Q_{v_0}(a)`. -/
theorem qpGrad_walk_sum {V : Type*} [Fintype V] (κ : V → V → K) (a : V → K)
    (v : ℕ → V) (m : ℕ) :
    ∑ k ∈ Finset.range m, qpGrad κ a (v k) (v (k + 1)) = qp κ a (v m) - qp κ a (v 0) := by
  induction m with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, ih]
    unfold qpGrad
    ring

/-- Zero internal circulation (conservative discrete quantum force): around any closed walk with
`v m = v 0`, the discrete quantum-pressure gradient sums identically to `0`. -/
theorem qpGrad_closed_walk_sum_zero {V : Type*} [Fintype V] (κ : V → V → K) (a : V → K)
    (v : ℕ → V) (m : ℕ) (hclosed : v m = v 0) :
    ∑ k ∈ Finset.range m, qpGrad κ a (v k) (v (k + 1)) = 0 := by
  rw [qpGrad_walk_sum, hclosed, sub_self]

/-- Global amplitude scale invariance of `qpGrad` under a unit scalar `c` (`c • a`). -/
theorem qpGrad_smul {V : Type*} [Fintype V] (κ : V → V → K) (a : V → K) (c : K)
    (hc : IsUnit c) (A B : V) :
    qpGrad κ (c • a) A B = qpGrad κ a A B := by
  change qpGrad κ (fun x => c * a x) A B = qpGrad κ a A B
  unfold qpGrad
  rw [qp_smul κ a c hc B, qp_smul κ a c hc A]

/-- Stationary Bohm force balance along an edge: if `-Δa + U a = E a` holds at `A` and `B` with
unit amplitudes, then `-qpGrad κ a A B = U B - U A` and the global eigenvalue `E` cancels. -/
theorem qpGrad_stationary_force_balance {V : Type*} [Fintype V] (κ : V → V → K) (a U : V → K)
    (E : K) (A B : V) (hA : IsUnit (a A)) (hB : IsUnit (a B))
    (hstatA : -lap κ a A + U A * a A = E * a A)
    (hstatB : -lap κ a B + U B * a B = E * a B) :
    -qpGrad κ a A B = U B - U A := by
  unfold qpGrad
  rw [qp_eq_of_stationary κ a U E A hA hstatA, qp_eq_of_stationary κ a U E B hB hstatB]
  ring

/-- Left subsystem decoupling on the Cartesian product graph `G □ H`: for a product amplitude
`a ⊗ u`, subsystem `H` exerts zero quantum-pressure gradient along edges `(A, A') → (B, A')` of
`G`. -/
theorem qpGrad_boxProd_left {V W : Type*} [Fintype V] [Fintype W] [DecidableEq V] [DecidableEq W]
    (κ : V → V → K) (μ : W → W → K) (a : V → K) (u : W → K) (A B : V) (A' : W)
    (hA : IsUnit (a A)) (hB : IsUnit (a B)) (hA' : IsUnit (u A')) :
    qpGrad (boxProd κ μ) (fun p => a p.1 * u p.2) (A, A') (B, A') = qpGrad κ a A B := by
  unfold qpGrad
  rw [qp_boxProd κ μ a u B A' hB hA', qp_boxProd κ μ a u A A' hA hA']
  ring

/-- Right subsystem decoupling on the Cartesian product graph `G □ H`: for a product amplitude
`a ⊗ u`, subsystem `G` exerts zero quantum-pressure gradient along edges `(A, A') → (A, B')` of
`H`. -/
theorem qpGrad_boxProd_right {V W : Type*} [Fintype V] [Fintype W] [DecidableEq V] [DecidableEq W]
    (κ : V → V → K) (μ : W → W → K) (a : V → K) (u : W → K) (A : V) (A' B' : W)
    (hA : IsUnit (a A)) (hA' : IsUnit (u A')) (hB' : IsUnit (u B')) :
    qpGrad (boxProd κ μ) (fun p => a p.1 * u p.2) (A, A') (A, B') = qpGrad μ u A' B' := by
  unfold qpGrad
  rw [qp_boxProd κ μ a u A B' hA hB', qp_boxProd κ μ a u A A' hA hA']
  ring

/-- Self-adjointness (Green reciprocity) of the graph Laplacian on a symmetric weighted graph. -/
theorem sum_lap_mul_symm {V : Type*} [Fintype V] (κ : V → V → K)
    (hsym : ∀ A B, κ A B = κ B A) (a b : V → K) :
    ∑ A, b A * lap κ a A = ∑ A, a A * lap κ b A := by
  have hexp : ∀ (f g : V → K),
      ∑ A, f A * lap κ g A =
        ∑ A, ∑ B, κ A B * (f A * g B) - ∑ A, ∑ B, κ A B * (f A * g A) := by
    intro f g
    unfold lap
    simp_rw [Finset.mul_sum]
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun A _ => ?_
    rw [← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun B _ => by ring
  rw [hexp b a, hexp a b]
  have h1 : ∑ A, ∑ B, κ A B * (b A * a B) = ∑ A, ∑ B, κ A B * (a A * b B) := by
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun A _ => Finset.sum_congr rfl fun B _ => ?_
    rw [hsym B A]
    ring
  have h2 : ∑ A, ∑ B, κ A B * (b A * a A) = ∑ A, ∑ B, κ A B * (a A * b A) :=
    Finset.sum_congr rfl fun A _ => Finset.sum_congr rfl fun B _ => by ring
  rw [h1, h2]

/-- Discrete quantum-pressure reciprocity between two nowhere-vanishing amplitudes on a symmetric
graph: `∑ A, a_A b_A (Q_A(b) - Q_A(a)) = 0`. -/
theorem sum_mul_qp_diff_eq_zero {V : Type*} [Fintype V] (κ : V → V → K)
    (hsym : ∀ A B, κ A B = κ B A) (a b : V → K)
    (ha : ∀ A, IsUnit (a A)) (hb : ∀ A, IsUnit (b A)) :
    ∑ A, a A * b A * (qp κ b A - qp κ a A) = 0 := by
  have hterm : ∀ A, a A * b A * (qp κ b A - qp κ a A) = b A * lap κ a A - a A * lap κ b A := by
    intro A
    unfold qp
    have eA : a A * Ring.inverse (a A) = 1 := Ring.mul_inverse_cancel _ (ha A)
    have eB : b A * Ring.inverse (b A) = 1 := Ring.mul_inverse_cancel _ (hb A)
    linear_combination (-a A * lap κ b A) * eB + (b A * lap κ a A) * eA
  simp_rw [hterm]
  rw [Finset.sum_sub_distrib, sum_lap_mul_symm κ hsym a b, sub_self]

/-- Zero net monopole source on a symmetric graph: `∑ A, a_A Q_A(a) = 0`, contrasting with the
non-negative quadratic Dirichlet identity `2 ∑ A, a_A² Q_A(a) = ∑_{A,B} κ_{AB} (a_A - a_B)²`. -/
theorem sum_amp_mul_qp_eq_zero {V : Type*} [Fintype V] (κ : V → V → K)
    (hsym : ∀ A B, κ A B = κ B A) (a : V → K) (ha : ∀ A, IsUnit (a A)) :
    ∑ A, a A * qp κ a A = 0 := by
  have hterm : ∀ A, a A * qp κ a A = -((1 : K) * lap κ a A) := by
    intro A
    unfold qp
    have eA : a A * Ring.inverse (a A) = 1 := Ring.mul_inverse_cancel _ (ha A)
    linear_combination (-lap κ a A) * eA
  simp_rw [hterm]
  rw [Finset.sum_neg_distrib, sum_lap_mul_symm κ hsym a (fun _ => 1)]
  have hconst : ∀ A, lap κ (fun _ => (1 : K)) A = 0 := by
    intro A
    unfold lap
    simp
  simp [hconst]

/-- Discrete quantum pressure restricted to a vertex subset `s`. -/
noncomputable def qpOn {V : Type*} (s : Finset V) (κ : V → V → K) (a : V → K) (A : V) : K :=
  -(lapOn s κ a A) * Ring.inverse (a A)

/-- Discrete quantum-pressure gradient 1-cochain restricted to a vertex subset `s`. -/
noncomputable def qpGradOn {V : Type*} (s : Finset V) (κ : V → V → K) (a : V → K)
    (A B : V) : K :=
  qpOn s κ a B - qpOn s κ a A

/-- Star–mesh (one-vertex Kron) invariance of the discrete quantum-pressure gradient: eliminating
a harmonic vertex `v` (`lap κ a v = 0`) leaves `qpGrad` unchanged across all surviving vertex pairs. -/
theorem qpGrad_starMesh {V : Type*} [Fintype V] [DecidableEq V] (κ : V → V → K) (a : V → K)
    (v A B : V) (hvv : κ v v = 0) (hD : IsUnit (∑ C, κ v C)) (hharm : lap κ a v = 0) :
    qpGradOn (Finset.univ.erase v) (starMesh κ v) a A B = qpGrad κ a A B := by
  unfold qpGradOn qpOn qpGrad
  rw [qp_starMesh κ a v B hvv hD hharm, qp_starMesh κ a v A hvv hD hharm]

end GradientCochain

section BurauSpiroid

variable {K : Type*} [CommRing K]

/-- Reduced Burau matrix `B₁(t) = !![-t, 1; 0, 1]` of the first `B₃` generator `σ₁` on the
two-dimensional `(2, 1)` two-row irreducible summand of `H₃`, at quadratic Burau skein parameter
`t` (`(B_i + t • I₂)(B_i - I₂) = 0`). -/
def burauS1 (t : K) : Matrix (Fin 2) (Fin 2) K :=
  !![-t, 1; 0, 1]

/-- Reduced Burau matrix `B₂(t) = !![1, 0; t, -t]` of the second `B₃` generator `σ₂` on the
two-dimensional `(2, 1)` two-row irreducible summand of `H₃`, at quadratic Burau skein parameter
`t`. -/
def burauS2 (t : K) : Matrix (Fin 2) (Fin 2) K :=
  !![1, 0; t, -t]

/-- Reduced Burau matrix `B₂(t)⁻¹ = !![1, 0; 1, -ti]` of `σ₂⁻¹` at inverse parameter `ti`
(`t * ti = 1`). -/
def burauS2Inv (ti : K) : Matrix (Fin 2) (Fin 2) K :=
  !![1, 0; 1, -ti]

/-- Chiral reduced Burau transfer step `V(t, ti) = B₁(t) B₂(t)⁻¹` corresponding to the braid word
`σ₁ σ₂⁻¹` in `B₃` acting on the `(2, 1)` irreducible summand. -/
def chiralBurauStep (t ti : K) : Matrix (Fin 2) (Fin 2) K :=
  burauS1 t * burauS2Inv ti

/-- Quadratic Burau skein relation `(B₁(t) + t • I₂)(B₁(t) - I₂) = 0`: under symmetric Hecke
`(T_i - q_{1/2})(T_i + q_{1/2}⁻¹) = 0` one has `t = q_{1/2}²`, whereas under asymmetric Hecke
`(T_i - q)(T_i + 1) = 0` one has `t = q`. -/
theorem burauS1_quadratic_skein (t : K) :
    (burauS1 t + t • (1 : Matrix (Fin 2) (Fin 2) K)) *
        (burauS1 t - (1 : Matrix (Fin 2) (Fin 2) K)) = 0 := by
  unfold burauS1
  rw [Matrix.one_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

/-- Quadratic Burau skein relation `(B₂(t) + t • I₂)(B₂(t) - I₂) = 0`. -/
theorem burauS2_quadratic_skein (t : K) :
    (burauS2 t + t • (1 : Matrix (Fin 2) (Fin 2) K)) *
        (burauS2 t - (1 : Matrix (Fin 2) (Fin 2) K)) = 0 := by
  unfold burauS2
  rw [Matrix.one_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

/-- `burauS2Inv ti` is the right inverse of `burauS2 t` whenever `t * ti = 1`. -/
theorem burauS2_mul_inv (t ti : K) (ht : t * ti = 1) :
    burauS2 t * burauS2Inv ti = 1 := by
  unfold burauS2 burauS2Inv
  rw [Matrix.mul_fin_two, Matrix.one_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp
  linear_combination ht

/-- Artin braid relation `B₁ B₂ B₁ = B₂ B₁ B₂` for the reduced Burau generators of `B₃`. -/
theorem burau_braid_relation (t : K) :
    burauS1 t * burauS2 t * burauS1 t = burauS2 t * burauS1 t * burauS2 t := by
  unfold burauS1 burauS2
  simp only [Matrix.mul_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp

/-- Explicit `2 × 2` matrix entries of the chiral Burau transfer step `V(t, ti)`. -/
theorem chiralBurauStep_explicit (t ti : K) :
    chiralBurauStep t ti = !![1 - t, -ti; 1, -ti] := by
  unfold chiralBurauStep burauS1 burauS2Inv
  rw [Matrix.mul_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp
  ring

/-- Exact unimodularity (`SL₂(K)`) of the chiral Burau transfer step: `det V(t, ti) = 1` whenever
`t * ti = 1`. -/
theorem det_chiralBurauStep (t ti : K) (ht : t * ti = 1) :
    Matrix.det (chiralBurauStep t ti) = 1 := by
  rw [chiralBurauStep_explicit, Matrix.det_fin_two_of]
  linear_combination ht

/-- At the classical point `t = ti = 1`, the chiral Burau step has exact period `3`:
`V(1, 1)³ = I₂`. -/
theorem chiralBurauStep_one_cubed :
    chiralBurauStep (1 : K) 1 ^ 3 = 1 := by
  rw [pow_succ, pow_two, chiralBurauStep_explicit]
  simp only [Matrix.mul_fin_two, Matrix.one_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp

/-- The trace of the chiral Burau transfer step equals `1 - (t + ti)`, coinciding at `t = q` with
the `Rep U_q(sl₂)` boundary quantum pressure `Q₀ = 1 - [2]_q`. -/
theorem trace_chiralBurauStep_eq_boundary_qp (t ti : K) :
    Matrix.trace (chiralBurauStep t ti) = 1 - (t + ti) := by
  rw [chiralBurauStep_explicit, Matrix.trace_fin_two_of]
  ring

/-- The trace shift `tr V(t, ti) - tr V(1, 1)` from the period-3 classical cycle equals
`2 - (t + ti) = -t * (1 - ti)²`, coinciding at `t = q` with the bulk quantum pressure
`Q_bulk = -q ℏ_q²` of `Rep U_q(sl₂)`. -/
theorem trace_shift_eq_bulk_qp (t ti : K) (ht : t * ti = 1) :
    Matrix.trace (chiralBurauStep t ti) - Matrix.trace (chiralBurauStep (1 : K) 1) =
        2 - (t + ti) ∧
      2 - (t + ti) = -t * (1 - ti) ^ 2 := by
  refine ⟨?_, ?_⟩
  · rw [trace_chiralBurauStep_eq_boundary_qp, trace_chiralBurauStep_eq_boundary_qp]
    ring
  · linear_combination (ti - 2) * ht

/-- Cayley–Hamilton identity `V² - tr(V) • V + I₂ = 0` for `V = chiralBurauStep t ti` in `SL₂(K)`. -/
theorem cayley_hamilton_chiralBurauStep (t ti : K) (ht : t * ti = 1) :
    chiralBurauStep t ti ^ 2 -
        Matrix.trace (chiralBurauStep t ti) • chiralBurauStep t ti + 1 = 0 := by
  rw [pow_two, trace_chiralBurauStep_eq_boundary_qp, chiralBurauStep_explicit]
  rw [Matrix.mul_fin_two, Matrix.one_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp
  · linear_combination -ht
  · ring
  · ring
  · linear_combination -ht

/-- Exact polynomial factorization of the characteristic discriminant `tr(V)² - 4` of the chiral
Burau step `V(t, ti)` over any commutative ring. -/
theorem discriminant_chiralBurauStep (t ti : K) :
    Matrix.trace (chiralBurauStep t ti) ^ 2 - 4 = (t + ti + 1) * (t + ti - 3) := by
  rw [trace_chiralBurauStep_eq_boundary_qp]
  ring

/-- Under the Alexander / Stern–Brocot sign flip `(t, ti) ↦ (-1, -1)`, the chiral Burau transfer
step specializes to the classical Arnold cat map `!![2, 1; 1, 1]`. -/
theorem chiralBurauStep_neg_one_eq_arnoldCatMap :
    chiralBurauStep (-1 : K) (-1) = !![2, 1; 1, 1] := by
  rw [chiralBurauStep_explicit]
  ext i j
  fin_cases i <;> fin_cases j <;> simp
  ring

/-- Exact polynomial factorization of the sign-flipped discriminant `tr(V(-t, -ti))² - 4` over any
commutative ring. -/
theorem discriminant_chiralBurauStep_neg (t ti : K) :
    Matrix.trace (chiralBurauStep (-t) (-ti)) ^ 2 - 4 = (t + ti + 3) * (t + ti - 1) := by
  rw [trace_chiralBurauStep_eq_boundary_qp]
  ring

end BurauSpiroid

section OrderedDichotomy

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Elliptic `q`-spiroid bounded-rotation regime: in any strictly ordered commutative ring, when
`2 ≤ t + ti` and `t + ti < 3`, the chiral Burau discriminant `tr(V(t, ti))² - 4` is strictly
negative. -/
theorem elliptic_spiroid_discriminant_neg (t ti : K)
    (hge : 2 ≤ t + ti) (hlt : t + ti < 3) :
    Matrix.trace (chiralBurauStep t ti) ^ 2 - 4 < 0 := by
  rw [discriminant_chiralBurauStep]
  have hpos : (0 : K) < t + ti + 1 := by linarith
  have hneg : t + ti - 3 < 0 := by linarith
  exact mul_neg_of_pos_of_neg hpos hneg

/-- Hyperbolic Anosov saddle regime: in any strictly ordered commutative ring, when `1 < t + ti`,
the sign-flipped chiral Burau discriminant `tr(V(-t, -ti))² - 4` is strictly positive. -/
theorem hyperbolic_cat_discriminant_pos (t ti : K) (hgt : 1 < t + ti) :
    0 < Matrix.trace (chiralBurauStep (-t) (-ti)) ^ 2 - 4 := by
  rw [discriminant_chiralBurauStep_neg]
  have hpos1 : (0 : K) < t + ti + 3 := by linarith
  have hpos2 : (0 : K) < t + ti - 1 := by linarith
  exact mul_pos hpos1 hpos2

end OrderedDichotomy

section Bundle

/-- **`prop:relational-quantum-pressure-gradient`, parts (a)–(g).**
(a) Multiplicative state-weight ratio 1-cocycle, scale invariance, subsystem factorization,
relational quantum-pressure expansion, and the exponential bridge from the first-order osmotic
velocity 1-cochain `osmoticCochain Φ A B = Φ B - Φ A`;
(b) exact 1-coboundary identities, amplitude scale invariance, and zero circulation around closed
walks for the second-order discrete quantum-pressure gradient `qpGrad κ a A B = Q_B(a) - Q_A(a)`;
(c) stationary Bohm force balance with global eigenvalue cancellation;
(d) subsystem decoupling of `qpGrad` on Cartesian product graphs and invariance under harmonic
star–mesh elimination;
(e) symmetric-graph Laplacian reciprocity, quantum-pressure reciprocity, and zero net monopole
source;
(f) reduced Burau chiral transfer matrix `V(t, ti)` of `B₃` on the `(2, 1)` two-row summand of
`H₃` at quadratic Burau skein parameter `t` (`(B_i + t • I₂)(B_i - I₂) = 0`), unimodularity in
`SL₂(K)`, Cayley–Hamilton identity, period-3 classical cycle `V(1, 1)³ = 1`, boundary pressure
trace `tr V(t, ti) = 1 - (t + ti)`, and bulk pressure trace shift
`tr V(t, ti) - tr V(1, 1) = 2 - (t + ti) = -t (1 - ti)²`;
(g) characteristic discriminant factorizations for `V(t, ti)` and `V(-t, -ti)`, specialization of
`V(-1, -1)` to the Arnold cat map `!![2, 1; 1, 1]`, and the ordered-ring elliptic `q`-spiroid
(`2 ≤ t + ti < 3`) versus hyperbolic Anosov (`1 < t + ti`) dichotomy. -/
theorem relational_quantum_pressure_gradient_and_burau_spiroid
    {K : Type*} [CommRing K]
    {L : Type*} [CommRing L] [LinearOrder L] [IsStrictOrderedRing L]
    {V W : Type*} [Fintype V] [Fintype W] [DecidableEq V] [DecidableEq W] :
    -- (a)
    ((∀ (a : V → K) (A : V), IsUnit (a A) → weightRatio a A A = 1) ∧
      (∀ (a : V → K) (A B : V), IsUnit (a A) → IsUnit (a B) →
        weightRatio a A B * weightRatio a B A = 1) ∧
      (∀ (a : V → K) (A B C : V), IsUnit (a B) →
        weightRatio a A B * weightRatio a B C = weightRatio a A C) ∧
      (∀ (a : V → K) (c : K) (A B : V), IsUnit c →
        weightRatio (fun x => c * a x) A B = weightRatio a A B) ∧
      (∀ (a : V → K) (u : W → K) (A B : V) (A' : W), IsUnit (u A') →
        weightRatio (fun p : V × W => a p.1 * u p.2) (A, A') (B, A') = weightRatio a A B) ∧
      (∀ (a : V → K) (u : W → K) (A : V) (A' B' : W), IsUnit (a A) →
        weightRatio (fun p : V × W => a p.1 * u p.2) (A, A') (A, B') = weightRatio u A' B') ∧
      (∀ (κ : V → V → K) (a : V → K) (A : V), IsUnit (a A) →
        qp κ a A = -∑ B, κ A B * (weightRatio a A B - 1)) ∧
      (∀ (Φ : V → K) (c : K) (A B C : V),
        osmoticCochain Φ A A = 0 ∧
        osmoticCochain Φ B A = -osmoticCochain Φ A B ∧
        osmoticCochain Φ A B + osmoticCochain Φ B C = osmoticCochain Φ A C ∧
        osmoticCochain (fun x => Φ x + c) A B = osmoticCochain Φ A B) ∧
      (∀ (expMap : K → K), (∀ x y : K, expMap (x + y) = expMap x * expMap y) →
        ∀ (Φ : V → K) (A B : V), IsUnit (expMap (Φ A)) →
        weightRatio (fun x => expMap (Φ x)) A B = expMap (osmoticCochain Φ A B))) ∧
    -- (b)
    ((∀ (κ : V → V → K) (a : V → K) (A : V), qpGrad κ a A A = 0) ∧
      (∀ (κ : V → V → K) (a : V → K) (A B : V), qpGrad κ a B A = -qpGrad κ a A B) ∧
      (∀ (κ : V → V → K) (a : V → K) (A B C : V),
        qpGrad κ a A B + qpGrad κ a B C = qpGrad κ a A C) ∧
      (∀ (κ : V → V → K) (a : V → K) (c : K) (A B : V), IsUnit c →
        qpGrad κ (c • a) A B = qpGrad κ a A B) ∧
      (∀ (κ : V → V → K) (a : V → K) (v : ℕ → V) (m : ℕ),
        ∑ k ∈ Finset.range m, qpGrad κ a (v k) (v (k + 1)) = qp κ a (v m) - qp κ a (v 0)) ∧
      (∀ (κ : V → V → K) (a : V → K) (v : ℕ → V) (m : ℕ), v m = v 0 →
        ∑ k ∈ Finset.range m, qpGrad κ a (v k) (v (k + 1)) = 0)) ∧
    -- (c)
    (∀ (κ : V → V → K) (a U : V → K) (E : K) (A B : V), IsUnit (a A) → IsUnit (a B) →
      -lap κ a A + U A * a A = E * a A → -lap κ a B + U B * a B = E * a B →
      -qpGrad κ a A B = U B - U A) ∧
    -- (d)
    ((∀ (κ : V → V → K) (μ : W → W → K) (a : V → K) (u : W → K) (A B : V) (A' : W),
        IsUnit (a A) → IsUnit (a B) → IsUnit (u A') →
        qpGrad (boxProd κ μ) (fun p => a p.1 * u p.2) (A, A') (B, A') = qpGrad κ a A B) ∧
      (∀ (κ : V → V → K) (μ : W → W → K) (a : V → K) (u : W → K) (A : V) (A' B' : W),
        IsUnit (a A) → IsUnit (u A') → IsUnit (u B') →
        qpGrad (boxProd κ μ) (fun p => a p.1 * u p.2) (A, A') (A, B') = qpGrad μ u A' B') ∧
      (∀ (κ : V → V → K) (a : V → K) (v A B : V),
        κ v v = 0 → IsUnit (∑ C, κ v C) → lap κ a v = 0 →
        qpGradOn (Finset.univ.erase v) (starMesh κ v) a A B = qpGrad κ a A B)) ∧
    -- (e)
    ((∀ (κ : V → V → K), (∀ A B, κ A B = κ B A) → ∀ (a b : V → K),
        ∑ A, b A * lap κ a A = ∑ A, a A * lap κ b A) ∧
      (∀ (κ : V → V → K), (∀ A B, κ A B = κ B A) → ∀ (a b : V → K),
        (∀ A, IsUnit (a A)) → (∀ A, IsUnit (b A)) →
        ∑ A, a A * b A * (qp κ b A - qp κ a A) = 0) ∧
      (∀ (κ : V → V → K), (∀ A B, κ A B = κ B A) → ∀ (a : V → K),
        (∀ A, IsUnit (a A)) → ∑ A, a A * qp κ a A = 0)) ∧
    -- (f)
    ((∀ t : K,
        (burauS1 t + t • (1 : Matrix (Fin 2) (Fin 2) K)) *
          (burauS1 t - (1 : Matrix (Fin 2) (Fin 2) K)) = 0 ∧
        (burauS2 t + t • (1 : Matrix (Fin 2) (Fin 2) K)) *
          (burauS2 t - (1 : Matrix (Fin 2) (Fin 2) K)) = 0) ∧
      (∀ t ti : K, t * ti = 1 → burauS2 t * burauS2Inv ti = 1) ∧
      (∀ t : K, burauS1 t * burauS2 t * burauS1 t = burauS2 t * burauS1 t * burauS2 t) ∧
      (∀ t ti : K, chiralBurauStep t ti = !![1 - t, -ti; 1, -ti]) ∧
      (∀ t ti : K, t * ti = 1 → Matrix.det (chiralBurauStep t ti) = 1) ∧
      (∀ t ti : K, t * ti = 1 →
        chiralBurauStep t ti ^ 2 -
          Matrix.trace (chiralBurauStep t ti) • chiralBurauStep t ti + 1 = 0) ∧
      chiralBurauStep (1 : K) 1 ^ 3 = 1 ∧
      (∀ t ti : K, Matrix.trace (chiralBurauStep t ti) = 1 - (t + ti)) ∧
      (∀ t ti : K, t * ti = 1 →
        Matrix.trace (chiralBurauStep t ti) - Matrix.trace (chiralBurauStep (1 : K) 1) =
            2 - (t + ti) ∧
          2 - (t + ti) = -t * (1 - ti) ^ 2)) ∧
    -- (g)
    ((∀ t ti : K,
        Matrix.trace (chiralBurauStep t ti) ^ 2 - 4 = (t + ti + 1) * (t + ti - 3)) ∧
      chiralBurauStep (-1 : K) (-1) = !![2, 1; 1, 1] ∧
      (∀ t ti : K,
        Matrix.trace (chiralBurauStep (-t) (-ti)) ^ 2 - 4 = (t + ti + 3) * (t + ti - 1)) ∧
      (∀ t ti : L, 2 ≤ t + ti → t + ti < 3 →
        Matrix.trace (chiralBurauStep t ti) ^ 2 - 4 < 0) ∧
      (∀ t ti : L, 1 < t + ti →
        0 < Matrix.trace (chiralBurauStep (-t) (-ti)) ^ 2 - 4)) :=
  ⟨⟨fun a A hA => weightRatio_self a A hA,
    fun a A B hA hB => weightRatio_inv a A B hA hB,
    fun a A B C hB => weightRatio_cocycle a A B C hB,
    fun a c A B hc => weightRatio_smul a c hc A B,
    fun a u A B A' hA' => weightRatio_boxProd_left a u A B A' hA',
    fun a u A A' B' hA => weightRatio_boxProd_right a u A A' B' hA,
    fun κ a A hA => qp_eq_neg_sum_weightRatio κ a A hA,
    fun Φ c A B C =>
      ⟨osmoticCochain_self Φ A, osmoticCochain_symm Φ A B,
       osmoticCochain_cocycle Φ A B C, osmoticCochain_add_const Φ c A B⟩,
    fun expMap hadd Φ A B hA => weightRatio_eq_exp_osmoticCochain expMap hadd Φ A B hA⟩,
   ⟨fun κ a A => qpGrad_self κ a A,
    fun κ a A B => qpGrad_symm κ a A B,
    fun κ a A B C => qpGrad_cocycle κ a A B C,
    fun κ a c A B hc => qpGrad_smul κ a c hc A B,
    fun κ a v m => qpGrad_walk_sum κ a v m,
    fun κ a v m h => qpGrad_closed_walk_sum_zero κ a v m h⟩,
   fun κ a U E A B hA hB h1 h2 => qpGrad_stationary_force_balance κ a U E A B hA hB h1 h2,
   ⟨fun κ μ a u A B A' hA hB hA' => qpGrad_boxProd_left κ μ a u A B A' hA hB hA',
    fun κ μ a u A A' B' hA hA' hB' => qpGrad_boxProd_right κ μ a u A A' B' hA hA' hB',
    fun κ a v A B hvv hD hh => qpGrad_starMesh κ a v A B hvv hD hh⟩,
   ⟨fun κ hsym a b => sum_lap_mul_symm κ hsym a b,
    fun κ hsym a b ha hb => sum_mul_qp_diff_eq_zero κ hsym a b ha hb,
    fun κ hsym a ha => sum_amp_mul_qp_eq_zero κ hsym a ha⟩,
   ⟨fun t => ⟨burauS1_quadratic_skein t, burauS2_quadratic_skein t⟩,
    fun t ti ht => burauS2_mul_inv t ti ht,
    fun t => burau_braid_relation t,
    fun t ti => chiralBurauStep_explicit t ti,
    fun t ti ht => det_chiralBurauStep t ti ht,
    fun t ti ht => cayley_hamilton_chiralBurauStep t ti ht,
    chiralBurauStep_one_cubed,
    fun t ti => trace_chiralBurauStep_eq_boundary_qp t ti,
    fun t ti ht => trace_shift_eq_bulk_qp t ti ht⟩,
   ⟨fun t ti => discriminant_chiralBurauStep t ti,
    chiralBurauStep_neg_one_eq_arnoldCatMap,
    fun t ti => discriminant_chiralBurauStep_neg t ti,
    fun t ti hge hlt => elliptic_spiroid_discriminant_neg t ti hge hlt,
    fun t ti hgt => hyperbolic_cat_discriminant_pos t ti hgt⟩⟩

end Bundle

end QOU.FluidDynamics.RelationalQuantumPressureGradient
