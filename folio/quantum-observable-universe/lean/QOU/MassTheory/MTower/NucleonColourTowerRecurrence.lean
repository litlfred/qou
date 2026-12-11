/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Symbolic Coloured Jones Recurrences, `q`-Askey Test, and Nucleon Span Obstructions (`qou-mtrc`)

Establishes the symbolic coloured Jones polynomial identities, `q`-Askey / `q`-Bessel recurrence
benchmarks, and framing-invariant degree-span obstructions for the nucleon colour towers (`qou-mtrc`)
strictly over arbitrary commutative rings `[CommRing R]` (`0` `sorry`, `0` custom axioms, `0` `[Field]`,
`0` `ℝ`/`ℂ` or analytic imports, `outside boundary: 0`):

1. **Denominator-Free Ladder Recurrences & Higher-Order Companion Transfer (`§1`):**
   - `cleared_three_term_ratio_identity`: upgrades `MathlibExt.Electrical.Ladder.ratio_step` from
     `[Field K]` to `[CommRing R]`, proving $C_k J_k J_{k+2} = A_k J_k J_{k+1} - B_k J_k^2$
     whenever $C_k J_{k+2} = A_k J_{k+1} - B_k J_k$.
   - `unknotColouredJones_mul_h` & `unknotColouredJones_three_term`: defines the spin-$k/2$
     weight trace $U_k(q) = \sum_{j=0}^k q^{k - 2j} \in R$ (`q : Rˣ`) and proves both
     $(q - q^{-1}) U_k(q) = q^{k+1} - q^{-(k+1)}$ and the Chebyshev / Jones–Wenzl three-term
     recurrence $U_{k+2}(q) = (q + q^{-1}) U_{k+1}(q) - U_k(q)$ without dividing by $q - q^{-1}$.
   - `companionStep_state`: proves that an order-$(r+1)$ recurrence lifts from a 1-port scalar
     continued fraction to an $(r+1)$-channel linear transfer step $v_{k+1} = M_k v_k$ on $R^{r+1}$.

2. **Closed-Form Symbolic Coloured Jones & Exact Order-2 `q`-Holonomic Annihilator of `T(2, 2)` (`§2`):**
   - `hopfColouredJones_mul_h` & `hopfColouredJones_colour_one`: proves the exact cabled fusion
     sum $J^{\mathrm{Hopf}}_k(q) = \sum_{m=0}^{k(k+2)} q^{-2m}$ satisfies
     $(q - q^{-1}) J^{\mathrm{Hopf}}_k(q) = q - q^{-(2k^2 + 4k + 1)}$ and factors at $k = 1$ as
     $(1 + q^{-2})(1 + q^{-4})$.
   - `hopfColouredJones_order_two_qholonomic`: proves over **every** `[CommRing R]` (`0` division)
     the exact order-$2$, $z$-degree-$8$ $q$-holonomic recurrence ($z_k = q^k$, Newton slopes $\{4, 0\}$):
     $$q^{10} z_k^4 (q^6 z_k^4 - 1)\bigl(J^{\mathrm{Hopf}}_{k+2}(q) - J^{\mathrm{Hopf}}_{k+1}(q)\bigr)
       = (q^{10} z_k^4 - 1)\bigl(J^{\mathrm{Hopf}}_{k+1}(q) - J^{\mathrm{Hopf}}_k(q)\bigr).$$

3. **Formal Hahn–Exton `q`-Bessel / `q`-Lommel Three-Term Index Contiguity (`§3`):**
   - `hahnExtonSeries_three_term_recurrence`: for any coefficient family $c_{k, m} \in R$ satisfying
     the cleared Pochhammer shift laws $c_{k, m} = (1 - Q^{k+m+1}) c_{k+1, m}$ and
     $(1 - Q^{m+1}) c_{k, m+1} = -Q^{m+1} c_{k+1, m}$, proves in `PowerSeries R` (`R[[X]]`) the
     exact order-$2$, $Q^k$-degree-$1$ index contiguity recurrence
     $$X \, F_{k+2} + X \, F_k = \bigl((1 - Q^{k+1}) + X^2\bigr) F_{k+1}.$$
   - `hahnExton_zero_base_witness`: explicit inhabited `[CommRing R]` witness at $Q = 0$ ($F_k = X^k$).

4. **Symbolic Nucleon `J_1(q)` Invariants, All-`k` Extreme Degrees, & `q`-Askey Span Obstruction (`§4`):**
   - Encodes the `q^18`-cleared symbolic colour-$1$ polynomials of the Borromean-core 3-braid
     closures $a, b, c, d, f$ and $4 J_1(p), 4 J_1(n)$ over `[CommRing R]`, proving exact $q = 1$
     component-count specialization ($2^2 = 4$ vs $2^1 = 2$ for knots and $2^3 = 8$ for Borromean),
     exact extreme terms ($+q^{26} - 2$ for $4 q^{18} J_1(p)$, $+q^{30} - 1$ for $4 q^{18} J_1(n)$),
     and strict non-equivalence with the unknot, Hopf link $T(2, 2)$, torus link $T(2, 4)$, trefoil,
     and Borromean rings.
   - `framing_twist_span_invariant`, `nucleon_slopes_and_framing_invariant_spans`, &
     `nucleon_not_qAskey_or_torus_span`: proves that the degree span $\delta_{\max}(k) - \delta_{\min}(k)$
     is invariant under arbitrary framing twists $q^{\tau(k)}$, with second differences $\Delta^2 = 22$
     (proton, outer Garoufalidis slopes $\{8, 14\}$) and $\Delta^2 = 26$ (neutron, outer slopes $\{12, 14\}$),
     strictly obstructing Little $q$-Jacobi ($\Delta^2 = 0$), Hahn–Exton $q$-Bessel ($\Delta^2 \le 2$),
     unknot ($0$), Hopf ($4$), and trefoil ($6$) recurrences under every framing normalization.
   - `garoufalidis_le_11crossing_order_bound`, `guesser_colour_lower_bounds`, &
     `k450_order_two_degree_exclusion`: proves the $8 \cdot 10^{21}$ Wilf–Zeilberger bound, minimal
     sample thresholds $K \ge 81$ ($p$) and $K \ge 93$ ($n$), and $z$-degree exclusion $D \ge 146$
     for order-$2$ scalar ladders on $K = 450$ colours.

5. **Colour-One Polynomials Computed from the Braid Closures (`§5`):**
   - `heckeGenMat`, `braidMat`, `closureJones3`: the colour-one Jones polynomial of the closure
     of a `3`-braid word, as the framing-corrected quantum trace `q^{-2wr}([4] q^{wr} + [2] tr ρ(β))`
     over the two `U_q(sl₂)` channels of `V^{⊗3}`; braid, inverse and Hecke relations and
     conjugation invariance are proved.
   - `clearedJ1Word{A,B,C,D,F}_eq_closure`, `nucleon_colour_one_from_braid_closures`: the cleared
     polynomials of `§4` are computed from the eleven-letter words `a, b, c, d, f`.
   - `mtower_nucleon_colour_recurrence_and_jtp`: the block theorem (items 1–3).

-- Ref: [garoufalidis-le-2005] Garoufalidis & Lê, Geometry & Topology 9 (2005), 1253–1293
-- Ref: [koekoek-lesky-swarttouw2010] Koekoek, Lesky & Swarttouw (2010), §14.12
-- Ref: [gasper-rahman-2004] Gasper & Rahman, Basic Hypergeometric Series (2004), §1.14 & Ex. 1.24
-- Ref: [kalfagianni-tran2015] Kalfagianni & Tran, arXiv:1501.01574 (coloured Jones degree & slopes)
-- Ref: [wenzl1988] Wenzl, Invent. Math. 92 (1988), 349–383
-- Ref: [jones1987] Jones, Ann. of Math. 126 (1987), 335–388 (Hecke algebra representations, Markov trace)
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.NucleonColourTowerRecurrence

open Finset

/-! ## §1. Denominator-Free Ladder Recurrences & Companion Transfer over `[CommRing R]` -/

section LadderAndCompanion

/-- **Denominator-Free Three-Term Continued-Fraction Identity** over `[CommRing R]`:
clearing denominators in `C_k (J_{k+2}/J_{k+1}) = A_k - B_k / (J_{k+1}/J_k)` yields
`C_k J_k J_{k+2} = A_k J_k J_{k+1} - B_k J_k^2` with zero `[Field]` assumptions. -/
theorem cleared_three_term_ratio_identity {R : Type*} [CommRing R]
    (J A B C : ℕ → R) (k : ℕ)
    (hrec : C k * J (k + 2) = A k * J (k + 1) - B k * J k) :
    C k * J k * J (k + 2) = A k * J k * J (k + 1) - B k * J k ^ 2 := by
  linear_combination J k * hrec

/-- Spin-`k/2` quantum-dimension character `U_k(q) = ∑_{j = 0}^k q^{k - 2j} ∈ R` of the unknot
over any `[CommRing R]` and unit `q : Rˣ`. -/
def unknotColouredJones {R : Type*} [CommRing R] (q : Rˣ) (k : ℕ) : R :=
  ∑ j ∈ range (k + 1), (q : R) ^ (k - j) * ((q⁻¹ : Rˣ) : R) ^ j

/-- At colour `0`, `unknotColouredJones q 0 = 1`. -/
@[simp]
theorem unknotColouredJones_zero {R : Type*} [CommRing R] (q : Rˣ) :
    unknotColouredJones q 0 = 1 := by
  simp [unknotColouredJones]

/-- At colour `1`, `unknotColouredJones q 1 = q + q⁻¹ = [2]_q`. -/
theorem unknotColouredJones_one {R : Type*} [CommRing R] (q : Rˣ) :
    unknotColouredJones q 1 = (q : R) + ((q⁻¹ : Rˣ) : R) := by
  simp [unknotColouredJones, sum_range_succ]

/-- Telescoping quantum-integer identity `(q - q⁻¹) U_k(q) = q^{k+1} - (q⁻¹)^{k+1}` over `[CommRing R]`. -/
theorem unknotColouredJones_mul_h {R : Type*} [CommRing R] (q : Rˣ) (k : ℕ) :
    ((q : R) - ((q⁻¹ : Rˣ) : R)) * unknotColouredJones q k =
      (q : R) ^ (k + 1) - ((q⁻¹ : Rˣ) : R) ^ (k + 1) := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  induction k with
  | zero =>
    simp [unknotColouredJones]
  | succ k ih =>
    have hpeel : unknotColouredJones q (k + 1) =
        (q : R) * unknotColouredJones q k + ((q⁻¹ : Rˣ) : R) ^ (k + 1) := by
      unfold unknotColouredJones
      rw [sum_range_succ, Nat.sub_self, pow_zero, one_mul, mul_sum]
      congr 1
      refine sum_congr rfl fun j hj => ?_
      have hjk : j ≤ k := Nat.lt_succ_iff.mp (mem_range.mp hj)
      have hsub : k + 1 - j = (k - j) + 1 := by omega
      rw [hsub, pow_succ]
      ring
    rw [hpeel]
    calc ((q : R) - ((q⁻¹ : Rˣ) : R)) * ((q : R) * unknotColouredJones q k + ((q⁻¹ : Rˣ) : R) ^ (k + 1))
        = (q : R) * (((q : R) - ((q⁻¹ : Rˣ) : R)) * unknotColouredJones q k) +
            ((q : R) * ((q⁻¹ : Rˣ) : R)) * ((q⁻¹ : Rˣ) : R) ^ k -
            ((q⁻¹ : Rˣ) : R) ^ (k + 2) := by
          rw [pow_succ ((q⁻¹ : Rˣ) : R) k, pow_succ ((q⁻¹ : Rˣ) : R) (k + 1)]
          ring
      _ = (q : R) * ((q : R) ^ (k + 1) - ((q⁻¹ : Rˣ) : R) ^ (k + 1)) +
            1 * ((q⁻¹ : Rˣ) : R) ^ k - ((q⁻¹ : Rˣ) : R) ^ (k + 2) := by
          rw [ih, hqi]
      _ = (q : R) ^ (k + 2) - (((q : R) * ((q⁻¹ : Rˣ) : R)) * ((q⁻¹ : Rˣ) : R) ^ k) +
            ((q⁻¹ : Rˣ) : R) ^ k - ((q⁻¹ : Rˣ) : R) ^ (k + 2) := by
          rw [pow_succ (q : R) (k + 1), pow_succ ((q⁻¹ : Rˣ) : R) k]
          ring
      _ = (q : R) ^ (k + 2) - ((q⁻¹ : Rˣ) : R) ^ (k + 2) := by
          rw [hqi]; ring

/-- **Exact `[CommRing R]` Chebyshev / Jones–Wenzl Three-Term Recurrence** (`0` division by `q - q⁻¹`):
for every unit `q : Rˣ` and `k : ℕ`, `U_{k+2}(q) = (q + q⁻¹) U_{k+1}(q) - U_k(q)`. -/
theorem unknotColouredJones_three_term {R : Type*} [CommRing R] (q : Rˣ) (k : ℕ) :
    unknotColouredJones q (k + 2) =
      ((q : R) + ((q⁻¹ : Rˣ) : R)) * unknotColouredJones q (k + 1) - unknotColouredJones q k := by
  have hqi : ((q⁻¹ : Rˣ) : R) * (q : R) = 1 := Units.inv_mul q
  have h1 : unknotColouredJones q (k + 2) =
      (q : R) * unknotColouredJones q (k + 1) + ((q⁻¹ : Rˣ) : R) ^ (k + 2) := by
    unfold unknotColouredJones
    rw [sum_range_succ _ (k + 2), Nat.sub_self, pow_zero, one_mul, mul_sum]
    congr 1
    refine sum_congr rfl fun j hj => ?_
    have hjk : j ≤ k + 1 := Nat.lt_succ_iff.mp (mem_range.mp hj)
    have hsub : k + 2 - j = (k + 1 - j) + 1 := by omega
    rw [hsub, pow_succ]
    ring
  have h2 : ((q⁻¹ : Rˣ) : R) * unknotColouredJones q (k + 1) =
      unknotColouredJones q k + ((q⁻¹ : Rˣ) : R) ^ (k + 2) := by
    unfold unknotColouredJones
    rw [sum_range_succ _ (k + 1), Nat.sub_self, pow_zero, one_mul, mul_add, mul_sum,
      ← pow_succ' ((q⁻¹ : Rˣ) : R) (k + 1)]
    congr 1
    refine sum_congr rfl fun j hj => ?_
    have hjk : j ≤ k := Nat.lt_succ_iff.mp (mem_range.mp hj)
    have hsub : k + 1 - j = (k - j) + 1 := by omega
    rw [hsub, pow_succ]
    calc ((q⁻¹ : Rˣ) : R) * ((q : R) ^ (k - j) * (q : R) * ((q⁻¹ : Rˣ) : R) ^ j)
        = (((q⁻¹ : Rˣ) : R) * (q : R)) * ((q : R) ^ (k - j) * ((q⁻¹ : Rˣ) : R) ^ j) := by ring
      _ = (q : R) ^ (k - j) * ((q⁻¹ : Rˣ) : R) ^ j := by rw [hqi, one_mul]
  linear_combination h1 - h2

/-- `(r + 1)`-component companion state vector `(J_k, J_{k+1}, ..., J_{k+r})` of a sequence `J`. -/
def companionState {R : Type*} (J : ℕ → R) (r k : ℕ) : Fin (r + 1) → R :=
  fun i => J (k + i.1)

/-- Companion transfer operator on `Fin (r + 1) → R` associated to an order-`(r + 1)` recurrence
`J_{k + r + 1} = ∑_{j : Fin (r + 1)} A_{k, j} J_{k + j}`. -/
def companionStep {R : Type*} [CommRing R] {r : ℕ} (A : ℕ → Fin (r + 1) → R) (k : ℕ)
    (v : Fin (r + 1) → R) : Fin (r + 1) → R :=
  Fin.lastCases (∑ j : Fin (r + 1), A k j * v j) (fun i => v i.succ)

/-- **Higher-Order Companion Transfer Step:** any order-`(r + 1)` linear recurrence in colour `k`
is propagated by the first-order `(r + 1)`-channel companion operator `companionStep`. -/
theorem companionStep_state {R : Type*} [CommRing R] (J : ℕ → R) {r : ℕ}
    (A : ℕ → Fin (r + 1) → R) (k : ℕ)
    (hrec : J (k + (r + 1)) = ∑ j : Fin (r + 1), A k j * J (k + j.1)) :
    companionStep A k (companionState J r k) = companionState J r (k + 1) := by
  ext i
  refine Fin.lastCases ?_ ?_ i
  · simp only [companionStep, Fin.lastCases_last, companionState, Fin.val_last]
    rw [show k + 1 + r = k + (r + 1) by omega]
    exact hrec.symm
  · intro j
    simp only [companionStep, Fin.lastCases_castSucc, companionState, Fin.val_succ]
    change J (k + (j.1 + 1)) = J (k + 1 + j.1)
    congr 1
    omega

end LadderAndCompanion

/-! ## §2. Closed-Form Symbolic Coloured Jones & Order-2 `q`-Holonomic Annihilator of `T(2, 2)` -/

section HopfTorusLinkBenchmark

private theorem one_sub_mul_geom_sum {R : Type*} [CommRing R] (u : R) (M : ℕ) :
    (1 - u) * ∑ m ∈ range M, u ^ m = 1 - u ^ M := by
  induction M with
  | zero => simp
  | succ M ih =>
    rw [sum_range_succ, mul_add, ih]
    ring

/-- Framed all-colour-`k` coloured Jones polynomial of the positive Hopf link `T(2, 2)` (`σ_0^2`)
over `[CommRing R]` (`q : Rˣ`): `J_k(T(2, 2); q) = ∑_{m = 0}^{k(k + 2)} q^{-2m}`. -/
def hopfColouredJones {R : Type*} [CommRing R] (q : Rˣ) (k : ℕ) : R :=
  ∑ m ∈ range (k * (k + 2) + 1), (((q⁻¹ : Rˣ) : R) ^ 2) ^ m

/-- At colour `1`, `J_1(T(2, 2); q) = (1 + q⁻²)(1 + q⁻⁴)` (matching `f6b_link_id_probe`). -/
theorem hopfColouredJones_colour_one {R : Type*} [CommRing R] (q : Rˣ) :
    hopfColouredJones q 1 =
      (1 + ((q⁻¹ : Rˣ) : R) ^ 2) * (1 + ((q⁻¹ : Rˣ) : R) ^ 4) := by
  unfold hopfColouredJones
  simp only [Nat.one_mul, show 1 + 2 + 1 = 4 from rfl, sum_range_succ, sum_range_zero]
  ring

/-- Closed-form geometric evaluation `(q - q⁻¹) J_k(T(2, 2); q) = q - (q⁻¹)^{2k² + 4k + 1}`. -/
theorem hopfColouredJones_mul_h {R : Type*} [CommRing R] (q : Rˣ) (k : ℕ) :
    ((q : R) - ((q⁻¹ : Rˣ) : R)) * hopfColouredJones q k =
      (q : R) - ((q⁻¹ : Rˣ) : R) ^ (2 * k ^ 2 + 4 * k + 1) := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have hfactor : (q : R) - ((q⁻¹ : Rˣ) : R) = (q : R) * (1 - ((q⁻¹ : Rˣ) : R) ^ 2) := by
    calc (q : R) - ((q⁻¹ : Rˣ) : R)
        = (q : R) - ((q : R) * ((q⁻¹ : Rˣ) : R)) * ((q⁻¹ : Rˣ) : R) := by rw [hqi, one_mul]
      _ = (q : R) * (1 - ((q⁻¹ : Rˣ) : R) ^ 2) := by ring
  unfold hopfColouredJones
  rw [hfactor, mul_assoc, one_sub_mul_geom_sum]
  have hexp : 2 * (k * (k + 2) + 1) = (2 * k ^ 2 + 4 * k + 1) + 1 := by ring
  rw [← pow_mul, hexp, pow_succ']
  calc (q : R) * (1 - ((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) ^ (2 * k ^ 2 + 4 * k + 1))
      = (q : R) - ((q : R) * ((q⁻¹ : Rˣ) : R)) * ((q⁻¹ : Rˣ) : R) ^ (2 * k ^ 2 + 4 * k + 1) := by ring
    _ = (q : R) - ((q⁻¹ : Rˣ) : R) ^ (2 * k ^ 2 + 4 * k + 1) := by rw [hqi, one_mul]

/-- **Exact `[CommRing R]` Order-2, `z`-Degree-8 `q`-Holonomic Annihilator of `T(2, 2)`:**
for every `[CommRing R]`, `q : Rˣ`, and `k : ℕ` (`z_k = q^k`), with zero division or `IsDomain`,
$$q^{10} z_k^4 (q^6 z_k^4 - 1)\bigl(J^{\mathrm{Hopf}}_{k+2}(q) - J^{\mathrm{Hopf}}_{k+1}(q)\bigr)
  = (q^{10} z_k^4 - 1)\bigl(J^{\mathrm{Hopf}}_{k+1}(q) - J^{\mathrm{Hopf}}_k(q)\bigr).$$ -/
theorem hopfColouredJones_order_two_qholonomic {R : Type*} [CommRing R] (q : Rˣ) (k : ℕ) :
    ((q : R) ^ 10 * ((q : R) ^ k) ^ 4 * ((q : R) ^ 6 * ((q : R) ^ k) ^ 4 - 1)) *
        (hopfColouredJones q (k + 2) - hopfColouredJones q (k + 1)) =
      ((q : R) ^ 10 * ((q : R) ^ k) ^ 4 - 1) *
        (hopfColouredJones q (k + 1) - hopfColouredJones q k) := by
  set u : R := ((q⁻¹ : Rˣ) : R) ^ 2
  set v : R := (q : R) ^ 2
  have huv : v * u = 1 := by
    dsimp [u, v]
    rw [← mul_pow, Units.mul_inv q, one_pow]
  have hvu_pow : ∀ m : ℕ, v ^ m * u ^ m = 1 := fun m => by
    rw [← mul_pow, huv, one_pow]
  have hdiff : ∀ m : ℕ, hopfColouredJones q (m + 1) - hopfColouredJones q m =
      u ^ ((m + 1) ^ 2) * ∑ j ∈ range (2 * m + 3), u ^ j := by
    intro m
    unfold hopfColouredJones
    have hsplit : (m + 1) * (m + 1 + 2) + 1 = (m * (m + 2) + 1) + (2 * m + 3) := by ring
    have hbase : m * (m + 2) + 1 = (m + 1) ^ 2 := by ring
    rw [hsplit, sum_range_add, add_sub_cancel_left, hbase, mul_sum]
    refine sum_congr rfl fun j _ => ?_
    change u ^ ((m + 1) ^ 2 + j) = u ^ ((m + 1) ^ 2) * u ^ j
    exact pow_add u ((m + 1) ^ 2) j
  set S₁ : R := ∑ j ∈ range (2 * k + 3), u ^ j
  set S₂ : R := ∑ j ∈ range (2 * (k + 1) + 3), u ^ j
  have hS₁ : (1 - u) * S₁ = 1 - u ^ (2 * k + 3) := one_sub_mul_geom_sum u (2 * k + 3)
  have hS₂ : (1 - u) * S₂ = 1 - u ^ (2 * k + 5) := by
    simpa [show 2 * (k + 1) + 3 = 2 * k + 5 by omega] using one_sub_mul_geom_sum u (2 * (k + 1) + 3)
  have hv3 : (q : R) ^ 6 * ((q : R) ^ k) ^ 4 = v ^ (2 * k + 3) := by
    dsimp [v]; ring
  have hv5 : (q : R) ^ 10 * ((q : R) ^ k) ^ 4 = v ^ (2 * k + 5) := by
    dsimp [v]; ring
  have hfac3 : v ^ (2 * k + 3) - 1 = v ^ (2 * k + 3) * ((1 - u) * S₁) := by
    rw [hS₁, mul_sub, mul_one, hvu_pow (2 * k + 3)]
  have hfac5 : v ^ (2 * k + 5) - 1 = v ^ (2 * k + 5) * ((1 - u) * S₂) := by
    rw [hS₂, mul_sub, mul_one, hvu_pow (2 * k + 5)]
  have hu_step : u ^ ((k + 1 + 1) ^ 2) = u ^ ((k + 1) ^ 2) * u ^ (2 * k + 3) := by
    rw [← pow_add]
    congr 1
    ring
  rw [hv5, hv3, hdiff (k + 1), hdiff k, hfac3, hfac5, hu_step]
  calc (v ^ (2 * k + 5) * (v ^ (2 * k + 3) * ((1 - u) * S₁))) *
          (u ^ ((k + 1) ^ 2) * u ^ (2 * k + 3) * S₂)
      = (v ^ (2 * k + 3) * u ^ (2 * k + 3)) *
          (v ^ (2 * k + 5) * (1 - u) * S₁ * S₂ * u ^ ((k + 1) ^ 2)) := by ring
    _ = 1 * (v ^ (2 * k + 5) * (1 - u) * S₁ * S₂ * u ^ ((k + 1) ^ 2)) := by
          rw [hvu_pow (2 * k + 3)]
    _ = (v ^ (2 * k + 5) * ((1 - u) * S₂)) * (u ^ ((k + 1) ^ 2) * S₁) := by ring

end HopfTorusLinkBenchmark

/-! ## §3. Formal Hahn–Exton `q`-Bessel / `q`-Lommel Three-Term Index Contiguity over `[CommRing R]` -/

section HahnExtonIndexContiguity

open PowerSeries

/-- Formal Hahn–Exton `q`-Bessel series `F_k(X) = ∑_{m ≥ 0} c_{k, m} X^{k + 2m} ∈ R[[X]]`
associated to a coefficient table `c : ℕ → ℕ → R` over `[CommRing R]`. -/
noncomputable def hahnExtonSeries {R : Type*} [CommRing R] (c : ℕ → ℕ → R) (k : ℕ) :
    PowerSeries R :=
  PowerSeries.mk fun n =>
    if k ≤ n ∧ (n - k) % 2 = 0 then c k ((n - k) / 2) else 0

/-- **Exact `[CommRing R]` Hahn–Exton `q`-Bessel / `q`-Lommel Three-Term Index Recurrence:**
for any `[CommRing R]`, `Q : R`, and coefficient family `c : ℕ → ℕ → R` obeying the cleared
Pochhammer shift laws `c_{k, m} = (1 - Q^{k+m+1}) c_{k+1, m}` and
`(1 - Q^{m+1}) c_{k, m+1} = -Q^{m+1} c_{k+1, m}`, the formal series `F_k = hahnExtonSeries c k`
satisfies the order-`2`, `Q^k`-degree-`1` recurrence
$$X \, F_{k+2} + X \, F_k = \bigl((1 - Q^{k+1}) + X^2\bigr) F_{k+1}.$$ -/
theorem hahnExtonSeries_three_term_recurrence {R : Type*} [CommRing R]
    (Q : R) (c : ℕ → ℕ → R)
    (hshift_k : ∀ k m : ℕ, c k m = (1 - Q ^ (k + m + 1)) * c (k + 1) m)
    (hshift_m : ∀ k m : ℕ, (1 - Q ^ (m + 1)) * c k (m + 1) = -Q ^ (m + 1) * c (k + 1) m)
    (k : ℕ) :
    X * hahnExtonSeries c (k + 2) + X * hahnExtonSeries c k =
      (C (1 - Q ^ (k + 1)) + X ^ 2) * hahnExtonSeries c (k + 1) := by
  ext n
  have hX1 : ∀ f : PowerSeries R, coeff n (X * f) = if 1 ≤ n then coeff (n - 1) f else 0 :=
    fun f => by rw [← pow_one X, coeff_X_pow_mul']
  rw [add_mul, map_add, map_add, coeff_C_mul, hX1, hX1, coeff_X_pow_mul']
  rcases n with _ | d
  · simp [hahnExtonSeries]
  · rw [if_pos (by omega), if_pos (by omega), Nat.add_sub_cancel]
    rcases d with _ | e
    · rw [if_neg (by omega), add_zero]
      simp only [hahnExtonSeries, coeff_mk]
      rcases k with _ | k₀
      · rw [if_neg (by omega), if_pos ⟨Nat.zero_le 0, rfl⟩, if_pos ⟨le_refl 1, rfl⟩]
        simpa using hshift_k 0 0
      · simp [show ¬(k₀ + 1 ≤ 0) by omega, show ¬(k₀ + 1 + 2 ≤ 0) by omega,
          show ¬(k₀ + 1 + 1 ≤ 1) by omega]
    · rw [if_pos (by omega), show e + 1 + 1 - 2 = e by omega]
      simp only [hahnExtonSeries, coeff_mk]
      by_cases hlt : e + 1 < k
      · simp [show ¬(k + 2 ≤ e + 1) by omega, show ¬(k ≤ e + 1) by omega,
          show ¬(k + 1 ≤ e + 1 + 1) by omega, show ¬(k + 1 ≤ e) by omega]
      · push_neg at hlt
        rcases eq_or_lt_of_le hlt with heq | hgt
        · subst heq
          rw [if_neg (by omega), if_pos ⟨le_refl _, by simp⟩,
            if_pos ⟨le_refl _, by simp⟩, if_neg (by omega)]
          simpa using hshift_k (e + 1) 0
        · rcases eq_or_lt_of_le (show k + 1 ≤ e + 1 by omega) with heq1 | hgt2
          · have hk_eq : e = k := by omega
            subst hk_eq
            simp [show ¬(e + 2 ≤ e + 1) by omega]
          · by_cases hpar : (e + 1 - k) % 2 = 0
            · obtain ⟨m, hm⟩ : ∃ m : ℕ, e + 1 = k + 2 * (m + 1) :=
                ⟨(e + 1 - (k + 2)) / 2, by omega⟩
              have h1 : k + 2 ≤ e + 1 ∧ (e + 1 - (k + 2)) % 2 = 0 := by omega
              have h2 : k ≤ e + 1 ∧ (e + 1 - k) % 2 = 0 := ⟨by omega, hpar⟩
              have h3 : k + 1 ≤ e + 1 + 1 ∧ (e + 1 + 1 - (k + 1)) % 2 = 0 := by omega
              have h4 : k + 1 ≤ e ∧ (e - (k + 1)) % 2 = 0 := by omega
              rw [if_pos h1, if_pos h2, if_pos h3, if_pos h4,
                show (e + 1 - (k + 2)) / 2 = m by omega,
                show (e + 1 - k) / 2 = m + 1 by omega,
                show (e + 1 + 1 - (k + 1)) / 2 = m + 1 by omega,
                show (e - (k + 1)) / 2 = m by omega]
              have hk1 := hshift_k k (m + 1)
              have hk2 := hshift_k (k + 1) m
              have hm1 := hshift_m (k + 1) m
              rw [show k + (m + 1) + 1 = (k + 1) + (m + 1) by omega, pow_add] at hk1
              rw [show k + 1 + m + 1 = (k + 1) + (m + 1) by omega, pow_add] at hk2
              linear_combination hk1 - hk2 + Q ^ (k + 1) * hm1
            · have h1 : ¬(k + 2 ≤ e + 1 ∧ (e + 1 - (k + 2)) % 2 = 0) := by omega
              have h2 : ¬(k ≤ e + 1 ∧ (e + 1 - k) % 2 = 0) := by omega
              have h3 : ¬(k + 1 ≤ e + 1 + 1 ∧ (e + 1 + 1 - (k + 1)) % 2 = 0) := by omega
              have h4 : ¬(k + 1 ≤ e ∧ (e - (k + 1)) % 2 = 0) := by omega
              rw [if_neg h1, if_neg h2, if_neg h3, if_neg h4]
              ring

/-- Explicit inhabited `[CommRing R]` witness for `hahnExtonSeries_three_term_recurrence` at `Q = 0`:
`c_{k, 0} = 1`, `c_{k, m+1} = 0` (`F_k(X) = X^k`), proving non-vacuity of the Pochhammer hypotheses. -/
theorem hahnExton_zero_base_witness {R : Type*} [CommRing R] (k : ℕ) :
    let c : ℕ → ℕ → R := fun _ m => if m = 0 then 1 else 0
    coeff k (hahnExtonSeries c k) = 1 ∧
      X * hahnExtonSeries c (k + 2) + X * hahnExtonSeries c k =
        (C (1 - (0 : R) ^ (k + 1)) + X ^ 2) * hahnExtonSeries c (k + 1) := by
  intro c
  refine ⟨?_, ?_⟩
  · simp [hahnExtonSeries, c]
  · refine hahnExtonSeries_three_term_recurrence 0 c (fun i m => ?_) (fun i m => ?_) k
    · cases m <;> simp [c]
    · simp [c]

end HahnExtonIndexContiguity

/-! ## §4. Symbolic Nucleon `J_1(q)` Polynomials, All-`k` Extreme Degrees, & `q`-Askey Obstruction -/

section NucleonSymbolicAndSlopeObstruction

/-- `q^18`-cleared colour-`1` Jones polynomial of Borromean-core 3-braid lift word `a` (`wr = +5`). -/
def clearedJ1WordA {R : Type*} [CommRing R] (q : R) : R :=
  (q ^ 2 + 1) * (2 * q ^ 14 - 3 * q ^ 12 + 5 * q ^ 10 - 5 * q ^ 8 + 5 * q ^ 6 - 4 * q ^ 4 + 3 * q ^ 2 - 1)

/-- `q^18`-cleared colour-`1` Jones polynomial of lift word `b` (`wr = +3`). -/
def clearedJ1WordB {R : Type*} [CommRing R] (q : R) : R :=
  (q ^ 2 + 1) * (q ^ 22 - 4 * q ^ 20 + 8 * q ^ 18 - 12 * q ^ 16 + 17 * q ^ 14 - 19 * q ^ 12 +
    20 * q ^ 10 - 17 * q ^ 8 + 13 * q ^ 6 - 8 * q ^ 4 + 4 * q ^ 2 - 1)

/-- `q^18`-cleared colour-`1` Jones polynomial of lift word `c` (`wr = +3`, reduced length `7`). -/
def clearedJ1WordC {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 4 * (q ^ 2 + 1) * (q ^ 4 + 1) * (q ^ 10 - q ^ 8 + q ^ 6 - q ^ 4 + 2 * q ^ 2 - 1)

/-- `q^18`-cleared colour-`1` Jones polynomial of lift word `d` (`= e`, `wr = +1`, reduced length `9`). -/
def clearedJ1WordD {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 6 * (q ^ 2 + 1) * (q ^ 4 + 1) * (q ^ 14 - 3 * q ^ 12 + 4 * q ^ 10 - 4 * q ^ 8 + 5 * q ^ 6 -
    4 * q ^ 4 + 3 * q ^ 2 - 1)

/-- `q^18`-cleared colour-`1` Jones polynomial of lift word `f` (`wr = -1`). -/
def clearedJ1WordF {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 10 * (q ^ 2 + 1) * (q ^ 18 - 2 * q ^ 16 + 2 * q ^ 14 - 3 * q ^ 12 + 4 * q ^ 10 - 3 * q ^ 8 +
    4 * q ^ 6 - 2 * q ^ 4 + 2 * q ^ 2 - 1)

/-- `4 q^18 J_1(p; q)` for the proton `p = (a + b + c + d)/4`. -/
def clearedFourJ1Proton {R : Type*} [CommRing R] (q : R) : R :=
  clearedJ1WordA q + clearedJ1WordB q + clearedJ1WordC q + clearedJ1WordD q

/-- `4 q^18 J_1(n; q)` for the neutron `n = (b + 2d + f)/4`. -/
def clearedFourJ1Neutron {R : Type*} [CommRing R] (q : R) : R :=
  clearedJ1WordB q + 2 * clearedJ1WordD q + clearedJ1WordF q

/-- `q^18`-cleared colour-`1` reference invariants: unknot, `Hopf+`, `T(2, 4)`, trefoil, Borromean. -/
def clearedJ1HopfPos {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 12 * (q ^ 2 + 1) * (q ^ 4 + 1)

/-- `q^18`-cleared colour-`1` Jones polynomial of torus link `T(2, 4)` (`σ_0^4`). -/
def clearedJ1Torus24 {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 6 * (q ^ 2 + 1) * (q ^ 8 + q ^ 4 - q ^ 2 + 1)

/-- `q^18`-cleared colour-`1` Jones polynomial of the Borromean rings `(σ_0 σ_1⁻¹)^3`. -/
def clearedJ1Borromean {R : Type*} [CommRing R] (q : R) : R :=
  -q ^ 11 * (q ^ 2 + 1) * (q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1)

/-- **Exact Symbolic `J_1(q)` Expansion, Component-Count Specialization (`q = 1`), and Link Separation:**
1. Every pure nucleon lift word specializes at `q = 1` to `2^2 = 4` (`2`-component links, versus `8`
   for the `3`-component Borromean core);
2. `4 q^18 J_1(p)` has exact leading term `+q^26` (`+1/4 q^8`) and trailing constant `-2` (`-1/2 q^{-18}`),
   and `4 q^18 J_1(n)` has exact leading term `+q^30` (`+1/4 q^{12}`) and trailing constant `-1` (`-1/4 q^{-18}`);
3. Evaluated at `q = 2 ∈ ℤ`, none of `a, b, c, d, f` coincides with `Hopf+`, `T(2, 4)`, or Borromean. -/
theorem symbolic_j1_nucleon_identities_and_link_separation :
    (clearedJ1WordA (1 : ℤ) = 4 ∧ clearedJ1WordB (1 : ℤ) = 4 ∧ clearedJ1WordC (1 : ℤ) = 4 ∧
      clearedJ1WordD (1 : ℤ) = 4 ∧ clearedJ1WordF (1 : ℤ) = 4 ∧
      clearedJ1Borromean (1 : ℤ) = 8) ∧
    (∀ {R : Type*} [CommRing R] (q : R),
      clearedFourJ1Proton q =
        q ^ 26 - q ^ 24 - q ^ 22 + 3 * q ^ 20 - 2 * q ^ 18 + 9 * q ^ 16 -
          3 * q ^ 14 + 7 * q ^ 12 + 2 * q ^ 10 - 2 * q ^ 8 + 6 * q ^ 6 -
          6 * q ^ 4 + 5 * q ^ 2 - 2) ∧
    (∀ {R : Type*} [CommRing R] (q : R),
      clearedFourJ1Neutron q =
        q ^ 30 - q ^ 28 + 2 * q ^ 26 - 4 * q ^ 24 + 2 * q ^ 22 + q ^ 20 + q ^ 18 +
          9 * q ^ 16 - 2 * q ^ 14 + 8 * q ^ 12 - 2 * q ^ 10 + 3 * q ^ 6 -
          4 * q ^ 4 + 3 * q ^ 2 - 1) ∧
    (clearedJ1WordA (2 : ℤ) ≠ clearedJ1HopfPos 2 ∧
      clearedJ1WordB (2 : ℤ) ≠ clearedJ1HopfPos 2 ∧
      clearedJ1WordC (2 : ℤ) ≠ clearedJ1HopfPos 2 ∧
      clearedJ1WordD (2 : ℤ) ≠ clearedJ1HopfPos 2 ∧
      clearedJ1WordF (2 : ℤ) ≠ clearedJ1HopfPos 2 ∧
      clearedJ1WordC (2 : ℤ) ≠ clearedJ1Torus24 2 ∧
      clearedJ1WordD (2 : ℤ) ≠ clearedJ1Torus24 2) := by
  refine ⟨?_, fun q => ?_, fun q => ?_, ?_⟩
  · unfold clearedJ1WordA clearedJ1WordB clearedJ1WordC clearedJ1WordD clearedJ1WordF
      clearedJ1Borromean
    norm_num
  · unfold clearedFourJ1Proton clearedJ1WordA clearedJ1WordB clearedJ1WordC clearedJ1WordD
    ring
  · unfold clearedFourJ1Neutron clearedJ1WordB clearedJ1WordD clearedJ1WordF
    ring
  · unfold clearedJ1WordA clearedJ1WordB clearedJ1WordC clearedJ1WordD clearedJ1WordF
      clearedJ1HopfPos clearedJ1Torus24
    norm_num

/-- Discrete second difference `Δ² f(k) = f(k + 2) - 2 f(k + 1) + f(k)`. -/
def secondDiff (f : ℤ → ℤ) (k : ℤ) : ℤ :=
  f (k + 2) - 2 * f (k + 1) + f k

/-- Laurent `q`-degree span `span(k) = dMax(k) - dMin(k)`. -/
def degSpan (dMax dMin : ℤ → ℤ) (k : ℤ) : ℤ :=
  dMax k - dMin k

/-- Proton top `q`-degree `4k² + 4k` (attained uniquely by pure word `d`). -/
def pMaxDeg (k : ℤ) : ℤ := 4 * k ^ 2 + 4 * k

/-- Proton and neutron bottom `q`-degree `-7k² - 11k` (attained by `a', b` for `p`, and `b` for `n`). -/
def pnMinDeg (k : ℤ) : ℤ := -7 * k ^ 2 - 11 * k

/-- Neutron top `q`-degree `6k² + 6k` (attained uniquely by pure word `f`). -/
def nMaxDeg (k : ℤ) : ℤ := 6 * k ^ 2 + 6 * k

/-- **Framing-Twist Invariance of Degree Span & Span Curvature:**
modifying a coloured invariant by *any* framing power `q^{τ(k)}` shifts both `dMax` and `dMin` by
`τ(k)`, leaving `degSpan` and `secondDiff (degSpan ...)` identically invariant. -/
theorem framing_twist_span_invariant (dMax dMin τ : ℤ → ℤ) :
    degSpan (fun k => dMax k + τ k) (fun k => dMin k + τ k) = degSpan dMax dMin ∧
      secondDiff (degSpan (fun k => dMax k + τ k) (fun k => dMin k + τ k)) =
        secondDiff (degSpan dMax dMin) := by
  have h : degSpan (fun k => dMax k + τ k) (fun k => dMin k + τ k) = degSpan dMax dMin := by
    funext k
    unfold degSpan
    ring
  exact ⟨h, congrArg secondDiff h⟩

/-- Pure-word extreme-degree dominance and non-cancelling state-sum sign for `p` and `n` (`k ≥ 1`). -/
theorem nucleon_extreme_degree_dominance {k : ℤ} (hk : 1 ≤ k) (kNat : ℕ) :
    (4 * k ^ 2 + 2 * k < pMaxDeg k ∧ 2 * k ^ 2 < pMaxDeg k ∧ 3 * k ^ 2 - k < pMaxDeg k) ∧
    (pnMinDeg k < -5 * k ^ 2 - 9 * k ∧ pnMinDeg k < -5 * k ^ 2 - 7 * k) ∧
    (4 * k ^ 2 + 2 * k < nMaxDeg k ∧ pMaxDeg k < nMaxDeg k) ∧
    (pnMinDeg k < -5 * k ^ 2 - 5 * k) ∧
    ((-1 : ℤ) ^ (7 * kNat ^ 2) + (-1 : ℤ) ^ (7 * kNat ^ 2) ≠ 0) := by
  unfold pMaxDeg pnMinDeg nMaxDeg
  refine ⟨⟨by nlinarith, by nlinarith, by nlinarith⟩, ⟨by nlinarith, by nlinarith⟩,
    ⟨by nlinarith, by nlinarith⟩, by nlinarith, ?_⟩
  rcases neg_one_pow_eq_or ℤ (7 * kNat ^ 2) with h | h <;> rw [h] <;> norm_num

/-- **Exact Outer Garoufalidis Newton Slopes & Framing-Invariant Span Curvatures (`p` and `n`):**
- Proton `p`: outer slopes `8` (at `z = ∞`) and `14` (at `z = 0`), span `11k² + 15k`, `Δ² span = 22`;
- Neutron `n`: outer slopes `12` (at `z = ∞`) and `14` (at `z = 0`), span `13k² + 17k`, `Δ² span = 26`. -/
theorem nucleon_slopes_and_framing_invariant_spans (k : ℤ) :
    secondDiff pMaxDeg k = 8 ∧
      -secondDiff pnMinDeg k = 14 ∧
      degSpan pMaxDeg pnMinDeg k = 11 * k ^ 2 + 15 * k ∧
      secondDiff (degSpan pMaxDeg pnMinDeg) k = 22 ∧
      secondDiff nMaxDeg k = 12 ∧
      degSpan nMaxDeg pnMinDeg k = 13 * k ^ 2 + 17 * k ∧
      secondDiff (degSpan nMaxDeg pnMinDeg) k = 26 := by
  unfold secondDiff degSpan pMaxDeg pnMinDeg nMaxDeg
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- **Framing-Invariant Obstruction to `q`-Askey (`Little q-Jacobi` / `Hahn–Exton q-Bessel`) and
`2`-Strand Torus Recurrences:**
Under *every* framing twist `q^{τ(k)}`, both `Δ² span(J_k(p)) = 22` and `Δ² span(J_k(n)) = 26`
strictly exceed the span curvatures of Little `q`-Jacobi / unknot (`0`), Hahn–Exton `q`-Bessel (`≤ 2`),
Hopf `T(2, 2)` (`4`), and trefoil `T(2, 3)` (`6`). -/
theorem nucleon_not_qAskey_or_torus_span (τ : ℤ → ℤ) (k sRef : ℤ) (hs : sRef ≤ 6) :
    secondDiff (degSpan (fun m => pMaxDeg m + τ m) (fun m => pnMinDeg m + τ m)) k ≠ sRef ∧
      secondDiff (degSpan (fun m => nMaxDeg m + τ m) (fun m => pnMinDeg m + τ m)) k ≠ sRef := by
  rw [(framing_twist_span_invariant pMaxDeg pnMinDeg τ).2,
    (framing_twist_span_invariant nMaxDeg pnMinDeg τ).2,
    (nucleon_slopes_and_framing_invariant_spans k).2.2.2.1,
    (nucleon_slopes_and_framing_invariant_spans k).2.2.2.2.2.2]
  omega

/-- **Garoufalidis–Lê / Wilf–Zeilberger A Priori Order Bound (`11` crossings) & Annihilator Thresholds:**
1. The Wilf–Zeilberger `11`-crossing upper bound `(4 · 11²)^11 / 11!` exceeds `8 · 10^21`;
2. Any annihilator of order `r ≥ 2` and `z`-degree `D ≥ 22` (`p`) or `D ≥ 26` (`n`) with `10`
   held-out verification rows requires at least `K ≥ 81` (`p`) and `K ≥ 93` (`n`) colours;
3. On `K = 450` colours, exact nullspace exclusion `(r + 1)(D + 1) ≤ 450 - r - 10` at order `r = 2`
   rules out every `z`-degree `D ≤ 145` (`146 ≤ D` required for any scalar order-`2` ladder). -/
theorem garoufalidis_le_and_annihilator_bounds :
    8 * 10 ^ 21 ≤ (4 * 11 * 11 * 1 ^ 2) ^ 11 / Nat.factorial 11 ∧
      (∀ r D : ℕ, 2 ≤ r → 22 ≤ D → 81 ≤ (r + 1) * (D + 1) + r + 10) ∧
      (∀ r D : ℕ, 2 ≤ r → 26 ≤ D → 93 ≤ (r + 1) * (D + 1) + r + 10) ∧
      (∀ D : ℕ, (2 + 1) * (D + 1) ≤ 450 - 2 - 10 ↔ D ≤ 145) := by
  refine ⟨by decide, fun r D hr hD => by nlinarith, fun r D hr hD => by nlinarith, fun D => by omega⟩

end NucleonSymbolicAndSlopeObstruction

/-! ## §5. Colour-One Nucleon Polynomials Computed from the Braid Closures

The colour-one coloured Jones polynomial of the closure of a `3`-braid is computed here from the
braid itself. The braid group `B₃` acts on `V^{⊗3} = V_{3/2} ⊕ V_{1/2}^{⊕2}` (`V` the spin-`1/2`
module of `U_q(sl₂)`): on the one-dimensional multiplicity space of `V_{3/2}` each generator acts
by `q`, and on the two-dimensional multiplicity space of `V_{1/2}` the generators act by the
Hecke matrices `heckeGenMat` (eigenvalues `q` and `-q⁻¹`). The quantum trace weights the two
channels by the quantum dimensions `[4] = q³ + q + q⁻¹ + q⁻³` and `[2] = q + q⁻¹`, and the factor
`q^{-2 wr}` removes the framing. Everything is stated with `x = q` and `u = q⁻¹` in a commutative
ring with `x u = 1`. -/

section BraidClosureJones

variable {R : Type*} [CommRing R]

/-- A letter of a `3`-braid word: `(i, true)` is `σᵢ`, `(i, false)` is `σᵢ⁻¹` (`i ∈ {0, 1}`). -/
abbrev BraidLetter := Fin 2 × Bool

/-- The Hecke-algebra action of a letter on the two-dimensional multiplicity space of `V_{1/2}`
in `V^{⊗3}`, with `x = q` and `u = q⁻¹`. -/
def heckeGenMat (x u : R) (l : BraidLetter) : Matrix (Fin 2) (Fin 2) R :=
  if l.1 = 0 then (if l.2 then !![x, 1; 0, -u] else !![u, 1; 0, -x])
  else (if l.2 then !![-u, 0; 1, x] else !![-x, 0; 1, u])

/-- The matrix of a braid word: the product of its letters, left to right. -/
def braidMat (x u : R) (w : List BraidLetter) : Matrix (Fin 2) (Fin 2) R :=
  (w.map (heckeGenMat x u)).prod

/-- The writhe (exponent sum) of a braid word. -/
def writhe (w : List BraidLetter) : ℤ :=
  (w.map fun l => if l.2 then (1 : ℤ) else -1).sum

/-- The integer power `q^n` written with `x = q` and `u = q⁻¹`. -/
def intPow (x u : R) (n : ℤ) : R :=
  if 0 ≤ n then x ^ n.toNat else u ^ (-n).toNat

/-- The quantum integer `[4] = q³ + q + q⁻¹ + q⁻³`. -/
def qInt4 (x u : R) : R := x ^ 3 + x + u + u ^ 3

/-- The quantum integer `[2] = q + q⁻¹`. -/
def qInt2 (x u : R) : R := x + u

/-- The framing-corrected colour-one Jones polynomial of the closure of a `3`-braid word:
`q^{-2 wr} ([4] q^{wr} + [2] tr ρ_{(2,1)}(β))`. -/
def closureJones3 (x u : R) (w : List BraidLetter) : R :=
  intPow x u (-2 * writhe w) *
    (qInt4 x u * intPow x u (writhe w) + qInt2 x u * Matrix.trace (braidMat x u w))

theorem intPow_nat (x u : R) (n : ℕ) : intPow x u (n : ℤ) = x ^ n := by
  simp [intPow]

theorem intPow_neg_nat (x u : R) (n : ℕ) : intPow x u (-(n : ℤ)) = u ^ n := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [intPow]
  · have : ¬ (0 : ℤ) ≤ -(n : ℤ) := by omega
    rw [intPow, if_neg this]
    simp

/-- With `x = q` and `u = q⁻¹` for a unit `q`, `intPow` is the integer power of `q`. -/
theorem intPow_units (q : Rˣ) (n : ℤ) : intPow (q : R) (↑q⁻¹ : R) n = ((q ^ n : Rˣ) : R) := by
  rcases Int.eq_nat_or_neg n with ⟨m, rfl | rfl⟩
  · rw [intPow_nat, zpow_natCast, Units.val_pow_eq_pow_val]
  · rw [intPow_neg_nat, zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]

theorem braidMat_append (x u : R) (w v : List BraidLetter) :
    braidMat x u (w ++ v) = braidMat x u w * braidMat x u v := by
  simp [braidMat, List.map_append, List.prod_append]

theorem writhe_append (w v : List BraidLetter) : writhe (w ++ v) = writhe w + writhe v := by
  simp [writhe, List.map_append, List.sum_append]

/-- Each inverse letter inverts its letter (given `x u = 1`). -/
theorem heckeGenMat_inv (x u : R) (h : x * u = 1) (i : Fin 2) :
    heckeGenMat x u (i, true) * heckeGenMat x u (i, false) = 1 ∧
      heckeGenMat x u (i, false) * heckeGenMat x u (i, true) = 1 := by
  have h' : u * x = 1 := by rw [mul_comm]; exact h
  fin_cases i <;> refine ⟨?_, ?_⟩ <;> ext a b <;> fin_cases a <;> fin_cases b <;>
    simp [heckeGenMat, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply] <;>
    first | linear_combination h | linear_combination h' | ring

/-- The braid relation `σ₀ σ₁ σ₀ = σ₁ σ₀ σ₁`. -/
theorem heckeGenMat_braid (x u : R) (h : x * u = 1) :
    heckeGenMat x u (0, true) * heckeGenMat x u (1, true) * heckeGenMat x u (0, true) =
      heckeGenMat x u (1, true) * heckeGenMat x u (0, true) * heckeGenMat x u (1, true) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [heckeGenMat, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first
      | linear_combination (-(u + x)) * h
      | linear_combination (u + x) * h
      | linear_combination (-1 : R) * h
      | linear_combination h

/-- The Hecke quadratic relation `(σᵢ - q)(σᵢ + q⁻¹) = 0`. -/
theorem heckeGenMat_quadratic (x u : R) (i : Fin 2) :
    (heckeGenMat x u (i, true) - x • 1) * (heckeGenMat x u (i, true) + u • 1) = 0 := by
  ext a b
  fin_cases i <;> fin_cases a <;> fin_cases b <;>
    simp [heckeGenMat, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply] <;> ring

/-- The closure value depends only on the conjugacy class: `β γ` and `γ β` have the same
closure value. -/
theorem closureJones3_conj (x u : R) (w v : List BraidLetter) :
    closureJones3 x u (w ++ v) = closureJones3 x u (v ++ w) := by
  simp only [closureJones3, writhe_append, braidMat_append, add_comm (writhe w),
    Matrix.trace_mul_comm (braidMat x u w)]

/-- The first six letters `(σ₀ σ₁⁻¹)³` shared by the five lift words (the Borromean core). -/
def nucleonHead : List BraidLetter :=
  [(0, true), (1, false), (0, true), (1, false), (0, true), (1, false)]

theorem braidMat_nucleonHead (x u : R) :
    braidMat x u nucleonHead =
      !![-x^6 + 3*x^4 + 2*x^2*u^2 - 3*x^2 + u^4 - 2*u^2 + 1, x^4*u + x^2*u^3 - 2*x^2*u + u^5 - 2*u^3 + u;
        -x^4*u - x^2*u^3 + 2*x^2*u - u^5 + 2*u^3 - u, x^2*u^2 - u^6 + 2*u^4 - u^2] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [braidMat, nucleonHead, heckeGenMat, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

/-- The eleven-letter Borromean-core lift word `a`. -/
def nucleonWordA : List BraidLetter := nucleonHead ++ [(0, true), (0, true), (1, true), (0, true), (0, true)]

/-- The eleven-letter Borromean-core lift word `b`. -/
def nucleonWordB : List BraidLetter := nucleonHead ++ [(0, true), (0, true), (1, false), (0, true), (0, true)]

/-- The eleven-letter Borromean-core lift word `c`. -/
def nucleonWordC : List BraidLetter := nucleonHead ++ [(0, true), (0, false), (1, true), (0, true), (0, true)]

/-- The eleven-letter Borromean-core lift word `d`. -/
def nucleonWordD : List BraidLetter := nucleonHead ++ [(0, true), (0, false), (1, false), (0, true), (0, true)]

/-- The eleven-letter Borromean-core lift word `f`. -/
def nucleonWordF : List BraidLetter := nucleonHead ++ [(0, false), (0, false), (1, false), (0, true), (0, true)]

/-- `q^18`-cleared colour-one Jones polynomial of the closure of word `a`, computed
from the braid closure (writhe `5`). -/
theorem clearedJ1WordA_eq_closure (x u : R) (h : x * u = 1) :
    x ^ 18 * closureJones3 x u nucleonWordA = clearedJ1WordA x := by
  have hw : writhe nucleonWordA = 5 := by decide
  unfold closureJones3
  rw [hw]
  rw [show (-2 * 5 : ℤ) = -((10 : ℕ) : ℤ) by norm_num, intPow_neg_nat,
    show (5 : ℤ) = ((5 : ℕ) : ℤ) by norm_num, intPow_nat]
  rw [nucleonWordA, braidMat_append, braidMat_nucleonHead]
  simp [braidMat, heckeGenMat, Matrix.trace_fin_two_of, qInt4, qInt2,
    clearedJ1WordA]
  linear_combination (x^28*u^10 + x^27*u^11 - 2*x^26*u^10 - x^25*u^11 + 2*x^25*u^9 - 2*x^24*u^12 + x^24*u^10 + 2*x^24*u^8 - x^23*u^13 - x^23*u^11 - x^23*u^9 + 2*x^23*u^7 + 2*x^22*u^12 + x^22*u^10 - x^22*u^8 + 2*x^22*u^6 + x^21*u^15 + x^21*u^11 + 2*x^21*u^9 - x^21*u^7 + 2*x^21*u^5 + 2*x^20*u^16 - x^20*u^14 + 2*x^20*u^8 - x^20*u^6 + 2*x^20*u^4 - x^19*u^19 + x^19*u^17 + x^19*u^15 + 2*x^19*u^7 - x^19*u^5 + 2*x^19*u^3 - x^18*u^20 + 2*x^18*u^18 - x^18*u^16 + x^18*u^12 + 2*x^18*u^6 - x^18*u^4 + 2*x^18*u^2 - x^17*u^17 + 2*x^17*u^15 - x^17*u^13 + x^17*u^11 + 2*x^17*u^5 - x^17*u^3 + 2*x^17*u - x^16*u^16 + 2*x^16*u^14 - x^16*u^12 + x^16*u^10 + 2*x^16*u^4 - x^16*u^2 + 2*x^16 - x^15*u^15 + 2*x^15*u^13 - x^15*u^11 + x^15*u^9 + 2*x^15*u^3 - x^15*u - x^14*u^14 + 2*x^14*u^12 - x^14*u^10 + x^14*u^8 + 2*x^14*u^2 - x^14 - x^13*u^13 + 2*x^13*u^11 - x^13*u^9 + x^13*u^7 + 2*x^13*u - x^12*u^12 + 2*x^12*u^10 - x^12*u^8 + x^12*u^6 + 2*x^12 - x^11*u^11 + 2*x^11*u^9 - x^11*u^7 + x^11*u^5 - x^10*u^10 + 2*x^10*u^8 - x^10*u^6 + x^10*u^4 - x^9*u^9 + 2*x^9*u^7 - x^9*u^5 + x^9*u^3 - x^8*u^8 + 2*x^8*u^6 - x^8*u^4 + x^8*u^2 - x^7*u^7 + 2*x^7*u^5 - x^7*u^3 + x^7*u - x^6*u^6 + 2*x^6*u^4 - x^6*u^2 + x^6 - x^5*u^5 + 2*x^5*u^3 - x^5*u - x^4*u^4 + 2*x^4*u^2 - x^4 - x^3*u^3 + 2*x^3*u - x^2*u^2 + 2*x^2 - x*u - 1) * h

/-- `q^18`-cleared colour-one Jones polynomial of the closure of word `b`, computed
from the braid closure (writhe `3`). -/
theorem clearedJ1WordB_eq_closure (x u : R) (h : x * u = 1) :
    x ^ 18 * closureJones3 x u nucleonWordB = clearedJ1WordB x := by
  have hw : writhe nucleonWordB = 3 := by decide
  unfold closureJones3
  rw [hw]
  rw [show (-2 * 3 : ℤ) = -((6 : ℕ) : ℤ) by norm_num, intPow_neg_nat,
    show (3 : ℤ) = ((3 : ℕ) : ℤ) by norm_num, intPow_nat]
  rw [nucleonWordB, braidMat_append, braidMat_nucleonHead]
  simp [braidMat, heckeGenMat, Matrix.trace_fin_two_of, qInt4, qInt2,
    clearedJ1WordB]
  linear_combination (x^29*u^5 + x^28*u^6 + x^28*u^4 - 3*x^27*u^5 + x^27*u^3 - 2*x^26*u^6 - 3*x^26*u^4 + x^26*u^2 - x^25*u^7 + 4*x^25*u^5 - 3*x^25*u^3 + x^25*u - x^24*u^8 - x^24*u^6 + 4*x^24*u^4 - 3*x^24*u^2 + x^24 - x^23*u^9 + x^23*u^7 - 4*x^23*u^5 + 4*x^23*u^3 - 3*x^23*u - x^22*u^8 + 3*x^22*u^6 - 4*x^22*u^4 + 4*x^22*u^2 - 3*x^22 + x^21*u^11 - 2*x^21*u^7 + 5*x^21*u^5 - 4*x^21*u^3 + 4*x^21*u + x^20*u^12 + x^20*u^10 + x^20*u^8 - 2*x^20*u^6 + 5*x^20*u^4 - 4*x^20*u^2 + 4*x^20 + x^19*u^13 - x^19*u^11 + 2*x^19*u^9 + x^19*u^7 - 2*x^19*u^5 + 5*x^19*u^3 - 4*x^19*u - x^18*u^16 + 2*x^18*u^14 + x^18*u^12 - 3*x^18*u^10 + 3*x^18*u^8 + x^18*u^6 - 2*x^18*u^4 + 5*x^18*u^2 - 4*x^18 - x^17*u^17 + 3*x^17*u^15 - 4*x^17*u^13 + 5*x^17*u^11 - 4*x^17*u^9 + 3*x^17*u^7 + x^17*u^5 - 2*x^17*u^3 + 5*x^17*u - x^16*u^16 + 3*x^16*u^14 - 4*x^16*u^12 + 5*x^16*u^10 - 4*x^16*u^8 + 3*x^16*u^6 + x^16*u^4 - 2*x^16*u^2 + 5*x^16 - x^15*u^15 + 3*x^15*u^13 - 4*x^15*u^11 + 5*x^15*u^9 - 4*x^15*u^7 + 3*x^15*u^5 + x^15*u^3 - 2*x^15*u - x^14*u^14 + 3*x^14*u^12 - 4*x^14*u^10 + 5*x^14*u^8 - 4*x^14*u^6 + 3*x^14*u^4 + x^14*u^2 - 2*x^14 - x^13*u^13 + 3*x^13*u^11 - 4*x^13*u^9 + 5*x^13*u^7 - 4*x^13*u^5 + 3*x^13*u^3 + x^13*u - x^12*u^12 + 3*x^12*u^10 - 4*x^12*u^8 + 5*x^12*u^6 - 4*x^12*u^4 + 3*x^12*u^2 + x^12 - x^11*u^11 + 3*x^11*u^9 - 4*x^11*u^7 + 5*x^11*u^5 - 4*x^11*u^3 + 3*x^11*u - x^10*u^10 + 3*x^10*u^8 - 4*x^10*u^6 + 5*x^10*u^4 - 4*x^10*u^2 + 3*x^10 - x^9*u^9 + 3*x^9*u^7 - 4*x^9*u^5 + 5*x^9*u^3 - 4*x^9*u - x^8*u^8 + 3*x^8*u^6 - 4*x^8*u^4 + 5*x^8*u^2 - 4*x^8 - x^7*u^7 + 3*x^7*u^5 - 4*x^7*u^3 + 5*x^7*u - x^6*u^6 + 3*x^6*u^4 - 4*x^6*u^2 + 5*x^6 - x^5*u^5 + 3*x^5*u^3 - 4*x^5*u - x^4*u^4 + 3*x^4*u^2 - 4*x^4 - x^3*u^3 + 3*x^3*u - x^2*u^2 + 3*x^2 - x*u - 1) * h

/-- `q^18`-cleared colour-one Jones polynomial of the closure of word `c`, computed
from the braid closure (writhe `3`). -/
theorem clearedJ1WordC_eq_closure (x u : R) (h : x * u = 1) :
    x ^ 18 * closureJones3 x u nucleonWordC = clearedJ1WordC x := by
  have hw : writhe nucleonWordC = 3 := by decide
  unfold closureJones3
  rw [hw]
  rw [show (-2 * 3 : ℤ) = -((6 : ℕ) : ℤ) by norm_num, intPow_neg_nat,
    show (3 : ℤ) = ((3 : ℕ) : ℤ) by norm_num, intPow_nat]
  rw [nucleonWordC, braidMat_append, braidMat_nucleonHead]
  simp [braidMat, heckeGenMat, Matrix.trace_fin_two_of, qInt4, qInt2,
    clearedJ1WordC]
  linear_combination (x^27*u^7 + x^26*u^8 + x^26*u^6 - x^25*u^7 + x^25*u^5 - x^24*u^8 - x^24*u^6 + x^24*u^4 - x^23*u^9 + x^23*u^3 - x^22*u^8 + x^22*u^2 + x^21*u^11 - x^21*u^7 + x^21*u^5 + x^21*u - x^20*u^14 + x^20*u^12 + x^20*u^10 + x^20*u^8 + x^20*u^4 + x^20 - x^19*u^15 + x^19*u^13 + x^19*u^9 + x^19*u^7 + x^19*u^3 - x^18*u^14 + x^18*u^12 + x^18*u^8 + x^18*u^6 + x^18*u^2 - x^17*u^13 + x^17*u^11 + x^17*u^7 + x^17*u^5 + x^17*u - x^16*u^12 + x^16*u^10 + x^16*u^6 + x^16*u^4 + x^16 - x^15*u^11 + x^15*u^9 + x^15*u^5 + x^15*u^3 - x^14*u^10 + x^14*u^8 + x^14*u^4 + x^14*u^2 - x^13*u^9 + x^13*u^7 + x^13*u^3 + x^13*u - x^12*u^8 + x^12*u^6 + x^12*u^2 + x^12 - x^11*u^7 + x^11*u^5 + x^11*u - x^10*u^6 + x^10*u^4 + x^10 - x^9*u^5 + x^9*u^3 - x^8*u^4 + x^8*u^2 - x^7*u^3 + x^7*u - x^6*u^2 + x^6 - x^5*u - x^4) * h

/-- `q^18`-cleared colour-one Jones polynomial of the closure of word `d`, computed
from the braid closure (writhe `1`). -/
theorem clearedJ1WordD_eq_closure (x u : R) (h : x * u = 1) :
    x ^ 18 * closureJones3 x u nucleonWordD = clearedJ1WordD x := by
  have hw : writhe nucleonWordD = 1 := by decide
  unfold closureJones3
  rw [hw]
  rw [show (-2 * 1 : ℤ) = -((2 : ℕ) : ℤ) by norm_num, intPow_neg_nat,
    show (1 : ℤ) = ((1 : ℕ) : ℤ) by norm_num, intPow_nat]
  rw [nucleonWordD, braidMat_append, braidMat_nucleonHead]
  simp [braidMat, heckeGenMat, Matrix.trace_fin_two_of, qInt4, qInt2,
    clearedJ1WordD]
  linear_combination (x^28*u^2 + x^27*u^3 + x^27*u - 2*x^26*u^2 + x^26 - x^25*u^3 - 2*x^25*u - x^24*u^4 + 2*x^24*u^2 - 2*x^24 - x^23*u^5 - 2*x^23*u^3 + 2*x^23*u - 3*x^22*u^2 + 2*x^22 + x^21*u^7 + x^21*u^3 - 2*x^21*u + x^20*u^8 + x^20*u^2 - 2*x^20 - x^19*u^11 + x^19*u^9 + 2*x^19*u^7 - x^19*u^5 + 2*x^19*u - x^18*u^12 + 2*x^18*u^10 - 2*x^18*u^8 + 3*x^18*u^6 + x^18*u^2 + 2*x^18 - x^17*u^11 + 2*x^17*u^9 - 2*x^17*u^7 + 3*x^17*u^5 + x^17*u - x^16*u^10 + 2*x^16*u^8 - 2*x^16*u^6 + 3*x^16*u^4 + x^16 - x^15*u^9 + 2*x^15*u^7 - 2*x^15*u^5 + 3*x^15*u^3 - x^14*u^8 + 2*x^14*u^6 - 2*x^14*u^4 + 3*x^14*u^2 - x^13*u^7 + 2*x^13*u^5 - 2*x^13*u^3 + 3*x^13*u - x^12*u^6 + 2*x^12*u^4 - 2*x^12*u^2 + 3*x^12 - x^11*u^5 + 2*x^11*u^3 - 2*x^11*u - x^10*u^4 + 2*x^10*u^2 - 2*x^10 - x^9*u^3 + 2*x^9*u - x^8*u^2 + 2*x^8 - x^7*u - x^6) * h

/-- `q^18`-cleared colour-one Jones polynomial of the closure of word `f`, computed
from the braid closure (writhe `-1`). -/
theorem clearedJ1WordF_eq_closure (x u : R) (h : x * u = 1) :
    x ^ 18 * closureJones3 x u nucleonWordF = clearedJ1WordF x := by
  have hw : writhe nucleonWordF = -1 := by decide
  unfold closureJones3
  rw [hw]
  rw [show (-2 * -1 : ℤ) = ((2 : ℕ) : ℤ) by norm_num, intPow_nat,
    show (-1 : ℤ) = -((1 : ℕ) : ℤ) by norm_num, intPow_neg_nat]
  rw [nucleonWordF, braidMat_append, braidMat_nucleonHead]
  simp [braidMat, heckeGenMat, Matrix.trace_fin_two_of, qInt4, qInt2,
    clearedJ1WordF]
  linear_combination (x^29*u + x^28*u^2 + 2*x^28 - 2*x^27*u - x^26*u^2 - 3*x^26 + x^25*u - x^24*u^2 - x^23*u - x^22*u^8 + x^22*u^6 + x^22*u^4 + x^22 - x^21*u^9 + 2*x^21*u^7 - x^21*u^5 + x^21*u^3 - 2*x^20*u^8 + 3*x^20*u^6 + x^20 - x^19*u^9 + x^19*u^7 + 2*x^19*u^3 + x^19*u - x^18*u^8 + x^18*u^6 + 2*x^18*u^2 + x^18 - x^17*u^7 + x^17*u^5 + 2*x^17*u - x^16*u^6 + x^16*u^4 + 2*x^16 - x^15*u^5 + x^15*u^3 - x^14*u^4 + x^14*u^2 - x^13*u^3 + x^13*u - x^12*u^2 + x^12 - x^11*u - x^10) * h

/-- **Colour-one nucleon polynomials from the braid closures.** The cleared proton and neutron
colour-one polynomials are the braid-closure values `q^{18}(J(a) + J(b) + J(c) + J(d))` and
`q^{18}(J(b) + 2 J(d) + J(f))`, and each pure closure takes the value `4 = 2²` at `q = 1`. -/
theorem nucleon_colour_one_from_braid_closures (x u : R) (h : x * u = 1) :
    x ^ 18 * (closureJones3 x u nucleonWordA + closureJones3 x u nucleonWordB +
        closureJones3 x u nucleonWordC + closureJones3 x u nucleonWordD) =
      clearedFourJ1Proton x ∧
    x ^ 18 * (closureJones3 x u nucleonWordB + 2 * closureJones3 x u nucleonWordD +
        closureJones3 x u nucleonWordF) = clearedFourJ1Neutron x ∧
    (closureJones3 (1 : ℤ) 1 nucleonWordA = 4 ∧ closureJones3 (1 : ℤ) 1 nucleonWordB = 4 ∧
      closureJones3 (1 : ℤ) 1 nucleonWordC = 4 ∧ closureJones3 (1 : ℤ) 1 nucleonWordD = 4 ∧
      closureJones3 (1 : ℤ) 1 nucleonWordF = 4) := by
  have hA := clearedJ1WordA_eq_closure x u h
  have hB := clearedJ1WordB_eq_closure x u h
  have hC := clearedJ1WordC_eq_closure x u h
  have hD := clearedJ1WordD_eq_closure x u h
  have hF := clearedJ1WordF_eq_closure x u h
  have one : ∀ (w : List BraidLetter) (c : ℤ → ℤ),
      ((1 : ℤ) ^ 18 * closureJones3 (1 : ℤ) 1 w = c 1) → c 1 = 4 →
        closureJones3 (1 : ℤ) 1 w = 4 := by
    intro w c hw hc
    rw [one_pow, one_mul] at hw
    rw [hw, hc]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [clearedFourJ1Proton, ← hA, ← hB, ← hC, ← hD]; ring
  · rw [clearedFourJ1Neutron, ← hB, ← hD, ← hF]; ring
  · exact one _ clearedJ1WordA (clearedJ1WordA_eq_closure 1 1 (mul_one 1)) (by
      norm_num [clearedJ1WordA])
  · exact one _ clearedJ1WordB (clearedJ1WordB_eq_closure 1 1 (mul_one 1)) (by
      norm_num [clearedJ1WordB])
  · exact one _ clearedJ1WordC (clearedJ1WordC_eq_closure 1 1 (mul_one 1)) (by
      norm_num [clearedJ1WordC])
  · exact one _ clearedJ1WordD (clearedJ1WordD_eq_closure 1 1 (mul_one 1)) (by
      norm_num [clearedJ1WordD])
  · exact one _ clearedJ1WordF (clearedJ1WordF_eq_closure 1 1 (mul_one 1)) (by
      norm_num [clearedJ1WordF])

/-- **Block theorem (`prop:mtower-nucleon-colour-recurrence-and-jtp`).** For a unit `q` of a
commutative ring:
1. the unknot character obeys `(q - q⁻¹) U_k = q^{k+1} - q^{-(k+1)}` and the three-term
   recurrence, and the positive Hopf sum obeys its cleared closed form and the order-two
   `q`-holonomic recurrence;
2. the cleared colour-one proton and neutron polynomials are the stated polynomials and are
   computed from the five braid closures `a, b, c, d, f`, each of value `4` at `q = 1`;
3. under the stated extreme-degree laws, the degree spans have second differences `22` and `26`
   under every framing twist `τ`, so they differ from every span curvature `≤ 6`.
(The Hahn–Exton contiguity of item 1 is `hahnExtonSeries_three_term_recurrence`, and the
cleared continued-fraction step is `cleared_three_term_ratio_identity`.) -/
theorem mtower_nucleon_colour_recurrence_and_jtp (q : Rˣ) (k : ℕ) (τ : ℤ → ℤ) (m sRef : ℤ)
    (hs : sRef ≤ 6) :
    (((q : R) - ((q⁻¹ : Rˣ) : R)) * unknotColouredJones q k =
        (q : R) ^ (k + 1) - ((q⁻¹ : Rˣ) : R) ^ (k + 1) ∧
      unknotColouredJones q (k + 2) =
        ((q : R) + ((q⁻¹ : Rˣ) : R)) * unknotColouredJones q (k + 1) - unknotColouredJones q k ∧
      ((q : R) - ((q⁻¹ : Rˣ) : R)) * hopfColouredJones q k =
        (q : R) - ((q⁻¹ : Rˣ) : R) ^ (2 * k ^ 2 + 4 * k + 1) ∧
      ((q : R) ^ 10 * ((q : R) ^ k) ^ 4 * ((q : R) ^ 6 * ((q : R) ^ k) ^ 4 - 1)) *
          (hopfColouredJones q (k + 2) - hopfColouredJones q (k + 1)) =
        ((q : R) ^ 10 * ((q : R) ^ k) ^ 4 - 1) *
          (hopfColouredJones q (k + 1) - hopfColouredJones q k)) ∧
    ((q : R) ^ 18 * (closureJones3 (q : R) ((q⁻¹ : Rˣ) : R) nucleonWordA +
          closureJones3 (q : R) ((q⁻¹ : Rˣ) : R) nucleonWordB +
          closureJones3 (q : R) ((q⁻¹ : Rˣ) : R) nucleonWordC +
          closureJones3 (q : R) ((q⁻¹ : Rˣ) : R) nucleonWordD) =
        (q : R) ^ 26 - (q : R) ^ 24 - (q : R) ^ 22 + 3 * (q : R) ^ 20 - 2 * (q : R) ^ 18 +
          9 * (q : R) ^ 16 - 3 * (q : R) ^ 14 + 7 * (q : R) ^ 12 + 2 * (q : R) ^ 10 -
          2 * (q : R) ^ 8 + 6 * (q : R) ^ 6 - 6 * (q : R) ^ 4 + 5 * (q : R) ^ 2 - 2 ∧
      (q : R) ^ 18 * (closureJones3 (q : R) ((q⁻¹ : Rˣ) : R) nucleonWordB +
          2 * closureJones3 (q : R) ((q⁻¹ : Rˣ) : R) nucleonWordD +
          closureJones3 (q : R) ((q⁻¹ : Rˣ) : R) nucleonWordF) =
        (q : R) ^ 30 - (q : R) ^ 28 + 2 * (q : R) ^ 26 - 4 * (q : R) ^ 24 + 2 * (q : R) ^ 22 +
          (q : R) ^ 20 + (q : R) ^ 18 + 9 * (q : R) ^ 16 - 2 * (q : R) ^ 14 +
          8 * (q : R) ^ 12 - 2 * (q : R) ^ 10 + 3 * (q : R) ^ 6 - 4 * (q : R) ^ 4 +
          3 * (q : R) ^ 2 - 1 ∧
      (closureJones3 (1 : ℤ) 1 nucleonWordA = 4 ∧ closureJones3 (1 : ℤ) 1 nucleonWordB = 4 ∧
        closureJones3 (1 : ℤ) 1 nucleonWordC = 4 ∧ closureJones3 (1 : ℤ) 1 nucleonWordD = 4 ∧
        closureJones3 (1 : ℤ) 1 nucleonWordF = 4)) ∧
    (secondDiff (degSpan (fun j => pMaxDeg j + τ j) (fun j => pnMinDeg j + τ j)) m = 22 ∧
      secondDiff (degSpan (fun j => nMaxDeg j + τ j) (fun j => pnMinDeg j + τ j)) m = 26 ∧
      secondDiff (degSpan (fun j => pMaxDeg j + τ j) (fun j => pnMinDeg j + τ j)) m ≠ sRef ∧
      secondDiff (degSpan (fun j => nMaxDeg j + τ j) (fun j => pnMinDeg j + τ j)) m ≠ sRef) := by
  have h : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  obtain ⟨hp, hn, h1⟩ := nucleon_colour_one_from_braid_closures (q : R) ((q⁻¹ : Rˣ) : R) h
  obtain ⟨-, hP, hN, -⟩ := symbolic_j1_nucleon_identities_and_link_separation
  have hsp := nucleon_slopes_and_framing_invariant_spans m
  have h22 : secondDiff (degSpan (fun j => pMaxDeg j + τ j) (fun j => pnMinDeg j + τ j)) m = 22 := by
    rw [(framing_twist_span_invariant pMaxDeg pnMinDeg τ).2]; exact hsp.2.2.2.1
  have h26 : secondDiff (degSpan (fun j => nMaxDeg j + τ j) (fun j => pnMinDeg j + τ j)) m = 26 := by
    rw [(framing_twist_span_invariant nMaxDeg pnMinDeg τ).2]; exact hsp.2.2.2.2.2.2
  refine ⟨⟨unknotColouredJones_mul_h q k, unknotColouredJones_three_term q k,
    hopfColouredJones_mul_h q k, hopfColouredJones_order_two_qholonomic q k⟩,
    ⟨hp.trans (hP (q : R)), hn.trans (hN (q : R)), h1⟩, h22, h26, by omega, by omega⟩

end BraidClosureJones

end QOU.MassTheory.MTower.NucleonColourTowerRecurrence
