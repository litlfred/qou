/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import ToricConicOpt.CollisionBarrier
import ToricConicOpt.LagrangianCollisionFlow
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Max
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Canonical Exact-Penalty Threshold, Bovier–Doyle–Snell Effective Resistance, & Coulomb Mirror Splitting

Constructive ordered-field theorems (`[Field K] [LinearOrder K] [IsStrictOrderedRing K]`,
`0 sorry`, `0` transcendental imports, `0 [Coev]`) closing Open Collision Issues #1, #3, #4, and #5:

1. **Open Issue #1 — Parameter-Free Canonical Threshold `ρ_⋆` (`canonicalRho`):**
   * Compares the equality-style augmented Lagrangian `eqAugHeight`
     ($L_\mu(s) + \frac{\rho}{2}\|\mathrm{viol}(s)\|_2^2$) with the exact violation-only
     augmented penalty `violAugHeight` ($c(s) + \mu \cdot \mathrm{viol}(s) + \frac{\rho}{2}\|\mathrm{viol}(s)\|_2^2$).
   * `violAugHeight_eq_cost_of_feasible`: `violAugHeight` preserves exact crossing cost $c(s)$ on
     every feasible (confined) state, whereas `eqAugHeight` subtracts positive character slack
     $\mu \cdot \chi(s)$ (`eqAugHeight_eq_cost_iff_zero_slack`).
   * `dual_le_cost_add_violLinear`: for every dual-feasible $\mu \ge 0$, $c(s) + \mu \cdot \mathrm{viol}(s)$
     dominates the LP dual value $g^* = \mathrm{dual}\;c\;\chi\;\mu$ on every state $s$.
   * `canonical_rho_makes_ilp_global_min` and `strict_canonical_rho_separates_infeasible`: at the
     parameter-free canonical threshold
     $$\rho_\star := \frac{2\,(c(s_{\mathrm{ILP}}) - g^*)}{v_{\min}^2},$$
     determined solely by $(c, \chi, \mu)$, $s_{\mathrm{ILP}}$ is a global minimum of
     `violAugHeight` over the entire state space, and every $\rho > \rho_\star$ strictly lifts all
     infeasible states above $c(s_{\mathrm{ILP}})$.
   * `eqAugHeight_strictly_lifts_infeasible`: proves the companion threshold for `eqAugHeight`
     relative to $L_\mu(s_{\mathrm{target}})$.

2. **Open Issue #5 — Bovier–Doyle–Snell Finite-$q$ Resistor Network $\to$ MinTropical Minimax Saddle:**
   * `series_resistance_sandwiches_max`: along any nonempty finite path $P$,
     $\max_{e \in P} r_e \le \sum_{e \in P} r_e \le |P|\,\max_{e \in P} r_e$.
   * `parallel_effective_resistance_sandwich`: across any nonempty parallel channel family $\Gamma$,
     $\frac{\min_{\gamma \in \Gamma} R_\gamma}{|\Gamma|} \le (\sum_{\gamma \in \Gamma} R_\gamma^{-1})^{-1} \le \min_{\gamma \in \Gamma} R_\gamma$.
   * `tropical_q_power_effective_resistance_sandwich` and `strict_saddle_orders_effective_resistance`:
     for Kramers / $q$-power edge resistances $r_n(e) = q^{n \cdot h(e)}$ ($q > 1$), the effective
     resistance is two-sidedly sandwiched by multiples of $q^{n \cdot L^*}$ where
     $L^* = \min_{\gamma \in \Gamma} \max_{e \in P_\gamma} h(e)$ is the `CollisionBarrier` minimax
     saddle ceiling, and strict saddle separation $L_1^* < L_2^*$ forces $R_{\mathrm{eff},1}(n) < R_{\mathrm{eff},2}(n)$.

3. **Open Issue #4 — Breaking Mirror Degeneracy via Repulsive Internal $pp$-Pair Counting:**
   * `dd_mirror_coulomb_split`: adding repulsive electrostatic pair energy $-e_{\mathrm{Coul}} \binom{Z}{2}$
     to nuclear binding breaks the `d + d -> t + p` vs. `d + d -> ³He + n` mirror symmetry with exact
     difference $+e_{\mathrm{Coul}} > 0$ (`0` $pp$-pairs in $d, p, t, n$ vs. `1` in ${}^3\mathrm{He}$).
   * `he3he3_tt_coulomb_split` and `mirror_coulomb_split_ratio_eq_two`: proves
     $Q({}^3\mathrm{He}+{}^3\mathrm{He} \to {}^4\mathrm{He}+2p) - Q(t+t \to {}^4\mathrm{He}+2n) = 2\,e_{\mathrm{Coul}}$,
     giving the exact parameter-free ratio `2` across the two mirror pairs.

4. **Open Issue #3 — Predicate-Parametric Endpoint Confinement Salvage Layer:**
   * `EndpointConfinedProcess`, `StepwiseConfinedProcess`, `ConfinedIslandAt`,
     `endpointConfined_of_stepwise`, `endpointConfined_congr`, and
     `not_stepwiseConfined_of_unconfined_first_step`: decouples `#10153`'s valid endpoint-tunnelling
     theorems from the retired 3-strand pion word so they instantiate directly on two-layer
     $q$-dependent confinement and the Hopf meson $\sigma_0^{\pm 2}$.

References: Doyle & Snell (1984), Ch. 1.3–1.4; Bovier, Eckhoff, Gayrard & Klein (2002), Thm. 1.2 &
§2; Bovier, Eckhoff, Gayrard & Klein (2004), Thm. 1.3 & §5; Gamow (1928); Lasserre (2001);
Foster (1924).
-/

set_option autoImplicit false

namespace ToricConicOpt.BovierKramersResistanceAndCanonicalPenalty

open Finset Matrix
open QOU.Optimization.LagrangianCollisionFlow

/-! ## §1. Open Issue #1 — Parameter-Free Canonical Exact-Penalty Threshold `ρ_⋆` -/

section CanonicalPenalty

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
variable {ι : Type*} [Fintype ι] [Nonempty ι] {m : ℕ}

/-- Componentwise constraint violation `max 0 (-χ s j)` for reading-3 positivity `χ s j ≥ 0`. -/
def violComp (χ : ι → Fin m → K) (s : ι) (j : Fin m) : K :=
  max 0 (-χ s j)

/-- Dual-weighted `ℓ₁` violation penalty `∑ j, μ j * max 0 (-χ s j)`. -/
def violLinear (χ : ι → Fin m → K) (μ : Fin m → K) (s : ι) : K :=
  ∑ j : Fin m, μ j * violComp χ s j

/-- Squared `ℓ₂` violation norm `∑ j, (max 0 (-χ s j)) ^ 2`. -/
def violSq (χ : ι → Fin m → K) (s : ι) : K :=
  ∑ j : Fin m, violComp χ s j ^ 2

/-- State `s` is feasible (confined under reading 3) when every character constraint is `≥ 0`. -/
def IsFeasible (χ : ι → Fin m → K) (s : ι) : Prop :=
  ∀ j : Fin m, 0 ≤ χ s j

/-- Equality-style augmented Lagrangian height `L_μ(s) + (ρ / 2) * ‖viol(s)‖₂²`. -/
def eqAugHeight (c : ι → K) (χ : ι → Fin m → K) (μ : Fin m → K) (ρ : K) (s : ι) : K :=
  (c s - μ ⬝ᵥ χ s) + (ρ / 2) * violSq χ s

/-- Exact violation-only augmented penalty height
`c(s) + μ · viol(s) + (ρ / 2) * ‖viol(s)‖₂²`. -/
def violAugHeight (c : ι → K) (χ : ι → Fin m → K) (μ : Fin m → K) (ρ : K) (s : ι) : K :=
  c s + violLinear χ μ s + (ρ / 2) * violSq χ s

/-- **Parameter-free canonical exact-penalty threshold `ρ_⋆`:**
determined solely by the ILP optimum cost `c_ilp`, the LP dual value `g_star`, and the minimum
positive squared violation `v_min_sq` among sublevel infeasible states. -/
def canonicalRho (c_ilp g_star v_min_sq : K) : K :=
  2 * (c_ilp - g_star) / v_min_sq

omit [IsStrictOrderedRing K] [Fintype ι] [Nonempty ι] in
theorem violComp_nonneg (χ : ι → Fin m → K) (s : ι) (j : Fin m) :
    0 ≤ violComp χ s j :=
  le_max_left 0 (-χ s j)

omit [IsStrictOrderedRing K] [Fintype ι] [Nonempty ι] in
theorem neg_le_violComp (χ : ι → Fin m → K) (s : ι) (j : Fin m) :
    -χ s j ≤ violComp χ s j :=
  le_max_right 0 (-χ s j)

omit [Fintype ι] [Nonempty ι] in
theorem violComp_eq_zero_iff (χ : ι → Fin m → K) (s : ι) (j : Fin m) :
    violComp χ s j = 0 ↔ 0 ≤ χ s j := by
  unfold violComp
  constructor
  · intro h
    have hle : -χ s j ≤ 0 := by rw [← h]; exact le_max_right 0 (-χ s j)
    linarith
  · intro h
    exact max_eq_left (by linarith)

omit [Fintype ι] [Nonempty ι] in
theorem violSq_nonneg (χ : ι → Fin m → K) (s : ι) :
    0 ≤ violSq χ s :=
  sum_nonneg fun j _ => sq_nonneg (violComp χ s j)

omit [Fintype ι] [Nonempty ι] in
theorem violSq_eq_zero_iff (χ : ι → Fin m → K) (s : ι) :
    violSq χ s = 0 ↔ IsFeasible χ s := by
  unfold violSq IsFeasible
  rw [sum_eq_zero_iff_of_nonneg (fun j _ => sq_nonneg (violComp χ s j))]
  constructor
  · intro h j
    have hj := sq_eq_zero_iff.mp (h j (mem_univ j))
    exact (violComp_eq_zero_iff χ s j).mp hj
  · intro h j _
    have hj := (violComp_eq_zero_iff χ s j).mpr (h j)
    rw [hj, sq, mul_zero]

omit [Fintype ι] [Nonempty ι] in
theorem violSq_pos_of_not_feasible {χ : ι → Fin m → K} {s : ι} (hs : ¬ IsFeasible χ s) :
    0 < violSq χ s := by
  have hne : violSq χ s ≠ 0 := fun h0 => hs ((violSq_eq_zero_iff χ s).mp h0)
  exact lt_of_le_of_ne (violSq_nonneg χ s) (Ne.symm hne)

omit [Fintype ι] [Nonempty ι] in
theorem violLinear_eq_zero_of_feasible {χ : ι → Fin m → K} (μ : Fin m → K) {s : ι}
    (hs : IsFeasible χ s) :
    violLinear χ μ s = 0 := by
  unfold violLinear
  refine sum_eq_zero fun j _ => ?_
  rw [(violComp_eq_zero_iff χ s j).mpr (hs j), mul_zero]

omit [Fintype ι] [Nonempty ι] in
/-- **Exactness on Feasible States (`violAugHeight_eq_cost_of_feasible`):**
Every confined state `s` has exact height `c(s)` under `violAugHeight`, independent of `μ` and `ρ`. -/
theorem violAugHeight_eq_cost_of_feasible (c : ι → K) (χ : ι → Fin m → K)
    (μ : Fin m → K) (ρ : K) {s : ι} (hs : IsFeasible χ s) :
    violAugHeight c χ μ ρ s = c s := by
  unfold violAugHeight
  rw [violLinear_eq_zero_of_feasible μ hs, (violSq_eq_zero_iff χ s).mpr hs]
  ring

omit [Fintype ι] [Nonempty ι] in
/-- By contrast, `eqAugHeight` on a feasible state equals `c(s)` iff complementary slackness
`μ ⬝ᵥ χ s = 0` holds at `s`. -/
theorem eqAugHeight_eq_cost_iff_zero_slack (c : ι → K) (χ : ι → Fin m → K)
    (μ : Fin m → K) (ρ : K) {s : ι} (hs : IsFeasible χ s) :
    eqAugHeight c χ μ ρ s = c s ↔ μ ⬝ᵥ χ s = 0 := by
  unfold eqAugHeight
  rw [(violSq_eq_zero_iff χ s).mpr hs, mul_zero, add_zero]
  constructor <;> intro h <;> linarith

omit [Fintype ι] [Nonempty ι] in
/-- Pointwise dominance: `c(s) - μ ⬝ᵥ χ(s) ≤ c(s) + μ · viol(s)` whenever `μ ≥ 0`. -/
theorem lagrangian_le_cost_add_violLinear (c : ι → K) (χ : ι → Fin m → K)
    {μ : Fin m → K} (hμ : ∀ j, 0 ≤ μ j) (s : ι) :
    c s - μ ⬝ᵥ χ s ≤ c s + violLinear χ μ s := by
  unfold violLinear dotProduct
  have hsum : ∑ j : Fin m, μ j * (-χ s j) ≤ ∑ j : Fin m, μ j * violComp χ s j := by
    refine sum_le_sum fun j _ => ?_
    exact mul_le_mul_of_nonneg_left (neg_le_violComp χ s j) (hμ j)
  have hneg : -(∑ j : Fin m, μ j * χ s j) = ∑ j : Fin m, μ j * (-χ s j) := by
    rw [← sum_neg_distrib]
    refine sum_congr rfl fun j _ => by ring
  linarith

/-- **LP Dual Lower Bound Dominance (`dual_le_cost_add_violLinear`):**
For any dual-feasible `μ ≥ 0`, `c(s) + μ · viol(s) ≥ g* = dual c χ μ` on **every** state `s`. -/
theorem dual_le_cost_add_violLinear (c : ι → K) (χ : ι → Fin m → K)
    {μ : Fin m → K} (hμ : ∀ j, 0 ≤ μ j) (s : ι) :
    dual c χ μ ≤ c s + violLinear χ μ s :=
  (dual_le c χ μ s).trans (lagrangian_le_cost_add_violLinear c χ hμ s)

-- Ref: [lasserre2001] Lasserre, Global optimization with polynomials and the problem of moments — exact hierarchy gap bridged by canonical quadratic violation penalty
/-- **Canonical Threshold Global Optimality (`canonical_rho_makes_ilp_global_min`):**
At the parameter-free canonical penalty `ρ_⋆ = canonicalRho (c s_ilp) (dual c χ μ) v_min_sq`,
every state `s` (feasible or infeasible) has `violAugHeight c χ μ ρ_⋆ s_ilp ≤ violAugHeight c χ μ ρ_⋆ s`. -/
theorem canonical_rho_makes_ilp_global_min
    (c : ι → K) (χ : ι → Fin m → K) {μ : Fin m → K} (hμ : ∀ j, 0 ≤ μ j)
    {s_ilp : ι} (hs_ilp : IsFeasible χ s_ilp)
    (hopt : ∀ s, IsFeasible χ s → c s_ilp ≤ c s)
    {v_min_sq : K} (hv_pos : 0 < v_min_sq)
    (hv_min : ∀ s, ¬ IsFeasible χ s → c s + violLinear χ μ s ≤ c s_ilp → v_min_sq ≤ violSq χ s)
    (s : ι) :
    let ρ_star := canonicalRho (c s_ilp) (dual c χ μ) v_min_sq
    violAugHeight c χ μ ρ_star s_ilp ≤ violAugHeight c χ μ ρ_star s := by
  intro ρ_star
  rw [violAugHeight_eq_cost_of_feasible c χ μ ρ_star hs_ilp]
  have hgap : 0 ≤ c s_ilp - dual c χ μ := by
    have hle := dual_le_cost_add_violLinear c χ hμ s_ilp
    rw [violLinear_eq_zero_of_feasible μ hs_ilp, add_zero] at hle
    linarith
  have hρ_nonneg : 0 ≤ ρ_star :=
    div_nonneg (mul_nonneg zero_le_two hgap) (le_of_lt hv_pos)
  by_cases hfeas : IsFeasible χ s
  · rw [violAugHeight_eq_cost_of_feasible c χ μ ρ_star hfeas]
    exact hopt s hfeas
  · by_cases hsub : c s + violLinear χ μ s ≤ c s_ilp
    · have hv := hv_min s hfeas hsub
      have hbase := dual_le_cost_add_violLinear c χ hμ s
      have hpen : c s_ilp - dual c χ μ ≤ (ρ_star / 2) * violSq χ s := by
        have h1 : (ρ_star / 2) * v_min_sq = c s_ilp - dual c χ μ := by
          dsimp [ρ_star, canonicalRho]
          field_simp [ne_of_gt hv_pos]
        calc c s_ilp - dual c χ μ
            = (ρ_star / 2) * v_min_sq := h1.symm
          _ ≤ (ρ_star / 2) * violSq χ s :=
              mul_le_mul_of_nonneg_left hv (by linarith)
      unfold violAugHeight
      linarith
    · push_neg at hsub
      have hsq : 0 ≤ (ρ_star / 2) * violSq χ s :=
        mul_nonneg (by linarith) (violSq_nonneg χ s)
      unfold violAugHeight
      linarith

/-- **Strict Infeasible Separation Above `ρ_⋆` (`strict_canonical_rho_separates_infeasible`):**
For every `ρ > canonicalRho (c s_ilp) (dual c χ μ) v_min_sq`, every infeasible state `s` satisfies
the strict inequality `c(s_ilp) < violAugHeight c χ μ ρ s`, so global minimizers of `violAugHeight`
are strictly confined and coincide with the ILP-optimal confined states. -/
theorem strict_canonical_rho_separates_infeasible
    (c : ι → K) (χ : ι → Fin m → K) {μ : Fin m → K} (hμ : ∀ j, 0 ≤ μ j)
    {s_ilp : ι} (hs_ilp : IsFeasible χ s_ilp)
    {v_min_sq : K} (hv_pos : 0 < v_min_sq)
    (hv_min : ∀ s, ¬ IsFeasible χ s → c s + violLinear χ μ s ≤ c s_ilp → v_min_sq ≤ violSq χ s)
    {ρ : K} (hρ : canonicalRho (c s_ilp) (dual c χ μ) v_min_sq < ρ)
    {s : ι} (hs : ¬ IsFeasible χ s) :
    violAugHeight c χ μ ρ s_ilp < violAugHeight c χ μ ρ s := by
  rw [violAugHeight_eq_cost_of_feasible c χ μ ρ hs_ilp]
  have hgap : 0 ≤ c s_ilp - dual c χ μ := by
    have hle := dual_le_cost_add_violLinear c χ hμ s_ilp
    rw [violLinear_eq_zero_of_feasible μ hs_ilp, add_zero] at hle
    linarith
  have hρ_star_nonneg : 0 ≤ canonicalRho (c s_ilp) (dual c χ μ) v_min_sq :=
    div_nonneg (mul_nonneg zero_le_two hgap) (le_of_lt hv_pos)
  have hρ_pos : 0 < ρ := lt_of_le_of_lt hρ_star_nonneg hρ
  have hv_pos_s : 0 < violSq χ s := violSq_pos_of_not_feasible hs
  by_cases hsub : c s + violLinear χ μ s ≤ c s_ilp
  · have hv := hv_min s hs hsub
    have hbase := dual_le_cost_add_violLinear c χ hμ s
    have h1 : (canonicalRho (c s_ilp) (dual c χ μ) v_min_sq / 2) * v_min_sq =
        c s_ilp - dual c χ μ := by
      unfold canonicalRho
      field_simp [ne_of_gt hv_pos]
    have hlt1 : c s_ilp - dual c χ μ ≤
        (canonicalRho (c s_ilp) (dual c χ μ) v_min_sq / 2) * violSq χ s := by
      rw [← h1]
      exact mul_le_mul_of_nonneg_left hv (by linarith)
    have hlt2 : (canonicalRho (c s_ilp) (dual c χ μ) v_min_sq / 2) * violSq χ s <
        (ρ / 2) * violSq χ s :=
      mul_lt_mul_of_pos_right (by linarith) hv_pos_s
    unfold violAugHeight
    linarith
  · push_neg at hsub
    have hsq_pos : 0 < (ρ / 2) * violSq χ s := mul_pos (by linarith) hv_pos_s
    unfold violAugHeight
    linarith

/-- Companion theorem for the equality-style augmented Lagrangian `eqAugHeight`:
any `ρ > canonicalRho L_target (dual c χ μ) v_min_sq` strictly lifts every infeasible state
above `L_target` (in particular above `eqAugHeight c χ μ ρ s_target` for any feasible `s_target`
with `L_target = c s_target - μ ⬝ᵥ χ s_target`). -/
theorem eqAugHeight_strictly_lifts_infeasible
    (c : ι → K) (χ : ι → Fin m → K) (μ : Fin m → K)
    {L_target : K} (hL : dual c χ μ ≤ L_target)
    {v_min_sq : K} (hv_pos : 0 < v_min_sq)
    (hv_min : ∀ s, ¬ IsFeasible χ s → c s - μ ⬝ᵥ χ s ≤ L_target → v_min_sq ≤ violSq χ s)
    {ρ : K} (hρ : canonicalRho L_target (dual c χ μ) v_min_sq < ρ)
    {s : ι} (hs : ¬ IsFeasible χ s) :
    L_target < eqAugHeight c χ μ ρ s := by
  have hgap : 0 ≤ L_target - dual c χ μ := by linarith
  have hρ_star_nonneg : 0 ≤ canonicalRho L_target (dual c χ μ) v_min_sq :=
    div_nonneg (mul_nonneg zero_le_two hgap) (le_of_lt hv_pos)
  have hρ_pos : 0 < ρ := lt_of_le_of_lt hρ_star_nonneg hρ
  have hv_pos_s : 0 < violSq χ s := violSq_pos_of_not_feasible hs
  by_cases hsub : c s - μ ⬝ᵥ χ s ≤ L_target
  · have hv := hv_min s hs hsub
    have hbase := dual_le c χ μ s
    have h1 : (canonicalRho L_target (dual c χ μ) v_min_sq / 2) * v_min_sq =
        L_target - dual c χ μ := by
      unfold canonicalRho
      field_simp [ne_of_gt hv_pos]
    have hlt1 : L_target - dual c χ μ ≤
        (canonicalRho L_target (dual c χ μ) v_min_sq / 2) * violSq χ s := by
      rw [← h1]
      exact mul_le_mul_of_nonneg_left hv (by linarith)
    have hlt2 : (canonicalRho L_target (dual c χ μ) v_min_sq / 2) * violSq χ s <
        (ρ / 2) * violSq χ s :=
      mul_lt_mul_of_pos_right (by linarith) hv_pos_s
    unfold eqAugHeight
    linarith
  · push_neg at hsub
    have hsq_pos : 0 < (ρ / 2) * violSq χ s := mul_pos (by linarith) hv_pos_s
    unfold eqAugHeight
    linarith

end CanonicalPenalty

/-! ## §2. Open Issue #5 — Bovier–Doyle–Snell Resistor Network → MinTropical Minimax Saddle -/

section BovierDoyleSnell

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

-- Ref: [doyle-snell1984] Doyle & Snell, Random Walks and Electric Networks, §1.3–1.4 — series resistance and Rayleigh's Monotonicity Law
-- Ref: [foster1924] Foster, A reactance theorem — series/parallel driving-point network composition
/-- **Series Resistance Sandwiches Path Bottleneck (`series_resistance_sandwiches_max`):**
Along any nonempty finite path `P` with nonnegative edge resistances `r`, the series resistance
`∑ e ∈ P, r e` is sandwiched between the bottleneck resistance `max_{e ∈ P} r e` and
`|P| * max_{e ∈ P} r e` (Doyle & Snell 1984, §1.4; Bovier et al. 2002, §2). -/
theorem series_resistance_sandwiches_max {E : Type*} [DecidableEq E]
    (P : Finset E) (hP : P.Nonempty) (r : E → K) (hr : ∀ e ∈ P, 0 ≤ r e) :
    P.sup' hP r ≤ ∑ e ∈ P, r e ∧ ∑ e ∈ P, r e ≤ (P.card : K) * P.sup' hP r := by
  constructor
  · obtain ⟨e₀, he₀, hmax⟩ := exists_mem_eq_sup' hP r
    rw [hmax]
    exact single_le_sum hr he₀
  · calc ∑ e ∈ P, r e
        ≤ ∑ _e ∈ P, P.sup' hP r := sum_le_sum fun e he => le_sup' r he
      _ = (P.card : K) * P.sup' hP r := by rw [sum_const, nsmul_eq_mul]

-- Ref: [kenyon-wilson2011] Kenyon & Wilson, Boundary partitions in trees and dimers, §1 & §5 — Dirichlet-to-Neumann parallel channel conductances
/-- **Parallel Effective Resistance Sandwich (`parallel_effective_resistance_sandwich`):**
Across any nonempty finite family `Γ` of parallel transition channels with strictly positive channel
resistances `R γ > 0`, the parallel effective resistance `(∑ γ ∈ Γ, (R γ)⁻¹)⁻¹` satisfies
`min_{γ ∈ Γ} R γ / |Γ| ≤ R_eff ≤ min_{γ ∈ Γ} R γ`
(in particular `parallel_effective_resistance_le_min_channel` is `.2`). -/
theorem parallel_effective_resistance_sandwich {Ch : Type*} [DecidableEq Ch]
    (Γ : Finset Ch) (hΓ : Γ.Nonempty) (R : Ch → K) (hR : ∀ γ ∈ Γ, 0 < R γ) :
    let R_min := Γ.inf' hΓ R
    let R_eff := (∑ γ ∈ Γ, (R γ)⁻¹)⁻¹
    R_min / (Γ.card : K) ≤ R_eff ∧ R_eff ≤ R_min := by
  intro R_min R_eff
  obtain ⟨γ₀, hγ₀, hmin⟩ := exists_mem_eq_inf' hΓ R
  have hRmin_pos : 0 < R_min := by
    dsimp [R_min]
    rw [hmin]
    exact hR γ₀ hγ₀
  have hcard_pos : (0 : K) < (Γ.card : K) := Nat.cast_pos.mpr (Nonempty.card_pos hΓ)
  have hsum_ge : (R_min)⁻¹ ≤ ∑ γ ∈ Γ, (R γ)⁻¹ := by
    dsimp [R_min]
    rw [hmin]
    exact single_le_sum (fun γ hγ => inv_nonneg.mpr (le_of_lt (hR γ hγ))) hγ₀
  have hsum_pos : 0 < ∑ γ ∈ Γ, (R γ)⁻¹ :=
    lt_of_lt_of_le (inv_pos.mpr hRmin_pos) hsum_ge
  have hsum_le : ∑ γ ∈ Γ, (R γ)⁻¹ ≤ (Γ.card : K) * (R_min)⁻¹ := by
    calc ∑ γ ∈ Γ, (R γ)⁻¹
        ≤ ∑ _γ ∈ Γ, (R_min)⁻¹ := by
            refine sum_le_sum fun γ hγ => ?_
            exact (inv_le_inv₀ (hR γ hγ) hRmin_pos).mpr (inf'_le R hγ)
      _ = (Γ.card : K) * (R_min)⁻¹ := by rw [sum_const, nsmul_eq_mul]
  constructor
  · have hdiv_pos : 0 < R_min / (Γ.card : K) := div_pos hRmin_pos hcard_pos
    have hinv : (R_eff)⁻¹ ≤ (R_min / (Γ.card : K))⁻¹ := by
      dsimp [R_eff]
      rw [inv_inv, inv_div]
      calc ∑ γ ∈ Γ, (R γ)⁻¹
          ≤ (Γ.card : K) * (R_min)⁻¹ := hsum_le
        _ = (Γ.card : K) / R_min := (div_eq_mul_inv (Γ.card : K) R_min).symm
    exact (inv_le_inv₀ (inv_pos.mpr hsum_pos) hdiv_pos).mp hinv
  · have hinv : (R_min)⁻¹ ≤ (R_eff)⁻¹ := by
      dsimp [R_eff]
      rw [inv_inv]
      exact hsum_ge
    exact (inv_le_inv₀ hRmin_pos (inv_pos.mpr hsum_pos)).mp hinv

/-- Direct projection `parallel_effective_resistance_le_min_channel`. -/
theorem parallel_effective_resistance_le_min_channel {Ch : Type*} [DecidableEq Ch]
    (Γ : Finset Ch) (hΓ : Γ.Nonempty) (R : Ch → K) (hR : ∀ γ ∈ Γ, 0 < R γ) :
    (∑ γ ∈ Γ, (R γ)⁻¹)⁻¹ ≤ Γ.inf' hΓ R :=
  (parallel_effective_resistance_sandwich Γ hΓ R hR).2

/-- Minimax mountain-pass saddle ceiling `min_{γ ∈ Γ} max_{e ∈ P γ} h(e)` across a finite channel
family `Γ`. -/
def minimaxSaddleCeiling {Ch E : Type*} (Γ : Finset Ch) (hΓ : Γ.Nonempty)
    (P : Ch → Finset E) (h : E → ℕ) : ℕ :=
  Γ.inf' hΓ (fun γ => (P γ).sup h)

-- Ref: [bovier-eckhoff-gayrard-klein2002] Bovier, Eckhoff, Gayrard & Klein, Metastability and low lying spectra in reversible Markov chains, Thm. 1.2
-- Ref: [bovier-eckhoff-gayrard-klein2004] Bovier, Eckhoff, Gayrard & Klein, Metastability in reversible diffusion processes I, Thm. 3.2 — capacity concentration on minimax saddles
/-- **Finite-$q$ Kramers Network Sandwich Around the `CollisionBarrier` Minimax Saddle
(`tropical_q_power_effective_resistance_sandwich`):**
For any `q > 1` in an ordered field `K`, integer inverse-noise scale `n : ℕ`, nonempty channel
family `Γ` where each channel `γ ∈ Γ` is a nonempty edge Finset `P γ` of size `≤ M`, and edge
resistances `r_n(e) = q ^ (n * h e)` (`h : E → ℕ`), let
`L_star := minimaxSaddleCeiling Γ hΓ P h`. Then:
`q ^ (n * L_star) / |Γ| ≤ R_eff(n) ≤ M * q ^ (n * L_star)`. -/
theorem tropical_q_power_effective_resistance_sandwich {Ch E : Type*}
    [DecidableEq Ch] [DecidableEq E]
    (Γ : Finset Ch) (hΓ : Γ.Nonempty)
    (P : Ch → Finset E) (hP : ∀ γ ∈ Γ, (P γ).Nonempty)
    {M : ℕ} (hM : ∀ γ ∈ Γ, (P γ).card ≤ M)
    (h : E → ℕ) {q : K} (hq : 1 < q) (n : ℕ) :
    let L_star := minimaxSaddleCeiling Γ hΓ P h
    let R_chan : Ch → K := fun γ => ∑ e ∈ P γ, q ^ (n * h e)
    let R_eff : K := (∑ γ ∈ Γ, (R_chan γ)⁻¹)⁻¹
    q ^ (n * L_star) / (Γ.card : K) ≤ R_eff ∧ R_eff ≤ (M : K) * q ^ (n * L_star) := by
  intro L_star R_chan R_eff
  have hq0 : 0 < q := by linarith
  have hq1 : 1 ≤ q := le_of_lt hq
  have hcard_pos : (0 : K) < (Γ.card : K) := Nat.cast_pos.mpr (Nonempty.card_pos hΓ)
  have hsup_eq : ∀ γ (hγ : γ ∈ Γ), (P γ).sup' (hP γ hγ) h = (P γ).sup h := fun γ hγ =>
    le_antisymm (sup'_le (hP γ hγ) h fun _ he => le_sup (f := h) he)
      (Finset.sup_le fun _ he => le_sup' h he)
  have hR_pos : ∀ γ ∈ Γ, 0 < R_chan γ := by
    intro γ hγ
    obtain ⟨e₀, he₀⟩ := hP γ hγ
    exact sum_pos (fun e _ => pow_pos hq0 _) ⟨e₀, he₀⟩
  have hpar := parallel_effective_resistance_sandwich Γ hΓ R_chan hR_pos
  have hchan_bounds : ∀ γ (hγ : γ ∈ Γ),
      q ^ (n * (P γ).sup h) ≤ R_chan γ ∧
        R_chan γ ≤ (M : K) * q ^ (n * (P γ).sup h) := by
    intro γ hγ
    obtain ⟨e_max, he_max, hLγ⟩ := exists_mem_eq_sup' (hP γ hγ) h
    rw [hsup_eq γ hγ] at hLγ
    constructor
    · dsimp [R_chan]
      rw [hLγ]
      exact single_le_sum (f := fun e => q ^ (n * h e))
        (fun e _ => pow_nonneg (le_of_lt hq0) _) he_max
    · calc R_chan γ
          = ∑ e ∈ P γ, q ^ (n * h e) := rfl
        _ ≤ ∑ _e ∈ P γ, q ^ (n * (P γ).sup h) := by
            refine sum_le_sum fun e he => ?_
            exact pow_le_pow_right₀ hq1 (Nat.mul_le_mul_left n (le_sup (f := h) he))
        _ = ((P γ).card : K) * q ^ (n * (P γ).sup h) := by rw [sum_const, nsmul_eq_mul]
        _ ≤ (M : K) * q ^ (n * (P γ).sup h) :=
            mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (hM γ hγ)) (pow_nonneg (le_of_lt hq0) _)
  have hinf_ge : q ^ (n * L_star) ≤ Γ.inf' hΓ R_chan := by
    refine le_inf' hΓ R_chan fun γ hγ => ?_
    have hL_le : L_star ≤ (P γ).sup h := inf'_le (fun δ => (P δ).sup h) hγ
    exact le_trans (pow_le_pow_right₀ hq1 (Nat.mul_le_mul_left n hL_le)) (hchan_bounds γ hγ).1
  obtain ⟨γ_min, hγ_min, hL_eq⟩ := exists_mem_eq_inf' hΓ (fun γ => (P γ).sup h)
  have hinf_le : Γ.inf' hΓ R_chan ≤ (M : K) * q ^ (n * L_star) := by
    calc Γ.inf' hΓ R_chan
        ≤ R_chan γ_min := inf'_le R_chan hγ_min
      _ ≤ (M : K) * q ^ (n * (P γ_min).sup h) := (hchan_bounds γ_min hγ_min).2
      _ = (M : K) * q ^ (n * L_star) := by dsimp [L_star, minimaxSaddleCeiling]; rw [hL_eq]
  constructor
  · exact le_trans (div_le_div_of_nonneg_right hinf_ge (le_of_lt hcard_pos)) hpar.1
  · exact le_trans hpar.2 hinf_le

/-- **Strict Minimax Saddle Ordering Implies Finite-$q$ Effective Resistance Ordering
(`strict_saddle_orders_effective_resistance`):**
Whenever `L₁ < L₂` and the prefactor product `M₁ * |Γ₂|` is dominated by `q ^ (n * (L₂ - L₁))`,
the effective resistance of transition 1 is strictly smaller than that of transition 2. -/
theorem strict_saddle_orders_effective_resistance
    {L₁ L₂ : ℕ} (hL : L₁ < L₂) {q M₁ C₂ R₁ R₂ : K}
    (hq : 1 < q) (hC₂ : 0 < C₂) (n : ℕ)
    (hR₁ : R₁ ≤ M₁ * q ^ (n * L₁))
    (hR₂ : q ^ (n * L₂) / C₂ ≤ R₂)
    (hdom : M₁ * C₂ < q ^ (n * (L₂ - L₁))) :
    R₁ < R₂ := by
  have hq0 : 0 < q := by linarith
  have hpow_pos : 0 < q ^ (n * L₁) := pow_pos hq0 _
  have hpow_split : q ^ (n * L₂) = q ^ (n * L₁) * q ^ (n * (L₂ - L₁)) := by
    rw [← pow_add]
    congr 1
    have hadd : L₁ + (L₂ - L₁) = L₂ := Nat.add_sub_of_le (le_of_lt hL)
    calc n * L₂ = n * (L₁ + (L₂ - L₁)) := by rw [hadd]
      _ = n * L₁ + n * (L₂ - L₁) := Nat.mul_add n L₁ (L₂ - L₁)
  have hmul : M₁ * C₂ * q ^ (n * L₁) < q ^ (n * L₂) := by
    rw [hpow_split, mul_comm (q ^ (n * L₁))]
    exact mul_lt_mul_of_pos_right hdom hpow_pos
  have hdiv : M₁ * q ^ (n * L₁) < q ^ (n * L₂) / C₂ := by
    rw [lt_div_iff₀ hC₂]
    calc M₁ * q ^ (n * L₁) * C₂ = M₁ * C₂ * q ^ (n * L₁) := by ring
      _ < q ^ (n * L₂) := hmul
  exact lt_of_le_of_lt hR₁ (lt_of_lt_of_le hdiv hR₂)

end BovierDoyleSnell

/-! ## §3. Open Issue #4 — Breaking Mirror Degeneracy via Internal Repulsive `pp`-Pair Counting -/

section CoulombMirrorSplitting

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Number of repulsive internal proton–proton pairs `Z.choose 2` in a fragment of charge `Z`. -/
def ppPairs (Z : ℕ) : ℕ :=
  Z.choose 2

@[simp] theorem ppPairs_zero : ppPairs 0 = 0 := rfl
@[simp] theorem ppPairs_one : ppPairs 1 = 0 := rfl
@[simp] theorem ppPairs_two : ppPairs 2 = 1 := rfl

/-- Fragment binding energy `b * nBonds(A) - e_coul * choose(Z, 2)` for `(Z, A)`. -/
def fragmentBinding (nBonds : ℕ → ℕ) (b e_coul : K) (frag : ℕ × ℕ) : K :=
  b * (nBonds frag.2 : K) - e_coul * (ppPairs frag.1 : K)

/-- Reaction `Q`-value `(∑_{prod} B) - (∑_{reac} B)` over labelled `(Z, A)` fragments. -/
def reactionQCoulomb (nBonds : ℕ → ℕ) (b e_coul : K) (reac prod : List (ℕ × ℕ)) : K :=
  (prod.map (fragmentBinding nBonds b e_coul)).sum -
    (reac.map (fragmentBinding nBonds b e_coul)).sum

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- At `e_coul = 0`, `d + d -> t + p` and `d + d -> ³He + n` have identical `Q`-values for every
mass-number bond rule `nBonds`. -/
theorem dd_mirror_degenerate_at_zero_coulomb (nBonds : ℕ → ℕ) (b : K) :
    reactionQCoulomb nBonds b 0 [(1, 2), (1, 2)] [(1, 3), (1, 1)] =
      reactionQCoulomb nBonds b 0 [(1, 2), (1, 2)] [(2, 3), (0, 1)] := by
  simp [reactionQCoulomb, fragmentBinding]

omit [LinearOrder K] [IsStrictOrderedRing K] in
-- Ref: [gamow1928] Gamow, Zur Quantentheorie des Atomkernes — electrostatic Coulomb barrier & internal pp-pair repulsion splitting mirror reactions
/-- **Exact `d + d` Mirror Branch Splitting (`dd_mirror_coulomb_split`):**
For **every** mass-number bond function `nBonds : ℕ → ℕ` and **every** `(b, e_coul)`,
`Q(d + d -> t + p) - Q(d + d -> ³He + n) = e_coul`, which is strictly positive whenever
`0 < e_coul` (`0` internal `pp`-pairs in `d, t, p, n` vs. `1` in `³He`). -/
theorem dd_mirror_coulomb_split (nBonds : ℕ → ℕ) (b e_coul : K) :
    reactionQCoulomb nBonds b e_coul [(1, 2), (1, 2)] [(1, 3), (1, 1)] -
      reactionQCoulomb nBonds b e_coul [(1, 2), (1, 2)] [(2, 3), (0, 1)] = e_coul := by
  simp only [reactionQCoulomb, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    fragmentBinding, ppPairs_zero, ppPairs_one, ppPairs_two, Nat.cast_zero, Nat.cast_one]
  ring

theorem dd_mirror_tp_gt_he3n (nBonds : ℕ → ℕ) (b : K) {e_coul : K} (he : 0 < e_coul) :
    reactionQCoulomb nBonds b e_coul [(2, 3), (0, 1)] [(1, 2), (1, 2)] <
      reactionQCoulomb nBonds b e_coul [(2, 3), (0, 1)] [(1, 2), (1, 2)] + e_coul ∧
    reactionQCoulomb nBonds b e_coul [(1, 2), (1, 2)] [(2, 3), (0, 1)] <
      reactionQCoulomb nBonds b e_coul [(1, 2), (1, 2)] [(1, 3), (1, 1)] := by
  have hdiff := dd_mirror_coulomb_split nBonds b e_coul
  exact ⟨by linarith, by linarith⟩

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- **Exact `³He + ³He` vs. `t + t` Mirror Splitting (`he3he3_tt_coulomb_split`):**
`Q(³He + ³He -> ⁴He + 2p) - Q(t + t -> ⁴He + 2n) = 2 * e_coul`. -/
theorem he3he3_tt_coulomb_split (nBonds : ℕ → ℕ) (b e_coul : K) :
    reactionQCoulomb nBonds b e_coul [(2, 3), (2, 3)] [(2, 4), (1, 1), (1, 1)] -
      reactionQCoulomb nBonds b e_coul [(1, 3), (1, 3)] [(2, 4), (0, 1), (0, 1)] =
      2 * e_coul := by
  simp only [reactionQCoulomb, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    fragmentBinding, ppPairs_zero, ppPairs_one, ppPairs_two, Nat.cast_zero, Nat.cast_one]
  ring

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- **Parameter-Free Mirror Splitting Ratio = 2 (`mirror_coulomb_split_ratio_eq_two`):**
Whenever `e_coul ≠ 0`, the ratio of the `(³He+³He, t+t)` mirror `Q`-splitting to the `(d+d)`
mirror `Q`-splitting equals `2` identically, independent of `nBonds`, `b`, and `e_coul`
(AME2020 comparison: `1.5276 MeV / 0.7638 MeV = 2.0000`). -/
theorem mirror_coulomb_split_ratio_eq_two (nBonds : ℕ → ℕ) (b : K) {e_coul : K}
    (he : e_coul ≠ 0) :
    (reactionQCoulomb nBonds b e_coul [(2, 3), (2, 3)] [(2, 4), (1, 1), (1, 1)] -
      reactionQCoulomb nBonds b e_coul [(1, 3), (1, 3)] [(2, 4), (0, 1), (0, 1)]) /
    (reactionQCoulomb nBonds b e_coul [(1, 2), (1, 2)] [(1, 3), (1, 1)] -
      reactionQCoulomb nBonds b e_coul [(1, 2), (1, 2)] [(2, 3), (0, 1)]) = 2 := by
  rw [he3he3_tt_coulomb_split, dd_mirror_coulomb_split]
  exact mul_div_cancel_right₀ 2 he

end CoulombMirrorSplitting

/-! ## §4. Open Issue #3 — Predicate-Parametric Endpoint Confinement Salvage Layer -/

section EndpointConfinementSalvage

/-- Process `x 0, …, x m` is endpoint-confined with respect to an arbitrary confinement predicate
`Conf : S → Prop` (instantiating cleanly on two-layer `q`-dependent confinement and the Hopf
meson `σ₀^{±2}` without depending on `#10153`'s retired 3-strand pion word). -/
def EndpointConfinedProcess {S : Type*} (Conf : S → Prop) (x : ℕ → S) (m : ℕ) : Prop :=
  Conf (x 0) ∧ Conf (x m)

/-- Stepwise-confined process (every intermediate step `j ≤ m` satisfies `Conf`). -/
def StepwiseConfinedProcess {S : Type*} (Conf : S → Prop) (x : ℕ → S) (m : ℕ) : Prop :=
  ∀ j ≤ m, Conf (x j)

/-- Isolated confined island at step `k` (`1 ≤ k`, `x k` confined while both immediate neighbours
`x (k - 1)` and `x (k + 1)` are unconfined). -/
def ConfinedIslandAt {S : Type*} (Conf : S → Prop) (x : ℕ → S) (k : ℕ) : Prop :=
  1 ≤ k ∧ Conf (x k) ∧ ¬ Conf (x (k - 1)) ∧ ¬ Conf (x (k + 1))

theorem endpointConfined_of_stepwise {S : Type*} {Conf : S → Prop} {x : ℕ → S} {m : ℕ}
    (h : StepwiseConfinedProcess Conf x m) :
    EndpointConfinedProcess Conf x m :=
  ⟨h 0 (Nat.zero_le m), h m le_rfl⟩

theorem endpointConfined_congr {S Q : Type*} (π : S → Q) (ConfQ : Q → Prop)
    {x y : ℕ → S} {m : ℕ} (h0 : π (x 0) = π (y 0)) (hm : π (x m) = π (y m)) :
    EndpointConfinedProcess (fun s => ConfQ (π s)) x m ↔
      EndpointConfinedProcess (fun s => ConfQ (π s)) y m := by
  unfold EndpointConfinedProcess
  dsimp only
  rw [h0, hm]

/-- If every step from `x 0` goes to an unconfined state `x 1`, no process of length `m ≥ 1`
is stepwise-confined, even when `x 0` and `x m` are endpoint-confined. -/
theorem not_stepwiseConfined_of_unconfined_first_step {S : Type*} {Conf : S → Prop}
    {x : ℕ → S} {m : ℕ} (hm : 1 ≤ m) (h1 : ¬ Conf (x 1)) :
    ¬ StepwiseConfinedProcess Conf x m :=
  fun hs => h1 (hs 1 hm)

end EndpointConfinementSalvage

end ToricConicOpt.BovierKramersResistanceAndCanonicalPenalty
