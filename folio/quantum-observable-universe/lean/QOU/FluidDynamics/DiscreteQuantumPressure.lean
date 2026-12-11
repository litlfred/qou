import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Ring
import Mathlib.Algebra.GroupWithZero.Commute
import Mathlib.Tactic.LinearCombination

/-!
# Discrete quantum pressure on a weighted graph

Ref: [leitner2026] Ch. 7, `rem:madelung-fluid` (`fluid-dynamics/madelung-fluid.md`), whose
quantum pressure is `Q_q = −½ ℏ_q² Δ√ρ/√ρ`; [madelung1927]; [bohm1952] (the quantum
potential and the stationary balance `Q = E − V`).

This file states the discrete, volume-free form of the quantum pressure. The data are a
finite vertex type `V`, edge weights `κ : V → V → K`, and an amplitude `a : V → K` over an
arbitrary commutative ring `K` (`x⁻¹`, `a / b` read as `Ring.inverse x`, `a * Ring.inverse b`;
over a field these are the usual inverse and quotient, and `x ≠ 0` becomes `IsUnit x`). No metric, volume, density per unit volume, manifold, `ℝ` or `q₀`
enters. With the Laplacian `(Δa)_A = Σ_B κ_AB (a_B − a_A)` the quantum pressure is

  `Q_A(a) := −(Δa)_A / a_A = −Σ_B κ_AB (a_B/a_A − 1)`,

a function of the edge ratios `a_B/a_A` only. Its gradient is the edge cochain
`Q_B − Q_A` (the quantum force).

What is proved (sorry-free):

* `qp_eq_ratio` — `Q` depends only on the ratios `a_B/a_A`.
* `qp_smul` — scale invariance `Q(c·a) = Q(a)` for `c` a unit.
* `qp_boxProd` — additivity on the Cartesian product graph with the product amplitude:
  `Q_{(A,A')}(a ⊗ b) = Q_A(a) + Q_{A'}(b)`.
* `two_mul_sum_sq_qp` — the Fisher / Dirichlet identity
  `2 Σ_A a_A² Q_A = Σ_A Σ_B κ_AB (a_A − a_B)²` for symmetric `κ`.
* `qp_eq_of_stationary` — Bohm's balance: if `−Δa + V a = E a` at `A`, then `Q_A = E − V_A`.
* `qp_fusion` — on a fusion graph (`κ = N`, multiplicities of `− ⊗ X`) with the amplitude
  given by quantum dimensions, `Σ_B N_AB d_B = d_X d_A` gives `Q_A = deg(A) − d_X`.
* `qp_starMesh` — eliminating a vertex with zero Laplacian by the star–mesh (one-vertex Kron)
  step leaves the pressure at every other vertex unchanged.
* `qp_chain_bulk`, `two_sub_qtwo`, `chainQp_profile` — for `U_q(sl₂)` with `X` the
  fundamental object, the bulk pressure is `2 − [2]_q = −(s − s⁻¹)²` where `s² = q`, the
  pressure at `V₀` is `1 − [2]_q`, and the only nonzero gradient step is at `V₀`.
* Tower (`qp_levelGauge`, `qp_force_eq_deg_sub`, `qp_up_sub_down`,
  `plancherel_mass_conserved`) — on the induction / restriction graph of a tower of
  algebras the level offset of the pressure is a normalisation, the intra-level force is a
  degree difference, induction and restriction pressures differ by a degree difference, and
  the Plancherel mass `∑ f ω` is the same on adjacent levels.
* `discrete_quantum_pressure`, `tower_quantum_pressure` — the parts above bundled as the
  statements of `prop:discrete-quantum-pressure` (a)–(g) and `prop:tower-quantum-pressure`
  (a)–(d).

What is NOT claimed: no physical identification, no scale, no numerical value of any
observable. The amplitude used by a given application (for example quantum dimensions, or
a Markov trace under a positivity hypothesis) is an input, not derived here.
-/

namespace QOU.FluidDynamics.DiscreteQuantumPressure

open Finset

variable {K : Type*} [CommRing K]

section Graph

variable {V : Type*} [Fintype V]

/-- Graph Laplacian `(Δa)_A = Σ_B κ_AB (a_B − a_A)`. -/
def lap (κ : V → V → K) (a : V → K) (A : V) : K := ∑ B, κ A B * (a B - a A)

/-- Discrete quantum pressure `Q_A = −(Δa)_A / a_A`. -/
noncomputable def qp (κ : V → V → K) (a : V → K) (A : V) : K :=
  -(lap κ a A) * Ring.inverse (a A)

/-- `Q_A` is a function of the edge ratios `a_B / a_A` alone. -/
theorem qp_eq_ratio (κ : V → V → K) (a : V → K) (A : V) (hA : IsUnit (a A)) :
    qp κ a A = -∑ B, κ A B * (a B * Ring.inverse (a A) - 1) := by
  have h1 : a A * Ring.inverse (a A) = 1 := Ring.mul_inverse_cancel _ hA
  unfold qp lap
  rw [neg_mul, Finset.sum_mul]
  congr 1
  refine Finset.sum_congr rfl fun B _ => ?_
  linear_combination (-κ A B) * h1

/-- Scale invariance: rescaling the amplitude by `c ≠ 0` leaves the pressure unchanged. -/
theorem qp_smul (κ : V → V → K) (a : V → K) (c : K) (hc : IsUnit c) (A : V) :
    qp κ (fun B => c * a B) A = qp κ a A := by
  unfold qp lap
  have h : ∑ B, κ A B * (c * a B - c * a A) = c * ∑ B, κ A B * (a B - a A) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun B _ => by ring
  have h1 : c * Ring.inverse c = 1 := Ring.mul_inverse_cancel _ hc
  rw [h, Ring.mul_inverse_rev]
  linear_combination (-(∑ B, κ A B * (a B - a A)) * Ring.inverse (a A)) * h1

/-- Bohm's stationary balance: if the amplitude satisfies `−Δa + V a = E a` at `A`, the
quantum pressure there is `E − V_A`, so the quantum force cancels the force of `V`. -/
theorem qp_eq_of_stationary (κ : V → V → K) (a : V → K) (Vp : V → K) (E : K) (A : V)
    (hA : IsUnit (a A)) (h : -lap κ a A + Vp A * a A = E * a A) :
    qp κ a A = E - Vp A := by
  unfold qp
  have h1 : a A * Ring.inverse (a A) = 1 := Ring.mul_inverse_cancel _ hA
  have h' : -lap κ a A = (E - Vp A) * a A := by linear_combination h
  rw [h']
  linear_combination (E - Vp A) * h1

/-- Fisher / Dirichlet identity: for a symmetric `κ` and a nowhere-zero amplitude,
`2 Σ_A a_A² Q_A = Σ_A Σ_B κ_AB (a_A − a_B)²`. Over an ordered field with `κ ≥ 0` the
right side is `≥ 0`. -/
theorem two_mul_sum_sq_qp (κ : V → V → K) (hsym : ∀ A B, κ A B = κ B A) (a : V → K)
    (ha : ∀ A, IsUnit (a A)) :
    2 * ∑ A, a A ^ 2 * qp κ a A = ∑ A, ∑ B, κ A B * (a A - a B) ^ 2 := by
  have hL : ∀ A, a A * lap κ a A = ∑ B, κ A B * (a A * (a B - a A)) := by
    intro A
    unfold lap
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun B _ => by ring
  have h1 : ∀ A, a A ^ 2 * qp κ a A = -(a A * lap κ a A) := by
    intro A
    unfold qp
    have e : a A * Ring.inverse (a A) = 1 := Ring.mul_inverse_cancel _ (ha A)
    linear_combination (-(a A * lap κ a A)) * e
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
theorem qp_fusion (N : V → V → K) (d : V → K) (dX : K) (A : V) (hA : IsUnit (d A))
    (hmult : ∑ B, N A B * d B = dX * d A) :
    qp N d A = (∑ B, N A B) - dX := by
  unfold qp lap
  have h : ∑ B, N A B * (d B - d A) = dX * d A - (∑ B, N A B) * d A := by
    simp_rw [mul_sub]
    rw [Finset.sum_sub_distrib, hmult, Finset.sum_mul]
  have h' : -(dX * d A - (∑ B, N A B) * d A) = ((∑ B, N A B) - dX) * d A := by ring
  have e : d A * Ring.inverse (d A) = 1 := Ring.mul_inverse_cancel _ hA
  rw [h, h']
  linear_combination ((∑ B, N A B) - dX) * e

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
    (A : V) (A' : W) (hA : IsUnit (a A)) (hA' : IsUnit (b A')) :
    qp (boxProd κ μ) (fun p => a p.1 * b p.2) (A, A') = qp κ a A + qp μ b A' := by
  have e1 : a A * Ring.inverse (a A) = 1 := Ring.mul_inverse_cancel _ hA
  have e2 : b A' * Ring.inverse (b A') = 1 := Ring.mul_inverse_cancel _ hA'
  unfold qp
  rw [lap_boxProd, Ring.mul_inverse_rev]
  linear_combination (-(lap κ a A) * Ring.inverse (a A)) * e2 +
    (-(lap μ b A') * Ring.inverse (b A')) * e1

end Product

section Sl2

/-- Bulk vertex of a chain whose amplitude obeys `d_{n} + d_{n+2} = t·d_{n+1}` (for
`U_q(sl₂)` with `X` the fundamental, `t = [2]_q = d_X`): the pressure at `n + 1` is
`2 − t`. -/
theorem qp_chain_bulk (d : ℕ → K) (t : K) (n : ℕ) (hd : IsUnit (d (n + 1)))
    (hrec : d n + d (n + 2) = t * d (n + 1)) :
    -((d n - d (n + 1)) + (d (n + 2) - d (n + 1))) * Ring.inverse (d (n + 1)) = 2 - t := by
  have h : -((d n - d (n + 1)) + (d (n + 2) - d (n + 1))) = (2 - t) * d (n + 1) := by
    linear_combination -hrec
  have e : d (n + 1) * Ring.inverse (d (n + 1)) = 1 := Ring.mul_inverse_cancel _ hd
  rw [h]
  linear_combination (2 - t) * e

/-- With `q = s²`, the bulk pressure `2 − [2]_q = 2 − (q + q⁻¹)` is `−(s − s⁻¹)²`, minus the
square of the balanced step `s − s⁻¹ = q^{1/2} − q^{−1/2}`. -/
theorem two_sub_qtwo (s : K) (hs : IsUnit s) :
    2 - (s ^ 2 + Ring.inverse (s ^ 2)) = -(s - Ring.inverse s) ^ 2 := by
  have e : s * Ring.inverse s = 1 := Ring.mul_inverse_cancel _ hs
  rw [← Ring.inverse_pow]
  linear_combination (-2 : K) * e

/-- Quantum pressure on the half-line graph `0 — 1 — 2 — ⋯` with unit weights (the fusion
graph of `− ⊗ V₁` on `Rep U_q(sl₂)`): vertex `0` has the single neighbour `1`, vertex
`n + 1` has the neighbours `n` and `n + 2`. -/
noncomputable def chainQp (d : ℕ → K) : ℕ → K
  | 0 => -(d 1 - d 0) * Ring.inverse (d 0)
  | n + 1 => -((d n - d (n + 1)) + (d (n + 2) - d (n + 1))) * Ring.inverse (d (n + 1))

/-- Boundary vertex of the chain: if `d₁ = t·d₀`, the pressure at `0` is `1 − t`. -/
theorem chainQp_zero (d : ℕ → K) (t : K) (h0 : IsUnit (d 0)) (hrec0 : d 1 = t * d 0) :
    chainQp d 0 = 1 - t := by
  have e : d 0 * Ring.inverse (d 0) = 1 := Ring.mul_inverse_cancel _ h0
  show -(d 1 - d 0) * Ring.inverse (d 0) = 1 - t
  rw [hrec0]
  linear_combination (1 - t) * e

/-- The chain pressure: `1 − t` at vertex `0`, `2 − t` at every bulk vertex, so the
gradient `Q_{n+2} − Q_{n+1}` vanishes between bulk vertices and the only nonzero step is
`Q₁ − Q₀ = 1`, at `V₀`. -/
theorem chainQp_profile (d : ℕ → K) (t : K) (hd : ∀ n, IsUnit (d n))
    (hrec0 : d 1 = t * d 0) (hrec : ∀ n, d n + d (n + 2) = t * d (n + 1)) :
    chainQp d 0 = 1 - t ∧ (∀ n, chainQp d (n + 1) = 2 - t) ∧
      (∀ n, chainQp d (n + 2) - chainQp d (n + 1) = 0) ∧ chainQp d 1 - chainQp d 0 = 1 := by
  have h0 := chainQp_zero d t (hd 0) hrec0
  have hb : ∀ n, chainQp d (n + 1) = 2 - t := fun n => qp_chain_bulk d t n (hd (n + 1)) (hrec n)
  refine ⟨h0, hb, fun n => ?_, ?_⟩
  · rw [hb (n + 1), hb n]; ring
  · rw [hb 0, h0]; ring

end Sl2

section StarMesh

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- Laplacian restricted to the vertices of `s`. -/
def lapOn (s : Finset V) (κ : V → V → K) (a : V → K) (A : V) : K :=
  ∑ B ∈ s, κ A B * (a B - a A)

/-- Star–mesh (one-vertex Kron) elimination of `v`: the new weight between `A` and `B` is
`κ_AB + κ_Av κ_vB / D_v`, with `D_v = Σ_C κ_vC`. -/
noncomputable def starMesh (κ : V → V → K) (v : V) : V → V → K :=
  fun A B => κ A B + κ A v * κ v B * Ring.inverse (∑ C, κ v C)

/-- If the amplitude has zero Laplacian at `v` (no current injected there), eliminating `v`
by star–mesh leaves the Laplacian at every other vertex unchanged. -/
theorem lapOn_starMesh (κ : V → V → K) (a : V → K) (v A : V) (hvv : κ v v = 0)
    (hD : IsUnit (∑ C, κ v C)) (hharm : lap κ a v = 0) :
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
  have hsplit : ∑ B ∈ Finset.univ.erase v, (κ A B + κ A v * κ v B * Ring.inverse D) * (a B - a A) =
      ∑ B ∈ Finset.univ.erase v, κ A B * (a B - a A) +
        κ A v * Ring.inverse D * ∑ B ∈ Finset.univ.erase v, κ v B * (a B - a A) := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun B _ => by ring
  have e : D * Ring.inverse D = 1 := Ring.mul_inverse_cancel _ hD
  rw [hsplit, hv', ← Finset.add_sum_erase _ _ (Finset.mem_univ v)]
  linear_combination (κ A v * (a v - a A)) * e

/-- Consequently the quantum pressure at every vertex other than `v` is unchanged by
eliminating a zero-pressure vertex `v`. -/
theorem qp_starMesh (κ : V → V → K) (a : V → K) (v A : V) (hvv : κ v v = 0)
    (hD : IsUnit (∑ C, κ v C)) (hharm : lap κ a v = 0) :
    -(lapOn (Finset.univ.erase v) (starMesh κ v) a A) * Ring.inverse (a A) = qp κ a A := by
  rw [lapOn_starMesh κ a v A hvv hD hharm]
  rfl

end StarMesh

section Tower

/-! ### The tower: induction, restriction, and level normalisation

A level-graded graph whose edges go from level `n` to level `n+1` (the induction
graph of a tower of algebras, e.g. the Bratteli diagram of `H_0 ⊂ H_1 ⊂ ⋯`),
and its reverse (restriction). Nothing here uses Young diagrams: the Pieri and
branching rules enter only as eigen-relations in the hypotheses. -/

variable {V : Type*} [Fintype V]

/-- **Level gauge.** If the up-edges at `A` only reach the next level and `a` is an
up-eigenvector at `A` with eigenvalue `c`, rescaling level `n` by `g n` changes the
pressure at `A` only through the level ratio `g (n+1) / g n`. So the level offset of
the pressure is a normalisation choice, not an invariant of the tower. -/
theorem qp_levelGauge (κ : V → V → K) (a : V → K) (lvl : V → ℕ) (g : ℕ → K) (c : K)
    (A : V) (hgr : ∀ B, κ A B ≠ 0 → lvl B = lvl A + 1) (hA : IsUnit (a A))
    (hg : IsUnit (g (lvl A))) (heig : ∑ B, κ A B * a B = c * a A) :
    qp κ (fun B => g (lvl B) * a B) A =
      (∑ B, κ A B) - g (lvl A + 1) * Ring.inverse (g (lvl A)) * c := by
  refine qp_fusion κ _ _ A (hg.mul hA) ?_
  have hB : ∀ B, κ A B * (g (lvl B) * a B) = g (lvl A + 1) * (κ A B * a B) := by
    intro B
    by_cases h : κ A B = 0
    · simp [h]
    · rw [hgr B h]; ring
  have e : g (lvl A) * Ring.inverse (g (lvl A)) = 1 := Ring.mul_inverse_cancel _ hg
  simp_rw [hB]
  rw [← Finset.mul_sum, heig]
  linear_combination (-(g (lvl A + 1) * c * a A)) * e

/-- **Intra-level force.** For two vertices sharing an up-eigenvalue `c` (two diagrams
of one level), the quantum force `Q B - Q A` is the difference of their up-degrees:
it depends on neither the eigenvalue nor the amplitude. -/
theorem qp_force_eq_deg_sub (κ : V → V → K) (a : V → K) (c : K) (A B : V)
    (hA : IsUnit (a A)) (hB : IsUnit (a B))
    (heA : ∑ C, κ A C * a C = c * a A) (heB : ∑ C, κ B C * a C = c * a B) :
    qp κ a B - qp κ a A = (∑ C, κ B C) - (∑ C, κ A C) := by
  rw [qp_fusion κ a c B hB heB, qp_fusion κ a c A hA heA]; ring

/-- **Induction versus restriction.** With `ω` an eigenvector of the up operator
(eigenvalue `c`) and `f` an eigenvector of the down operator (eigenvalue `c'`),
the induction pressure of `ω` and the restriction pressure of `f` differ by the
degree difference minus `c - c'`. For Markov weights (`c = 1`) and standard
dimensions (`c' = 1`) on the Young lattice the degree difference is
`#addable - #removable = 1`, so the two pressures carry the same force. -/
theorem qp_up_sub_down (κ : V → V → K) (ω f : V → K) (c c' : K) (A : V)
    (hω : IsUnit (ω A)) (hf : IsUnit (f A))
    (hup : ∑ B, κ A B * ω B = c * ω A) (hdn : ∑ B, κ B A * f B = c' * f A) :
    qp κ ω A - qp (fun X Y => κ Y X) f A
      = ((∑ B, κ A B) - (∑ B, κ B A)) - (c - c') := by
  rw [qp_fusion κ ω c A hω hup, qp_fusion (fun X Y => κ Y X) f c' A hf hdn]; ring

omit [Fintype V] in
/-- **Plancherel mass is conserved between levels.** If `ω` is Markov-consistent
from level `s` to level `t` (`∑_{B ∈ t} κ A B ω B = ω A`) and `f` obeys the
branching rule (`∑_{A ∈ s} κ A B f A = f B`), then `∑ f ω` is the same on both
levels (double counting of the edges between them). -/
theorem plancherel_mass_conserved (κ : V → V → K) (ω f : V → K) (s t : Finset V)
    (hup : ∀ A ∈ s, ∑ B ∈ t, κ A B * ω B = ω A)
    (hdn : ∀ B ∈ t, ∑ A ∈ s, κ A B * f A = f B) :
    ∑ A ∈ s, f A * ω A = ∑ B ∈ t, f B * ω B := by
  have h1 : ∑ A ∈ s, f A * ω A = ∑ A ∈ s, ∑ B ∈ t, f A * (κ A B * ω B) := by
    refine Finset.sum_congr rfl fun A hA => ?_
    rw [← Finset.mul_sum, hup A hA]
  have h2 : ∑ B ∈ t, f B * ω B = ∑ B ∈ t, ∑ A ∈ s, κ A B * f A * ω B := by
    refine Finset.sum_congr rfl fun B hB => ?_
    rw [← Finset.sum_mul, hdn B hB]
  rw [h1, h2, Finset.sum_comm]
  exact Finset.sum_congr rfl fun B _ => Finset.sum_congr rfl fun A _ => by ring

end Tower

section Bundle

/-- **`prop:discrete-quantum-pressure`, parts (a)–(g).** (a) scale invariance; (b) additivity
on the Cartesian product graph; (c) the Dirichlet identity for symmetric weights; (d) Bohm's
stationary balance; (e) the fusion-graph value `deg(A) − d_X`; (f) the `U_q(sl₂)` chain:
`1 − t` at `V₀`, `2 − t` in the bulk, the only nonzero gradient step at `V₀`, and
`2 − (s² + s⁻²) = −(s − s⁻¹)²`; (g) invariance under star–mesh elimination of a vertex with
zero Laplacian. -/
theorem discrete_quantum_pressure {V W : Type*} [Fintype V] [Fintype W] [DecidableEq V]
    [DecidableEq W] :
    -- (a)
    (∀ (κ : V → V → K) (a : V → K) (c : K) (A : V), IsUnit c →
      qp κ (fun B => c * a B) A = qp κ a A) ∧
    -- (b)
    (∀ (κ : V → V → K) (μ : W → W → K) (a : V → K) (b : W → K) (A : V) (A' : W),
      IsUnit (a A) → IsUnit (b A') →
      qp (boxProd κ μ) (fun p => a p.1 * b p.2) (A, A') = qp κ a A + qp μ b A') ∧
    -- (c)
    (∀ (κ : V → V → K), (∀ A B, κ A B = κ B A) → ∀ (a : V → K), (∀ A, IsUnit (a A)) →
      2 * ∑ A, a A ^ 2 * qp κ a A = ∑ A, ∑ B, κ A B * (a A - a B) ^ 2) ∧
    -- (d)
    (∀ (κ : V → V → K) (a U : V → K) (E : K) (A : V), IsUnit (a A) →
      -lap κ a A + U A * a A = E * a A → qp κ a A = E - U A) ∧
    -- (e)
    (∀ (N : V → V → K) (d : V → K) (dX : K) (A : V), IsUnit (d A) →
      ∑ B, N A B * d B = dX * d A → qp N d A = (∑ B, N A B) - dX) ∧
    -- (f)
    (∀ (d : ℕ → K) (t : K), (∀ n, IsUnit (d n)) → d 1 = t * d 0 →
      (∀ n, d n + d (n + 2) = t * d (n + 1)) →
      chainQp d 0 = 1 - t ∧ (∀ n, chainQp d (n + 1) = 2 - t) ∧
        (∀ n, chainQp d (n + 2) - chainQp d (n + 1) = 0) ∧ chainQp d 1 - chainQp d 0 = 1) ∧
    (∀ s : K, IsUnit s → 2 - (s ^ 2 + Ring.inverse (s ^ 2)) = -(s - Ring.inverse s) ^ 2) ∧
    -- (g)
    (∀ (κ : V → V → K) (a : V → K) (v A : V), κ v v = 0 → IsUnit (∑ C, κ v C) →
      lap κ a v = 0 →
      -(lapOn (Finset.univ.erase v) (starMesh κ v) a A) * Ring.inverse (a A) = qp κ a A) :=
  ⟨fun κ a c A hc => qp_smul κ a c hc A,
   fun κ μ a b A A' hA hA' => qp_boxProd κ μ a b A A' hA hA',
   fun κ hsym a ha => two_mul_sum_sq_qp κ hsym a ha,
   fun κ a U E A hA h => qp_eq_of_stationary κ a U E A hA h,
   fun N d dX A hA h => qp_fusion N d dX A hA h,
   fun d t hd h0 h => chainQp_profile d t hd h0 h,
   fun s hs => two_sub_qtwo s hs,
   fun κ a v A hvv hD hh => qp_starMesh κ a v A hvv hD hh⟩

/-- **`prop:tower-quantum-pressure`, parts (a)–(d).** On a level-graded graph: (a) the level
gauge changes the pressure only through the ratio `g_{ℓ(A)+1}/g_{ℓ(A)}`; (b) the intra-level
force is a difference of up-degrees; (c) induction and restriction pressures differ by the
degree difference minus `c − c'`; (d) the Plancherel mass is the same on adjacent levels. -/
theorem tower_quantum_pressure {V : Type*} [Fintype V] :
    -- (a)
    (∀ (κ : V → V → K) (a : V → K) (lvl : V → ℕ) (g : ℕ → K) (c : K) (A : V),
      (∀ B, κ A B ≠ 0 → lvl B = lvl A + 1) → IsUnit (a A) → IsUnit (g (lvl A)) →
      ∑ B, κ A B * a B = c * a A →
      qp κ (fun B => g (lvl B) * a B) A =
        (∑ B, κ A B) - g (lvl A + 1) * Ring.inverse (g (lvl A)) * c) ∧
    -- (b)
    (∀ (κ : V → V → K) (a : V → K) (c : K) (A B : V), IsUnit (a A) → IsUnit (a B) →
      ∑ C, κ A C * a C = c * a A → ∑ C, κ B C * a C = c * a B →
      qp κ a B - qp κ a A = (∑ C, κ B C) - (∑ C, κ A C)) ∧
    -- (c)
    (∀ (κ : V → V → K) (ω f : V → K) (c c' : K) (A : V), IsUnit (ω A) → IsUnit (f A) →
      ∑ B, κ A B * ω B = c * ω A → ∑ B, κ B A * f B = c' * f A →
      qp κ ω A - qp (fun X Y => κ Y X) f A = ((∑ B, κ A B) - (∑ B, κ B A)) - (c - c')) ∧
    -- (d)
    (∀ (κ : V → V → K) (ω f : V → K) (s t : Finset V),
      (∀ A ∈ s, ∑ B ∈ t, κ A B * ω B = ω A) → (∀ B ∈ t, ∑ A ∈ s, κ A B * f A = f B) →
      ∑ A ∈ s, f A * ω A = ∑ B ∈ t, f B * ω B) :=
  ⟨fun κ a lvl g c A hgr hA hg heig => qp_levelGauge κ a lvl g c A hgr hA hg heig,
   fun κ a c A B hA hB heA heB => qp_force_eq_deg_sub κ a c A B hA hB heA heB,
   fun κ ω f c c' A hω hf hup hdn => qp_up_sub_down κ ω f c c' A hω hf hup hdn,
   fun κ ω f s t hup hdn => plancherel_mass_conserved κ ω f s t hup hdn⟩

end Bundle

end QOU.FluidDynamics.DiscreteQuantumPressure
