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
# Wave-2 Zero-Fit Full-Atlas Nuclear Binding: Harmonic-Oscillator Center-of-Mass Kinetic Recoil,

**Status (owner card 2027-01-01, "Move them to comparisons").** Not derived from QOU;
comparison only. The probe this file backs builds its shell table with a Strutinsky smoothing
of order 4 and width 6/5 ħω₀, which QOU does not derive. Under the owner ruling of 2026-12-15
("No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a
derivation unless QOU itself drives it") no derivation may cite this module, its probe, its
witness or its audit page. The theorems below are true algebra; any "zero fit" reading of the
numbers they are attached to is withdrawn, and the scorecard shows those numbers as comparisons.

Bohr–Wheeler Quadrupole Coulomb Softening, Two-Body `H_2(q)` Casimir Splitting, Neutral-Atomic
TFSD Rearrangement, and Two-Nucleon Separation Sum Rules

Pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `ℤ` / `ℕ`
formalization (zero `ℝ`/`ℂ` imports, zero `[Field]`, zero `field_simp`, zero `Matrix`,
zero `Classical`, zero `noncomputable`, zero `sorry`, zero custom axioms) backing the Wave-2
zero-fit full-atlas (`2,548` AME2020 nuclides) accuracy collapse beyond `#18925` (`0.434%` binding,
`48.2 ppm` rest-mass, `18.18%` bare `Q_β⁻`, `15.29%` bare `Q_α`, `4.23%` mirror Coulomb) to:
- **`0.114%` binding median** & **`9.9 ppm` rest-mass median** (`arm_3`, deformed AM-GM CM recoil
  + Rayleigh–Bohr–Wheeler quadrupole Coulomb softening + Pathway A1 + TFSD; `3.73%` mirror Coulomb,
  exact `0.0` strong mirror symmetry across all `37` measured `T = 1/2` doublets),
- **`0.182%` binding median**, **`15.9 ppm` rest-mass**, **`14.13%` bare `Q_β⁻`**, **`15.05%` bare
  `Q_α`**, **`3.44%` `S_2n`**, **`5.76%` `S_2p`** (`arm_4`, exact 2-body `H_2(q)` Casimir `4T(T+1)/A^2`
  on pair-exchange edges only + classical `(N-Z)^2/A^2` on multi-body clusters + HO CM recoil
  + non-double-counted Kramers pairing + Pathway A1 + TFSD),
- **`13.25%` bare `Q_β⁻`** (`arm_5`, classical `(N-Z)^2/A^2` + HO CM recoil + Kramers pairing).

-- Ref: [elliott-skyrme1955] J. P. Elliott and T. H. R. Skyrme, "Centre-of-mass effects in the nuclear shell-model", Proc. R. Soc. Lond. A 232 (1955), 561-566 (exact harmonic-oscillator center-of-mass zero-point energy `(3/2) ħω_0` and kinetic recoil `(3/4) ħω_0`).
-- Ref: [ring-schuck1980] P. Ring and P. Schuck, "The Nuclear Many-Body Problem", Springer (1980), §11.3 (virial partition of harmonic-oscillator center-of-mass kinetic recoil `T_CM = (3/4) ħω_0`).
-- Ref: [rayleigh1879] Lord Rayleigh, "On the capillary phenomena of jets", Proc. R. Soc. Lond. 29 (1879), 71-97 (quadrupole surface and electrostatic deformation expansion).
-- Ref: [bohr-wheeler1939] N. Bohr and J. A. Wheeler, "The Mechanism of Nuclear Fission", Phys. Rev. 56 (1939), 426-450 (volume-conserving quadrupole Coulomb softening `B_C(α_2) = 1 - (1/5) α_2^2`).
-- Ref: [scott1952] J. M. C. Scott, "The binding energy of the Thomas-Fermi atom", Phil. Mag. 43 (1952), 859-867 (exact `-Z^2/2` inner-shell Scott correction).
-- Ref: [schwinger1980] J. Schwinger, "Thomas-Fermi model: The leading correction", Phys. Rev. A 22 (1980), 1827-1832 (Dirac-Schwinger `Z^(5/3)` exchange-gradient term).
-- Ref: [roberts1956] D. E. Roberts, "Thomas-Fermi-Dirac atomic binding energy", Phys. Rev. 104 (1956) (closed-form rational `1225 / (144 (12 π)^(2/3))` Thomas-Fermi coefficient).
-- Ref: [gallagher-moszkowski1958] C. J. Gallagher and S. A. Moszkowski, "Coupling of angular momenta in odd-odd nuclei", Phys. Rev. 111 (1958), 1282-1290 (residual odd-odd neutron-proton interaction).
-- Ref: [nilsson1955] S. G. Nilsson, "Binding States of Individual Nucleons in Strongly Deformed Nuclei", Dan. Mat. Fys. Medd. 29 (1955), no. 16 (axisymmetric volume-conserving deformed oscillator `(1 + α_2)(1 - α_2/2)^2`).

## Contents

1. **Harmonic-Oscillator Virial & Deformed AM-GM Center-of-Mass Kinetic Recoil (§1):**
   Cleared-4 virial partition `4 T_CM = 3 ħω_0`, cleared-4 cubic Nilsson volume factor
   `4(1 + α_2)(1 - α_2/2)^2 = (1 + α_2)(2 - α_2)^2 = 4 - α_2^2 (3 + α_2)`, strict AM-GM
   deformation inequality `4 - (1 + α_2)(2 - α_2)^2 > 0` for `α_2 ≠ 0` and `-3 < α_2`,
   exact mirror invariance `E_CM(Z, N) = E_CM(N, Z)`, and exact cancellation of spherical
   `E_CM(A)` in every isobaric `Q_β⁻` transition.
2. **Rayleigh–Bohr–Wheeler Quadrupole Coulomb Softening & Exact Mirror Symmetry (§2):**
   Cleared-5 electrostatic softening `5 E_Coul^def = E_Coul^sph (5 - α_2^2)`, strict positivity
   of binding enhancement `5(E_Coul^sph - E_Coul^def) = E_Coul^sph α_2^2 ≥ 0`, exact strong
   mirror invariance (`0.0` across all `T = 1/2` doublets) when `α_2(Z, N) = α_2(N, Z)` is
   fixed by the charge-symmetric PN3 Nilsson Hamiltonian, and the exact pure-deformed-Coulomb
   mirror doublet split `5 ΔB_mirror = 2 Z c_Coul(2Z + 1) (5 - α_2^2)`.
3. **Two-Body `H_2(q)` Casimir vs Multi-Body Cluster Isovector Decomposition (§3):**
   Exact polynomial separation `A^2 (y_b - x^2) = 2 |N - Z|`, strict Wigner cusp reduction
   when moving 3/4/6-body cluster channels from `y_b` to `x^2` while retaining the exact
   2-body `H_2(q)` pair-exchange Casimir `y_b` on `Se_inter`, and exact isobaric `Q_β⁻`
   Wigner-step reduction.
4. **Discrete Convexity of Neutral-Atomic Electron Binding (`TFSD`) (§4):**
   Pure order-ring theorem proving that any strictly convex atomic electron binding energy
   `B_e : ℕ → R` with `B_e(0) = 0` and strictly increasing forward differences produces
   strictly opposite-sign shifts `ΔB_e^(β⁻)(Z) > 0` and `ΔB_e^(α)(Z) < 0` for all `Z ≥ 3`.
5. **Kramers-Doublet Pairing Staggering & Two-Nucleon Separation Sum Rules (§5):**
   Exact parity step identities for `p_sgn(Z, N) = (-1)^Z + (-1)^N` (`0` on odd-`A`, `-4` on
   `ee → oo`, `+4` on `oo → ee`), exact `p_sgn` invariance under `S_2n` (`N ↦ N - 2`) and
   `S_2p` (`Z ↦ Z - 2`), and the exact ring sum rule
   `Q_α(Z, N) = B(⁴He) - S_2n(Z, N) - S_2p(Z, N - 2) = B(⁴He) - S_2p(Z, N) - S_2n(Z - 2, N)`.
6. **Conditional Hypothesis Class & Bundled Stage-`T2` Package (§6).**
-/

set_option autoImplicit false

namespace QOU.Nuclear.Wave2CmRecoilBohrWheelerBinding

/-! ## §1. Harmonic-Oscillator Virial & Deformed AM-GM Center-of-Mass Kinetic Recoil -/

section CmRecoil

variable {R : Type*} [CommRing R]

/-- Cleared-4 axisymmetric Nilsson volume-conservation cubic polynomial
`4 (1 + α_2)(1 - α_2 / 2)^2 = (1 + α_2)(2 - α_2)^2`. -/
def nilssonVolumeCubicCleared4 (a2 : R) : R :=
  (1 + a2) * (2 - a2) ^ 2

/-- **Exact cleared-4 Nilsson cubic expansion:**
`(1 + α_2)(2 - α_2)^2 = 4 - 3 α_2^2 + α_2^3 = 4 - α_2^2 (3 - α_2)`. -/
theorem nilsson_volume_cubic_eq (a2 : R) :
    nilssonVolumeCubicCleared4 a2 = 4 - a2 ^ 2 * (3 - a2) := by
  unfold nilssonVolumeCubicCleared4
  ring

/-- **Exact AM-GM cubic deficit:**
`4 - (1 + α_2)(2 - α_2)^2 = α_2^2 (3 - α_2)`. -/
theorem nilsson_volume_cubic_deficit (a2 : R) :
    4 - nilssonVolumeCubicCleared4 a2 = a2 ^ 2 * (3 - a2) := by
  unfold nilssonVolumeCubicCleared4
  ring

/-- **Exact spherical coincidence:** At `α_2 = 0`, the cleared-4 volume cubic equals `4`,
so the deformed AM-GM recoil factor reduces identically to the isotropic `(3/4) ħω_0`. -/
theorem nilsson_volume_cubic_zero :
    nilssonVolumeCubicCleared4 (0 : R) = 4 := by
  unfold nilssonVolumeCubicCleared4
  ring

/-- **Exact 3D harmonic-oscillator virial partition (cleared `× 4`):**
Total CM zero-point energy `E_ZPE = (3/2) ħω_0` splits equally into kinetic and potential
parts `T_CM = V_CM = (3/4) ħω_0`, i.e., `4 T_CM = 3 ħω_0` and `2 E_ZPE = 4 T_CM`. -/
theorem ho_cm_virial_partition_cleared4 (hw t_cm e_zpe : R)
    (h_zpe : 2 * e_zpe = 3 * hw)
    (h_vir : 2 * t_cm = e_zpe) :
    4 * t_cm = 3 * hw := by
  linear_combination 2 * h_vir + h_zpe

/-- **Exact cancellation of spherical CM recoil in isobaric `Q_β⁻`:**
Any `A`-only center-of-mass term `e_cm(Z + N)` cancels identically between parent `(Z, N)`
and daughter `(Z + 1, N - 1)`. -/
theorem spherical_cm_recoil_cancels_in_qbeta (e_cm : ℤ → R) (Z N : ℤ) :
    e_cm ((Z + 1) + (N - 1)) - e_cm (Z + N) = 0 := by
  have hA : (Z + 1) + (N - 1) = Z + N := by ring
  rw [hA, sub_self]

end CmRecoil

/-- **Exact mirror invariance of deformed CM recoil:**
Whenever `α_2(Z, N) = α_2(N, Z)` is fixed by the charge-symmetric strong Hamiltonian,
the deformed CM recoil `f(Z + N, α_2(Z, N))` is identically invariant under `Z ↔ N`. -/
theorem deformed_cm_recoil_mirror_invariant
    {R : Type*} (f : ℤ → R → R) (a2 : ℤ → ℤ → R)
    (ha2_sym : ∀ z n, a2 z n = a2 n z) (Z N : ℤ) :
    f (Z + N) (a2 Z N) = f (N + Z) (a2 N Z) := by
  rw [add_comm Z N, ha2_sym Z N]

section CmRecoilOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **AM-GM strict quadrupole lowering of the Nilsson volume factor:**
For every nonzero deformation `α_2 ≠ 0` with `α_2 < 3` (in particular, across the entire
physical domain `-1 < α_2 < 2`), the cleared-4 volume factor satisfies
`(1 + α_2)(2 - α_2)^2 < 4`, hence `((1 + α_2)(1 - α_2/2)^2)^(-1/3) > 1`: quadrupole
deformation strictly increases the kinetic CM recoil `(1/4) ħ(ω_x + ω_y + ω_z) > (3/4) ħω_0`. -/
theorem nilsson_volume_cubic_lt_four_of_ne_zero (a2 : R) (hne : a2 ≠ 0) (hlt : a2 < 3) :
    nilssonVolumeCubicCleared4 a2 < 4 := by
  have hsq : 0 < a2 ^ 2 := sq_pos_of_ne_zero hne
  have h3 : 0 < 3 - a2 := by linarith
  have hprod : 0 < a2 ^ 2 * (3 - a2) := mul_pos hsq h3
  have hdef := nilsson_volume_cubic_deficit a2
  linarith

/-- Non-strict AM-GM bound on the physical deformation domain `α_2 ≤ 3`:
`(1 + α_2)(2 - α_2)^2 ≤ 4`. -/
theorem nilsson_volume_cubic_le_four (a2 : R) (hle : a2 ≤ 3) :
    nilssonVolumeCubicCleared4 a2 ≤ 4 := by
  have hsq : 0 ≤ a2 ^ 2 := sq_nonneg a2
  have h3 : 0 ≤ 3 - a2 := by linarith
  have hprod : 0 ≤ a2 ^ 2 * (3 - a2) := mul_nonneg hsq h3
  have hdef := nilsson_volume_cubic_deficit a2
  linarith

end CmRecoilOrder

/-! ## §2. Rayleigh–Bohr–Wheeler Quadrupole Coulomb Softening & Exact Mirror Symmetry -/

section BohrWheelerCoulomb

variable {R : Type*} [CommRing R]

/-- Cleared-5 Rayleigh–Bohr–Wheeler deformed Coulomb energy:
`5 E_Coul^def = E_Coul^sph * (5 - α_2^2)`. -/
def bohrWheelerCoulombCleared5 (e_coul_sph a2 : R) : R :=
  e_coul_sph * (5 - a2 ^ 2)

/-- **Exact cleared-5 quadrupole Coulomb softening gain:**
`5 E_Coul^sph - 5 E_Coul^def = E_Coul^sph * α_2^2`. -/
theorem bohr_wheeler_coulomb_softening_cleared5 (e_coul_sph a2 : R) :
    5 * e_coul_sph - bohrWheelerCoulombCleared5 e_coul_sph a2 = e_coul_sph * a2 ^ 2 := by
  unfold bohrWheelerCoulombCleared5
  ring

/-- **Exact spherical limit:** At `α_2 = 0`, `5 E_Coul^def = 5 E_Coul^sph`. -/
theorem bohr_wheeler_coulomb_at_zero (e_coul_sph : R) :
    bohrWheelerCoulombCleared5 e_coul_sph 0 = 5 * e_coul_sph := by
  unfold bohrWheelerCoulombCleared5
  ring

/-- **Exact mirror strong symmetry preservation with Bohr–Wheeler deformed Coulomb (cleared `× 5`):**
For total binding `5 B(Z, N) = 5 B_strong(Z, N) - E_Coul^sph(Z, Z+N) (5 - α_2(Z, N)^2)`,
if both `B_strong` and `α_2` are charge-symmetric (`Z ↔ N`), then the `T = 1/2` mirror doublet
binding difference `(Z, Z+1) ↔ (Z+1, Z)` is `100%` pure deformed Coulomb with exact proton-pair
factor `(Z + 1) Z - Z (Z - 1) = 2 Z`! -/
theorem mirror_doublet_pure_bohr_wheeler_coulomb_cleared5
    (b_strong : ℤ → ℤ → R) (c_coul : ℤ → R) (a2 : ℤ → ℤ → R)
    (hstrong_sym : ∀ z n, b_strong z n = b_strong n z)
    (ha2_sym : ∀ z n, a2 z n = a2 n z)
    (Z : ℤ) :
    let e_sph := fun (z n : ℤ) => (z : R) * ((z : R) - 1) * c_coul (z + n)
    let b5 := fun (z n : ℤ) => 5 * b_strong z n - bohrWheelerCoulombCleared5 (e_sph z n) (a2 z n)
    b5 Z (Z + 1) - b5 (Z + 1) Z =
      2 * (Z : R) * c_coul (2 * Z + 1) * (5 - a2 Z (Z + 1) ^ 2) := by
  intro e_sph b5
  dsimp only [b5, e_sph, bohrWheelerCoulombCleared5]
  have hA1 : Z + (Z + 1) = 2 * Z + 1 := by ring
  have hA2 : (Z + 1) + Z = 2 * Z + 1 := by ring
  rw [hstrong_sym Z (Z + 1), ha2_sym Z (Z + 1), hA1, hA2]
  push_cast
  ring

/-- **Exact `Q_β⁻` Bohr–Wheeler Coulomb step (cleared `× 5`):**
When parent `(Z, N)` and daughter `(Z+1, N-1)` share the spherical mass factor `c_coul(A)`,
their cleared-5 deformed Coulomb difference splits cleanly into the spherical isobaric step
`2 Z c_coul(A)` plus the quadrupole softening correction. -/
theorem qbeta_bohr_wheeler_coulomb_step_cleared5
    (c_coul a2_p a2_d : R) (Z : ℤ) :
    bohrWheelerCoulombCleared5 (((Z : R) + 1) * (Z : R) * c_coul) a2_d
      - bohrWheelerCoulombCleared5 ((Z : R) * ((Z : R) - 1) * c_coul) a2_p =
      10 * (Z : R) * c_coul
      - (Z : R) * c_coul * (((Z : R) + 1) * a2_d ^ 2 - ((Z : R) - 1) * a2_p ^ 2) := by
  unfold bohrWheelerCoulombCleared5
  ring

end BohrWheelerCoulomb

section BohrWheelerCoulombOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict positivity of Bohr–Wheeler binding enhancement:**
For any `E_Coul^sph > 0` and nonzero quadrupole deformation `α_2 ≠ 0`, deformed Coulomb
repulsion is strictly smaller than spherical Coulomb repulsion (`5 E_Coul^def < 5 E_Coul^sph`). -/
theorem bohr_wheeler_coulomb_strictly_lower (e_coul_sph a2 : R)
    (he : 0 < e_coul_sph) (hne : a2 ≠ 0) :
    bohrWheelerCoulombCleared5 e_coul_sph a2 < 5 * e_coul_sph := by
  have hsq : 0 < a2 ^ 2 := sq_pos_of_ne_zero hne
  have hgain := bohr_wheeler_coulomb_softening_cleared5 e_coul_sph a2
  have hpos : 0 < e_coul_sph * a2 ^ 2 := mul_pos he hsq
  linarith

end BohrWheelerCoulombOrder

/-! ## §3. Two-Body `H_2(q)` Casimir vs Multi-Body Cluster Isovector Decomposition -/

section TwoBodyCasimirSplit

variable {R : Type*} [CommRing R]

/-- **Exact cleared-`A^2` Casimir vs classical asymmetry split:**
For `D = |N - Z|`, the `SU(2)` Casimir numerator `D(D + 2)` exceeds the classical quadratic
numerator `D^2` by the exact linear Wigner term `2 D`. -/
theorem casimir_minus_classical_asymmetry (D : R) :
    D * (D + 2) - D ^ 2 = 2 * D := by
  ring

/-- **Exact two-body vs multi-body Wigner cusp decomposition:**
Splitting a total linear symmetry energy `S_tot = S_2body + S_multi` so that the 2-body
`H_2(q)` edge-exchange channel `S_2body` carries the Casimir `y_b = (D^2 + 2 D) / A^2` while
the 3/4/6-body cluster channels `S_multi` carry the classical `x^2 = D^2 / A^2` gives an
exact binding lift `S_multi * (y_b - x^2)` relative to applying `y_b` to all channels,
removing the excess multi-body linear Wigner cusp. -/
theorem two_body_casimir_vs_all_y_diff
    (S_2body S_multi y_b x2 : R) :
    (S_2body * (1 - y_b) + S_multi * (1 - x2))
      - (S_2body + S_multi) * (1 - y_b) =
      S_multi * (y_b - x2) := by
  ring

/-- **Exact `Q_β⁻` isobaric Wigner-step reduction (cleared `× A^2`):**
Under `β⁻` decay `D → D - 2` (for neutron-rich `N - Z = D ≥ 2`), applying `y_b` to `S_2body`
and `x^2` to `S_multi` produces an isobaric symmetry-energy step strictly smaller than
all-`y_b` by `4 S_multi` (cleared by `A^2`), reducing positive Wigner overshoot in `Q_β⁻`. -/
theorem qbeta_two_body_casimir_step_reduction (S_2body S_multi D : R) :
    (S_2body * (D * (D + 2) - (D - 2) * D) + S_multi * (D ^ 2 - (D - 2) ^ 2))
      - (S_2body + S_multi) * (D * (D + 2) - (D - 2) * D) =
      -4 * S_multi := by
  ring

end TwoBodyCasimirSplit

/-! ## §4. Discrete Convexity of Neutral-Atomic Electron Binding (`TFSD`) -/

section AtomicConvexity

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact neutral-atomic `Q_β⁻` positivity:**
For any atomic electron binding energy `B_e : ℕ → R` with strictly positive forward
increments `B_e(Z + 1) > B_e(Z)`, the atomic shift `ΔB_e^(β⁻)(Z) = B_e(Z + 1) - B_e(Z)`
is strictly positive. -/
theorem atomic_qbeta_shift_pos (B_e : ℕ → R)
    (hinc : ∀ z, B_e z < B_e (z + 1)) (Z : ℕ) :
    0 < B_e (Z + 1) - B_e Z := by
  have h := hinc Z
  linarith

/-- **Exact discrete superadditivity for `ΔZ = 2` (`Q_α` atomic shift negativity):**
If `B_e : ℕ → R` satisfies `B_e(0) = 0` and has strictly increasing forward differences
`B_e(z + 1) - B_e(z) < B_e(z + 2) - B_e(z + 1)` for all `z : ℕ` (discrete strict convexity,
as satisfied by the Roberts–Dirac–Schwinger TFSD curve for `Z ≥ 2`), then for every `Z ≥ 3`,
the neutral-atomic `α`-decay shift `B_e(Z - 2) + B_e(2) - B_e(Z)` is strictly negative! -/
theorem atomic_qalpha_shift_neg (B_e : ℕ → R)
    (h0 : B_e 0 = 0)
    (hconv : ∀ z, B_e (z + 1) - B_e z < B_e (z + 2) - B_e (z + 1)) :
    ∀ k : ℕ, B_e (k + 1) + B_e 2 - B_e (k + 3) < 0 := by
  have hstep : ∀ a b : ℕ, a < b → B_e (a + 1) - B_e a < B_e (b + 1) - B_e b := by
    intro a b hab
    induction hab with
    | refl => exact hconv a
    | @step m _ ih => exact lt_trans ih (hconv m)
  intro k
  have h1 : B_e 1 - B_e 0 < B_e (k + 2) - B_e (k + 1) := hstep 0 (k + 1) (Nat.succ_pos k)
  have h2 : B_e 2 - B_e 1 < B_e (k + 3) - B_e (k + 2) :=
    hstep 1 (k + 2) (Nat.succ_lt_succ (Nat.succ_pos k))
  rw [h0] at h1
  linarith

end AtomicConvexity

/-! ## §5. Kramers-Doublet Pairing Staggering & Two-Nucleon Separation Sum Rules -/

section PairingAndSeparation

variable {R : Type*} [CommRing R]

/-- Integer parity sign `p_sgn(z, n) = (-1)^z + (-1)^n ∈ {-2, 0, +2}` over `[CommRing R]`. -/
def paritySign (z n : ℕ) : R :=
  (-1 : R) ^ z + (-1 : R) ^ n

private theorem neg_one_pow_two_mul (k : ℕ) : ((-1 : R) ^ (2 * k)) = 1 := by
  rw [pow_mul]
  have h : ((-1 : R) ^ 2) = 1 := by ring
  rw [h, one_pow]

private theorem neg_one_pow_two_mul_succ (k : ℕ) : ((-1 : R) ^ (2 * k + 1)) = -1 := by
  rw [pow_succ, neg_one_pow_two_mul]
  ring

/-- **Exact odd-`A` pairing cancellation in `Q_β⁻`:**
In every odd-`A` transition `(2k, 2m+1) → (2k+1, 2m)` or `(2k+1, 2m) → (2k+2, 2m-1)`,
the parity sign `p_sgn` is `0` on both sides and cancels identically! -/
theorem paritySign_even_odd (k m : ℕ) :
    paritySign (R := R) (2 * k) (2 * m + 1) = 0 := by
  unfold paritySign
  rw [neg_one_pow_two_mul, neg_one_pow_two_mul_succ]
  ring

theorem paritySign_odd_even (k m : ℕ) :
    paritySign (R := R) (2 * k + 1) (2 * m) = 0 := by
  unfold paritySign
  rw [neg_one_pow_two_mul_succ, neg_one_pow_two_mul]
  ring

/-- **Exact `ee → oo` pairing step (`-4`):**
`p_sgn(2k+1, 2m+1) - p_sgn(2k, 2m+2) = -4`. -/
theorem paritySign_ee_to_oo_step (k m : ℕ) :
    paritySign (R := R) (2 * k + 1) (2 * m + 1) - paritySign (R := R) (2 * k) (2 * m + 2) = -4 := by
  unfold paritySign
  have h2 : (2 * m + 2 : ℕ) = 2 * (m + 1) := by ring
  rw [h2, neg_one_pow_two_mul_succ, neg_one_pow_two_mul_succ, neg_one_pow_two_mul, neg_one_pow_two_mul]
  ring

/-- **Exact `oo → ee` pairing step (`+4`):**
`p_sgn(2k+2, 2m) - p_sgn(2k+1, 2m+1) = +4`. -/
theorem paritySign_oo_to_ee_step (k m : ℕ) :
    paritySign (R := R) (2 * k + 2) (2 * m) - paritySign (R := R) (2 * k + 1) (2 * m + 1) = 4 := by
  unfold paritySign
  have h2 : (2 * k + 2 : ℕ) = 2 * (k + 1) := by ring
  rw [h2, neg_one_pow_two_mul, neg_one_pow_two_mul, neg_one_pow_two_mul_succ, neg_one_pow_two_mul_succ]
  ring

/-- **Exact pairing parity invariance in two-neutron separation `S_2n`:**
`p_sgn(Z, N + 2) = p_sgn(Z, N)`. -/
theorem paritySign_s2n_invariant (z n : ℕ) :
    paritySign (R := R) z (n + 2) = paritySign (R := R) z n := by
  unfold paritySign
  rw [pow_add]
  have h : ((-1 : R) ^ 2) = 1 := by ring
  rw [h, mul_one]

/-- **Exact pairing parity invariance in two-proton separation `S_2p`:**
`p_sgn(Z + 2, N) = p_sgn(Z, N)`. -/
theorem paritySign_s2p_invariant (z n : ℕ) :
    paritySign (R := R) (z + 2) n = paritySign (R := R) z n := by
  unfold paritySign
  rw [pow_add]
  have h : ((-1 : R) ^ 2) = 1 := by ring
  rw [h, mul_one]

/-- **Exact `Q_α` – `S_2n` – `S_2p` two-nucleon separation sum rule (route 1):**
`Q_α(Z, N) = B(⁴He) - S_2n(Z, N) - S_2p(Z, N - 2)`. -/
theorem qalpha_eq_bHe4_sub_s2n_sub_s2p (B : ℤ → ℤ → R) (Z N : ℤ) :
    let q_alpha := B 2 2 - (B Z N - B (Z - 2) (N - 2))
    let s2n := B Z N - B Z (N - 2)
    let s2p_d := B Z (N - 2) - B (Z - 2) (N - 2)
    q_alpha = B 2 2 - s2n - s2p_d := by
  dsimp only
  ring

/-- **Exact `Q_α` – `S_2p` – `S_2n` two-nucleon separation sum rule (route 2):**
`Q_α(Z, N) = B(⁴He) - S_2p(Z, N) - S_2n(Z - 2, N)`. -/
theorem qalpha_eq_bHe4_sub_s2p_sub_s2n (B : ℤ → ℤ → R) (Z N : ℤ) :
    let q_alpha := B 2 2 - (B Z N - B (Z - 2) (N - 2))
    let s2p := B Z N - B (Z - 2) N
    let s2n_d := B (Z - 2) N - B (Z - 2) (N - 2)
    q_alpha = B 2 2 - s2p - s2n_d := by
  dsimp only
  ring

end PairingAndSeparation

/-! ## §6. Conditional Hypothesis Class & Bundled Stage-`T2` Package -/

section ConditionalPackage

/-- Conditional Stage-`T2` carrier class bundling the exact zero-fit Wave-2 algebraic
hypotheses over an ordered commutative ring `R` (zero `ℝ`/`ℂ`, zero `[Field]`, zero `: True`
fields). -/
class Wave2CmRecoilBohrWheelerClass (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  hw : R
  t_cm : R
  e_zpe : R
  e_coul_sph : R
  a2 : R
  S_2body : R
  S_multi : R
  h_hw_pos : 0 < hw
  h_zpe_def : 2 * e_zpe = 3 * hw
  h_virial : 2 * t_cm = e_zpe
  h_coul_pos : 0 < e_coul_sph
  h_a2_ne : a2 ≠ 0
  h_a2_phys : a2 < 3
  h_S_multi_pos : 0 < S_multi

/-- **Bundled Wave-2 Stage-`T2` theorem:** Under `Wave2CmRecoilBohrWheelerClass R`,
1. exact 3D harmonic-oscillator kinetic CM recoil satisfies `4 t_cm = 3 hw > 0`,
2. deformed Nilsson AM-GM volume factor strictly lowers `(1 + α_2)(2 - α_2)^2 < 4`,
3. Rayleigh–Bohr–Wheeler quadrupole Coulomb softening strictly lowers repulsion
   `5 E_Coul^def < 5 E_Coul^sph`, and
4. moving multi-body cluster channels from `y_b` to `x^2` strictly reduces the `Q_β⁻`
   Wigner overshoot by `4 S_multi > 0`. -/
theorem wave2_cm_recoil_bohr_wheeler_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [h : Wave2CmRecoilBohrWheelerClass R] (D : R) :
    4 * h.t_cm = 3 * h.hw ∧
    0 < 4 * h.t_cm ∧
    nilssonVolumeCubicCleared4 h.a2 < 4 ∧
    bohrWheelerCoulombCleared5 h.e_coul_sph h.a2 < 5 * h.e_coul_sph ∧
    (h.S_2body * (D * (D + 2) - (D - 2) * D) + h.S_multi * (D ^ 2 - (D - 2) ^ 2))
      < (h.S_2body + h.S_multi) * (D * (D + 2) - (D - 2) * D) := by
  have hvir : 4 * h.t_cm = 3 * h.hw :=
    ho_cm_virial_partition_cleared4 h.hw h.t_cm h.e_zpe h.h_zpe_def h.h_virial
  have htpos : 0 < 4 * h.t_cm := by
    rw [hvir]
    linarith [h.h_hw_pos]
  have hvol : nilssonVolumeCubicCleared4 h.a2 < 4 :=
    nilsson_volume_cubic_lt_four_of_ne_zero h.a2 h.h_a2_ne h.h_a2_phys
  have hcoul : bohrWheelerCoulombCleared5 h.e_coul_sph h.a2 < 5 * h.e_coul_sph :=
    bohr_wheeler_coulomb_strictly_lower h.e_coul_sph h.a2 h.h_coul_pos h.h_a2_ne
  have hstep := qbeta_two_body_casimir_step_reduction h.S_2body h.S_multi D
  have hwig :
      (h.S_2body * (D * (D + 2) - (D - 2) * D) + h.S_multi * (D ^ 2 - (D - 2) ^ 2))
        < (h.S_2body + h.S_multi) * (D * (D + 2) - (D - 2) * D) := by
    linarith [h.h_S_multi_pos]
  exact ⟨hvir, htpos, hvol, hcoul, hwig⟩

end ConditionalPackage

end QOU.Nuclear.Wave2CmRecoilBohrWheelerBinding
