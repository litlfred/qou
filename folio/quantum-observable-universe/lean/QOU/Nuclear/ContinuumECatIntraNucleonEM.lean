import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FinCases
import QOU.Nuclear.ProtonBorromeanAssembly

/-!
# Continuum `E_cat` Subdivision Convergence, `H_3` Schur Duality, and Intra-Nucleon Borromean EM

Workstream W10 / `Q-Gap-6` + Charge-Unit `L_cal` Route 1 (beans `qou-mjo7`, `qou-pzsi`,
`qou-37y0`, `qou-17mq`, `qou-zp6a`, `qou-awxv`).

Every declaration in this module is stated over a commutative ring, ordered where positivity is used (§7c base-ring
discipline: zero `ℝ`, zero empirical literals, zero `sorry`, zero custom axioms). Division never occurs: a reciprocal
enters as a unit or as a value `v` with `a * v = 1`, and fixed numerical denominators are cleared.

## Main Results

1. **Discrete-to-Continuum `E_cat` Subdivision Convergence (`qou-pzsi`):**
   - `regInvDistSq_lipschitz` & `regPairKernel_lipschitz`: For any short-distance regulator
     `0 < δ` in an ordered commutative ring, a kernel `K_δ(u, v)` with `K_δ(u, v) ((u - v)² + δ²) = 1` satisfies the
     global `ℓ¹`-Lipschitz bound `δ³ |K_δ(u₁, v₁) - K_δ(u₂, v₂)| ≤ |u₁ - u₂| + |v₁ - v₂|`.
   - `subdivision_riemann_error_bound`: For the discrete `N`-point pair-interaction sum
     `S_N = h² ∑_{i,j < N} K(i h, j h)` with `h = 1 / N` and any continuum cell-average decomposition
     `I = h² ∑_{i,j < N} cellAvg i j` with per-cell Lipschitz error `≤ C_δ h`, `|S_N - I| ≤ C_δ h`.
   - `subdivision_dyadic_step_bound` & `regPairKernel_dyadic_step_bound`: Unconditional dyadic
     refinement bound `|S_N(K) - S_{2N}(K)| ≤ L_δ h` with `h = 1 / (2N)`, instantiated directly at
     `K_δ` as `δ³ |S_N(K_δ) - S_{2N}(K_δ)| ≤ h`.

2. **`S_3` / `H_3(q²)` Wedderburn Block Decomposition, Schur Self-Duality, and Proton
   `(k₁ = -3, k₂ = 2, k₃ = 12)` Characterization (`qou-mjo7`, `qou-pzsi`):**
   - `wedderburn_dim_H3` & `ecat_regular_block_decomposition`: On the three partitions
     `(3), (2,1), (1³)` of `3` with Specht dimensions `(1, 2, 1)`, `∑_λ d_λ² = 6` and the
     regular trace decomposes as `E_cat = E_{(3)} + 2 * E_{(2,1)} + E_{(1³)}`.
   - `conjPart3_fixed_iff` & `schurH3_conj_duality`: Conjugate-partition duality swaps
     `(3) ↔ (1³)` and fixes `(2,1)` uniquely; the three `H_3(Q)` Schur elements satisfy
     `schurH3 Q⁻¹ λ = schurH3 Q (conjPart3 λ)` for every unit `Q`.
   - `schurH3_molien_sum_eq_one` & `schurH3_std21_mult_unique`: The Molien/Plancherel identity
     `1 / c_{(3)}(Q) + m / c_{(2,1)}(Q) + 1 / c_{(1³)}(Q) = 1` holds iff `m = 2 = dim S^{(2,1)}`.
   - `schurH3_sign111_eq_qFact3_div_q_cubed` & `proton_k_minus3_sign_schur_iff`: In balanced
     Hecke variables (`Q = q²`), `c_{(1³)}(q²) = [3]_q! / q³`, and over any ordered ring at a unit
     `0 < q ≠ 1`, `q ^ k * [3]_q! = c_{(1³)}(q²) ↔ k = -3`, while at `q = 1`,
     `dim S^{(2,1)} * c_{(1³)}(1) = 2 * 6 = 12` (`proton_structural_integers_12`, bridging to
     `QOU.AppendixQValues.ProtonBorromeanAssembly`).

3. **Intra-Nucleon Borromean Electromagnetic Self-Energy & Scheme-Comparable `m_d - m_u`
   (`qou-37y0`, `qou-17mq`, `qou-zp6a`, `qou-awxv` Gate G-II):**
   - Exact quark-charge sum rules at `(q_u, q_d) = (2/3, -1/3)`, stated for the charges in units of `1/3`:
     * `proton_pair_charge_sum_eq_zero`: `∑_{i<j} Q_i Q_j(p) = 0`.
     * `neutron_pair_charge_sum_eq_neg_third`: `∑_{i<j} Q_i Q_j(n) = -1/3`.
     * `pn_pair_charge_diff_eq_third`: `∑_{i<j} Q_i Q_j(p) - ∑_{i<j} Q_i Q_j(n) = 1/3`.
     * `pn_self_charge_diff_eq_third`: `∑_i Q_i²(p) = 1`, `∑_i Q_i²(n) = 2/3`, difference `1/3`.
   - `odd_milnor_functional_vanishes` & `even_milnor_sq_distinguishes_borromean_from_unlink`:
     Any functional odd in the Milnor triple linking number `μ̄_{123}` and symmetric under
     exchanging like-charged quarks vanishes identically, whereas `μ̄_{123}²` is exchange-even,
     vanishes on the 3-unlink (`0`), and equals `1` on both chiralities `B_3^±` (`μ̄_{123} = ±1`).
   - `strong_md_sub_mu_decomposition` & `route1_self_consistent_em_pos`: Removing the repulsive
     intra-nucleon Borromean EM self-energy yields
     `(m_d - m_u)_scheme = (m_n - m_p) + (1/6) K_self + (1/3) K₀ > m_n - m_p` whenever `K₀ > 0`
     and `K_self ≥ 0` (and under `L_cal` Route 1, `Δ_EM = α * m_model * f > 0` whenever
     `α, m_model, f > 0`).
   - `intranucleon_em_cancels_in_nuclear_binding` & `o2_neutralized_h3_green_positivity_window`:
     Single-nucleon intra-baryon EM self-energy cancels identically in nuclear binding energies
     `B(Z, N)`, and the O2 zero-mean `H³` Green's kernel `(u + 1)/(u - 1) - c₀` is strictly
     positive for `1 < u` exactly when `(c₀ - 1) u < c₀ + 1`.

-- Ref: [leitner2026] appendix-standard-model/sm-gating-objects.md §2 (Gate G-II)
-- Ref: [leitner2026] QOU/QBeta/ECatBlockDecomposition.lean
-- Ref: [leitner2026] QOU/AppendixQValues/ProtonBorromeanAssembly.lean
-- Ref: [geckpfeiffer2000] Characters of Finite Coxeter Groups and Iwahori-Hecke Algebras, §10.5
-- Ref: [milnor1954] J. Milnor, Ann. of Math. 59 (1954), 177-205
-/

namespace QOU.QBeta.ContinuumECatIntraNucleonEM

open BigOperators

/-! ## Part I. Discrete-to-Continuum `E_cat` Subdivision Convergence (`qou-pzsi`) -/

section ContinuumSubdivision

/-- `k` is the short-distance regulated inverse-square kernel `1 / (r² + δ²)`: `k r * (r² + δ²) = 1` for every `r`. -/
def IsRegInvDistSq {R : Type*} [CommRing R] (δ : R) (k : R → R) : Prop :=
  ∀ r, k r * (r ^ 2 + δ ^ 2) = 1

/-- Two-point regulated pair-interaction kernel `K_δ(u, v) = k (u - v) = 1 / ((u - v)² + δ²)`. -/
def regPairKernel {R : Type*} [CommRing R] (k : R → R) (u v : R) : R :=
  k (u - v)

/-- Discrete `N`-point pair-interaction Riemann sum on `[0, 1)²` with grid step `h` (`h = 1 / N`):
`S_N(K) = h² ∑_{i,j < N} K(i h, j h)`. -/
def discretePairSum {R : Type*} [CommRing R] (K_ker : R → R → R) (h : R) (N : ℕ) : R :=
  h ^ 2 * ∑ i : Fin N, ∑ j : Fin N, K_ker ((i.val : R) * h) ((j.val : R) * h)

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Global Lipschitz regularity of the regulated inverse-square kernel:**
over an ordered commutative ring, for every `0 < δ` and all `r₁, r₂`,
`δ³ |1 / (r₁² + δ²) - 1 / (r₂² + δ²)| ≤ |r₁ - r₂|`. -/
theorem regInvDistSq_lipschitz {δ : R} {k : R → R} (hk : IsRegInvDistSq δ k) (hδ : 0 < δ) (r₁ r₂ : R) :
    δ ^ 3 * |k r₁ - k r₂| ≤ |r₁ - r₂| := by
  have hδ2 : 0 < δ ^ 2 := pow_pos hδ 2
  have hδ3 : 0 < δ ^ 3 := pow_pos hδ 3
  have hD1 : 0 < r₁ ^ 2 + δ ^ 2 := add_pos_of_nonneg_of_pos (sq_nonneg r₁) hδ2
  have hD2 : 0 < r₂ ^ 2 + δ ^ 2 := add_pos_of_nonneg_of_pos (sq_nonneg r₂) hδ2
  have ha : 0 < k r₁ := (pos_iff_pos_of_mul_pos (by rw [hk]; exact one_pos)).2 hD1
  have hb : 0 < k r₂ := (pos_iff_pos_of_mul_pos (by rw [hk]; exact one_pos)).2 hD2
  have hsub : k r₁ - k r₂ = (r₂ - r₁) * (r₁ + r₂) * (k r₁ * k r₂) := by
    linear_combination k r₂ * hk r₁ - k r₁ * hk r₂
  have ham1 : 2 * δ * |r₁| ≤ r₁ ^ 2 + δ ^ 2 := by
    have hsq : 0 ≤ (|r₁| - δ) ^ 2 := sq_nonneg (|r₁| - δ)
    have habs2 : |r₁| ^ 2 = r₁ ^ 2 := sq_abs r₁
    linarith
  have ham2 : 2 * δ * |r₂| ≤ r₂ ^ 2 + δ ^ 2 := by
    have hsq : 0 ≤ (|r₂| - δ) ^ 2 := sq_nonneg (|r₂| - δ)
    have habs2 : |r₂| ^ 2 = r₂ ^ 2 := sq_abs r₂
    linarith
  have hprod1 : 2 * |r₁| * δ ^ 3 ≤ (r₁ ^ 2 + δ ^ 2) * (r₂ ^ 2 + δ ^ 2) := by
    have hle2 : δ ^ 2 ≤ r₂ ^ 2 + δ ^ 2 := le_add_of_nonneg_left (sq_nonneg r₂)
    have hmul : (2 * δ * |r₁|) * δ ^ 2 ≤ (r₁ ^ 2 + δ ^ 2) * (r₂ ^ 2 + δ ^ 2) :=
      mul_le_mul ham1 hle2 (le_of_lt hδ2) (le_of_lt hD1)
    linarith
  have hprod2 : 2 * |r₂| * δ ^ 3 ≤ (r₁ ^ 2 + δ ^ 2) * (r₂ ^ 2 + δ ^ 2) := by
    have hle1 : δ ^ 2 ≤ r₁ ^ 2 + δ ^ 2 := le_add_of_nonneg_left (sq_nonneg r₁)
    have hmul : δ ^ 2 * (2 * δ * |r₂|) ≤ (r₁ ^ 2 + δ ^ 2) * (r₂ ^ 2 + δ ^ 2) :=
      mul_le_mul hle1 ham2 (by positivity) (le_of_lt hD1)
    linarith
  have hsum_bound : |r₁ + r₂| * δ ^ 3 ≤ (r₁ ^ 2 + δ ^ 2) * (r₂ ^ 2 + δ ^ 2) := by
    have htri_mul : |r₁ + r₂| * δ ^ 3 ≤ (|r₁| + |r₂|) * δ ^ 3 :=
      mul_le_mul_of_nonneg_right (abs_add_le r₁ r₂) (le_of_lt hδ3)
    linarith
  have hone : |r₁ + r₂| * δ ^ 3 * (k r₁ * k r₂) ≤ 1 := by
    refine (mul_le_mul_of_nonneg_right hsum_bound (mul_pos ha hb).le).trans_eq ?_
    linear_combination k r₂ * (r₂ ^ 2 + δ ^ 2) * hk r₁ + hk r₂
  rw [hsub, abs_mul, abs_mul, abs_sub_comm r₂ r₁, abs_of_pos (mul_pos ha hb)]
  calc δ ^ 3 * (|r₁ - r₂| * |r₁ + r₂| * (k r₁ * k r₂))
      = |r₁ - r₂| * (|r₁ + r₂| * δ ^ 3 * (k r₁ * k r₂)) := by ring
    _ ≤ |r₁ - r₂| * 1 := mul_le_mul_of_nonneg_left hone (abs_nonneg _)
    _ = |r₁ - r₂| := mul_one _

/-- **Two-variable `ℓ¹`-Lipschitz bound for `regPairKernel`:**
for any `0 < δ`, `δ³ |K_δ(u₁, v₁) - K_δ(u₂, v₂)| ≤ |u₁ - u₂| + |v₁ - v₂|`. -/
theorem regPairKernel_lipschitz {δ : R} {k : R → R} (hk : IsRegInvDistSq δ k) (hδ : 0 < δ)
    (u₁ v₁ u₂ v₂ : R) :
    δ ^ 3 * |regPairKernel k u₁ v₁ - regPairKernel k u₂ v₂| ≤ |u₁ - u₂| + |v₁ - v₂| := by
  refine (regInvDistSq_lipschitz hk hδ (u₁ - v₁) (u₂ - v₂)).trans ?_
  rw [show (u₁ - v₁) - (u₂ - v₂) = (u₁ - u₂) + (v₂ - v₁) by ring, abs_sub_comm v₁ v₂]
  exact abs_add_le (u₁ - u₂) (v₂ - v₁)

/-- **Riemann Cell-Average Subdivision Error Bound (`|S_N(δ) - I(δ)| ≤ C(δ) / N`):**
over an ordered commutative ring in which `N` has the inverse `h`, if `I_cont` decomposes over the `N × N` grid cells
via cell averages `cellAvg : Fin N → Fin N → R` satisfying the per-cell Lipschitz oscillation bound
`|K_ker (i h) (j h) - cellAvg i j| ≤ C_δ h`, then the global pair-sum discretization error
satisfies `|discretePairSum K_ker h N - I_cont| ≤ C_δ h`. -/
theorem subdivision_riemann_error_bound (K_ker : R → R → R) {N : ℕ} {h : R} (hN : (N : R) * h = 1)
    (cellAvg : Fin N → Fin N → R) {I_cont C_δ : R}
    (hI : I_cont = h ^ 2 * ∑ i : Fin N, ∑ j : Fin N, cellAvg i j)
    (hcell : ∀ i j : Fin N, |K_ker ((i.val : R) * h) ((j.val : R) * h) - cellAvg i j| ≤ C_δ * h) :
    |discretePairSum K_ker h N - I_cont| ≤ C_δ * h := by
  have hdiff : discretePairSum K_ker h N - I_cont =
      h ^ 2 * ∑ i : Fin N, ∑ j : Fin N, (K_ker ((i.val : R) * h) ((j.val : R) * h) - cellAvg i j) := by
    simp only [discretePairSum, hI, Finset.sum_sub_distrib, mul_sub]
  rw [hdiff, abs_mul, abs_of_nonneg (sq_nonneg h)]
  refine (mul_le_mul_of_nonneg_left ((Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ =>
    (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => hcell i j))) (sq_nonneg h)).trans_eq ?_
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  linear_combination (C_δ * h * (N * h + 1)) * hN

end Ordered

/-- Pairwise grouping of a `Fin (2 * N)` sum into `N` consecutive dyadic pairs `(2i, 2i + 1)`. -/
theorem sum_fin_two_mul {M : Type*} [AddCommMonoid M] (N : ℕ) (g : ℕ → M) :
    (∑ k : Fin (2 * N), g k.val) = ∑ i : Fin N, (g (2 * i.val) + g (2 * i.val + 1)) := by
  induction N with
  | zero => simp
  | succ n ih =>
    have h2n : 2 * (n + 1) = (2 * n + 1) + 1 := by omega
    rw [Fin.sum_univ_castSucc (n := n)]
    -- Rewrite LHS via Fin.castIso on h2n
    have hlhs : (∑ k : Fin (2 * (n + 1)), g k.val) =
        (∑ k : Fin (2 * n), g k.val) + (g (2 * n) + g (2 * n + 1)) := by
      have hcast : (∑ k : Fin (2 * (n + 1)), g k.val) =
          ∑ k : Fin ((2 * n + 1) + 1), g k.val := by
        refine Fintype.sum_equiv (Fin.castOrderIso h2n).toEquiv _ _ fun k => rfl
      rw [hcast, Fin.sum_univ_castSucc, Fin.sum_univ_castSucc]
      simp [add_assoc]
    rw [hlhs, ih]
    simp

section Dyadic

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Unconditional Dyadic Subdivision Step Bound (`|S_N(K) - S_{2N}(K)| ≤ L / (2 * N)`):**
let `h` be the inverse of `2 N`, and let `K_ker` satisfy the two-variable `ℓ¹`-Lipschitz bound
`c |K(u₁, v₁) - K(u₂, v₂)| ≤ L (|u₁ - u₂| + |v₁ - v₂|)` with `0 ≤ c`. Then refining the grid from step `2 h` to
step `h` changes `discretePairSum` by at most `L h`, in the sense `c |S_N - S_{2N}| ≤ L h`. -/
theorem subdivision_dyadic_step_bound (K_ker : R → R → R) {c L : R} (hc : 0 ≤ c)
    (hlip : ∀ u₁ v₁ u₂ v₂ : R, c * |K_ker u₁ v₁ - K_ker u₂ v₂| ≤ L * (|u₁ - u₂| + |v₁ - v₂|))
    {N : ℕ} {h : R} (hN : 2 * (N : R) * h = 1) :
    c * |discretePairSum K_ker (2 * h) N - discretePairSum K_ker h (2 * N)| ≤ L * h := by
  have hh : 0 < h :=
    pos_of_mul_pos_right (by rw [hN]; exact one_pos) (by positivity : (0 : R) ≤ 2 * (N : R))
  set cellErr : Fin N → Fin N → R := fun i j =>
    (K_ker (i.val * (2 * h)) (j.val * (2 * h)) - K_ker (i.val * (2 * h) + h) (j.val * (2 * h))) +
      ((K_ker (i.val * (2 * h)) (j.val * (2 * h)) - K_ker (i.val * (2 * h)) (j.val * (2 * h) + h)) +
        (K_ker (i.val * (2 * h)) (j.val * (2 * h)) - K_ker (i.val * (2 * h) + h) (j.val * (2 * h) + h))) with hE
  have hS2N : discretePairSum K_ker h (2 * N) = h ^ 2 * ∑ i : Fin N, ∑ j : Fin N,
      (4 * K_ker (i.val * (2 * h)) (j.val * (2 * h)) - cellErr i j) := by
    unfold discretePairSum
    congr 1
    rw [sum_fin_two_mul N (fun a => ∑ j : Fin (2 * N), K_ker ((a : R) * h) ((j.val : R) * h))]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [sum_fin_two_mul N (fun b => K_ker (((2 * i.val : ℕ) : R) * h) ((b : R) * h)),
      sum_fin_two_mul N (fun b => K_ker (((2 * i.val + 1 : ℕ) : R) * h) ((b : R) * h)), ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    have e0 : ∀ a : ℕ, ((2 * a : ℕ) : R) * h = a * (2 * h) := fun a => by push_cast; ring
    have e1 : ∀ a : ℕ, ((2 * a + 1 : ℕ) : R) * h = a * (2 * h) + h := fun a => by push_cast; ring
    simp only [e0, e1, hE]
    ring
  have hdiff : discretePairSum K_ker (2 * h) N - discretePairSum K_ker h (2 * N) =
      h ^ 2 * ∑ i : Fin N, ∑ j : Fin N, cellErr i j := by
    rw [hS2N]
    simp only [discretePairSum, Finset.sum_sub_distrib, ← Finset.mul_sum]
    ring
  have hblock : ∀ i j : Fin N, c * |cellErr i j| ≤ 4 * L * h := by
    intro i j
    have hb1 := hlip (i.val * (2 * h)) (j.val * (2 * h)) (i.val * (2 * h) + h) (j.val * (2 * h))
    have hb2 := hlip (i.val * (2 * h)) (j.val * (2 * h)) (i.val * (2 * h)) (j.val * (2 * h) + h)
    have hb3 := hlip (i.val * (2 * h)) (j.val * (2 * h)) (i.val * (2 * h) + h) (j.val * (2 * h) + h)
    simp only [sub_add_cancel_left, sub_self, abs_zero, abs_neg, abs_of_pos hh] at hb1 hb2 hb3
    refine (mul_le_mul_of_nonneg_left ((abs_add_le _ _).trans (add_le_add le_rfl (abs_add_le _ _))) hc).trans ?_
    linarith
  rw [hdiff, abs_mul, abs_of_nonneg (sq_nonneg h), mul_left_comm]
  have hsum : c * |∑ i : Fin N, ∑ j : Fin N, cellErr i j| ≤ ∑ _i : Fin N, ∑ _j : Fin N, 4 * L * h := by
    refine (mul_le_mul_of_nonneg_left ((Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ =>
      Finset.abs_sum_le_sum_abs _ _)) hc).trans ?_
    simp only [Finset.mul_sum]
    exact Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => hblock i j
  refine (mul_le_mul_of_nonneg_left hsum (sq_nonneg h)).trans_eq ?_
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  linear_combination (L * h * (2 * N * h + 1)) * hN

/-- **Concrete Unconditional Dyadic Cauchy Bound for `regPairKernel`:**
for every `0 < δ` and `h = 1 / (2 N)`, `δ³ |S_N(K_δ) - S_{2N}(K_δ)| ≤ h`. -/
theorem regPairKernel_dyadic_step_bound {δ : R} {k : R → R} (hk : IsRegInvDistSq δ k) (hδ : 0 < δ)
    {N : ℕ} {h : R} (hN : 2 * (N : R) * h = 1) :
    δ ^ 3 * |discretePairSum (regPairKernel k) (2 * h) N - discretePairSum (regPairKernel k) h (2 * N)| ≤ h := by
  have := subdivision_dyadic_step_bound (regPairKernel k) (L := 1) (pow_pos hδ 3).le
    (fun u₁ v₁ u₂ v₂ => by rw [one_mul]; exact regPairKernel_lipschitz hk hδ u₁ v₁ u₂ v₂) hN
  rwa [one_mul] at this

end Dyadic

end ContinuumSubdivision

/-! ## Part II. `S_3` / `H_3(q²)` Wedderburn Decomposition, Schur Duality & Proton `(k = -3, 2, 12)` -/

section S3WedderburnAndSchur

/-- The three partitions `(3)`, `(2,1)`, `(1³)` of `3` indexing the Wedderburn blocks of `H_3(q)`. -/
inductive Partition3 : Type
  | sym3
  | std21
  | sign111
  deriving DecidableEq, Repr

instance : Fintype Partition3 where
  elems := {.sym3, .std21, .sign111}
  complete x := by cases x <;> simp

/-- Classical Specht module dimension `d_λ` on `S_3`: `(1, 2, 1)`. -/
def spechtDim3 : Partition3 → ℕ
  | .sym3    => 1
  | .std21   => 2
  | .sign111 => 1

/-- Partition transpose / conjugation `λ ↦ λ*`: swaps `(3) ↔ (1³)` and fixes `(2,1)`. -/
def conjPart3 : Partition3 → Partition3
  | .sym3    => .sign111
  | .std21   => .std21
  | .sign111 => .sym3

theorem conjPart3_involutive (p : Partition3) : conjPart3 (conjPart3 p) = p := by
  cases p <;> rfl

/-- `(2,1)` is the **unique** self-conjugate partition of `3`, with Specht dimension `2`. -/
theorem conjPart3_fixed_iff (p : Partition3) :
    conjPart3 p = p ↔ p = .std21 := by
  cases p <;> decide

/-- Wedderburn dimension identity on `H_3`: `d_{(3)}² + d_{(2,1)}² + d_{(1³)}² = 6 = |S_3|`. -/
theorem wedderburn_dim_H3 :
    (∑ p : Partition3, (spechtDim3 p) ^ 2) = 6 := by
  decide

/-- **Regular-representation Wedderburn block decomposition of `E_cat`:**
Over any commutative ring `R`, weighting per-irrep functionals `E : Partition3 → R` by Specht
multiplicities `d_p` yields `E_{(3)} + 2 * E_{(2,1)} + E_{(1³)}`. -/
theorem ecat_regular_block_decomposition {R : Type*} [CommRing R] (E : Partition3 → R) :
    (∑ p : Partition3, (spechtDim3 p : R) * E p) =
      E .sym3 + 2 * E .std21 + E .sign111 := by
  have h : (Finset.univ : Finset Partition3) = {.sym3, .std21, .sign111} := rfl
  rw [h]
  simp [spechtDim3]
  ring

/-- Schur elements `c_p(Q)` of `H_3(Q)` (`(T_i - Q)(T_i + 1) = 0`, Geck–Pfeiffer §10.5) for a unit `Q` of any
commutative ring:
`c_{(3)}(Q) = (1 + Q)(1 + Q + Q²)`, `c_{(2,1)}(Q) = (1 + Q + Q²) Q⁻¹`,
`c_{(1³)}(Q) = (1 + Q)(1 + Q + Q²) Q⁻³`. -/
def schurH3 {R : Type*} [CommRing R] (Q : Rˣ) : Partition3 → R
  | .sym3    => (1 + Q) * (1 + Q + Q ^ 2)
  | .std21   => (1 + Q + Q ^ 2) * ↑Q⁻¹
  | .sign111 => (1 + Q) * (1 + Q + Q ^ 2) * ↑Q⁻¹ ^ 3

section Schur

variable {R : Type*} [CommRing R]

/-- **Schur conjugate-transpose duality on `H_3(Q)`:**
Inverting `Q ↦ Q⁻¹` exchanges `(3)` with `(1³)` and leaves `(2,1)` strictly invariant:
`schurH3 Q⁻¹ p = schurH3 Q (conjPart3 p)`. -/
theorem schurH3_conj_duality (Q : Rˣ) (p : Partition3) :
    schurH3 Q⁻¹ p = schurH3 Q (conjPart3 p) := by
  have h := Q.mul_inv
  cases p <;> simp only [schurH3, conjPart3, inv_inv]
  · linear_combination (-(↑Q⁻¹ ^ 2 * (Q : R) ^ 2) - 2 * ↑Q⁻¹ ^ 2 * Q - 2 * ↑Q⁻¹ ^ 2 - 2 * ↑Q⁻¹
      - (Q : R) * ↑Q⁻¹ - 1) * h
  · linear_combination ((↑Q⁻¹ : R) - Q) * h
  · linear_combination ((Q : R) ^ 2 * ↑Q⁻¹ ^ 2 + 2 * (Q : R) ^ 2 * ↑Q⁻¹ + 2 * (Q : R) ^ 2 + 2 * Q +
      (Q : R) * ↑Q⁻¹ + 1) * h

/-- The inverses of the three Schur elements, in terms of the inverse `s₃` of `c_{(3)}(Q)`:
`1 / c_{(2,1)} = Q (1 + Q) s₃` and `1 / c_{(1³)} = Q³ s₃`. -/
theorem schurH3_inverses {Q : Rˣ} {s : Partition3 → R} (hs : ∀ p, schurH3 Q p * s p = 1) :
    s .std21 = Q * (1 + Q) * s .sym3 ∧ s .sign111 = (Q : R) ^ 3 * s .sym3 := by
  have h := Q.mul_inv
  have h3 := hs .sym3
  have h2 := hs .std21
  have h1 := hs .sign111
  simp only [schurH3] at h1 h2 h3
  have h2' : (1 + (Q : R) + Q ^ 2) * s .std21 = Q := by
    linear_combination (Q : R) * h2 - (1 + (Q : R) + Q ^ 2) * s .std21 * h
  have h1' : (1 + (Q : R)) * (1 + Q + Q ^ 2) * s .sign111 = (Q : R) ^ 3 := by
    linear_combination (Q : R) ^ 3 * h1 - (1 + (Q : R)) * (1 + Q + Q ^ 2) * s .sign111 *
      ((Q : R) ^ 2 * ↑Q⁻¹ ^ 2 + Q * ↑Q⁻¹ + 1) * h
  constructor
  · linear_combination (1 + (Q : R)) * s .sym3 * h2' - s .std21 * h3
  · linear_combination s .sym3 * h1' - s .sign111 * h3

/-- **Molien / symmetrizing-trace unit identity on `H_3(Q)`:**
`1 / c_{(3)}(Q) + 2 / c_{(2,1)}(Q) + 1 / c_{(1³)}(Q) = 1` whenever the three Schur elements are units, with inverses
`s p`. -/
theorem schurH3_molien_sum_eq_one {Q : Rˣ} {s : Partition3 → R} (hs : ∀ p, schurH3 Q p * s p = 1) :
    (∑ p : Partition3, (spechtDim3 p : R) * s p) = 1 := by
  rw [ecat_regular_block_decomposition, (schurH3_inverses hs).1, (schurH3_inverses hs).2]
  have h3 := hs .sym3
  simp only [schurH3] at h3
  linear_combination h3

/-- **Uniqueness of the `(2,1)` multiplicity `k₂ = 2` in the Molien sum:**
when the three Schur elements are units, `1 / c_{(3)}(Q) + m / c_{(2,1)}(Q) + 1 / c_{(1³)}(Q) = 1`
holds if and only if `m = 2`. -/
theorem schurH3_std21_mult_unique {Q : Rˣ} {s : Partition3 → R} (hs : ∀ p, schurH3 Q p * s p = 1) (m : R) :
    s .sym3 + m * s .std21 + s .sign111 = 1 ↔ m = 2 := by
  have hsum := schurH3_molien_sum_eq_one hs
  rw [ecat_regular_block_decomposition] at hsum
  constructor
  · intro hm
    linear_combination schurH3 Q .std21 * (hm - hsum) - (m - 2) * hs .std21
  · rintro rfl
    exact hsum

/-- Balanced quantum factorial `[3]_q! = (q² + 1 + q⁻²) * (q + q⁻¹)`. -/
def qFact3Balanced (q : Rˣ) : R :=
  ((q : R) ^ 2 + 1 + ↑q⁻¹ ^ 2) * (q + ↑q⁻¹)

/-- **Balanced-variable forms of all three `H_3(q²)` Schur elements:**
`c_{(3)}(q²) = q³ [3]_q!`, `c_{(2,1)}(q²) = q² + 1 + q⁻² = [3]_q`, and
`c_{(1³)}(q²) = q⁻³ [3]_q!` (identifying `k₁ = -3` in `F_Bor` with the sign Schur element). -/
theorem schurH3_balanced_forms (q : Rˣ) :
    schurH3 (q ^ 2) .sym3 = (q : R) ^ 3 * qFact3Balanced q ∧
    schurH3 (q ^ 2) .std21 = (q : R) ^ 2 + 1 + ↑q⁻¹ ^ 2 ∧
    schurH3 (q ^ 2) .sign111 = ↑q⁻¹ ^ 3 * qFact3Balanced q := by
  have h := q.mul_inv
  have h2 : (q : R) ^ 2 * ↑q⁻¹ ^ 2 = 1 := by rw [← mul_pow, h, one_pow]
  have h3 : schurH3 (q ^ 2) .sym3 = (q : R) ^ 3 * qFact3Balanced q := by
    simp only [schurH3, qFact3Balanced, Units.val_pow_eq_pow_val]
    have e1 : (q : R) * (q + ↑q⁻¹) = 1 + q ^ 2 := by linear_combination h
    have e2 : (q : R) ^ 2 * (q ^ 2 + 1 + ↑q⁻¹ ^ 2) = 1 + q ^ 2 + (q ^ 2) ^ 2 := by linear_combination h2
    rw [← e2, ← e1]; ring
  refine ⟨h3, ?_, ?_⟩
  · simp only [schurH3, Units.val_pow_eq_pow_val, ← inv_pow]
    linear_combination (1 + (q : R) ^ 2) * h2
  · have h3' : schurH3 (q ^ 2) .sign111 = (↑q⁻¹ : R) ^ 6 * schurH3 (q ^ 2) .sym3 := by
      simp only [schurH3, Units.val_pow_eq_pow_val, ← inv_pow]; ring
    rw [h3', h3]
    have h33 : (q : R) ^ 3 * ↑q⁻¹ ^ 3 = 1 := by rw [← mul_pow, h, one_pow]
    linear_combination (↑q⁻¹ : R) ^ 3 * qFact3Balanced q * h33

/-- **Uniqueness of `k₁ = -3` as the sign-block Schur exponent:**
Over an ordered commutative ring, for a unit `0 < q` with `q ≠ 1` and any integer `k : ℤ`,
`q ^ k * [3]_q! = c_{(1³)}(q²) ↔ k = -3`. -/
theorem proton_k_minus3_sign_schur_iff [LinearOrder R] [IsStrictOrderedRing R] {q : Rˣ} (hq_pos : 0 < (q : R))
    (hq1 : q ≠ 1) (k : ℤ) :
    ((q ^ k : Rˣ) : R) * qFact3Balanced q = schurH3 (q ^ 2) .sign111 ↔ k = -3 := by
  have hqf_ne : qFact3Balanced q ≠ 0 := by
    have hqi : 0 < (↑q⁻¹ : R) := Units.inv_pos.mpr hq_pos
    unfold qFact3Balanced
    positivity
  have hrhs : (↑q⁻¹ : R) ^ 3 = ((q ^ (-3 : ℤ) : Rˣ) : R) := by
    rw [← Units.val_pow_eq_pow_val, inv_pow, zpow_neg]; rfl
  rw [(schurH3_balanced_forms q).2.2, hrhs, (mul_left_injective₀ hqf_ne).eq_iff, Units.val_inj]
  refine ⟨fun h => ?_, fun h => by rw [h]⟩
  have h1 : q ^ (k + 3) = 1 := by rw [zpow_add, h, ← zpow_add, neg_add_cancel, zpow_zero]
  have h2 : q ^ (k + 3).natAbs = 1 := by
    rcases Int.natAbs_eq (k + 3) with e | e <;> rw [e] at h1
    · exact_mod_cast h1
    · rw [zpow_neg, inv_eq_one] at h1
      exact_mod_cast h1
  by_contra hk
  refine hq1 (Units.ext ((pow_eq_one_iff_of_nonneg hq_pos.le (n := (k + 3).natAbs) (by omega)).1 ?_))
  rw [← Units.val_pow_eq_pow_val, h2, Units.val_one]

end Schur

/-- **Classical `Q = 1` Schur values and `2 · 6 = 12` connection to `ProtonBorromeanAssembly`:**
At `Q = 1`, `c_{(3)}(1) = c_{(1³)}(1) = 6 = |S_3|`, `c_{(2,1)}(1) = 3`, and
`dim S^{(2,1)} · c_{(1³)}(1) = 2 · 6 = 12`, matching the conditional assembly parameters of
`QOU.AppendixQValues.ProtonBorromeanAssembly`. -/
theorem proton_structural_integers_12 {R : Type*} [CommRing R]
    [A : QOU.AppendixQValues.ProtonBorromeanAssembly R] :
    schurH3 (1 : Rˣ) .sym3 = (6 : R) ∧
    schurH3 (1 : Rˣ) .std21 = (3 : R) ∧
    schurH3 (1 : Rˣ) .sign111 = (6 : R) ∧
    (spechtDim3 .std21 : R) * schurH3 (1 : Rˣ) .sign111 = 12 ∧
    A.protonMass =
      (spechtDim3 .std21 : R) * A.mMu * A.fBor -
        ((spechtDim3 .std21 : R) * schurH3 (1 : Rˣ) .sign111) * A.mE := by
  have hc3 : schurH3 (1 : Rˣ) .sym3 = (6 : R) := by simp [schurH3]; ring
  have hc21 : schurH3 (1 : Rˣ) .std21 = (3 : R) := by simp [schurH3]; ring
  have hc111 : schurH3 (1 : Rˣ) .sign111 = (6 : R) := by simp [schurH3]; ring
  have h12 : (spechtDim3 .std21 : R) * schurH3 (1 : Rˣ) .sign111 = 12 := by
    rw [hc111]; simp [spechtDim3]; ring
  refine ⟨hc3, hc21, hc111, h12, ?_⟩
  rw [QOU.AppendixQValues.proton_mass_substrate_identity R, h12]
  simp [spechtDim3]

end S3WedderburnAndSchur

/-! ## Part III. Intra-Nucleon Borromean EM Self-Energy & Scheme-Comparable `m_d - m_u`
(`qou-37y0`, `qou-17mq`, `qou-zp6a`, `qou-awxv` Gate G-II) -/

section IntraNucleonBorromeanEM

/-- Constituent quark charges of the proton `p = (u, u, d) = (2/3, 2/3, -1/3)`, in units of `1/3`. -/
def protonCharges (R : Type*) [CommRing R] : Fin 3 → R
  | 0 => 2
  | 1 => 2
  | 2 => -1

/-- Constituent quark charges of the neutron `n = (d, d, u) = (-1/3, -1/3, 2/3)`, in units of `1/3`. -/
def neutronCharges (R : Type*) [CommRing R] : Fin 3 → R
  | 0 => -1
  | 1 => -1
  | 2 => 2

/-- Unordered pairwise charge-product sum `Q₀ Q₁ + Q₀ Q₂ + Q₁ Q₂`. -/
def pairChargeSum {R : Type*} [CommRing R] (Q : Fin 3 → R) : R :=
  Q 0 * Q 1 + Q 0 * Q 2 + Q 1 * Q 2

/-- Sum of squared constituent charges `Q₀² + Q₁² + Q₂²`. -/
def selfChargeSum {R : Type*} [CommRing R] (Q : Fin 3 → R) : R :=
  ∑ i : Fin 3, (Q i) ^ 2

/-- **Three-body charge-square decomposition:**
`(Q₀ + Q₁ + Q₂)² = (Q₀² + Q₁² + Q₂²) + 2 * (Q₀ Q₁ + Q₀ Q₂ + Q₁ Q₂)`. -/
theorem charge_sq_sum_rule {R : Type*} [CommRing R] (Q : Fin 3 → R) :
    (∑ i : Fin 3, Q i) ^ 2 = selfChargeSum Q + 2 * pairChargeSum Q := by
  unfold selfChargeSum pairChargeSum
  simp [Fin.sum_univ_three]
  ring

/-- **Proton pairwise quark-charge sum vanishes identically (`4/9 - 2/9 - 2/9 = 0`):** -/
theorem proton_pair_charge_sum_eq_zero (R : Type*) [CommRing R] :
    pairChargeSum (protonCharges R) = 0 := by
  unfold pairChargeSum protonCharges
  ring

/-- **Neutron pairwise quark-charge sum equals `-1/3` (`1/9 - 2/9 - 2/9 = -1/3`)**, in units of `1/9`: `-3`. -/
theorem neutron_pair_charge_sum_eq_neg_third (R : Type*) [CommRing R] :
    pairChargeSum (neutronCharges R) = -3 := by
  unfold pairChargeSum neutronCharges
  ring

/-- **Proton-minus-neutron pairwise charge-product difference equals `+1/3`**, in units of `1/9`: `3`. -/
theorem pn_pair_charge_diff_eq_third (R : Type*) [CommRing R] :
    pairChargeSum (protonCharges R) - pairChargeSum (neutronCharges R) = 3 := by
  rw [proton_pair_charge_sum_eq_zero, neutron_pair_charge_sum_eq_neg_third]
  ring

/-- **Proton-minus-neutron constituent self-charge-square difference equals `+1/3`:**
`∑_i Q_i²(p) = 1`, `∑_i Q_i²(n) = 2/3`, and the difference is `1/3`; in units of `1/9` these are `9`, `6`, `3`. -/
theorem pn_self_charge_diff_eq_third (R : Type*) [CommRing R] :
    selfChargeSum (protonCharges R) = 9 ∧
    selfChargeSum (neutronCharges R) = 6 ∧
    selfChargeSum (protonCharges R) - selfChargeSum (neutronCharges R) = 3 := by
  unfold selfChargeSum protonCharges neutronCharges
  simp only [Fin.sum_univ_three]
  refine ⟨by ring, by ring, by ring⟩

/-- **Gate G-II Linear-Milnor Odd-Parity Obstruction (`sm-gating-objects.md` §2):**
If a functional `F` of the Milnor triple linking number `μ`, with values in a group in which `2 x = 0` only for
`x = 0`, is odd (`F (-μ) = -F μ`) and invariant under exchanging the two identical quarks (`F (-μ) = F μ`), then
`F μ = 0`. -/
theorem odd_milnor_functional_vanishes {R A : Type*} [Neg R] [AddCommGroup A] (h2 : ∀ x : A, x + x = 0 → x = 0)
    (F : R → A) (hodd : ∀ μ : R, F (-μ) = -F μ) {μ : R} (hexch : F (-μ) = F μ) :
    F μ = 0 :=
  h2 _ (by nth_rw 1 [← hexch]; rw [hodd, neg_add_cancel])

/-- Pairwise linking numbers `(lk12, lk13, lk23)` and Milnor triple linking invariant `mu123`
of an oriented 3-component link. -/
structure Link3TripleData (R : Type*) where
  lk12 : R
  lk13 : R
  lk23 : R
  mu123 : R

/-- Exchanging strands `1 ↔ 2` swaps `lk13 ↔ lk23` and reverses the sign of `mu123`. -/
def swapStrands12 {R : Type*} [Neg R] (L : Link3TripleData R) : Link3TripleData R :=
  { lk12 := L.lk12, lk13 := L.lk23, lk23 := L.lk13, mu123 := -L.mu123 }

/-- The 3-component unlink (`lk_ij = 0`, `μ̄_{123} = 0`). -/
def unlink3 (R : Type*) [Zero R] : Link3TripleData R :=
  ⟨0, 0, 0, 0⟩

/-- Positive-chirality Borromean link `B_3^+` (`lk_ij = 0`, `μ̄_{123} = +1`). -/
def borromeanPos (R : Type*) [Zero R] [One R] : Link3TripleData R :=
  ⟨0, 0, 0, 1⟩

/-- Negative-chirality Borromean link `B_3^-` (`lk_ij = 0`, `μ̄_{123} = -1`). -/
def borromeanNeg (R : Type*) [Zero R] [One R] [Neg R] : Link3TripleData R :=
  ⟨0, 0, 0, -1⟩

/-- Even quadratic Milnor invariant `μ̄_{123}²`. -/
def evenMilnorSq {R : Type*} [CommRing R] (L : Link3TripleData R) : R :=
  L.mu123 ^ 2

/-- **Even Milnor `μ̄_{123}²` resolves Gate G-II's parity & unlink obstructions:**
1. Every functional `G` of pairwise linking alone agrees on `B_3^+`, `B_3^-`, and `unlink3`;
2. `evenMilnorSq` is strictly invariant under `1 ↔ 2` strand exchange (`(-μ)² = μ²`);
3. `evenMilnorSq` equals `0` on `unlink3` and `+1` on both `B_3^+` and `B_3^-` (`1 ≠ 0`). -/
theorem even_milnor_sq_distinguishes_borromean_from_unlink {R : Type*} [CommRing R] [Nontrivial R] :
    (∀ G : R → R → R → R,
      G (borromeanPos R).lk12 (borromeanPos R).lk13 (borromeanPos R).lk23 =
        G (unlink3 R).lk12 (unlink3 R).lk13 (unlink3 R).lk23 ∧
      G (borromeanNeg R).lk12 (borromeanNeg R).lk13 (borromeanNeg R).lk23 =
        G (unlink3 R).lk12 (unlink3 R).lk13 (unlink3 R).lk23) ∧
    (∀ L : Link3TripleData R, evenMilnorSq (swapStrands12 L) = evenMilnorSq L) ∧
    evenMilnorSq (unlink3 R) = 0 ∧
    evenMilnorSq (borromeanPos R) = 1 ∧
    evenMilnorSq (borromeanNeg R) = 1 ∧
    evenMilnorSq (borromeanPos R) ≠ evenMilnorSq (unlink3 R) := by
  refine ⟨fun G => ⟨rfl, rfl⟩, fun L => ?_, ?_, ?_, ?_, ?_⟩
  · unfold evenMilnorSq swapStrands12; ring
  · unfold evenMilnorSq unlink3; ring
  · unfold evenMilnorSq borromeanPos; ring
  · unfold evenMilnorSq borromeanNeg; ring
  · unfold evenMilnorSq borromeanPos unlink3
    simp only [one_pow, zero_pow (by decide : 2 ≠ 0), ne_eq]
    exact one_ne_zero

/-- `E` is the intra-nucleon Borromean electromagnetic self-energy with symmetric `μ̄_{123}²`-weighted
pairwise spatial kernel `μ² * K₀` and 1-body constituent self-energy scale `K_self`:
`E = (1/2) (∑_i Q_i²) K_self + μ² K₀ (∑_{i<j} Q_i Q_j)`. With the charges `Q` in units of `1/3` this is
`18 E = (∑_i Q_i²) K_self + 2 μ² K₀ (∑_{i<j} Q_i Q_j)`. -/
def IsIntraNucleonEM {R : Type*} [CommRing R] (Q : Fin 3 → R) (μ K₀ K_self E : R) : Prop :=
  18 * E = selfChargeSum Q * K_self + 2 * μ ^ 2 * K₀ * pairChargeSum Q

/-- **Exact `p - n` intra-nucleon EM splitting formula**, multiplied by `18`:
`18 (E_EM(p) - E_EM(n)) = 3 K_self + 6 μ² K₀`, that is `E_EM(p) - E_EM(n) = (1/6) K_self + (1/3) μ² K₀`. -/
theorem intraNucleonEM_pn_diff {R : Type*} [CommRing R] {μ K₀ K_self Ep En : R}
    (hp : IsIntraNucleonEM (protonCharges R) μ K₀ K_self Ep)
    (hn : IsIntraNucleonEM (neutronCharges R) μ K₀ K_self En) :
    18 * (Ep - En) = 3 * K_self + 6 * μ ^ 2 * K₀ := by
  unfold IsIntraNucleonEM at hp hn
  linear_combination hp - hn + K_self * (pn_self_charge_diff_eq_third R).2.2 +
    2 * μ ^ 2 * K₀ * pn_pair_charge_diff_eq_third R

/-- **Pure-pairwise Borromean EM self-energies (`K_self = 0`, `μ² = 1`), multiplied by `18`:**
On `B_3^±`, `E_EM(p) = 0`, `E_EM(n) = -(1/3) K₀`, and `ΔE_EM(p - n) = +(1/3) K₀`. -/
theorem intraNucleonEM_borromean_pure_pair {R : Type*} [CommRing R] {μ K₀ Ep En : R} (hμ : μ ^ 2 = 1)
    (hp : IsIntraNucleonEM (protonCharges R) μ K₀ 0 Ep) (hn : IsIntraNucleonEM (neutronCharges R) μ K₀ 0 En) :
    18 * Ep = 0 ∧ 18 * En = -(6 * K₀) ∧ 18 * (Ep - En) = 6 * K₀ := by
  have hd := intraNucleonEM_pn_diff hp hn
  unfold IsIntraNucleonEM at hp
  rw [proton_pair_charge_sum_eq_zero] at hp
  have h1 : 18 * Ep = 0 := by linear_combination hp
  refine ⟨h1, ?_, ?_⟩
  · linear_combination h1 - hd - 6 * K₀ * hμ
  · linear_combination hd + 6 * K₀ * hμ

/-- **Scheme-Comparable `m_d - m_u` Decomposition (`qou-37y0`, Gate G-II):**
Over an ordered commutative ring, on `B_3^±` (`μ² = 1`) with repulsive pairwise scale `0 < K₀`
and `0 ≤ K_self`, subtracting the intra-nucleon EM shift (`Δm_np = (m_d - m_u)_scheme - ΔE_EM(p-n)`)
yields
`(m_d - m_u)_scheme = Δm_np + (1/6) K_self + (1/3) K₀ > Δm_np` (stated multiplied by `6`),
explaining structurally why current-quark `m_d - m_u` exceeds `m_n - m_p`. -/
theorem strong_md_sub_mu_decomposition {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (deltaM_np_tot : R) {μ K₀ K_self Ep En : R} (hμ : μ ^ 2 = 1) (hK₀ : 0 < K₀) (hK_self : 0 ≤ K_self)
    (hp : IsIntraNucleonEM (protonCharges R) μ K₀ K_self Ep)
    (hn : IsIntraNucleonEM (neutronCharges R) μ K₀ K_self En) :
    6 * (deltaM_np_tot + (Ep - En)) = 6 * deltaM_np_tot + K_self + 2 * K₀ ∧
    deltaM_np_tot < deltaM_np_tot + (Ep - En) := by
  have hd := intraNucleonEM_pn_diff hp hn
  rw [hμ] at hd
  constructor <;> linarith

/-- **Charge-Unit `L_cal` Route-1 Self-Consistent Positivity (`qou-awxv` item 1):**
Under `Δ_EM(p - n) = α * m_model * f` (equivalently pure-pairwise `K₀ = 3 * α * m_model * f`,
`K_self = 0` on `μ² = 1`), any positive coupling `0 < α`, positive self-consistent nucleon mass
`0 < m_model`, and positive dimensionless Borromean shape factor `0 < f` give
`Δ_EM(p - n) > 0` and `(m_d - m_u)_scheme = Δm_np + α * m_model * f > Δm_np`. -/
theorem route1_self_consistent_em_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (deltaM_np_tot : R) {μ α m_model f Ep En : R} (hμ : μ ^ 2 = 1) (hα : 0 < α) (hm : 0 < m_model) (hf : 0 < f)
    (hp : IsIntraNucleonEM (protonCharges R) μ (3 * α * m_model * f) 0 Ep)
    (hn : IsIntraNucleonEM (neutronCharges R) μ (3 * α * m_model * f) 0 En) :
    Ep - En = α * m_model * f ∧ 0 < Ep - En ∧ deltaM_np_tot < deltaM_np_tot + (Ep - En) := by
  have hpos : 0 < α * m_model * f := mul_pos (mul_pos hα hm) hf
  have hd := (intraNucleonEM_borromean_pure_pair hμ hp hn).2.2
  have he : Ep - En = α * m_model * f := by linarith
  rw [he]
  exact ⟨rfl, hpos, by linarith⟩

/-- **Single-Nucleon Intra-Baryon EM Cancels Identically in Nuclear Binding (`sm-gating-objects.md` §2):**
Over any commutative ring `R`, if free nucleon masses split as `m_p = m_p0 + e_p` and
`m_n = m_n0 + e_n` and a nucleus `(Z, N)` has mass
`M(Z, N) = Z * (m_p0 + e_p) + N * (m_n0 + e_n) - B_inter`, then the nuclear binding energy
`Z * m_p + N * m_n - M(Z, N)` equals `B_inter` independently of `e_p` and `e_n`. -/
theorem intranucleon_em_cancels_in_nuclear_binding {R : Type*} [CommRing R]
    (Z N m_p0 m_n0 e_p e_n B_inter : R) :
    Z * (m_p0 + e_p) + N * (m_n0 + e_n) -
      (Z * (m_p0 + e_p) + N * (m_n0 + e_n) - B_inter) = B_inter := by
  ring

/-- O2 zero-mean neutralized `H³` Green's kernel `(u + 1)/(u - 1) - c₀` (`u = e^{2α} > 1`), with `v` the inverse of
`u - 1`. -/
def h3GreenO2 {R : Type*} [CommRing R] (u v c₀ : R) : R :=
  (u + 1) * v - c₀

/-- **O2 Neutralized `H³` Green's Kernel Positivity Window (`qou-17mq`, `qou-zp6a`):**
Over an ordered commutative ring, for `1 < u` with `u - 1` a unit with inverse `v`:
1. At the infinite-volume boundary `c₀ = 1` (decaying Green's function),
   the kernel is `2 / (u - 1) = 2 v > 0`;
2. For any constant `c₀`, the kernel is positive iff `(c₀ - 1) u < c₀ + 1`. For a finite-volume zero-mean Robin
   constant `1 < c₀` (such as `c₀(B_3) > 1`) this is `u < (c₀ + 1) / (c₀ - 1)`: repulsive at short intra-baryon
   separation and sign-changing across `u* = (c₀ + 1) / (c₀ - 1)`, as zero-mean neutrality requires. -/
theorem o2_neutralized_h3_green_positivity_window {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {u v : R} (hv : (u - 1) * v = 1) (hu : 1 < u) (c₀ : R) :
    (h3GreenO2 u v 1 = 2 * v ∧ 0 < h3GreenO2 u v 1) ∧ (0 < h3GreenO2 u v c₀ ↔ (c₀ - 1) * u < c₀ + 1) := by
  have hv0 : 0 < v := (pos_iff_pos_of_mul_pos (by rw [hv]; exact one_pos)).1 (sub_pos.2 hu)
  have hdec : h3GreenO2 u v 1 = 2 * v := by
    unfold h3GreenO2; linear_combination hv
  have hrew : h3GreenO2 u v c₀ = ((c₀ + 1) - (c₀ - 1) * u) * v := by
    unfold h3GreenO2; linear_combination c₀ * hv
  rw [hrew, mul_pos_iff_of_pos_right hv0, sub_pos, hdec]
  exact ⟨⟨rfl, mul_pos two_pos hv0⟩, Iff.rfl⟩

end IntraNucleonBorromeanEM

end QOU.QBeta.ContinuumECatIntraNucleonEM
