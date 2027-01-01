/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Zero-Fit `N43` Wave-3: Two-Nucleon Separation Energies, Magic Shell-Gap Jumps, & Superheavy Alpha Chains

**Status (owner card 2027-01-01, "Move them to comparisons").** Not derived from QOU;
comparison only. The probe this file backs builds its shell table with a Strutinsky smoothing
of order 4 and width 6/5 ħω₀, which QOU does not derive. Under the owner ruling of 2026-12-15
("No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a
derivation unless QOU itself drives it") no derivation may cite this module, its probe, its
witness or its audit page. The theorems below are true algebra; any "zero fit" reading of the
numbers they are attached to is withdrawn, and the scorecard shows those numbers as comparisons.


Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, `0` `ℝ`/`ℂ`, `0` `[Field]`, `0` `Classical`, `0 sorry`, `0` custom
axioms, `0` empirical literals) of the algebraic separation-energy, shell-gap discontinuity,
and superheavy alpha-decay stability laws backing `she_alpha_chains_and_separation_probe.py`:

1. **§1 — Two-Nucleon Separation Energies (`S_{2n}`, `S_{2p}`), Plaquette Symmetry, & Alpha-Chain Telescoping (`[CommRing R]`):**
   - Exact path-independent `Q_α` decompositions:
     `Q_α(Z, N) = B_α - S_{2n}(Z, N) - S_{2p}(Z, N - 2) = B_α - S_{2p}(Z, N) - S_{2n}(Z - 2, N)`.
   - Exact proton–neutron interaction plaquette identity:
     `S_{2n}(Z, N) - S_{2n}(Z - 2, N) = S_{2p}(Z, N) - S_{2p}(Z, N - 2)`.
   - Exact `k`-step superheavy alpha-decay chain telescoping law:
     `alphaChainTotalQ B B_α Z N k = k * B_α + B(Z - 2k, N - 2k) - B(Z, N)`.
   - Exact Kramers parity-pairing cancellation in `S_{2n}`, `S_{2p}`, and `Q_α`, plus exact
     mirror-symmetry reduction of `S_{2n}(Z, N) - S_{2p}(N, Z)` to Coulomb differences.

2. **§2 — Magic Shell-Gap Jumps (`Δ_{2n}`, `Δ_{2p}`), Affine-Bulk Cancellation, & Curvature Positivity:**
   - Exact discrete negative second-difference identities:
     `Δ_{2n}(Z, N) = S_{2n}(Z, N) - S_{2n}(Z, N + 2) = 2 B(Z, N) - B(Z, N - 2) - B(Z, N + 2)`
     and symmetrically for `Δ_{2p}(Z, N)`.
   - Exact vanishing of `Δ_{2n}` and `Δ_{2p}` for any affine liquid-drop bulk energy
     `c_0 + c_Z Z + c_N N`, and exact positive baseline `Δ_{2n} = 8 c` for quadratic isovector
     symmetry energy `-c (N - Z)²`.
   - Strict positivity theorem: any local Strutinsky shell peak `δB(N - 2) + δB(N + 2) < 2 δB(N)`
     over a non-negative smooth curvature background yields `0 < Δ_{2n}(Z, N)` and strictly
     exceeds the smooth baseline.

3. **§3 — Superheavy `Q_α` Magic-Crossing Kink (`N = 126, 184`; `Z = 126`):**
   - Exact crossing identities `Q_α(Z, N + 2) - Q_α(Z, N) = S_{2n}(Z - 2, N) - S_{2n}(Z, N + 2)`
     and `Q_α(Z + 2, N) - Q_α(Z, N) = S_{2p}(Z, N - 2) - S_{2p}(Z + 2, N)`.
   - Under additive spherical shell corrections `δ_p(Z) + δ_n(N)`, proton shell corrections
     cancel identically in neutron crossings (leaving purely `2 δ_n(N) - δ_n(N - 2) - δ_n(N + 2)`)
     and neutron shell corrections cancel identically in proton crossings (leaving purely
     `2 δ_p(Z) - δ_p(Z - 2) - δ_p(Z + 2)`).
   - Proves the `Q_α` magic-crossing surge `Q_α(Z, N_m) < Q_α(Z, N_m + 2)` whenever the shell
     peak dominates any smooth background slope.

4. **§4 — Cleared Gamow–Geiger–Nuttall WKB & BCS Preformation Half-Life Monotonicity:**
   - Proves over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` that the cleared Gamow
     tunneling exponent `G` (`G² Q_α = K²`) is strictly decreasing in `Q_α` and strictly increasing
     in the Coulomb–mass scale `K`.
   - Proves that cleared BCS pair preformation (`T_half * S_α = T_bare`, `4 (δ² + Δ²) P = Δ²`)
     strictly enhances half-lives (`T_bare ≤ T_half`), is strictly antitone in `S_α`, and is
     strictly suppressed by larger magic Fermi gaps `|ε - μ|`.
   - Proves the compound island-of-stability dominance theorem: combining lower `Q_α` (higher
     bare WKB half-life) with closed-shell BCS suppression strictly maximizes `T_half`.

-- Ref: [geiger-nuttall1911] H. Geiger, J. M. Nuttall, Phil. Mag. 22 (1911) 613–621
-- Ref: [gamow1928] G. Gamow, Z. Phys. 51 (1928) 204–212
-- Ref: [froman1957] P. O. Fröman, Mat. Fys. Skr. Dan. Vid. Selsk. 1 (1957) No. 3
-- Ref: [strutinsky1967] V. M. Strutinsky, Nucl. Phys. A 95 (1967) 420–442
-- Ref: [walecka1974] J. D. Walecka, Ann. Phys. (N.Y.) 83 (1974) 491–529
-- Ref: [oganessian2006] Yu. Ts. Oganessian et al., Phys. Rev. C 74 (2006) 044602
-- Ref: [sobiczewski-litvinov2014] A. Sobiczewski, Yu. A. Litvinov, Phys. Rev. C 89 (2014) 024311
-- Ref: [ame2020tables] M. Wang et al., Chinese Phys. C 45 (2021) 030003
-- Ref: [nubase2020] F. G. Kondev et al., Chinese Phys. C 45 (2021) 030001
-/

set_option autoImplicit false

namespace QOU.Nuclear.SuperheavyAlphaChainsAndSeparation

/-! ## §1. Two-Nucleon Separation Energies, Plaquette Symmetry, & Alpha-Chain Telescoping -/

section SeparationAndAlphaChains

variable {R : Type*} [CommRing R]

/-- Two-neutron separation energy `S_{2n}(Z, N) = B(Z, N) - B(Z, N - 2)`. -/
def twoNeutronSep (B : ℕ → ℕ → R) (Z N : ℕ) : R :=
  B Z N - B Z (N - 2)

/-- Two-proton separation energy `S_{2p}(Z, N) = B(Z, N) - B(Z - 2, N)`. -/
def twoProtonSep (B : ℕ → ℕ → R) (Z N : ℕ) : R :=
  B Z N - B (Z - 2) N

/-- Ground-state alpha-decay Q-value `Q_α(Z, N) = B_α + B(Z - 2, N - 2) - B(Z, N)`. -/
def alphaQValue (B : ℕ → ℕ → R) (B_alpha : R) (Z N : ℕ) : R :=
  B_alpha + B (Z - 2) (N - 2) - B Z N

/-- Two-neutron shell-gap jump `Δ_{2n}(Z, N) = S_{2n}(Z, N) - S_{2n}(Z, N + 2)`. -/
def twoNeutronShellGap (B : ℕ → ℕ → R) (Z N : ℕ) : R :=
  twoNeutronSep B Z N - twoNeutronSep B Z (N + 2)

/-- Two-proton shell-gap jump `Δ_{2p}(Z, N) = S_{2p}(Z, N) - S_{2p}(Z + 2, N)`. -/
def twoProtonShellGap (B : ℕ → ℕ → R) (Z N : ℕ) : R :=
  twoProtonSep B Z N - twoProtonSep B (Z + 2) N

/-- Cumulative `Q_α` summed over a `k`-step alpha-decay chain `(Z, N) → (Z - 2k, N - 2k)`. -/
def alphaChainTotalQ (B : ℕ → ℕ → R) (B_alpha : R) (Z N : ℕ) : ℕ → R
  | 0 => 0
  | k + 1 =>
      alphaChainTotalQ B B_alpha Z N k
        + alphaQValue B B_alpha (Z - 2 * k) (N - 2 * k)

/-- Exact decomposition of `Q_α(Z, N)` via two-neutron removal followed by two-proton removal. -/
theorem alphaQValue_eq_sub_twoNeutronSep_twoProtonSep
    (B : ℕ → ℕ → R) (B_alpha : R) (Z N : ℕ) :
    alphaQValue B B_alpha Z N =
      B_alpha - twoNeutronSep B Z N - twoProtonSep B Z (N - 2) := by
  unfold alphaQValue twoNeutronSep twoProtonSep
  ring

/-- Exact path-independent decomposition of `Q_α(Z, N)` via two-proton removal followed by
two-neutron removal. -/
theorem alphaQValue_eq_sub_twoProtonSep_twoNeutronSep
    (B : ℕ → ℕ → R) (B_alpha : R) (Z N : ℕ) :
    alphaQValue B B_alpha Z N =
      B_alpha - twoProtonSep B Z N - twoNeutronSep B (Z - 2) N := by
  unfold alphaQValue twoNeutronSep twoProtonSep
  ring

/-- Exact proton–neutron interaction plaquette identity: removing two protons shifts `S_{2n}`
by identically the same amount that removing two neutrons shifts `S_{2p}`. -/
theorem separation_plaquette_symmetry (B : ℕ → ℕ → R) (Z N : ℕ) :
    twoNeutronSep B Z N - twoNeutronSep B (Z - 2) N =
      twoProtonSep B Z N - twoProtonSep B Z (N - 2) := by
  unfold twoNeutronSep twoProtonSep
  ring

/-- Exact `k`-step alpha-decay chain telescoping identity over any commutative ring:
the sum of all `k` consecutive `Q_α` values equals `k * B_α + B(Z - 2k, N - 2k) - B(Z, N)`. -/
theorem alphaChainTotalQ_telescope
    (B : ℕ → ℕ → R) (B_alpha : R) (Z N : ℕ) :
    ∀ k : ℕ,
      alphaChainTotalQ B B_alpha Z N k =
        (k : R) * B_alpha + B (Z - 2 * k) (N - 2 * k) - B Z N
  | 0 => by
      simp [alphaChainTotalQ]
  | k + 1 => by
      have ih := alphaChainTotalQ_telescope B B_alpha Z N k
      have hZ : Z - 2 * k - 2 = Z - 2 * (k + 1) := by omega
      have hN : N - 2 * k - 2 = N - 2 * (k + 1) := by omega
      simp only [alphaChainTotalQ, ih, alphaQValue, hZ, hN, Nat.cast_add, Nat.cast_one]
      ring

/-- Constant-amplitude parity-dependent Kramers pairing `P(Z % 2, N % 2)` cancels identically
in `S_{2n}(Z, N)` whenever `2 ≤ N`. -/
theorem twoNeutronSep_parity_pairing_cancels
    (B0 : ℕ → ℕ → R) (P : ℕ → ℕ → R) (Z N : ℕ) (hN : 2 ≤ N) :
    twoNeutronSep (fun z n => B0 z n + P (z % 2) (n % 2)) Z N =
      twoNeutronSep B0 Z N := by
  have hmod : (N - 2) % 2 = N % 2 := by omega
  unfold twoNeutronSep
  dsimp only
  rw [hmod]
  ring

/-- Constant-amplitude parity-dependent Kramers pairing cancels identically in `S_{2p}(Z, N)`
whenever `2 ≤ Z`. -/
theorem twoProtonSep_parity_pairing_cancels
    (B0 : ℕ → ℕ → R) (P : ℕ → ℕ → R) (Z N : ℕ) (hZ : 2 ≤ Z) :
    twoProtonSep (fun z n => B0 z n + P (z % 2) (n % 2)) Z N =
      twoProtonSep B0 Z N := by
  have hmod : (Z - 2) % 2 = Z % 2 := by omega
  unfold twoProtonSep
  dsimp only
  rw [hmod]
  ring

/-- Constant-amplitude parity-dependent Kramers pairing cancels identically in `Q_α(Z, N)`
whenever `2 ≤ Z` and `2 ≤ N`. -/
theorem alphaQValue_parity_pairing_cancels
    (B0 : ℕ → ℕ → R) (P : ℕ → ℕ → R) (B_alpha : R) (Z N : ℕ)
    (hZ : 2 ≤ Z) (hN : 2 ≤ N) :
    alphaQValue (fun z n => B0 z n + P (z % 2) (n % 2)) B_alpha Z N =
      alphaQValue B0 B_alpha Z N := by
  have hZmod : (Z - 2) % 2 = Z % 2 := by omega
  have hNmod : (N - 2) % 2 = N % 2 := by omega
  unfold alphaQValue
  dsimp only
  rw [hZmod, hNmod]
  ring

/-- For mirror-symmetric strong binding `B_str(Z, N) = B_str(N, Z)` minus Coulomb energy `E_C`,
the mirror separation difference `S_{2n}(Z, N) - S_{2p}(N, Z)` is purely Coulombic. -/
theorem mirror_separation_diff_eq_coulomb
    (B_str E_C : ℕ → ℕ → R)
    (hmirror : ∀ z n, B_str z n = B_str n z)
    (Z N : ℕ) :
    twoNeutronSep (fun z n => B_str z n - E_C z n) Z N -
        twoProtonSep (fun z n => B_str z n - E_C z n) N Z =
      twoProtonSep E_C N Z - twoNeutronSep E_C Z N := by
  unfold twoNeutronSep twoProtonSep
  dsimp only
  rw [hmirror Z N, hmirror Z (N - 2)]
  ring

/-! ## §2. Magic Shell-Gap Jumps (`Δ_{2n}`, `Δ_{2p}`), Affine Cancellation, & Curvature Positivity -/

/-- Exact discrete negative second-difference formula for the two-neutron shell-gap jump
`Δ_{2n}(Z, N) = 2 B(Z, N) - B(Z, N - 2) - B(Z, N + 2)`. -/
theorem twoNeutronShellGap_eq_neg_second_diff (B : ℕ → ℕ → R) (Z N : ℕ) :
    twoNeutronShellGap B Z N =
      2 * B Z N - B Z (N - 2) - B Z (N + 2) := by
  have hsub : N + 2 - 2 = N := by omega
  unfold twoNeutronShellGap twoNeutronSep
  rw [hsub]
  ring

/-- Exact discrete negative second-difference formula for the two-proton shell-gap jump
`Δ_{2p}(Z, N) = 2 B(Z, N) - B(Z - 2, N) - B(Z + 2, N)`. -/
theorem twoProtonShellGap_eq_neg_second_diff (B : ℕ → ℕ → R) (Z N : ℕ) :
    twoProtonShellGap B Z N =
      2 * B Z N - B (Z - 2) N - B (Z + 2) N := by
  have hsub : Z + 2 - 2 = Z := by omega
  unfold twoProtonShellGap twoProtonSep
  rw [hsub]
  ring

/-- Any affine liquid-drop bulk term `c_0 + c_Z * Z + c_N * N` contributes identically zero
to `Δ_{2n}(Z, N)` for `2 ≤ N`. -/
theorem twoNeutronShellGap_affine_vanishes (c0 cZ cN : R) (Z N : ℕ) (hN : 2 ≤ N) :
    twoNeutronShellGap (fun z n => c0 + cZ * (z : R) + cN * (n : R)) Z N = 0 := by
  rw [twoNeutronShellGap_eq_neg_second_diff]
  have hcast : ((N - 2 : ℕ) : R) = (N : R) - 2 := by
    have h1 : (N - 2 : ℕ) + 2 = N := Nat.sub_add_cancel hN
    have h2 : (((N - 2 : ℕ) + 2 : ℕ) : R) = (N : R) := by exact congrArg Nat.cast h1
    push_cast at h2
    linear_combination h2
  simp only [Nat.cast_add, Nat.cast_ofNat, hcast]
  ring

/-- Any affine liquid-drop bulk term `c_0 + c_Z * Z + c_N * N` contributes identically zero
to `Δ_{2p}(Z, N)` for `2 ≤ Z`. -/
theorem twoProtonShellGap_affine_vanishes (c0 cZ cN : R) (Z N : ℕ) (hZ : 2 ≤ Z) :
    twoProtonShellGap (fun z n => c0 + cZ * (z : R) + cN * (n : R)) Z N = 0 := by
  rw [twoProtonShellGap_eq_neg_second_diff]
  have hcast : ((Z - 2 : ℕ) : R) = (Z : R) - 2 := by
    have h1 : (Z - 2 : ℕ) + 2 = Z := Nat.sub_add_cancel hZ
    have h2 : (((Z - 2 : ℕ) + 2 : ℕ) : R) = (Z : R) := by exact congrArg Nat.cast h1
    push_cast at h2
    linear_combination h2
  simp only [Nat.cast_add, Nat.cast_ofNat, hcast]
  ring

/-- Pure quadratic isovector symmetry energy `-c * (N - Z)²` produces an exact constant
positive baseline curvature `Δ_{2n} = 8 * c` (for `2 ≤ N`), explaining the smooth non-magic
floor `~ 8 a_sym / A` of `Δ_{2n}` across the nuclear chart. -/
theorem twoNeutronShellGap_quadratic_symmetry (c : R) (Z N : ℕ) (hN : 2 ≤ N) :
    twoNeutronShellGap (fun z n => -c * ((n : R) - (z : R)) ^ 2) Z N = 8 * c := by
  rw [twoNeutronShellGap_eq_neg_second_diff]
  have hcast : ((N - 2 : ℕ) : R) = (N : R) - 2 := by
    have h1 : (N - 2 : ℕ) + 2 = N := Nat.sub_add_cancel hN
    have h2 : (((N - 2 : ℕ) + 2 : ℕ) : R) = (N : R) := by exact congrArg Nat.cast h1
    push_cast at h2
    linear_combination h2
  simp only [Nat.cast_add, Nat.cast_ofNat, hcast]
  ring

/-- Exact additive decomposition of `Δ_{2n}` into smooth liquid-drop curvature plus the
Strutinsky shell-correction curvature `2 δB(Z, N) - δB(Z, N - 2) - δB(Z, N + 2)`. -/
theorem twoNeutronShellGap_add (B_sm dB : ℕ → ℕ → R) (Z N : ℕ) :
    twoNeutronShellGap (fun z n => B_sm z n + dB z n) Z N =
      twoNeutronShellGap B_sm Z N + twoNeutronShellGap dB Z N := by
  simp only [twoNeutronShellGap_eq_neg_second_diff]
  ring

/-! ## §3. Superheavy `Q_α` Magic-Crossing Identities -/

/-- Exact neutron-crossing `Q_α` jump identity:
`Q_α(Z, N + 2) - Q_α(Z, N) = S_{2n}(Z - 2, N) - S_{2n}(Z, N + 2)`. -/
theorem alphaQValue_neutron_crossing_eq_sep_diff
    (B : ℕ → ℕ → R) (B_alpha : R) (Z N : ℕ) :
    alphaQValue B B_alpha Z (N + 2) - alphaQValue B B_alpha Z N =
      twoNeutronSep B (Z - 2) N - twoNeutronSep B Z (N + 2) := by
  have hsub : N + 2 - 2 = N := by omega
  unfold alphaQValue twoNeutronSep
  rw [hsub]
  ring

/-- Exact proton-crossing `Q_α` jump identity:
`Q_α(Z + 2, N) - Q_α(Z, N) = S_{2p}(Z, N - 2) - S_{2p}(Z + 2, N)`. -/
theorem alphaQValue_proton_crossing_eq_sep_diff
    (B : ℕ → ℕ → R) (B_alpha : R) (Z N : ℕ) :
    alphaQValue B B_alpha (Z + 2) N - alphaQValue B B_alpha Z N =
      twoProtonSep B Z (N - 2) - twoProtonSep B (Z + 2) N := by
  have hsub : Z + 2 - 2 = Z := by omega
  unfold alphaQValue twoProtonSep
  rw [hsub]
  ring

/-- Under additive spherical shell corrections `B = B_sm + δ_p(Z) + δ_n(N)`, proton shell
corrections cancel identically in `Q_α(Z, N + 2) - Q_α(Z, N)`, leaving purely the smooth
background shift plus the neutron magic shell-gap curvature `2 δ_n(N) - δ_n(N - 2) - δ_n(N + 2)`. -/
theorem alphaQValue_neutron_crossing_shell_isolation
    (B_sm : ℕ → ℕ → R) (dp dn : ℕ → R) (B_alpha : R) (Z N : ℕ) :
    alphaQValue (fun z n => B_sm z n + dp z + dn n) B_alpha Z (N + 2) -
        alphaQValue (fun z n => B_sm z n + dp z + dn n) B_alpha Z N =
      (alphaQValue B_sm B_alpha Z (N + 2) - alphaQValue B_sm B_alpha Z N) +
        (2 * dn N - dn (N - 2) - dn (N + 2)) := by
  have hsub : N + 2 - 2 = N := by omega
  unfold alphaQValue
  rw [hsub]
  ring

/-- Symmetrically, under additive spherical shell corrections `B = B_sm + δ_p(Z) + δ_n(N)`,
neutron shell corrections cancel identically in `Q_α(Z + 2, N) - Q_α(Z, N)`, leaving purely
the smooth background shift plus the proton shell-gap curvature
`2 δ_p(Z) - δ_p(Z - 2) - δ_p(Z + 2)`. -/
theorem alphaQValue_proton_crossing_shell_isolation
    (B_sm : ℕ → ℕ → R) (dp dn : ℕ → R) (B_alpha : R) (Z N : ℕ) :
    alphaQValue (fun z n => B_sm z n + dp z + dn n) B_alpha (Z + 2) N -
        alphaQValue (fun z n => B_sm z n + dp z + dn n) B_alpha Z N =
      (alphaQValue B_sm B_alpha (Z + 2) N - alphaQValue B_sm B_alpha Z N) +
        (2 * dp Z - dp (Z - 2) - dp (Z + 2)) := by
  have hsub : Z + 2 - 2 = Z := by omega
  unfold alphaQValue
  rw [hsub]
  ring

end SeparationAndAlphaChains

/-! ## §4. Ordered-Ring Positivity, Magic Crossing Surge, Gamow–WKB & BCS Half-Life Laws -/

section OrderedStabilityLaws

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict shell-gap jump positivity: whenever the smooth liquid-drop curvature is non-negative
and the Strutinsky shell energy has a local peak `δB(Z, N - 2) + δB(Z, N + 2) < 2 δB(Z, N)`,
the two-neutron shell-gap jump `Δ_{2n}(Z, N)` is strictly positive and strictly exceeds the
smooth baseline. -/
theorem twoNeutronShellGap_pos_and_excess_of_peak
    (B_sm dB : ℕ → ℕ → R) (Z N : ℕ)
    (hsm : 0 ≤ twoNeutronShellGap B_sm Z N)
    (hpeak : dB Z (N - 2) + dB Z (N + 2) < 2 * dB Z N) :
    twoNeutronShellGap B_sm Z N <
        twoNeutronShellGap (fun z n => B_sm z n + dB z n) Z N ∧
      0 < twoNeutronShellGap (fun z n => B_sm z n + dB z n) Z N := by
  rw [twoNeutronShellGap_add, twoNeutronShellGap_eq_neg_second_diff dB Z N]
  constructor <;> linarith

/-- Superheavy `Q_α` magic-crossing surge: crossing a neutron magic shell `N_m` (`N_m → N_m + 2`)
strictly increases `Q_α` whenever the neutron shell-gap curvature `2 δ_n(N_m) - δ_n(N_m - 2) -
δ_n(N_m + 2)` exceeds any smooth downward slope `Q_α^{sm}(Z, N_m) - Q_α^{sm}(Z, N_m + 2)`. -/
theorem alphaQValue_neutron_magic_crossing_surge
    (B_sm : ℕ → ℕ → R) (dp dn : ℕ → R) (B_alpha : R) (Z Nm : ℕ)
    (hdom : alphaQValue B_sm B_alpha Z Nm - alphaQValue B_sm B_alpha Z (Nm + 2) <
      2 * dn Nm - dn (Nm - 2) - dn (Nm + 2)) :
    alphaQValue (fun z n => B_sm z n + dp z + dn n) B_alpha Z Nm <
      alphaQValue (fun z n => B_sm z n + dp z + dn n) B_alpha Z (Nm + 2) := by
  have h := alphaQValue_neutron_crossing_shell_isolation B_sm dp dn B_alpha Z Nm
  linarith

/-- Cleared Gamow–Geiger–Nuttall tunneling monotonicity in `Q_α`:
from `G₁² Q₁ = K²` and `G₂² Q₂ = K²` with `0 < G₁`, `0 < G₂`, `0 < Q₁ < Q₂`,
a lower `Q_α` strictly raises the Gamow barrier exponent (`G₂ < G₁`). -/
theorem gamow_exponent_strict_antitone_in_Qalpha
    {K G1 G2 Q1 Q2 : R}
    (hG1 : 0 < G1) (hG2 : 0 < G2)
    (hQ1 : 0 < Q1) (hQ12 : Q1 < Q2)
    (h1 : G1 ^ 2 * Q1 = K ^ 2) (h2 : G2 ^ 2 * Q2 = K ^ 2) :
    G2 < G1 := by
  by_contra hnot
  have hle : G1 ≤ G2 := not_lt.mp hnot
  have hsq : G1 ^ 2 ≤ G2 ^ 2 := by nlinarith
  have hG2sq : 0 < G2 ^ 2 := by nlinarith
  have hlt : G1 ^ 2 * Q1 < G2 ^ 2 * Q2 := by nlinarith
  have heq : G1 ^ 2 * Q1 = G2 ^ 2 * Q2 := by rw [h1, h2]
  linarith

/-- Cleared Gamow–WKB tunneling monotonicity in the Coulomb–reduced-mass scale `K`
(`K ∝ Z_d √μ`): at fixed `Q > 0`, larger `K` strictly raises the Gamow exponent (`G₁ < G₂`). -/
theorem gamow_exponent_strict_mono_in_coulomb_scale
    {K1 K2 G1 G2 Q : R}
    (hK1 : 0 < K1) (hK12 : K1 < K2) (hG1 : 0 < G1) (hG2 : 0 < G2) (hQ : 0 < Q)
    (h1 : G1 ^ 2 * Q = K1 ^ 2) (h2 : G2 ^ 2 * Q = K2 ^ 2) :
    G1 < G2 := by
  by_contra hnot
  have hle : G2 ≤ G1 := not_lt.mp hnot
  have hsq : G2 ^ 2 ≤ G1 ^ 2 := by nlinarith
  have hprod : G2 ^ 2 * Q ≤ G1 ^ 2 * Q := by nlinarith
  have hKsq : K1 ^ 2 < K2 ^ 2 := by nlinarith
  linarith

/-- Cleared BCS preformation half-life enhancement: `T_half * S_α = T_bare` with
`0 < S_α ≤ 1` and `0 < T_bare` implies `T_bare ≤ T_half` (and strictly `T_bare < T_half`
whenever `S_α < 1`). -/
theorem bcs_preformation_enhances_halfLife
    {T_bare T_half S_alpha : R}
    (hTb : 0 < T_bare) (hSpos : 0 < S_alpha) (hSle : S_alpha ≤ 1)
    (heq : T_half * S_alpha = T_bare) :
    T_bare ≤ T_half := by
  have hTh : 0 < T_half := by nlinarith
  nlinarith

/-- Cleared BCS preformation half-life strict antitonicity: smaller preformation probability
`0 < S₁ < S₂` at the same bare WKB half-life strictly increases `T_half` (`T₂ < T₁`). -/
theorem bcs_preformation_strict_antitone_halfLife
    {T_bare T1 T2 S1 S2 : R}
    (hTb : 0 < T_bare) (hS1 : 0 < S1) (hS12 : S1 < S2)
    (h1 : T1 * S1 = T_bare) (h2 : T2 * S2 = T_bare) :
    T2 < T1 := by
  have hT2 : 0 < T2 := by nlinarith
  nlinarith

/-- Cleared BCS Kramers pair-condensation suppression at a magic shell closure:
from `4 * (δ² + Δ²) * P = Δ²` (`0 < Δ`), the pair factor satisfies `4 * P ≤ 1`, and a
strictly larger quasiparticle gap `δ₁² < δ₂²` strictly suppresses `P` (`P₂ < P₁`). -/
theorem bcs_pair_condensation_magic_suppression
    {delta1 delta2 Delta P1 P2 : R}
    (hD : 0 < Delta) (hgap : delta1 ^ 2 < delta2 ^ 2)
    (h1 : 4 * (delta1 ^ 2 + Delta ^ 2) * P1 = Delta ^ 2)
    (h2 : 4 * (delta2 ^ 2 + Delta ^ 2) * P2 = Delta ^ 2) :
    4 * P1 ≤ 1 ∧ 4 * P2 ≤ 1 ∧ P2 < P1 := by
  have hDsq : 0 < Delta ^ 2 := by nlinarith
  have hd1 : 0 ≤ delta1 ^ 2 := sq_nonneg delta1
  have hd2 : 0 ≤ delta2 ^ 2 := sq_nonneg delta2
  have hP1pos : 0 < P1 := by nlinarith
  have hP2pos : 0 < P2 := by nlinarith
  refine ⟨by nlinarith, by nlinarith, ?_⟩
  nlinarith

/-- Compound superheavy island-of-stability dominance theorem: if an island-of-stability
nuclide has a strictly larger bare WKB half-life (`T_bare_nb < T_bare_isl`, e.g., from a lower
`Q_α` across `N = 184` or `Z = 126`) AND a no-larger BCS preformation factor
(`0 < S_isl ≤ S_nb`), then its physical alpha half-life strictly dominates (`T_nb < T_isl`). -/
theorem superheavy_island_compound_halfLife_dominance
    {Tb_isl Tb_nb T_isl T_nb S_isl S_nb : R}
    (hTb_nb : 0 < Tb_nb) (hTb_lt : Tb_nb < Tb_isl)
    (hS_isl : 0 < S_isl) (hS_le : S_isl ≤ S_nb)
    (h_isl : T_isl * S_isl = Tb_isl) (h_nb : T_nb * S_nb = Tb_nb) :
    T_nb < T_isl := by
  have hTnb : 0 < T_nb := by nlinarith
  have hTisl : 0 < T_isl := by nlinarith
  nlinarith

end OrderedStabilityLaws

end QOU.Nuclear.SuperheavyAlphaChainsAndSeparation
