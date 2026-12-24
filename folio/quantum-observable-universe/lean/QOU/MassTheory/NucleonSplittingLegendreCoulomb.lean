/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization
-/
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases

/-!
# Nucleon Splitting Legendre–Coulomb Identities (`QOU.MassTheory.NucleonSplittingLegendreCoulomb`)

Exact algebraic and matrix identities over commutative rings (§7c), with inverses written
`Ring.inverse` and nonvanishing written `IsUnit`; the field forms are corollaries in the last
section
governing the two-channel neutron–proton mass difference `Δm_np = m_n - m_p` and
free-neutron beta-decay endpoint `Q_β(n) = Δm_np - m_e` (`qou-cds1`, `qou-15sj`, `qou-37y0`):

## Main Declarations

1. **Canonical Reeb-Momentum Legendre Transform & Two-Channel Sign Flip:**
   - `reebLagrangianQuad`, `reebCanonicalMomentum`, `reebHamiltonianCan`:
     Quadratic Reeb-velocity polynomial `L(v) = a₂ v² + a₁ v + a₀`, conjugate momentum
     `p = 2 a₂ v + a₁`, and canonical Hamiltonian `H_can(p) = (p - a₁)² * Ring.inverse (4 a₂) - a₀`.
   - `legendre_duality_exact`:
     Exact Legendre inversion `p * v - L(v) = H_can(p)` at `v = (p - a₁) / (2 a₂)`.
   - `hamiltonian_at_two_a2_eq`:
     Evaluated at unshifted kinetic momentum `p = 2 a₂`,
     `H_can(2 a₂) = a₂ - a₁ + a₁² / (4 a₂) - a₀`, flipping `+a₁ ↦ -a₁` and `+a₀ ↦ -a₀`
     relative to `L(1) = a₂ + a₁ + a₀` while `p(1) * 1 - L(1) = a₂ - a₀` cancels `a₁`.
   - `delta_hamiltonian_two_channel_split`:
     Exact four-piece neutron-minus-proton decomposition
     `ΔH_can = Δa₂ - Δa₁ + Δ(a₁² / (4 a₂)) - Δa₀`.
   - `legendre_own_sector_q_inv_sq_shift`:
     When `a₀_p = c` and `a₀_n = q⁻¹ ^ 2 * c` (`q ≠ 0`), the Legendre horizontal channel
     `-(a₀_n - a₀_p)` equals `(1 - q⁻¹ ^ 2) * c = ((q ^ 2 - 1) / q ^ 2) * c`.

2. **All-3-Pairs `(12, 23, 13)` Charge Operators & Cartan Quantum-Trace Identities:**
   - `Q12p`, `Q23p`, `Q13p`, `Q12n`, `Q23n`, `Q13n`, `QSelfP`, `QSelfN`:
     Constituent 3×3 diagonal charge operators on the `(u, u, d)` and `(u, d, d)` sectors
     with all three strand pairs `(12, 23, 13)` retained symmetrically.
   - `all_three_pairs_charge_sum_and_self_identities`:
     `Q₁₂^{(p)} + Q₂₃^{(p)} + Q₁₃^{(p)} = 0`, `Q₁₂^{(n)} + Q₂₃^{(n)} + Q₁₃^{(n)} = (-1/3) • 1`,
     unweighted pairwise and self-charge `n - p` differences both equal `(-1/3) • 1`, and
     total-charge-square `QSelf + 2 • QPair` equals `1` on `p` and `0` on `n`.
   - `cartan_qtrace_breaks_self_pair_degeneracy`:
     Under Cartan weights `(q⁻¹` on `W_n`, `q` on `W_p)`, the self-charge difference
     `(2/3) q⁻¹ - q` and pairwise difference `(-1/3) q⁻¹ - 0` differ by `-(q - q⁻¹)`,
     which vanishes iff `q ^ 2 = 1`.
   - `eps_flavour_eq_neg_three_q_sq_sub_one_mul_deltaT_allPairs`:
     Universal field identity `epsFlavour = -3 * (q ^ 2 - 1) * deltaTAllPairsRaw`
     alongside `deltaTAllPairsConnected = 0` for arbitrary 3-strand trace `trV3`.

3. **Two-Row Parameter `z(q) = q³ / (q² + 1)` Bar-Involution & `N = 2` Bracket Identity:**
   - `two_row_z_bar_defect_and_n2_rung`:
     `z(q⁻¹) = q⁻¹ ^ 4 * z(q)`, `z(q) - z(q⁻¹) = q - q⁻¹`,
     `(q + q⁻¹)² - (q² + 1 + q⁻¹ ^ 2) = 1`, and
     `1 - 1 / (q + q⁻¹)² = (q² + 1 + q⁻¹ ^ 2) / (q + q⁻¹)²`.

4. **`§3b-cond` Two-Channel Nucleon Splitting & Cottingham Sign Consequences:**
   - `TwoChannelNucleonSplittingHypothesis`: conditional hypothesis class encoding the
     two-channel decomposition `Δm_np = Δm_strong + Δm_em` with repulsive pairwise Coulomb
     shift `Δm_em = -(1 / 3) * k_em` and beta-decay endpoint `Q_β = Δm_np - m_e`.
   - `two_channel_qbeta_and_strong_enhancement_of_cottingham`:
     Composes the class hypotheses over an ordered commutative ring with `3` a unit
     to obtain `Q_β = Δm_strong - (1 / 3) * k_em - m_e`,
     `Δm_strong = Δm_np + (1 / 3) * k_em`, and `Δm_np < Δm_strong` whenever `0 < k_em`.

## References
- [leitner2026] `def:neutron-proton-mass-splitting`, `def:categorical-lagrangian`
- [cottingham1963] W. N. Cottingham, *Ann. Phys.* 25 (1963), 424–432
-/

set_option autoImplicit false

namespace QOU.MassTheory.NucleonSplittingLegendreCoulomb

open Matrix

/-! ## 1. Canonical Reeb-Momentum Legendre Transform & Two-Channel Sign Flip -/

section LegendreTwoChannel

/-- Quadratic Reeb-velocity Lagrangian polynomial `L(v) = a₂ * v² + a₁ * v + a₀`. -/
def reebLagrangianQuad {R : Type*} [CommRing R] (a₂ a₁ a₀ v : R) : R :=
  a₂ * v ^ 2 + a₁ * v + a₀

/-- Canonical momentum `p = ∂L/∂v = 2 * a₂ * v + a₁` conjugate to Reeb velocity `v`. -/
def reebCanonicalMomentum {R : Type*} [CommRing R] (a₂ a₁ v : R) : R :=
  2 * a₂ * v + a₁

/-- Canonical Legendre Hamiltonian `H_can(p) = (p - a₁)² / (4 * a₂) - a₀`, written with
`Ring.inverse` so that it makes sense over any commutative ring. -/
noncomputable def reebHamiltonianCan {R : Type*} [CommRing R] (a₂ a₁ a₀ p : R) : R :=
  (p - a₁) ^ 2 * Ring.inverse (4 * a₂) - a₀

/-- Exact Legendre inversion over any commutative ring `R` (`2` and `a₂` units): evaluating at
`v = (p - a₁) / (2 * a₂)` recovers `reebCanonicalMomentum a₂ a₁ v = p` and
`p * v - reebLagrangianQuad a₂ a₁ a₀ v = reebHamiltonianCan a₂ a₁ a₀ p`. -/
theorem legendre_duality_exact {R : Type*} [CommRing R] (a₂ a₁ a₀ p : R)
    (h2 : IsUnit (2 : R)) (ha₂ : IsUnit a₂) :
    let v := (p - a₁) * Ring.inverse (2 * a₂)
    reebCanonicalMomentum a₂ a₁ v = p ∧
      p * v - reebLagrangianQuad a₂ a₁ a₀ v = reebHamiltonianCan a₂ a₁ a₀ p := by
  have e2 := Ring.mul_inverse_cancel _ h2
  have ea := Ring.mul_inverse_cancel _ ha₂
  refine ⟨?_, ?_⟩
  · dsimp only [reebCanonicalMomentum]
    simp only [Ring.mul_inverse_rev]
    · linear_combination (p - a₁) * e2 + (2*Ring.inverse 2*(p - a₁)) * ea
  · dsimp only [reebLagrangianQuad, reebHamiltonianCan]
    simp only [show (4 : R) = 2 * 2 by norm_num, Ring.mul_inverse_rev]
    · linear_combination (-Ring.inverse 2*Ring.inverse a₂*(p
        - a₁)^2*(2*a₂*Ring.inverse 2^2*Ring.inverse a₂ - a₂*Ring.inverse 2*Ring.inverse a₂
        - 2*Ring.inverse 2^2 + Ring.inverse 2 + 1)) * e2
        + (4*Ring.inverse 2^3*Ring.inverse a₂*(p - a₁)^2*(Ring.inverse 2 - 1)) * ea

/-- Evaluation of `reebHamiltonianCan` at unshifted kinetic momentum `p = 2 * a₂` vs `L(1)`:
1. `H_can(2 * a₂) = a₂ - a₁ + a₁² / (4 * a₂) - a₀` (flipping `+a₁ ↦ -a₁` and `+a₀ ↦ -a₀`),
2. `L(1) = a₂ + a₁ + a₀`,
3. `p(1) * 1 - L(1) = a₂ - a₀` (fixed-velocity `v = 1` Legendre value cancels `a₁`). -/
theorem hamiltonian_at_two_a2_eq {R : Type*} [CommRing R] (a₂ a₁ a₀ : R)
    (h2 : IsUnit (2 : R)) (ha₂ : IsUnit a₂) :
    reebHamiltonianCan a₂ a₁ a₀ (2 * a₂) =
        a₂ - a₁ + a₁ ^ 2 * Ring.inverse (4 * a₂) - a₀ ∧
      reebLagrangianQuad a₂ a₁ a₀ 1 = a₂ + a₁ + a₀ ∧
      reebCanonicalMomentum a₂ a₁ 1 * 1 - reebLagrangianQuad a₂ a₁ a₀ 1 = a₂ - a₀ := by
  have e2 := Ring.mul_inverse_cancel _ h2
  have ea := Ring.mul_inverse_cancel _ ha₂
  refine ⟨?_, ?_, ?_⟩
  · unfold reebHamiltonianCan
    simp only [show (4 : R) = 2 * 2 by norm_num, Ring.mul_inverse_rev]
    · linear_combination ((a₂ - a₁)*(2*Ring.inverse 2 + 1)) * e2
        + (4*Ring.inverse 2^2*(a₂ - a₁)) * ea
  · unfold reebLagrangianQuad
    ring
  · unfold reebCanonicalMomentum reebLagrangianQuad
    ring

/-- Four-piece neutron-minus-proton decomposition of `reebHamiltonianCan` at `p = 2 * a₂`:
`H_can^{(n)}(2 a_{2,n}) - H_can^{(p)}(2 a_{2,p}) = (a_{2,n} - a_{2,p}) - (a_{1,n} - a_{1,p}) +
(a_{1,n}² / (4 a_{2,n}) - a_{1,p}² / (4 a_{2,p})) - (a_{0,n} - a_{0,p})`. -/
theorem delta_hamiltonian_two_channel_split {R : Type*} [CommRing R]
    (a₂_n a₁_n a₀_n a₂_p a₁_p a₀_p : R)
    (h2 : IsUnit (2 : R)) (ha₂_n : IsUnit a₂_n) (ha₂_p : IsUnit a₂_p) :
    reebHamiltonianCan a₂_n a₁_n a₀_n (2 * a₂_n) -
        reebHamiltonianCan a₂_p a₁_p a₀_p (2 * a₂_p) =
      (a₂_n - a₂_p) - (a₁_n - a₁_p) +
        (a₁_n ^ 2 * Ring.inverse (4 * a₂_n) - a₁_p ^ 2 * Ring.inverse (4 * a₂_p)) -
          (a₀_n - a₀_p) := by
  have hn := (hamiltonian_at_two_a2_eq a₂_n a₁_n a₀_n h2 ha₂_n).1
  have hp := (hamiltonian_at_two_a2_eq a₂_p a₁_p a₀_p h2 ha₂_p).1
  rw [hn, hp]
  ring

/-- Specialization of `delta_hamiltonian_two_channel_split` when `a₁_p = 0` (matching the
vanishing pairwise charge sum on the proton `(u, u, d)` sector) and `a₀_p = c`,
`a₀_n = q⁻¹ ^ 2 * c` (`q` a unit): the recoil shift simplifies to `+a₁_n² / (4 a₂_n)` and the
Legendre horizontal shift `-(a₀_n - a₀_p)` equals `(1 - q⁻¹ ^ 2) * c = ((q² - 1) / q²) * c`. -/
theorem legendre_own_sector_q_inv_sq_shift {R : Type*} [CommRing R]
    (a₂_n a₁_n a₂_p q c : R)
    (h2 : IsUnit (2 : R)) (ha₂_n : IsUnit a₂_n) (ha₂_p : IsUnit a₂_p) (hq : IsUnit q) :
    reebHamiltonianCan a₂_n a₁_n (Ring.inverse q ^ 2 * c) (2 * a₂_n) -
        reebHamiltonianCan a₂_p 0 c (2 * a₂_p) =
      (a₂_n - a₂_p) - a₁_n + a₁_n ^ 2 * Ring.inverse (4 * a₂_n) +
        (1 - Ring.inverse q ^ 2) * c ∧
      (1 - Ring.inverse q ^ 2) * c = ((q ^ 2 - 1) * Ring.inverse (q ^ 2)) * c := by
  have hsplit :=
    delta_hamiltonian_two_channel_split a₂_n a₁_n (Ring.inverse q ^ 2 * c) a₂_p 0 c h2
      ha₂_n ha₂_p
  have e := Ring.mul_inverse_cancel _ hq
  refine ⟨?_, ?_⟩
  · rw [hsplit]
    ring
  · rw [← Ring.inverse_pow]
    · linear_combination (-c*(q*Ring.inverse q + 1)) * e

end LegendreTwoChannel

/-! ## 2. All-3-Pairs `(12, 23, 13)` Charge Matrices & Cartan Quantum-Trace Identities -/

section AllPairsWeightSpace

/-- Pairwise charge matrix `Q₁₂` on the proton `(2, 1)` weight space (`uud, udu, duu`);
`n * Ring.inverse 9` stands for `n / 9`. -/
noncomputable def Q12p {R : Type*} [CommRing R] : Matrix (Fin 3) (Fin 3) R :=
  !![4 * Ring.inverse 9, 0, 0; 0, -2 * Ring.inverse 9, 0; 0, 0, -2 * Ring.inverse 9]

/-- Pairwise charge matrix `Q₂₃` on the proton `(2, 1)` weight space (`uud, udu, duu`). -/
noncomputable def Q23p {R : Type*} [CommRing R] : Matrix (Fin 3) (Fin 3) R :=
  !![-2 * Ring.inverse 9, 0, 0; 0, -2 * Ring.inverse 9, 0; 0, 0, 4 * Ring.inverse 9]

/-- Pairwise charge matrix `Q₁₃` on the proton `(2, 1)` weight space (`uud, udu, duu`). -/
noncomputable def Q13p {R : Type*} [CommRing R] : Matrix (Fin 3) (Fin 3) R :=
  !![-2 * Ring.inverse 9, 0, 0; 0, 4 * Ring.inverse 9, 0; 0, 0, -2 * Ring.inverse 9]

/-- Pairwise charge matrix `Q₁₂` on the neutron `(1, 2)` weight space (`udd, dud, ddu`). -/
noncomputable def Q12n {R : Type*} [CommRing R] : Matrix (Fin 3) (Fin 3) R :=
  !![-2 * Ring.inverse 9, 0, 0; 0, -2 * Ring.inverse 9, 0; 0, 0, 1 * Ring.inverse 9]

/-- Pairwise charge matrix `Q₂₃` on the neutron `(1, 2)` weight space (`udd, dud, ddu`). -/
noncomputable def Q23n {R : Type*} [CommRing R] : Matrix (Fin 3) (Fin 3) R :=
  !![1 * Ring.inverse 9, 0, 0; 0, -2 * Ring.inverse 9, 0; 0, 0, -2 * Ring.inverse 9]

/-- Pairwise charge matrix `Q₁₃` on the neutron `(1, 2)` weight space (`udd, dud, ddu`). -/
noncomputable def Q13n {R : Type*} [CommRing R] : Matrix (Fin 3) (Fin 3) R :=
  !![-2 * Ring.inverse 9, 0, 0; 0, 1 * Ring.inverse 9, 0; 0, 0, -2 * Ring.inverse 9]

/-- Constituent self-charge-squared matrix `Q₁² + Q₂² + Q₃²` on the proton `(2, 1)` sector. -/
noncomputable def QSelfP {R : Type*} [CommRing R] : Matrix (Fin 3) (Fin 3) R :=
  !![(4 + 4 + 1) * Ring.inverse 9, 0, 0; 0, (4 + 1 + 4) * Ring.inverse 9, 0;
    0, 0, (1 + 4 + 4) * Ring.inverse 9]

/-- Constituent self-charge-squared matrix `Q₁² + Q₂² + Q₃²` on the neutron `(1, 2)` sector. -/
noncomputable def QSelfN {R : Type*} [CommRing R] : Matrix (Fin 3) (Fin 3) R :=
  !![(4 + 1 + 1) * Ring.inverse 9, 0, 0; 0, (1 + 4 + 1) * Ring.inverse 9, 0;
    0, 0, (1 + 1 + 4) * Ring.inverse 9]

/-- All-3-pairs `(12, 23, 13)` symmetric charge identities on `(2, 1)` vs `(1, 2)` (`3` a unit):
1. `Q₁₂^{(p)} + Q₂₃^{(p)} + Q₁₃^{(p)} = 0`,
2. `Q₁₂^{(n)} + Q₂₃^{(n)} + Q₁₃^{(n)} = (-1 / 3) • 1`,
3. `QSelfP = 1` and `QSelfN = (2 / 3) • 1`,
4. Unweighted `n - p` differences of pairwise sum and self-charge sum both equal `(-1 / 3) • 1`,
5. Total-charge-squared `QSelf + 2 • QPair` equals `1` on `(2, 1)` and `0` on `(1, 2)`. -/
theorem all_three_pairs_charge_sum_and_self_identities {R : Type*} [CommRing R]
    (h3 : IsUnit (3 : R)) :
    let qPairP : Matrix (Fin 3) (Fin 3) R := Q12p + Q23p + Q13p
    let qPairN : Matrix (Fin 3) (Fin 3) R := Q12n + Q23n + Q13n
    qPairP = 0 ∧
      qPairN = (-Ring.inverse 3 : R) • (1 : Matrix (Fin 3) (Fin 3) R) ∧
      (QSelfP : Matrix (Fin 3) (Fin 3) R) = 1 ∧
      (QSelfN : Matrix (Fin 3) (Fin 3) R) =
        (2 * Ring.inverse 3 : R) • (1 : Matrix (Fin 3) (Fin 3) R) ∧
      qPairN - qPairP = (QSelfN : Matrix (Fin 3) (Fin 3) R) - QSelfP ∧
      (QSelfP : Matrix (Fin 3) (Fin 3) R) + (2 : R) • qPairP = 1 ∧
      (QSelfN : Matrix (Fin 3) (Fin 3) R) + (2 : R) • qPairN = 0 := by
  have e3 := Ring.mul_inverse_cancel _ h3
  have h9 : Ring.inverse (9 : R) = Ring.inverse 3 * Ring.inverse 3 := by
    rw [show (9 : R) = 3 * 3 by norm_num, Ring.mul_inverse_rev]
  have hp : (Q12p : Matrix (Fin 3) (Fin 3) R) + Q23p + Q13p = 0 := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [Q12p, Q23p, Q13p] <;> ring
  have hn : (Q12n : Matrix (Fin 3) (Fin 3) R) + Q23n + Q13n = (-Ring.inverse 3 : R) • 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [Q12n, Q23n, Q13n, h9]
    all_goals linear_combination (-Ring.inverse (3 : R)) * e3
  have hsp : (QSelfP : Matrix (Fin 3) (Fin 3) R) = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [QSelfP, h9]
    all_goals linear_combination (3 * Ring.inverse (3 : R) + 1) * e3
  have hsn : (QSelfN : Matrix (Fin 3) (Fin 3) R) = (2 * Ring.inverse 3 : R) • 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [QSelfN, h9]
    all_goals linear_combination (2 * Ring.inverse (3 : R)) * e3
  refine ⟨hp, hn, hsp, hsn, ?_, ?_, ?_⟩
  · rw [hp, hn, hsp, hsn]
    ext i j; fin_cases i <;> fin_cases j <;> simp
    all_goals linear_combination (-1 : R) * e3
  · rw [hp, hsp, smul_zero, add_zero]
  · rw [hn, hsn]
    ext i j; fin_cases i <;> fin_cases j <;> simp <;> ring

/-- Cartan quantum-trace weights (`q⁻¹` on `W_n`, `q` on `W_p`) lift the unweighted `q = 1`
degeneracy between `QSelf` (`2/3 - 1 = -1/3`) and `QPair` (`-1/3 - 0 = -1/3`):
`((2 / 3) * q⁻¹ - q * 1) - ((-1 / 3) * q⁻¹ - q * 0) = -(q - q⁻¹)`,
which vanishes iff `q ^ 2 = 1`. -/
theorem cartan_qtrace_breaks_self_pair_degeneracy {R : Type*} [CommRing R]
    (q : R) (hq : IsUnit q) (h3 : IsUnit (3 : R)) :
    let deltaPair := (-Ring.inverse 3 : R) * Ring.inverse q - q * 0
    let deltaSelf := (2 * Ring.inverse 3 : R) * Ring.inverse q - q * 1
    deltaSelf - deltaPair = -(q - Ring.inverse q) ∧
      (deltaSelf = deltaPair ↔ q ^ 2 = 1) := by
  dsimp only
  have e := Ring.mul_inverse_cancel _ hq
  have e3 := Ring.mul_inverse_cancel _ h3
  have hd : (2 * Ring.inverse 3 : R) * Ring.inverse q - q * 1 -
      ((-Ring.inverse 3 : R) * Ring.inverse q - q * 0) = -(q - Ring.inverse q) := by
    linear_combination (Ring.inverse q) * e3
  refine ⟨hd, fun h => ?_, fun h => ?_⟩
  · have h0 : q - Ring.inverse q = 0 := by linear_combination hd - h
    linear_combination q * h0 + e
  · linear_combination hd - Ring.inverse q * h + q * e

/-- Universal polynomial relation between the 3-strand flavour quantum-trace difference
`epsFlavour = (q - q⁻¹) * trV3 / (q + q⁻¹) ^ 3` and the raw all-3-pairs charge quantum-trace
difference `deltaTAllPairsRaw = (q⁻¹ * ((-1/3) * trV3) - q * 0) / (q + q⁻¹) ^ 3`, together
with exact vanishing of the connected all-3-pairs quantum-trace difference:
`epsFlavour = -3 * (q ^ 2 - 1) * deltaTAllPairsRaw` and `deltaTAllPairsConn = 0`. Over a
commutative ring this needs only `q` and `3` to be units. -/
theorem eps_flavour_eq_neg_three_q_sq_sub_one_mul_deltaT_allPairs {R : Type*} [CommRing R]
    (q trV3 : R) (hq : IsUnit q) (h3 : IsUnit (3 : R)) :
    let qdim3 := (q + Ring.inverse q) ^ 3
    let epsFlavour := (q - Ring.inverse q) * trV3 * Ring.inverse qdim3
    let deltaTAllPairsRaw :=
      (Ring.inverse q * ((-Ring.inverse 3 : R) * trV3) - q * 0) * Ring.inverse qdim3
    let deltaTAllPairsConn :=
      (Ring.inverse q * ((-Ring.inverse 3 : R) * trV3 + Ring.inverse 3 * trV3) - q * 0) *
        Ring.inverse qdim3
    epsFlavour = -3 * (q ^ 2 - 1) * deltaTAllPairsRaw ∧ deltaTAllPairsConn = 0 := by
  dsimp only
  have e := Ring.mul_inverse_cancel _ hq
  have e3 := Ring.mul_inverse_cancel _ h3
  refine ⟨?_, by ring⟩
  · linear_combination (-trV3*Ring.inverse ((q + Ring.inverse q) ^ 3)*(q
      + 3*Ring.inverse q*Ring.inverse 3 - Ring.inverse q)) * e
      + (-q*trV3*Ring.inverse q*Ring.inverse ((q + Ring.inverse q) ^ 3)*(q - Ring.inverse q)) * e3

end AllPairsWeightSpace

/-! ## 3. Two-Row Parameter `z(q) = q³ / (q² + 1)` Bar-Involution & `N = 2` Bracket Identity -/

section TwoRowParameterIdentities

/-- Canonical two-row trace parameter `z(q) = q ^ 3 / (q ^ 2 + 1)`. -/
noncomputable def twoRowParam {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 3 * Ring.inverse (q ^ 2 + 1)

/-- Bar-involution (`q ↦ q⁻¹`) and `N = 2` bracket identities (`qou-cds1`), with `q` and
`q² + 1` units:
1. `twoRowParam q⁻¹ = q⁻¹ ^ 4 * twoRowParam q` (bar-weight `-4`),
2. `twoRowParam q - twoRowParam q⁻¹ = q - q⁻¹` (exchanges `z` and `z - (q - q⁻¹)`),
3. `(q + q⁻¹)² - (q² + 1 + q⁻¹ ^ 2) = 1` (`[2]_q² - [3]_q = 1`),
4. `1 - 1 / (q + q⁻¹)² = (q² + 1 + q⁻¹ ^ 2) / (q + q⁻¹)²` (`b² = [3]_q / [2]_q²`). -/
theorem two_row_z_bar_defect_and_n2_rung {R : Type*} [CommRing R]
    (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    twoRowParam (Ring.inverse q) = Ring.inverse q ^ 4 * twoRowParam q ∧
      twoRowParam q - twoRowParam (Ring.inverse q) = q - Ring.inverse q ∧
      (q + Ring.inverse q) ^ 2 - (q ^ 2 + 1 + Ring.inverse q ^ 2) = 1 ∧
      1 - Ring.inverse ((q + Ring.inverse q) ^ 2) =
        (q ^ 2 + 1 + Ring.inverse q ^ 2) * Ring.inverse ((q + Ring.inverse q) ^ 2) := by
  have e := Ring.mul_inverse_cancel _ hq
  have ev := Ring.mul_inverse_cancel _ hq2
  have hu : IsUnit (Ring.inverse q ^ 2 + 1) := by
    refine isUnit_of_mul_isUnit_left (y := q ^ 2) ?_
    rw [show (Ring.inverse q ^ 2 + 1) * q ^ 2 = q ^ 2 + 1 by
      linear_combination (q * Ring.inverse q + 1) * e]
    exact hq2
  have eu := Ring.mul_inverse_cancel _ hu
  have hS : IsUnit ((q + Ring.inverse q) ^ 2) := by
    refine IsUnit.pow 2 (isUnit_of_mul_isUnit_left (y := q) ?_)
    rw [show (q + Ring.inverse q) * q = q ^ 2 + 1 by linear_combination e]
    exact hq2
  have eS := Ring.mul_inverse_cancel _ hS
  have h3 : (q + Ring.inverse q) ^ 2 - (q ^ 2 + 1 + Ring.inverse q ^ 2) = 1 := by
    linear_combination 2 * e
  refine ⟨?_, ?_, h3, ?_⟩
  · unfold twoRowParam
    · linear_combination (-Ring.inverse q^3*(q^6*Ring.inverse q^6*Ring.inverse (q ^ 2
        + 1)*Ring.inverse (Ring.inverse q ^ 2 + 1) + q^6*Ring.inverse q^4*Ring.inverse (q ^ 2
        + 1)*Ring.inverse (Ring.inverse q ^ 2 + 1) - q^6*Ring.inverse q^4*Ring.inverse (q ^ 2
        + 1) + q^5*Ring.inverse q^5*Ring.inverse (q ^ 2 + 1)*Ring.inverse (Ring.inverse q ^ 2
        + 1) - q^5*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)
        + q^4*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)*Ring.inverse (Ring.inverse q ^ 2
        + 1) - q^4*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)
        + q^3*Ring.inverse q^3*Ring.inverse (Ring.inverse q ^ 2
        + 1) - q^3*Ring.inverse q*Ring.inverse (q ^ 2 + 1)
        + q^2*Ring.inverse q^2*Ring.inverse (Ring.inverse q ^ 2 + 1)
        + q*Ring.inverse q*Ring.inverse (Ring.inverse q ^ 2 + 1)
        + Ring.inverse (Ring.inverse q ^ 2 + 1))) * e
        + (-q^4*Ring.inverse q^7*(q^3*Ring.inverse q^3*Ring.inverse (q ^ 2
        + 1)*Ring.inverse (Ring.inverse q ^ 2 + 1) + q^3*Ring.inverse q*Ring.inverse (q ^ 2
        + 1)*Ring.inverse (Ring.inverse q ^ 2 + 1) - q^3*Ring.inverse q*Ring.inverse (q ^ 2 + 1)
        + Ring.inverse (Ring.inverse q ^ 2 + 1))) * ev
        + (q^7*Ring.inverse q^8*Ring.inverse (q ^ 2 + 1)^2*(q^2 + 1)) * eu
  · unfold twoRowParam
    · linear_combination (-q^5*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)
        + q^4*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)*Ring.inverse (Ring.inverse q ^ 2
        + 1) - q^4*Ring.inverse q*Ring.inverse (q ^ 2
        + 1) - q^3*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)*Ring.inverse (Ring.inverse q ^ 2
        + 1) + q^3*Ring.inverse q^2 - q^3*Ring.inverse (q ^ 2 + 1)
        + q^2*Ring.inverse q^5*Ring.inverse (Ring.inverse q ^ 2 + 1) - q^2*Ring.inverse q^3
        + q^2*Ring.inverse q + q*Ring.inverse q^4*Ring.inverse (Ring.inverse q ^ 2
        + 1) - q*Ring.inverse q^2 + q + Ring.inverse q^3*Ring.inverse (Ring.inverse q ^ 2
        + 1) - Ring.inverse q) * e
        + (q^3*Ring.inverse q^3*(q^3*Ring.inverse q^2*Ring.inverse (q ^ 2
        + 1)*Ring.inverse (Ring.inverse q ^ 2 + 1) + q^3*Ring.inverse (q ^ 2
        + 1)*Ring.inverse (Ring.inverse q ^ 2 + 1) - q^3*Ring.inverse (q ^ 2 + 1) + q
        + Ring.inverse q^3*Ring.inverse (Ring.inverse q ^ 2 + 1) - Ring.inverse q)) * ev
        + (-q^3*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)*(q^2 + 1)*(q^3*Ring.inverse (q ^ 2
        + 1) - q + Ring.inverse q)) * eu
  · linear_combination -eS + Ring.inverse ((q + Ring.inverse q) ^ 2) * h3

end TwoRowParameterIdentities

/-! ## 4. `§3b-cond` Two-Channel Nucleon Splitting & Cottingham Sign Consequences -/

section ConditionalTwoChannelModel

/-- `@conjecture: primary`
Conditional hypothesis class (`§3b-cond`) for a two-channel nucleon mass-splitting model over
a commutative ring `K`: total `Δm_np = m_n - m_p` decomposes into `dm_strong + dm_em`, the
all-pairs repulsive Coulomb channel satisfies `dm_em = -(1 / 3) * k_em`
(`Σ_{i<j} Q_i Q_j(n - p) = -1/3`, with `1 / 3` written `Ring.inverse 3`), and free-neutron beta
decay satisfies `q_beta = dm_np - m_e`. No instance is registered; concrete spatial-kernel
selection for `k_em` and `dm_strong` remains open (`qou-37y0`).
-- Ref: [cottingham1963] W. N. Cottingham, Ann. Phys. 25 (1963), 424-432
-- Ref: [leitner2026] def:neutron-proton-mass-splitting -/
class TwoChannelNucleonSplittingHypothesis (K : Type*) [CommRing K]
    (dm_np dm_strong dm_em k_em m_e q_beta : K) : Prop where
  /-- Two-channel additive decomposition `Δm_np = Δm_strong + Δm_em`. -/
  splitting_add : dm_np = dm_strong + dm_em
  /-- Pairwise `(u, d, d) - (u, u, d)` Coulomb channel `Δm_em = -(1 / 3) * k_em`. -/
  em_pair_law : dm_em = -(Ring.inverse 3 : K) * k_em
  /-- Kinematic beta-decay endpoint relation `Q_β(n) = Δm_np - m_e`. -/
  qbeta_kinematic : q_beta = dm_np - m_e

/-- Conditional consequences of `TwoChannelNucleonSplittingHypothesis` over an ordered
commutative ring in which `3` is a unit: for any repulsive coupling `0 < k_em`,
1. `q_beta = dm_strong - (1 / 3) * k_em - m_e`,
2. `dm_strong = dm_np + (1 / 3) * k_em`,
3. `dm_em < 0` and `dm_np < dm_strong` (the strong isospin split strictly exceeds `m_n - m_p`). -/
theorem two_channel_qbeta_and_strong_enhancement_of_cottingham
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {dm_np dm_strong dm_em k_em m_e q_beta : K}
    [h : TwoChannelNucleonSplittingHypothesis K dm_np dm_strong dm_em k_em m_e q_beta]
    (h3u : IsUnit (3 : K)) (hk : 0 < k_em) :
    q_beta = dm_strong - (Ring.inverse 3 : K) * k_em - m_e ∧
      dm_strong = dm_np + (Ring.inverse 3 : K) * k_em ∧
      dm_em < 0 ∧
      dm_np < dm_strong := by
  have e3 := Ring.mul_inverse_cancel _ h3u
  have h1 : q_beta = dm_strong - (Ring.inverse 3 : K) * k_em - m_e := by
    rw [h.qbeta_kinematic, h.splitting_add, h.em_pair_law]
    ring
  have h2 : dm_strong = dm_np + (Ring.inverse 3 : K) * k_em := by
    have hs := h.splitting_add
    rw [h.em_pair_law] at hs
    linear_combination -hs
  have hthird : (0 : K) < Ring.inverse 3 := by linarith
  have hpos : 0 < (Ring.inverse 3 : K) * k_em := mul_pos hthird hk
  have h3 : dm_em < 0 := by
    rw [h.em_pair_law]
    linarith
  have h4 : dm_np < dm_strong := by
    rw [h2]
    linarith
  exact ⟨h1, h2, h3, h4⟩

end ConditionalTwoChannelModel

/-! ## 5. Field forms

Over a field `Ring.inverse` is `⁻¹` and `IsUnit` is `≠ 0`; the corollaries below restate the
ring results in the original field notation. -/

section FieldForms

variable {K : Type*} [Field K]

theorem reebHamiltonianCan_eq_div (a₂ a₁ a₀ p : K) :
    reebHamiltonianCan a₂ a₁ a₀ p = (p - a₁) ^ 2 / (4 * a₂) - a₀ := by
  simp [reebHamiltonianCan, Ring.inverse_eq_inv', div_eq_mul_inv]

theorem twoRowParam_eq_div (q : K) : twoRowParam q = q ^ 3 / (q ^ 2 + 1) := by
  simp [twoRowParam, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- Field form of `legendre_duality_exact`. -/
theorem legendre_duality_exact_field (a₂ a₁ a₀ p : K) (h2 : (2 : K) ≠ 0) (ha₂ : a₂ ≠ 0) :
    let v := (p - a₁) / (2 * a₂)
    reebCanonicalMomentum a₂ a₁ v = p ∧
      p * v - reebLagrangianQuad a₂ a₁ a₀ v = (p - a₁) ^ 2 / (4 * a₂) - a₀ := by
  have := legendre_duality_exact a₂ a₁ a₀ p h2.isUnit ha₂.isUnit
  simpa only [Ring.inverse_eq_inv', ← div_eq_mul_inv, reebHamiltonianCan_eq_div] using this

/-- Field form of `cartan_qtrace_breaks_self_pair_degeneracy`. -/
theorem cartan_qtrace_breaks_self_pair_degeneracy_field (q : K) (hq : q ≠ 0)
    (h3 : (3 : K) ≠ 0) :
    let deltaPair := (-1 / 3 : K) * q⁻¹ - q * 0
    let deltaSelf := (2 / 3 : K) * q⁻¹ - q * 1
    deltaSelf - deltaPair = -(q - q⁻¹) ∧
      (deltaSelf = deltaPair ↔ q ^ 2 = 1) := by
  have := cartan_qtrace_breaks_self_pair_degeneracy q hq.isUnit h3.isUnit
  simp only [Ring.inverse_eq_inv'] at this
  simpa only [neg_div, one_div, div_eq_mul_inv, neg_mul, one_mul] using this

/-- Field form of `eps_flavour_eq_neg_three_q_sq_sub_one_mul_deltaT_allPairs`. -/
theorem eps_flavour_eq_neg_three_q_sq_sub_one_mul_deltaT_allPairs_field
    (q trV3 : K) (hq : q ≠ 0) (h3 : (3 : K) ≠ 0) :
    let qdim3 := (q + q⁻¹) ^ 3
    let epsFlavour := (q - q⁻¹) * trV3 / qdim3
    let deltaTAllPairsRaw := (q⁻¹ * ((-1 / 3 : K) * trV3) - q * 0) / qdim3
    let deltaTAllPairsConn :=
      (q⁻¹ * ((-1 / 3 : K) * trV3 + (1 / 3 : K) * trV3) - q * 0) / qdim3
    epsFlavour = -3 * (q ^ 2 - 1) * deltaTAllPairsRaw ∧ deltaTAllPairsConn = 0 := by
  have := eps_flavour_eq_neg_three_q_sq_sub_one_mul_deltaT_allPairs q trV3 hq.isUnit h3.isUnit
  simp only [Ring.inverse_eq_inv'] at this
  simpa only [neg_div, one_div, div_eq_mul_inv, neg_mul, one_mul] using this

/-- Field form of `two_row_z_bar_defect_and_n2_rung`. -/
theorem two_row_z_bar_defect_and_n2_rung_field (q : K) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    q⁻¹ ^ 3 / (q⁻¹ ^ 2 + 1) = q⁻¹ ^ 4 * (q ^ 3 / (q ^ 2 + 1)) ∧
      q ^ 3 / (q ^ 2 + 1) - q⁻¹ ^ 3 / (q⁻¹ ^ 2 + 1) = q - q⁻¹ ∧
      (q + q⁻¹) ^ 2 - (q ^ 2 + 1 + q⁻¹ ^ 2) = 1 ∧
      1 - 1 / (q + q⁻¹) ^ 2 = (q ^ 2 + 1 + q⁻¹ ^ 2) / (q + q⁻¹) ^ 2 := by
  have := two_row_z_bar_defect_and_n2_rung q hq.isUnit hq2.isUnit
  simp only [Ring.inverse_eq_inv', twoRowParam_eq_div] at this
  simpa only [one_div, div_eq_mul_inv, one_mul] using this

end FieldForms

end QOU.MassTheory.NucleonSplittingLegendreCoulomb
