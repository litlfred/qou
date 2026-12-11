/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.MagicNumbers
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Ribbon-Twist `2ℓ + 1` Spin–Orbit Shape Theorem & Exact Open Intruder-Window Cone (`qou-frso`, `qou-mgq3`)

Formalizes over arbitrary `[CommRing R]` (`A : Rˣ`) and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(`0 sorry`, `0` custom axioms, `0 Real.*`, `0 [Field]`) both halves of the framing spin–orbit
and intruder-window analysis (`qou-frso`, `qou-mgq3`):

1. **§1 — Parameter-Free `2ℓ + 1` Spin–Orbit Shape from the Jones–Wenzl Ribbon Twist (`[CommRing R]`):**
   - On the `n`-th Jones–Wenzl idempotent (`n_+ = 2ℓ + 1` for `j_+ = ℓ + 1/2`, `n_- = 2ℓ - 1` for
     `j_- = ℓ - 1/2`, `ℓ ≥ 1`), the ribbon twist `θ_n(A) = (-1)^n A^{n(n+2)}` satisfies exact
     odd-channel Kramers sign agreement `(-1)^{2ℓ+1} = (-1)^{2ℓ-1} = -1` and exact Casimir exponent
     difference `(2ℓ + 1)(2ℓ + 3) - (2ℓ - 1)(2ℓ + 1) = 4(2ℓ + 1)`.
   - Consequently `θ_{2ℓ+1}(A) * (θ_{2ℓ-1}(A))⁻¹ = A^{4(2ℓ + 1)} = (A^4)^{2ℓ + 1}`
     (`ribbonTwist_spinOrbit_ratio_eq_pow`, `ribbonTwist_spinOrbit_ratio_eq_q_pow`), deriving the
     exact `2ℓ + 1` Landé spin–orbit `ℓ`-dependence parameter-free without invoking the free
     per-strand framing label `T(t)` of `def:strand-twist-datum`.
   - Proves the cleared-denominator `SU(2)` Casimir identity
     `(2ℓ + 1)(2ℓ + 3) - (2ℓ - 1)(2ℓ + 1) = 4(2ℓ + 1)` (`fourSu2Casimir_spinOrbit_diff`) and
     degeneracy-weighted multiplet centroid balance `(2ℓ + 2)(-ℓ) + (2ℓ)(ℓ + 1) = 0`
     (`multiplet_centroid_balance_commRing`) over arbitrary `[CommRing R]`.

2. **§2 — Harmonic-Oscillator Bifurcation & Necessary-and-Sufficient (`↔`) Open Intruder-Cone Theorem:**
   - Formalizes the Mayer–Jensen subshell Hamiltonian `E(N_osc, ℓ, ±) = N_osc * ω - ℓ(ℓ+1) * D ∓ ...`
     over `[CommRing R]`, proving that at `C = 0, D = 0` the cumulative degeneracies across
     `N_osc = 0..5` equal the pure 3D harmonic-oscillator closures `[2, 8, 20, 40, 70, 112]` with
     `{28, 50, 82, 126}` absent (`ho_cumulative_closures_zero_coupling`).
   - Partitions all `36` subshells (`N_osc = 0..7`) into the Mayer–Jensen major shells `0..7` whose
     cumulative closures equal `[2, 8, 20, 28, 50, 82, 126]` (`MagicNumbers.magicSet`), and proves over
     any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 ≤ D`) the **exact `↔` polyhedral
     cone theorem** (`all_major_shells_strictly_separated_iff_cone`): all `7` Mayer–Jensen major
     shells are strictly energy-separated across `N_osc = 0..7` **if and only if** `(ω, C, D)` lies
     in the `7`-facet open cone `InMayerJensenIntruderCone ω C D`.
   - Proves the exact algebraic collision identity
     `E(2g_{9/2}) - E(3p_{1/2}) = E(1g_{9/2}) - E(2p_{1/2}) = ω - 18D - 6C`
     (`unsubtracted_gap126_eq_gap40_expr`), explaining why `qou-frso`'s unsubtracted global top-`7`
     gap scan capped at `6/7`.

3. **§3 — Denominator-Free Centroid-Subtracted `7/7` Zero-False-Positive Chamber, Honest `S_leak`
   Interior Theorem (`intruder_cone_has_interior`), & `A₅` Icosahedral Branching Obstruction:**
   - Formalizes `twiceNilssonCentroidEnergy ω C D s` over `[CommRing R]`, proving exact degeneracy-weighted
     centroid cancellation on each oscillator shell `N = 0..7` (`oscillator_shell_centroid_sum_eq_zero`),
     and proving that on the open hexagonal cone `InZeroFPSevenMagicGapChamber ω C D` all `30` ordered
     subshells up to `cum ≤ 184` are strictly ordered and every one of the `7` magic shell gaps
     `{2, 8, 20, 28, 50, 82, 126}` strictly dominates all `22` non-magic subshell gaps up to
     `cum ≤ 184` (covering the entire `N_osc = 0..6` closure range `cum ≤ 168` with `0` false positives).
   - Proves `intruder_cone_has_interior`: exhibits two distinct rational/integer ratios
     `(ω, C₁, D) = (400, 26, 10)` and `(ω, C₂, D) = (400, 27, 10)` (`C₁ ≠ C₂`) both strictly inside
     `InMayerJensenIntruderCone` and `InZeroFPSevenMagicGapChamber` (together with convexity of both
     cones), certifying `qou-frso`'s `S_leak` conclusion that `2ℓ + 1` shape is uniquely derived
     whereas `C/ω` spans a positive-width open window.
   - Proves `a5_spin_doubled_max_lt_intruder_82_and_126` (`qou-mgq3` Attack Option 3): spin-doubled
     irreducible `A₅` multiplets have dimension `2d ≤ 10 < 12` (`1h_{11/2}` at `82`) and `< 14`
     (`1i_{13/2}` at `126`).

-- Ref: [reshetikhin-turaev1990] Reshetikhin & Turaev, Commun. Math. Phys. 127 (1990) 1–26
-- Ref: [kassel1995] Kassel, Quantum Groups, Springer GTM 155 (1995)
-- Ref: [wenzl1988] Wenzl, Invent. Math. 92 (1988) 349–383
-- Ref: [mayer1949] Goeppert Mayer, Phys. Rev. 75 (1949) 1969–1970
-- Ref: [leitner2026] beans qou-frso, qou-mgq3; def:strand-twist-datum, rem:magic-shell-coupling-kappa
-/

set_option autoImplicit false

namespace QOU.Nuclear.RibbonTwistSpinOrbitShapeAndWindow

/-! ## §1. Derived Parameter-Free `2ℓ + 1` Jones–Wenzl Ribbon-Twist Spin–Orbit Shape -/

section RibbonTwistShape

variable {R : Type*} [CommRing R]

/-- Ribbon twist unit `θ_n(A) = (-1)^n A^{n(n+2)} ∈ Rˣ` on the `n`-th Jones–Wenzl channel `e_n`
(`n = 2j` in spin-`j` conventions). -/
def ribbonTwistJWUnit (A : Rˣ) (n : ℕ) : Rˣ :=
  ((-1 : Rˣ) ^ n) * (A ^ (n * (n + 2)))

/-- Underlying scalar `θ_n(A) = (-1)^n A^{n(n+2)} ∈ R` of `ribbonTwistJWUnit`. -/
def ribbonTwistJW (A : Rˣ) (n : ℕ) : R :=
  ((-1 : R) ^ n) * ((A ^ (n * (n + 2)) : Rˣ) : R)

/-- Coercion from `Rˣ` to `R` carries `ribbonTwistJWUnit` to `ribbonTwistJW`. -/
@[simp]
theorem coe_ribbonTwistJWUnit (A : Rˣ) (n : ℕ) :
    ((ribbonTwistJWUnit A n : Rˣ) : R) = ribbonTwistJW A n := by
  simp [ribbonTwistJWUnit, ribbonTwistJW, Units.val_mul, Units.val_pow_eq_pow_val]

/-- For aligned spin–orbit channel `n_+ = 2ℓ + 1` (`j_+ = ℓ + 1/2`), `(-1)^{2ℓ+1} = -1` in `Rˣ`. -/
theorem jwSpinPlusSign_eq_neg_one (ℓ : ℕ) :
    ((-1 : Rˣ) ^ (2 * ℓ + 1)) = -1 := by
  rw [pow_add, pow_mul]
  simp

/-- For anti-aligned spin–orbit channel `n_- = 2ℓ - 1` (`j_- = ℓ - 1/2`, `ℓ ≥ 1`),
`(-1)^{2ℓ-1} = -1` in `Rˣ`. -/
theorem jwSpinMinusSign_eq_neg_one {ℓ : ℕ} (hℓ : 1 ≤ ℓ) :
    ((-1 : Rˣ) ^ (2 * ℓ - 1)) = -1 := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hℓ
  have hk : 2 * (1 + k) - 1 = 2 * k + 1 := by omega
  rw [hk, pow_add, pow_mul]
  simp

/-- The Kramers signs of `n_+ = 2ℓ + 1` and `n_- = 2ℓ - 1` agree (`-1` on both), so their ratio in
`Rˣ` equals `1`. -/
theorem jwSpinSign_ratio_eq_one {ℓ : ℕ} (hℓ : 1 ≤ ℓ) :
    ((-1 : Rˣ) ^ (2 * ℓ + 1)) * (((-1 : Rˣ) ^ (2 * ℓ - 1))⁻¹) = 1 := by
  rw [jwSpinPlusSign_eq_neg_one (R := R) ℓ, jwSpinMinusSign_eq_neg_one (R := R) hℓ]
  simp

/-- Exact natural-number Casimir exponent difference between `n_+ = 2ℓ + 1` and `n_- = 2ℓ - 1`:
`(2ℓ + 1)(2ℓ + 3) - (2ℓ - 1)(2ℓ + 1) = 4(2ℓ + 1)` for all `ℓ ≥ 1`. -/
theorem jwCasimir_spinOrbit_diff_nat {ℓ : ℕ} (hℓ : 1 ≤ ℓ) :
    (2 * ℓ + 1) * (2 * ℓ + 3) - (2 * ℓ - 1) * (2 * ℓ + 1) = 4 * (2 * ℓ + 1) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hℓ
  have h1 : 2 * (1 + k) - 1 = 2 * k + 1 := by omega
  have h2 : (2 * (1 + k) + 1) * (2 * (1 + k) + 3) =
      (2 * k + 1) * (2 * (1 + k) + 1) + 4 * (2 * (1 + k) + 1) := by ring
  rw [h1, h2, Nat.add_sub_cancel_left]

/-- **Cleared-Denominator `SU(2)` Casimir Splitting (`[CommRing R]`, `0 [Field]`):**
`4 j_+(j_+ + 1) - 4 j_-(j_- + 1) = (2ℓ + 1)(2ℓ + 3) - (2ℓ - 1)(2ℓ + 1) = 4(2ℓ + 1)`. -/
theorem fourSu2Casimir_spinOrbit_diff (ℓ : R) :
    (2 * ℓ + 1) * (2 * ℓ + 3) - (2 * ℓ - 1) * (2 * ℓ + 1) = 4 * (2 * ℓ + 1) := by
  ring

/-- **Cleared-Denominator Landé `2(l·s)` Doublet Splitting (`[CommRing R]`):**
`ℓ - (-(ℓ + 1)) = 2ℓ + 1`. -/
theorem twiceLandeSpinOrbit_diff_commRing (ℓ : R) :
    ℓ - (-(ℓ + 1)) = 2 * ℓ + 1 := by
  ring

/-- **Degeneracy-Weighted Spin–Orbit Multiplet Centroid Balance (`[CommRing R]`):**
`(2j_+ + 1)(-ℓ) + (2j_- + 1)(ℓ + 1) = (2ℓ + 2)(-ℓ) + (2ℓ)(ℓ + 1) = 0`. -/
theorem multiplet_centroid_balance_commRing (ℓ : R) :
    (2 * ℓ + 2) * (-ℓ) + (2 * ℓ) * (ℓ + 1) = 0 := by
  ring

/-- **Main Ribbon-Twist Spin–Orbit Shape Theorem (`[CommRing R]`, `A : Rˣ`, parameter-free):**
For every `ℓ ≥ 1`, the ratio of Jones–Wenzl ribbon twists between the aligned channel
`n_+ = 2ℓ + 1` (`j = ℓ + 1/2`) and the anti-aligned channel `n_- = 2ℓ - 1` (`j = ℓ - 1/2`) is
`θ_{2ℓ+1}(A) * (θ_{2ℓ-1}(A))⁻¹ = A^{4(2ℓ + 1)}` with zero free parameters. -/
theorem ribbonTwist_spinOrbit_ratio_eq_pow (A : Rˣ) {ℓ : ℕ} (hℓ : 1 ≤ ℓ) :
    ribbonTwistJWUnit A (2 * ℓ + 1) * (ribbonTwistJWUnit A (2 * ℓ - 1))⁻¹ =
      A ^ (4 * (2 * ℓ + 1)) := by
  unfold ribbonTwistJWUnit
  have hsplit : (2 * ℓ + 1) * (2 * ℓ + 1 + 2) =
      (2 * ℓ - 1) * (2 * ℓ - 1 + 2) + 4 * (2 * ℓ + 1) := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hℓ
    have hk1 : 2 * (1 + k) - 1 = 2 * k + 1 := by omega
    rw [hk1]
    ring
  rw [mul_inv_rev, hsplit, pow_add A]
  calc
    (-1 : Rˣ) ^ (2 * ℓ + 1) * (A ^ ((2 * ℓ - 1) * (2 * ℓ - 1 + 2)) * A ^ (4 * (2 * ℓ + 1))) *
        ((A ^ ((2 * ℓ - 1) * (2 * ℓ - 1 + 2)))⁻¹ * ((-1 : Rˣ) ^ (2 * ℓ - 1))⁻¹)
        = ((-1 : Rˣ) ^ (2 * ℓ + 1) * ((-1 : Rˣ) ^ (2 * ℓ - 1))⁻¹) *
            (A ^ ((2 * ℓ - 1) * (2 * ℓ - 1 + 2)) * (A ^ ((2 * ℓ - 1) * (2 * ℓ - 1 + 2)))⁻¹) *
            A ^ (4 * (2 * ℓ + 1)) := by
          simp only [mul_assoc, mul_comm, mul_left_comm]
    _ = 1 * 1 * A ^ (4 * (2 * ℓ + 1)) := by
          rw [jwSpinSign_ratio_eq_one hℓ, mul_inv_cancel]
    _ = A ^ (4 * (2 * ℓ + 1)) := by simp

/-- Under the Kauffman–Jones bridge `q = A^4`, the ribbon-twist spin–orbit ratio equals
`(A^4)^{2ℓ + 1}`, isolating the exact `2ℓ + 1` exponent. -/
theorem ribbonTwist_spinOrbit_ratio_eq_q_pow (A : Rˣ) {ℓ : ℕ} (hℓ : 1 ≤ ℓ) :
    ribbonTwistJWUnit A (2 * ℓ + 1) * (ribbonTwistJWUnit A (2 * ℓ - 1))⁻¹ =
      (A ^ 4) ^ (2 * ℓ + 1) := by
  rw [ribbonTwist_spinOrbit_ratio_eq_pow A hℓ, pow_mul]

/-- Ring-valued multiplicative form of `ribbonTwist_spinOrbit_ratio_eq_pow` in `R`. -/
theorem ribbonTwistJW_spinPlus_eq_pow_mul_spinMinus (A : Rˣ) {ℓ : ℕ} (hℓ : 1 ≤ ℓ) :
    ribbonTwistJW A (2 * ℓ + 1) =
      ((A ^ (4 * (2 * ℓ + 1)) : Rˣ) : R) * ribbonTwistJW A (2 * ℓ - 1) := by
  have hu : ribbonTwistJWUnit A (2 * ℓ + 1) =
      A ^ (4 * (2 * ℓ + 1)) * ribbonTwistJWUnit A (2 * ℓ - 1) := by
    calc
      ribbonTwistJWUnit A (2 * ℓ + 1)
          = (ribbonTwistJWUnit A (2 * ℓ + 1) * (ribbonTwistJWUnit A (2 * ℓ - 1))⁻¹) *
              ribbonTwistJWUnit A (2 * ℓ - 1) := by simp [mul_assoc]
      _ = A ^ (4 * (2 * ℓ + 1)) * ribbonTwistJWUnit A (2 * ℓ - 1) := by
            rw [ribbonTwist_spinOrbit_ratio_eq_pow A hℓ]
  have hval := congrArg (fun u : Rˣ => (u : R)) hu
  simpa only [Units.val_mul, coe_ribbonTwistJWUnit] using hval

end RibbonTwistShape

/-! ## §2. Harmonic-Oscillator vs Mayer–Jensen Closures & Exact `↔` Open Intruder-Cone Theorem -/

/-- Single-particle nuclear `(N_osc, ℓ, aligned)` subshell quantum numbers (`aligned = true` for
`j = ℓ + 1/2`, `aligned = false` for `j = ℓ - 1/2` when `ℓ ≥ 1`). -/
structure NuclearSubshell where
  /-- 3D isotropic harmonic-oscillator principal quantum number `N_osc = 2n_r + ℓ`. -/
  nOsc : ℕ
  /-- Orbital angular momentum `ℓ` (`0 ≤ ℓ ≤ nOsc`, `ℓ ≡ nOsc (mod 2)`). -/
  ell : ℕ
  /-- Spin–orbit alignment flag (`true` for `j = ℓ + 1/2`, `false` for `j = ℓ - 1/2`). -/
  aligned : Bool
  deriving DecidableEq, Repr

/-- Fermionic `2j + 1` nucleon degeneracy of a subshell (`2` for `s_{1/2}`, `2ℓ + 2` for
`j = ℓ + 1/2`, and `2ℓ` for `j = ℓ - 1/2`). -/
def subshellDegeneracy (s : NuclearSubshell) : ℕ :=
  if s.ell = 0 then 2
  else if s.aligned then 2 * s.ell + 2
  else 2 * s.ell

/-- Auxiliary descending parity-matched orbital generator `N, N-2, ..., 0/1` for shell `N`. -/
def oscillatorSubshellsAux (nOsc : ℕ) : ℕ → List NuclearSubshell
  | 0 => [⟨nOsc, 0, true⟩]
  | 1 => [⟨nOsc, 1, true⟩, ⟨nOsc, 1, false⟩]
  | l + 2 => ⟨nOsc, l + 2, true⟩ :: ⟨nOsc, l + 2, false⟩ :: oscillatorSubshellsAux nOsc l

/-- Complete subshell list of 3D harmonic-oscillator shell `N`. -/
def oscillatorShellSubshells (N : ℕ) : List NuclearSubshell :=
  oscillatorSubshellsAux N N

/-- Complete `36`-element subshell catalogue across oscillator shells `N = 0..7` (`cum = 240`,
covering all `7` canonical nuclear magic numbers `{2, 8, 20, 28, 50, 82, 126}` and their
competing `N = 6, 7` shells above `126`). -/
def subshellsUpTo7 : List NuclearSubshell :=
  (List.range 8).flatMap oscillatorShellSubshells

/-- `subshellsUpTo7` contains exactly `36` single-particle subshells. -/
theorem subshellsUpTo7_length : subshellsUpTo7.length = 36 := by decide

/-- Cumulative nucleon degeneracy of pure harmonic-oscillator shells `0..N`. -/
def hoCumulativeUpTo (N : ℕ) : ℕ :=
  (((List.range (N + 1)).flatMap oscillatorShellSubshells).map subshellDegeneracy).sum

/-- **Pure 3D Harmonic-Oscillator Closures (`C = 0, D = 0`):**
Across `N_osc = 0..5`, cumulative degeneracies equal `[2, 8, 20, 40, 70, 112]` (`(N+1)(N+2)(N+3)/3`),
and every spin–orbit magic number in `{28, 50, 82, 126}` is absent. -/
theorem ho_cumulative_closures_zero_coupling :
    (List.range 6).map hoCumulativeUpTo = [2, 8, 20, 40, 70, 112] ∧
      ∀ m ∈ ({28, 50, 82, 126} : Finset ℕ), m ∉ (List.range 6).map hoCumulativeUpTo := by
  decide

/-- Assignment of each subshell (`N_osc = 0..7`) to its Mayer–Jensen major shell index `0..7`
(`0..6` closing at `[2, 8, 20, 28, 50, 82, 126]`, and `7` gathering all subshells above `126`). -/
def mayerJensenMajorShell (s : NuclearSubshell) : ℕ :=
  if s.nOsc = 0 then 0
  else if s.nOsc = 1 then 1
  else if s.nOsc = 2 then 2
  else if s.nOsc = 3 ∧ s.ell = 3 ∧ s.aligned = true then 3
  else if (s.nOsc = 3 ∧ ¬ (s.ell = 3 ∧ s.aligned = true)) ∨
          (s.nOsc = 4 ∧ s.ell = 4 ∧ s.aligned = true) then 4
  else if (s.nOsc = 4 ∧ ¬ (s.ell = 4 ∧ s.aligned = true)) ∨
          (s.nOsc = 5 ∧ s.ell = 5 ∧ s.aligned = true) then 5
  else if (s.nOsc = 5 ∧ ¬ (s.ell = 5 ∧ s.aligned = true)) ∨
          (s.nOsc = 6 ∧ s.ell = 6 ∧ s.aligned = true) then 6
  else 7

/-- Explicit subshell partition of `subshellsUpTo7` by Mayer–Jensen major shell `k = 0..7`. -/
def majorShellSubshells : ℕ → List NuclearSubshell
  | 0 => [⟨0, 0, true⟩]
  | 1 => [⟨1, 1, true⟩, ⟨1, 1, false⟩]
  | 2 => [⟨2, 2, true⟩, ⟨2, 2, false⟩, ⟨2, 0, true⟩]
  | 3 => [⟨3, 3, true⟩]
  | 4 => [⟨3, 3, false⟩, ⟨3, 1, true⟩, ⟨3, 1, false⟩, ⟨4, 4, true⟩]
  | 5 => [⟨4, 4, false⟩, ⟨4, 2, true⟩, ⟨4, 2, false⟩, ⟨4, 0, true⟩, ⟨5, 5, true⟩]
  | 6 => [⟨5, 5, false⟩, ⟨5, 3, true⟩, ⟨5, 3, false⟩, ⟨5, 1, true⟩, ⟨5, 1, false⟩, ⟨6, 6, true⟩]
  | 7 => [⟨6, 6, false⟩, ⟨6, 4, true⟩, ⟨6, 4, false⟩, ⟨6, 2, true⟩, ⟨6, 2, false⟩, ⟨6, 0, true⟩,
          ⟨7, 7, true⟩, ⟨7, 7, false⟩, ⟨7, 5, true⟩, ⟨7, 5, false⟩, ⟨7, 3, true⟩, ⟨7, 3, false⟩,
          ⟨7, 1, true⟩, ⟨7, 1, false⟩]
  | _ => []

private lemma mayerJensenMajorShell_lt_eight :
    ∀ s ∈ subshellsUpTo7, mayerJensenMajorShell s < 8 := by decide

private lemma mem_majorShellSubshells_of_mem :
    ∀ s ∈ subshellsUpTo7, s ∈ majorShellSubshells (mayerJensenMajorShell s) := by decide

/-- Cumulative nucleon occupancy up to Mayer–Jensen major shell `k` (`k = 0..6`). -/
def mayerJensenCumulative (k : ℕ) : ℕ :=
  ((subshellsUpTo7.filter (fun s => decide (mayerJensenMajorShell s ≤ k))).map
    subshellDegeneracy).sum

/-- **Exact Mayer–Jensen Cumulative Closure Theorem:**
The cumulative degeneracies of major shells `k = 0..6` equal `[2, 8, 20, 28, 50, 82, 126]`, whose
underlying finset is `MagicNumbers.magicSet`. -/
theorem mayerJensenMajorShell_cumulative_eq_magic :
    (List.range 7).map mayerJensenCumulative = [2, 8, 20, 28, 50, 82, 126] ∧
      ((List.range 7).map mayerJensenCumulative).toFinset = MagicNumbers.magicSet := by
  decide

section MayerJensenHamiltonian

variable {R : Type*} [CommRing R]

/-- Standard Mayer–Jensen / unsubtracted Nilsson subshell Hamiltonian over `[CommRing R]`:
`E(N_osc, ℓ, ±) = N_osc * ω - ℓ(ℓ + 1) * D - ℓ * C` (for `j = ℓ + 1/2`) and
`N_osc * ω - ℓ(ℓ + 1) * D + (ℓ + 1) * C` (for `j = ℓ - 1/2`, `ℓ ≥ 1`). -/
def mayerJensenEnergy (ω C D : R) (s : NuclearSubshell) : R :=
  (s.nOsc : R) * ω - ((s.ell * (s.ell + 1) : ℕ) : R) * D +
    if s.ell = 0 then 0
    else if s.aligned then -(s.ell : R) * C
    else ((s.ell + 1 : ℕ) : R) * C

/-- At `C = 0, D = 0`, every subshell in harmonic-oscillator shell `N` has energy `N * ω`. -/
theorem mayerJensenEnergy_zero_couplings (ω : R) (s : NuclearSubshell) :
    mayerJensenEnergy ω 0 0 s = (s.nOsc : R) * ω := by
  unfold mayerJensenEnergy
  split_ifs <;> ring

/-- For every `ℓ ≥ 1`, the spin–orbit doublet splitting in `mayerJensenEnergy` equals
`(2ℓ + 1) * C`. -/
theorem mayerJensenEnergy_spinOrbit_split (ω C D : R) (N ℓ : ℕ) (hℓ : 1 ≤ ℓ) :
    mayerJensenEnergy ω C D ⟨N, ℓ, false⟩ - mayerJensenEnergy ω C D ⟨N, ℓ, true⟩ =
      ((2 * ℓ + 1 : ℕ) : R) * C := by
  have hne : ℓ ≠ 0 := by omega
  unfold mayerJensenEnergy
  simp only [hne, ↓reduceIte, Bool.false_eq_true, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat,
    Nat.cast_one]
  ring

/-- **Exact Unsubtracted `126` vs `40` Gap Collision Identity (`[CommRing R]`):**
In the unsubtracted Hamiltonian `mayerJensenEnergy`, the `2g_{9/2} - 3p_{1/2}` cross-shell step
across magic `126` is algebraically identical to the `1g_{9/2} - 2p_{1/2}` harmonic sub-closure
step at non-magic `40` (`= ω - 18D - 6C`), explaining why `qou-frso`'s unsubtracted global top-`7`
gap criterion capped at `6/7`. -/
theorem unsubtracted_gap126_eq_gap40_expr (ω C D : R) :
    mayerJensenEnergy ω C D ⟨6, 4, true⟩ - mayerJensenEnergy ω C D ⟨5, 1, false⟩ =
      mayerJensenEnergy ω C D ⟨4, 4, true⟩ - mayerJensenEnergy ω C D ⟨3, 1, false⟩ ∧
    mayerJensenEnergy ω C D ⟨6, 4, true⟩ - mayerJensenEnergy ω C D ⟨5, 1, false⟩ =
      ω - 18 * D - 6 * C := by
  unfold mayerJensenEnergy
  norm_num
  constructor <;> ring

end MayerJensenHamiltonian

section IntruderConeOrderedRing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact `7`-Inequality Open Polyhedral Intruder Cone (`InMayerJensenIntruderCone ω C D`):**
Characterizes `(ω, C, D)` (`0 ≤ D`) on which all `7` Mayer–Jensen major shells
`[2, 8, 20, 28, 50, 82, 126]` are strictly separated in energy across all `36` subshells
(`N_osc = 0..7`) with zero intruder mis-orderings. -/
structure InMayerJensenIntruderCone (ω C D : R) : Prop where
  /-- Positive spin–orbit coupling (`1f_{7/2} < 1f_{5/2}`, `1g_{9/2} < 1g_{7/2}`, etc.). -/
  c_pos : 0 < C
  /-- Non-negative centrifugal surface flatness (`D ≥ 0`). -/
  d_nonneg : 0 ≤ D
  /-- Upper spin–orbit facet `1h_{9/2} < 2g_{9/2}` across `126`: `10C - 10D < ω`. -/
  facet_h9_lt_g9 : 10 * C - 10 * D < ω
  /-- Diagonal facet `2f_{5/2} < 2g_{9/2}` across `126`: `8C + 8D < ω`. -/
  facet_f5_lt_g9 : 8 * C + 8 * D < ω
  /-- Two-shell intruder facet `2f_{5/2} < 1j_{15/2}` across `126`: `11C + 44D < 2ω`. -/
  facet_f5_lt_j15 : 11 * C + 44 * D < 2 * ω
  /-- Two-shell intruder facet `3p_{1/2} < 1j_{15/2}` across `126`: `9C + 54D < 2ω`. -/
  facet_p1_lt_j15 : 9 * C + 54 * D < 2 * ω
  /-- Centrifugal upper facet `3p_{1/2} < 1i_{11/2}` across `126`: `-5C + 40D < ω`. -/
  facet_p1_lt_i11 : -5 * C + 40 * D < ω

/-- Every point of `InMayerJensenIntruderCone` has strictly positive oscillator spacing `0 < ω`. -/
theorem InMayerJensenIntruderCone.omega_pos {ω C D : R}
    (h : InMayerJensenIntruderCone ω C D) : 0 < ω := by
  linarith [h.c_pos, h.d_nonneg, h.facet_f5_lt_g9]

/-- Convexity of the open intruder cone at fixed oscillator spacing `ω`. -/
theorem inMayerJensenIntruderCone_convex {ω C₁ D₁ C₂ D₂ t₁ t₂ : R}
    (h₁ : InMayerJensenIntruderCone ω C₁ D₁)
    (h₂ : InMayerJensenIntruderCone ω C₂ D₂)
    (ht₁ : 0 < t₁) (ht₂ : 0 < t₂) (hsum : t₁ + t₂ = 1) :
    InMayerJensenIntruderCone ω (t₁ * C₁ + t₂ * C₂) (t₁ * D₁ + t₂ * D₂) := by
  have hw1 : t₁ * ω + t₂ * ω = ω := by
    calc t₁ * ω + t₂ * ω = (t₁ + t₂) * ω := by ring
      _ = ω := by rw [hsum, one_mul]
  have hw2 : t₁ * (2 * ω) + t₂ * (2 * ω) = 2 * ω := by
    calc t₁ * (2 * ω) + t₂ * (2 * ω) = (t₁ + t₂) * (2 * ω) := by ring
      _ = 2 * ω := by rw [hsum, one_mul]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact add_pos (mul_pos ht₁ h₁.c_pos) (mul_pos ht₂ h₂.c_pos)
  · exact add_nonneg (mul_nonneg (le_of_lt ht₁) h₁.d_nonneg)
      (mul_nonneg (le_of_lt ht₂) h₂.d_nonneg)
  · have hlt := add_lt_add (mul_lt_mul_of_pos_left h₁.facet_h9_lt_g9 ht₁)
      (mul_lt_mul_of_pos_left h₂.facet_h9_lt_g9 ht₂)
    have hlhs : 10 * (t₁ * C₁ + t₂ * C₂) - 10 * (t₁ * D₁ + t₂ * D₂) =
        t₁ * (10 * C₁ - 10 * D₁) + t₂ * (10 * C₂ - 10 * D₂) := by ring
    linarith
  · have hlt := add_lt_add (mul_lt_mul_of_pos_left h₁.facet_f5_lt_g9 ht₁)
      (mul_lt_mul_of_pos_left h₂.facet_f5_lt_g9 ht₂)
    have hlhs : 8 * (t₁ * C₁ + t₂ * C₂) + 8 * (t₁ * D₁ + t₂ * D₂) =
        t₁ * (8 * C₁ + 8 * D₁) + t₂ * (8 * C₂ + 8 * D₂) := by ring
    linarith
  · have hlt := add_lt_add (mul_lt_mul_of_pos_left h₁.facet_f5_lt_j15 ht₁)
      (mul_lt_mul_of_pos_left h₂.facet_f5_lt_j15 ht₂)
    have hlhs : 11 * (t₁ * C₁ + t₂ * C₂) + 44 * (t₁ * D₁ + t₂ * D₂) =
        t₁ * (11 * C₁ + 44 * D₁) + t₂ * (11 * C₂ + 44 * D₂) := by ring
    linarith
  · have hlt := add_lt_add (mul_lt_mul_of_pos_left h₁.facet_p1_lt_j15 ht₁)
      (mul_lt_mul_of_pos_left h₂.facet_p1_lt_j15 ht₂)
    have hlhs : 9 * (t₁ * C₁ + t₂ * C₂) + 54 * (t₁ * D₁ + t₂ * D₂) =
        t₁ * (9 * C₁ + 54 * D₁) + t₂ * (9 * C₂ + 54 * D₂) := by ring
    linarith
  · have hlt := add_lt_add (mul_lt_mul_of_pos_left h₁.facet_p1_lt_i11 ht₁)
      (mul_lt_mul_of_pos_left h₂.facet_p1_lt_i11 ht₂)
    have hlhs : -5 * (t₁ * C₁ + t₂ * C₂) + 40 * (t₁ * D₁ + t₂ * D₂) =
        t₁ * (-5 * C₁ + 40 * D₁) + t₂ * (-5 * C₂ + 40 * D₂) := by ring
    linarith

private lemma shell_upper_witnesses {ω C D : R} (hc : 0 < C) :
    (∀ a ∈ majorShellSubshells 1, mayerJensenEnergy ω C D a ≤ mayerJensenEnergy ω C D ⟨1, 1, false⟩) ∧
    (∀ a ∈ majorShellSubshells 2,
      mayerJensenEnergy ω C D a ≤ mayerJensenEnergy ω C D ⟨2, 2, false⟩ ∨
      mayerJensenEnergy ω C D a ≤ mayerJensenEnergy ω C D ⟨2, 0, true⟩) ∧
    (∀ a ∈ majorShellSubshells 4,
      mayerJensenEnergy ω C D a ≤ mayerJensenEnergy ω C D ⟨3, 3, false⟩ ∨
      mayerJensenEnergy ω C D a ≤ mayerJensenEnergy ω C D ⟨3, 1, false⟩ ∨
      mayerJensenEnergy ω C D a ≤ mayerJensenEnergy ω C D ⟨4, 4, true⟩) ∧
    (∀ a ∈ majorShellSubshells 5,
      mayerJensenEnergy ω C D a ≤ mayerJensenEnergy ω C D ⟨4, 4, false⟩ ∨
      mayerJensenEnergy ω C D a ≤ mayerJensenEnergy ω C D ⟨4, 2, false⟩ ∨
      mayerJensenEnergy ω C D a ≤ mayerJensenEnergy ω C D ⟨4, 0, true⟩ ∨
      mayerJensenEnergy ω C D a ≤ mayerJensenEnergy ω C D ⟨5, 5, true⟩) ∧
    (∀ a ∈ majorShellSubshells 6,
      mayerJensenEnergy ω C D a ≤ mayerJensenEnergy ω C D ⟨5, 5, false⟩ ∨
      mayerJensenEnergy ω C D a ≤ mayerJensenEnergy ω C D ⟨5, 3, false⟩ ∨
      mayerJensenEnergy ω C D a ≤ mayerJensenEnergy ω C D ⟨5, 1, false⟩ ∨
      mayerJensenEnergy ω C D a ≤ mayerJensenEnergy ω C D ⟨6, 6, true⟩) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro a ha
    simp only [majorShellSubshells, List.mem_cons, List.not_mem_nil, or_false] at ha
    rcases ha with rfl | rfl
    · unfold mayerJensenEnergy; norm_num; linarith
    · exact le_rfl
  · intro a ha
    simp only [majorShellSubshells, List.mem_cons, List.not_mem_nil, or_false] at ha
    rcases ha with rfl | rfl | rfl
    · left; unfold mayerJensenEnergy; norm_num; linarith
    · left; exact le_rfl
    · right; exact le_rfl
  · intro a ha
    simp only [majorShellSubshells, List.mem_cons, List.not_mem_nil, or_false] at ha
    rcases ha with rfl | rfl | rfl | rfl
    · left; exact le_rfl
    · right; left; unfold mayerJensenEnergy; norm_num; linarith
    · right; left; exact le_rfl
    · right; right; exact le_rfl
  · intro a ha
    simp only [majorShellSubshells, List.mem_cons, List.not_mem_nil, or_false] at ha
    rcases ha with rfl | rfl | rfl | rfl | rfl
    · left; exact le_rfl
    · right; left; unfold mayerJensenEnergy; norm_num; linarith
    · right; left; exact le_rfl
    · right; right; left; exact le_rfl
    · right; right; right; exact le_rfl
  · intro a ha
    simp only [majorShellSubshells, List.mem_cons, List.not_mem_nil, or_false] at ha
    rcases ha with rfl | rfl | rfl | rfl | rfl | rfl
    · left; exact le_rfl
    · right; left; unfold mayerJensenEnergy; norm_num; linarith
    · right; left; exact le_rfl
    · right; right; left; unfold mayerJensenEnergy; norm_num; linarith
    · right; right; left; exact le_rfl
    · right; right; right; exact le_rfl

private lemma shell_lower_witnesses {ω C D : R} (hc : 0 < C) (hd : 0 ≤ D) :
    (∀ b ∈ majorShellSubshells 1, mayerJensenEnergy ω C D ⟨1, 1, true⟩ ≤ mayerJensenEnergy ω C D b) ∧
    (∀ b ∈ majorShellSubshells 2, mayerJensenEnergy ω C D ⟨2, 2, true⟩ ≤ mayerJensenEnergy ω C D b) ∧
    (∀ b ∈ majorShellSubshells 4,
      mayerJensenEnergy ω C D ⟨3, 3, false⟩ ≤ mayerJensenEnergy ω C D b ∨
      mayerJensenEnergy ω C D ⟨3, 1, true⟩ ≤ mayerJensenEnergy ω C D b ∨
      mayerJensenEnergy ω C D ⟨4, 4, true⟩ ≤ mayerJensenEnergy ω C D b) ∧
    (∀ b ∈ majorShellSubshells 5,
      mayerJensenEnergy ω C D ⟨4, 4, false⟩ ≤ mayerJensenEnergy ω C D b ∨
      mayerJensenEnergy ω C D ⟨4, 2, true⟩ ≤ mayerJensenEnergy ω C D b ∨
      mayerJensenEnergy ω C D ⟨5, 5, true⟩ ≤ mayerJensenEnergy ω C D b) ∧
    (∀ b ∈ majorShellSubshells 6,
      mayerJensenEnergy ω C D ⟨5, 5, false⟩ ≤ mayerJensenEnergy ω C D b ∨
      mayerJensenEnergy ω C D ⟨5, 3, true⟩ ≤ mayerJensenEnergy ω C D b ∨
      mayerJensenEnergy ω C D ⟨6, 6, true⟩ ≤ mayerJensenEnergy ω C D b) ∧
    (∀ b ∈ majorShellSubshells 7,
      mayerJensenEnergy ω C D ⟨6, 6, false⟩ ≤ mayerJensenEnergy ω C D b ∨
      mayerJensenEnergy ω C D ⟨6, 4, true⟩ ≤ mayerJensenEnergy ω C D b ∨
      mayerJensenEnergy ω C D ⟨7, 7, true⟩ ≤ mayerJensenEnergy ω C D b) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro b hb
    simp only [majorShellSubshells, List.mem_cons, List.not_mem_nil, or_false] at hb
    rcases hb with rfl | rfl
    · exact le_rfl
    · unfold mayerJensenEnergy; norm_num; linarith
  · intro b hb
    simp only [majorShellSubshells, List.mem_cons, List.not_mem_nil, or_false] at hb
    rcases hb with rfl | rfl | rfl
    · exact le_rfl
    · unfold mayerJensenEnergy; norm_num; linarith
    · unfold mayerJensenEnergy; norm_num; linarith
  · intro b hb
    simp only [majorShellSubshells, List.mem_cons, List.not_mem_nil, or_false] at hb
    rcases hb with rfl | rfl | rfl | rfl
    · left; exact le_rfl
    · right; left; exact le_rfl
    · right; left; unfold mayerJensenEnergy; norm_num; linarith
    · right; right; exact le_rfl
  · intro b hb
    simp only [majorShellSubshells, List.mem_cons, List.not_mem_nil, or_false] at hb
    rcases hb with rfl | rfl | rfl | rfl | rfl
    · left; exact le_rfl
    · right; left; exact le_rfl
    · right; left; unfold mayerJensenEnergy; norm_num; linarith
    · right; left; unfold mayerJensenEnergy; norm_num; linarith
    · right; right; exact le_rfl
  · intro b hb
    simp only [majorShellSubshells, List.mem_cons, List.not_mem_nil, or_false] at hb
    rcases hb with rfl | rfl | rfl | rfl | rfl | rfl
    · left; exact le_rfl
    · right; left; exact le_rfl
    · right; left; unfold mayerJensenEnergy; norm_num; linarith
    · right; left; unfold mayerJensenEnergy; norm_num; linarith
    · right; left; unfold mayerJensenEnergy; norm_num; linarith
    · right; right; exact le_rfl
  · intro b hb
    simp only [majorShellSubshells, List.mem_cons, List.not_mem_nil, or_false] at hb
    rcases hb with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · left; exact le_rfl
    · right; left; exact le_rfl
    · right; left; unfold mayerJensenEnergy; norm_num; linarith
    · right; left; unfold mayerJensenEnergy; norm_num; linarith
    · right; left; unfold mayerJensenEnergy; norm_num; linarith
    · right; left; unfold mayerJensenEnergy; norm_num; linarith
    · right; right; exact le_rfl
    · right; right; unfold mayerJensenEnergy; norm_num; linarith
    · right; right; unfold mayerJensenEnergy; norm_num; linarith
    · right; right; unfold mayerJensenEnergy; norm_num; linarith
    · right; right; unfold mayerJensenEnergy; norm_num; linarith
    · right; right; unfold mayerJensenEnergy; norm_num; linarith
    · right; right; unfold mayerJensenEnergy; norm_num; linarith
    · right; right; unfold mayerJensenEnergy; norm_num; linarith

private lemma adjacent_majorShell_lt {ω C D : R} (hc : InMayerJensenIntruderCone ω C D) :
    ∀ k < 7, ∀ a ∈ majorShellSubshells k, ∀ b ∈ majorShellSubshells (k + 1),
      mayerJensenEnergy ω C D a < mayerJensenEnergy ω C D b := by
  have h1 := hc.c_pos
  have h2 := hc.d_nonneg
  have h3 := hc.facet_h9_lt_g9
  have h4 := hc.facet_f5_lt_g9
  have h5 := hc.facet_f5_lt_j15
  have h6 := hc.facet_p1_lt_j15
  have h7 := hc.facet_p1_lt_i11
  obtain ⟨hu1, hu2, hu4, hu5, hu6⟩ := shell_upper_witnesses (ω := ω) (D := D) h1
  obtain ⟨hl1, hl2, hl4, hl5, hl6, hl7⟩ := shell_lower_witnesses (ω := ω) h1 h2
  intro k hk a ha b hb
  interval_cases k
  · simp only [majorShellSubshells, List.mem_cons, List.not_mem_nil, or_false] at ha
    subst ha
    have hlb := hl1 b hb
    have hstep : mayerJensenEnergy ω C D ⟨0, 0, true⟩ < mayerJensenEnergy ω C D ⟨1, 1, true⟩ := by
      unfold mayerJensenEnergy; norm_num; linarith
    exact lt_of_lt_of_le hstep hlb
  · have hua := hu1 a ha
    have hlb := hl2 b hb
    have hstep : mayerJensenEnergy ω C D ⟨1, 1, false⟩ < mayerJensenEnergy ω C D ⟨2, 2, true⟩ := by
      unfold mayerJensenEnergy; norm_num; linarith
    exact lt_of_le_of_lt hua (lt_of_lt_of_le hstep hlb)
  · simp only [majorShellSubshells, List.mem_cons, List.not_mem_nil, or_false] at hb
    subst hb
    rcases hu2 a ha with hua | hua <;> {
      refine lt_of_le_of_lt hua ?_
      unfold mayerJensenEnergy; norm_num; linarith
    }
  · simp only [majorShellSubshells, List.mem_cons, List.not_mem_nil, or_false] at ha
    subst ha
    rcases hl4 b hb with hlb | hlb | hlb <;> {
      refine lt_of_lt_of_le ?_ hlb
      unfold mayerJensenEnergy; norm_num; linarith
    }
  · rcases hu4 a ha with hua | hua | hua <;> rcases hl5 b hb with hlb | hlb | hlb <;> {
      refine lt_of_le_of_lt hua (lt_of_lt_of_le ?_ hlb)
      unfold mayerJensenEnergy; norm_num; linarith
    }
  · rcases hu5 a ha with hua | hua | hua | hua <;> rcases hl6 b hb with hlb | hlb | hlb <;> {
      refine lt_of_le_of_lt hua (lt_of_lt_of_le ?_ hlb)
      unfold mayerJensenEnergy; norm_num; linarith
    }
  · rcases hu6 a ha with hua | hua | hua | hua <;> rcases hl7 b hb with hlb | hlb | hlb <;> {
      refine lt_of_le_of_lt hua (lt_of_lt_of_le ?_ hlb)
      unfold mayerJensenEnergy; norm_num; linarith
    }

private def majorShellRep : ℕ → NuclearSubshell
  | 0 => ⟨0, 0, true⟩
  | 1 => ⟨1, 1, true⟩
  | 2 => ⟨2, 2, true⟩
  | 3 => ⟨3, 3, true⟩
  | 4 => ⟨4, 4, true⟩
  | 5 => ⟨5, 5, true⟩
  | 6 => ⟨6, 6, true⟩
  | _ => ⟨7, 7, true⟩

private lemma majorShellRep_mem (k : ℕ) (hk : k < 8) :
    majorShellRep k ∈ majorShellSubshells k := by
  interval_cases k <;> decide

private lemma majorShell_lt_of_lt {ω C D : R} (hc : InMayerJensenIntruderCone ω C D) :
    ∀ {k₁ k₂ : ℕ}, k₁ < k₂ → k₂ < 8 →
      ∀ a ∈ majorShellSubshells k₁, ∀ b ∈ majorShellSubshells k₂,
        mayerJensenEnergy ω C D a < mayerJensenEnergy ω C D b := by
  intro k₁ k₂ hlt hk₂
  induction k₂ with
  | zero => omega
  | succ m ih =>
      intro a ha b hb
      rcases Nat.lt_succ_iff_lt_or_eq.mp hlt with hm | rfl
      · have hrep := majorShellRep_mem m (by omega)
        have h1 := ih hm (by omega) a ha (majorShellRep m) hrep
        have h2 := adjacent_majorShell_lt hc m (by omega) (majorShellRep m) hrep b hb
        exact lt_trans h1 h2
      · exact adjacent_majorShell_lt hc k₁ (by omega) a ha b hb

/-- **Necessary-and-Sufficient (`↔`) Mayer–Jensen Intruder-Cone Theorem (`0 [Field]`):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `0 ≤ D`, all `7` Mayer–Jensen
major shells `[2, 8, 20, 28, 50, 82, 126]` are strictly separated in energy across the complete
`36`-subshell catalogue `subshellsUpTo7` (`N_osc = 0..7`) **if and only if** `(ω, C, D)` lies in
the `7`-facet open polyhedral cone `InMayerJensenIntruderCone ω C D`. -/
theorem all_major_shells_strictly_separated_iff_cone {ω C D : R} (hd : 0 ≤ D) :
    (∀ a ∈ subshellsUpTo7, ∀ b ∈ subshellsUpTo7,
      mayerJensenMajorShell a < mayerJensenMajorShell b →
        mayerJensenEnergy ω C D a < mayerJensenEnergy ω C D b) ↔
      InMayerJensenIntruderCone ω C D := by
  constructor
  · intro hsep
    have hc_step := hsep ⟨3, 3, true⟩ (by decide) ⟨3, 3, false⟩ (by decide) (by decide)
    have hf3 := hsep ⟨5, 5, false⟩ (by decide) ⟨6, 4, true⟩ (by decide) (by decide)
    have hf4 := hsep ⟨5, 3, false⟩ (by decide) ⟨6, 4, true⟩ (by decide) (by decide)
    have hf5 := hsep ⟨5, 3, false⟩ (by decide) ⟨7, 7, true⟩ (by decide) (by decide)
    have hf6 := hsep ⟨5, 1, false⟩ (by decide) ⟨7, 7, true⟩ (by decide) (by decide)
    have hf7 := hsep ⟨5, 1, false⟩ (by decide) ⟨6, 6, false⟩ (by decide) (by decide)
    unfold mayerJensenEnergy at hc_step hf3 hf4 hf5 hf6 hf7
    norm_num at hc_step hf3 hf4 hf5 hf6 hf7
    refine ⟨?_, hd, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith
  · intro hc a ha b hb hlt
    exact majorShell_lt_of_lt hc hlt (mayerJensenMajorShell_lt_eight b hb)
      a (mem_majorShellSubshells_of_mem a ha) b (mem_majorShellSubshells_of_mem b hb)

end IntruderConeOrderedRing

/-! ## §3. Centroid-Subtracted `7/7` Zero-FP Chamber, `intruder_cone_has_interior`, & `A₅` Cap -/

section CentroidSubtractedNilsson

variable {R : Type*} [CommRing R]

/-- **Denominator-Free Twice Centroid-Subtracted Nilsson Subshell Energy (`[CommRing R]`, `0 [Field]`):**
Equals `2 * E_Nilsson(N_osc, ℓ, ±)` where the degeneracy-weighted oscillator-shell average
`⟨ℓ(ℓ + 1)⟩_N = N(N + 3) / 2` is subtracted so every oscillator shell `N` has exact zero
perturbation centroid at all `(C, D)`. -/
def twiceNilssonCentroidEnergy (ω C D : R) (s : NuclearSubshell) : R :=
  ((2 * s.nOsc : ℕ) : R) * ω -
    (((2 * s.ell * (s.ell + 1) : ℕ) : R) - ((s.nOsc * (s.nOsc + 3) : ℕ) : R)) * D +
    if s.ell = 0 then 0
    else if s.aligned then -((2 * s.ell : ℕ) : R) * C
    else ((2 * (s.ell + 1) : ℕ) : R) * C

/-- For every oscillator shell `N = 0..7`, the degeneracy-weighted sum of the `(C, D)` perturbation
in `twiceNilssonCentroidEnergy` vanishes identically over any `[CommRing R]`. -/
theorem oscillator_shell_centroid_sum_eq_zero (ω C D : R) :
    ∀ N ∈ List.range 8,
      ((oscillatorShellSubshells N).map (fun s =>
        (subshellDegeneracy s : R) *
          (twiceNilssonCentroidEnergy ω C D s - ((2 * N : ℕ) : R) * ω))).sum = 0 := by
  intro N hN
  fin_cases hN <;>
    simp [oscillatorShellSubshells, oscillatorSubshellsAux, subshellDegeneracy,
      twiceNilssonCentroidEnergy] <;>
    ring

end CentroidSubtractedNilsson

section ZeroFPChamberAndInterior

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Principal Open Hexagonal Zero-False-Positive `7/7` Magic-Gap Chamber (`0 [Field]`):**
Open cone in `(ω, C, D)` on which all `30` ordered subshells up to `cum ≤ 184` are strictly ordered
under `twiceNilssonCentroidEnergy` and every magic shell gap in `{2, 8, 20, 28, 50, 82, 126}`
strictly exceeds every non-magic subshell gap up to cumulative occupancy `184` (covering the entire
`N_osc = 0..6` closure range `cum ≤ 168` with `0` false positives). -/
structure InZeroFPSevenMagicGapChamber (ω C D : R) : Prop where
  /-- Upper-right facet `12C + 5D < ω` (`1h_{11/2} - 2d_{3/2} = 0` boundary). -/
  facet_1 : 12 * C + 5 * D < ω
  /-- Upper facet `8C + 18D < ω` (`2g_{9/2} < 3p_{1/2}` vs `1f_{7/2}` dominance boundary). -/
  facet_2 : 8 * C + 18 * D < ω
  /-- Top centrifugal facet `-3C + 47D < ω` (`gap(126) > gap(164)` dominance boundary). -/
  facet_3 : -3 * C + 47 * D < ω
  /-- Lower-left facet `ω < 14C + 6D` (`1j_{15/2} < 1i_{11/2}` boundary). -/
  facet_4 : ω < 14 * C + 6 * D
  /-- Lower facet `ω < 8C + 23D` (`gap(28) > gap(40)` dominance boundary). -/
  facet_5 : ω < 8 * C + 23 * D
  /-- Bottom-left facet `ω < 5C + 33D` (`1i_{13/2} < 3p_{3/2}` boundary). -/
  facet_6 : ω < 5 * C + 33 * D

/-- Positivity of `ω`, `C`, and `D` follows automatically on `InZeroFPSevenMagicGapChamber`. -/
theorem InZeroFPSevenMagicGapChamber.pos {ω C D : R}
    (h : InZeroFPSevenMagicGapChamber ω C D) : 0 < ω ∧ 0 < C ∧ 0 < D := by
  have h1 := h.facet_1
  have h2 := h.facet_2
  have h3 := h.facet_3
  have h4 := h.facet_4
  have h5 := h.facet_5
  have h6 := h.facet_6
  refine ⟨by linarith, by linarith, by linarith⟩

/-- Convexity of `InZeroFPSevenMagicGapChamber` at fixed oscillator spacing `ω`. -/
theorem inZeroFPSevenMagicGapChamber_convex {ω C₁ D₁ C₂ D₂ t₁ t₂ : R}
    (h₁ : InZeroFPSevenMagicGapChamber ω C₁ D₁)
    (h₂ : InZeroFPSevenMagicGapChamber ω C₂ D₂)
    (ht₁ : 0 < t₁) (ht₂ : 0 < t₂) (hsum : t₁ + t₂ = 1) :
    InZeroFPSevenMagicGapChamber ω (t₁ * C₁ + t₂ * C₂) (t₁ * D₁ + t₂ * D₂) := by
  have hw1 : t₁ * ω + t₂ * ω = ω := by
    calc t₁ * ω + t₂ * ω = (t₁ + t₂) * ω := by ring
      _ = ω := by rw [hsum, one_mul]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · have hlt := add_lt_add (mul_lt_mul_of_pos_left h₁.facet_1 ht₁)
      (mul_lt_mul_of_pos_left h₂.facet_1 ht₂)
    have hlhs : 12 * (t₁ * C₁ + t₂ * C₂) + 5 * (t₁ * D₁ + t₂ * D₂) =
        t₁ * (12 * C₁ + 5 * D₁) + t₂ * (12 * C₂ + 5 * D₂) := by ring
    linarith
  · have hlt := add_lt_add (mul_lt_mul_of_pos_left h₁.facet_2 ht₁)
      (mul_lt_mul_of_pos_left h₂.facet_2 ht₂)
    have hlhs : 8 * (t₁ * C₁ + t₂ * C₂) + 18 * (t₁ * D₁ + t₂ * D₂) =
        t₁ * (8 * C₁ + 18 * D₁) + t₂ * (8 * C₂ + 18 * D₂) := by ring
    linarith
  · have hlt := add_lt_add (mul_lt_mul_of_pos_left h₁.facet_3 ht₁)
      (mul_lt_mul_of_pos_left h₂.facet_3 ht₂)
    have hlhs : -3 * (t₁ * C₁ + t₂ * C₂) + 47 * (t₁ * D₁ + t₂ * D₂) =
        t₁ * (-3 * C₁ + 47 * D₁) + t₂ * (-3 * C₂ + 47 * D₂) := by ring
    linarith
  · have hlt := add_lt_add (mul_lt_mul_of_pos_left h₁.facet_4 ht₁)
      (mul_lt_mul_of_pos_left h₂.facet_4 ht₂)
    have hrhs : 14 * (t₁ * C₁ + t₂ * C₂) + 6 * (t₁ * D₁ + t₂ * D₂) =
        t₁ * (14 * C₁ + 6 * D₁) + t₂ * (14 * C₂ + 6 * D₂) := by ring
    linarith
  · have hlt := add_lt_add (mul_lt_mul_of_pos_left h₁.facet_5 ht₁)
      (mul_lt_mul_of_pos_left h₂.facet_5 ht₂)
    have hrhs : 8 * (t₁ * C₁ + t₂ * C₂) + 23 * (t₁ * D₁ + t₂ * D₂) =
        t₁ * (8 * C₁ + 23 * D₁) + t₂ * (8 * C₂ + 23 * D₂) := by ring
    linarith
  · have hlt := add_lt_add (mul_lt_mul_of_pos_left h₁.facet_6 ht₁)
      (mul_lt_mul_of_pos_left h₂.facet_6 ht₂)
    have hrhs : 5 * (t₁ * C₁ + t₂ * C₂) + 33 * (t₁ * D₁ + t₂ * D₂) =
        t₁ * (5 * C₁ + 33 * D₁) + t₂ * (5 * C₂ + 33 * D₂) := by ring
    linarith

/-- `O(1)` indexed subshell lookup for the `30` energy-ordered subshells (`cum = 2, 6, ..., 196`)
on `InZeroFPSevenMagicGapChamber`. -/
def chamberOrderedSubshell : ℕ → NuclearSubshell
  | 0 => ⟨0, 0, true⟩   --  0: cum =   2 (magic)
  | 1 => ⟨1, 1, true⟩   --  1: cum =   6
  | 2 => ⟨1, 1, false⟩  --  2: cum =   8 (magic)
  | 3 => ⟨2, 2, true⟩   --  3: cum =  14
  | 4 => ⟨2, 0, true⟩   --  4: cum =  16
  | 5 => ⟨2, 2, false⟩  --  5: cum =  20 (magic)
  | 6 => ⟨3, 3, true⟩   --  6: cum =  28 (magic)
  | 7 => ⟨3, 1, true⟩   --  7: cum =  32
  | 8 => ⟨3, 3, false⟩  --  8: cum =  38
  | 9 => ⟨3, 1, false⟩  --  9: cum =  40
  | 10 => ⟨4, 4, true⟩  -- 10: cum =  50 (magic)
  | 11 => ⟨4, 2, true⟩  -- 11: cum =  56
  | 12 => ⟨4, 4, false⟩ -- 12: cum =  64
  | 13 => ⟨4, 0, true⟩  -- 13: cum =  66
  | 14 => ⟨4, 2, false⟩ -- 14: cum =  70
  | 15 => ⟨5, 5, true⟩  -- 15: cum =  82 (magic)
  | 16 => ⟨5, 3, true⟩  -- 16: cum =  90
  | 17 => ⟨5, 5, false⟩ -- 17: cum = 100
  | 18 => ⟨6, 6, true⟩  -- 18: cum = 114
  | 19 => ⟨5, 1, true⟩  -- 19: cum = 118
  | 20 => ⟨5, 3, false⟩ -- 20: cum = 124
  | 21 => ⟨5, 1, false⟩ -- 21: cum = 126 (magic)
  | 22 => ⟨6, 4, true⟩  -- 22: cum = 136
  | 23 => ⟨7, 7, true⟩  -- 23: cum = 152
  | 24 => ⟨6, 6, false⟩ -- 24: cum = 164
  | 25 => ⟨6, 2, true⟩  -- 25: cum = 170
  | 26 => ⟨6, 4, false⟩ -- 26: cum = 178
  | 27 => ⟨6, 0, true⟩  -- 27: cum = 180
  | 28 => ⟨6, 2, false⟩ -- 28: cum = 184
  | _ => ⟨7, 5, true⟩   -- 29: cum = 196

/-- Exact energy-ordered list of the first `30` subshells (`cum = 2, 6, 8, ..., 184, 196`) on
`InZeroFPSevenMagicGapChamber`, covering all `N_osc = 0..6` closures (`cum ≤ 168`) and all `7`
canonical magic closures `{2, 8, 20, 28, 50, 82, 126}` (at indices `0, 2, 5, 6, 10, 15, 21`). -/
def chamberOrderedSubshells30 : List NuclearSubshell :=
  (List.range 30).map chamberOrderedSubshell

/-- Indices in `0..28` at which `chamberOrderedSubshells30` reaches `[2, 8, 20, 28, 50, 82, 126]`. -/
def magicCutIndices : List ℕ := [0, 2, 5, 6, 10, 15, 21]

/-- Cumulative degeneracies of `chamberOrderedSubshells30` at `magicCutIndices` equal
`[2, 8, 20, 28, 50, 82, 126]` (`MagicNumbers.magicSet`), and no other prefix in `0..28` (`cum ≤ 184`)
is in `MagicNumbers.magicSet`. -/
theorem chamberOrderedSubshells30_magic_cuts :
    magicCutIndices.map (fun idx =>
      (((chamberOrderedSubshells30.take (idx + 1)).map subshellDegeneracy).sum)) =
        [2, 8, 20, 28, 50, 82, 126] ∧
    ∀ idx ∈ List.range 29,
      (((chamberOrderedSubshells30.take (idx + 1)).map subshellDegeneracy).sum ∈
        MagicNumbers.magicSet) ↔ idx ∈ magicCutIndices := by
  decide

/-- Adjacent gap `twiceNilssonCentroidEnergy(s_{idx+1}) - twiceNilssonCentroidEnergy(s_{idx})` along
`chamberOrderedSubshell`. -/
def chamberStepGap (ω C D : R) (idx : ℕ) : R :=
  twiceNilssonCentroidEnergy ω C D (chamberOrderedSubshell (idx + 1)) -
    twiceNilssonCentroidEnergy ω C D (chamberOrderedSubshell idx)

private lemma chamberStepGap_pos_low {ω C D : R} (hc : InZeroFPSevenMagicGapChamber ω C D) :
    ∀ idx < 15, 0 < chamberStepGap ω C D idx := by
  have h1 := hc.facet_1; have h2 := hc.facet_2; have h3 := hc.facet_3
  have h4 := hc.facet_4; have h5 := hc.facet_5; have h6 := hc.facet_6
  obtain ⟨_, hC, hD⟩ := hc.pos
  intro idx hidx
  interval_cases idx <;> (
    unfold chamberStepGap chamberOrderedSubshell twiceNilssonCentroidEnergy
    norm_num
    linarith
  )

private lemma chamberStepGap_pos_high {ω C D : R} (hc : InZeroFPSevenMagicGapChamber ω C D) :
    ∀ idx, 15 ≤ idx → idx < 29 → 0 < chamberStepGap ω C D idx := by
  have h1 := hc.facet_1; have h2 := hc.facet_2; have h3 := hc.facet_3
  have h4 := hc.facet_4; have h5 := hc.facet_5; have h6 := hc.facet_6
  obtain ⟨_, hC, hD⟩ := hc.pos
  intro idx hlo hhi
  interval_cases idx <;> (
    unfold chamberStepGap chamberOrderedSubshell twiceNilssonCentroidEnergy
    norm_num
    linarith
  )

private lemma chamberStepGap_lt_magic_low {ω C D : R} (hc : InZeroFPSevenMagicGapChamber ω C D) :
    ∀ n < 15, n ∉ magicCutIndices →
      chamberStepGap ω C D n < chamberStepGap ω C D 6 ∧
        chamberStepGap ω C D n < chamberStepGap ω C D 21 := by
  have h1 := hc.facet_1; have h2 := hc.facet_2; have h3 := hc.facet_3
  have h4 := hc.facet_4; have h5 := hc.facet_5; have h6 := hc.facet_6
  obtain ⟨_, hC, hD⟩ := hc.pos
  intro n hn hnm
  interval_cases n <;> first
    | (exfalso; exact hnm (by decide))
    | (
        unfold chamberStepGap chamberOrderedSubshell twiceNilssonCentroidEnergy
        norm_num
        constructor <;> linarith
      )

private lemma chamberStepGap_lt_magic_high {ω C D : R} (hc : InZeroFPSevenMagicGapChamber ω C D) :
    ∀ n, 15 ≤ n → n < 29 → n ∉ magicCutIndices →
      chamberStepGap ω C D n < chamberStepGap ω C D 6 ∧
        chamberStepGap ω C D n < chamberStepGap ω C D 21 := by
  have h1 := hc.facet_1; have h2 := hc.facet_2; have h3 := hc.facet_3
  have h4 := hc.facet_4; have h5 := hc.facet_5; have h6 := hc.facet_6
  obtain ⟨_, hC, hD⟩ := hc.pos
  intro n hlo hhi hnm
  interval_cases n <;> first
    | (exfalso; exact hnm (by decide))
    | (
        unfold chamberStepGap chamberOrderedSubshell twiceNilssonCentroidEnergy
        norm_num
        constructor <;> linarith
      )

/-- **Zero-False-Positive `7/7` Global Gap-Dominance Theorem (`0 [Field]`):**
On `InZeroFPSevenMagicGapChamber ω C D`, all `29` adjacent subshell steps along
`chamberOrderedSubshells30` (`cum ≤ 184`, covering the entire `N_osc = 0..6` range `cum ≤ 168`)
are strictly positive, and **every** magic gap (`m ∈ magicCutIndices`) strictly dominates **every**
non-magic gap (`n ∈ {0..28} \ magicCutIndices`). -/
theorem zero_fp_seven_magic_gaps_dominate_all_nonmagic_up_to_184 {ω C D : R}
    (hc : InZeroFPSevenMagicGapChamber ω C D) :
    (∀ idx < 29, 0 < chamberStepGap ω C D idx) ∧
      (∀ m ∈ magicCutIndices, ∀ n < 29, n ∉ magicCutIndices →
        chamberStepGap ω C D n < chamberStepGap ω C D m) := by
  have h1 := hc.facet_1; have h2 := hc.facet_2
  obtain ⟨_, hC, hD⟩ := hc.pos
  have hm_lower : ∀ m ∈ magicCutIndices,
      chamberStepGap ω C D 6 ≤ chamberStepGap ω C D m ∨
      chamberStepGap ω C D 21 ≤ chamberStepGap ω C D m := by
    intro m hm
    simp only [magicCutIndices, List.mem_cons, List.not_mem_nil, or_false] at hm
    rcases hm with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · right; unfold chamberStepGap chamberOrderedSubshell twiceNilssonCentroidEnergy; norm_num; linarith
    · right; unfold chamberStepGap chamberOrderedSubshell twiceNilssonCentroidEnergy; norm_num; linarith
    · right; unfold chamberStepGap chamberOrderedSubshell twiceNilssonCentroidEnergy; norm_num; linarith
    · left; exact le_rfl
    · left; unfold chamberStepGap chamberOrderedSubshell twiceNilssonCentroidEnergy; norm_num; linarith
    · left; unfold chamberStepGap chamberOrderedSubshell twiceNilssonCentroidEnergy; norm_num; linarith
    · right; exact le_rfl
  constructor
  · intro idx hidx
    by_cases hlt : idx < 15
    · exact chamberStepGap_pos_low hc idx hlt
    · exact chamberStepGap_pos_high hc idx (by omega) hidx
  · intro m hm n hn hnm
    have hn_both : chamberStepGap ω C D n < chamberStepGap ω C D 6 ∧
        chamberStepGap ω C D n < chamberStepGap ω C D 21 := by
      by_cases hlt : n < 15
      · exact chamberStepGap_lt_magic_low hc n hlt hnm
      · exact chamberStepGap_lt_magic_high hc n (by omega) hn hnm
    rcases hm_lower m hm with hm6 | hm21
    · exact lt_of_lt_of_le hn_both.1 hm6
    · exact lt_of_lt_of_le hn_both.2 hm21

/-- **Constructive Non-Singleton Interior Theorem (`intruder_cone_has_interior`, `qou-frso` `S_leak`):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, the distinct couplings
`C₁ = 26` and `C₂ = 27` (`(26 : R) ≠ (27 : R)`) at `(ω, D) = (400, 10)` (`C₁/ω = 13/200 = 0.065`,
`C₂/ω = 27/400 = 0.0675`, `D/ω = 1/40 = 0.025`) lie **simultaneously** inside both the unsubtracted
Mayer–Jensen intruder cone `InMayerJensenIntruderCone` and the zero-false-positive `7/7` global
gap-dominance chamber `InZeroFPSevenMagicGapChamber`. Together with convexity of both cones, every
convex combination between `C₁` and `C₂` satisfies all `7` closures without false positives: the
`2ℓ + 1` spin–orbit shape is uniquely forced (§1), whereas the coupling ratio `C/ω` lies in a
positive-width open window. -/
theorem intruder_cone_has_interior :
    ((26 : R) ≠ (27 : R)) ∧
      InMayerJensenIntruderCone (400 : R) (26 : R) (10 : R) ∧
      InMayerJensenIntruderCone (400 : R) (27 : R) (10 : R) ∧
      InZeroFPSevenMagicGapChamber (400 : R) (26 : R) (10 : R) ∧
      InZeroFPSevenMagicGapChamber (400 : R) (27 : R) (10 : R) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  refine ⟨ne_of_lt (by linarith), ?_, ?_, ?_, ?_⟩
  · refine ⟨by linarith, by linarith, by linarith, by linarith, by linarith, by linarith, by linarith⟩
  · refine ⟨by linarith, by linarith, by linarith, by linarith, by linarith, by linarith, by linarith⟩
  · refine ⟨by linarith, by linarith, by linarith, by linarith, by linarith, by linarith⟩
  · refine ⟨by linarith, by linarith, by linarith, by linarith, by linarith, by linarith⟩

end ZeroFPChamberAndInterior

/-! ## §4. Icosahedral `A₅` Irreducible-Multiplet Dimension Obstruction (`qou-mgq3` Option 3) -/

/-- Complete list `[1, 3, 3, 4, 5]` of complex irreducible representation dimensions of the
icosahedral rotation group `A₅` (`|A₅| = 60`). -/
def a5IrrepDims : List ℕ := [1, 3, 3, 4, 5]

/-- **Icosahedral `A₅` Spin-Doubled Multiplet Cap (`qou-mgq3` Attack Option 3):**
The complex irreps of `A₅` exhaust `∑ d_i² = 60 = |A₅|`, and every spin-doubled `A₅ × 2` single
multiplet has capacity `2d ≤ 10`, strictly smaller than the single intruder subshells
`1h_{11/2}` (`2j + 1 = 12`, needed to shift `70 → 82`) and `1i_{13/2}` (`2j + 1 = 14`, needed to
shift `112 → 126`). Hence static `SO(3) → A₅` symmetry breaking without `2ℓ + 1` spin–orbit
coupling cannot produce the `12`- and `14`-nucleon intruder jumps at `82` and `126`. -/
theorem a5_spin_doubled_max_lt_intruder_82_and_126 :
    (a5IrrepDims.map (fun d => d * d)).sum = 60 ∧
      (∀ d ∈ a5IrrepDims, 2 * d ≤ 10) ∧
      (∀ d ∈ a5IrrepDims, 2 * d < subshellDegeneracy ⟨5, 5, true⟩) ∧
      (∀ d ∈ a5IrrepDims, 2 * d < subshellDegeneracy ⟨6, 6, true⟩) := by
  decide

end QOU.Nuclear.RibbonTwistSpinOrbitShapeAndWindow
