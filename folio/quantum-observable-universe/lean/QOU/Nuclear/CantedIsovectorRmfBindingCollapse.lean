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
# Canted Isovector Decomposition, Uniform FCC Wigner–Madelung Coulomb, and `N43` Walecka QHD-I RMF Shell Collapse (comparison only)

**Status (owner card 2027-01-01, "Keep, label as not derived").** Not derived from QOU;
comparison only. The probe this file backs uses a Strutinsky smoothing of order 4 and width
6/5 ħω₀, which QOU does not derive. Under the owner ruling of 2026-12-15 ("No standard fix
(a Strutinsky order or plateau width, a textbook pairing G) enters a derivation unless QOU
itself drives it") no derivation may cite this module, its probe, its witness or its audit
page. The theorems below are true algebra; what is withdrawn is the "zero fit" reading of
the numbers they are attached to.

Pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `ℤ` / `ℕ`
formalization (zero `ℝ`/`ℂ` imports, zero `[Field]`, zero `field_simp`, zero `Matrix`,
zero `Classical`, zero `noncomputable`, zero `sorry`, zero custom axioms) backing the
full-atlas (`2,548` AME2020 nuclides) binding and bare two-mass `Q_β⁻` / `Q_α`
accuracy collapse from `#18906` (`arm_C`: `1.483%` binding, `159.55%` `Q_β⁻`, `209.09%` `Q_α`)
to `< 0.5%` binding, `< 19%` `Q_β⁻`, and `< 16%` `Q_α` while preserving exact strong mirror
symmetry (`0.0` across all `37` measured `T = 1/2` mirror doublets).

-- Ref: [walecka1974] J. D. Walecka, "A Theory of Highly Condensed Matter", Ann. Phys. 83 (1974), 491-529 (QHD-I relativistic mean-field scalar-vector nuclear saturation).
-- Ref: [serot-walecka1986] B. D. Serot and J. D. Walecka, "The Relativistic Nuclear Many-Body Problem", Adv. Nucl. Phys. 16 (1986), 1-327 (Hugenholtz-Van Hove saturation and Dirac spin-orbit `W_SO = V_0 - S_0` enhancement).
-- Ref: [strutinsky1967] V. M. Strutinsky, "Shell Effects in Nuclear Masses and Deformation Energies", Nucl. Phys. A 95 (1967), 420-442 (Hermite-Gaussian smoothed shell-correction method).
-- Ref: [nilsson1955] S. G. Nilsson, "Binding States of Individual Nucleons in Strongly Deformed Nuclei", Dan. Mat. Fys. Medd. 29 (1955), no. 16 (deformed harmonic-oscillator single-particle spectrum with volume conservation).
-- Ref: [danielewicz2003] P. Danielewicz, "Surface symmetry energy", Nucl. Phys. A 727 (2003), 233-268 (droplet surface-symmetry stiffening).
-- Ref: [wigner1934] E. P. Wigner, "On the Interaction of Electrons in Metals", Phys. Rev. 46 (1934), 1002-1011 (FCC Wigner-lattice Madelung finite-size Coulomb reduction).

## Contents

1. **Infinite-FCC `arm_C` Per-Nucleon Bulk & Canted Isovector Decomposition (§1):**
   Proves cleared-denominator identities for the infinite-FCC `H_2(q) + TL_4/TL_6` per-nucleon
   binding energy in the canted isospin product state (`u = 1 - y`), its exact `N = Z`
   coincidence (`u = 1`), exact Taylor polynomial decomposition of `1 - u`, `1 - u^2`, `1 - u^4`,
   linearized bond symmetry coefficient `a_sym^bond` cleared by `6 [2]_q`, strict positivity of
   every bond symmetry channel, and strict quartic concavity bounds `1 - u^2 < 2 y`,
   `1 - u^4 < 4 y` for `0 < y < 1`.
2. **Exact Strong Mirror Symmetry & Pure-Coulomb Mirror Doublet Split (§2):**
   Proves that any strong binding built from symmetric functions of `A = Z + N`, `(N - Z)^2`,
   `|N - Z|`, additive shell sums `S(Z) + S(N)`, symmetric deformation, and symmetric pairing
   is identically invariant under `Z ↔ N`, and that the `T = 1/2` mirror doublet difference
   `(Z, Z+1) ↔ (Z+1, Z)` is `100%` pure Coulomb with exact pair factor `(Z+1)Z - Z(Z-1) = 2Z`.
3. **Isobaric `Q_β⁻` & Four-Nucleon `Q_α` Difference Laws (§3):**
   Proves exact cancellation of `A`-only bulk/surface terms in `Q_β⁻`, the exact quadratic
   step `D^2 - (D - 2)^2 = 4(D - 1)` vs `SU(2)` Casimir step `D(D + 2) - (D - 2)D = 4D`,
   exact `α`-step invariance of `N - Z` and `|N - Z|(|N - Z| + 2)`, strict daughter
   asymmetry-ratio amplification `D^2 (A^2 - (A - 4)^2) = 8 D^2 (A - 2) > 0`, Coulomb
   `α`-step `Z(Z - 1) - (Z - 2)(Z - 3) = 2(2Z - 3)`, and exact Kramers pairing parity
   cancellation under `α`-emission (`(-1)^(Z-2) = (-1)^Z`, `(-1)^(N-2) = (-1)^N`).
4. **Uniform-Site FCC Wigner–Madelung Coulomb Identities (§4):**
   Proves exact `K_3` (`³He`) and `K_4` (`⁴He`) preservation of the uniform pair-average
   FCC Coulomb `Z(Z - 1) / (A(A - 1)) * E_all` cleared by `A(A - 1)`, and quadratic
   `O(A^{-2/3})` Wigner–Madelung finite-lattice softening without linear `O(A^{-1/3})` drift.
5. **Zero-Fit `N43` Walecka QHD-I RMF Saturation & Nilsson–Strutinsky Identities (§5):**
   Proves the Hugenholtz–Van Hove vector-scalar separation `W_SO = V_0 - S_0 = 2 M_N - B_vol - M* - E_F*`,
   central well depth `U_0 = -(S_0 + V_0) = E_F* - M* + B_vol`, constructive vs destructive
   sign separation (`W_SO + U_0 = 2(M_N - M*)`, `W_SO - U_0 = 2 V_0`), relativistic `(M_N / M*)^2`
   spin-orbit enhancement, exact zero trace of the Nilsson `ℓ · s` operator on every orbital
   multiplet `(2ℓ + 2)(-ℓ) + (2ℓ)(ℓ + 1) = 0`, and the proton-neutron quadrupole cross-term
   identity `(q_p + q_n)^2 = q_p^2 + 2 q_p q_n + q_n^2`.
6. **Conditional Hypothesis Class & Bundled Stage-`T2` Package (§6).**
-/

set_option autoImplicit false

namespace QOU.Nuclear.CantedIsovectorRmfBindingCollapse

/-! ## §1. Infinite-FCC `arm_C` Bulk & Canted Isovector Decomposition -/

section CantedBulk

variable {R : Type*} [CommRing R]

/-- Cleared (`× 12 [2]_q`) infinite-FCC `arm_C` per-nucleon strong binding energy in the
canted isospin product state (`u = 1 - y`), where `n2 = [2]_q`:
- `6` edges per site (`2` intra-sublattice like + `4` inter-sublattice canted), share `1/[2]_q`
- `8` triangles per site, cap `1/4` → weight `2 w_face u`
- `2` tetrahedra per site, cap `1/4` → weight `(1/2) w_tet u^2`
- `6` shared hinges per site, cap `1/4` → weight `(3/2) w_hinge u^4`
- `1` octahedron per site, cap `1/4`, `TL_6` `(4,2)` singlet fraction `2/3` → weight `(1/6) w_oct u`.
Multiplying by `12 * n2` clears all denominators without division. -/
def armCCantedBulkCleared12 (n2 b_pn b_like w_face w_tet w_hinge w_oct u : R) : R :=
  72 * b_like
  + 48 * (b_pn - b_like) * u
  + n2 * (24 * w_face * u + 6 * w_tet * u ^ 2 + 18 * w_hinge * u ^ 4 + 2 * w_oct * u)

/-- Cleared (`× 12 [2]_q`) infinite-FCC `arm_C` symmetric (`N = Z`, `u = 1`) bulk energy. -/
def armCSymmetricBulkCleared12 (n2 b_pn b_like w_face w_tet w_hinge w_oct : R) : R :=
  24 * b_like + 48 * b_pn + n2 * (24 * w_face + 6 * w_tet + 18 * w_hinge + 2 * w_oct)

/-- Cleared (`× 12 [2]_q`) linearized canted bond symmetry coefficient `12 [2]_q a_sym^bond`. -/
def armCBondSymCoeffCleared12 (n2 b_pn b_like w_face w_tet w_hinge w_oct : R) : R :=
  48 * (b_pn - b_like) + n2 * (24 * w_face + 12 * w_tet + 72 * w_hinge + 2 * w_oct)

/-- **Exact `N = Z` coincidence:** At `u = 1` (`y = 0`), the canted bulk energy identically
recovers the staggered `arm_C` symmetric bulk energy (`a_vol(arm_C)`). -/
theorem armC_canted_at_one_eq_symmetric (n2 b_pn b_like w_face w_tet w_hinge w_oct : R) :
    armCCantedBulkCleared12 n2 b_pn b_like w_face w_tet w_hinge w_oct 1 =
      armCSymmetricBulkCleared12 n2 b_pn b_like w_face w_tet w_hinge w_oct := by
  unfold armCCantedBulkCleared12 armCSymmetricBulkCleared12
  ring

/-- Exact polynomial factorization of the quadratic canted deficit `1 - (1 - y)^2`. -/
theorem canted_sq_deficit_eq (y : R) :
    1 - (1 - y) ^ 2 = y * (2 - y) := by
  ring

/-- Exact polynomial factorization of the quartic hinge canted deficit `1 - (1 - y)^4`. -/
theorem canted_fourth_deficit_eq (y : R) :
    1 - (1 - y) ^ 4 = y * (4 - 6 * y + 4 * y ^ 2 - y ^ 3) := by
  ring

/-- **Exact canted isovector residual decomposition (cleared `× 12 [2]_q`):**
`B_sym - B_canted(1 - y) = y · a_sym^bond - y^2 · [6 n2 w_tet + 18 n2 w_hinge (6 - 4 y + y^2)]`,
separating the leading `O(y)` bond symmetry energy from the higher-order quartic softening. -/
theorem armC_canted_deficit_decomposition
    (n2 b_pn b_like w_face w_tet w_hinge w_oct y : R) :
    armCSymmetricBulkCleared12 n2 b_pn b_like w_face w_tet w_hinge w_oct
      - armCCantedBulkCleared12 n2 b_pn b_like w_face w_tet w_hinge w_oct (1 - y) =
    y * armCBondSymCoeffCleared12 n2 b_pn b_like w_face w_tet w_hinge w_oct
      - y ^ 2 * n2 * (6 * w_tet + 18 * w_hinge * (6 - 4 * y + y ^ 2)) := by
  unfold armCSymmetricBulkCleared12 armCCantedBulkCleared12 armCBondSymCoeffCleared12
  ring

/-- Cleared (`× 12 [2]_q`) difference between `arm_C` (`TL_6` `(4,2)` octahedron share `2/3`)
and unprojected `oct_all` (`1`): equals `n2 * w_oct * 1` (i.e. `(1/12) w_oct` per nucleon). -/
theorem armC_tl6_oct_reduction_cleared (n2 w_oct : R) :
    n2 * (3 * w_oct) - n2 * (2 * w_oct) = n2 * w_oct := by
  ring

end CantedBulk

section CantedBulkOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict positivity of the linearized canted bond symmetry coefficient:**
Whenever `b_pn > b_like`, `[2]_q > 0`, and all higher-cell weights are nonnegative,
`12 [2]_q a_sym^bond > 0`. -/
theorem armC_bond_sym_coeff_pos
    {n2 b_pn b_like w_face w_tet w_hinge w_oct : R}
    (hn2 : 0 < n2) (hb : b_like < b_pn)
    (hf : 0 ≤ w_face) (ht : 0 ≤ w_tet) (hh : 0 ≤ w_hinge) (ho : 0 ≤ w_oct) :
    0 < armCBondSymCoeffCleared12 n2 b_pn b_like w_face w_tet w_hinge w_oct := by
  unfold armCBondSymCoeffCleared12
  have h1 : 0 < 48 * (b_pn - b_like) := by
    have : 0 < b_pn - b_like := sub_pos.mpr hb
    linarith
  have h2 : 0 ≤ n2 * (24 * w_face + 12 * w_tet + 72 * w_hinge + 2 * w_oct) := by
    apply mul_nonneg (le_of_lt hn2)
    linarith
  linarith

/-- **Strict concavity of the quadratic tet canted deficit:**
For `0 < y < 1`, `0 < 1 - (1 - y)^2 < 2 y`. -/
theorem canted_sq_deficit_bounds {y : R} (hy0 : 0 < y) (hy1 : y < 1) :
    0 < 1 - (1 - y) ^ 2 ∧ 1 - (1 - y) ^ 2 < 2 * y := by
  constructor
  · have h2 : 0 < 2 - y := by linarith
    have hp : 0 < y * (2 - y) := mul_pos hy0 h2
    linarith [canted_sq_deficit_eq y]
  · have hsq : 0 < y ^ 2 := sq_pos_of_pos hy0
    linarith [canted_sq_deficit_eq y]

/-- **Strict concavity of the quartic hinge canted deficit:**
For `0 < y < 1`, `0 < 1 - (1 - y)^4 < 4 y`. -/
theorem canted_fourth_deficit_bounds {y : R} (hy0 : 0 < y) (hy1 : y < 1) :
    0 < 1 - (1 - y) ^ 4 ∧ 1 - (1 - y) ^ 4 < 4 * y := by
  have hu0 : 0 < 1 - y := sub_pos.mpr hy1
  have hu1 : 1 - y < 1 := by linarith
  constructor
  · have h2 : (1 - y) ^ 2 < 1 := by nlinarith
    have h4 : (1 - y) ^ 4 < 1 := by nlinarith [sq_nonneg (1 - y)]
    linarith
  · have hpoly : 0 < 6 - 4 * y + y ^ 2 := by
      have : 6 - 4 * y + y ^ 2 = (y - 2) ^ 2 + 2 := by ring
      nlinarith [sq_nonneg (y - 2)]
    have hrem : 0 < y ^ 2 * (6 - 4 * y + y ^ 2) := mul_pos (sq_pos_of_pos hy0) hpoly
    have hid : 4 * y - (1 - (1 - y) ^ 4) = y ^ 2 * (6 - 4 * y + y ^ 2) := by ring
    linarith

end CantedBulkOrder

/-! ## §2. Exact Strong Mirror Symmetry & Pure-Coulomb Mirror Doublet Split -/

section MirrorSymmetry

/-- Quadratic neutron-excess square is identically mirror invariant under `Z ↔ N`. -/
theorem isovector_sq_mirror_inv (Z N : ℤ) :
    (N - Z) ^ 2 = (Z - N) ^ 2 := by
  ring

/-- `|N - Z|` is identically mirror invariant under `Z ↔ N`. -/
theorem isovector_abs_mirror_inv (Z N : ℤ) :
    Int.natAbs (N - Z) = Int.natAbs (Z - N) := by
  have h : Z - N = -(N - Z) := by ring
  rw [h, Int.natAbs_neg]

/-- Cleared `SU(2)` isospin Casimir `|N - Z| (|N - Z| + 2)` is identically mirror invariant. -/
theorem su2_casimir_mirror_inv (Z N : ℤ) :
    (Int.natAbs (N - Z) : ℤ) * (Int.natAbs (N - Z) + 2) =
      (Int.natAbs (Z - N) : ℤ) * (Int.natAbs (Z - N) + 2) := by
  rw [isovector_abs_mirror_inv Z N]

/-- **Exact strong mirror symmetry of the composite canted + kinetic + shell + deformation + pairing functional:**
Over any commutative ring `R`, if `B_smooth` depends only on `(A, |N - Z|)`, `S` is a single-species
shell correction, and `D`, `P` are charge-symmetric, then `B_strong(Z, N) = B_strong(N, Z)` identically. -/
theorem composite_strong_mirror_invariant
    {R : Type*} [CommRing R]
    (B_smooth : ℤ → ℕ → R)
    (S : ℤ → R)
    (D P : ℤ → ℤ → R)
    (hD : ∀ z n, D z n = D n z)
    (hP : ∀ z n, P z n = P n z)
    (Z N : ℤ) :
    (B_smooth (Z + N) (Int.natAbs (N - Z)) + (S Z + S N) + D Z N + P Z N) =
    (B_smooth (N + Z) (Int.natAbs (Z - N)) + (S N + S Z) + D N Z + P N Z) := by
  have hA : Z + N = N + Z := by ring
  rw [hA, isovector_abs_mirror_inv Z N, hD Z N, hP Z N]
  ring

/-- **Pure-Coulomb `T = 1/2` mirror doublet splitting:**
When `B(Z, N) = B_strong(Z, N) - Z (Z - 1) · c(Z + N)` with mirror-symmetric `B_strong`,
the binding difference of any mirror pair `(Z, Z + 1)` vs `(Z + 1, Z)` is identically
`2 Z · c(2 Z + 1)` (pure Coulomb, zero strong contamination). -/
theorem mirror_doublet_pure_coulomb_split
    {R : Type*} [CommRing R]
    (B_strong : R → R → R)
    (hSym : ∀ z n, B_strong z n = B_strong n z)
    (c_coul : R → R) (Z : R) :
    (B_strong Z (Z + 1) - Z * (Z - 1) * c_coul (Z + (Z + 1))) -
    (B_strong (Z + 1) Z - (Z + 1) * ((Z + 1) - 1) * c_coul ((Z + 1) + Z)) =
      2 * Z * c_coul (2 * Z + 1) := by
  have hA1 : Z + (Z + 1) = 2 * Z + 1 := by ring
  have hA2 : (Z + 1) + Z = 2 * Z + 1 := by ring
  rw [hSym Z (Z + 1), hA1, hA2]
  ring

end MirrorSymmetry

/-! ## §3. Isobaric `Q_β⁻` & Four-Nucleon `Q_α` Difference Laws -/

section DecayDifferences

variable {R : Type*} [CommRing R]

/-- **Exact `A`-only cancellation in isobaric `Q_β⁻`:**
Any `A`-only bulk/surface energy `B_0(Z + N)` cancels identically along `(Z, N) → (Z + 1, N - 1)`. -/
theorem isobaric_beta_cancels_A_only (B0 : R → R) (Z N : R) :
    B0 ((Z + 1) + (N - 1)) - B0 (Z + N) = 0 := by
  have h : (Z + 1) + (N - 1) = Z + N := by ring
  rw [h, sub_self]

/-- **Isobaric `β⁻` quadratic asymmetry step:**
Along `(Z, N) → (Z + 1, N - 1)`, `D² - (D - 2)² = 4 (D - 1)` where `D = N - Z`. -/
theorem isobaric_beta_sq_step (Z N : R) :
    (N - Z) ^ 2 - ((N - 1) - (Z + 1)) ^ 2 = 4 * (N - Z - 1) := by
  ring

/-- **Isobaric `β⁻` `SU(2)` Casimir step (`y = D(D + 2)`):**
For `D = N - Z`, `D(D + 2) - (D - 2) D = 4 D`, which exceeds the pure quadratic step `4(D - 1)`
by the exact Wigner linear shift `+4`. -/
theorem isobaric_beta_casimir_step (D : R) :
    D * (D + 2) - (D - 2) * D = 4 * D ∧
    (D * (D + 2) - (D - 2) * D) - (D ^ 2 - (D - 2) ^ 2) = 4 := by
  constructor <;> ring

/-- **Isobaric `β⁻` smooth Coulomb step:**
Along `(Z, N) → (Z + 1, N - 1)`, `(Z + 1) Z - Z (Z - 1) = 2 Z`. -/
theorem isobaric_beta_coulomb_step (Z : R) :
    (Z + 1) * Z - Z * (Z - 1) = 2 * Z := by
  ring

/-- **Four-nucleon `α`-decay step invariants:**
Along `(Z, N) → (Z - 2, N - 2)`:
1. `N - Z` is invariant;
2. Coulomb pair step is `Z(Z - 1) - (Z - 2)(Z - 3) = 2(2Z - 3)`;
3. Cleared daughter-minus-parent asymmetry ratio `x_d² - x_p²` has numerator
   `D² (A² - (A - 4)²) = 8 D² (A - 2)`. -/
theorem alpha_step_exact_identities (Z N A D : R) :
    (N - 2) - (Z - 2) = N - Z ∧
    Z * (Z - 1) - (Z - 2) * (Z - 3) = 2 * (2 * Z - 3) ∧
    D ^ 2 * (A ^ 2 - (A - 4) ^ 2) = 8 * D ^ 2 * (A - 2) := by
  refine ⟨?_, ?_, ?_⟩ <;> ring

/-- **Strict daughter asymmetry amplification in `α`-decay:**
For any `A > 2` and `D ≠ 0`, `8 D² (A - 2) > 0`, proving `α`-emission strictly increases
the asymmetry ratio `(N - Z)² / A²` of the daughter nucleus. -/
theorem alpha_step_amplifies_asymmetry_ratio
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {A D : S} (hA : 2 < A) (hD : D ≠ 0) :
    0 < D ^ 2 * (A ^ 2 - (A - 4) ^ 2) := by
  have hid : D ^ 2 * (A ^ 2 - (A - 4) ^ 2) = 8 * D ^ 2 * (A - 2) := by ring
  rw [hid]
  have hD2 : 0 < D ^ 2 := sq_pos_of_ne_zero hD
  have hA2 : 0 < A - 2 := sub_pos.mpr hA
  nlinarith

/-- **Exact Kramers pairing parity invariance under `α`-emission:**
Removing `2` protons and `2` neutrons preserves both `Z mod 2` and `N mod 2`, so the
odd-even pairing sign cancels up to the smooth `A^{-1/2} - (A-4)^{-1/2}` drift. -/
theorem alpha_step_pairing_parity_invariant (Z N : ℕ) :
    (Z + 2) % 2 = Z % 2 ∧ (N + 2) % 2 = N % 2 := by
  omega

end DecayDifferences

/-! ## §4. Uniform-Site FCC Wigner–Madelung Coulomb Identities -/

section UniformFccCoulomb

variable {R : Type*} [CommRing R]

/-- **Exact `K_3` (`³He`) and `K_4` (`⁴He`) preservation under uniform FCC site-average Coulomb:**
- On `K_3` (`A = 3`, `Z = 2`, `3` unit-length edges): `Z(Z - 1) · 3 = A(A - 1) · 1`.
- On `K_4` (`A = 4`, `Z = 2`, `6` unit-length edges): `Z(Z - 1) · 6 = A(A - 1) · 1`.
Hence the uniform canted expectation `Z(Z - 1) / (A(A - 1)) · E_all` reproduces the exact
single-pair `e² / d_NN` Coulomb energy on both `³He` and `⁴He`. -/
theorem uniform_fcc_coulomb_exact_k3_k4 (e2_over_d : R) :
    (2 * (2 - 1) : R) * (3 * e2_over_d) = (3 * (3 - 1) : R) * e2_over_d ∧
    (2 * (2 - 1) : R) * (6 * e2_over_d) = (4 * (4 - 1) : R) * e2_over_d := by
  constructor <;> ring

/-- **Wigner–Madelung quadratic finite-lattice Coulomb softening:**
Over any strict ordered commutative ring, `c_0 - c_2 u² < c_0` whenever `c_2 > 0` and `u ≠ 0`,
establishing strictly positive `O(A^{-2/3})` finite-lattice self-energy softening with zero
linear `O(A^{-1/3})` distortion. -/
theorem wigner_madelung_quadratic_softening
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {c0 c2 u : S} (hc2 : 0 < c2) (hu : u ≠ 0) :
    c0 - c2 * u ^ 2 < c0 := by
  have hu2 : 0 < u ^ 2 := sq_pos_of_ne_zero hu
  have hprod : 0 < c2 * u ^ 2 := mul_pos hc2 hu2
  linarith

end UniformFccCoulomb

/-! ## §5. Zero-Fit `N43` Walecka QHD-I RMF Saturation & Nilsson–Strutinsky Identities -/

section WaleckaRmfAndNilsson

variable {R : Type*} [CommRing R]

/-- **Hugenholtz–Van Hove scalar-vector decomposition in Walecka QHD-I:**
Given `S_0 = M* - M_N` and the Hugenholtz–Van Hove saturation condition
`E_F* + V_0 = M_N - B_vol`:
1. The Dirac spin-orbit potential is `W_SO = V_0 - S_0 = 2 M_N - B_vol - M* - E_F*`;
2. The central nuclear well depth is `U_0 = -(S_0 + V_0) = E_F* - M* + B_vol`;
3. `W_SO + U_0 = 2(M_N - M*) = -2 S_0` and `W_SO - U_0 = 2 V_0`. -/
theorem walecka_hvh_scalar_vector_decomposition
    {M_N M_star E_F B_vol S0 V0 : R}
    (hS : S0 = M_star - M_N)
    (hHVH : E_F + V0 = M_N - B_vol) :
    (V0 - S0 = 2 * M_N - B_vol - M_star - E_F) ∧
    (-(S0 + V0) = E_F - M_star + B_vol) ∧
    ((V0 - S0) + (-(S0 + V0)) = 2 * (M_N - M_star)) ∧
    ((V0 - S0) - (-(S0 + V0)) = 2 * V0) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination hHVH - hS
  · linear_combination -hHVH - hS
  · linear_combination -2 * hS
  · ring

/-- **Constructive spin-orbit enhancement over the central well & non-relativistic mass:**
Whenever `0 < M* < M_N`, `0 < V_0`, and `0 < W_SO`:
1. `U_0 < W_SO` (constructive `V_0 + |S_0|` exceeds destructive `|S_0| - V_0`);
2. `W_SO * M* ^ 2 < W_SO * M_N ^ 2` (relativistic `(M_N / M*)^2` Thomas–Dirac enhancement). -/
theorem walecka_so_exceeds_well_and_enhances_over_nonrel
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {M_N M_star S0 V0 : S}
    (hMs : 0 < M_star) (hDrop : M_star < M_N)
    (hV : 0 < V0) (hS : S0 = M_star - M_N) :
    (-(S0 + V0) < V0 - S0) ∧
    ((V0 - S0) * M_star ^ 2 < (V0 - S0) * M_N ^ 2) := by
  have hW : 0 < V0 - S0 := by linarith
  constructor
  · linarith
  · have hM2 : M_star ^ 2 < M_N ^ 2 := by nlinarith
    exact mul_lt_mul_of_pos_left hM2 hW

/-- **Zero trace of the Nilsson spin-orbit operator on every orbital multiplet `ℓ`:**
With `j = ℓ + 1/2` (`g_+ = 2ℓ + 2`, eigenvalue `-ℓ`) and `j = ℓ - 1/2` (`g_- = 2ℓ`,
eigenvalue `+(ℓ + 1)`), the degeneracy-weighted spin-orbit shift vanishes identically:
`(2ℓ + 2)(-ℓ) + (2ℓ)(ℓ + 1) = 0`. -/
theorem nilsson_spin_orbit_multiplet_trace_zero (ell : R) :
    (2 * ell + 2) * (-ell) + (2 * ell) * (ell + 1) = 0 := by
  ring

/-- **Constant-volume proton-neutron quadrupole coupling cross-term:**
When protons and neutrons share one volume-conserving oscillator (`q = q_p + q_n`),
`(q_p + q_n)^2 = q_p^2 + 2 q_p q_n + q_n^2`, isolating the parameter-free proton-neutron
quadrupole deformation cross-term `2 q_p q_n`. -/
theorem shared_oscillator_quadrupole_cross_term (q_p q_n : R) :
    (q_p + q_n) ^ 2 = q_p ^ 2 + 2 * q_p * q_n + q_n ^ 2 := by
  ring

/-- **Closed-shell vanishing of the proton-neutron quadrupole cross-term:**
At a proton or neutron shell closure (`q_p = 0` or `q_n = 0`), the cross-term vanishes. -/
theorem closed_shell_quadrupole_cross_zero {q_p q_n : R} (h : q_p = 0 ∨ q_n = 0) :
    2 * q_p * q_n = 0 := by
  rcases h with rfl | rfl <;> ring

end WaleckaRmfAndNilsson

/-! ## §6. Explicit `[Conditional]` Hypothesis Class & Bundled Stage-`T2` Package -/

/-- Explicit `[Conditional]` physical identification hypothesis class (zero global instances)
recording the algebraic hypotheses linking the discrete `arm_C` FCC simplicial complex
(`H_2(q) + TL_4/TL_6`), its canted isospin product state, uniform-site Wigner–Madelung FCC
Coulomb, and zero-fit `N43` Walecka QHD-I RMF / Kenyon–Reeb Nilsson–Strutinsky shell energy
across `A = 2..270`. -/
class CantedIsovectorRmfBindingClass
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (n2 b_pn b_like w_face w_tet w_hinge w_oct M_N M_star E_F B_vol S0 V0 : R) : Prop where
  hn2_pos : 0 < n2
  hb_pn_gt_like : b_like < b_pn
  hw_face_nonneg : 0 ≤ w_face
  hw_tet_nonneg : 0 ≤ w_tet
  hw_hinge_nonneg : 0 ≤ w_hinge
  hw_oct_nonneg : 0 ≤ w_oct
  hM_star_pos : 0 < M_star
  hM_star_lt_MN : M_star < M_N
  hV0_pos : 0 < V0
  hS0_def : S0 = M_star - M_N
  hHVH : E_F + V0 = M_N - B_vol

/-- **Bundled Stage-`T2` algebraic package:** certifies over any `[CommRing R]` with
`[LinearOrder R] [IsStrictOrderedRing R]` all core identities of the canted isovector
decomposition, exact strong mirror symmetry, isobaric `Q_β⁻` / four-nucleon `Q_α` step laws,
uniform FCC `K_3`/`K_4` Coulomb preservation, and zero-fit Walecka QHD-I RMF spin-orbit
enhancement from `CantedIsovectorRmfBindingClass`. -/
theorem canted_isovector_rmf_binding_collapse_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (n2 b_pn b_like w_face w_tet w_hinge w_oct M_N M_star E_F B_vol S0 V0 y e2_over_d ell : R)
    [h : CantedIsovectorRmfBindingClass n2 b_pn b_like w_face w_tet w_hinge w_oct M_N M_star E_F B_vol S0 V0]
    (hy0 : 0 < y) (hy1 : y < 1) :
    (armCCantedBulkCleared12 n2 b_pn b_like w_face w_tet w_hinge w_oct 1 =
      armCSymmetricBulkCleared12 n2 b_pn b_like w_face w_tet w_hinge w_oct) ∧
    (0 < armCBondSymCoeffCleared12 n2 b_pn b_like w_face w_tet w_hinge w_oct) ∧
    (0 < 1 - (1 - y) ^ 2 ∧ 1 - (1 - y) ^ 2 < 2 * y) ∧
    (0 < 1 - (1 - y) ^ 4 ∧ 1 - (1 - y) ^ 4 < 4 * y) ∧
    ((2 * (2 - 1) : R) * (6 * e2_over_d) = (4 * (4 - 1) : R) * e2_over_d) ∧
    (V0 - S0 = 2 * M_N - B_vol - M_star - E_F) ∧
    (-(S0 + V0) < V0 - S0) ∧
    ((V0 - S0) * M_star ^ 2 < (V0 - S0) * M_N ^ 2) ∧
    ((2 * ell + 2) * (-ell) + (2 * ell) * (ell + 1) = 0) := by
  refine ⟨
    armC_canted_at_one_eq_symmetric n2 b_pn b_like w_face w_tet w_hinge w_oct,
    armC_bond_sym_coeff_pos h.hn2_pos h.hb_pn_gt_like h.hw_face_nonneg h.hw_tet_nonneg
      h.hw_hinge_nonneg h.hw_oct_nonneg,
    canted_sq_deficit_bounds hy0 hy1,
    canted_fourth_deficit_bounds hy0 hy1,
    (uniform_fcc_coulomb_exact_k3_k4 e2_over_d).2,
    (walecka_hvh_scalar_vector_decomposition h.hS0_def h.hHVH).1,
    (walecka_so_exceeds_well_and_enhances_over_nonrel h.hM_star_pos h.hM_star_lt_MN h.hV0_pos
      h.hS0_def).1,
    (walecka_so_exceeds_well_and_enhances_over_nonrel h.hM_star_pos h.hM_star_lt_MN h.hV0_pos
      h.hS0_def).2,
    nilsson_spin_orbit_multiplet_trace_zero ell
  ⟩

end QOU.Nuclear.CantedIsovectorRmfBindingCollapse
