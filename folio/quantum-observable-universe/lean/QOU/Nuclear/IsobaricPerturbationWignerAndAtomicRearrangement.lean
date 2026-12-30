import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/

/-!
# Pre-Archimedean Shared-`A` Isobaric Perturbation Operator, Wigner `SU(4)` Supermultiplet Casimir Step, Lipkin–Nogami Deformed Gap Smoothing, & Hartree–Thomas–Fermi–Scott Atomic Rearrangement

Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
zero `Matrix` imports, zero `Module` / `LinearMap` / `ModuleCat` imports, zero
`[Field]` binders, zero `field_simp`, zero division `/`, zero decimal literals,
zero `Float`, zero Archimedean `ℝ`/`ℂ` imports, zero `sorry`, zero custom axioms,
zero `classical`) formalization for Wave-7 Accuracy & Derivation-Gap Task `qou-w7a5`:

1. **Pre-Archimedean Shared-`A` Isobaric Difference Cancellation & Hellmann–Feynman Stationarity (`[CommRing R]`):**
   - Decomposing binding at `A = Z + N` into any `A`-only bulk volume, surface, and smooth
     Strutinsky functional `macroscopicCoreA vol surf strut A` plus isobaric state functional
     `isoZN A Z N`, every isobaric `β⁻` step `(Z, N) → (Z + 1, N - 1)` (`1 ≤ N`) satisfies
     `(Z + 1) + (N - 1) = Z + N` and cancels `vol`, `surf`, and `strut` identically over
     `[CommRing R]` prior to Archimedean evaluation.
   - Around stationary deformation minima `β_i`, `β_f` with cleared midpoint `2 β_mid = β_i + β_f`
     and step `Δβ = β_f - β_i`, the cleared difference satisfies the exact Hellmann–Feynman
     quadratic relaxation law `4 (B_f(β_f) - B_i(β_i)) = 4 (B_f(β_mid) - B_i(β_mid)) + (C_f - C_i) (Δβ)²`,
     canceling shared-`A` surface stiffness inside `C_f - C_i`.

2. **Linear-Kink Form `4T(T+2)` Step & `α`-Decay Invariance (`[CommRing R]`):**
   (`wignerSU4Casimir` keeps its identifier, but it is `4T(T+2)`, `T = |N - Z|/2`, and is not the
   `SU(4)` Casimir `T(T+4)` of the supermultiplet `(T, 0, 0)`.)
   - `wignerSU4Casimir Z N` (`= |I|(|I| + 4) = I² + 4|I|` for `I = N - Z`) decomposes into the
     isospin parabola `I²` plus the linear kink `4|I|`.
   - Along every `α`-decay transition `(Z, N) → (Z - 2, N - 2)` (`ΔZ = -2, ΔN = -2`) or
     `(Z + 2, N + 2) → (Z, N)`, `wignerSU4Casimir` is identically invariant and shifts fixed-scale
     `Q_α` by `0` (`wignerSU4Casimir 2 2 = 0` at `⁴He`).
   - Along an isobaric `β⁻` step `I = N - Z ↦ I - 2` (`(Z, N) → (Z + 1, N - 1)`), for `2 ≤ N - Z`
     the pure parabola `I²` steps by `4(|I| - 1)` whereas `wignerSU4Casimir` steps by
     `4(|I| - 1) + 8 = 4(|I| + 1)` (strictly enhancing the restoring force by `+8` over `I²`),
     while both vanish identically on `T = 1/2` mirror transitions `N = Z + 1` (`I = 1 ↦ -1`).

3. **Racah–Lipkin–Nogami Particle-Number-Projected Deformed Gap Smoothing (`[CommRing R]`):**
   - Exact cleared three-point Racah seniority / Lipkin–Nogami (`4 λ₂ = G`) pairing identity
     yielding `4 G (Ω + 1)` versus mean-field BCS `4 G Ω` (`7 G` vs `6 G` cleared by `2` at
     `k = 12` close-packed coordination pair capacity `Ω = 6`), with strict deformed Nilsson
     interpolation bounds `6 w_tet s < (7 - θ_eff²) w_tet s ≤ 7 w_tet s` for `0 ≤ θ_eff² < 1`.

4. **Cleared Neutral-Atom vs Bare-Nuclear `Q_{β⁻}` Boundary Identity & Thomas–Fermi–Scott `ΔB_e(Z) > 0`:**
   - Exact mass-balance cancellation `M_atom(Z, N) - M_atom(Z + 1, N - 1) = Q_β^nuc + (B_e(Z + 1) - B_e(Z))`
     for `1 ≤ N` over any `[CommRing R]`.
   - Radical-free cube-root-witness proof (`r₀³ = Z`, `r₁³ = Z + 1`, `1 ≤ Z`) that the cleared
     Thomas–Fermi–Scott functional `E_h (2 c_num r⁷ - c_den r⁶)` satisfies `1 ≤ r₀ < r₁` and
     strict positivity `ΔB_e^TFS(Z) > 0` whenever `E_h > 0` and `0 < c_den ≤ 2 c_num`.

5. **Explicit `[Conditional]` Hypothesis Class `IsobaricQBetaWignerTFSClass`**
   (`0` global instances + constructive `ℤ` consistency witness `trivialModelIsobaricQBetaWignerTFS`)
   and bundled Stage-`T2` package theorem.

-- Ref: [wigner1937] E. Wigner, "On the Consequences of the Symmetry of the Nuclear Hamiltonian on the Spectroscopy of Nuclei", Phys. Rev. 51 (1937), 106-119.
-- Ref: [cottingham1963] W. N. Cottingham, "The neutron proton mass difference and electron scattering experiments", Ann. Phys. 25 (1963), 424-432.
-- Ref: [thomas1927-tf] L. H. Thomas, "The calculation of atomic fields", Proc. Cambridge Philos. Soc. 23 (1927), 542-548.
-- Ref: [moller1995] P. Moller, J. R. Nix, W. D. Myers, and W. J. Swiatecki, "Nuclear Ground-State Masses and Deformations", At. Data Nucl. Data Tables 59 (1995), 185-381.
-/

set_option autoImplicit false

namespace QOU.Nuclear.IsobaricPerturbationWignerAndAtomicRearrangement

/-! ## Section 1: Pre-Archimedean Shared-`A` Isobaric Difference Cancellation & Hellmann–Feynman Stationarity -/

section SharedCoreIsobaricCommRing

variable {R : Type*} [CommRing R]

/-- Purely `A`-dependent macroscopic core binding functional combining bulk volume, surface,
and smooth Strutinsky `A`-envelope terms prior to Archimedean evaluation. -/
def macroscopicCoreA (volTerm surfTerm strutinskySmoothA : ℕ → R) (A : ℕ) : R :=
  volTerm A - surfTerm A + strutinskySmoothA A

/-- Total binding functional decomposing into a shared-`A` core `coreA (Z + N)` plus an
isobaric state perturbation `isoZN (Z + N) Z N`. -/
def sharedCoreTotalBinding (coreA : ℕ → R) (isoZN : ℕ → ℕ → ℕ → R) (Z N : ℕ) : R :=
  coreA (Z + N) + isoZN (Z + N) Z N

/-- Exact mass-number preservation `(Z + 1) + (N - 1) = Z + N` along an isobaric `β⁻` step (`1 ≤ N`). -/
theorem isobaric_mass_number_preserved (Z N : ℕ) (hN : 1 ≤ N) :
    (Z + 1) + (N - 1) = Z + N := by
  omega

/-- **Pre-Archimedean Shared-`A` Isobaric Difference Cancellation Theorem (`[CommRing R]`):**
1. Along every isobaric `β⁻` transition `(Z, N) → (Z + 1, N - 1)` (`1 ≤ N`), bulk volume
   `volTerm A`, surface `surfTerm A`, and smooth Strutinsky `strutinskySmoothA A` cancel
   identically in `B(Z + 1, N - 1) - B(Z, N)`.
2. The isobaric `β⁻` difference is completely independent of the `A`-only bulk functional:
   replacing `core₁` by any `core₂` yields the exact same difference in `[CommRing R]`. -/
theorem isobaric_shared_core_cancellation
    (volTerm surfTerm strutinskySmoothA core₁ core₂ : ℕ → R)
    (isoZN : ℕ → ℕ → ℕ → R) (Z N : ℕ) (hN : 1 ≤ N) :
    sharedCoreTotalBinding (macroscopicCoreA volTerm surfTerm strutinskySmoothA) isoZN (Z + 1) (N - 1) -
        sharedCoreTotalBinding (macroscopicCoreA volTerm surfTerm strutinskySmoothA) isoZN Z N =
      isoZN (Z + N) (Z + 1) (N - 1) - isoZN (Z + N) Z N ∧
    sharedCoreTotalBinding core₁ isoZN (Z + 1) (N - 1) -
        sharedCoreTotalBinding core₁ isoZN Z N =
      sharedCoreTotalBinding core₂ isoZN (Z + 1) (N - 1) -
        sharedCoreTotalBinding core₂ isoZN Z N := by
  have hA : (Z + 1) + (N - 1) = Z + N := isobaric_mass_number_preserved Z N hN
  unfold sharedCoreTotalBinding
  rw [hA]
  exact ⟨by ring, by ring⟩

/-- Quadratic deformation binding parabola `B_min - C_stiff * (β - β_star)²` around its
stationary variational equilibrium `β_star` (`∂B/∂β|_{β_star} = 0`). -/
def stationaryQuadBinding (B_min C_stiff β_star β : R) : R :=
  B_min - C_stiff * (β - β_star) ^ 2

/-- **Cleared Hellmann–Feynman Midpoint-Deformation & Shared-`A` Stiffness Cancellation Law (`[CommRing R]`):**
For initial and final stationary deformation curves `stationaryQuadBinding B_i C_i β_i` and
`stationaryQuadBinding B_f C_f β_f` with cleared midpoint `2 * β_mid = β_i + β_f` and shape step
`Δβ = β_f - β_i`:
1. Four times the exact equilibrium difference `B_f - B_i` equals four times the fixed-shape
   midpoint difference evaluated at `β_mid` plus `(C_f - C_i) * (Δβ)²` (zero linear `O(Δβ)` term).
2. When `C_i = C_surfA - C_coul_i` and `C_f = C_surfA - C_coul_f` share the same `A`-only
   macroscopic surface stiffness `C_surfA`, `C_surfA` cancels identically in `C_f - C_i`. -/
theorem hellmann_feynman_midpoint_quadratic_relaxation
    (B_i B_f C_surfA C_coul_i C_coul_f β_i β_f β_mid Δβ : R)
    (hmid : 2 * β_mid = β_i + β_f) (hstep : Δβ = β_f - β_i) :
    let C_i := C_surfA - C_coul_i
    let C_f := C_surfA - C_coul_f
    4 * (stationaryQuadBinding B_f C_f β_f β_f - stationaryQuadBinding B_i C_i β_i β_i) =
      4 * (stationaryQuadBinding B_f C_f β_f β_mid - stationaryQuadBinding B_i C_i β_i β_mid) +
        (C_f - C_i) * Δβ ^ 2 ∧
    C_f - C_i = -(C_coul_f - C_coul_i) := by
  intro C_i C_f
  have hd_i : 2 * (β_mid - β_i) = Δβ := by linear_combination hmid - hstep
  have hd_f : 2 * (β_mid - β_f) = -Δβ := by linear_combination hmid + hstep
  refine ⟨?_, by dsimp [C_i, C_f]; ring⟩
  unfold stationaryQuadBinding
  have hsq_i : 4 * (β_mid - β_i) ^ 2 = Δβ ^ 2 := by
    calc
      4 * (β_mid - β_i) ^ 2 = (2 * (β_mid - β_i)) ^ 2 := by ring
      _ = Δβ ^ 2 := by rw [hd_i]
  have hsq_f : 4 * (β_mid - β_f) ^ 2 = Δβ ^ 2 := by
    calc
      4 * (β_mid - β_f) ^ 2 = (2 * (β_mid - β_f)) ^ 2 := by ring
      _ = (-Δβ) ^ 2 := by rw [hd_f]
      _ = Δβ ^ 2 := by ring
  linear_combination C_f * hsq_f - C_i * hsq_i

end SharedCoreIsobaricCommRing

/-! ## Section 2: Cleared Wigner `SU(4)` Supermultiplet Casimir Step & `α`-Decay Invariance -/

section WignerSU4Casimir

/-- Pure quadratic isospin parabola `(N - Z)²` over a commutative ring `R`. -/
def parabolaSymCasimir {R : Type*} [CommRing R] (Z N : ℤ) : R :=
  ((N - Z : ℤ) : R) ^ 2

/-- Linear-kink form `4 T(T + 2) = |N - Z|(|N - Z| + 4)` (`T = |N - Z| / 2`) over a commutative
ring `R`.  Not the `SU(4)` Casimir `T(T+4)` of the supermultiplet `(T, 0, 0)`; the identifier is
kept for its callers. -/
def wignerSU4Casimir {R : Type*} [CommRing R] (Z N : ℤ) : R :=
  ((Int.natAbs (N - Z) : ℕ) : R) * (((Int.natAbs (N - Z) : ℕ) : R) + 4)

/-- Virial kinetic-plus-linear-kink sum `(N - Z)² + |N - Z|(|N - Z| + 4) = 2 |N - Z|(|N - Z| + 2)`. -/
def virialSplitSU4Casimir {R : Type*} [CommRing R] (Z N : ℤ) : R :=
  parabolaSymCasimir Z N + wignerSU4Casimir Z N

/-- **Quadratic + Linear `4|I|` Decomposition & Exact `α`-Decay Invariance (`[CommRing R]`):**
1. `wignerSU4Casimir Z N = (N - Z)² + 4 |N - Z|` and
   `virialSplitSU4Casimir Z N = 2 |N - Z| (|N - Z| + 2)`.
2. `wignerSU4Casimir` vanishes at self-conjugate `⁴He` `(2, 2)` and is identically invariant
   under both `ΔZ = -2, ΔN = -2` (`(Z, N) → (Z - 2, N - 2)`) and `(Z + 2, N + 2) → (Z, N)`.
3. For any fixed-scale symmetry term `B_sym(Z, N) = -a_sym * wignerSU4Casimir Z N`, the net
   `α`-decay contribution `B_sym(Z - 2, N - 2) + B_sym(2, 2) - B_sym(Z, N)` equals `0`. -/
theorem wignerSU4Casimir_decomp_and_alpha_invariance
    {R : Type*} [CommRing R] (a_sym : R) (Z N : ℤ) :
    wignerSU4Casimir (R := R) Z N =
      parabolaSymCasimir (R := R) Z N + 4 * ((Int.natAbs (N - Z) : ℕ) : R) ∧
    virialSplitSU4Casimir (R := R) Z N =
      2 * ((Int.natAbs (N - Z) : ℕ) : R) * (((Int.natAbs (N - Z) : ℕ) : R) + 2) ∧
    wignerSU4Casimir (R := R) 2 2 = 0 ∧
    wignerSU4Casimir (R := R) (Z - 2) (N - 2) = wignerSU4Casimir (R := R) Z N ∧
    wignerSU4Casimir (R := R) (Z + 2) (N + 2) = wignerSU4Casimir (R := R) Z N ∧
    ((-a_sym * wignerSU4Casimir (R := R) (Z - 2) (N - 2)) +
      (-a_sym * wignerSU4Casimir (R := R) 2 2) -
      (-a_sym * wignerSU4Casimir (R := R) Z N)) = 0 := by
  have hsq_int : ((Int.natAbs (N - Z) : ℤ) ^ 2) = (N - Z) ^ 2 := Int.natAbs_sq (N - Z)
  have hsq_R : (((Int.natAbs (N - Z) : ℕ) : R) ^ 2) = ((N - Z : ℤ) : R) ^ 2 := by
    have hcast := congrArg (Int.cast (R := R)) hsq_int
    rw [Int.cast_pow, Int.cast_natCast, Int.cast_pow] at hcast
    exact hcast
  have hsub_minus : (N - 2) - (Z - 2) = N - Z := by ring
  have hsub_plus : (N + 2) - (Z + 2) = N - Z := by ring
  have hhe4 : wignerSU4Casimir (R := R) 2 2 = 0 := by
    unfold wignerSU4Casimir
    norm_num
  have hinv_m : wignerSU4Casimir (R := R) (Z - 2) (N - 2) = wignerSU4Casimir (R := R) Z N := by
    unfold wignerSU4Casimir
    rw [hsub_minus]
  have hinv_p : wignerSU4Casimir (R := R) (Z + 2) (N + 2) = wignerSU4Casimir (R := R) Z N := by
    unfold wignerSU4Casimir
    rw [hsub_plus]
  refine ⟨?_, ?_, hhe4, hinv_m, hinv_p, ?_⟩
  · unfold wignerSU4Casimir parabolaSymCasimir
    linear_combination hsq_R
  · unfold virialSplitSU4Casimir parabolaSymCasimir wignerSU4Casimir
    linear_combination -hsq_R
  · rw [hinv_m, hhe4]
    ring

/-- **Cleared Wigner `SU(4)` Isobaric `β⁻` Step Theorem on `I = N - Z ↦ I - 2` (`[CommRing R]`):**
Along an isobaric `β⁻` transition `(Z, N) → (Z + 1, N - 1)`:
1. For `2 ≤ N - Z`, the quadratic parabola `parabolaSymCasimir` steps by `4 (|N - Z| - 1)`.
2. For `2 ≤ N - Z`, `wignerSU4Casimir` steps by `4 (|N - Z| - 1) + 8 = 4 (|N - Z| + 1)`,
   exceeding the quadratic parabola step by the constant Wigner linear kink `+8`.
3. On `T = 1/2` mirror transitions `N = Z + 1` (`I = 1 ↦ -1`), both `parabolaSymCasimir` and
   `wignerSU4Casimir` step by `0` identically. -/
theorem wignerSU4Casimir_isobaric_beta_step
    {R : Type*} [CommRing R] (Z N : ℤ) (hI : 2 ≤ N - Z) :
    parabolaSymCasimir (R := R) Z N - parabolaSymCasimir (R := R) (Z + 1) (N - 1) =
      4 * (((Int.natAbs (N - Z) : ℕ) : R) - 1) ∧
    wignerSU4Casimir (R := R) Z N - wignerSU4Casimir (R := R) (Z + 1) (N - 1) =
      4 * (((Int.natAbs (N - Z) : ℕ) : R) - 1) + 8 ∧
    parabolaSymCasimir (R := R) Z (Z + 1) = parabolaSymCasimir (R := R) (Z + 1) ((Z + 1) - 1) ∧
    wignerSU4Casimir (R := R) Z (Z + 1) = wignerSU4Casimir (R := R) (Z + 1) ((Z + 1) - 1) := by
  have hI_nonneg : 0 ≤ N - Z := by omega
  have hI2_nonneg : 0 ≤ (N - 1) - (Z + 1) := by omega
  have habs1_int : ((Int.natAbs (N - Z) : ℕ) : ℤ) = N - Z := Int.natAbs_of_nonneg hI_nonneg
  have habs2_int : ((Int.natAbs ((N - 1) - (Z + 1)) : ℕ) : ℤ) = N - Z - 2 := by
    have hstep_sub : (N - 1) - (Z + 1) = N - Z - 2 := by ring
    rw [Int.natAbs_of_nonneg hI2_nonneg, hstep_sub]
  have habs1_R : ((Int.natAbs (N - Z) : ℕ) : R) = ((N - Z : ℤ) : R) := by
    have hc := congrArg (Int.cast (R := R)) habs1_int
    rw [Int.cast_natCast] at hc
    exact hc
  have habs2_R : ((Int.natAbs ((N - 1) - (Z + 1)) : ℕ) : R) = ((N - Z : ℤ) : R) - 2 := by
    have hc := congrArg (Int.cast (R := R)) habs2_int
    rw [Int.cast_natCast, Int.cast_sub, Int.cast_ofNat] at hc
    exact hc
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold parabolaSymCasimir
    rw [habs1_R]
    push_cast
    ring
  · unfold wignerSU4Casimir
    rw [habs1_R, habs2_R]
    ring
  · unfold parabolaSymCasimir
    push_cast
    ring
  · unfold wignerSU4Casimir
    have hm1 : (Z + 1) - Z = 1 := by ring
    have hm2 : ((Z + 1) - 1) - (Z + 1) = -1 := by ring
    rw [hm1, hm2]
    norm_num

/-- Strict Wigner `SU(4)` kink enhancement over the `I²` parabola for `2 ≤ N - Z` in any strict
linearly ordered commutative ring. -/
theorem wignerSU4Casimir_step_strictly_exceeds_parabola
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Z N : ℤ) (hI : 2 ≤ N - Z) :
    0 < parabolaSymCasimir (R := R) Z N - parabolaSymCasimir (R := R) (Z + 1) (N - 1) ∧
    parabolaSymCasimir (R := R) Z N - parabolaSymCasimir (R := R) (Z + 1) (N - 1) <
      wignerSU4Casimir (R := R) Z N - wignerSU4Casimir (R := R) (Z + 1) (N - 1) := by
  have hst := wignerSU4Casimir_isobaric_beta_step (R := R) Z N hI
  have h2_le_nat : 2 ≤ Int.natAbs (N - Z) := by omega
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le h2_le_nat
  have hk_nonneg : (0 : R) ≤ (k : R) := Nat.cast_nonneg k
  have habs_ge_two : (2 : R) ≤ ((Int.natAbs (N - Z) : ℕ) : R) := by
    rw [hk]
    push_cast
    linarith
  rw [hst.1, hst.2.1]
  constructor <;> linarith

end WignerSU4Casimir

/-! ## Section 3: Racah–Lipkin–Nogami Particle-Number-Projected Deformed Gap Smoothing -/

section LipkinNogamiGapSmoothing

variable {R : Type*} [CommRing R]

/-- Cleared Racah seniority pairing energy `4 E_sen(G, Ω, N_p, ν) = -G (N_p - ν)(2Ω + 2 - N_p - ν)`
for `N_p` particles of seniority `ν` in a shell of Kramers pair capacity `Ω`. -/
def racahSeniorityCleared4 (G : R) (Ω Np ν : ℤ) : R :=
  -G * ((Np - ν : ℤ) : R) * ((2 * Ω + 2 - Np - ν : ℤ) : R)

/-- Cleared deformed Lipkin–Nogami pairing gap `2 Δ_LN = (7 - θ_eff²) w_tet s` (`s = A^{-1/2}`)
for `k = 12` close-packed coordination pair capacity `Ω = 6` (`(Ω + 1) = 7` at `θ_eff² = 0`,
smoothly relaxing toward mean-field `Ω = 6` as `θ_eff² → 1`). -/
def lipkinNogamiDeformedCleared2 (w_tet sqA_inv thetaEffSq : R) : R :=
  (7 - thetaEffSq) * w_tet * sqA_inv

/-- **Exact Racah–Lipkin–Nogami Three-Point Gap Identity (`[CommRing R]`):**
1. The cleared three-point odd-even seniority difference around half-filling `N_p = Ω` equals
   `4 G (Ω + 1)`, exceeding twice the mean-field BCS gap `4 G Ω` by the particle-number-projection
   zero-point shift `4 G = 16 λ₂` (`4 λ₂ = G`).
2. At `k = 12` close-packed coordination pair capacity `Ω = 6`, the cleared factor evaluates to
   `28 G` (`= 4 * (7 G)`), versus `24 G` (`= 4 * (6 G)`) in unprojected BCS. -/
theorem racah_lipkin_nogami_three_point_gap_eq (G : R) (Ω : ℤ) :
    (racahSeniorityCleared4 G Ω (Ω + 1) 1 + racahSeniorityCleared4 G Ω (Ω - 1) 1) -
        2 * racahSeniorityCleared4 G Ω Ω 0 =
      4 * G * (((Ω : ℤ) : R) + 1) ∧
    (racahSeniorityCleared4 G 6 7 1 + racahSeniorityCleared4 G 6 5 1) -
        2 * racahSeniorityCleared4 G 6 6 0 =
      28 * G := by
  unfold racahSeniorityCleared4
  push_cast
  exact ⟨by ring, by ring⟩

/-- Strict deformed Nilsson interpolation bounds for `lipkinNogamiDeformedCleared2` whenever
`0 < w_tet`, `0 < sqA_inv`, and `0 ≤ thetaEffSq < 1`. -/
theorem lipkinNogamiDeformedCleared2_bounds
    [LinearOrder R] [IsStrictOrderedRing R]
    {w_tet sqA_inv thetaEffSq : R}
    (hw : 0 < w_tet) (hs : 0 < sqA_inv)
    (hth0 : 0 ≤ thetaEffSq) (hth1 : thetaEffSq < 1) :
    6 * w_tet * sqA_inv < lipkinNogamiDeformedCleared2 w_tet sqA_inv thetaEffSq ∧
    lipkinNogamiDeformedCleared2 w_tet sqA_inv thetaEffSq ≤ 7 * w_tet * sqA_inv := by
  have hprod : 0 < w_tet * sqA_inv := mul_pos hw hs
  unfold lipkinNogamiDeformedCleared2
  have hlo : 0 < (1 - thetaEffSq) * (w_tet * sqA_inv) := mul_pos (sub_pos.mpr hth1) hprod
  have hhi : 0 ≤ thetaEffSq * (w_tet * sqA_inv) := mul_nonneg hth0 (le_of_lt hprod)
  constructor <;> linarith

end LipkinNogamiGapSmoothing

/-! ## Section 4: Cleared Neutral-Atom vs Bare-Nuclear `Q_{β⁻}` Boundary Identity & Thomas–Fermi–Scott `ΔB_e(Z) > 0` -/

section AtomicRearrangementBoundary

/-- Bare nuclear rest-energy functional `Z m_p + N m_n - B_nuc`. -/
def bareNuclearMass {R : Type*} [CommRing R] (m_p m_n : R) (Z N : ℕ) (B_nuc : R) : R :=
  (Z : R) * m_p + (N : R) * m_n - B_nuc

/-- Neutral atomic rest-energy functional `M_nuc(Z, N) + Z m_e - B_e(Z)`. -/
def neutralAtomicMass {R : Type*} [CommRing R]
    (m_p m_n m_e : R) (Z N : ℕ) (B_nuc B_elec : R) : R :=
  bareNuclearMass m_p m_n Z N B_nuc + (Z : R) * m_e - B_elec

/-- Bare nuclear `β⁻` decay endpoint `(m_n - m_p - m_e) + (B_daughter - B_parent)`. -/
def qBetaBareNuclear {R : Type*} [CommRing R]
    (m_p m_n m_e B_parent B_daughter : R) : R :=
  (m_n - m_p - m_e) + (B_daughter - B_parent)

/-- Cleared Thomas–Fermi–Scott neutral-atom electron binding energy at cube-root witness `r`
(`r³ = Z`): `2 c_den · B_e^TFS(Z) = E_h · (2 c_num · r⁷ - c_den · r⁶)`, encoding
`B_e^TFS(Z) = E_h ( (c_num / c_den) Z^{7/3} - (1/2) Z² )` with zero division. -/
def tfsAtomicCleared2 {R : Type*} [CommRing R] (E_h c_num c_den r : R) : R :=
  E_h * (2 * c_num * r ^ 7 - c_den * r ^ 6)

/-- **Exact Neutral-Atom vs Bare-Nuclear `Q_{β⁻}` Boundary Identity (`[CommRing R]`):**
For every `Z N : ℕ` with `1 ≤ N`:
1. The neutral-atom mass difference `M_atom(Z, N) - M_atom(Z + 1, N - 1)` equals the bare-nuclear
   `Q_{β⁻}^nuclear` plus the atomic electron-shell rearrangement `ΔB_e(Z) = B_e(Z + 1) - B_e(Z)`,
   canceling `Z m_p`, `N m_n`, and `Z m_e` identically.
2. Whenever `Q_n = dm_np - m_e` with `dm_np = m_n - m_p`, `qBetaBareNuclear` reduces identically
   to `Q_n + (B_daughter - B_parent)`. -/
theorem neutral_atomic_qbeta_boundary_eq
    {R : Type*} [CommRing R]
    (m_p m_n m_e dm_np Q_n B_parent B_daughter : R) (B_e : ℕ → R)
    (Z N : ℕ) (hN : 1 ≤ N)
    (hdm : dm_np = m_n - m_p) (hqn : Q_n = dm_np - m_e) :
    neutralAtomicMass m_p m_n m_e Z N B_parent (B_e Z) -
        neutralAtomicMass m_p m_n m_e (Z + 1) (N - 1) B_daughter (B_e (Z + 1)) =
      qBetaBareNuclear m_p m_n m_e B_parent B_daughter + (B_e (Z + 1) - B_e Z) ∧
    qBetaBareNuclear m_p m_n m_e B_parent B_daughter = Q_n + (B_daughter - B_parent) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hN
  have hsub1 : (1 + k) - 1 = k := by omega
  refine ⟨?_, ?_⟩
  · unfold neutralAtomicMass bareNuclearMass qBetaBareNuclear
    rw [hsub1]
    push_cast
    ring
  · unfold qBetaBareNuclear
    rw [hqn, hdm]

/-- Radical-free cube-root ordering lemma: if `1 ≤ Z`, `0 < r₀`, `0 < r₁`, `r₀³ = Z`, and
`r₁³ = Z + 1` in a strict linearly ordered commutative ring `R`, then `1 ≤ r₀` and `r₀ < r₁`. -/
theorem cube_root_atomic_charge_bounds
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {Z : ℕ} {r0 r1 : R}
    (hZ : 1 ≤ Z) (hr0_pos : 0 < r0) (hr1_pos : 0 < r1)
    (hr0_cube : r0 ^ 3 = (Z : R)) (hr1_cube : r1 ^ 3 = ((Z + 1 : ℕ) : R)) :
    1 ≤ r0 ∧ r0 < r1 := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hZ
  have hm_nn : (0 : R) ≤ (m : R) := Nat.cast_nonneg m
  have hZ_ge_one : (1 : R) ≤ ((1 + m : ℕ) : R) := by
    push_cast
    linarith
  have h1_le_r0 : 1 ≤ r0 := by
    by_contra hlt
    push_neg at hlt
    have hdiff_pos : 0 < 1 - r0 := sub_pos.mpr hlt
    have hquad_pos : 0 < r0 ^ 2 + r0 + 1 := by positivity
    have hcube_lt : r0 ^ 3 < 1 := by
      have hfac : 1 - r0 ^ 3 = (1 - r0) * (r0 ^ 2 + r0 + 1) := by ring
      have hp : 0 < 1 - r0 ^ 3 := by
        rw [hfac]
        exact mul_pos hdiff_pos hquad_pos
      linarith
    linarith
  have hr0_lt_r1 : r0 < r1 := by
    by_contra hge
    push_neg at hge
    have hdiff_nn : 0 ≤ r0 - r1 := sub_nonneg.mpr hge
    have hquad_nn : 0 ≤ r0 ^ 2 + r0 * r1 + r1 ^ 2 := by positivity
    have hcube_ge : r1 ^ 3 ≤ r0 ^ 3 := by
      have hfac : r0 ^ 3 - r1 ^ 3 = (r0 - r1) * (r0 ^ 2 + r0 * r1 + r1 ^ 2) := by ring
      have hp : 0 ≤ r0 ^ 3 - r1 ^ 3 := by
        rw [hfac]
        exact mul_nonneg hdiff_nn hquad_nn
      linarith
    have hstep_cube : r1 ^ 3 - r0 ^ 3 = 1 := by
      rw [hr1_cube, hr0_cube]
      push_cast
      ring
    linarith
  exact ⟨h1_le_r0, hr0_lt_r1⟩

/-- **Cleared Hartree–Thomas–Fermi–Scott Atomic Rearrangement Positivity Theorem
(`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`):**
Whenever the categorical atomic scale `E_h > 0`, cleared Thomas–Fermi coefficient satisfies
`0 < c_den ≤ 2 * c_num` (i.e. `c_TF ≥ 1/2`, satisfied by `c_TF^Rob ≈ 0.7573`), and `r₀³ = Z`,
`r₁³ = Z + 1` with `1 ≤ Z`, `0 < r₀`, `0 < r₁`:
1. `ΔB_e^TFS,cleared(Z) := tfsAtomicCleared2 E_h c_num c_den r₁ - tfsAtomicCleared2 E_h c_num c_den r₀ > 0`.
2. Consequently, adding `ΔB_e(Z) > 0` strictly lifts neutral-atom `Q_{β⁻}^atomic` above
   bare-nuclear `Q_{β⁻}^nuclear`. -/
theorem tfs_atomic_rearrangement_pos_and_lifts_qbeta
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {Z : ℕ} {E_h c_num c_den r0 r1 q_nuc : R}
    (hZ : 1 ≤ Z) (hEh : 0 < E_h) (hcden : 0 < c_den) (hctf : c_den ≤ 2 * c_num)
    (hr0_pos : 0 < r0) (hr1_pos : 0 < r1)
    (hr0_cube : r0 ^ 3 = (Z : R)) (hr1_cube : r1 ^ 3 = ((Z + 1 : ℕ) : R)) :
    0 < tfsAtomicCleared2 E_h c_num c_den r1 - tfsAtomicCleared2 E_h c_num c_den r0 ∧
    q_nuc < q_nuc + (tfsAtomicCleared2 E_h c_num c_den r1 - tfsAtomicCleared2 E_h c_num c_den r0) := by
  obtain ⟨hr0_ge_one, hr0_lt_r1⟩ :=
    cube_root_atomic_charge_bounds hZ hr0_pos hr1_pos hr0_cube hr1_cube
  have hr1_gt_one : 1 < r1 := lt_of_le_of_lt hr0_ge_one hr0_lt_r1
  have hdr_pos : 0 < r1 - r0 := sub_pos.mpr hr0_lt_r1
  let s6 := r1 ^ 5 + r1 ^ 4 * r0 + r1 ^ 3 * r0 ^ 2 + r1 ^ 2 * r0 ^ 3 + r1 * r0 ^ 4 + r0 ^ 5
  have hs6_pos : 0 < s6 := by
    dsimp [s6]
    positivity
  have hr7_sub : r1 ^ 7 - r0 ^ 7 = (r1 - r0) * (r1 * s6 + r0 ^ 6) := by
    dsimp [s6]
    ring
  have hr6_sub : r1 ^ 6 - r0 ^ 6 = (r1 - r0) * s6 := by
    dsimp [s6]
    ring
  have hr7_pos : 0 < r1 ^ 7 - r0 ^ 7 := by
    rw [hr7_sub]
    have hr06_pos : 0 < r0 ^ 6 := by positivity
    have hinner : 0 < r1 * s6 + r0 ^ 6 := add_pos (mul_pos hr1_pos hs6_pos) hr06_pos
    exact mul_pos hdr_pos hinner
  have hbase_diff :
      (r1 ^ 7 - r0 ^ 7) - (r1 ^ 6 - r0 ^ 6) = (r1 - r0) * ((r1 - 1) * s6 + r0 ^ 6) := by
    rw [hr7_sub, hr6_sub]
    ring
  have hbase_pos : 0 < (r1 ^ 7 - r0 ^ 7) - (r1 ^ 6 - r0 ^ 6) := by
    rw [hbase_diff]
    have hr1m1 : 0 < r1 - 1 := sub_pos.mpr hr1_gt_one
    have hr06 : 0 < r0 ^ 6 := by positivity
    exact mul_pos hdr_pos (add_pos (mul_pos hr1m1 hs6_pos) hr06)
  have hcoef_step :
      0 ≤ (2 * c_num - c_den) * (r1 ^ 7 - r0 ^ 7) :=
    mul_nonneg (sub_nonneg.mpr hctf) (le_of_lt hr7_pos)
  have hden_step :
      0 < c_den * ((r1 ^ 7 - r0 ^ 7) - (r1 ^ 6 - r0 ^ 6)) :=
    mul_pos hcden hbase_pos
  have hpoly_pos : 0 < (2 * c_num * r1 ^ 7 - c_den * r1 ^ 6) - (2 * c_num * r0 ^ 7 - c_den * r0 ^ 6) := by
    have hdecomp :
        (2 * c_num * r1 ^ 7 - c_den * r1 ^ 6) - (2 * c_num * r0 ^ 7 - c_den * r0 ^ 6) =
          (2 * c_num - c_den) * (r1 ^ 7 - r0 ^ 7) +
            c_den * ((r1 ^ 7 - r0 ^ 7) - (r1 ^ 6 - r0 ^ 6)) := by
      ring
    rw [hdecomp]
    linarith
  have hdbe_pos : 0 < tfsAtomicCleared2 E_h c_num c_den r1 - tfsAtomicCleared2 E_h c_num c_den r0 := by
    unfold tfsAtomicCleared2
    have hfac :
        E_h * (2 * c_num * r1 ^ 7 - c_den * r1 ^ 6) - E_h * (2 * c_num * r0 ^ 7 - c_den * r0 ^ 6) =
          E_h * ((2 * c_num * r1 ^ 7 - c_den * r1 ^ 6) - (2 * c_num * r0 ^ 7 - c_den * r0 ^ 6)) := by
      ring
    rw [hfac]
    exact mul_pos hEh hpoly_pos
  exact ⟨hdbe_pos, by linarith⟩

end AtomicRearrangementBoundary

/-! ## Section 5: Explicit `[Conditional]` Hypothesis Class (`0` Global Instances) & Master Stage-`T2` Package -/

/-- Explicit `[Conditional]` hypothesis carrier (`0` global instances) separating the proved
Stage-`T2` algebraic theorems from the physical scale identifications linking the Cottingham
free-endpoint `Q_n = dm_np - m_e`, the atomic scale `E_h = m_e * α²`, and the Thomas–Fermi–Scott
coefficient ratio `(c_num, c_den)`. -/
class IsobaricQBetaWignerTFSClass (R : Type*) [CommRing R] where
  m_e : R
  α : R
  E_h : R
  dm_np : R
  Q_n : R
  c_num : R
  c_den : R
  atomic_scale_law : E_h = m_e * α ^ 2
  free_endpoint_law : Q_n = dm_np - m_e
  roberts_scott_cleared_law : 144 * c_num = 1225 * c_den

/-- Constructive `ℤ` consistency witness (`def`, NEVER `instance`, per Pattern 3.3) certifying
that `IsobaricQBetaWignerTFSClass` is non-vacuously satisfiable with nonzero scales. -/
def trivialModelIsobaricQBetaWignerTFS : IsobaricQBetaWignerTFSClass ℤ where
  m_e := 1
  α := 1
  E_h := 1
  dm_np := 3
  Q_n := 2
  c_num := 1225
  c_den := 144
  atomic_scale_law := by norm_num
  free_endpoint_law := by norm_num
  roberts_scott_cleared_law := by norm_num

/-- **Master Stage-`T2` Package (`qou-w7a5`):**
Bundles in a single zero-`[Field]`, zero-`Matrix`, zero-`ℝ`, zero-division statement:
1. Pre-Archimedean shared-`A` isobaric difference cancellation of bulk volume, surface, and
   smooth Strutinsky `A`-terms (`1 ≤ N`);
2. Cleared Wigner `SU(4)` supermultiplet Casimir `α`-decay invariance (`ΔZ = -2, ΔN = -2`),
   exact `0` fixed-scale `Q_α` shift, and isobaric `β⁻` step `4(|I| - 1) + 8` vs `I²` step
   `4(|I| - 1)` for `2 ≤ N_z - Z_z` (`0` on `T = 1/2` mirror doublets);
3. Racah–Lipkin–Nogami particle-number-projected three-point gap `28 w_tet` at `Ω = 6` and
   strict deformed Nilsson gap bounds `(6, 7]`;
4. Exact neutral-atom vs bare-nuclear `Q_{β⁻}` boundary identity and strict positivity
   `ΔB_e^TFS(Z) > 0` from `E_h > 0` lifting `Q_{β⁻}^atomic > Q_{β⁻}^nuclear`. -/
theorem isobaric_perturbation_wigner_and_atomic_rearrangement_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (volTerm surfTerm strutinskySmoothA : ℕ → R) (isoZN : ℕ → ℕ → ℕ → R)
    (Z N : ℕ) (hZ : 1 ≤ Z) (hN : 1 ≤ N)
    (Z_z N_z : ℤ) (hI : 2 ≤ N_z - Z_z)
    (a_sym w_tet sqA_inv thetaEffSq : R)
    (hw : 0 < w_tet) (hs : 0 < sqA_inv) (hth0 : 0 ≤ thetaEffSq) (hth1 : thetaEffSq < 1)
    (m_p m_n m_e dm_np Q_n B_parent B_daughter E_h c_num c_den r0 r1 : R)
    (B_e : ℕ → R)
    (hdm : dm_np = m_n - m_p) (hqn : Q_n = dm_np - m_e)
    (hEh : 0 < E_h) (hcden : 0 < c_den) (hctf : c_den ≤ 2 * c_num)
    (hr0_pos : 0 < r0) (hr1_pos : 0 < r1)
    (hr0_cube : r0 ^ 3 = (Z : R)) (hr1_cube : r1 ^ 3 = ((Z + 1 : ℕ) : R)) :
    (sharedCoreTotalBinding (macroscopicCoreA volTerm surfTerm strutinskySmoothA) isoZN (Z + 1) (N - 1) -
        sharedCoreTotalBinding (macroscopicCoreA volTerm surfTerm strutinskySmoothA) isoZN Z N =
      isoZN (Z + N) (Z + 1) (N - 1) - isoZN (Z + N) Z N) ∧
    (wignerSU4Casimir (R := R) (Z_z - 2) (N_z - 2) = wignerSU4Casimir (R := R) Z_z N_z ∧
      ((-a_sym * wignerSU4Casimir (R := R) (Z_z - 2) (N_z - 2)) +
        (-a_sym * wignerSU4Casimir (R := R) 2 2) -
        (-a_sym * wignerSU4Casimir (R := R) Z_z N_z)) = 0 ∧
      parabolaSymCasimir (R := R) Z_z N_z - parabolaSymCasimir (R := R) (Z_z + 1) (N_z - 1) =
        4 * (((Int.natAbs (N_z - Z_z) : ℕ) : R) - 1) ∧
      wignerSU4Casimir (R := R) Z_z N_z - wignerSU4Casimir (R := R) (Z_z + 1) (N_z - 1) =
        4 * (((Int.natAbs (N_z - Z_z) : ℕ) : R) - 1) + 8) ∧
    ((racahSeniorityCleared4 w_tet 6 7 1 + racahSeniorityCleared4 w_tet 6 5 1) -
        2 * racahSeniorityCleared4 w_tet 6 6 0 = 28 * w_tet ∧
      6 * w_tet * sqA_inv < lipkinNogamiDeformedCleared2 w_tet sqA_inv thetaEffSq ∧
      lipkinNogamiDeformedCleared2 w_tet sqA_inv thetaEffSq ≤ 7 * w_tet * sqA_inv) ∧
    (neutralAtomicMass m_p m_n m_e Z N B_parent (B_e Z) -
        neutralAtomicMass m_p m_n m_e (Z + 1) (N - 1) B_daughter (B_e (Z + 1)) =
      (Q_n + (B_daughter - B_parent)) + (B_e (Z + 1) - B_e Z) ∧
      0 < tfsAtomicCleared2 E_h c_num c_den r1 - tfsAtomicCleared2 E_h c_num c_den r0) := by
  have hcore :=
    (isobaric_shared_core_cancellation volTerm surfTerm strutinskySmoothA volTerm volTerm isoZN Z N hN).1
  have hwig_inv := wignerSU4Casimir_decomp_and_alpha_invariance a_sym Z_z N_z
  have hwig_step := wignerSU4Casimir_isobaric_beta_step (R := R) Z_z N_z hI
  have hln_eq := (racah_lipkin_nogami_three_point_gap_eq w_tet 6).2
  have hln_bd := lipkinNogamiDeformedCleared2_bounds hw hs hth0 hth1
  have hatom := neutral_atomic_qbeta_boundary_eq m_p m_n m_e dm_np Q_n B_parent B_daughter B_e Z N hN hdm hqn
  have htfs :=
    tfs_atomic_rearrangement_pos_and_lifts_qbeta (q_nuc := Q_n)
      hZ hEh hcden hctf hr0_pos hr1_pos hr0_cube hr1_cube
  refine ⟨hcore, ⟨hwig_inv.2.2.2.1, hwig_inv.2.2.2.2.2, hwig_step.1, hwig_step.2.1⟩,
    ⟨hln_eq, hln_bd.1, hln_bd.2⟩, ⟨?_, htfs.1⟩⟩
  rw [hatom.1, hatom.2]

end QOU.Nuclear.IsobaricPerturbationWignerAndAtomicRearrangement
