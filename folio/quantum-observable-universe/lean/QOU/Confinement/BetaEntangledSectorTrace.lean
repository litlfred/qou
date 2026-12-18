/-
# The two-strand kernel of the entangled β-decay sector trace

Bean `qou-99qc` (P4 of the 2026-11-20 β-decay programme). Owner (Carl), 2026-11-20: *"A beta decay
is not standalone. It is a particle interaction … it is a Gröbner basis calculation at the end of the
day."* Pre-registered in
`computations/probes/beta_gs_reduction_n_gammagamma/PREREGISTRATION.md`.

The probe `beta_gs_reduction_probe.py` reads an entangled six-strand word (nucleon `β_Bor` on strands
0–2, photon pair on 3–5, bridge letters between them) in the Jimbo representation and compares the
`K`-weighted trace over the sector `n ⊗ ν` (nucleon `T³ = −½`, lepton `= u`) with the sector
`p ⊗ e⁻` (nucleon `T³ = +½`, lepton `= d`). For the split word the two agree; one bridge crossing
separates them. This file proves the mechanism on the smallest space where it lives: one quark
strand and one lepton strand, `V ⊗ V`, basis `uu, ud, du, dd` (indices `0, 1, 2, 3`).

* `Rc` is the Jimbo crossing of `ChargedCurrentW.Rc` (columns are images): `uu ↦ q uu`,
  `ud ↦ du`, `du ↦ ud + h du`, `dd ↦ q dd`, with `h = q − q⁻¹`. Restated so this file depends on
  Mathlib only.
* `qtr X = Σᵢ wᵢ Xᵢᵢ`, `w = (q², 1, 1, q⁻²)` (the weight `q^{2T³}`).
* `qtr_markov` : for every element `a + b·Rc` of `H₂`, `qtr / [2]² = a + b·z_D`, `z_D = q³/(q²+1)`
  — the `K`-weighted trace IS the convention-D Ocneanu trace (the calibration the probe checks on
  `H₃` words).
* `secDiff X = X_{du,du} − X_{ud,ud}` : the `n⊗ν` sector (quark `d`, lepton `ν = u`) minus the
  `p⊗e⁻` sector (quark `u`, lepton `e⁻ = d`); both have `K`-weight 1.
* `secDiff_one` : the uncrossed (factorised) pair gives `0`.
* `secDiff_Rc`, `secDiff_Rcinv` : one crossing of either sign gives `h`.
* `secDiff_H2` : on all of `H₂`, `secDiff (a + b·Rc) = b·h` — the sector separation is carried
  entirely by the `h` term of the crossing, which `ChargedCurrentW.Rc_strand` identifies as the
  strand-tracked `W` exchange `h·E⊗F`.

What this does NOT establish: that the lepton strand is a second copy of `V` (assumption carried
from #8638); any energy scale (the probe's `S_N = m_μ[N]!/q^N` gives GeV-sized `Q₄`, far from
`Q_β`); anything about `n` versus `p` as Hecke ELEMENTS (they are one element, #8636 — the
separation here is a sector/state statement).

Base ring (§7c): generic `[CommRing K]` (`q⁻¹` read as `Ring.inverse q`), hypotheses `q` and
`q² + 1` units only where dividing (over a field, `q ≠ 0` and `q² + 1 ≠ 0`).

-- Ref: [jimbo1986] https://doi.org/10.1007/BF00400222
-- Ref: [kassel1995] Quantum Groups, Springer GTM 155, §VIII
-/
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import QOU.Core.QStep

namespace QOU.QuarkState.BetaEntangledSectorTrace

open Matrix

variable {K : Type*} [CommRing K]

local notation "ri" => Ring.inverse

/-- `h = q − q⁻¹`. -/
noncomputable def hh (q : K) : K := QStep.stepTwo q (ri q)
/-- The Jimbo crossing on `V ⊗ V`, basis `uu, ud, du, dd`; column `j` is the image of basis `j`. -/
noncomputable def Rc (q : K) : Matrix (Fin 4) (Fin 4) K :=
  !![q, 0, 0, 0;
     0, 0, 1, 0;
     0, 1, hh q, 0;
     0, 0, 0, q]

/-- `Rc⁻¹ = Rc − h`. -/
noncomputable def Rcinv (q : K) : Matrix (Fin 4) (Fin 4) K := Rc q - hh q • (1 : Matrix (Fin 4) (Fin 4) K)

/-- The Hecke relation `Rc² = h·Rc + 1` (so `Rc · Rcinv = 1`), for `q ≠ 0`. -/
theorem Rc_sq (q : K) (hq : IsUnit q) : Rc q * Rc q = hh q • Rc q + 1 := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Rc, hh, QStep.stepTwo, Matrix.mul_apply, Fin.sum_univ_four]
  · linear_combination (1) * e
  · ring
  · linear_combination (1) * e

theorem Rc_mul_Rcinv (q : K) (hq : IsUnit q) : Rc q * Rcinv q = 1 := by
  rw [Rcinv, Matrix.mul_sub, Rc_sq q hq, Matrix.mul_smul, Matrix.mul_one, add_sub_cancel_left]

/-- The weight `q^{2T³}` on `uu, ud, du, dd`. -/
noncomputable def wt (q : K) : Fin 4 → K := ![q ^ 2, 1, 1, ri q ^ 2]

/-- `K`-weighted trace. -/
noncomputable def qtr (q : K) (X : Matrix (Fin 4) (Fin 4) K) : K := ∑ i, wt q i * X i i

theorem qtr_one (q : K) (hq : IsUnit q) : qtr q 1 = (q + ri q) ^ 2 := by
  have e := Ring.mul_inverse_cancel q hq
  simp [qtr, wt, Fin.sum_univ_four]
  linear_combination (-2 : K) * e

theorem qtr_Rc (q : K) (hq : IsUnit q) : qtr q (Rc q) = q ^ 3 + q := by
  have e := Ring.mul_inverse_cancel q hq
  simp [qtr, wt, Rc, hh, QStep.stepTwo, Fin.sum_univ_four]
  · linear_combination ((ri q)) * e

/-- **The `K`-weighted trace is the convention-D Markov trace on all of `H₂`.** -/
theorem qtr_markov (q a b : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    qtr q (a • (1 : Matrix (Fin 4) (Fin 4) K) + b • Rc q) * ri ((q + ri q) ^ 2)
      = a + b * (q ^ 3 * ri (q ^ 2 + 1)) := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ h2
  have hb : ri (q + ri q) = q * ri (q ^ 2 + 1) := by
    have hm : (q + ri q) * (q * ri (q ^ 2 + 1)) = 1 := by
      linear_combination (norm := ring1) e2 + ri (q ^ 2 + 1) * e
    calc ri (q + ri q) = ri (q + ri q) * ((q + ri q) * (q * ri (q ^ 2 + 1))) := by
          rw [hm, mul_one]
      _ = q * ri (q ^ 2 + 1) := by
          rw [← mul_assoc, Ring.inverse_mul_cancel _ (IsUnit.of_mul_eq_one (a := _) _ hm), one_mul]
  have hlin : qtr q (a • (1 : Matrix (Fin 4) (Fin 4) K) + b • Rc q)
      = a * qtr q 1 + b * qtr q (Rc q) := by
    simp only [qtr, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Finset.mul_sum]
    rw [← Finset.sum_add_distrib]; congr 1; funext i; ring
  rw [hlin, qtr_one q hq, qtr_Rc q hq, ← Ring.inverse_pow, hb]
  · linear_combination ((ri (q ^ 2 + 1))^2*a*((ri q)*q + 2*q^2 + 1)) * e + (q^3*(ri (q ^ 2
      + 1))*b + q^2*(ri (q ^ 2 + 1))*a + (ri (q ^ 2 + 1))*a + a) * e2

/-- `n⊗ν` sector (`du`) minus `p⊗e⁻` sector (`ud`); both carry `K`-weight 1. -/
def secDiff (X : Matrix (Fin 4) (Fin 4) K) : K := X 2 2 - X 1 1

theorem wt_sectors_equal (q : K) : wt q 2 = wt q 1 := rfl

/-- **Factorised (uncrossed) pair: no sector separation.** -/
theorem secDiff_one : secDiff (1 : Matrix (Fin 4) (Fin 4) K) = 0 := by
  simp [secDiff]

/-- **One positive crossing separates the sectors by exactly `h`.** -/
theorem secDiff_Rc (q : K) : secDiff (Rc q) = hh q := by
  simp [secDiff, Rc]

/-- **One negative crossing separates them by the same `h`.** -/
theorem secDiff_Rcinv (q : K) : secDiff (Rcinv q) = hh q := by
  simp [secDiff, Rcinv, Rc, Matrix.sub_apply]

/-- **On all of `H₂` the separation is the `σ`-coefficient times `h`.** -/
theorem secDiff_H2 (q a b : K) :
    secDiff (a • (1 : Matrix (Fin 4) (Fin 4) K) + b • Rc q) = b * hh q := by
  simp [secDiff, Rc]

/-- At `q = 1` (`h = 0`) the separation vanishes: it is a first-order effect in `h`. -/
theorem secDiff_Rc_at_one : secDiff (Rc (1 : K)) = 0 := by
  simp [secDiff_Rc, hh, QStep.stepTwo]

end QOU.QuarkState.BetaEntangledSectorTrace
