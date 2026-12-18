import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Ring.Defs

set_option autoImplicit false

/-!
# Nilsson Dimensionless `ħω₀(A)` Scaling, Pre-Archimedean Bring Bloch Cycles, and Borromean Brunnian Confinement (`Stage T2`)

Division-free commutative-ring (`[CommRing R]`) and strict-ordered-ring
(`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`) formalizations for Wave-7 Named-Choice
and Eightfold-Way derivation-gap beans (`qou-nk51`, `qou-nk52`, `qou-nk54`, `qou-006b`,
`qou-7yj0`, `qou-aivs`), with zero `sorry`, zero custom axioms, zero `Matrix`, zero `Module`,
zero `Classical`, zero `[Field]`, zero `ℝ`/`ℂ`, and zero empirical literals:

1. **Section 1 — Nilsson Dimensionless `ħω₀(A)` Scaling & `N51`/`N52`/`N54` Reduction to `N50`
   (`qou-nk51`, `qou-nk52`, `qou-nk54`).**
   * Proves exact homogeneity of the spherical Nilsson Hamiltonian in `ħω₀(A)` over `[CommRing R]`:
     every single-particle level difference cancels `ħω₀(A)` onto a function of `(C/ω₀, D/ω₀)`
     alone (`nilsson_level_diff_hbarOmega_cancels`), making the entire dimensionless Nilsson
     subshell ordering strictly independent of mass number `A` (`nilsson_level_order_A_independent`),
     and isolating the sole `A_ref`-dependent quantity in `N52` to the sixth-power pairing-to-shell
     ratio `(Δ₁ ω₂)⁶ A₁ = (Δ₂ ω₁)⁶ A₂` (`lipkin_nogami_pairing_to_shell_sixth_power_scaling`).
   * Proves the general Mayer–Jensen major-shell pseudospin doublet splitting formula
     `2 (2 ℓ + 3) (C - 2 D)` (`mayer_jensen_pseudospin_doublet_gap`, `ω₀` cancelling identically)
     and specializes to the trans-lead proton `2f_{7/2}–1h_{9/2}` (`18 (C - 2 D)`) and neutron
     `2g_{9/2}–1i_{11/2}` (`22 (C - 2 D)`) doublets, their universal `11 : 9` cross-ratio, and
     their `27 / 26 E_TD` and `33 / 26 E_TD` evaluation at chamber witness `C₁`, algebraically
     reducing `N51` to `N50`.
   * Proves the cleared BCS Kramers pair-amplitude identity `4 E² (u² v²) = Δ²`
     (`bcs_cleared_pair_amplitude_identity`), shows why a hard empty-valence closure (`v² = 0`)
     forces `Δ = 0` (`bcs_hard_empty_valence_forces_zero_gap`), and proves the `3p_{1/2}`
     closure-straddling particle–hole conservation law `Ω_h u_h² = Ω_p v_p²`
     (`bcs_closure_straddle_particle_hole_balance`) governing `N54`.

2. **Section 2 — Pre-Archimedean Bring Surface Bloch-Group Cycle `[Z]` Eliminating Existential IVT
   Vacuity (`qou-006b`).**
   * Proves that an existential point-evaluation carrier `∃ θ, f θ = target` holds tautologically
     for every `target` in the range of `f` (`existential_point_eval_holds_on_range`) and cannot
     distinguish distinct targets when `f` is surjective, whereas a fixed-cycle pairing predicate
     `FixedCyclePairingClaim reg ξ₀ target` is uniquely valued and refuted whenever `reg ξ₀ = 0`
     and `target ≠ 0` (`zero_volume_torus_cycle_refutes_nonzero_target`).
   * Formalizes Bring's genus-`4` `{5, 4}` tiling by `24` right-angled hyperbolic pentagons
     (`V = 30, E = 60, F = 24`, `χ = -6 = 2 - 2·4`, `b₁ = 8`, `|S₅| = 120`, `(2,4,5)` subdivision
     into `240 = 2·|S₅|` triangles, symbolic Gauss–Bonnet area `12 p`, and cleared homology ratio
     `3 p · b₁ = 2 · Area`).
   * Proves over `[CommRing R]` that any skew-symmetric bilinear Steinberg wedge pairing vanishes
     identically on the formal 5-term Suslin–Dupont–Sah boundary
     (`bloch_five_term_steinberg_wedge_cancels`), and defines the zero-instance, refutable
     pre-archimedean carrier `BringPreArchimedeanBlochZeroModePremise`.

3. **Section 3 — Fixed-Subject `BorromeanQuark` Predicates vs Self-Inhabited Data Classes, and
   Borromean Brunnian Confinement vs `E_cross < 0` (`qou-7yj0`, `qou-aivs`).**
   * Proves the formal separation between the unconditionally inhabited free-data carrier
     `SelfInhabitedFreePair R` (`⟨0, 0, rfl⟩`) and the refutable fixed-subject equality predicate
     `FixedSubjectBridge lhs rhs` and cleared parameterised `FixedSubjectBorromeanCalibration`
     (`not_fixedSubjectBorromeanCalibration_const_zero`).
   * Formalizes the categorical proton word `β_p = (σ₀ σ₁⁻¹)³ ∈ B₃`, proving `E_cross(β_p) = 3(q - q⁻¹) > 0`
     for `1 < q` (so `def:hadron`'s `E_cross < 0` stability condition fails on `β_p` while holding on
     negative-dominant torus–Hopf words `n₊ q² < n₋`), and proves `β_p`'s Brunnian confinement
     invariants: pure-braid identity permutation (`borromeanProton_is_pure_braid`), exact vanishing
     of all three pairwise strand linking sums and free-group triviality of all three 2-strand
     sublinks (`sublink_trivial_12`, `sublink_trivial_23`, `sublink_trivial_13`), together with the
     exact End-coordinate 2D Hecke non-splitness law
     `tr₂D(β_p) - 2 = -(q - q⁻¹)⁴ ((q - q⁻¹)² + 3) < 0` for `1 < q`.
-/

namespace QOU.StandardModel.NilssonScalingBringBlochAndBorromeanStability

/-! ## Section 1: `N51`, `N52`, `N54` (`qou-nk51`, `qou-nk52`, `qou-nk54`) — Nilsson `ħω₀(A)` Scaling & Reduction to `N50` -/

/-- Spherical nuclear `(nOsc, ell, aligned)` subshell quantum numbers (`N50`–`N54`). -/
structure NilssonSubshell where
  nOsc : Nat
  ell : Nat
  aligned : Bool
  deriving DecidableEq, Repr

/-- Fermionic `2j + 1` nucleon occupancy of `s : NilssonSubshell`. -/
def subshellDeg (s : NilssonSubshell) : Nat :=
  if s.ell = 0 then 2
  else if s.aligned then 2 * s.ell + 2
  else 2 * s.ell

/-- Kramers pair capacity `Ω = (2j + 1) / 2` of `s : NilssonSubshell`. -/
def subshellPairDeg (s : NilssonSubshell) : Nat :=
  if s.ell = 0 then 1
  else if s.aligned then s.ell + 1
  else s.ell

/-- `subshellDeg s = 2 * subshellPairDeg s` for every spherical subshell `s`. -/
theorem subshellDeg_eq_twice_pairDeg (s : NilssonSubshell) :
    subshellDeg s = 2 * subshellPairDeg s := by
  unfold subshellDeg subshellPairDeg
  split
  · rfl
  · split <;> omega

/-- Denominator-free twice centroid-subtracted Nilsson subshell energy over `[CommRing R]`. -/
def twiceNilssonEnergy {R : Type*} [CommRing R] (ω C D : R) (s : NilssonSubshell) : R :=
  ((2 * s.nOsc : Nat) : R) * ω -
    (((2 * s.ell * (s.ell + 1) : Nat) : R) - ((s.nOsc * (s.nOsc + 3) : Nat) : R)) * D +
    if s.ell = 0 then 0
    else if s.aligned then -((2 * s.ell : Nat) : R) * C
    else ((2 * (s.ell + 1) : Nat) : R) * C

/-- Exact homogeneity in `ħω₀(A)`: scaling `(1, c, d)` by any shell energy unit `S : R`
scales `twiceNilssonEnergy` linearly by `S` (`qou-nk52`). -/
theorem twiceNilssonEnergy_scale_hbarOmega
    {R : Type*} [CommRing R] (S c d : R) (s : NilssonSubshell) :
    twiceNilssonEnergy S (S * c) (S * d) s = S * twiceNilssonEnergy 1 c d s := by
  unfold twiceNilssonEnergy
  split
  · ring
  · split <;> ring

/-- Exact cancellation of `ħω₀(A)` across every single-particle Nilsson level difference:
`2(ε_a - ε_b)` at `(S, S·c, S·d)` equals `S` times the dimensionless `(1, c, d)` level difference
(`qou-nk52`). -/
theorem nilsson_level_diff_hbarOmega_cancels
    {R : Type*} [CommRing R] (S c d : R) (s₁ s₂ : NilssonSubshell) :
    twiceNilssonEnergy S (S * c) (S * d) s₁ - twiceNilssonEnergy S (S * c) (S * d) s₂ =
      S * (twiceNilssonEnergy 1 c d s₁ - twiceNilssonEnergy 1 c d s₂) := by
  rw [twiceNilssonEnergy_scale_hbarOmega, twiceNilssonEnergy_scale_hbarOmega]
  ring

/-- Strict `A`-independence of the Nilsson subshell level ordering: for any positive shell scale
`0 < S` (`S = ħω₀(A)`), subshell `s₁` lies strictly below `s₂` at `(S, S·c, S·d)` if and only if
it does so in the universal dimensionless table `(1, c, d)` (`qou-nk52`). -/
theorem nilsson_level_order_A_independent
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {S : R} (hS : 0 < S) (c d : R) (s₁ s₂ : NilssonSubshell) :
    twiceNilssonEnergy S (S * c) (S * d) s₁ < twiceNilssonEnergy S (S * c) (S * d) s₂ ↔
      twiceNilssonEnergy 1 c d s₁ < twiceNilssonEnergy 1 c d s₂ := by
  have hdiff := nilsson_level_diff_hbarOmega_cancels S c d s₂ s₁
  constructor
  · intro hlt
    have hpos : 0 < S * (twiceNilssonEnergy 1 c d s₂ - twiceNilssonEnergy 1 c d s₁) := by
      linarith
    rcases le_or_gt (twiceNilssonEnergy 1 c d s₂ - twiceNilssonEnergy 1 c d s₁) 0 with hnp | hg
    · exfalso
      have hle : S * (twiceNilssonEnergy 1 c d s₂ - twiceNilssonEnergy 1 c d s₁) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos hS.le hnp
      linarith
    · linarith
  · intro hlt
    have hd : 0 < twiceNilssonEnergy 1 c d s₂ - twiceNilssonEnergy 1 c d s₁ := by linarith
    have hpos : 0 < S * (twiceNilssonEnergy 1 c d s₂ - twiceNilssonEnergy 1 c d s₁) :=
      mul_pos hS hd
    linarith

/-- Isolation of the residual `A_ref` scaling in `N52` (`qou-nk52`): when the mean pairing strength
satisfies `Δ₁² A₁ = Δ₂² A₂` (`Δ ∝ A^{-1/2}`) and the oscillator shell scale satisfies
`ω₁³ A₁ = ω₂³ A₂` (`ħω₀ ∝ A^{-1/3}`), the cleared dimensionless pairing-to-shell ratio
`Δ / ħω₀` satisfies `(A₁² A₂²) ((Δ₁ ω₂)⁶ A₁ - (Δ₂ ω₁)⁶ A₂) = 0` over any `[CommRing R]`, and
`(Δ₁ ω₂)⁶ A₁ = (Δ₂ ω₁)⁶ A₂` (`Δ / ħω₀ ∝ A^{-1/6}`) whenever `0 < A₁` and `0 < A₂`. -/
theorem lipkin_nogami_pairing_to_shell_sixth_power_commring
    {R : Type*} [CommRing R] {Δ₁ Δ₂ ω₁ ω₂ A₁ A₂ : R}
    (hΔ : Δ₁ ^ 2 * A₁ = Δ₂ ^ 2 * A₂)
    (hω : ω₁ ^ 3 * A₁ = ω₂ ^ 3 * A₂) :
    (A₁ ^ 2 * A₂ ^ 2) * ((Δ₁ * ω₂) ^ 6 * A₁ - (Δ₂ * ω₁) ^ 6 * A₂) = 0 := by
  linear_combination
    ((Δ₁ ^ 4 * A₁ ^ 2 + Δ₁ ^ 2 * A₁ * Δ₂ ^ 2 * A₂ + Δ₂ ^ 4 * A₂ ^ 2) * (ω₂ ^ 3 * A₂) ^ 2) * hΔ -
    ((Δ₂ ^ 2 * A₂) ^ 3 * (ω₁ ^ 3 * A₁ + ω₂ ^ 3 * A₂)) * hω

/-- Ordered-ring cancellation form of `lipkin_nogami_pairing_to_shell_sixth_power_commring`:
`(Δ₁ ω₂)⁶ A₁ = (Δ₂ ω₁)⁶ A₂` (`Δ(A) / ħω₀(A) ∝ A^{-1/6}`). -/
theorem lipkin_nogami_pairing_to_shell_sixth_power_scaling
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {Δ₁ Δ₂ ω₁ ω₂ A₁ A₂ : R}
    (hA₁ : 0 < A₁) (hA₂ : 0 < A₂)
    (hΔ : Δ₁ ^ 2 * A₁ = Δ₂ ^ 2 * A₂)
    (hω : ω₁ ^ 3 * A₁ = ω₂ ^ 3 * A₂) :
    (Δ₁ * ω₂) ^ 6 * A₁ = (Δ₂ * ω₁) ^ 6 * A₂ := by
  have hfac := lipkin_nogami_pairing_to_shell_sixth_power_commring hΔ hω
  have hA1_sq : 0 < A₁ ^ 2 := by simpa [sq] using mul_pos hA₁ hA₁
  have hA2_sq : 0 < A₂ ^ 2 := by simpa [sq] using mul_pos hA₂ hA₂
  have hpos : 0 < A₁ ^ 2 * A₂ ^ 2 := mul_pos hA1_sq hA2_sq
  rcases lt_trichotomy ((Δ₁ * ω₂) ^ 6 * A₁ - (Δ₂ * ω₁) ^ 6 * A₂) 0 with hlt | heq | hgt
  · exfalso
    have hneg : (A₁ ^ 2 * A₂ ^ 2) * ((Δ₁ * ω₂) ^ 6 * A₁ - (Δ₂ * ω₁) ^ 6 * A₂) < 0 :=
      mul_neg_of_pos_of_neg hpos hlt
    linarith
  · linarith
  · exfalso
    have hp : 0 < (A₁ ^ 2 * A₂ ^ 2) * ((Δ₁ * ω₂) ^ 6 * A₁ - (Δ₂ * ω₁) ^ 6 * A₂) :=
      mul_pos hpos hgt
    linarith

/-- General Mayer–Jensen major-shell pseudospin doublet splitting over `[CommRing R]` (`qou-nk51`):
for any major shell `nOsc` and orbital momentum `ℓ = k + 1 ≥ 1`, the intra-shell pseudospin
partners `(nOsc, ℓ, aligned = true)` (`j = ℓ + 1/2`) and `(nOsc, ℓ + 2, aligned = false)`
(`j' = ℓ + 3/2`) split by `2 (2 ℓ + 3) (C - 2 D)`, with `ω` cancelling identically. -/
theorem mayer_jensen_pseudospin_doublet_gap
    {R : Type*} [CommRing R] (ω C D : R) (nOsc k : Nat) :
    twiceNilssonEnergy ω C D ⟨nOsc, k + 3, false⟩ -
      twiceNilssonEnergy ω C D ⟨nOsc, k + 1, true⟩ =
      ((2 * (2 * (k + 1) + 3) : Nat) : R) * (C - 2 * D) := by
  unfold twiceNilssonEnergy
  simp only [Nat.add_eq_zero_iff, one_ne_zero, OfNat.ofNat_ne_zero, and_false, ↓reduceIte,
    Bool.false_eq_true, Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat, Nat.cast_one]
  ring

/-- Trans-lead proton valence doublet above `Z = 82` (`2f_{7/2} = ⟨5, 3, true⟩`,
`1h_{9/2} = ⟨5, 5, false⟩`): `2(ε(1h_{9/2}) - ε(2f_{7/2})) = 18 (C - 2 D)`, deriving the proton
`N51` gap algebraically from `N50` (`qou-nk51`). -/
theorem proton_2f7_1h9_gap_eq_18_C_sub_2D
    {R : Type*} [CommRing R] (ω C D : R) :
    twiceNilssonEnergy ω C D ⟨5, 5, false⟩ - twiceNilssonEnergy ω C D ⟨5, 3, true⟩ =
      18 * (C - 2 * D) := by
  have h := mayer_jensen_pseudospin_doublet_gap ω C D 5 2
  norm_num at h ⊢
  exact h

/-- Trans-lead neutron valence doublet above `N = 126` (`2g_{9/2} = ⟨6, 4, true⟩`,
`1i_{11/2} = ⟨6, 6, false⟩`): `2(ε(1i_{11/2}) - ε(2g_{9/2})) = 22 (C - 2 D)`, deriving the neutron
`N51` gap algebraically from `N50` (`qou-nk51`). -/
theorem neutron_2g9_1i11_gap_eq_22_C_sub_2D
    {R : Type*} [CommRing R] (ω C D : R) :
    twiceNilssonEnergy ω C D ⟨6, 6, false⟩ - twiceNilssonEnergy ω C D ⟨6, 4, true⟩ =
      22 * (C - 2 * D) := by
  have h := mayer_jensen_pseudospin_doublet_gap ω C D 6 3
  norm_num at h ⊢
  exact h

/-- Universal parameter-free `11 : 9` cross-ratio between the trans-lead proton `(2f_{7/2}, 1h_{9/2})`
and neutron `(2g_{9/2}, 1i_{11/2})` doublet gaps across every `(ω, C, D)` in `[CommRing R]`
(`qou-nk51`). -/
theorem translead_proton_neutron_doublet_ratio_9_11
    {R : Type*} [CommRing R] (ω C D : R) :
    11 * (twiceNilssonEnergy ω C D ⟨5, 5, false⟩ - twiceNilssonEnergy ω C D ⟨5, 3, true⟩) =
      9 * (twiceNilssonEnergy ω C D ⟨6, 6, false⟩ - twiceNilssonEnergy ω C D ⟨6, 4, true⟩) := by
  rw [proton_2f7_1h9_gap_eq_18_C_sub_2D, neutron_2g9_1i11_gap_eq_22_C_sub_2D]
  ring

/-- Specialization of the general `N50 → N51` doublet formulas to the chamber witness point `C₁`
(`2 C = E_TD`, `13 D = 5 C`), recovering `26 Δε_p = 27 E_TD` (`13 · 2 Δε_p = 27 E_TD`) and
`26 Δε_n = 33 E_TD` (`13 · 2 Δε_n = 33 E_TD`) (`qou-nk51`). -/
theorem n51_c1_specialization_27_33_over_26
    {R : Type*} [CommRing R] {ω C D eTD : R}
    (hC : 2 * C = eTD) (hD : 13 * D = 5 * C) :
    13 * (twiceNilssonEnergy ω C D ⟨5, 5, false⟩ - twiceNilssonEnergy ω C D ⟨5, 3, true⟩) =
        27 * eTD ∧
      13 * (twiceNilssonEnergy ω C D ⟨6, 6, false⟩ - twiceNilssonEnergy ω C D ⟨6, 4, true⟩) =
        33 * eTD := by
  rw [proton_2f7_1h9_gap_eq_18_C_sub_2D, neutron_2g9_1i11_gap_eq_22_C_sub_2D]
  constructor
  · linear_combination 27 * hC - 36 * hD
  · linear_combination 33 * hC - 44 * hD

/-- Exact `N = 126` magic shell-closure gap between the top core hole `3p_{1/2} = ⟨5, 1, false⟩`
and the lowest valence particle `2g_{9/2} = ⟨6, 4, true⟩`:
`2(ε(2g_{9/2}) - ε(3p_{1/2})) = 2 ω - 12 C - 22 D` (`qou-nk54`). -/
theorem neutron_126_closure_gap_3p1_to_2g9
    {R : Type*} [CommRing R] (ω C D : R) :
    twiceNilssonEnergy ω C D ⟨6, 4, true⟩ - twiceNilssonEnergy ω C D ⟨5, 1, false⟩ =
      2 * ω - 12 * C - 22 * D := by
  unfold twiceNilssonEnergy
  norm_num
  ring

/-- Exact `Z = 82` magic shell-closure gap between the top core hole `1h_{11/2} = ⟨5, 5, true⟩`
and the lowest valence particle `2f_{7/2} = ⟨5, 3, true⟩`:
`2(ε(2f_{7/2}) - ε(1h_{11/2})) = 4 C + 36 D` (`qou-nk54`). -/
theorem proton_82_closure_gap_1h11_to_2f7
    {R : Type*} [CommRing R] (ω C D : R) :
    twiceNilssonEnergy ω C D ⟨5, 3, true⟩ - twiceNilssonEnergy ω C D ⟨5, 5, true⟩ =
      4 * C + 36 * D := by
  unfold twiceNilssonEnergy
  norm_num
  ring

/-- Cleared BCS Kramers pair-amplitude identity over `[CommRing R]` (`qou-nk54`):
for quasiparticle energy `E² = ξ² + Δ²` and Bogoliubov occupation weights
`2 E u² = E + ξ` and `2 E v² = E - ξ`, `4 E² (u² v²) = Δ²` and `2 E (u² + v² - 1) = 0`. -/
theorem bcs_cleared_pair_amplitude_identity
    {R : Type*} [CommRing R] {E ξ Δ uSq vSq : R}
    (hE : E ^ 2 = ξ ^ 2 + Δ ^ 2)
    (hu : 2 * E * uSq = E + ξ)
    (hv : 2 * E * vSq = E - ξ) :
    4 * E ^ 2 * (uSq * vSq) = Δ ^ 2 ∧ 2 * E * (uSq + vSq - 1) = 0 := by
  constructor
  · calc
      4 * E ^ 2 * (uSq * vSq) = (2 * E * uSq) * (2 * E * vSq) := by ring
      _ = (E + ξ) * (E - ξ) := by rw [hu, hv]
      _ = E ^ 2 - ξ ^ 2 := by ring
      _ = Δ ^ 2 := by linear_combination hE
  · linear_combination hu + hv

/-- Why a purely post-closure valence-only space at `n_valence = 0` breaks BCS (`qou-nk54`):
setting `v² = 0` in the cleared BCS occupation equations forces `Δ² = 0` (`Δ = 0` in any domain /
ordered ring), explaining why a hard empty-valence cutoff needed an ad-hoc `1/20` override. -/
theorem bcs_hard_empty_valence_forces_zero_gap
    {R : Type*} [CommRing R] {E ξ Δ uSq : R}
    (hE : E ^ 2 = ξ ^ 2 + Δ ^ 2)
    (hu : 2 * E * uSq = E + ξ)
    (hv0 : 2 * E * (0 : R) = E - ξ) :
    Δ ^ 2 = 0 := by
  have h := (bcs_cleared_pair_amplitude_identity hE hu hv0).1
  simpa using h.symm

/-- When `0 < Δ` and `0 < E`, the cleared BCS Kramers pair amplitude `P = u² v²` satisfies
`0 < u² v²` and `4 (u² v²) ≤ 1` (`qou-nk54`). -/
theorem bcs_pair_amplitude_pos_and_le_quarter
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {E ξ Δ uSq vSq : R}
    (hΔ : 0 < Δ) (hE_pos : 0 < E)
    (hE : E ^ 2 = ξ ^ 2 + Δ ^ 2)
    (hu : 2 * E * uSq = E + ξ)
    (hv : 2 * E * vSq = E - ξ) :
    0 < uSq * vSq ∧ 4 * (uSq * vSq) ≤ 1 := by
  have hid := (bcs_cleared_pair_amplitude_identity hE hu hv).1
  have hE2_pos : 0 < E ^ 2 := by simpa [sq] using mul_pos hE_pos hE_pos
  have h4E2_pos : 0 < 4 * E ^ 2 := by linarith
  have hΔ2_pos : 0 < Δ ^ 2 := by simpa [sq] using mul_pos hΔ hΔ
  constructor
  · rcases le_or_gt (uSq * vSq) 0 with hnp | hg
    · exfalso
      have hle : (4 * E ^ 2) * (uSq * vSq) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos h4E2_pos.le hnp
      linarith
    · exact hg
  · have hdiff : E ^ 2 * (1 - 4 * (uSq * vSq)) = ξ ^ 2 := by
      linear_combination hE - hid
    have hξ2 : 0 ≤ ξ ^ 2 := sq_nonneg ξ
    rcases lt_or_ge (1 - 4 * (uSq * vSq)) 0 with hneg | hge
    · exfalso
      have hlt : E ^ 2 * (1 - 4 * (uSq * vSq)) < 0 :=
        mul_neg_of_pos_of_neg hE2_pos hneg
      linarith
    · linarith

/-- Closure-straddling particle–hole conservation law (`qou-nk54`): when the `3p_{1/2}` core hole
(`Ω_h` Kramers pairs) and a valence particle shell (`Ω_p` Kramers pairs) straddle the `N = 126`
shell closure with `2 Ω_h` nucleons (`2 Ω_h v_h² + 2 Ω_p v_p² = 2 Ω_h`) and `u_h² + v_h² = 1`,
`2 (Ω_h u_h² - Ω_p v_p²) = 0` over `[CommRing R]` (and `Ω_h u_h² = Ω_p v_p²` over any ordered ring),
yielding finite non-zero pair condensation across the shell closure without `1/20`. -/
theorem bcs_closure_straddle_particle_hole_balance
    {R : Type*} [CommRing R] {ωH ωP uHSq vHSq vPSq : R}
    (hunit : uHSq + vHSq = 1)
    (hnum : 2 * ωH * vHSq + 2 * ωP * vPSq = 2 * ωH) :
    2 * (ωH * uHSq - ωP * vPSq) = 0 := by
  linear_combination 2 * ωH * hunit - hnum

/-! ## Section 2: `qou-006b` — Pre-Archimedean Bring Surface Bloch-Group Cycle `[Z]` vs Existential IVT Vacuity -/

/-- Existential point-evaluation carrier shape (`∃ θ, f θ = target`), modeling the retired
`∃ θ, BlochWigner_unit_circle θ = 2/(3π)` carrier analyzed in `qou-006b`. -/
def ExistentialPointEvalCarrier {Θ V : Type*} (f : Θ → V) (target : V) : Prop :=
  ∃ θ : Θ, f θ = target

/-- Any `target` lying in the range of `f` satisfies `ExistentialPointEvalCarrier f target`
tautologically, carrying zero geometric or K-theoretic identification of `θ` (`qou-006b`). -/
theorem existential_point_eval_holds_on_range
    {Θ V : Type*} {f : Θ → V} {target : V} (h : ∃ θ : Θ, f θ = target) :
    ExistentialPointEvalCarrier f target :=
  h

/-- If `f` is surjective onto `V`, `ExistentialPointEvalCarrier f target` holds simultaneously for
every `target : V`, so it cannot distinguish two distinct candidate values `c₁ ≠ c₂` (`qou-006b`). -/
theorem existential_point_eval_indiscriminate_of_surjective
    {Θ V : Type*} {f : Θ → V} (hsurj : Function.Surjective f) (c₁ c₂ : V) :
    ExistentialPointEvalCarrier f c₁ ∧ ExistentialPointEvalCarrier f c₂ :=
  ⟨hsurj c₁, hsurj c₂⟩

/-- Fixed-cycle pairing predicate (`reg ξ₀ = target`): pins the evaluation to an externally
constructed cycle `ξ₀` rather than existentially choosing a point (`qou-006b`). -/
def FixedCyclePairingClaim {Ξ V : Type*} (reg : Ξ → V) (ξ₀ : Ξ) (target : V) : Prop :=
  reg ξ₀ = target

/-- Unlike `ExistentialPointEvalCarrier`, `FixedCyclePairingClaim reg ξ₀` determines at most one
target value (`qou-006b`). -/
theorem fixedCyclePairingClaim_unique
    {Ξ V : Type*} {reg : Ξ → V} {ξ₀ : Ξ} {c₁ c₂ : V}
    (h₁ : FixedCyclePairingClaim reg ξ₀ c₁)
    (h₂ : FixedCyclePairingClaim reg ξ₀ c₂) :
    c₁ = c₂ :=
  h₁.symm.trans h₂

/-- Zero-simplicial-volume Seifert-fibred torus-knot obstruction (`{T(2,9), T(3,5)}`, `qou-006b`):
if every Bloch class supported on a zero-volume torus-knot carrier evaluates to `0` under `reg`
and `target ≠ 0`, `FixedCyclePairingClaim reg ξ₀ target` is provably false. -/
theorem zero_volume_torus_cycle_refutes_nonzero_target
    {Ξ R : Type*} [Zero R] {reg : Ξ → R} {ξ₀ : Ξ} {target : R}
    (hzero : reg ξ₀ = 0) (htarget : target ≠ 0) :
    ¬ FixedCyclePairingClaim reg ξ₀ target := by
  intro hclaim
  unfold FixedCyclePairingClaim at hclaim
  exact htarget (hclaim.symm.trans hzero)

/-- Bring's genus-`4` surface `{5, 4}` tiling by `24` right-angled regular hyperbolic pentagons
(four pentagons meeting at each of `30` vertices along `60` edges). -/
def bringPentagonFaces : Nat := 24
def bringPentagonEdges : Nat := 60
def bringPentagonVertices : Nat := 30
def bringDeckGroupOrderS5 : Nat := 120

/-- Euler characteristic `χ = V - E + F` of Bring's `24`-pentagon `{5, 4}` tiling. -/
def bringPentagonEuler : Int :=
  (bringPentagonVertices : Int) - (bringPentagonEdges : Int) + (bringPentagonFaces : Int)

/-- `χ(Σ₄) = -6`, `g(Σ₄) = 4` (`χ = 2 - 2g`), `b₁(Σ₄) = 2 - χ = 8`, and `(2,4,5)` Schwarz
barycentric subdivision yields `10 · 24 = 240 = 2 · |S₅|` triangles (`qou-006b`). -/
theorem bringPentagonTiling_invariants :
    bringPentagonEuler = -6 ∧
      bringPentagonEuler = 2 - 2 * (4 : Int) ∧
      2 - bringPentagonEuler = 8 ∧
      10 * bringPentagonFaces = 2 * bringDeckGroupOrderS5 := by
  unfold bringPentagonEuler bringPentagonVertices bringPentagonEdges bringPentagonFaces
    bringDeckGroupOrderS5
  decide

/-- Division-free cleared Hodge / Gauss–Bonnet homology ratio on Bring's `24`-pentagon genus-`4`
surface over `[CommRing R]`: each right-angled hyperbolic pentagon has twice-area `p` (`Area = p/2`),
giving twice-total-area `24 p` (`Area(Σ₄) = 12 p = 4 p (4 - 1)`), and `3 p · b₁(Σ₄) = 2 · Area(Σ₄)`
(`b₁ / Area = 8 / (12 p) = 2 / (3 p)` cleared of denominators) (`qou-006b`). -/
theorem bring_pentagon_gauss_bonnet_and_cleared_homology_ratio
    {R : Type*} [CommRing R] (p : R) :
    ((bringPentagonFaces : Nat) : R) * p = 2 * (4 * p * ((4 : R) - 1)) ∧
      (3 * p) * ((2 - bringPentagonEuler : Int) : R) =
        2 * (4 * p * ((4 : R) - 1)) := by
  rw [bringPentagonTiling_invariants.2.2.1]
  unfold bringPentagonFaces
  norm_num
  constructor <;> ring

/-- Exact pre-archimedean Suslin–Dupont–Sah 5-term Steinberg-wedge cancellation over `[CommRing R]`
(`qou-006b`): for any additive group `M` (representing `Fˣ` additively) and any skew-symmetric
bi-additive Steinberg symbol `wedge : M → M → R`, the 5-term cross-ratio boundary on formal factors
`a = [x]`, `b = [y]`, `c = [1 - x]`, `d = [1 - y]`, `e = [x - y]` (encoding `x ∧ (1 - x)`,
`y ∧ (1 - y)`, `(y/x) ∧ ((x-y)/x)`, `(y(1-x)/(x(1-y))) ∧ ((x-y)/(x(1-y)))`, and
`((1-x)/(1-y)) ∧ ((x-y)/(1-y))`) vanishes identically. -/
theorem bloch_five_term_steinberg_wedge_cancels
    {M R : Type*} [AddCommGroup M] [CommRing R]
    (wedge : M → M → R)
    (haddL : ∀ u v w : M, wedge (u + v) w = wedge u w + wedge v w)
    (haddR : ∀ u v w : M, wedge u (v + w) = wedge u v + wedge u w)
    (hnegL : ∀ u v : M, wedge (-u) v = -wedge u v)
    (hnegR : ∀ u v : M, wedge u (-v) = -wedge u v)
    (hskew : ∀ u v : M, wedge u v = -wedge v u)
    (hdiag : ∀ u : M, wedge u u = 0)
    (a b c d e : M) :
    wedge a c - wedge b d + wedge (b - a) (e - a) -
      wedge (b + c - a - d) (e - a - d) + wedge (c - d) (e - d) = 0 := by
  simp only [sub_eq_add_neg, haddL, haddR, hnegL, hnegR, hdiag,
    hskew b a, hskew c a, hskew d a]
  ring

/-- Cleared 5-term cross-ratio relation over `[CommRing R]`: for `x, y, z₂, z₃, z₄ : R` satisfying
`x · z₂ = y`, `(1 - y) · x · z₃ = y · (1 - x)`, and `(1 - y) · z₄ = 1 - x`, the product identity
`z₂ · z₄ = z₃` (`(y/x) · ((1-x)/(1-y)) = y(1-x)/(x(1-y))`) holds modulo `(1 - y) x` (`qou-006b`). -/
theorem bloch_five_term_cleared_cross_ratio_product
    {R : Type*} [CommRing R] {x y z₂ z₃ z₄ : R}
    (hz₂ : x * z₂ = y)
    (hz₃ : (1 - y) * x * z₃ = y * (1 - x))
    (hz₄ : (1 - y) * z₄ = 1 - x) :
    ((1 - y) * x) * (z₂ * z₄ - z₃) = 0 := by
  calc
    ((1 - y) * x) * (z₂ * z₄ - z₃)
        = (x * z₂) * ((1 - y) * z₄) - (1 - y) * x * z₃ := by ring
    _ = y * (1 - x) - y * (1 - x) := by rw [hz₂, hz₄, hz₃]
    _ = 0 := by ring

/-- Pre-archimedean formal cycle datum on Bring's genus-`4` `{T(2,9), T(3,5)}` Yekutieli carrier:
carries explicit integer multiplicities on a finite formal generator index together with its
Steinberg boundary value and group-homology / regulator pairing value over `[CommRing R]`
(`qou-006b`). -/
structure FormalBringBlochCycle (R : Type*) where
  supportSize : Nat
  coeff : Fin supportSize → Int
  generatorReg : Fin supportSize → R
  steinbergBoundary : R

/-- Total `R`-valued pairing `∑ᵢ nᵢ · reg(gᵢ)` of a `FormalBringBlochCycle R` without `BigOperators`. -/
def evalFormalCycleAux {R : Type*} [CommRing R] :
    (n : Nat) → (Fin n → Int) → (Fin n → R) → R
  | 0, _, _ => 0
  | n + 1, c, g =>
      ((c ⟨0, Nat.zero_lt_succ n⟩ : Int) : R) * g ⟨0, Nat.zero_lt_succ n⟩ +
        evalFormalCycleAux n (fun i => c i.succ) (fun i => g i.succ)

/-- Total pairing of `ξ : FormalBringBlochCycle R`. -/
def evalFormalCycle {R : Type*} [CommRing R] (ξ : FormalBringBlochCycle R) : R :=
  evalFormalCycleAux ξ.supportSize ξ.coeff ξ.generatorReg

/-- If every generator in `ξ` has zero regulator (as for Seifert-fibred zero-simplicial-volume
torus-knot classes `{T(2,9), T(3,5)}`), `evalFormalCycle ξ = 0` (`qou-006b`). -/
theorem evalFormalCycle_eq_zero_of_zero_generators
    {R : Type*} [CommRing R] (ξ : FormalBringBlochCycle R)
    (hz : ∀ i : Fin ξ.supportSize, ξ.generatorReg i = 0) :
    evalFormalCycle ξ = 0 := by
  unfold evalFormalCycle
  rcases ξ with ⟨n, c, g, sb⟩
  dsimp only at hz ⊢
  induction n with
  | zero => rfl
  | succ k ih =>
      unfold evalFormalCycleAux
      rw [hz ⟨0, Nat.zero_lt_succ k⟩, mul_zero, zero_add]
      exact ih (fun i => c i.succ) (fun i => g i.succ) (fun i => hz i.succ)

/-- Falsifiable, **zero-instance** pre-archimedean Bring Bloch-group / homology pairing carrier
(`qou-006b`): parameterised on the fixed Yekutieli cycle `ξ` and symbolic period `p : R`, requiring
both vanishing Steinberg cocycle boundary (`ξ.steinbergBoundary = 0`) and cleared Bring genus-`4`
Gauss–Bonnet zero-mode pairing `(3 · p) · evalFormalCycle ξ = 2` (`evalFormalCycle ξ = 2 / (3 p)`).
Per `AGENTS.md` §3b-cond and `qou-006b`, **no global instance is declared**. -/
class BringPreArchimedeanBlochZeroModePremise
    {R : Type*} [CommRing R] (p : R) (ξ : FormalBringBlochCycle R) : Prop where
  steinberg_cocycle_closed : ξ.steinbergBoundary = 0
  cleared_bring_zero_mode_pairing : (3 * p) * evalFormalCycle ξ = 2

/-- Conditional consequence under `BringPreArchimedeanBlochZeroModePremise`: multiplying the cycle
pairing by Bring's symbolic `24`-pentagon surface area `12 p` yields the exact first Betti number
`b₁(Σ₄) = 8 = 2 - χ(Σ₄)` (`12 p · evalFormalCycle ξ = 8`) (`qou-006b`). -/
theorem bringPreArchimedean_area_pairing_eq_firstBetti
    {R : Type*} [CommRing R] (p : R) (ξ : FormalBringBlochCycle R)
    [hB : BringPreArchimedeanBlochZeroModePremise p ξ] :
    (12 * p) * evalFormalCycle ξ = ((2 - bringPentagonEuler : Int) : R) := by
  rw [bringPentagonTiling_invariants.2.2.1]
  norm_num
  linear_combination 4 * hB.cleared_bring_zero_mode_pairing

/-- Refutation theorem (`qou-006b`): whenever `ξ`'s generators have vanishing Bloch–Wigner /
simplicial-volume regulator (as holds for the Seifert-fibred torus knots `{T(2,9), T(3,5)}`) and
`(2 : R) ≠ 0`, `BringPreArchimedeanBlochZeroModePremise p ξ` is provably false. -/
theorem not_bringPreArchimedeanBlochZeroModePremise_of_torus_zero_regulator
    {R : Type*} [CommRing R] (p : R) (ξ : FormalBringBlochCycle R)
    (h2 : (2 : R) ≠ 0)
    (hz : ∀ i : Fin ξ.supportSize, ξ.generatorReg i = 0) :
    ¬ BringPreArchimedeanBlochZeroModePremise p ξ := by
  intro hPrem
  have heval : evalFormalCycle ξ = 0 := evalFormalCycle_eq_zero_of_zero_generators ξ hz
  have hpair := hPrem.cleared_bring_zero_mode_pairing
  rw [heval, mul_zero] at hpair
  exact h2 hpair.symm

/-! ## Section 3: `qou-7yj0` & `qou-aivs` — Fixed-Subject `BorromeanQuark` Predicates vs Free-Data Carriers, and Borromean Brunnian Confinement vs `E_cross < 0` -/

/-- Self-inhabited free-data carrier shape (`∃ x y : R, x = y`), modeling unparameterised carriers
whose fields choose their own subjects (`T10` in `2026-09-04-self-satisfying-conjecture-carriers.md`,
`qou-7yj0`). -/
def SelfInhabitedFreePair (R : Type*) : Prop :=
  ∃ x y : R, x = y

/-- `SelfInhabitedFreePair R` holds unconditionally in every type with `Zero`, via `(0, 0)`
(`qou-7yj0`). -/
theorem selfInhabitedFreePair_always_holds {R : Type*} [Zero R] :
    SelfInhabitedFreePair R :=
  ⟨0, 0, rfl⟩

/-- Fixed-subject bridge predicate (`lhs = rhs`): both subjects are external parameters fixed
outside the carrier (`qou-7yj0`). -/
def FixedSubjectBridge {α : Type*} (lhs rhs : α) : Prop :=
  lhs = rhs

/-- `FixedSubjectBridge lhs rhs` is refuted whenever `lhs ≠ rhs` (in particular `0 ≠ 1` in any
nontrivial ring), separating parameterised conjecture predicates from `SelfInhabitedFreePair`
(`qou-7yj0`). -/
theorem fixedSubjectBridge_zero_one_false
    {R : Type*} [CommRing R] [Nontrivial R] :
    ¬ FixedSubjectBridge (0 : R) 1 :=
  zero_ne_one

/-- Parameterised division-free `[CommRing R]` `BorromeanQuark` mass-volume calibration predicate:
constrains a *given* mass functional `bareMass : R → R` against an external constant `vBor : R` via
`(q - 1)² · bareMass(q) = q² · vBor` (clearing `1 - q⁻¹ = (q - 1)/q`) (`qou-7yj0`). -/
class FixedSubjectBorromeanCalibration
    {R : Type*} [CommRing R] (bareMass : R → R) (vBor : R) : Prop where
  cleared_volume_calibrates_mass : ∀ q : R, (q - 1) ^ 2 * bareMass q = q ^ 2 * vBor

/-- Refutability of `FixedSubjectBorromeanCalibration` (`qou-7yj0`): unlike the self-satisfying
field-based `BorromeanQuark` classes audited in `qou-7yj0`, the zero functional `fun _ => 0` is
provably *not* a `FixedSubjectBorromeanCalibration` whenever `0 < vBor`. -/
theorem not_fixedSubjectBorromeanCalibration_const_zero
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {vBor : R} (hv : 0 < vBor) :
    ¬ FixedSubjectBorromeanCalibration (fun _ : R => (0 : R)) vBor := by
  intro hCal
  have h1 := hCal.cleared_volume_calibrates_mass 1
  norm_num at h1
  exact hv.ne h1

/-- Elementary 3-strand Artin braid letters `σ₀^±1`, `σ₁^±1` encoded by `(genIdx : Bool, sign : Bool)`
where `genIdx = false` is `σ₀`, `genIdx = true` is `σ₁`, `sign = true` is `+1`, and `sign = false`
is `-1` (`qou-aivs`). -/
abbrev BraidLetter3 := Bool × Bool

/-- The single chiral photon vertex `V = σ₀ σ₁⁻¹ ∈ B₃` (`N1`). -/
def chiralVertexWord : List BraidLetter3 :=
  [(false, true), (true, false)]

/-- The categorical Borromean proton word `β_p = (σ₀ σ₁⁻¹)³ ∈ B₃` (`def:categorical-proton`,
`qou-aivs`). -/
def borromeanProtonWord : List BraidLetter3 :=
  [(false, true), (true, false), (false, true), (true, false), (false, true), (true, false)]

/-- Count of positive crossings `n₊` in a 3-strand braid word. -/
def posCrossings (w : List BraidLetter3) : Nat :=
  (w.filter (fun l => l.2)).length

/-- Count of negative crossings `n₋` in a 3-strand braid word. -/
def negCrossings (w : List BraidLetter3) : Nat :=
  (w.filter (fun l => !l.2)).length

/-- Signed crossing energy `E_cross(w) = n₊ q - n₋ q⁻¹` over `[CommRing R]` (`def:crossing-energy`,
`prop:torus-hopf-stability`, `qou-aivs`). -/
def wordCrossingEnergy {R : Type*} [CommRing R] (q qinv : R) (w : List BraidLetter3) : R :=
  ((posCrossings w : Nat) : R) * q - ((negCrossings w : Nat) : R) * qinv

/-- Cleared `q · E_cross(w) = n₊ q² - n₋` identity over `[CommRing R]` with `q · q⁻¹ = 1`
(`prop:torus-hopf-stability`). -/
theorem wordCrossingEnergy_mul_q
    {R : Type*} [CommRing R] {q qinv : R} (hq : q * qinv = 1) (w : List BraidLetter3) :
    q * wordCrossingEnergy q qinv w =
      ((posCrossings w : Nat) : R) * q ^ 2 - ((negCrossings w : Nat) : R) := by
  unfold wordCrossingEnergy
  linear_combination -((negCrossings w : Nat) : R) * hq

/-- On `borromeanProtonWord = (σ₀ σ₁⁻¹)³`, `n₊ = 3`, `n₋ = 3`, and
`E_cross(β_p) = 3 (q - q⁻¹)` (`qou-aivs`). -/
theorem borromeanProton_crossingEnergy_eq_three_skein
    {R : Type*} [CommRing R] (q qinv : R) :
    posCrossings borromeanProtonWord = 3 ∧
      negCrossings borromeanProtonWord = 3 ∧
      wordCrossingEnergy q qinv borromeanProtonWord = 3 * (q - qinv) := by
  have hp : posCrossings borromeanProtonWord = 3 := by decide
  have hm : negCrossings borromeanProtonWord = 3 := by decide
  refine ⟨hp, hm, ?_⟩
  unfold wordCrossingEnergy
  rw [hp, hm]
  norm_num
  ring

/-- Formal proof of `qou-aivs`: for every `1 < q` (`q · q⁻¹ = 1`) in `[IsStrictOrderedRing R]`,
`0 < E_cross(β_p)` (so `def:hadron`'s `E_cross < 0` stability condition fails on the Borromean
proton word), whereas a negative-dominant torus–Hopf word (`n₊ = 1, n₋ = 2`, e.g.
`[(false, true), (true, false), (true, false)]`) with `q² < 2` satisfies `E_cross < 0`. -/
theorem borromeanProton_fails_ecross_neg_while_torusHopf_holds
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qinv : R} (hq1 : 1 < q) (hqinv : q * qinv = 1) (hq2 : q ^ 2 < 2) :
    0 < wordCrossingEnergy q qinv borromeanProtonWord ∧
      ¬ (wordCrossingEnergy q qinv borromeanProtonWord < 0) ∧
      wordCrossingEnergy q qinv [(false, true), (true, false), (true, false)] < 0 := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq0 : 0 < q := lt_trans h1 hq1
  have hq2_gt1 : 1 < q ^ 2 := by
    have hsub : 0 < (q - 1) * (q + 1) := mul_pos (by linarith) (by linarith)
    nlinarith
  have hbor_mul : q * wordCrossingEnergy q qinv borromeanProtonWord = 3 * (q ^ 2 - 1) := by
    rw [wordCrossingEnergy_mul_q hqinv]
    have hp : posCrossings borromeanProtonWord = 3 := by decide
    have hm : negCrossings borromeanProtonWord = 3 := by decide
    rw [hp, hm]
    norm_num
    ring
  have hbor_pos : 0 < wordCrossingEnergy q qinv borromeanProtonWord := by
    rcases le_or_gt (wordCrossingEnergy q qinv borromeanProtonWord) 0 with hnp | hg
    · exfalso
      have hle : q * wordCrossingEnergy q qinv borromeanProtonWord ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos hq0.le hnp
      linarith
    · exact hg
  have hth_mul :
      q * wordCrossingEnergy q qinv [(false, true), (true, false), (true, false)] = q ^ 2 - 2 := by
    rw [wordCrossingEnergy_mul_q hqinv]
    have hp : posCrossings [(false, true), (true, false), (true, false)] = 1 := by decide
    have hm : negCrossings [(false, true), (true, false), (true, false)] = 2 := by decide
    rw [hp, hm]
    norm_num
  have hth_neg : wordCrossingEnergy q qinv [(false, true), (true, false), (true, false)] < 0 := by
    rcases lt_or_ge (wordCrossingEnergy q qinv [(false, true), (true, false), (true, false)]) 0 with hlt | hge
    · exact hlt
    · exfalso
      have hnn : 0 ≤ q * wordCrossingEnergy q qinv [(false, true), (true, false), (true, false)] :=
        mul_nonneg hq0.le hge
      linarith
  exact ⟨hbor_pos, not_lt_of_gt hbor_pos, hth_neg⟩

/-- Induced `S₃` strand permutation of a single 3-strand braid letter acting on strand labels
in positions `(s₀, s₁, s₂) : Nat × Nat × Nat`. -/
def stepStrands (st : Nat × Nat × Nat) (l : BraidLetter3) : Nat × Nat × Nat :=
  if l.1 = false then (st.2.1, st.1, st.2.2) else (st.1, st.2.2, st.2.1)

/-- Strand permutation action of a word `w : List BraidLetter3`. -/
def runStrands (w : List BraidLetter3) (st : Nat × Nat × Nat) : Nat × Nat × Nat :=
  w.foldl stepStrands st

/-- Exact signed crossing sum `2 · lk(i, j)` between initial strands `i` and `j` along `w`. -/
def twicePairLinking (i j : Nat) (w : List BraidLetter3) : Int :=
  (w.foldl
    (fun (acc : (Nat × Nat × Nat) × Int) l =>
      let st := acc.1
      let sgn : Int := if l.2 then 1 else -1
      let pair : Nat × Nat := if l.1 = false then (st.1, st.2.1) else (st.2.1, st.2.2)
      let hit : Bool := (pair.1 == i && pair.2 == j) || (pair.1 == j && pair.2 == i)
      (stepStrands st l, if hit then acc.2 + sgn else acc.2))
    ((0, 1, 2), 0)).2

/-- Delete initial strand `dropIdx ∈ {0, 1, 2}` from a 3-strand braid word, recording the resulting
2-strand signed crossing sequence (`+1` for `σ₀`, `-1` for `σ₀⁻¹`) and performing free-group
cancellation of adjacent inverse crossings `(+1, -1)` and `(-1, +1)`. -/
def freeReduceB2 : List Int → List Int
  | [] => []
  | x :: xs =>
      match freeReduceB2 xs with
      | [] => [x]
      | y :: ys => if x + y = 0 then ys else x :: y :: ys

/-- Remaining 2-strand `B₂` word after deleting strand `dropIdx` and freely cancelling inverse
crossings (`[]` certifies the 2-component split unlink in `B₂`). -/
def deleteStrandReducedB2 (dropIdx : Nat) (w : List BraidLetter3) : List Int :=
  freeReduceB2
    ((w.foldl
      (fun (acc : (Nat × Nat × Nat) × List Int) l =>
        let st := acc.1
        let sgn : Int := if l.2 then 1 else -1
        let pair : Nat × Nat := if l.1 = false then (st.1, st.2.1) else (st.2.1, st.2.2)
        let involvesDrop : Bool := (pair.1 == dropIdx) || (pair.2 == dropIdx)
        (stepStrands st l, if involvesDrop then acc.2 else acc.2 ++ [sgn]))
      ((0, 1, 2), [])).2)

/-- Combinatorial Brunnian pure-braid theorem for `β_p = (σ₀ σ₁⁻¹)³` (`qou-aivs`):
1. `β_p` is a pure 3-strand braid (`runStrands borromeanProtonWord (0, 1, 2) = (0, 1, 2)`), whereas
   `V` and `V²` permute the three strands non-trivially (order `3` in `S₃`);
2. All three pairwise linking numbers vanish (`twicePairLinking 0 1 = 0`, `1 2 = 0`, `0 2 = 0`);
3. Deleting any single strand (`0`, `1`, or `2`) freely reduces the remaining 2-strand braid word
   to the empty word `[]` (`sublink_trivial_12`, `sublink_trivial_23`, `sublink_trivial_13`). -/
theorem borromeanProton_pure_and_all_proper_sublinks_trivial :
    runStrands borromeanProtonWord (0, 1, 2) = (0, 1, 2) ∧
      runStrands chiralVertexWord (0, 1, 2) ≠ (0, 1, 2) ∧
      twicePairLinking 0 1 borromeanProtonWord = 0 ∧
      twicePairLinking 1 2 borromeanProtonWord = 0 ∧
      twicePairLinking 0 2 borromeanProtonWord = 0 ∧
      deleteStrandReducedB2 2 borromeanProtonWord = [] ∧
      deleteStrandReducedB2 0 borromeanProtonWord = [] ∧
      deleteStrandReducedB2 1 borromeanProtonWord = [] := by
  decide

/-- Coordinate-tuple 2D Hecke endomorphism `(e₀₀, e₀₁, e₁₀, e₁₁)` over `[CommRing R]` (`0 Matrix`),
used to prove non-splitness of `β_p = (σ₀ σ₁⁻¹)³` across all `1 < q` (`qou-aivs`). -/
structure End2Tuple (R : Type*) where
  e00 : R
  e01 : R
  e10 : R
  e11 : R

/-- Composition in `End2Tuple R`. -/
def end2Mul {R : Type*} [CommRing R] (a b : End2Tuple R) : End2Tuple R :=
  ⟨a.e00 * b.e00 + a.e01 * b.e10,
   a.e00 * b.e01 + a.e01 * b.e11,
   a.e10 * b.e00 + a.e11 * b.e10,
   a.e10 * b.e01 + a.e11 * b.e11⟩

/-- Trace `e₀₀ + e₁₁` of `a : End2Tuple R`. -/
def end2Trace {R : Type*} [CommRing R] (a : End2Tuple R) : R :=
  a.e00 + a.e11

/-- Standard 2D irreducible Hecke generators `ρ(σ₀)` and `ρ(σ₁⁻¹)` of `H₃(q)` over `[CommRing R]`. -/
def hecke2DSigma0 {R : Type*} [CommRing R] (q qinv : R) : End2Tuple R :=
  ⟨q, 1, 0, -qinv⟩

def hecke2DSigma1Inv {R : Type*} [CommRing R] (q qinv : R) : End2Tuple R :=
  ⟨-q, 0, 1, qinv⟩

/-- 2D Hecke image of `β_p = (σ₀ σ₁⁻¹)³`. -/
def hecke2DBorromeanProton {R : Type*} [CommRing R] (q qinv : R) : End2Tuple R :=
  let v := end2Mul (hecke2DSigma0 q qinv) (hecke2DSigma1Inv q qinv)
  end2Mul v (end2Mul v v)

/-- Universal Cayley–Hamilton cubic trace identity on `End2Tuple R` over `[CommRing R]`:
for `d = v.e00 * v.e11 - v.e01 * v.e10`, `tr(v³) = tr(v)³ - 3 · d · tr(v)`. -/
theorem end2Trace_cube
    {R : Type*} [CommRing R] (v : End2Tuple R) :
    end2Trace (end2Mul v (end2Mul v v)) =
      (end2Trace v) ^ 3 - 3 * (v.e00 * v.e11 - v.e01 * v.e10) * (end2Trace v) := by
  unfold end2Trace end2Mul
  ring

/-- Exact non-splitness and Brunnian trace-deficit identity for `β_p = (σ₀ σ₁⁻¹)³` over
`[CommRing R]` (`qou-aivs`): while the 3-component split unlink `1 ∈ B₃` has 2D Hecke trace `2`,
`tr₂D(β_p) - 2 = -(q - q⁻¹)⁴ ((q - q⁻¹)² + 3)`. -/
theorem borromeanProton_hecke2D_trace_sub_unlink_factorised
    {R : Type*} [CommRing R] {q qinv : R} (hq : q * qinv = 1) :
    end2Trace (hecke2DBorromeanProton q qinv) - 2 =
      -((q - qinv) ^ 4 * ((q - qinv) ^ 2 + 3)) := by
  unfold hecke2DBorromeanProton
  dsimp only
  set v := end2Mul (hecke2DSigma0 q qinv) (hecke2DSigma1Inv q qinv)
  rw [end2Trace_cube v]
  have hdet : v.e00 * v.e11 - v.e01 * v.e10 = 1 := by
    dsimp [v, hecke2DSigma0, hecke2DSigma1Inv, end2Mul]
    linear_combination (q * qinv + 1) * hq
  have htr : end2Trace v = -1 - (q - qinv) ^ 2 := by
    dsimp [v, hecke2DSigma0, hecke2DSigma1Inv, end2Mul, end2Trace]
    linear_combination -2 * hq
  rw [hdet, htr]
  ring

/-- Complete Stage-`T2` Brunnian confinement vs `E_cross < 0` separation theorem (`qou-aivs`):
for every `1 < q` (`q · q⁻¹ = 1`) in `[IsStrictOrderedRing R]`, `β_p = (σ₀ σ₁⁻¹)³` simultaneously
has:
1. every proper 2-component sublink trivial (`deleteStrandReducedB2 k = []` for `k = 0, 1, 2`),
2. strictly non-trivial 3-component 2D Hecke trace (`tr₂D(β_p) < 2`, hence `β_p` is non-split and
   carries positive-definite Brunnian trace deficit `0 < 2 - tr₂D(β_p)`), and
3. strictly positive signed crossing functional `0 < E_cross(β_p)`, proving that `prop:torus-hopf-stability`
   (`E_cross < 0`) and Borromean Brunnian confinement govern distinct regimes. -/
theorem borromean_brunnian_confinement_separates_from_ecross_stability
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qinv : R} (hq1 : 1 < q) (hqinv : q * qinv = 1) :
    (deleteStrandReducedB2 0 borromeanProtonWord = [] ∧
      deleteStrandReducedB2 1 borromeanProtonWord = [] ∧
      deleteStrandReducedB2 2 borromeanProtonWord = []) ∧
    end2Trace (hecke2DBorromeanProton q qinv) < 2 ∧
    0 < wordCrossingEnergy q qinv borromeanProtonWord := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq0 : 0 < q := lt_trans h1 hq1
  have hsub := borromeanProton_pure_and_all_proper_sublinks_trivial
  have htr := borromeanProton_hecke2D_trace_sub_unlink_factorised hqinv
  have hsk_pos : 0 < q - qinv := by
    have hmul : q * (q - qinv) = (q - 1) * (q + 1) := by
      linear_combination -hqinv
    have hrhs : 0 < (q - 1) * (q + 1) := mul_pos (by linarith) (by linarith)
    rcases le_or_gt (q - qinv) 0 with hnp | hg
    · exfalso
      have hle : q * (q - qinv) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hnp
      linarith
    · exact hg
  have hsk2_pos : 0 < (q - qinv) ^ 2 := by simpa [sq] using mul_pos hsk_pos hsk_pos
  have hsk4_pos : 0 < (q - qinv) ^ 4 := by
    have h4 : (q - qinv) ^ 4 = ((q - qinv) ^ 2) * ((q - qinv) ^ 2) := by ring
    rw [h4]
    exact mul_pos hsk2_pos hsk2_pos
  have hfac_pos : 0 < (q - qinv) ^ 4 * ((q - qinv) ^ 2 + 3) :=
    mul_pos hsk4_pos (by linarith)
  have hec : wordCrossingEnergy q qinv borromeanProtonWord = 3 * (q - qinv) :=
    (borromeanProton_crossingEnergy_eq_three_skein q qinv).2.2
  refine ⟨⟨hsub.2.2.2.2.2.2.1, hsub.2.2.2.2.2.2.2, hsub.2.2.2.2.2.1⟩, ?_, ?_⟩
  · linarith
  · linarith

end QOU.StandardModel.NilssonScalingBringBlochAndBorromeanStability
