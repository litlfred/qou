import QOU.Nuclear.AxialBlockEigenweight

/-!
# The Q-value functional must not carry the weak-current insertion (given N33)

Front G, Dec 5 2026, a request from the Q_β ladder thread (PR 11731): settle by structure, not by the
miss, whether the Q-value functional is C1 or the current-inserted trace (§11–§12, which gives 3/2 at
`q = 1` instead of 3/4).

## The argument

1. **The loop is central** (`J_comm_*`). `J = Δ²E Δ²F` on `W_p`, and also `Δ²F Δ²E` on `W_n`, commutes
   with both braid generators on both weight spaces. So inserting it only re-weights the two
   isotypic blocks of `H₃`: by `[2]²` on `χ_(3)` and by `1` on `χ_(2,1)` (`J_w`, `J_perp`).
2. **A Q-value is a mass difference.** Q-values are kinematic: `Q = m_n − m_p − m_e`. Under the adopted
   N33 (`def:sector-labelled-mass`, owner tap 23:43:03Z Dec 4, card
   cmsg_01CLiYvjTLE97k3bqmy2GDQMVVqLJfTQDbT1k9gQL59oUk), a nucleon mass is a **sector mass**, i.e. a
   sector of the convention-D Markov trace. Its defining property is that the four sectors of any
   element add up to `def:mass-identity`; on the identity they add up to `1`
   (`refined_sectors_identity_sum`).
3. **The inserted functional is not a sector of the Markov trace** (`inserted_not_sector_mass`).
   On the identity of `W_p` it gives `q(3 + [3])d`, not the Markov sector value `3qd`. So it fails the
   defining property as soon as `[3]·q·d ≠ 0`. A functional that is not a sector mass cannot be a
   difference of masses. Hence the Q-value functional is `refinedDecay` (C1), not `currentDecay`
   (`qvalue_functional_is_C1`).
4. **Where the loop goes instead.** The loop is bilinear in the transition block
   (`J = N·N`, `N = Δ²E|_{W_n→W_p}`). That is the shape of a squared matrix element, and its
   q-structure is the axial depletion `[3]/[2]²` of `g_A⁽⁰⁾` (`axial_depletion_from_loop`). That is
   the rate side.

**Status: derived, conditional on the adopted N33 and `def:mass-identity`.** Without N33 the question
is the one N33 already answers. Nothing here touches g(1) or U-1, nothing is wired, and no value is
compared.
-/

namespace QOU.QBeta.QValueNoCurrentInsertion

open Matrix
open QOU.QBeta.FlavourC1LabelledTrace
open QOU.QBeta.WeakCurrentInsertedTrace
open QOU.QBeta.AxialBlockEigenweight

variable {R : Type*} [CommRing R]

theorem J_comm_Ap1 (q qi : R) (hq : q * qi = 1) : J q qi * Ap1 q qi = Ap1 q qi * J q qi := by
  rw [J_eq q qi hq]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Ap1, Matrix.mul_apply, Fin.sum_univ_three] <;>
    (first | ring1 | linear_combination (norm := ring1) hq | linear_combination (norm := ring1) -hq)

theorem J_comm_Ap2Inv (q qi : R) (hq : q * qi = 1) : J q qi * Ap2Inv q qi = Ap2Inv q qi * J q qi := by
  rw [J_eq q qi hq]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Ap2Inv, Matrix.mul_apply, Fin.sum_univ_three] <;>
    (first | ring1 | linear_combination (norm := ring1) hq | linear_combination (norm := ring1) -hq)

theorem J_comm_Bn1 (q qi : R) (hq : q * qi = 1) : J q qi * Bn1 q qi = Bn1 q qi * J q qi := by
  rw [J_eq q qi hq]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Bn1, Matrix.mul_apply, Fin.sum_univ_three] <;>
    (first | ring1 | linear_combination (norm := ring1) hq | linear_combination (norm := ring1) -hq)

theorem J_comm_Bn2Inv (q qi : R) (hq : q * qi = 1) : J q qi * Bn2Inv q qi = Bn2Inv q qi * J q qi := by
  rw [J_eq q qi hq]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Bn2Inv, Matrix.mul_apply, Fin.sum_univ_three] <;>
    (first | ring1 | linear_combination (norm := ring1) hq | linear_combination (norm := ring1) -hq)

/-- The inserted proton-sector value on the identity: `q·tr(J)·d = q(3 + [3])d`. -/
theorem inserted_identity (q qi d : R) (hq : q * qi = 1) :
    q * trace (J q qi * 1) * d = q * (3 + q3 q qi) * d := by
  rw [Matrix.mul_one, J_eq q qi hq]
  simp [Matrix.trace_fin_three, q3]; ring

/-- The Markov (N33) proton-sector value on the identity: `q·tr(1)·d = 3qd`. -/
theorem sector_identity (q qi d : R) :
    refinedLabelledMass q qi d 1 .uud (1 : Matrix (Fin 3) (Fin 3) R) = 3 * q * d := by
  simp [refinedLabelledMass, sectorWeight, Matrix.trace_fin_three]; ring

/-- **The inserted functional is not a sector of the Markov trace**: if it agreed with the N33
proton-sector mass on the identity, then `q·[3]·d = 0`. -/
theorem inserted_not_sector_mass (q qi d : R) (hq : q * qi = 1)
    (hagree : q * trace (J q qi * 1) * d
      = refinedLabelledMass q qi d 1 .uud (1 : Matrix (Fin 3) (Fin 3) R)) :
    q * q3 q qi * d = 0 := by
  rw [inserted_identity q qi d hq, sector_identity] at hagree
  linear_combination hagree

/-- Contrapositive form: whenever `q·[3]·d` is a unit (e.g. `q` a unit, `[3]` and `d` units; at `q = 1`
this is `3d`), the inserted proton-sector functional is not the N33 sector mass. -/
theorem inserted_ne_sector_mass (q qi d : R) (hq : q * qi = 1) (hu : IsUnit (q * q3 q qi * d))
    [Nontrivial R] :
    q * trace (J q qi * 1) * d
      ≠ refinedLabelledMass q qi d 1 .uud (1 : Matrix (Fin 3) (Fin 3) R) := by
  intro h
  exact hu.ne_zero (inserted_not_sector_mass q qi d hq h)

/-- **The Q-value functional is C1.** A Q-value is a mass difference, and under N33 a mass is a
sector mass, so the functional is `refinedDecay`. That equals C1 (`refinedDecay_eq_C1`) and differs
from the current-inserted functional by exactly `(qi − q)[3]d` (`currentDecay_eq`). -/
theorem qvalue_functional_is_C1 (q qi d : R) (hq : q * qi = 1) :
    refinedDecay q qi d (V3A q qi) (V3B q qi) = epsN' qi d (V3B q qi) - epsP' q d (V3A q qi) ∧
      currentDecay q qi d - refinedDecay q qi d (V3A q qi) (V3B q qi)
        = (qi - q) * q3 q qi * d := by
  refine ⟨refinedDecay_eq_C1 q qi d _ _, ?_⟩
  rw [currentDecay_eq q qi d hq, refinedDecay_eq_C1, q3]
  ring

end QOU.QBeta.QValueNoCurrentInsertion
