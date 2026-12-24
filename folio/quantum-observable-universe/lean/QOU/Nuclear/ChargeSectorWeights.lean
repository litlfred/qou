import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.Group.Int.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# Charge-sector weights of the nucleon and the electron

The state weight of a braid read on one `K`-weight sector `W_k` (`K = q^k`) of `V^{⊗n}`,
`V = R²`, `K = diag(q, q⁻¹)`, in three normalisations of `def:mass-identity`:

* **B** `Z = q^(−2w) · q^k · tr_W ρ(β)` — the mass identity restricted to `W_k`;
* **A** `Z = q^k · tr_W ρ(β) / [2]_q³` — the corpus's nucleon weight `ε` (no framing);
* **A′** `Z = q^(−2w) · q^k · tr_W ρ(β) / [2]_q³` — A with the framing factor.

This file is the algebraic half (generic field, §7c). It proves:

* `affine_charge_map_unique`: the only affine map `k = a·Q + b` sending the proton (`Q = 1`) to
  `K = q` and the neutron (`Q = 0`) to `K = q⁻¹` is `k = 2Q − 1`; so the electron (`Q = −1`) sits
  on `K = q⁻³`.
* `neutron_over_proton_A`, `…_A'`, `…_B`: when the two nucleon sector traces agree
  (`QOU.BraidsAndKnots.NucleonWeightSpaceTraces.trace_word_eq` for the nucleon word), the
  neutron weight is `q⁻²` times the proton weight, in every normalisation.
* `electron_weight_A`, `…_A'`, `…_B`: with the electron trace `q³` on its sector (exact
  computation, `additive_weight_space_probe.py`; on the one-dimensional all-down sector each
  generator of `σ₀σ₁σ₀` acts by the diagonal `R`-matrix entry `q`), the electron weights are
  `1/[2]³`, `1/(q⁶[2]³)` and `q⁻⁶`.

The trace values are inputs here, named as hypotheses; nothing measured enters.
The archimedean half (energies `−Λ log Z`, the ratio bounds) is `ChargeSectorLogEnergy.lean`.
-/

namespace QOU.Nuclear.ChargeSectorWeights

variable {R : Type*} [CommRing R]

/-- The quantum integer `[2]_q = q + q⁻¹`, for an invertible `q`. -/
def qTwo (q : Rˣ) : R := q + ↑q⁻¹

/-- Normalisation A: `q^k · t / [2]³` (division by `[2]³` is `Ring.inverse`, exact when `[2]` is
a unit). -/
noncomputable def weightA (q : Rˣ) (k : ℤ) (t : R) : R := ↑(q ^ k) * t * Ring.inverse (qTwo q ^ 3)

/-- Normalisation A′: `q^(−2w) · q^k · t / [2]³`. -/
noncomputable def weightA' (q : Rˣ) (k w : ℤ) (t : R) : R :=
  ↑(q ^ (-2 * w)) * ↑(q ^ k) * t * Ring.inverse (qTwo q ^ 3)

/-- Normalisation B: `q^(−2w) · q^k · t`. -/
def weightB (q : Rˣ) (k w : ℤ) (t : R) : R := ↑(q ^ (-2 * w)) * ↑(q ^ k) * t

/-- The affine charge map fixed by the two nucleons is `k = 2Q − 1`. -/
theorem affine_charge_map_unique (a b : R) (hp : a * 1 + b = 1) (hn : a * 0 + b = -1) :
    a = 2 ∧ b = -1 := by
  have hb : b = -1 := by simpa using hn
  refine ⟨?_, hb⟩
  subst hb
  linear_combination hp

/-- The electron (`Q = −1`) sits on `K = q⁻³` under `k = 2Q − 1`. -/
theorem electron_sector : (2 : ℤ) * (-1) - 1 = -3 := by norm_num

/-- Powers of a unit multiply by adding exponents, read in `R`. -/
private lemma zpow_mul_val (q : Rˣ) (m n : ℤ) :
    (↑(q ^ m) : R) * ↑(q ^ n) = ↑(q ^ (m + n)) := by
  rw [← Units.val_mul, ← zpow_add]

theorem neutron_over_proton_A (q : Rˣ) (t : R) :
    weightA q (-1) t = ↑(q ^ (-2 : ℤ)) * weightA q 1 t := by
  unfold weightA
  rw [← mul_assoc, ← mul_assoc, zpow_mul_val]
  norm_num

theorem neutron_over_proton_A' (q : Rˣ) (t : R) :
    weightA' q (-1) 0 t = ↑(q ^ (-2 : ℤ)) * weightA' q 1 0 t := by
  unfold weightA'
  simp only [mul_zero, zpow_zero, Units.val_one, one_mul]
  rw [← mul_assoc, ← mul_assoc, zpow_mul_val]
  norm_num

theorem neutron_over_proton_B (q : Rˣ) (t : R) :
    weightB q (-1) 0 t = ↑(q ^ (-2 : ℤ)) * weightB q 1 0 t := by
  unfold weightB
  simp only [mul_zero, zpow_zero, Units.val_one, one_mul]
  rw [← mul_assoc, zpow_mul_val]
  norm_num

theorem electron_weight_A (q : Rˣ) :
    weightA q (-3) ↑(q ^ (3 : ℤ)) = Ring.inverse (qTwo q ^ 3) := by
  unfold weightA
  rw [zpow_mul_val]
  norm_num

theorem electron_weight_A' (q : Rˣ) :
    weightA' q (-3) 3 ↑(q ^ (3 : ℤ)) = ↑(q ^ (-6 : ℤ)) * Ring.inverse (qTwo q ^ 3) := by
  unfold weightA'
  rw [mul_assoc (↑(q ^ (-2 * 3 : ℤ)) : R), zpow_mul_val, zpow_mul_val]
  norm_num

theorem electron_weight_B (q : Rˣ) :
    weightB q (-3) 3 ↑(q ^ (3 : ℤ)) = ↑(q ^ (-6 : ℤ)) := by
  unfold weightB
  rw [mul_assoc, zpow_mul_val, zpow_mul_val]
  norm_num

end QOU.Nuclear.ChargeSectorWeights
