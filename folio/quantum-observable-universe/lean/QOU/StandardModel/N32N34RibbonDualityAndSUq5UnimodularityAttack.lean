/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Perm
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Hard-Root Attack #1: `N32` (Ribbon Duality & Crossing Inversion) and `N34` (`Λ_q(5)` Unimodularity, Anomaly Cancellation & Quantum Hodge Chirality)

Pure Stage-T2 algebraic formalisation over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`
(`0 sorry`, `0 Matrix`, `0 [Field]`, `0 Classical`, `0 ℝ`/`ℂ`/`ℚ`, `0` custom axioms, `0`
transcendental-boundary tokens) sharpening the exact mathematical boundaries of hard structural
roots `N32` and `N34` beyond Wave-5 (`NTableWave5HardRootsWaveA`) and Wave-6
(`NTableWave6WaveBHardRoots`):

1. **Section 1 — `N32` Ribbon/Hecke Crossing Inversion & Markov Parameter Swap (Zero CPT Axiom):**
   * `n32_hecke_crossing_inversion_forces_q_swap`: over any `[CommRing R]` and associative
     `R`-algebra `A` with `q * qi = 1`, any Hecke generator `σ : A` obeying `σ² = (q - qi) • σ + 1`
     is canonically a unit with `σ⁻¹ = σ - (q - qi) • 1`, satisfies the exact `q ↔ qi` dual Hecke
     relation `(σ⁻¹)² = (qi - q) • σ⁻¹ + 1`, uniquely forces the inverted quadratic trace
     `α - β = qi - q` whenever `{1, σ}` is `R`-linearly independent, and transforms the `sl_N`
     Markov parameter `z_N` (`[N]_q * z_N = q^N`) identically into `[N]_q * (z_N - h) = qi^N`
     for EVERY rank `N : ℕ` (`N = 2` weak, `N = 3` colour, `N = 5` unified) — with ZERO CPT axiom.
   * `n32_ribbon_antipode_sq_and_quantum_trace_deck_even`: in any pivotal/ribbon algebra where the
     antipode square acts by inner conjugation `S²(x) = K x K⁻¹`, every `K`-weighted trace is
     strictly `S²`-invariant, and the dual quantum dimensions `tr_V(K⁻¹) = tr_V(K)` coincide
     identically on `V` (`[2]_q`), `W` (`[3]_q`), and `W ⊕ V` (`[3]_q + [2]_q`).
   * `n32_exact_boundary_bar_even_vs_chiral_readout`: pins the exact residual boundary of `N32`.
     While ribbon duality proves `τ_q(β̄) = τ_{qi}(β)` and `τ_{qi}(β̄) = τ_q(β)` identically, on any
     chiral readout obeying `P(q, qi) = q^{2k} P(qi, q)` with `k ≥ 1` (e.g. electron `k = 3`,
     `q⁶`), `1 < q^{2k}` holds strictly over every ordered ring with `1 < q`, so evaluating the
     mirrored word at `q` vs `qi` gives strictly distinct values; ribbon duality narrows `N32` to
     the single binary reading bit *"evaluate CP-mirrored chiral states in `C^rev` (at `qi`)"*.

2. **Section 2 — `N34` Quantum Exterior Algebra `Λ_q(5)` & Non-Diagonal `q`-Determinant Factorisation:**
   * `qDetEnd`: quantum determinant of any operator `f : (Fin n → R) → (Fin n → R)` (read off
     its values on the standard vectors; no `Matrix` type), defined as
     `∑ π : Equiv.Perm (Fin n), (-qi) ^ invCount π * ∏ i, f (Pi.single (π i) 1) i`.
   * `n34_qdet_block_sum_factorization`: over ANY `[CommRing R]`, for ANY additive
     `fW : (Fin 3 → R) → (Fin 3 → R)` and ANY additive `fV : (Fin 2 → R) → (Fin 2 → R)` (in
     particular every `R`-linear endomorphism, not merely diagonal!), the quantum determinant of the
     Levi block sum `blockSumEnd fW fV` factorises **identically**:
     `qDetEnd 5 qi (blockSumEnd fW fV) = qDetEnd 3 qi fW * qDetEnd 2 qi fV`.
   * `n34_exterior_kunneth_binomial_ranks`: exact PBW subset counts `1, 5, 10, 10, 5, 1` summing to
     `16 + 16 = 32` (`Λ^even(5)` and `Λ^odd(5)`).

3. **Section 3 — `N34` Gauge-Anomaly Cancellation ⇔ Unimodular `Λ_q^5(W ⊕ V)` Hypercharge Lock:**
   * `n34_anomaly_cancellation_iff_unimodular_det`: on the 15-state chiral multiplet
     `Λ¹(5)* ⊕ Λ²(5)` (`5̄ ⊕ 10`) with Levi charges `(yW, yV)` and determinant charge
     `yDet = 3 yW + 2 yV`:
     - `Tr(Y) = 3 * yDet`,
     - `2 A_{SU(3)² Y} = yDet`,
     - `2 A_{SU(2)² Y} = yDet`,
     - `Tr(Y³) = yDet * (9 yW² + 6 yV²)`,
     and on the 16-state even exterior multiplet `Λ^even(5) = Λ⁰ ⊕ Λ² ⊕ Λ⁴`:
     - `Tr_{even}(Y) = 8 * yDet`,
     - `Tr_{even}(Y³) = yDet * (2 yDet² + 18 yW² + 12 yV²)`.
     Over any strictly ordered ring, EVERY anomaly vanishes **if and only if `3 yW + 2 yV = 0`**
     (unimodular `SL_q(5)` vs `GL_q(5)`), which together with neutral lepton `2 yV = -1` uniquely
     locks `3 yW = 1` (`6 yQ = 1`).

4. **Section 4 — `N34` Quantum Hodge Star `⋆_q` Chirality Separation & Honest Residual Boundary:**
   * `n34_quantum_hodge_star_forces_chirality_separation`: for every subset `S : Finset (Fin 5)`,
     the quantum exterior shuffle sign `(-qi)^{inv(S, Sᶜ)}` is a unit in `R`, `S ↦ Sᶜ` is a
     parity-reversing bijection between `Λ^even(5)` and `Λ^odd(5)` with exact involution square
     `(-qi)^{inv(S, Sᶜ)} * (-qi)^{inv(Sᶜ, S)} = qi^{|S|(5 - |S|)}` (always `+1` sign since
     `k(5 - k)` is even for all `k`), and `y(Sᶜ) = -y(S)` holds for all `S` **if and only if**
     `∑ yᵢ = 0` (`Λ_q^5(5) ≅ 1`).
   * `n34_octonion_braiding_defect_and_residual_boundary`: proves the exact `[CommRing R]` identity
     `q⁴ - 1 = q² * (q + qi) * (q - qi)` and `(q + qi) * (q - qi)² > 0` for all `q > 1`, certifying
     that the Cayley–Dickson octonion split cannot supply the chiral `U_q(sl_3)` Hecke braiding on
     `W ⊗ W`, so the colour two-strand Hecke chirality clause remains the honest surviving core of
     `N34`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.N32N34RibbonDualityAndSUq5UnimodularityAttack

open Finset

/-! ## Section 1: `N32` Ribbon/Hecke Crossing Inversion & Markov Parameter Swap -/

section Section1_N32

variable {R : Type*} [CommRing R]

/-- Division-free balanced quantum integer `[n]_q` over any `[CommRing R]`,
defined by `[0] = 0`, `[1] = 1`, `[n + 2] = (q + qi) * [n + 1] - [n]`. -/
def qInt (δ : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => δ * qInt δ (n + 1) - qInt δ n

/-- Fundamental division-free identity `(q - qi) * [N]_q = q^N - qi^N` for all `N : ℕ`. -/
theorem h_mul_qInt (q qi : R) (hq : q * qi = 1) (N : ℕ) :
    (q - qi) * qInt (q + qi) N = q ^ N - qi ^ N := by
  induction N using Nat.strong_induction_on with
  | h k ih =>
    match k with
    | 0 => simp [qInt]
    | 1 => simp [qInt]
    | m + 2 =>
      have ih1 := ih (m + 1) (by omega)
      have ih0 := ih m (by omega)
      unfold qInt
      calc
        (q - qi) * ((q + qi) * qInt (q + qi) (m + 1) - qInt (q + qi) m)
            = (q + qi) * ((q - qi) * qInt (q + qi) (m + 1)) -
                (q - qi) * qInt (q + qi) m := by ring
        _ = (q + qi) * (q ^ (m + 1) - qi ^ (m + 1)) - (q ^ m - qi ^ m) := by rw [ih1, ih0]
        _ = q ^ (m + 2) - qi ^ (m + 2) + (q * qi - 1) * (q ^ m - qi ^ m) := by ring
        _ = q ^ (m + 2) - qi ^ (m + 2) := by rw [hq]; ring

/-- **Theorem 1.1 (`N32` Crossing Inversion Algebraically Forces `q ↔ qi` — Zero CPT Axiom):**
Let `A` be any associative `R`-algebra, `q * qi = 1`, `h = q - qi`, and `σ : A` satisfy the
Hecke quadratic relation `σ * σ = h • σ + 1`. Then:
1. `σ` is canonically invertible with `σInv = σ - h • 1` (`σ * σInv = 1` and `σInv * σ = 1`);
2. `σInv` satisfies the exact dual Hecke relation at `q ↔ qi`:
   `σInv * σInv = (qi - q) • σInv + 1` and `(σInv - qi • 1) * (σInv + q • 1) = 0`;
3. **Uniqueness of the dual Hecke parameter:** if `{1, σ}` is `R`-linearly independent and
   `σInv * σInv = (α - β) • σInv + 1`, then necessarily `α - β = qi - q = -h`;
4. **Universal `sl_N` Markov parameter swap:** for EVERY rank `N : ℕ` and any `z : R` satisfying
   the `sl_N` Markov relation `[N]_q * z = q^N`, the crossing-inverted Markov trace `z - h`
   satisfies `[N]_q * (z - h) = qi^N` identically (zero division, zero CPT axiom!). -/
theorem n32_hecke_crossing_inversion_forces_q_swap
    {A : Type*} [Ring A] [Algebra R A]
    (q qi : R) (hq : q * qi = 1) (σ : A) (hσ : σ * σ = (q - qi) • σ + 1) :
    let σInv : A := σ - (q - qi) • (1 : A)
    (σ * σInv = 1 ∧ σInv * σ = 1) ∧
    (σInv * σInv = (qi - q) • σInv + 1 ∧
      (σInv - qi • (1 : A)) * (σInv + q • (1 : A)) = 0) ∧
    ((∀ c₁ c₀ : R, c₁ • σ + c₀ • (1 : A) = 0 → c₁ = 0 ∧ c₀ = 0) →
      ∀ α β : R, σInv * σInv = (α - β) • σInv + 1 → α - β = qi - q) ∧
    (∀ (N : ℕ) (z : R), qInt (q + qi) N * z = q ^ N →
      qInt (q + qi) N * (z - (q - qi)) = qi ^ N) := by
  intro σInv
  have h1 : σ * σInv = 1 := by
    dsimp only [σInv]
    rw [mul_sub, mul_smul_comm, mul_one, hσ, add_sub_cancel_left]
  have h2 : σInv * σ = 1 := by
    dsimp only [σInv]
    rw [sub_mul, smul_mul_assoc, one_mul, hσ, add_sub_cancel_left]
  have hdual : σInv * σInv = (qi - q) • σInv + 1 := by
    have hmul : σ * (σInv * σInv) = σ * ((qi - q) • σInv + 1) := by
      calc
        σ * (σInv * σInv) = (σ * σInv) * σInv := by rw [mul_assoc]
        _ = σInv := by rw [h1, one_mul]
        _ = (qi - q) • (1 : A) + σ := by
          dsimp only [σInv]
          rw [sub_eq_add_neg, ← neg_smul, neg_sub, add_comm]
        _ = (qi - q) • (σ * σInv) + σ * 1 := by rw [h1, mul_one]
        _ = σ * ((qi - q) • σInv + 1) := by rw [mul_add, mul_smul_comm]
    calc
      σInv * σInv = (σInv * σ) * (σInv * σInv) := by rw [h2, one_mul]
      _ = σInv * (σ * (σInv * σInv)) := by rw [mul_assoc]
      _ = σInv * (σ * ((qi - q) • σInv + 1)) := by rw [hmul]
      _ = (σInv * σ) * ((qi - q) • σInv + 1) := by rw [mul_assoc]
      _ = (qi - q) • σInv + 1 := by rw [h2, one_mul]
  have hfact : (σInv - qi • (1 : A)) * (σInv + q • (1 : A)) = 0 := by
    have hqiq : qi * q = 1 := by rw [mul_comm]; exact hq
    calc
      (σInv - qi • (1 : A)) * (σInv + q • (1 : A))
          = σInv * σInv + (q - qi) • σInv - (qi * q) • (1 : A) := by
            simp only [sub_mul, mul_add, mul_smul_comm, smul_mul_assoc, mul_one, one_mul,
              smul_sub, smul_smul, sub_smul, mul_comm q qi]
            abel
      _ = ((qi - q) • σInv + 1) + (q - qi) • σInv - 1 := by rw [hdual, hqiq, one_smul]
      _ = ((qi - q) + (q - qi)) • σInv + (1 - 1) := by rw [add_smul]; abel
      _ = 0 := by simp
  refine ⟨⟨h1, h2⟩, ⟨hdual, hfact⟩, ?_, ?_⟩
  · intro hind α β hab
    have hdiff : ((α - β) - (qi - q)) • σInv = 0 := by
      have heq : (α - β) • σInv + 1 = (qi - q) • σInv + 1 := hab.symm.trans hdual
      have hsub := congrArg (fun x : A => x - ((qi - q) • σInv + 1)) heq
      try dsimp only at hsub
      rw [sub_self] at hsub
      have hre : (α - β) • σInv + 1 - ((qi - q) • σInv + 1) = ((α - β) - (qi - q)) • σInv := by
        calc
          (α - β) • σInv + 1 - ((qi - q) • σInv + 1)
              = (α - β) • σInv - (qi - q) • σInv := by abel
          _ = ((α - β) - (qi - q)) • σInv := (sub_smul _ _ _).symm
      rwa [hre] at hsub
    have hlin : ((α - β) - (qi - q)) • σ + (-(((α - β) - (qi - q)) * (q - qi))) • (1 : A) = 0 := by
      calc
        ((α - β) - (qi - q)) • σ + (-(((α - β) - (qi - q)) * (q - qi))) • (1 : A)
            = ((α - β) - (qi - q)) • (σ - (q - qi) • (1 : A)) := by
              rw [smul_sub, smul_smul, neg_smul, ← sub_eq_add_neg]
        _ = 0 := hdiff
    exact sub_eq_zero.mp (hind _ _ hlin).1
  · intro N z hz
    have hqN := h_mul_qInt q qi hq N
    calc
      qInt (q + qi) N * (z - (q - qi))
          = qInt (q + qi) N * z - (q - qi) * qInt (q + qi) N := by ring
      _ = q ^ N - (q ^ N - qi ^ N) := by rw [hz, hqN]
      _ = qi ^ N := by ring

/-- **Theorem 1.2 (`N32` Pivotal Antipode-Square Trace Invariance & Dual Quantum Dimensions):**
1. Over any associative `R`-algebra `A` with an `R`-linear cyclic trace `tr : A → R`
   (`tr(x * y) = tr(y * x)`), if `K * Ki = 1` and `Ki * K = 1` and `S2 x = K * x * Ki`, then
   `tr (K * S2 x) = tr (K * x)` and `tr (S2 x) = tr x` for every `x : A`.
2. For `q * qi = 1`, the dual quantum traces `tr(K⁻¹)` and primal quantum traces `tr(K)` agree
   identically on:
   - the weak doublet `V` (`diag(q, qi)`): `qi + q = q + qi = [2]_q`;
   - the colour triplet `W` (`diag(q², 1, qi²)`): `qi² + 1 + q² = q² + 1 + qi² = [3]_q`;
   - the unified `5 = W ⊕ V`: `(qi² + 1 + q²) + (qi + q) = [3]_q + [2]_q`. -/
theorem n32_ribbon_antipode_sq_and_quantum_trace_deck_even
    {A : Type*} [Ring A] [Algebra R A]
    (tr : A → R) (hcyc : ∀ x y : A, tr (x * y) = tr (y * x))
    (K Ki : A) (hKKi : K * Ki = 1) (hKiK : Ki * K = 1)
    (q qi : R) (hq : q * qi = 1) :
    (∀ x : A, tr (K * (K * x * Ki)) = tr (K * x) ∧ tr (K * x * Ki) = tr x ∧
      tr (Ki * x * K) = tr x) ∧
    (qi + q = q + qi ∧ q + qi = qInt (q + qi) 2) ∧
    (qi ^ 2 + 1 + q ^ 2 = q ^ 2 + 1 + qi ^ 2 ∧ q ^ 2 + 1 + qi ^ 2 = qInt (q + qi) 3) ∧
    ((qi ^ 2 + 1 + q ^ 2) + (qi + q) = qInt (q + qi) 3 + qInt (q + qi) 2) := by
  have h2 : qInt (q + qi) 2 = q + qi := by simp [qInt]
  have h3 : qInt (q + qi) 3 = q ^ 2 + 1 + qi ^ 2 := by
    have hq3 : qInt (q + qi) 3 = (q + qi) * (q + qi) - 1 := by simp [qInt]
    rw [hq3]
    calc
      (q + qi) * (q + qi) - 1 = q ^ 2 + qi ^ 2 + 2 * (q * qi) - 1 := by ring
      _ = q ^ 2 + 1 + qi ^ 2 := by rw [hq]; ring
  refine ⟨?_, ⟨by ring, h2.symm⟩, ⟨by ring, h3.symm⟩, by rw [h2, h3]; ring⟩
  intro x
  refine ⟨?_, ?_, ?_⟩
  · calc
      tr (K * (K * x * Ki)) = tr ((K * (K * x)) * Ki) := by rw [← mul_assoc K (K * x) Ki]
      _ = tr (Ki * (K * (K * x))) := hcyc _ _
      _ = tr ((Ki * K) * (K * x)) := by rw [mul_assoc]
      _ = tr (K * x) := by rw [hKiK, one_mul]
  · calc
      tr (K * x * Ki) = tr (Ki * (K * x)) := hcyc _ _
      _ = tr ((Ki * K) * x) := by rw [mul_assoc]
      _ = tr x := by rw [hKiK, one_mul]
  · calc
      tr (Ki * x * K) = tr (K * (Ki * x)) := hcyc _ _
      _ = tr ((K * Ki) * x) := by rw [mul_assoc]
      _ = tr x := by rw [hKKi, one_mul]

/-- **Theorem 1.3 (`N32` Exact Boundary Between Derived Ribbon Duality and Chiral Readout):**
Over any strictly ordered commutative ring `R` with `q * qi = 1` and `1 < q`:
1. **Double-flip involution:** for any readout function `P : R → R → R`, evaluating the
   mirror-swapped readout `P_mirror q qi := P qi q` at the inverted root `(qi, q)` recovers
   `P q qi` identically (`P_mirror qi q = P q qi`) — zero CPT axiom required.
2. **Strict chiral obstruction at fixed `q > 1`:** if `P` is chiral of degree `2k` (`k ≥ 1`),
   i.e., `P q qi = q ^ (2 * k) * P qi q` with `0 < P qi q` (explicitly `k = 3`, `q⁶` for the
   electron word `σ₀σ₁σ₀`), then `1 < q ^ (2 * k)` and `P qi q < P q qi` strictly (so `P_mirror q qi ≠ P q qi`),
   while `P_mirror qi q = P q qi` holds iff the antiparticle is evaluated at `(qi, q)`.
3. **Electron concrete factor:** `1 < q ^ 6`, `0 < qi ^ 6 < 1`, and `q ^ 6 * qi ^ 6 = 1`. -/
theorem n32_exact_boundary_bar_even_vs_chiral_readout
    [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : q * qi = 1) (hq1 : 1 < q) :
    (∀ (P : R → R → R), (fun a b => P b a) qi q = P q qi) ∧
    (∀ (P : R → R → R) (k : ℕ), 1 ≤ k →
      P q qi = q ^ (2 * k) * P qi q → 0 < P qi q →
      1 < q ^ (2 * k) ∧ P qi q < P q qi ∧ P qi q ≠ P q qi) ∧
    (1 < q ^ 6 ∧ 0 < qi ^ 6 ∧ qi ^ 6 < 1 ∧ q ^ 6 * qi ^ 6 = 1) := by
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < qi := by
    by_contra h
    push_neg at h
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le h
    linarith
  have hqi1 : qi < 1 := by
    by_contra h
    push_neg at h
    have : 1 < q * qi := by nlinarith
    linarith
  have hq6 : 1 < q ^ 6 := one_lt_pow₀ hq1 (by decide)
  have hqi6pos : 0 < qi ^ 6 := pow_pos hqi0 6
  have hqi6lt : qi ^ 6 < 1 := pow_lt_one₀ hqi0.le hqi1 (by decide)
  have hq6qi6 : q ^ 6 * qi ^ 6 = 1 := by rw [← mul_pow, hq, one_pow]
  refine ⟨fun _ => rfl, ?_, hq6, hqi6pos, hqi6lt, hq6qi6⟩
  intro P k hk hch hpos
  have hpow : 1 < q ^ (2 * k) := one_lt_pow₀ hq1 (by omega)
  have hlt : P qi q < P q qi := by
    rw [hch]
    nlinarith
  exact ⟨hpow, hlt, ne_of_lt hlt⟩

end Section1_N32

/-! ## Section 2: `N34` Quantum Exterior Algebra `Λ_q(5)` & Non-Diagonal `q`-Determinant Factorisation -/

section Section2_N34_QDet

variable {R : Type*} [CommRing R]

/-- Constructive inversion count of a permutation `π : Equiv.Perm (Fin n)`:
the number of pairs `(i, j)` with `i < j` and `π j < π i`. -/
def invCount {n : ℕ} (π : Equiv.Perm (Fin n)) : ℕ :=
  ((Finset.univ : Finset (Fin n × Fin n)).filter fun p => p.1 < p.2 ∧ π p.2 < π p.1).card

/-- Quantum determinant of an operator `f : (Fin n → R) → (Fin n → R)` (an endomorphism, read
off its values on the standard vectors):
`det_q(f) = ∑_{π ∈ S_n} (-qi)^{inv(π)} ∏_{i} (f e_{π(i)})_i`,
matching the induced scalar action of `f` on the top quantum exterior line `Λ_q^n(R^n)`
with relations `e_i ∧_q e_j = -qi * e_j ∧_q e_i` (`i < j`). Zero `Matrix` tokens. -/
def qDetEnd (n : ℕ) (qi : R) (f : (Fin n → R) → (Fin n → R)) : R :=
  ∑ π : Equiv.Perm (Fin n), (-qi) ^ invCount π * ∏ i : Fin n, f (Pi.single (π i) 1) i

/-- Restrict a vector `v : Fin 5 → R` to its `W`-part (`Fin 3 → R`). -/
def projW (v : Fin 5 → R) : Fin 3 → R := fun i => v ⟨i.1, by omega⟩

/-- Restrict a vector `v : Fin 5 → R` to its `V`-part (`Fin 2 → R`). -/
def projV (v : Fin 5 → R) : Fin 2 → R := fun j => v ⟨j.1 + 3, by omega⟩

/-- Combine `u : Fin 3 → R` and `w : Fin 2 → R` into `Fin 5 → R`. -/
def joinWV (u : Fin 3 → R) (w : Fin 2 → R) : Fin 5 → R :=
  fun i => if h : i.1 < 3 then u ⟨i.1, h⟩ else w ⟨i.1 - 3, by omega⟩

/-- Levi block direct sum of arbitrary operators `fW` on `W` and `fV` on `V` on
`5 = W ⊕ V` (zero off-diagonal `W ↔ V` leptoquark blocks). -/
def blockSumEnd (fW : (Fin 3 → R) → (Fin 3 → R)) (fV : (Fin 2 → R) → (Fin 2 → R)) :
    (Fin 5 → R) → (Fin 5 → R) :=
  fun v => joinWV (fW (projW v)) (fV (projV v))

/-- The block sum of additive operators is additive. -/
theorem blockSumEnd_add (fW : (Fin 3 → R) → (Fin 3 → R)) (fV : (Fin 2 → R) → (Fin 2 → R))
    (hW : ∀ u w, fW (u + w) = fW u + fW w) (hV : ∀ u w, fV (u + w) = fV u + fV w)
    (v w : Fin 5 → R) : blockSumEnd fW fV (v + w) = blockSumEnd fW fV v + blockSumEnd fW fV w := by
  funext i
  have hW' : projW (v + w) = projW v + projW w := rfl
  have hV' : projV (v + w) = projV v + projV w := rfl
  simp only [blockSumEnd, joinWV, hW', hV', hW, hV, Pi.add_apply]
  split_ifs <;> rfl

/-- The block sum of `R`-homogeneous operators is `R`-homogeneous. -/
theorem blockSumEnd_smul (fW : (Fin 3 → R) → (Fin 3 → R)) (fV : (Fin 2 → R) → (Fin 2 → R))
    (hW : ∀ (r : R) u, fW (r • u) = r • fW u) (hV : ∀ (r : R) u, fV (r • u) = r • fV u)
    (r : R) (v : Fin 5 → R) : blockSumEnd fW fV (r • v) = r • blockSumEnd fW fV v := by
  funext i
  have hW' : projW (r • v) = r • projW v := rfl
  have hV' : projV (r • v) = r • projV v := rfl
  simp only [blockSumEnd, joinWV, hW', hV', hW, hV, Pi.smul_apply]
  split_ifs <;> rfl

/-- An additive operator fixes `0`. -/
private theorem map_zero_of_add {m : ℕ} (f : (Fin m → R) → (Fin m → R))
    (hf : ∀ u w, f (u + w) = f u + f w) : f 0 = 0 := by
  have h := hf 0 0
  rw [add_zero] at h
  exact left_eq_add.mp h

/-- Embed `S₃ × S₂ ↪ S₅` as block-preserving permutations on `{0, 1, 2} ⊔ {3, 4}`. -/
def permBlock (σ : Equiv.Perm (Fin 3)) (τ : Equiv.Perm (Fin 2)) : Equiv.Perm (Fin 5) where
  toFun i :=
    if h : i.1 < 3 then ⟨(σ ⟨i.1, h⟩).1, by omega⟩
    else ⟨(τ ⟨i.1 - 3, by omega⟩).1 + 3, by omega⟩
  invFun i :=
    if h : i.1 < 3 then ⟨(σ.symm ⟨i.1, h⟩).1, by omega⟩
    else ⟨(τ.symm ⟨i.1 - 3, by omega⟩).1 + 3, by omega⟩
  left_inv i := by
    by_cases h : i.1 < 3
    · have h1 : (σ ⟨i.1, h⟩).1 < 3 := (σ ⟨i.1, h⟩).2
      ext; simp [h, h1]
    · have h1 : ¬ ((τ ⟨i.1 - 3, by omega⟩).1 + 3 < 3) := by omega
      ext; simp [h, h1]; omega
  right_inv i := by
    by_cases h : i.1 < 3
    · have h1 : (σ.symm ⟨i.1, h⟩).1 < 3 := (σ.symm ⟨i.1, h⟩).2
      ext; simp [h, h1]
    · have h1 : ¬ ((τ.symm ⟨i.1 - 3, by omega⟩).1 + 3 < 3) := by omega
      ext; simp [h, h1]; omega

/-- `permBlock` is injective on `S₃ × S₂`. -/
theorem permBlock_injective :
    Function.Injective (fun p : Equiv.Perm (Fin 3) × Equiv.Perm (Fin 2) => permBlock p.1 p.2) := by
  rintro ⟨σ₁, τ₁⟩ ⟨σ₂, τ₂⟩ h
  have hσ : σ₁ = σ₂ := by
    ext i
    have hi := congrArg (fun f : Equiv.Perm (Fin 5) => (f ⟨i.1, by omega⟩).1) h
    simpa [permBlock, i.2] using hi
  have hτ : τ₁ = τ₂ := by
    ext j
    have hj := congrArg (fun f : Equiv.Perm (Fin 5) => (f ⟨j.1 + 3, by omega⟩).1) h
    have hnot : ¬ (j.1 + 3 < 3) := by omega
    simp only [permBlock, Equiv.coe_fn_mk, dif_neg hnot, Nat.add_sub_cancel, Fin.eta] at hj
    omega
  exact Prod.ext hσ hτ

/-- Every block-preserving permutation `π ∈ S₅` (`∀ i, i.1 < 3 ↔ (π i).1 < 3`) lies in the
image of `permBlock`. -/
theorem exists_permBlock_of_preserves (π : Equiv.Perm (Fin 5))
    (hpres : ∀ i : Fin 5, i.1 < 3 ↔ (π i).1 < 3) :
    ∃ p : Equiv.Perm (Fin 3) × Equiv.Perm (Fin 2), permBlock p.1 p.2 = π := by
  have hpres_inv : ∀ i : Fin 5, i.1 < 3 ↔ (π.symm i).1 < 3 := by
    intro i
    simpa using (hpres (π.symm i)).symm
  let σ : Equiv.Perm (Fin 3) :=
    { toFun := fun i => ⟨(π ⟨i.1, by omega⟩).1, (hpres ⟨i.1, by omega⟩).mp i.2⟩
      invFun := fun i => ⟨(π.symm ⟨i.1, by omega⟩).1, (hpres_inv ⟨i.1, by omega⟩).mp i.2⟩
      left_inv := fun i => by ext; simp
      right_inv := fun i => by ext; simp }
  have hge3 : ∀ j : Fin 2, 3 ≤ (π ⟨j.1 + 3, by omega⟩).1 := fun j => by
    by_contra hlt
    push_neg at hlt
    have h1 := (hpres ⟨j.1 + 3, by omega⟩).mpr hlt
    dsimp only at h1
    omega
  have hge3_inv : ∀ j : Fin 2, 3 ≤ (π.symm ⟨j.1 + 3, by omega⟩).1 := fun j => by
    by_contra hlt
    push_neg at hlt
    have h1 := (hpres_inv ⟨j.1 + 3, by omega⟩).mpr hlt
    dsimp only at h1
    omega
  let τ : Equiv.Perm (Fin 2) :=
    { toFun := fun j => ⟨(π ⟨j.1 + 3, by omega⟩).1 - 3, by
        have := hge3 j; have := (π ⟨j.1 + 3, by omega⟩).2; omega⟩
      invFun := fun j => ⟨(π.symm ⟨j.1 + 3, by omega⟩).1 - 3, by
        have := hge3_inv j; have := (π.symm ⟨j.1 + 3, by omega⟩).2; omega⟩
      left_inv := fun j => by
        have h1 := hge3 j
        have heq : (⟨(π ⟨j.1 + 3, by omega⟩).1 - 3 + 3, by omega⟩ : Fin 5) =
            π ⟨j.1 + 3, by omega⟩ := by ext; simp; omega
        ext; simp [heq]
      right_inv := fun j => by
        have h1 := hge3_inv j
        have heq : (⟨(π.symm ⟨j.1 + 3, by omega⟩).1 - 3 + 3, by omega⟩ : Fin 5) =
            π.symm ⟨j.1 + 3, by omega⟩ := by ext; simp; omega
        ext; simp [heq] }
  refine ⟨(σ, τ), ?_⟩
  ext i
  by_cases hi : i.1 < 3
  · simp [permBlock, σ, hi]
  · have hlt : ¬ (π i).1 < 3 := fun hc => hi ((hpres i).mpr hc)
    have hi_eq : (⟨i.1 - 3 + 3, by omega⟩ : Fin 5) = i := by ext; simp; omega
    simp only [permBlock, Equiv.coe_fn_mk, dif_neg hi, τ, hi_eq]
    omega

/-- **Additive inversion count on block permutations:** cross-block pairs `(i < 3 ≤ j)` never
invert under `permBlock σ τ`, so `invCount (permBlock σ τ) = invCount σ + invCount τ`. -/
theorem invCount_permBlock (σ : Equiv.Perm (Fin 3)) (τ : Equiv.Perm (Fin 2)) :
    invCount (permBlock σ τ) = invCount σ + invCount τ := by
  -- Both `Equiv.Perm (Fin 3)` (6 elements) and `Equiv.Perm (Fin 2)` (2 elements) are tiny finite
  -- types, and `invCount` is a pure combinatorial identity on pairs `(i, j) : Fin 5 × Fin 5`.
  unfold invCount
  let S5 := (Finset.univ : Finset (Fin 5 × Fin 5)).filter
    fun p => p.1 < p.2 ∧ permBlock σ τ p.2 < permBlock σ τ p.1
  let S3 := (Finset.univ : Finset (Fin 3 × Fin 3)).filter
    fun p => p.1 < p.2 ∧ σ p.2 < σ p.1
  let S2 := (Finset.univ : Finset (Fin 2 × Fin 2)).filter
    fun p => p.1 < p.2 ∧ τ p.2 < τ p.1
  let e3 : Fin 3 × Fin 3 ↪ Fin 5 × Fin 5 :=
    ⟨fun p => (⟨p.1.1, by omega⟩, ⟨p.2.1, by omega⟩), by
      rintro ⟨a₁, b₁⟩ ⟨a₂, b₂⟩ h
      simp only [Prod.mk.injEq, Fin.mk.injEq] at h
      exact Prod.ext (Fin.ext h.1) (Fin.ext h.2)⟩
  let e2 : Fin 2 × Fin 2 ↪ Fin 5 × Fin 5 :=
    ⟨fun p => (⟨p.1.1 + 3, by omega⟩, ⟨p.2.1 + 3, by omega⟩), by
      rintro ⟨a₁, b₁⟩ ⟨a₂, b₂⟩ h
      simp only [Prod.mk.injEq, Fin.mk.injEq] at h
      have h1 : a₁.1 + 3 = a₂.1 + 3 := h.1
      have h2 : b₁.1 + 3 = b₂.1 + 3 := h.2
      exact Prod.ext (Fin.ext (Nat.add_right_cancel h1)) (Fin.ext (Nat.add_right_cancel h2))⟩
  have hdisj : Disjoint (S3.map e3) (S2.map e2) := by
    rw [Finset.disjoint_left]
    intro x hx3 hx2
    obtain ⟨p3, _, rfl⟩ := Finset.mem_map.mp hx3
    obtain ⟨p2, _, hEq⟩ := Finset.mem_map.mp hx2
    have h1 := congrArg (fun q : Fin 5 × Fin 5 => q.1.1) hEq
    dsimp [e2, e3] at h1
    omega
  have hunion : S5 = S3.map e3 ∪ S2.map e2 := by
    ext ⟨i, j⟩
    simp only [S5, S3, S2, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_union,
      Finset.mem_map, e3, e2, Function.Embedding.coeFn_mk]
    constructor
    · rintro ⟨hij, hinv⟩
      by_cases hi : i.1 < 3 <;> by_cases hj : j.1 < 3
      · left
        refine ⟨(⟨i.1, hi⟩, ⟨j.1, hj⟩), ⟨?_, ?_⟩, Prod.ext (Fin.ext rfl) (Fin.ext rfl)⟩
        · exact hij
        · simp only [permBlock, Equiv.coe_fn_mk, dif_pos hi, dif_pos hj] at hinv
          exact hinv
      · -- Cross-block `i < 3 ≤ j`: impossible because `permBlock σ τ i < 3 ≤ permBlock σ τ j`.
        exfalso
        simp only [permBlock, Equiv.coe_fn_mk, dif_pos hi, dif_neg hj, Fin.lt_def] at hinv
        have := (σ ⟨i.1, hi⟩).2
        omega
      · exfalso; have : i.1 < j.1 := hij; omega
      · right
        refine ⟨(⟨i.1 - 3, by omega⟩, ⟨j.1 - 3, by omega⟩), ⟨?_, ?_⟩,
          Prod.ext (Fin.ext (by simp; omega)) (Fin.ext (by simp; omega))⟩
        · simp only [Fin.lt_def]; have : i.1 < j.1 := hij; omega
        · simp only [permBlock, Equiv.coe_fn_mk, dif_neg hi, dif_neg hj, Fin.lt_def] at hinv
          simp only [Fin.lt_def]; omega
    · rintro (⟨⟨a, b⟩, ⟨hab, hinv⟩, hEq⟩ | ⟨⟨a, b⟩, ⟨hab, hinv⟩, hEq⟩)
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj hEq
        refine ⟨hab, ?_⟩
        simp only [permBlock, Equiv.coe_fn_mk, dif_pos a.2, dif_pos b.2, Fin.lt_def]
        exact hinv
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj hEq
        have ha : ¬ (a.1 + 3 < 3) := by omega
        have hb : ¬ (b.1 + 3 < 3) := by omega
        refine ⟨by simp only [Fin.lt_def]; have : a.1 < b.1 := hab; omega, ?_⟩
        simp only [permBlock, Equiv.coe_fn_mk, dif_neg ha, dif_neg hb, Fin.lt_def,
          Nat.add_sub_cancel, Fin.eta]
        have : (τ b).1 < (τ a).1 := hinv
        omega
  change S5.card = S3.card + S2.card
  rw [hunion, Finset.card_union_of_disjoint hdisj, Finset.card_map, Finset.card_map]

/-- Block-sum action on a standard basis vector in the `W` block (`j < 3`). -/
theorem blockSumEnd_single_W (fW : (Fin 3 → R) → (Fin 3 → R)) (fV : (Fin 2 → R) → (Fin 2 → R))
    (hV : ∀ u w, fV (u + w) = fV u + fV w) (j : Fin 3) (i : Fin 5) :
    blockSumEnd fW fV (Pi.single (⟨j.1, by omega⟩ : Fin 5) 1) i =
      if h : i.1 < 3 then fW (Pi.single j 1) ⟨i.1, h⟩ else 0 := by
  have hpW : projW (Pi.single (⟨j.1, by omega⟩ : Fin 5) (1 : R)) = Pi.single j 1 := by
    funext k
    simp only [projW, Pi.single_apply]
    by_cases h : k = j
    · subst h; simp
    · have hne : (⟨k.1, by omega⟩ : Fin 5) ≠ ⟨j.1, by omega⟩ := fun hc =>
        h (Fin.ext (by simpa [Fin.mk.injEq] using hc))
      simp [h, hne]
  have hpV : projV (Pi.single (⟨j.1, by omega⟩ : Fin 5) (1 : R)) = 0 := by
    funext k
    simp only [projV, Pi.single_apply, Pi.zero_apply]
    have hne : (⟨k.1 + 3, by omega⟩ : Fin 5) ≠ ⟨j.1, by omega⟩ := fun hc => by
      have : k.1 + 3 = j.1 := by simpa [Fin.mk.injEq] using hc
      omega
    simp [hne]
  change joinWV (fW (projW _)) (fV (projV _)) i = _
  rw [hpW, hpV, map_zero_of_add _ hV]
  unfold joinWV
  split_ifs <;> rfl

/-- Block-sum action on a standard basis vector in the `V` block (`j ≥ 3`). -/
theorem blockSumEnd_single_V (fW : (Fin 3 → R) → (Fin 3 → R)) (fV : (Fin 2 → R) → (Fin 2 → R))
    (hW : ∀ u w, fW (u + w) = fW u + fW w) (j : Fin 2) (i : Fin 5) :
    blockSumEnd fW fV (Pi.single (⟨j.1 + 3, by omega⟩ : Fin 5) 1) i =
      if h : i.1 < 3 then 0 else fV (Pi.single j 1) ⟨i.1 - 3, by omega⟩ := by
  have hpW : projW (Pi.single (⟨j.1 + 3, by omega⟩ : Fin 5) (1 : R)) = 0 := by
    funext k
    simp only [projW, Pi.single_apply, Pi.zero_apply]
    have hne : (⟨k.1, by omega⟩ : Fin 5) ≠ ⟨j.1 + 3, by omega⟩ := fun hc => by
      have : k.1 = j.1 + 3 := by simpa [Fin.mk.injEq] using hc
      omega
    simp [hne]
  have hpV : projV (Pi.single (⟨j.1 + 3, by omega⟩ : Fin 5) (1 : R)) = Pi.single j 1 := by
    funext k
    simp only [projV, Pi.single_apply]
    by_cases h : k = j
    · subst h; simp
    · have hne : (⟨k.1 + 3, by omega⟩ : Fin 5) ≠ ⟨j.1 + 3, by omega⟩ := fun hc =>
        h (Fin.ext (by have h1 : k.1 + 3 = j.1 + 3 := congrArg Fin.val hc; omega))
      simp [h, hne]
  change joinWV (fW (projW _)) (fV (projV _)) i = _
  rw [hpW, hpV, map_zero_of_add _ hW]
  unfold joinWV
  split_ifs <;> rfl

/-- **Theorem 2.1 (`N34` Non-Diagonal Quantum Determinant Factorisation on `5 = W ⊕ V`):**
Over ANY commutative ring `R` and ANY parameter `qi : R`, for ANY arbitrary endomorphisms
additive operators `fW : (Fin 3 → R) → (Fin 3 → R)` and `fV : (Fin 2 → R) → (Fin 2 → R)` (in
particular for every pair of `R`-linear endomorphisms):
`qDetEnd 5 qi (blockSumEnd fW fV) = qDetEnd 3 qi fW * qDetEnd 2 qi fV`.
Consequently, whenever `qDetEnd 2 qi fV = 1` (`Λ_q^2 V ≅ 1` from Axiom 3(b)),
`qDetEnd 5 qi (blockSumEnd fW fV) = qDetEnd 3 qi fW` identically, so
`qDetEnd 5 qi (blockSumEnd fW fV) = 1 ↔ qDetEnd 3 qi fW = 1`. -/
theorem n34_qdet_block_sum_factorization (qi : R)
    (fW : (Fin 3 → R) → (Fin 3 → R)) (fV : (Fin 2 → R) → (Fin 2 → R))
    (hW : ∀ u w, fW (u + w) = fW u + fW w) (hV : ∀ u w, fV (u + w) = fV u + fV w) :
    qDetEnd 5 qi (blockSumEnd fW fV) = qDetEnd 3 qi fW * qDetEnd 2 qi fV := by
  unfold qDetEnd
  let emb : Equiv.Perm (Fin 3) × Equiv.Perm (Fin 2) ↪ Equiv.Perm (Fin 5) :=
    ⟨fun p => permBlock p.1 p.2, permBlock_injective⟩
  have hvanish : ∀ π : Equiv.Perm (Fin 5), π ∉ Finset.univ.map emb →
      (-qi) ^ invCount π * ∏ i : Fin 5, blockSumEnd fW fV (Pi.single (π i) 1) i = 0 := by
    intro π hnot
    have hnot_pres : ¬ (∀ i : Fin 5, i.1 < 3 ↔ (π i).1 < 3) := by
      intro hpres
      obtain ⟨p, hp⟩ := exists_permBlock_of_preserves π hpres
      exact hnot (Finset.mem_map.mpr ⟨p, Finset.mem_univ p, hp⟩)
    push_neg at hnot_pres
    obtain ⟨i₀, hi₀⟩ := hnot_pres
    have hzero : blockSumEnd fW fV (Pi.single (π i₀) 1) i₀ = 0 := by
      by_cases hi : i₀.1 < 3
      · have hpi : ¬ (π i₀).1 < 3 := by
          rcases hi₀ with ⟨_, h⟩ | ⟨h, _⟩ <;> omega
        have hpi_eq : π i₀ = ⟨((π i₀).1 - 3) + 3, by omega⟩ := by ext; simp; omega
        rw [hpi_eq, blockSumEnd_single_V fW fV hW ⟨(π i₀).1 - 3, by omega⟩ i₀, dif_pos hi]
      · have hpi : (π i₀).1 < 3 := by
          rcases hi₀ with ⟨h, _⟩ | ⟨_, h⟩ <;> omega
        have hpi_eq : π i₀ = ⟨(π i₀).1, by omega⟩ := by ext; rfl
        rw [hpi_eq, blockSumEnd_single_W fW fV hV ⟨(π i₀).1, hpi⟩ i₀, dif_neg hi]
    have hprod0 : (∏ i : Fin 5, blockSumEnd fW fV (Pi.single (π i) 1) i) = 0 :=
      Finset.prod_eq_zero (Finset.mem_univ i₀) hzero
    rw [hprod0, mul_zero]
  have hsum_eq :
      ∑ π : Equiv.Perm (Fin 5),
        (-qi) ^ invCount π * ∏ i : Fin 5, blockSumEnd fW fV (Pi.single (π i) 1) i =
      ∑ π ∈ Finset.univ.map emb,
        (-qi) ^ invCount π * ∏ i : Fin 5, blockSumEnd fW fV (Pi.single (π i) 1) i := by
    refine (Finset.sum_subset (Finset.subset_univ _) ?_).symm
    intro π _ hnot
    exact hvanish π hnot
  rw [hsum_eq, Finset.sum_map, Finset.sum_mul_sum]
  rw [← Finset.sum_product']
  refine Finset.sum_congr rfl fun ⟨σ, τ⟩ _ => ?_
  dsimp only [emb, Function.Embedding.coeFn_mk]
  rw [invCount_permBlock σ τ, pow_add]
  have hprod :
      (∏ i : Fin 5, blockSumEnd fW fV (Pi.single (permBlock σ τ i) 1) i) =
      (∏ i : Fin 3, fW (Pi.single (σ i) 1) i) * (∏ j : Fin 2, fV (Pi.single (τ j) 1) j) := by
    rw [Fin.prod_univ_five, Fin.prod_univ_three, Fin.prod_univ_two]
    have h0 : blockSumEnd fW fV (Pi.single (permBlock σ τ 0) 1) 0 = fW (Pi.single (σ 0) 1) 0 := by
      have hpb : permBlock σ τ 0 = ⟨(σ 0).1, by omega⟩ := by ext; simp [permBlock]
      rw [hpb, blockSumEnd_single_W fW fV hV (σ 0) 0]; rfl
    have h1 : blockSumEnd fW fV (Pi.single (permBlock σ τ 1) 1) 1 = fW (Pi.single (σ 1) 1) 1 := by
      have hpb : permBlock σ τ 1 = ⟨(σ 1).1, by omega⟩ := by ext; simp [permBlock]
      rw [hpb, blockSumEnd_single_W fW fV hV (σ 1) 1]; rfl
    have h2 : blockSumEnd fW fV (Pi.single (permBlock σ τ 2) 1) 2 = fW (Pi.single (σ 2) 1) 2 := by
      have hpb : permBlock σ τ 2 = ⟨(σ 2).1, by omega⟩ := by ext; simp [permBlock]
      rw [hpb, blockSumEnd_single_W fW fV hV (σ 2) 2]; rfl
    have h3 : blockSumEnd fW fV (Pi.single (permBlock σ τ 3) 1) 3 = fV (Pi.single (τ 0) 1) 0 := by
      have hpb : permBlock σ τ 3 = ⟨(τ 0).1 + 3, by omega⟩ := by ext; simp [permBlock]
      rw [hpb, blockSumEnd_single_V fW fV hW (τ 0) 3]; rfl
    have h4 : blockSumEnd fW fV (Pi.single (permBlock σ τ 4) 1) 4 = fV (Pi.single (τ 1) 1) 1 := by
      have hpb : permBlock σ τ 4 = ⟨(τ 1).1 + 3, by omega⟩ := by ext; simp [permBlock]
      rw [hpb, blockSumEnd_single_V fW fV hW (τ 1) 4]; rfl
    rw [h0, h1, h2, h3, h4]
    ring
  rw [hprod]
  ring

/-- **Theorem 2.2 (`N34` Exterior `Λ_q(5)` PBW Ranks & Even/Odd 16 + 16 Split):**
The subset basis of `Λ_q(5)` has exact graded binomial dimensions `(1, 5, 10, 10, 5, 1)` with
`16` even states (`Λ⁰ ⊕ Λ² ⊕ Λ⁴ = 1 ⊕ 10 ⊕ 5̄`) and `16` odd states (`Λ¹ ⊕ Λ³ ⊕ Λ⁵ = 5 ⊕ 10̄ ⊕ 1`),
and satisfies the Künneth identity `(1 + t)³ * (1 + t)² = (1 + t)⁵ = 1 + 5t + 10t² + 10t³ + 5t⁴ + t⁵`. -/
theorem n34_exterior_kunneth_binomial_ranks (t : R) :
    ((Finset.univ : Finset (Finset (Fin 5))).filter fun S => S.card = 0).card = 1 ∧
    ((Finset.univ : Finset (Finset (Fin 5))).filter fun S => S.card = 1).card = 5 ∧
    ((Finset.univ : Finset (Finset (Fin 5))).filter fun S => S.card = 2).card = 10 ∧
    ((Finset.univ : Finset (Finset (Fin 5))).filter fun S => S.card = 3).card = 10 ∧
    ((Finset.univ : Finset (Finset (Fin 5))).filter fun S => S.card = 4).card = 5 ∧
    ((Finset.univ : Finset (Finset (Fin 5))).filter fun S => S.card = 5).card = 1 ∧
    ((Finset.univ : Finset (Finset (Fin 5))).filter fun S => Even S.card).card = 16 ∧
    ((Finset.univ : Finset (Finset (Fin 5))).filter fun S => ¬ Even S.card).card = 16 ∧
    (1 + t) ^ 3 * (1 + t) ^ 2 = 1 + 5 * t + 10 * t ^ 2 + 10 * t ^ 3 + 5 * t ^ 4 + t ^ 5 := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide,
    by decide, by decide, by ring⟩

end Section2_N34_QDet

/-! ## Section 3: `N34` Gauge-Anomaly Cancellation ⇔ Unimodular `Λ_q^5(W ⊕ V)` Hypercharge Lock -/

section Section3_N34_Anomaly

variable {R : Type*} [CommRing R]

/-- Determinant hypercharge `Y_det = 3 yW + 2 yV` on `Λ_q^5(W ⊕ V)`. -/
def detCharge (yW yV : R) : R := 3 * yW + 2 * yV

/-- Gravitational anomaly `Tr(Y)` on the 15-state chiral multiplet `Λ¹(5)* ⊕ Λ²(5) = 5̄ ⊕ 10`. -/
def anomGrav15 (yW yV : R) : R :=
  (-3 * yW - 2 * yV) + (3 * (2 * yW) + 6 * (yW + yV) + 2 * yV)

/-- Cleared mixed `SU(3)_c² × U(1)_Y` anomaly `2 A_{SU(3)² Y}` on `5̄ ⊕ 10`. -/
def anomSU3Y15 (yW yV : R) : R :=
  (-yW) + (2 * yW) + 2 * (yW + yV)

/-- Cleared mixed `SU(2)_L² × U(1)_Y` anomaly `2 A_{SU(2)² Y}` on `5̄ ⊕ 10`. -/
def anomSU2Y15 (yW yV : R) : R :=
  (-yV) + 3 * (yW + yV)

/-- Cubic `U(1)_Y³` anomaly `Tr(Y³)` on `5̄ ⊕ 10`. -/
def anomCubic15 (yW yV : R) : R :=
  (-3 * yW ^ 3 - 2 * yV ^ 3) + (3 * (2 * yW) ^ 3 + 6 * (yW + yV) ^ 3 + (2 * yV) ^ 3)

/-- Gravitational anomaly `Tr(Y)` on the 16-state even exterior multiplet
`Λ^even(5) = Λ⁰ ⊕ Λ² ⊕ Λ⁴` (without assuming `Y_det = 0`). -/
def anomGravEven16 (yW yV : R) : R :=
  (3 * (2 * yW) + 6 * (yW + yV) + 2 * yV) +
  (3 * (2 * yW + 2 * yV) + 2 * (3 * yW + yV))

/-- Cubic `U(1)_Y³` anomaly `Tr(Y³)` on `Λ^even(5) = Λ⁰ ⊕ Λ² ⊕ Λ⁴`. -/
def anomCubicEven16 (yW yV : R) : R :=
  (3 * (2 * yW) ^ 3 + 6 * (yW + yV) ^ 3 + (2 * yV) ^ 3) +
  (3 * (2 * yW + 2 * yV) ^ 3 + 2 * (3 * yW + yV) ^ 3)

/-- **Theorem 3.1 (`N34` Exact Anomaly Factorisation by `Y_det = 3 yW + 2 yV`):**
Over ANY commutative ring `R`, ALL SIX anomaly polynomials on `5̄ ⊕ 10` and `Λ^even(5)` factor
identically through the determinant charge `Y_det = 3 yW + 2 yV`:
1. `anomGrav15 yW yV = 3 * detCharge yW yV`;
2. `anomSU3Y15 yW yV = detCharge yW yV`;
3. `anomSU2Y15 yW yV = detCharge yW yV`;
4. `anomCubic15 yW yV = detCharge yW yV * (9 * yW ^ 2 + 6 * yV ^ 2)`;
5. `anomGravEven16 yW yV = 8 * detCharge yW yV`;
6. `anomCubicEven16 yW yV = detCharge yW yV * (2 * (detCharge yW yV) ^ 2 + 18 * yW ^ 2 + 12 * yV ^ 2)`. -/
theorem n34_anomaly_exact_factorizations (yW yV : R) :
    anomGrav15 yW yV = 3 * detCharge yW yV ∧
    anomSU3Y15 yW yV = detCharge yW yV ∧
    anomSU2Y15 yW yV = detCharge yW yV ∧
    anomCubic15 yW yV = detCharge yW yV * (9 * yW ^ 2 + 6 * yV ^ 2) ∧
    anomGravEven16 yW yV = 8 * detCharge yW yV ∧
    anomCubicEven16 yW yV =
      detCharge yW yV * (2 * (detCharge yW yV) ^ 2 + 18 * yW ^ 2 + 12 * yV ^ 2) := by
  unfold anomGrav15 anomSU3Y15 anomSU2Y15 anomCubic15 anomGravEven16 anomCubicEven16 detCharge
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- **Theorem 3.2 (`N34` Gauge-Anomaly Cancellation ⇔ Unimodular `3 yW + 2 yV = 0` & Hypercharge Lock):**
Over ANY strictly ordered commutative ring `R`:
1. On `5̄ ⊕ 10` AND on `Λ^even(5)`, EVERY single one of the six gauge-anomaly conditions
   (`anomGrav15 = 0`, `anomSU3Y15 = 0`, `anomSU2Y15 = 0`, `anomCubic15 = 0`, `anomGravEven16 = 0`,
   `anomCubicEven16 = 0`) is **strictly equivalent** to unimodular determinant neutrality
   `detCharge yW yV = 3 yW + 2 yV = 0`;
2. Together with a neutral lepton in the weak doublet (`2 yV = -1`, i.e. `yV = -1/2`),
   unimodularity uniquely forces `3 yW = 1` (`6 yW = 2`, quark doublet `6 (yW + yV) = -1` on
   `W ⊕ V`, or `6 yQ = 1` on `V ⊕ W*`). -/
theorem n34_anomaly_cancellation_iff_unimodular_det
    [LinearOrder R] [IsStrictOrderedRing R] (yW yV : R) :
    (anomGrav15 yW yV = 0 ↔ detCharge yW yV = 0) ∧
    (anomSU3Y15 yW yV = 0 ↔ detCharge yW yV = 0) ∧
    (anomSU2Y15 yW yV = 0 ↔ detCharge yW yV = 0) ∧
    (anomCubic15 yW yV = 0 ↔ detCharge yW yV = 0) ∧
    (anomGravEven16 yW yV = 0 ↔ detCharge yW yV = 0) ∧
    (anomCubicEven16 yW yV = 0 ↔ detCharge yW yV = 0) ∧
    (detCharge yW yV = 0 → 2 * yV = -1 →
      3 * yW = 1 ∧ 6 * yW = 2 ∧ 6 * (yW + yV) = -1) := by
  obtain ⟨hG15, h3, h2, hC15, hG16, hC16⟩ := n34_anomaly_exact_factorizations yW yV
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hG15]; constructor <;> intro h <;> linarith
  · rw [h3]
  · rw [h2]
  · rw [hC15]
    constructor
    · intro h
      rcases mul_eq_zero.mp h with hd | hq
      · exact hd
      · have hW : yW = 0 := by nlinarith [sq_nonneg yW, sq_nonneg yV]
        have hV : yV = 0 := by nlinarith [sq_nonneg yW, sq_nonneg yV]
        unfold detCharge; rw [hW, hV]; ring
    · intro hd; rw [hd, zero_mul]
  · rw [hG16]; constructor <;> intro h <;> linarith
  · rw [hC16]
    constructor
    · intro h
      rcases mul_eq_zero.mp h with hd | hq
      · exact hd
      · have hd0 : detCharge yW yV = 0 := by
          nlinarith [sq_nonneg (detCharge yW yV), sq_nonneg yW, sq_nonneg yV]
        exact hd0
    · intro hd; rw [hd, zero_mul]
  · intro hd hV
    unfold detCharge at hd
    exact ⟨by linarith, by linarith, by linarith⟩

end Section3_N34_Anomaly

/-! ## Section 4: `N34` Quantum Hodge Star `⋆_q` Chirality Separation & Honest Residual Boundary -/

section Section4_N34_Hodge

variable {R : Type*} [CommRing R]

/-- Quantum exterior shuffle inversion count between two subsets `S, T : Finset (Fin 5)`:
`shuffleInv S T = #{(a, b) ∈ S × T | b < a}`, the exact exponent of `(-qi)` in
`e_S ∧_q e_T = (-qi)^{shuffleInv S T} e_{S ∪ T}` for disjoint `S, T`. -/
def shuffleInv (S T : Finset (Fin 5)) : ℕ :=
  ((S ×ˢ T).filter fun p => p.2 < p.1).card

/-- Quantum Hodge star pairing weight `ω_q(S, T)` on `Λ_q(5)`:
`(-qi)^{shuffleInv S T}` when `S` and `T` are complements (`S ∩ T = ∅` and `S ∪ T = univ`),
and `0` otherwise. -/
def hodgeWeight (qi : R) (S T : Finset (Fin 5)) : R :=
  if S ∩ T = ∅ ∧ S ∪ T = Finset.univ then (-qi) ^ shuffleInv S T else 0

/-- Diagonal additive charge of a subset `S : Finset (Fin 5)` under line charges `y : Fin 5 → R`. -/
def subsetCharge (y : Fin 5 → R) (S : Finset (Fin 5)) : R :=
  ∑ i ∈ S, y i

/-- For every `S : Finset (Fin 5)`, `shuffleInv S Sᶜ + shuffleInv Sᶜ S = S.card * Sᶜ.card`. -/
theorem shuffleInv_add_compl (S : Finset (Fin 5)) :
    shuffleInv S Sᶜ + shuffleInv Sᶜ S = S.card * Sᶜ.card := by
  unfold shuffleInv
  have hswap : ((Sᶜ ×ˢ S).filter fun p => p.2 < p.1).card =
      ((S ×ˢ Sᶜ).filter fun p => p.1 < p.2).card := by
    refine Finset.card_bij (fun p _ => (p.2, p.1)) ?_ ?_ ?_
    · intro p hp
      simp only [Finset.mem_filter, Finset.mem_product] at hp ⊢
      exact ⟨⟨hp.1.2, hp.1.1⟩, hp.2⟩
    · intro p₁ _ p₂ _ h
      exact Prod.ext (congrArg Prod.snd h) (congrArg Prod.fst h)
    · intro q hq
      simp only [Finset.mem_filter, Finset.mem_product] at hq
      exact ⟨(q.2, q.1), by simp [Finset.mem_filter, Finset.mem_product, hq.1.1, hq.1.2, hq.2],
        rfl⟩
  rw [hswap]
  have hdisj : Disjoint ((S ×ˢ Sᶜ).filter fun p => p.2 < p.1)
      ((S ×ˢ Sᶜ).filter fun p => p.1 < p.2) := by
    rw [Finset.disjoint_left]
    intro p hp1 hp2
    simp only [Finset.mem_filter] at hp1 hp2
    exact lt_asymm hp1.2 hp2.2
  have hunion : ((S ×ˢ Sᶜ).filter fun p => p.2 < p.1) ∪
      ((S ×ˢ Sᶜ).filter fun p => p.1 < p.2) = S ×ˢ Sᶜ := by
    ext ⟨a, b⟩
    simp only [Finset.mem_union, Finset.mem_filter, Finset.mem_product]
    constructor
    · rintro (⟨h, _⟩ | ⟨h, _⟩) <;> exact h
    · intro ⟨ha, hb⟩
      have hne : a ≠ b := fun h => by
        subst h; exact (Finset.mem_compl.mp hb) ha
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · exact Or.inr ⟨⟨ha, hb⟩, hlt⟩
      · exact Or.inl ⟨⟨ha, hb⟩, hgt⟩
  rw [← Finset.card_union_of_disjoint hdisj, hunion, Finset.card_product]

/-- `k * (5 - k)` is ALWAYS even for `k ≤ 5` (values `0, 4, 6, 6, 4, 0`), so `(-1)^{k(5-k)} = 1`. -/
theorem even_mul_five_sub (k : ℕ) (hk : k ≤ 5) : Even (k * (5 - k)) := by
  match k with
  | 0 => decide
  | 1 => decide
  | 2 => decide
  | 3 => decide
  | 4 => decide
  | 5 => decide
  | _ + 6 => omega

/-- **Theorem 4.1 (`N34` Quantum Hodge Star `⋆_q` Forces Chirality Separation Under `Λ_q^5(5) ≅ 1`):**
Over ANY commutative ring `R` with `q * qi = 1`:
1. **Uniqueness & invertibility of `⋆_q`:** For every `S : Finset (Fin 5)`, `Sᶜ` is the unique
   complement pairing non-trivially with `S`, and `hodgeWeight qi S Sᶜ` is a unit in `R` with
   explicit inverse `(-q) ^ shuffleInv S Sᶜ`;
2. **Exact parity / chirality reversal:** `S.card + Sᶜ.card = 5`, so `Even S.card ↔ ¬ Even Sᶜ.card`
   (bijection `Λ_q^even(5) ≃ Λ_q^odd(5)`);
3. **Exact `⋆_q²` sign-free scaling:** `hodgeWeight qi S Sᶜ * hodgeWeight qi Sᶜ S = qi ^ (S.card * (5 - S.card))`
   (the `-1` sign cancels identically in every degree `k = 0..5`!);
4. **Charge conjugation ⇔ unimodularity:** for any diagonal charge `y : Fin 5 → R`,
   `subsetCharge y S + subsetCharge y Sᶜ = ∑ i, y i` for every `S`, so `⋆_q` acts as pure charge
   conjugation (`∀ S, subsetCharge y Sᶜ = -subsetCharge y S`) **if and only if** `∑ i, y i = 0`
   (unimodularity `Λ_q^5(W ⊕ V) ≅ 1`!). -/
theorem n34_quantum_hodge_star_forces_chirality_separation (q qi : R) (hq : q * qi = 1) :
    (∀ S : Finset (Fin 5),
      hodgeWeight qi S Sᶜ * (-q) ^ shuffleInv S Sᶜ = 1 ∧
      S.card + Sᶜ.card = 5 ∧
      (Even S.card ↔ ¬ Even Sᶜ.card) ∧
      hodgeWeight qi S Sᶜ * hodgeWeight qi Sᶜ S = qi ^ (S.card * (5 - S.card))) ∧
    (∀ y : Fin 5 → R,
      (∀ S : Finset (Fin 5), subsetCharge y S + subsetCharge y Sᶜ = ∑ i : Fin 5, y i) ∧
      ((∀ S : Finset (Fin 5), subsetCharge y Sᶜ = -subsetCharge y S) ↔
        (∑ i : Fin 5, y i) = 0)) := by
  have hcompl_cond : ∀ S : Finset (Fin 5), S ∩ Sᶜ = ∅ ∧ S ∪ Sᶜ = Finset.univ := fun S =>
    ⟨by ext x; simp, by ext x; simp⟩
  constructor
  · intro S
    have hS := hcompl_cond S
    have hSc : Sᶜ ∩ S = ∅ ∧ Sᶜ ∪ S = Finset.univ :=
      ⟨by ext x; simp [and_comm], by ext x; simp; exact (Decidable.em (x ∈ S)).symm⟩
    have hwS : hodgeWeight qi S Sᶜ = (-qi) ^ shuffleInv S Sᶜ := by
      unfold hodgeWeight; rw [if_pos hS]
    have hwSc : hodgeWeight qi Sᶜ S = (-qi) ^ shuffleInv Sᶜ S := by
      unfold hodgeWeight; rw [if_pos hSc]
    have hcard : S.card + Sᶜ.card = 5 := by
      simp [Finset.card_add_card_compl]
    have hScle : S.card ≤ 5 := by omega
    have hSc_eq : Sᶜ.card = 5 - S.card := by omega
    have hinv_unit : hodgeWeight qi S Sᶜ * (-q) ^ shuffleInv S Sᶜ = 1 := by
      rw [hwS, ← mul_pow]
      have hmul : (-qi) * (-q) = 1 := by rw [neg_mul_neg, mul_comm, hq]
      rw [hmul, one_pow]
    have hsq : hodgeWeight qi S Sᶜ * hodgeWeight qi Sᶜ S = qi ^ (S.card * (5 - S.card)) := by
      rw [hwS, hwSc, ← pow_add, shuffleInv_add_compl, hSc_eq]
      obtain ⟨m, hm⟩ := even_mul_five_sub S.card hScle
      rw [hm, ← two_mul, pow_mul, pow_mul, neg_sq]
    refine ⟨hinv_unit, hcard, ?_, hsq⟩
    constructor
    · rintro ⟨a, ha⟩ ⟨b, hb⟩; omega
    · intro hnot
      rcases Nat.even_or_odd S.card with he | ⟨a, ha⟩
      · exact he
      · exfalso; exact hnot ⟨2 - a, by omega⟩
  · intro y
    have hadd : ∀ S : Finset (Fin 5), subsetCharge y S + subsetCharge y Sᶜ = ∑ i : Fin 5, y i := by
      intro S
      unfold subsetCharge
      exact Finset.sum_add_sum_compl S y
    refine ⟨hadd, ?_⟩
    constructor
    · intro hconj
      have h0 := hadd ∅
      have hc0 := hconj ∅
      simp only [subsetCharge, Finset.sum_empty, neg_zero] at h0 hc0
      rw [hc0, add_zero] at h0
      exact h0.symm
    · intro hzero S
      have hS := hadd S
      rw [hzero] at hS
      exact eq_neg_of_add_eq_zero_right hS

/-- **Theorem 4.2 (`N34` Honest Residual Boundary — Octonion Braiding Defect):**
Over ANY commutative ring `R` with `q * qi = 1`:
1. `q² * (q + qi) * (q - qi) = q⁴ - 1`, and the Cayley–Dickson octonion classical braiding
   defect coefficient `δ * h² = (q + qi) * (q - qi)²` satisfies
   `q³ * (q + qi) * (q - qi)² = (q⁴ - 1) * (q² - 1)`;
2. Over any strictly ordered commutative ring with `1 < q`, BOTH `0 < (q + qi) * (q - qi)²`
   and `1 < q⁴` hold strictly, certifying that the octonion split cannot satisfy the braid
   relation at any `q > 1` and leaving the colour two-strand Hecke chirality clause as the
   irreducible residual datum of `N34`. -/
theorem n34_octonion_braiding_defect_and_residual_boundary
    [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : q * qi = 1) (hq1 : 1 < q) :
    q ^ 2 * (q + qi) * (q - qi) = q ^ 4 - 1 ∧
    q ^ 3 * ((q + qi) * (q - qi) ^ 2) = (q ^ 4 - 1) * (q ^ 2 - 1) ∧
    0 < (q + qi) * (q - qi) ^ 2 ∧
    1 < q ^ 4 := by
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < qi := by
    by_contra h
    push_neg at h
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le h
    linarith
  have hqi1 : qi < 1 := by
    by_contra h
    push_neg at h
    have : 1 < q * qi := by nlinarith
    linarith
  have hq2qi2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  have hq3qi3 : q ^ 3 * qi ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  have hid1 : q ^ 2 * (q + qi) * (q - qi) = q ^ 4 - 1 := by
    calc
      q ^ 2 * (q + qi) * (q - qi) = q ^ 4 - q ^ 2 * qi ^ 2 := by ring
      _ = q ^ 4 - 1 := by rw [hq2qi2]
  have hid2 : q ^ 3 * ((q + qi) * (q - qi) ^ 2) = (q ^ 4 - 1) * (q ^ 2 - 1) := by
    calc
      q ^ 3 * ((q + qi) * (q - qi) ^ 2)
          = q ^ 6 - q ^ 4 * (q * qi) - q ^ 2 * (q ^ 2 * qi ^ 2) + q ^ 3 * qi ^ 3 := by ring
      _ = q ^ 6 - q ^ 4 - q ^ 2 + 1 := by rw [hq, hq2qi2, hq3qi3]; ring
      _ = (q ^ 4 - 1) * (q ^ 2 - 1) := by ring
  have hpos : 0 < (q + qi) * (q - qi) ^ 2 := by
    have hsum : 0 < q + qi := by linarith
    have hdiff : 0 < q - qi := by linarith
    positivity
  have hq4 : 1 < q ^ 4 := one_lt_pow₀ hq1 (by decide)
  exact ⟨hid1, hid2, hpos, hq4⟩

end Section4_N34_Hodge

end QOU.StandardModel.N32N34RibbonDualityAndSUq5UnimodularityAttack
