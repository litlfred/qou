import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination

/-!
# Discrete quantum pressure on a weighted graph

Ref: [leitner2026] Ch. 7, `rem:madelung-fluid` (`fluid-dynamics/madelung-fluid.md`), whose
quantum pressure is `Q_q = −½ ℏ_q² Δ√ρ/√ρ`; [madelung1927]; [bohm1952] (the quantum
potential and the stationary balance `Q = E − V`).

This file states the discrete, volume-free form of the quantum pressure. The data are a
finite vertex type `V`, edge weights `κ : V → V → K`, and an amplitude `a : V → K` over an
arbitrary field `K`. No metric, volume, density per unit volume, manifold, `ℝ` or `q₀`
enters. With the Laplacian `(Δa)_A = Σ_B κ_AB (a_B − a_A)` the quantum pressure is

  `Q_A(a) := −(Δa)_A / a_A = −Σ_B κ_AB (a_B/a_A − 1)`,

a function of the edge ratios `a_B/a_A` only. Its gradient is the edge cochain
`Q_B − Q_A` (the quantum force).

What is proved (sorry-free):

* `qp_eq_ratio` — `Q` depends only on the ratios `a_B/a_A`.
* `qp_smul` — scale invariance `Q(c·a) = Q(a)` for `c ≠ 0`.
* `qp_boxProd` — additivity on the Cartesian product graph with the product amplitude:
  `Q_{(A,A')}(a ⊗ b) = Q_A(a) + Q_{A'}(b)`.
* `two_mul_sum_sq_qp` — the Fisher / Dirichlet identity
  `2 Σ_A a_A² Q_A = Σ_A Σ_B κ_AB (a_A − a_B)²` for symmetric `κ`.
* `qp_eq_of_stationary` — Bohm's balance: if `−Δa + V a = E a` at `A`, then `Q_A = E − V_A`.
* `qp_fusion` — on a fusion graph (`κ = N`, multiplicities of `− ⊗ X`) with the amplitude
  given by quantum dimensions, `Σ_B N_AB d_B = d_X d_A` gives `Q_A = deg(A) − d_X`.
* `qp_starMesh` — eliminating a vertex with zero Laplacian by the star–mesh (one-vertex Kron)
  step leaves the pressure at every other vertex unchanged.
* `qp_chain_bulk`, `two_sub_qtwo` — for `U_q(sl₂)` with `X` the fundamental object, the
  bulk pressure is `2 − [2]_q = −(s − s⁻¹)²` where `s² = q`.

What is NOT claimed: no physical identification, no scale, no numerical value of any
observable. The amplitude used by a given application (for example quantum dimensions, or
a Markov trace under a positivity hypothesis) is an input, not derived here.
-/

namespace QOU.FluidDynamics.DiscreteQuantumPressure

open Finset

variable {K : Type*} [Field K]

section Graph

variable {V : Type*} [Fintype V]

/-- Graph Laplacian `(Δa)_A = Σ_B κ_AB (a_B − a_A)`. -/
def lap (κ : V → V → K) (a : V → K) (A : V) : K := ∑ B, κ A B * (a B - a A)

/-- Discrete quantum pressure `Q_A = −(Δa)_A / a_A`. -/
def qp (κ : V → V → K) (a : V → K) (A : V) : K := -(lap κ a A) / a A

/-- `Q_A` is a function of the edge ratios `a_B / a_A` alone. -/
theorem qp_eq_ratio (κ : V → V → K) (a : V → K) (A : V) (hA : a A ≠ 0) :
    qp κ a A = -∑ B, κ A B * (a B / a A - 1) := by
  unfold qp lap
  rw [neg_div, Finset.sum_div]
  congr 1
  refine Finset.sum_congr rfl fun B _ => ?_
  rw [mul_div_assoc, sub_div, div_self hA]

/-- Scale invariance: rescaling the amplitude by `c ≠ 0` leaves the pressure unchanged. -/
theorem qp_smul (κ : V → V → K) (a : V → K) (c : K) (hc : c ≠ 0) (A : V) :
    qp κ (fun B => c * a B) A = qp κ a A := by
  unfold qp lap
  have h : ∑ B, κ A B * (c * a B - c * a A) = c * ∑ B, κ A B * (a B - a A) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun B _ => by ring
  rw [h]
  by_cases ha : a A = 0
  · simp [ha]
  · rw [neg_div, neg_div, mul_div_mul_left _ _ hc]

/-- Bohm's stationary balance: if the amplitude satisfies `−Δa + V a = E a` at `A`, the
quantum pressure there is `E − V_A`, so the quantum force cancels the force of `V`. -/
theorem qp_eq_of_stationary (κ : V → V → K) (a : V → K) (Vp : V → K) (E : K) (A : V)
    (hA : a A ≠ 0) (h : -lap κ a A + Vp A * a A = E * a A) :
    qp κ a A = E - Vp A := by
  unfold qp
  have h' : -lap κ a A = (E - Vp A) * a A := by linear_combination h
  rw [h', mul_div_assoc, div_self hA, mul_one]

/-- Fisher / Dirichlet identity: for a symmetric `κ` and a nowhere-zero amplitude,
`2 Σ_A a_A² Q_A = Σ_A Σ_B κ_AB (a_A − a_B)²`. Over an ordered field with `κ ≥ 0` the
right side is `≥ 0`. -/
theorem two_mul_sum_sq_qp (κ : V → V → K) (hsym : ∀ A B, κ A B = κ B A) (a : V → K)
    (ha : ∀ A, a A ≠ 0) :
    2 * ∑ A, a A ^ 2 * qp κ a A = ∑ A, ∑ B, κ A B * (a A - a B) ^ 2 := by
  have hL : ∀ A, a A * lap κ a A = ∑ B, κ A B * (a A * (a B - a A)) := by
    intro A
    unfold lap
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun B _ => by ring
  have h1 : ∀ A, a A ^ 2 * qp κ a A = -(a A * lap κ a A) := by
    intro A
    unfold qp
    calc a A ^ 2 * (-(lap κ a A) / a A) = -(a A * lap κ a A) * (a A / a A) := by ring
      _ = -(a A * lap κ a A) := by rw [div_self (ha A), mul_one]
  have hswap : ∑ A, ∑ B, κ A B * (a A * (a B - a A)) =
      ∑ A, ∑ B, κ A B * (a B * (a A - a B)) := by
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun A _ => Finset.sum_congr rfl fun B _ => ?_
    rw [hsym B A]
  have hR : ∑ A, ∑ B, κ A B * (a A - a B) ^ 2 =
      -(∑ A, ∑ B, κ A B * (a A * (a B - a A)) + ∑ A, ∑ B, κ A B * (a B * (a A - a B))) := by
    rw [← Finset.sum_add_distrib, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun A _ => ?_
    rw [← Finset.sum_add_distrib, ← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun B _ => by ring
  simp_rw [h1, hL]
  rw [Finset.sum_neg_distrib, hR, ← hswap]
  ring

/-- Fusion graph: if the edge weights are the multiplicities `N_AB` of `− ⊗ X` and the
amplitude is a quantum dimension, multiplicativity `Σ_B N_AB d_B = d_X d_A` makes the
pressure `Q_A = deg(A) − d_X`. -/
theorem qp_fusion (N : V → V → K) (d : V → K) (dX : K) (A : V) (hA : d A ≠ 0)
    (hmult : ∑ B, N A B * d B = dX * d A) :
    qp N d A = (∑ B, N A B) - dX := by
  unfold qp lap
  have h : ∑ B, N A B * (d B - d A) = dX * d A - (∑ B, N A B) * d A := by
    simp_rw [mul_sub]
    rw [Finset.sum_sub_distrib, hmult, Finset.sum_mul]
  have h' : -(dX * d A - (∑ B, N A B) * d A) = ((∑ B, N A B) - dX) * d A := by ring
  rw [h, h', mul_div_assoc, div_self hA, mul_one]

end Graph

section Product

variable {V W : Type*} [Fintype V] [Fintype W] [DecidableEq V] [DecidableEq W]

/-- Edge weights of the Cartesian product graph `G □ H`. -/
def boxProd (κ : V → V → K) (μ : W → W → K) : V × W → V × W → K :=
  fun p r => (if p.2 = r.2 then κ p.1 r.1 else 0) + (if p.1 = r.1 then μ p.2 r.2 else 0)

theorem lap_boxProd (κ : V → V → K) (μ : W → W → K) (a : V → K) (b : W → K)
    (A : V) (A' : W) :
    lap (boxProd κ μ) (fun p => a p.1 * b p.2) (A, A') =
      b A' * lap κ a A + a A * lap μ b A' := by
  unfold lap boxProd
  simp only [add_mul, Finset.sum_add_distrib]
  rw [Fintype.sum_prod_type, Fintype.sum_prod_type_right]
  simp only [ite_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  rw [Finset.mul_sum, Finset.mul_sum]
  congr 1
  · exact Finset.sum_congr rfl fun x _ => by ring
  · exact Finset.sum_congr rfl fun y _ => by ring

/-- Additivity: on `G □ H` with the product amplitude, the pressures add. -/
theorem qp_boxProd (κ : V → V → K) (μ : W → W → K) (a : V → K) (b : W → K)
    (A : V) (A' : W) (hA : a A ≠ 0) (hA' : b A' ≠ 0) :
    qp (boxProd κ μ) (fun p => a p.1 * b p.2) (A, A') = qp κ a A + qp μ b A' := by
  unfold qp
  rw [lap_boxProd]
  field_simp
  ring

end Product

section Sl2

/-- Bulk vertex of a chain whose amplitude obeys `d_{n} + d_{n+2} = t·d_{n+1}` (for
`U_q(sl₂)` with `X` the fundamental, `t = [2]_q = d_X`): the pressure at `n + 1` is
`2 − t`. -/
theorem qp_chain_bulk (d : ℕ → K) (t : K) (n : ℕ) (hd : d (n + 1) ≠ 0)
    (hrec : d n + d (n + 2) = t * d (n + 1)) :
    -((d n - d (n + 1)) + (d (n + 2) - d (n + 1))) / d (n + 1) = 2 - t := by
  have h : -((d n - d (n + 1)) + (d (n + 2) - d (n + 1))) = (2 - t) * d (n + 1) := by
    linear_combination -hrec
  rw [h, mul_div_assoc, div_self hd, mul_one]

/-- With `q = s²`, the bulk pressure `2 − [2]_q = 2 − (q + q⁻¹)` is `−(s − s⁻¹)²`, minus the
square of the balanced step `s − s⁻¹ = q^{1/2} − q^{−1/2}`. -/
theorem two_sub_qtwo (s : K) (hs : s ≠ 0) :
    2 - (s ^ 2 + (s ^ 2)⁻¹) = -(s - s⁻¹) ^ 2 := by
  field_simp
  ring

end Sl2

section StarMesh

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- Laplacian restricted to the vertices of `s`. -/
def lapOn (s : Finset V) (κ : V → V → K) (a : V → K) (A : V) : K :=
  ∑ B ∈ s, κ A B * (a B - a A)

/-- Star–mesh (one-vertex Kron) elimination of `v`: the new weight between `A` and `B` is
`κ_AB + κ_Av κ_vB / D_v`, with `D_v = Σ_C κ_vC`. -/
def starMesh (κ : V → V → K) (v : V) : V → V → K :=
  fun A B => κ A B + κ A v * κ v B / ∑ C, κ v C

/-- If the amplitude has zero Laplacian at `v` (no current injected there), eliminating `v`
by star–mesh leaves the Laplacian at every other vertex unchanged. -/
theorem lapOn_starMesh (κ : V → V → K) (a : V → K) (v A : V) (hvv : κ v v = 0)
    (hD : ∑ C, κ v C ≠ 0) (hharm : lap κ a v = 0) :
    lapOn (Finset.univ.erase v) (starMesh κ v) a A = lap κ a A := by
  set D := ∑ C, κ v C with hDdef
  have hv : ∑ B, κ v B * (a B - a A) = D * (a v - a A) := by
    have h1 : ∑ B, κ v B * (a B - a A) =
        ∑ B, κ v B * (a B - a v) + ∑ B, κ v B * (a v - a A) := by
      rw [← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun B _ => by ring
    have h2 : ∑ B, κ v B * (a v - a A) = D * (a v - a A) := by
      rw [hDdef, Finset.sum_mul]
    have h3 : ∑ B, κ v B * (a B - a v) = 0 := hharm
    rw [h1, h2, h3, zero_add]
  have hv' : ∑ B ∈ Finset.univ.erase v, κ v B * (a B - a A) = D * (a v - a A) := by
    rw [← hv, ← Finset.add_sum_erase _ _ (Finset.mem_univ v), hvv, zero_mul, zero_add]
  unfold lapOn starMesh lap
  have hsplit : ∑ B ∈ Finset.univ.erase v, (κ A B + κ A v * κ v B / D) * (a B - a A) =
      ∑ B ∈ Finset.univ.erase v, κ A B * (a B - a A) +
        κ A v / D * ∑ B ∈ Finset.univ.erase v, κ v B * (a B - a A) := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun B _ => by ring
  rw [hsplit, hv', ← Finset.add_sum_erase _ _ (Finset.mem_univ v)]
  field_simp
  ring

/-- Consequently the quantum pressure at every vertex other than `v` is unchanged by
eliminating a zero-pressure vertex `v`. -/
theorem qp_starMesh (κ : V → V → K) (a : V → K) (v A : V) (hvv : κ v v = 0)
    (hD : ∑ C, κ v C ≠ 0) (hharm : lap κ a v = 0) :
    -(lapOn (Finset.univ.erase v) (starMesh κ v) a A) / a A = qp κ a A := by
  rw [lapOn_starMesh κ a v A hvv hD hharm]
  rfl

end StarMesh

end QOU.FluidDynamics.DiscreteQuantumPressure
