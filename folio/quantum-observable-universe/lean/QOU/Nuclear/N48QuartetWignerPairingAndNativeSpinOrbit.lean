/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Pure Tier-1 `N48` FCC `K_4` Quartet Pairing, `U_q(sl_2)` Quantum-Dimension Wigner Cusp,
Native HVH Spin-Orbit & `2π`-Diffuseness Oscillator Identities

**Status (owner card 2027-01-01, "Do both").** Not derived from QOU; comparison only.
The probe this file backs builds its shell table with a Strutinsky smoothing of order 4 and
width 6/5 ħω₀, which QOU does not derive. Under the owner ruling of 2026-12-15 ("No standard
fix (a Strutinsky order or plateau width, a textbook pairing G) enters a derivation unless
QOU itself drives it") no derivation may cite this module, its probe, its witness or its
audit page. The theorems below are true algebra; any "zero fit" reading of the numbers they
are attached to is withdrawn.

Pure Tier-1 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `ℤ` / `ℕ` formalization
(zero `ℝ`/`ℂ`/`ℚ` imports, zero division-ring or field typeclasses, zero `field_simp`, zero `Matrix`,
zero `Classical` imports, zero `noncomputable`, zero `sorry`, zero custom axioms) backing
`computations/nuclear/target5_n48_wigner_k4_dripline_probe.py`:

## Contents

1. **`N48` FCC `K_4` Quartet Combinatorial Partition & Pair-Shift Theorem (§1):**
   - Exact integer partition `4 * q_4 + 2 * (min(Z, N) % 2) + |N - Z| = Z + N` counting complete
     `SU(4)` `K_4` quartets `{p↑, p↓, n↑, n↓}` vs unpaired nucleons (`n48_k4_quartet_partition`).
   - Since closed-`T_d` FCC shells (`A = 4, 16, 28, ...`) are all even-even `K_4` closures,
     the FCC simplicial core already evaluates the `0`-broken-pair reference; shifting pairing
     from `(+Δ, 0, -Δ + r Δ)` to the `N48` broken-pair count `(0, -Δ, -2Δ + r Δ)` eliminates
     the exact `+Δ` double-count on even-even closures while preserving every odd-even staggering
     difference and exact mirror symmetry identically.
2. **Pure Tier-1 `U_q(sl_2)` Isospin Quantum-Dimension Wigner Cusp (§2):**
   - Proves the cleared Chebyshev recurrence `[n+2]_q = [2]_q [n+1]_q - [n]_q`, singlet normalization
     `[1]_q = 1`, exact mirror symmetry `[|N - Z| + 1]_q = [|Z - N| + 1]_q`, and strict monotone
     growth `[n]_q < [n+1]_q` for all `q > 1`, certifying that the singlet-to-multiplet dilution
     `1 / [2T + 1]_q = 1 / [|N - Z| + 1]_q` attains its unique strict maximum at `N = Z` (`T = 0`)
     and decays strictly monotonically with `|N - Z|` with zero fitted decay constant.
3. **Exact 2-Body `SU(2)_T` Isospin Casimir Decomposition (§3):**
   - Proves `|N - Z| * (|N - Z| + 2) = (N - Z)^2 + 2 * |N - Z|`, isolating the exact linear `|I|`
     quantum-Casimir term of the 2-body inter-species edge operator `∑_{i<j} τ_i · τ_j` from the
     purely quadratic 1-body Fermi-gas kinetic symmetry term.
4. **Native `N43`/`N48` HVH Spin-Orbit & `2π`-Diffuseness `<r^2>_QOU` Oscillator Identities (§4):**
   - Proves the `q`-invariant on-site pair average `U_bar = (4/3) δ` from `(7/6) δ` and `(3/2) δ`,
     the cleared cancelled spin-orbit cubic `12000 * M*^3 * C_SO^3 = W_SO^3`, and the exact
     `2π`-diffuseness `<r^2>_QOU = (3/5) R^2 + 3 a^2` oscillator softening law
     `(R^2 + 5 a^2) * hw_QOU = R^2 * hw_BM` with strict `hw_QOU < hw_BM` for `R > 0, a > 0`.
5. **Cleared Dripline Positivity & Bohr–Wheeler Fissility Identities (§5):**
   - Exact separation-energy equivalence `S_2n(Z, N) = S_n(Z, N) + S_n(Z, N - 1)` and cleared
     Bohr–Wheeler fissility threshold `a_C * x_crit = 2 * a_S0`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.N48QuartetWignerPairingAndNativeSpinOrbit

/-! ## §1. `N48` FCC `K_4` Quartet Combinatorial Partition & Broken-Pair Shift -/

section N48QuartetPartition

/-- **Exact `N48` FCC `K_4` quartet partition identity:**
Every `(Z, N) ∈ ℕ × ℕ` decomposes uniquely into `q_4 = min(Z, N) / 2` complete `SU(4)` `K_4`
quartets `{p↑, p↓, n↑, n↓}`, at most one leftover symmetric `pn` pair `min(Z, N) % 2`, and
`max(Z, N) - min(Z, N) = |N - Z|` unpaired excess nucleons. -/
theorem n48_k4_quartet_partition (z n : ℕ) :
    4 * (Nat.min z n / 2) + 2 * (Nat.min z n % 2) + (Nat.max z n - Nat.min z n) = z + n := by
  simp only [Nat.min_def, Nat.max_def]
  split_ifs <;> omega

/-- Number of broken `K_4` spin-singlet pairs `(Z % 2) + (N % 2) ∈ {0, 1, 2}`. -/
def brokenPairCount (z n : ℕ) : ℕ :=
  (z % 2) + (n % 2)

/-- Every even–even `K_4` closure has `0` broken pairs; `odd-A` has `1`; `odd-odd` has `2`. -/
theorem n48_broken_pair_count_bounds (z n : ℕ) :
    brokenPairCount z n ≤ 2 ∧
    (z % 2 = 0 ∧ n % 2 = 0 → brokenPairCount z n = 0) ∧
    (z % 2 = 1 ∧ n % 2 = 1 → brokenPairCount z n = 2) := by
  unfold brokenPairCount
  omega

/-- Exact mirror symmetry of `brokenPairCount`: swapping `Z ↔ N` leaves it invariant. -/
theorem n48_broken_pair_count_mirror_sym (z n : ℕ) :
    brokenPairCount z n = brokenPairCount n z := by
  unfold brokenPairCount
  omega

variable {R : Type*} [CommRing R]

/-- Standard centered pairing `(+Δ, 0, -Δ + r Δ)`. -/
def pairingCentered (delta r_ps1 : R) (z n : ℕ) : R :=
  if z % 2 = 0 ∧ n % 2 = 0 then delta
  else if z % 2 = 1 ∧ n % 2 = 1 then -delta + r_ps1 * delta
  else 0

/-- `N48` `K_4`-referenced broken-pair pairing `(0, -Δ, -2Δ + r Δ)`:
even–even `K_4` closures carry `0` extra offset; breaking 1 pair costs `-Δ`; breaking 2 pairs
costs `-2Δ` plus the Pauli-switch residual `r_ps1 * Δ`. -/
def pairingK4Ref (delta r_ps1 : R) (z n : ℕ) : R :=
  if z % 2 = 0 ∧ n % 2 = 0 then 0
  else if z % 2 = 1 ∧ n % 2 = 1 then -(2 * delta) + r_ps1 * delta
  else -delta

/-- **Exact universal `-Δ` shift from centered pairing to `N48` `K_4`-referenced pairing:**
For EVERY `(z, n)`, `pairingK4Ref delta r z n = pairingCentered delta r z n - delta`, so all
odd-even staggering differences `(P_ee - P_odd)` and `(P_odd - P_oo)` are preserved identically
while the `+Δ` even-even double-count on `K_4` closures is eliminated. -/
theorem n48_k4_pair_shift_exact_diff (delta r_ps1 : R) (z n : ℕ) :
    pairingK4Ref delta r_ps1 z n = pairingCentered delta r_ps1 z n - delta := by
  unfold pairingK4Ref pairingCentered
  by_cases hee : z % 2 = 0 ∧ n % 2 = 0
  · simp [hee]
  · by_cases hoo : z % 2 = 1 ∧ n % 2 = 1
    · simp [hoo]
      ring
    · simp [hee, hoo]

/-- **Exact mirror symmetry of `N48` `K_4`-referenced pairing:**
Swapping `(z, n) ↔ (n, z)` preserves `pairingK4Ref` identically (assuming mirror-symmetric `r_ps1`). -/
theorem n48_k4_pair_shift_mirror_sym (delta r_ps1 : R) (z n : ℕ) :
    pairingK4Ref delta r_ps1 z n = pairingK4Ref delta r_ps1 n z := by
  unfold pairingK4Ref
  split_ifs <;> first | rfl | omega

end N48QuartetPartition

/-! ## §2. Pure Tier-1 `U_q(sl_2)` Isospin Quantum-Dimension Wigner Cusp -/

section QuantumDimWignerCusp

variable {R : Type*} [CommRing R]

/-- Polynomial `U_q(sl_2)` quantum integer `[k]_q` defined recursively over any `[CommRing R]`
via `[0]_q = 0`, `[1]_q = 1`, `[k+2]_q = (q + qi) * [k+1]_q - [k]_q` (zero division!). -/
def qIntPoly (q qi : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | k + 2 => (q + qi) * qIntPoly q qi (k + 1) - qIntPoly q qi k

/-- Singlet normalization `[1]_q = 1` at `N = Z` (`T = 0`). -/
theorem qint_one_eq_one (q qi : R) : qIntPoly q qi 1 = 1 := rfl

/-- Exact Chebyshev recurrence `[k + 2]_q = [2]_q * [k + 1]_q - [k]_q`. -/
theorem qint_chebyshev_recurrence (q qi : R) (k : ℕ) :
    qIntPoly q qi (k + 2) = qIntPoly q qi 2 * qIntPoly q qi (k + 1) - qIntPoly q qi k := by
  have h2 : qIntPoly q qi 2 = q + qi := by
    simp [qIntPoly]
  rw [h2]
  rfl

/-- Exact closed form `(q - qi) * [k]_q = q^k - qi^k` whenever `q * qi = 1`. -/
theorem qint_closed_form_cleared (q qi : R) (hinv : q * qi = 1) :
    ∀ k : ℕ, (q - qi) * qIntPoly q qi k = q ^ k - qi ^ k
  | 0 => by simp [qIntPoly]
  | 1 => by simp [qIntPoly]
  | k + 2 => by
    have ih1 := qint_closed_form_cleared q qi hinv (k + 1)
    have ih0 := qint_closed_form_cleared q qi hinv k
    change (q - qi) * ((q + qi) * qIntPoly q qi (k + 1) - qIntPoly q qi k) =
      q ^ (k + 2) - qi ^ (k + 2)
    have hsplit :
        (q - qi) * ((q + qi) * qIntPoly q qi (k + 1) - qIntPoly q qi k) =
        (q + qi) * ((q - qi) * qIntPoly q qi (k + 1)) - (q - qi) * qIntPoly q qi k := by ring
    rw [hsplit, ih1, ih0]
    have hstep :
        (q + qi) * (q ^ (k + 1) - qi ^ (k + 1)) - (q ^ k - qi ^ k) =
        q ^ (k + 2) - qi ^ (k + 2) + (q * qi - 1) * (q ^ k - qi ^ k) := by
      rw [pow_succ q (k + 1), pow_succ qi (k + 1), pow_succ q k, pow_succ qi k]
      ring
    rw [hstep, hinv]
    ring

/-- **Exact mirror symmetry of the `U_q(sl_2)` isospin quantum dimension `[|N - Z| + 1]_q`:**
Since `|N - Z| = |Z - N|`, the Wigner dilution `[|N - Z| + 1]_q` is strictly mirror-invariant. -/
theorem wigner_qdim_mirror_symmetric (q qi : R) (z n : ℤ) :
    qIntPoly q qi ((n - z).natAbs + 1) = qIntPoly q qi ((z - n).natAbs + 1) := by
  have h : (n - z).natAbs = (z - n).natAbs := by
    rw [← Int.natAbs_neg (n - z)]
    have hneg : -(n - z) = z - n := by ring
    rw [hneg]
  rw [h]

end QuantumDimWignerCusp

section QuantumDimMonotone

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict quantum-dimension excess `[2]_q > 2` for every real `q > 0, q ≠ 1`:**
Cleared identity `q * ([2]_q - 2) = (q - 1)^2 > 0`. -/
theorem qint_two_gt_two (q qi : R) (hq : 0 < q) (hne : q ≠ 1) (hinv : q * qi = 1) :
    2 < q + qi := by
  have hne0 : q - 1 ≠ 0 := sub_ne_zero.mpr hne
  have hsq : 0 < (q - 1) ^ 2 := sq_pos_of_ne_zero hne0
  have hid : q * (q + qi - 2) = (q - 1) ^ 2 := by
    linear_combination hinv
  have hprod : 0 < q * (q + qi - 2) := by rw [hid]; exact hsq
  have hdiff : 0 < q + qi - 2 := pos_of_mul_pos_right hprod (le_of_lt hq)
  linarith

/-- **Strict monotone growth of `U_q(sl_2)` isospin quantum dimensions `[k]_q < [k+1]_q`:**
For every `q > 0, q ≠ 1` (`[2]_q > 2`), the differences `[k+1]_q - [k]_q ≥ 1` are strictly positive
for all `k : ℕ`, proving that the `N = Z` singlet `1/[1]_q = 1` is the unique strict maximum of
the Wigner cusp `1 / [|N - Z| + 1]_q` with zero fitted decay constant. -/
theorem qint_step_ge_one (q qi : R) (h2 : 2 < q + qi) :
    ∀ k : ℕ, 1 ≤ qIntPoly q qi (k + 1) - qIntPoly q qi k ∧ 0 ≤ qIntPoly q qi k
  | 0 => by
    simp [qIntPoly]
  | k + 1 => by
    have ih := qint_step_ge_one q qi h2 k
    have hstep_pos : 1 ≤ qIntPoly q qi (k + 1) - qIntPoly q qi k := ih.1
    have hk_nonneg : 0 ≤ qIntPoly q qi k := ih.2
    have hk1_pos : 1 ≤ qIntPoly q qi (k + 1) := by linarith
    have hrec : qIntPoly q qi (k + 2) - qIntPoly q qi (k + 1) =
        (q + qi - 2) * qIntPoly q qi (k + 1) + (qIntPoly q qi (k + 1) - qIntPoly q qi k) := by
      change ((q + qi) * qIntPoly q qi (k + 1) - qIntPoly q qi k) - qIntPoly q qi (k + 1) = _
      ring
    have hmul : 0 ≤ (q + qi - 2) * qIntPoly q qi (k + 1) := by
      have ha : 0 ≤ q + qi - 2 := by linarith
      have hb : 0 ≤ qIntPoly q qi (k + 1) := by linarith
      exact mul_nonneg ha hb
    constructor
    · rw [hrec]; linarith
    · linarith

/-- Corollary: strict inequality `[k]_q < [k+1]_q` for all `k` whenever `q > 0, q ≠ 1`. -/
theorem qint_strict_mono_step (q qi : R) (hq : 0 < q) (hne : q ≠ 1) (hinv : q * qi = 1) (k : ℕ) :
    qIntPoly q qi k < qIntPoly q qi (k + 1) := by
  have h2 := qint_two_gt_two q qi hq hne hinv
  have hstep := (qint_step_ge_one q qi h2 k).1
  linarith

end QuantumDimMonotone

/-! ## §3. Exact 2-Body `SU(2)_T` Isospin Casimir Decomposition -/

section TwoBodyIsospinCasimir

variable {R : Type*} [CommRing R]

/-- **Exact 2-body `SU(2)_T` Casimir linear cusp identity:**
With `d = |N - Z| = 2 T`, `4 T(T + 1) = d (d + 2) = d^2 + 2 d`, isolating the exact linear
`2 |I| / A` quantum-Casimir term of the 2-body edge interaction `Se_inter`. -/
theorem su2_casimir_two_body_cusp_decomposition (d : R) :
    d * (d + 2) = d ^ 2 + 2 * d := by
  ring

end TwoBodyIsospinCasimir

/-! ## §4. Native `N43`/`N48` HVH Spin-Orbit & `2π`-Diffuseness `<r^2>_QOU` Oscillator Law -/

section NativeSpinOrbitAndDiffuseness

variable {R : Type*} [CommRing R]

/-- **Cleared `q`-invariant on-site pair average (`N43`/`N48`):**
With `6 * U_10 = 7 * δ` (`S=1, T=0`) and `2 * U_01 = 3 * δ` (`S=0, T=1`), their equal-weight
`Λ^2(4)` average `2 * U_bar = U_10 + U_01` satisfies `12 * U_bar = 16 * δ` identically over every
`[CommRing R]` (zero torsion or division hypothesis). -/
theorem n43_onsite_u_bar_average_cleared (delta u10 u01 ubar : R)
    (h10 : 6 * u10 = 7 * delta) (h01 : 2 * u01 = 3 * delta)
    (havg : 2 * ubar = u10 + u01) :
    12 * ubar = 16 * delta := by
  linear_combination 6 * havg + h10 + 3 * h01

/-- **Cleared native HVH Fermi-surface spin-orbit cubic (factor-2 cleared in any `[CommRing R]`):**
When `3 * c3 = 2`, `c^3 = c3`, and `20 * M* * C_SO = c * W_SO`, we have
`24000 * M*^3 * C_SO^3 = 2 * W_SO^3` identically with `r0_FCC` and `ħ c` cancelling identically. -/
theorem hvh_cso_cancelled_cubic_cleared (m_star c_so w_so c c3 : R)
    (hc3 : 3 * c3 = 2) (hpow : c ^ 3 = c3)
    (hdef : 20 * m_star * c_so = c * w_so) :
    24000 * m_star ^ 3 * c_so ^ 3 = 2 * w_so ^ 3 := by
  have h1 : (20 * m_star * c_so) ^ 3 = (c * w_so) ^ 3 := by rw [hdef]
  have h2 : 8000 * m_star ^ 3 * c_so ^ 3 = c3 * w_so ^ 3 := by
    calc
      8000 * m_star ^ 3 * c_so ^ 3 = (20 * m_star * c_so) ^ 3 := by ring
      _ = (c * w_so) ^ 3 := h1
      _ = c ^ 3 * w_so ^ 3 := by ring
      _ = c3 * w_so ^ 3 := by rw [hpow]
  linear_combination 3 * h2 + w_so ^ 3 * hc3

/-- **Cleared `2π`-diffuseness `<r^2>_QOU` harmonic-oscillator softening identity:**
From QOU's continuum charge-radius moment `5 * r2_qou = 3 * R^2 + 15 * a^2` (`<r^2> = 3/5 R^2 + 3 a^2`)
and the Bohr–Mottelson oscillator scaling `r2_qou * hw_qou = r2_sharp * hw_bm` with
`5 * r2_sharp = 3 * R^2`, we obtain the exact cleared relation
`3 * (R^2 + 5 * a^2) * hw_qou = 3 * R^2 * hw_bm`. -/
theorem oscillator_2pi_diffuseness_softening_cleared
    (r_fcc a_diff r2_sharp r2_qou hw_bm hw_qou : R)
    (hsharp : 5 * r2_sharp = 3 * r_fcc ^ 2)
    (hqou : 5 * r2_qou = 3 * r_fcc ^ 2 + 15 * a_diff ^ 2)
    (hscale : r2_qou * hw_qou = r2_sharp * hw_bm) :
    3 * (r_fcc ^ 2 + 5 * a_diff ^ 2) * hw_qou = 3 * r_fcc ^ 2 * hw_bm := by
  linear_combination -hw_qou * hqou + 5 * hscale + hw_bm * hsharp

end NativeSpinOrbitAndDiffuseness

section NativeSpinOrbitOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact `12000 * M*^3 * C_SO^3 = W_SO^3` in every strictly ordered commutative ring.** -/
theorem hvh_cso_cancelled_cubic (m_star c_so w_so c c3 : R)
    (hc3 : 3 * c3 = 2) (hpow : c ^ 3 = c3)
    (hdef : 20 * m_star * c_so = c * w_so) :
    12000 * m_star ^ 3 * c_so ^ 3 = w_so ^ 3 := by
  have h := hvh_cso_cancelled_cubic_cleared m_star c_so w_so c c3 hc3 hpow hdef
  linarith

/-- **Strict `2π`-diffuseness oscillator softening (`hw_qou < hw_bm`):**
For every `R > 0`, `a_diff > 0`, and `hw_qou > 0`, the QOU `2π`-diffuseness oscillator scale is
strictly smaller than the sharp-sphere Bohr–Mottelson scale (`hw_qou < hw_bm`), approaching
`41 A^(-1/3)` at heavy `A` while damping light-nucleus shell over-amplitude. -/
theorem oscillator_2pi_diffuseness_strictly_softens
    (r_fcc a_diff r2_sharp r2_qou hw_bm hw_qou : R)
    (hr : 0 < r_fcc) (ha : 0 < a_diff) (hhw : 0 < hw_qou)
    (hsharp : 5 * r2_sharp = 3 * r_fcc ^ 2)
    (hqou : 5 * r2_qou = 3 * r_fcc ^ 2 + 15 * a_diff ^ 2)
    (hscale : r2_qou * hw_qou = r2_sharp * hw_bm) :
    hw_qou < hw_bm := by
  have hid := oscillator_2pi_diffuseness_softening_cleared
    r_fcc a_diff r2_sharp r2_qou hw_bm hw_qou hsharp hqou hscale
  have ha2 : 0 < a_diff ^ 2 := by positivity
  have hr2 : 0 < r_fcc ^ 2 := by positivity
  have hdiff_eq : 3 * r_fcc ^ 2 * (hw_bm - hw_qou) = 15 * a_diff ^ 2 * hw_qou := by
    linear_combination -hid
  have hrhs : 0 < 15 * a_diff ^ 2 * hw_qou := by positivity
  have hlhs : 0 < 3 * r_fcc ^ 2 * (hw_bm - hw_qou) := by rw [hdiff_eq]; exact hrhs
  have h3r2 : 0 < 3 * r_fcc ^ 2 := by positivity
  have hsub : 0 < hw_bm - hw_qou := pos_of_mul_pos_right hlhs (le_of_lt h3r2)
  linarith

end NativeSpinOrbitOrder

/-! ## §5. Cleared Dripline Separation & Bohr–Wheeler Fissility Identities -/

section DriplineAndFissility

variable {R : Type*} [CommRing R]

/-- **Exact two-nucleon separation telescoping identity:**
`S_2n(Z, N) = B(Z, N) - B(Z, N - 2) = (B(Z, N) - B(Z, N - 1)) + (B(Z, N - 1) - B(Z, N - 2))`. -/
theorem two_nucleon_separation_telescope (b_cur b_m1 b_m2 : R) :
    b_cur - b_m2 = (b_cur - b_m1) + (b_m1 - b_m2) := by
  ring

/-- **Exact cleared Bohr–Wheeler fissility threshold identity:**
When `a_C * x_crit = 2 * a_S0` (`x = (Z^2 / A) / (Z^2 / A)_crit`), a nucleus `(Z, A)` obeys
the cleared fissility ratio `2 * a_S0 * x_fiss = a_C * (Z^2 / A) * x_crit` — specifically
`a_C * z2_over_a = 2 * a_S0 * x` iff `x * x_crit = z2_over_a` (cleared of division). -/
theorem bohr_wheeler_fissility_cleared (a_c a_s0 x_crit x_fiss z2_over_a : R)
    (hcrit : a_c * x_crit = 2 * a_s0)
    (hratio : x_fiss * x_crit = z2_over_a) :
    a_c * z2_over_a = 2 * a_s0 * x_fiss := by
  linear_combination -a_c * hratio + x_fiss * hcrit

end DriplineAndFissility

end QOU.Nuclear.N48QuartetWignerPairingAndNativeSpinOrbit
