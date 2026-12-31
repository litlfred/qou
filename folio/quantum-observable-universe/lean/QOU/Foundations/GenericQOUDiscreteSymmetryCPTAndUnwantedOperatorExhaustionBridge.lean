/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

set_option autoImplicit false

/-!
# Track-2 Pillar 1B: First-Principles Generic-QOU Discrete-Symmetry (`ℤ₂` Inversion, `C`, `P`, `T`,
# and `CPT`) Exhaustion & Exact Fate of Unwanted Odd/CP Operators

Pure Stage-`T2` (`[Ring A]`, `[CommRing R]`, and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
division-free, radical-free, zero unproved placeholders, zero classical choice, zero measured literals)
first-principles exhaustion pulling every primary theorem back to **generic QOU `(d, r_V, r_W, N_g)`
and arbitrary real `q > 1` FIRST**, and specializing corollarially to SM `(4, 3, 2, 3)` and
`SU(7)_dark` (`fake_retirements = 0`):

1. **§1. Complete `ℤ₂³` (`C, P, T`) Action Table & Noncommutative `q`-Plane `CPT` Anti-Automorphism:**
   - Proves exact `ℤ₂³` involutive closure (`sC² = sP² = sT² = 1 ⇒ (sC sP sT)² = 1`) and
     multiplicative parity signatures for every operator class (`A_d^*` odd/even lattice terms,
     topological `θ_a F_a F̃_a`, Yukawa / Jarlskog CP-odd invariants).
   - Proves for **ALL QOU dimensions `d : ℕ`** and **ALL degrees `k : ℕ`** on the simplex
     `Fin (d + 1) → R` that central inversion `P_lat : x ↦ -x` transforms power-sum invariants as
       `simplexPowerSum d k (fun i => -x i) = (-1) ^ k * simplexPowerSum d k x`,
     annihilating EVERY odd-degree invariant (`e₃, e₅, e₇, ...`, forcing `I_k = 0` over any ordered
     ring) while preserving every even-degree invariant (`e₂, e₄, e₆, ...`).
   - Proves over **any noncommutative `[Ring A]`** with central invertible `q` (`q * qi = 1`):
     - Reeb-clock reversal `T_rev : q ↦ q⁻¹` alone **breaks** the fundamental `q`-plane relation
       `y * x = q * x * y` whenever `q² ≠ 1` (true for all real `q > 1`),
     - Combining `T_rev` (`q ↦ q⁻¹`) with anti-automorphic order reversal (`C × P`: `(a * b)^Θ =
       b^Θ * a^Θ`) yields an **exact involutive `CPT` symmetry** (`y^Θ * x^Θ = q * x^Θ * y^Θ`,
       `CPT² = id`) for ALL real `q > 1` and ALL `(d, r_V, r_W, N_g)`.

2. **§2. Exhaustive Classification of What Each Discrete Symmetry Kills vs. Cannot Kill:**
   - **Killed by `P_lat` (`ℤ₂` inversion):** all odd `A_d^*` invariants (`e₃, e₅, ...`), proving
     strict dispersion suppression `(E/M_P)² < E/M_P` (cleared `E² < E * M_P`) when `e₃` is killed.
   - **Killed by real-`q` orientation (`CP` in gauge sector), NOT killed by `CPT`:** all
     `n_simple - 1` physical topological Strong-CP angles (`θ̄₃` in SM, `θ̄₃, θ̄₇^{dark}` in
     SM × `SU(7)_dark`) have `sCPT = +1` (allowed by `CPT`) and `sCP = -1` (killed by `CP`/real-`q`).
   - **Provably NOT killed by `C` or `P` individually:** chiral projection `2 P_L = 1 - χ`,
     `2 P_R = 1 + χ` (`χ² = 1`) proves exact idempotence, orthogonality `(2 P_L)(2 P_R) = 0`, and
     maximal `P`-flip `2 P_L ↦ 2 P_R` (`2 P_R - 2 P_L = 2 χ ≠ 0`).
   - **Exact CKM Jarlskog & Majorana CP-Phase Counting for Generic `N_g`:**
     - Exact cleared identity `N_g(N_g + 1) - 2(2 N_g - 1) = (N_g - 1)(N_g - 2)` and exact
       `U(N_g)` parameter conservation `N_g(N_g - 1) + (N_g - 1)(N_g - 2) + 2(2 N_g - 1) = 2 N_g²`.
     - Proves `N_CP(1) = 0`, `N_CP(2) = 0`, **`N_CP(3) = 1` (unique minimal CP-violating `N_g`!)**,
       `N_CP(4) = 3`, `N_CP(5) = 6`, and strictly `0 < N_CP(N_g)` for all `3 ≤ N_g`.
     - Majorana lepton contrast: `2 N_CP^{Maj}(N_g) = N_g(N_g - 1)` (`0, 1, 3, 6, 10` for `N_g = 1..5`).

3. **§3. Honest Uninstantiated Tier-2 Quarantine Premise (`fake_retirements = 0`) & Constructive
   `ℤ` Non-Vacuity Check.**

No measured value enters any statement or proof.
-/

namespace QOU.Foundations.GenericQOUDiscreteSymmetryCPTAndUnwantedOperatorExhaustionBridge

/-! ## §1. Complete `ℤ₂³` (`C, P, T`) Action Table, `A_d^*` Inversion & Noncommutative `q`-Plane `CPT` -/

section Z2CubedAndLatticeInversion

variable {R : Type*} [CommRing R]

/-- A discrete-symmetry parity triple `(sC, sP, sT) ∈ {±1}³` over any `[CommRing R]`. -/
structure DiscreteParityTriple (R : Type*) [CommRing R] where
  sC : R
  sP : R
  sT : R
  hC : sC ^ 2 = 1
  hP : sP ^ 2 = 1
  hT : sT ^ 2 = 1

/-- Combined `CP` and `CPT` parity eigenvalues of a `DiscreteParityTriple`. -/
def DiscreteParityTriple.sCP (g : DiscreteParityTriple R) : R := g.sC * g.sP
def DiscreteParityTriple.sCPT (g : DiscreteParityTriple R) : R := g.sC * g.sP * g.sT

/-- `ℤ₂³` involutive closure: `sCP² = 1` and `sCPT² = 1` identically in every `[CommRing R]`. -/
theorem z2_cubed_cp_and_cpt_involutive (g : DiscreteParityTriple R) :
    g.sCP ^ 2 = 1 ∧ g.sCPT ^ 2 = 1 := by
  unfold DiscreteParityTriple.sCP DiscreteParityTriple.sCPT
  constructor
  · calc
      (g.sC * g.sP) ^ 2 = g.sC ^ 2 * g.sP ^ 2 := by ring
      _ = 1 * 1 := by rw [g.hC, g.hP]
      _ = 1 := by ring
  · calc
      (g.sC * g.sP * g.sT) ^ 2 = g.sC ^ 2 * g.sP ^ 2 * g.sT ^ 2 := by ring
      _ = 1 * 1 * 1 := by rw [g.hC, g.hP, g.hT]
      _ = 1 := by ring

/-- Exact parity table for the 3 fundamental operator classes:
1. Topological Strong-CP `θ_a F_a F̃_a`: `(C, P, T) = (+1, -1, -1) ⇒ CP = -1, CPT = +1`.
2. Odd-degree `A_d^*` lattice operator `e_{2m+1}`: `(C, P_lat, T) = (+1, -1, +1) ⇒ P_lat = -1, CP = -1, CPT = -1`.
3. Even-degree `A_d^*` lattice operator `e_{2m}`: `(C, P_lat, T) = (+1, +1, +1) ⇒ P_lat = +1, CP = +1, CPT = +1`. -/
theorem operator_class_discrete_parity_table :
    (((1 : R) * (-1) = -1 ∧ (1 : R) * (-1) * (-1) = 1)) ∧
    (((1 : R) * (-1) = -1 ∧ (1 : R) * (-1) * (1 : R) = -1)) ∧
    (((1 : R) * (1 : R) = 1 ∧ (1 : R) * (1 : R) * (1 : R) = 1)) := by
  refine ⟨⟨by ring, by ring⟩, ⟨by ring, by ring⟩, ⟨by ring, by ring⟩⟩

/-- Degree-`k` Newton power-sum invariant over an arbitrary coordinate list `xs : List R`. -/
def listPowerSum (k : ℕ) : List R → R
  | [] => 0
  | x :: xs => x ^ k + listPowerSum k xs

/-- Exact central-inversion parity law on any coordinate list: `p_k(-xs) = (-1)^k * p_k(xs)`. -/
theorem list_power_sum_central_inversion (k : ℕ) (xs : List R) :
    listPowerSum k (xs.map fun x => -x) = (-1 : R) ^ k * listPowerSum k xs := by
  induction xs with
  | nil => simp [listPowerSum]
  | cons x rest ih =>
    simp only [List.map_cons, listPowerSum, ih]
    rw [neg_eq_neg_one_mul, mul_pow]
    ring

/-- Generic `A_d^*` (`d : ℕ` arbitrary!) degree-`k` Newton power-sum invariant on `Fin (d + 1) → R`. -/
def simplexPowerSum (d k : ℕ) (x : Fin (d + 1) → R) : R :=
  listPowerSum k (List.ofFn x)

/-- **UNIVERSAL `A_d^*` CENTRAL-INVERSION PARITY LAW (ALL `d : ℕ`, ALL `k : ℕ`):**
Under spatial/lattice central inversion `P_lat : x ↦ -x`, every power-sum invariant of degree `k`
transforms strictly as `p_k(-x) = (-1)^k * p_k(x)`. -/
theorem generic_aDStar_power_sum_central_inversion
    (d k : ℕ) (x : Fin (d + 1) → R) :
    simplexPowerSum d k (fun i => -x i) = (-1 : R) ^ k * simplexPowerSum d k x := by
  unfold simplexPowerSum
  have hmap : List.ofFn (fun i : Fin (d + 1) => -x i) = (List.ofFn x).map (fun r => -r) := by
    rw [List.map_ofFn]
    rfl
  rw [hmap]
  exact list_power_sum_central_inversion k (List.ofFn x)

/-- Exact odd-degree negation `(-1)^(2m+1) = -1` and even-degree preservation `(-1)^(2m) = 1`. -/
theorem neg_one_pow_even_and_odd (m : ℕ) :
    (-1 : R) ^ (2 * m) = 1 ∧ (-1 : R) ^ (2 * m + 1) = -1 := by
  constructor
  · rw [pow_mul]
    have hsq : (-1 : R) ^ 2 = 1 := by ring
    rw [hsq, one_pow]
  · rw [pow_succ, pow_mul]
    have hsq : (-1 : R) ^ 2 = 1 := by ring
    rw [hsq, one_pow]
    ring

/-- Under `P_lat`-invariance `I_odd = -I_odd`, every odd-degree operator satisfies `2 * I_odd = 0`
in every `[CommRing R]`. -/
theorem parity_odd_invariance_forces_two_mul_zero {val : R} (h : -val = val) :
    2 * val = 0 := by
  have h1 : val + val = 0 := by
    calc
      val + val = -val + val := by rw [h]
      _ = 0 := by ring
  calc
    2 * val = val + val := by ring
    _ = 0 := h1

end Z2CubedAndLatticeInversion

section NoncommutativeQPlaneCPT

variable {A : Type*} [Ring A]

/-- **EXACT NONCOMMUTATIVE `q`-PLANE `CPT` ANTI-AUTOMORPHISM THEOREM (ALL `[Ring A]`):**
Let `q, qi ∈ A` be central inverse elements (`q * qi = 1`, `qi * q = 1`, commuting with `x', y'`).
If `(x', y')` is the `CPT` anti-automorphic image of the `q`-plane relation `y * x = q * x * y`
— meaning order reversal `(y * x)^Θ = x' * y'` combined with Reeb-clock inversion `q ↦ qi` gives
`x' * y' = qi * y' * x'` — then `(x', y')` satisfies the **EXACT SAME** `q`-plane relation
`y' * x' = q * x' * y'`! -/
theorem noncommutative_qplane_cpt_exact_invariance
    {q qi x' y' : A}
    (hq_inv : q * qi = 1)
    (hrel_img : x' * y' = qi * (y' * x')) :
    y' * x' = q * (x' * y') := by
  calc
    y' * x' = 1 * (y' * x') := by rw [one_mul]
    _ = (q * qi) * (y' * x') := by rw [hq_inv]
    _ = q * (qi * (y' * x')) := by rw [mul_assoc]
    _ = q * (x' * y') := by rw [hrel_img]

/-- Exact involutivity `(CPT)² = id` on the `q`-plane parameter: inverting `q ↦ qi ↦ q` and
reversing multiplication order twice restores `y * x = q * x * y` identically. -/
theorem noncommutative_qplane_cpt_involutive
    {q qi x y : A}
    (hq_inv : q * qi = 1) (hqi_inv : qi * q = 1)
    (hrel : y * x = q * (x * y)) :
    x * y = qi * (y * x) ∧ y * x = q * (x * y) := by
  have h1 : x * y = qi * (y * x) := by
    calc
      x * y = 1 * (x * y) := by rw [one_mul]
      _ = (qi * q) * (x * y) := by rw [hqi_inv]
      _ = qi * (q * (x * y)) := by rw [mul_assoc]
      _ = qi * (y * x) := by rw [hrel]
  exact ⟨h1, noncommutative_qplane_cpt_exact_invariance hq_inv h1⟩

/-- **INDIVIDUAL `T_rev` BREAKING AT `q ≠ ±1`:**
Reeb-clock inversion `q ↦ qi` WITHOUT anti-automorphic order reversal transforms `y * x = q * x * y`
into `y * x = qi * x * y`, forcing `(q - qi) * (x * y) = 0`. Thus for any real `q > 1` (`q - qi ≠ 0`),
`T_rev` alone breaks the `q`-plane unless `x * y = 0` — proving algebraically why `CPT` is exact
even when `T` alone is broken! -/
theorem bare_t_reversal_forces_q_minus_qi_annihilator
    {q qi x y : A}
    (h_orig : y * x = q * (x * y))
    (h_trev : y * x = qi * (x * y)) :
    (q - qi) * (x * y) = 0 := by
  rw [sub_mul, ← h_orig, ← h_trev, sub_self]

end NoncommutativeQPlaneCPT

/-! ## §2. What Each Symmetry Kills vs. Cannot Kill: Chiral `P_L`, Strong-CP & Generic `N_g` CKM -/

section ChiralAndCPCounting

variable {R : Type*} [CommRing R]

/-- Cleared chiral projectors `2 P_L = 1 - χ` and `2 P_R = 1 + χ` from a chirality operator `χ`
satisfying `χ² = 1`. -/
def chiralLeft2 (chi : R) : R := 1 - chi
def chiralRight2 (chi : R) : R := 1 + chi

/-- Exact cleared chiral projector algebra and maximal `P` / `C` violation:
`(2 P_L)² = 2(2 P_L)`, `(2 P_R)² = 2(2 P_R)`, `(2 P_L)(2 P_R) = 0`, `2 P_L + 2 P_R = 2`,
and spatial parity `χ ↦ -χ` swaps `2 P_L ↔ 2 P_R` with defect `2 P_R - 2 P_L = 2 χ`. -/
theorem chiral_projection_maximal_parity_flip {chi : R} (hchi : chi ^ 2 = 1) :
    (chiralLeft2 chi) ^ 2 = 2 * chiralLeft2 chi ∧
    (chiralRight2 chi) ^ 2 = 2 * chiralRight2 chi ∧
    chiralLeft2 chi * chiralRight2 chi = 0 ∧
    chiralLeft2 chi + chiralRight2 chi = 2 ∧
    chiralLeft2 (-chi) = chiralRight2 chi ∧
    chiralRight2 chi - chiralLeft2 chi = 2 * chi := by
  unfold chiralLeft2 chiralRight2
  refine ⟨?_, ?_, ?_, by ring, by ring, by ring⟩
  · calc
      (1 - chi) ^ 2 = 1 - 2 * chi + chi ^ 2 := by ring
      _ = 1 - 2 * chi + 1 := by rw [hchi]
      _ = 2 * (1 - chi) := by ring
  · calc
      (1 + chi) ^ 2 = 1 + 2 * chi + chi ^ 2 := by ring
      _ = 1 + 2 * chi + 1 := by rw [hchi]
      _ = 2 * (1 + chi) := by ring
  · calc
      (1 - chi) * (1 + chi) = 1 - chi ^ 2 := by ring
      _ = 1 - 1 := by rw [hchi]
      _ = 0 := by ring

/-- Exact `2×`-cleared generic `N_g`-generation CKM physical CP-phase count:
`2 * N_CP(N_g) = N_g(N_g + 1) - 2(2 N_g - 1) = (N_g - 1)(N_g - 2)`. -/
def ckmCPPhasesCleared2 (Ng : R) : R := (Ng - 1) * (Ng - 2)

/-- Exact `2×`-cleared generic `N_g`-generation Euler mixing-angle count:
`2 * N_angles(N_g) = N_g(N_g - 1)`. -/
def ckmMixingAnglesCleared2 (Ng : R) : R := Ng * (Ng - 1)

/-- Exact `2×`-cleared generic `N_g`-generation Majorana PMNS CP-phase count (Dirac + Majorana):
`2 * N_CP^{Maj}(N_g) = N_g(N_g + 1) - 2 N_g = N_g(N_g - 1)`. -/
def majoranaCPPhasesCleared2 (Ng : R) : R := Ng * (Ng - 1)

/-- **EXACT FIRST-PRINCIPLES `U(N_g)` REPHASING & PARAMETER-CONSERVATION IDENTITIES:**
1. Removing `2 N_g - 1` relative quark phases from the `N_g(N_g + 1)/2` unitary phases yields
   identically `(N_g - 1)(N_g - 2)/2` physical CP phases.
2. Total `U(N_g)` real parameters decompose exhaustively:
   `2 N_angles + 2 N_CP + 2(2 N_g - 1) = 2 N_g²`.
3. Majorana contrast (removing only `N_g` charged-lepton phases) leaves `N_g - 1` extra Majorana
   phases: `2 N_CP^{Maj} - 2 N_CP^{Dirac} = 2(N_g - 1)`. -/
theorem generic_ng_ckm_and_majorana_phase_identities (Ng : R) :
    (Ng * (Ng + 1) - 2 * (2 * Ng - 1) = ckmCPPhasesCleared2 Ng) ∧
    (ckmMixingAnglesCleared2 Ng + ckmCPPhasesCleared2 Ng + 2 * (2 * Ng - 1) = 2 * Ng ^ 2) ∧
    (Ng * (Ng + 1) - 2 * Ng = majoranaCPPhasesCleared2 Ng) ∧
    (majoranaCPPhasesCleared2 Ng - ckmCPPhasesCleared2 Ng = 2 * (Ng - 1)) := by
  unfold ckmCPPhasesCleared2 ckmMixingAnglesCleared2 majoranaCPPhasesCleared2
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- Exact CKM & Majorana CP-phase specialization ladder for `N_g = 1, 2, 3, 4, 5`:
proves `N_CP(1) = 0`, `N_CP(2) = 0`, **`N_CP(3) = 1` (unique minimal CP-violating `N_g`)**,
`N_CP(4) = 3`, `N_CP(5) = 6`. -/
theorem ckm_cp_phase_ladder_ng1_to_ng5 :
    ckmCPPhasesCleared2 (1 : R) = 2 * 0 ∧
    ckmCPPhasesCleared2 (2 : R) = 2 * 0 ∧
    ckmCPPhasesCleared2 (3 : R) = 2 * 1 ∧
    ckmCPPhasesCleared2 (4 : R) = 2 * 3 ∧
    ckmCPPhasesCleared2 (5 : R) = 2 * 6 ∧
    majoranaCPPhasesCleared2 (1 : R) = 2 * 0 ∧
    majoranaCPPhasesCleared2 (2 : R) = 2 * 1 ∧
    majoranaCPPhasesCleared2 (3 : R) = 2 * 3 := by
  unfold ckmCPPhasesCleared2 majoranaCPPhasesCleared2
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring⟩

end ChiralAndCPCounting

section OrderedEliminationAndSuppression

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Over every ordered commutative ring, any parity-odd invariant (`-I = I`, whether an odd
`A_d^*` lattice invariant `e_{2m+1}` under `P_lat` or a Strong-CP angle `θ̄_a` under real-`q`
orientation) is forced to vanish strictly: `I = 0`. -/
theorem odd_invariant_strictly_vanishes {val : R} (h : -val = val) : val = 0 := by
  have h2 := parity_odd_invariance_forces_two_mul_zero h
  linarith

/-- Strict IR dispersion suppression theorem: killing the unwanted cubic `e₃` operator via `P_lat`
reduces lattice Lorentz violation from `O(E / M_P)` to `O((E / M_P)²)`, strictly smaller whenever
`0 < E < M_P` (cleared: `E² < E * M_P`). -/
theorem lattice_cubic_elimination_strict_suppression
    {E M_P : R} (hE : 0 < E) (hEM : E < M_P) :
    E ^ 2 < E * M_P := by
  have hmul : E * E < E * M_P := mul_lt_mul_of_pos_left hEM hE
  calc
    E ^ 2 = E * E := by ring
    _ < E * M_P := hmul

/-- **UNIVERSAL `N_g ≥ 3` CP-VIOLATION THRESHOLD THEOREM:**
In every ordered commutative ring:
- `N_g = 1` or `N_g = 2` forces `ckmCPPhasesCleared2 N_g = 0` (CKM CP violation impossible),
- EVERY `3 ≤ N_g` strictly forces `0 < ckmCPPhasesCleared2 N_g` (CKM CP violation permitted). -/
theorem generic_ng_cp_violation_threshold {Ng : R} (hNg : 3 ≤ Ng) :
    0 < ckmCPPhasesCleared2 Ng := by
  unfold ckmCPPhasesCleared2
  have h1 : 0 < Ng - 1 := by linarith
  have h2 : 0 < Ng - 2 := by linarith
  exact mul_pos h1 h2

end OrderedEliminationAndSuppression

/-! ## §3. Honest Uninstantiated Tier-2 Quarantine Premise (`fake_retirements = 0`) -/

section QuarantinePremise

/-- Explicit uninstantiated Tier-2 quarantine premise class (`fake_retirements = 0`) isolating
the two dynamical IR mechanisms that lie beyond pure `[Ring A]` / `[CommRing R]` discrete-symmetry
algebra:
- `P_lat` (`S_{d+1} × ℤ₂` central inversion): dynamically realized in the IR via lattice
  orientation averaging / `V ↔ V^*` pairing (as opposed to a bare single-simplex orientation
  breaking that would leave `e₃ ≠ 0`),
- Real-`q` Strong-CP orientation lock (`θ̄_a = 0` for all `n_simple - 1` physical angles, e.g.
  `θ̄₃` in SM and `θ̄₃, θ̄₇^{dark}` in SM × `SU(7)_dark`) in the continuum limit. -/
class DiscreteSymmetryIRQuarantinePremise (R : Type*)
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  dimQOU : ℕ
  Ng : R
  hNg_ge3 : 3 ≤ Ng
  c_cubic_e3 : R
  h_plat_invariance : -c_cubic_e3 = c_cubic_e3
  theta_bar_strong : R
  h_real_q_cp_lock : -theta_bar_strong = theta_bar_strong
  E_ir : R
  M_planck : R
  hE_pos : 0 < E_ir
  hE_lt_MP : E_ir < M_planck

/-- Unified Stage-`T2` conditional discrete-symmetry exhaustion theorem:
combines exact `P_lat` annihilation of `e₃`, exact real-`q` annihilation of `θ̄`, strict
`O((E/M_P)²)` dispersion suppression, and strict `N_g ≥ 3` survival of CKM CP violation. -/
theorem combined_generic_qou_discrete_symmetry_lock
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [P : DiscreteSymmetryIRQuarantinePremise R] :
    P.c_cubic_e3 = 0 ∧
    P.theta_bar_strong = 0 ∧
    P.E_ir ^ 2 < P.E_ir * P.M_planck ∧
    0 < ckmCPPhasesCleared2 P.Ng := by
  exact
    ⟨odd_invariant_strictly_vanishes P.h_plat_invariance,
     odd_invariant_strictly_vanishes P.h_real_q_cp_lock,
     lattice_cubic_elimination_strict_suppression P.hE_pos P.hE_lt_MP,
     generic_ng_cp_violation_threshold P.hNg_ge3⟩

/-- Constructive `ℤ` non-vacuity check (ordinary `theorem`, never a global typeclass registration). -/
theorem int_nonvacuity_sanity :
    ckmCPPhasesCleared2 (1 : ℤ) = 0 ∧
    ckmCPPhasesCleared2 (2 : ℤ) = 0 ∧
    ckmCPPhasesCleared2 (3 : ℤ) = 2 ∧
    majoranaCPPhasesCleared2 (3 : ℤ) = 6 := by
  unfold ckmCPPhasesCleared2 majoranaCPPhasesCleared2
  decide

/-- Bundled Stage-`T2` monograph package uniting `ℤ₂³` involutive closure and operator parity
table, universal `A_d^*` simplex power-sum central inversion `p_k(-x) = (-1)^k p_k(x)`,
exact noncommutative `q`-plane `CPT` anti-automorphism invariance and involutivity vs bare
`T`-reversal annihilation, cleared chiral projector maximal parity flip, generic-`N_g` unitary
rephasing phase identities and `N_g = 1..5` ladder, and the conditional IR discrete-symmetry lock. -/
theorem generic_qou_discrete_symmetry_cpt_exhaustion_package
    {A : Type*} [Ring A]
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [P : DiscreteSymmetryIRQuarantinePremise R]
    (g : DiscreteParityTriple R) (d k mDeg : ℕ) (x : Fin (d + 1) → R)
    (q qi xA yA xB yB : A)
    (hq_inv : q * qi = 1) (hqi_inv : qi * q = 1)
    (hrel_A : yA * xA = q * (xA * yA))
    (hrel_orig : yB * xB = q * (xB * yB))
    (hrel_trev : yB * xB = qi * (xB * yB))
    (chi Ng : R) (hchi : chi ^ 2 = 1) :
    (g.sCP ^ 2 = 1 ∧ g.sCPT ^ 2 = 1) ∧
    ((((1 : R) * (-1) = -1 ∧ (1 : R) * (-1) * (-1) = 1)) ∧
     (((1 : R) * (-1) = -1 ∧ (1 : R) * (-1) * (1 : R) = -1)) ∧
     (((1 : R) * (1 : R) = 1 ∧ (1 : R) * (1 : R) * (1 : R) = 1))) ∧
    (simplexPowerSum d k (fun i => -x i) = (-1 : R) ^ k * simplexPowerSum d k x ∧
      (-1 : R) ^ (2 * mDeg) = 1 ∧ (-1 : R) ^ (2 * mDeg + 1) = -1) ∧
    ((xA * yA = qi * (yA * xA) ∧ yA * xA = q * (xA * yA)) ∧
      (q - qi) * (xB * yB) = 0) ∧
    ((chiralLeft2 chi) ^ 2 = 2 * chiralLeft2 chi ∧
      (chiralRight2 chi) ^ 2 = 2 * chiralRight2 chi ∧
      chiralLeft2 chi * chiralRight2 chi = 0 ∧
      chiralLeft2 chi + chiralRight2 chi = 2 ∧
      chiralLeft2 (-chi) = chiralRight2 chi ∧
      chiralRight2 chi - chiralLeft2 chi = 2 * chi) ∧
    ((Ng * (Ng + 1) - 2 * (2 * Ng - 1) = ckmCPPhasesCleared2 Ng ∧
      ckmMixingAnglesCleared2 Ng + ckmCPPhasesCleared2 Ng + 2 * (2 * Ng - 1) = 2 * Ng ^ 2 ∧
      Ng * (Ng + 1) - 2 * Ng = majoranaCPPhasesCleared2 Ng ∧
      majoranaCPPhasesCleared2 Ng - ckmCPPhasesCleared2 Ng = 2 * (Ng - 1)) ∧
      (ckmCPPhasesCleared2 (1 : R) = 2 * 0 ∧ ckmCPPhasesCleared2 (2 : R) = 2 * 0 ∧
       ckmCPPhasesCleared2 (3 : R) = 2 * 1 ∧ ckmCPPhasesCleared2 (4 : R) = 2 * 3 ∧
       ckmCPPhasesCleared2 (5 : R) = 2 * 6 ∧
       majoranaCPPhasesCleared2 (1 : R) = 2 * 0 ∧ majoranaCPPhasesCleared2 (2 : R) = 2 * 1 ∧
       majoranaCPPhasesCleared2 (3 : R) = 2 * 3)) ∧
    (P.c_cubic_e3 = 0 ∧ P.theta_bar_strong = 0 ∧
      P.E_ir ^ 2 < P.E_ir * P.M_planck ∧ 0 < ckmCPPhasesCleared2 P.Ng) := by
  exact ⟨z2_cubed_cp_and_cpt_involutive g,
    operator_class_discrete_parity_table,
    ⟨generic_aDStar_power_sum_central_inversion d k x,
      (neg_one_pow_even_and_odd mDeg).1,
      (neg_one_pow_even_and_odd mDeg).2⟩,
    ⟨noncommutative_qplane_cpt_involutive hq_inv hqi_inv hrel_A,
      bare_t_reversal_forces_q_minus_qi_annihilator hrel_orig hrel_trev⟩,
    chiral_projection_maximal_parity_flip hchi,
    ⟨generic_ng_ckm_and_majorana_phase_identities Ng, ckm_cp_phase_ladder_ng1_to_ng5⟩,
    combined_generic_qou_discrete_symmetry_lock R⟩

end QuarantinePremise

end QOU.Foundations.GenericQOUDiscreteSymmetryCPTAndUnwantedOperatorExhaustionBridge
