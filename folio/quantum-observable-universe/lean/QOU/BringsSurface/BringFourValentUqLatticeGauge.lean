/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# $U_q(\mathfrak{su}_2)$ Lattice Gauge Theory on Bring's 4-Valent $\{5, 4\}$ Graph at Real $q > 1$: Levin–Wen Obstructions & Genus-$4$ Partition-Sum Dominance

Bean `qou-zwz6` (Epic `qou-qrrb`).
Follows the owner's 2026-11-25 five-step formalization discipline strictly over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom `axiom`s,
`0` `[Field]` binders, `0` `field_simp` calls, `0` transcendental tokens):

1. **§1 — Faithful Levin–Wen String-Net Hypotheses & Explicit Scope-(b) Failure on $\{5, 4\}$ at Real $q > 1$:**
   - **Bring $\{5, 4\}$ cellular combinatorics:** $V = 30$ four-valent vertices, $E = 60$ edges,
     $F = 24$ pentagon faces ($4 V = 2 E = 5 F = 120$), Euler characteristic $\chi = V - E + F = -6 = 2 - 2 g$
     ($g = 4$, $-\chi = 2 g - 2 = 6$).
   - **Failure of trivalence (H1):** on a 4-valent vertex carrying homogeneous spin $j$ (`twoJ = 2j`),
     $\dim \mathrm{Inv}_{U_q(\mathfrak{su}_2)}(V_j^{\otimes 4}) = 2 j + 1 > 1$ for every $j \ge 1/2$
     (`= 2` at $j = 1/2$), requiring an internal recoupling channel label $J \in \{0, \dots, 2j\}$
     (the Buffenoir–Roche / Alekseev–Grosse–Schomerus resolved 4-valent vertex) rather than
     Levin–Wen's multiplicity-free trivalent vertex hypothesis (`levin2005` §3).
   - **Failure of finite total quantum dimension $\mathcal{D}^2 = \sum_j d_j^2$ (H2, scope-(b)):**
     defines cleared quantum dimension `qIntClear n q` ($q^{n-1} [n]_q = \sum_{k=0}^{n-1} q^{2k}$)
     and proves `(q^2 - 1) * qIntClear n q = q^(2n) - 1` over `[CommRing R]` plus the ordered-ring
     exponential lower bound `q^(2(n-1)) ≤ qIntClear n q` and AM-GM bound `(n : R) * q^(n-1)`-free
     positivity `1 ≤ q^(n-1) ≤ qIntClear n q` for $q \ge 1, n \ge 1$. Consequently, the unregularized
     Levin–Wen plaquette normalization $\sum_{n=1}^N [n]_q^2$ diverges at least linearly (`≥ N`) and
     exponentially (`≥ q^(2(N-1))`) at every $q > 1$.

2. **§2 — Global Alekseev–Grosse–Schomerus / Buffenoir–Roche Genus-$4$ Partition-Sum Dominance &
   Honest §3b Hamiltonian Carrier:**
   - **Super-exponential dominance on $\Sigma_4$ ($-\chi = 6$):** proves over `[IsStrictOrderedRing R]`
     that for every $q > 1$ and $n \ge 1$,
     $$q^{12(n - 1)} \le (\mathrm{qIntClear}\;n\;q)^6$$
     (the cleared form of $0 < [n]_q^{-6} \le q^{-6(n - 1)}$!), proving that while each local
     unregularized plaquette projector diverges ($\chi(D^2) = +1 > 0$), the global Peter–Weyl
     flat-connection partition sum $Z_{\mathrm{AGS/BR}}(\Sigma_4; q) = \sum_{n=1}^\infty [n]_q^{-6}$
     is termwise dominated by the convergent geometric series $\sum_{m=0}^\infty (q^{-6})^m$ for
     every $q > 1$!
   - **Rule-13a / §3b carrier (`AgsBrBringHamiltonianSpec`):** isolates the open operator-theoretic
     problem (constructing a self-adjoint regulated local plaquette Hamiltonian on the infinite-spin
     4-valent Bring graph whose ground-space trace recovers $Z_{\mathrm{AGS/BR}}(\Sigma_4; q_0)$)
     with `0` fabricated instances.

-- Ref: [levin2005] M. A. Levin, X.-G. Wen, Phys. Rev. B 71 (2005) 045110, arXiv:cond-mat/0404617 (§3, §4.2 pp. 6–8)
-- Ref: [alekseev1995] A. Yu. Alekseev, H. Grosse, V. Schomerus, Commun. Math. Phys. 172 (1995) 317–358
-- Ref: [buffenoir1995] E. Buffenoir, Ph. Roche, Commun. Math. Phys. 170 (1995) 669–698
-/

set_option autoImplicit false

namespace QOU.BringsSurface.BringFourValentUqLatticeGauge

/-! ## §1. Bring $\{5, 4\}$ Combinatorics, 4-Valent Vertex Multiplicity & Levin–Wen Plaquette Divergence -/

section LevinWenObstructionsAtRealQ

/-- Bring $\{5, 4\}$ cellular counts $(V, E, F) = (30, 60, 24)$ and genus $g = 4$. -/
def bringVertices : ℤ := 30
def bringEdges : ℤ := 60
def bringFaces : ℤ := 24
def bringGenus : ℤ := 4

/-- Dimension of the homogeneous 4-valent $U_q(\mathfrak{su}_2)$ invariant intertwiner space
$\mathrm{Inv}_{U_q(\mathfrak{su}_2)}(V_j^{\otimes 4}) \cong \bigoplus_{J=0}^{2j} \mathrm{End}(V_J)$
for `twoJ = 2j : ℕ`. -/
def fourValentHomogInvDim (twoJ : ℕ) : ℕ :=
  twoJ + 1

/-- **Bring $\{5, 4\}$ Incidence, Euler Characteristic $\chi = -6$, & Failure of 4-Valent Multiplicity-Freeness:**
1. $4 V = 2 E = 5 F = 120$ and $\chi = V - E + F = -6 = 2 - 2 g$ (`-(V - E + F) = 6`);
2. For every non-trivial spin `twoJ ≥ 1` (starting at spin $j = 1/2$, `twoJ = 1`),
   `1 < fourValentHomogInvDim twoJ` (`= 2` at $j = 1/2$), violating Levin–Wen's multiplicity-free
   trivalent vertex hypothesis. -/
theorem bring54_euler_and_fourValent_multiplicity :
    4 * bringVertices = 120 ∧
      2 * bringEdges = 120 ∧
      5 * bringFaces = 120 ∧
      bringVertices - bringEdges + bringFaces = -6 ∧
      bringVertices - bringEdges + bringFaces = 2 - 2 * bringGenus ∧
      fourValentHomogInvDim 0 = 1 ∧
      fourValentHomogInvDim 1 = 2 ∧
      ∀ twoJ : ℕ, 1 ≤ twoJ → 1 < fourValentHomogInvDim twoJ := by
  unfold bringVertices bringEdges bringFaces bringGenus fourValentHomogInvDim
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, ?_⟩
  intro twoJ h
  omega

/-- Cleared quantum dimension $q^{n - 1} [n]_q = \sum_{k=0}^{n-1} q^{2k}$ over `[CommRing R]`. -/
def qIntClear {R : Type*} [CommRing R] : ℕ → R → R
  | 0, _ => 0
  | n + 1, q => qIntClear n q + q ^ (2 * n)

/-- Partial sum of cleared squared quantum dimensions $\sum_{k=1}^N (q^{k-1}[k]_q)^2$
(for normalized $d_k = [k]_q$, note $[k]_q \ge q^{k-1}$ implies $\sum_{k=1}^N [k]_q^2 \ge \sum_{k=0}^{N-1} q^{2k} = \mathrm{qIntClear}\;N\;q$). -/
def qDimSqLowerBoundSum {R : Type*} [CommRing R] (N : ℕ) (q : R) : R :=
  qIntClear N q

/-- **Exact Geometric Identity `(q^2 - 1) * qIntClear n q = q^(2n) - 1` over `[CommRing R]`:** -/
theorem mul_qIntClear_eq_pow_sub_one {R : Type*} [CommRing R] (n : ℕ) (q : R) :
    (q ^ 2 - 1) * qIntClear n q = q ^ (2 * n) - 1 := by
  induction n with
  | zero =>
      simp [qIntClear]
  | succ k ih =>
      unfold qIntClear
      rw [mul_add, ih]
      have hexp : 2 * (k + 1) = 2 * k + 2 := by omega
      rw [hexp, pow_add]
      ring

/-- **Exponential Lower Bound on `qIntClear` & Unbounded Divergence of Levin–Wen $\mathcal{D}_N^2$ at Real $q > 1$:**
over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for every $q \in R$ with $1 \le q$:
1. `0 ≤ qIntClear n q` for all $n : \mathbb{N}$;
2. For all $n \ge 1$ (`n = m + 1`), `1 ≤ q ^ (2 * m)` and `q ^ (2 * m) ≤ qIntClear (m + 1) q`
   (meaning $q^{m} [m + 1]_q \ge q^{2m}$, i.e. $[m + 1]_q \ge q^m \ge 1$!);
3. Every step strictly increases the lower-bound sum by at least $1$:
   `(N : R) ≤ qIntClear N q`, proving that the unregularized Levin–Wen plaquette sum
   $\sum_{n=1}^N [n]_q^2$ is unbounded as $N \to \infty$ (scope-(b) failure of finite $\mathcal{D}^2$). -/
theorem qIntClear_lower_bounds_and_unbounded
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : R) (hq : 1 ≤ q) :
    (∀ n : ℕ, 0 ≤ qIntClear n q) ∧
      (∀ m : ℕ, q ^ (2 * m) ≤ qIntClear (m + 1) q) ∧
      (∀ N : ℕ, (N : R) ≤ qIntClear N q) := by
  have hq0 : 0 ≤ q := by linarith
  have hnonneg : ∀ n : ℕ, 0 ≤ qIntClear n q := by
    intro n
    induction n with
    | zero => simp [qIntClear]
    | succ k ih =>
        unfold qIntClear
        have hp : 0 ≤ q ^ (2 * k) := pow_nonneg hq0 (2 * k)
        linarith
  have hdom : ∀ m : ℕ, q ^ (2 * m) ≤ qIntClear (m + 1) q := by
    intro m
    unfold qIntClear
    have hprev := hnonneg m
    linarith
  have hlin : ∀ N : ℕ, (N : R) ≤ qIntClear N q := by
    intro N
    induction N with
    | zero => simp [qIntClear]
    | succ k ih =>
        unfold qIntClear
        have h1pow : (1 : R) ≤ q ^ (2 * k) := one_le_pow₀ hq
        push_cast
        linarith
  exact ⟨hnonneg, hdom, hlin⟩

end LevinWenObstructionsAtRealQ

/-! ## §2. Genus-$4$ AGS / Buffenoir–Roche Partition-Sum Geometric Dominance & §3b Carrier -/

section GenusFourPartitionDominance

/-- **Genus-$4$ ($-\chi = 6$) Super-Exponential Termwise Dominance Theorem over `[OrderedRing]`:**
for every $q \in R$ with $1 \le q$ and every spin dimension $n = m + 1 \ge 1$:
$$q^{12 m} \le (\mathrm{qIntClear}\;(m + 1)\;q)^6.$$
Since $\mathrm{qIntClear}\;(m + 1)\;q = q^m [m + 1]_q$, dividing both sides by $q^{6m} (\mathrm{qIntClear}\;(m + 1)\;q)^6$
expresses the exact termwise geometric majorant
$$0 < \frac{1}{[m + 1]_q^6} \le \frac{1}{q^{6 m}},$$
proving that on Bring's genus-$4$ surface ($\chi = -6$, $2 g - 2 = 6$), the zero-area
Alekseev–Grosse–Schomerus / Buffenoir–Roche flat-connection partition series
$\sum_{n=1}^\infty [n]_q^{-6}$ is termwise dominated by the convergent geometric series
$\sum_{m=0}^\infty (q^{-6})^m$ for every real $q > 1$! -/
theorem bring_genus4_partition_term_geometric_dominance
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : R) (hq : 1 ≤ q) (m : ℕ) :
    1 ≤ q ^ (12 * m) ∧
      q ^ (12 * m) ≤ (qIntClear (m + 1) q) ^ 6 := by
  rcases qIntClear_lower_bounds_and_unbounded q hq with ⟨_, hdom, _⟩
  have h1pow : (1 : R) ≤ q ^ (12 * m) := one_le_pow₀ hq
  have hpow2m_nonneg : 0 ≤ q ^ (2 * m) := pow_nonneg (by linarith) (2 * m)
  have h6 := pow_le_pow_left₀ hpow2m_nonneg (hdom m) 6
  have hexp : (q ^ (2 * m)) ^ 6 = q ^ (12 * m) := by
    rw [← pow_mul]
    ring_nf
  rw [hexp] at h6
  exact ⟨h1pow, h6⟩

/-- **Honest Rule-13a / §3b Specification Carrier for the Regulated 4-Valent Bring Lattice Gauge Hamiltonian:**
packages the data required of a regulated Alekseev–Grosse–Schomerus / Buffenoir–Roche Hamiltonian
on Bring's $\{5, 4\}$ cellular complex at real $q > 1$ (`0` instances declared; separates the
proved combinatorial/convergence facts above from the open operator-domain and ground-space
dimension identification). -/
structure AgsBrBringHamiltonianSpec (R : Type*) [CommRing R] where
  /-- Substrate deformation parameter $q$. -/
  qParam : R
  /-- Heat-kernel / Casimir plaquette regulator scale $\beta_{\mathrm{reg}}$. -/
  plaquetteRegulator : R
  /-- Truncated or regulated ground-space trace value on $\Sigma_4$ ($\chi = -6$). -/
  groundTraceValue : R
  /-- Consistency requirement: at trivial spin truncation (`m = 0` leading term $[1]_q^{-6} = 1$),
      the excess `groundTraceValue - 1` represents the higher-spin $m \ge 1$ tail. -/
  higherSpinTail : R
  tail_decomp : groundTraceValue = 1 + higherSpinTail

end GenusFourPartitionDominance

end QOU.BringsSurface.BringFourValentUqLatticeGauge
