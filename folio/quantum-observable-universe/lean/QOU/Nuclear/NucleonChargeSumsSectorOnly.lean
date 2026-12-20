import Mathlib.Tactic

/-!
# Nucleon charge sums depend only on the sector

Thread "Derive the n–p splitting size" (2026-12-11). Audit
`docs/audits/2026-12-11-np-em-accounting-sector-only.md`.

Write each strand's weak label as `t = 2T³ ∈ {+1, −1}` (so `t ^ 2 = 1`) and its charge, scaled
by 6, as `e = 6Q = 3t + 1` (`u ↦ 4`, `d ↦ −2`). For three strands, the charge-square sum
`Σ e_a²` and the pair sum `Σ_{a<b} e_a e_b` are polynomials in the total `T = t₁ + t₂ + t₃`
alone:

* `Σ e_a² = 30 + 6T`,
* `2 Σ_{a<b} e_a e_b = (3T + 3)² − 30 − 6T`.

So every charge-structure factor of a nucleon is a function of its sector (`T = +1` proton,
`T = −1` neutron). A sector function such as the flavour cell is therefore "charge-odd" in the
same sense as a pair-Coulomb term: the charge structure cannot tell the two apart at `A = 1`.
At the sector values: proton `Σ e² = 36`, pair `0`; neutron `Σ e² = 24`, pair `−12`
(that is `ΣQ² = 1, 2/3` and `Σ_{a<b} Q_a Q_b = 0, −1/3`).

Any commutative ring, no division, no measured numbers.
-/

namespace QOU.Nuclear.NucleonChargeSumsSectorOnly

variable {R : Type*} [CommRing R]

/-- Scaled charge `6Q = 3·(2T³) + 1` of one strand. -/
def e (t : R) : R := 3 * t + 1

/-- `Σ (6Q_a)² = 30 + 6T` for three strands with `t_a² = 1`. -/
theorem sumSq_eq (t₁ t₂ t₃ : R) (h₁ : t₁ ^ 2 = 1) (h₂ : t₂ ^ 2 = 1) (h₃ : t₃ ^ 2 = 1) :
    e t₁ ^ 2 + e t₂ ^ 2 + e t₃ ^ 2 = 30 + 6 * (t₁ + t₂ + t₃) := by
  unfold e
  linear_combination 9 * h₁ + 9 * h₂ + 9 * h₃

/-- `2 Σ_{a<b} (6Q_a)(6Q_b) = (3T + 3)² − 30 − 6T` for three strands with `t_a² = 1`. -/
theorem pairSum_eq (t₁ t₂ t₃ : R) (h₁ : t₁ ^ 2 = 1) (h₂ : t₂ ^ 2 = 1) (h₃ : t₃ ^ 2 = 1) :
    2 * (e t₁ * e t₂ + e t₁ * e t₃ + e t₂ * e t₃) =
      (3 * (t₁ + t₂ + t₃) + 3) ^ 2 - 30 - 6 * (t₁ + t₂ + t₃) := by
  unfold e
  linear_combination (-9) * h₁ + (-9) * h₂ + (-9) * h₃

/-- Two strand assignments with the same total label have the same charge-square sum. -/
theorem sumSq_sector_only (t₁ t₂ t₃ s₁ s₂ s₃ : R)
    (h₁ : t₁ ^ 2 = 1) (h₂ : t₂ ^ 2 = 1) (h₃ : t₃ ^ 2 = 1)
    (k₁ : s₁ ^ 2 = 1) (k₂ : s₂ ^ 2 = 1) (k₃ : s₃ ^ 2 = 1)
    (hT : t₁ + t₂ + t₃ = s₁ + s₂ + s₃) :
    e t₁ ^ 2 + e t₂ ^ 2 + e t₃ ^ 2 = e s₁ ^ 2 + e s₂ ^ 2 + e s₃ ^ 2 := by
  rw [sumSq_eq t₁ t₂ t₃ h₁ h₂ h₃, sumSq_eq s₁ s₂ s₃ k₁ k₂ k₃, hT]

/-- Two strand assignments with the same total label have the same (doubled) pair sum. -/
theorem pairSum_sector_only (t₁ t₂ t₃ s₁ s₂ s₃ : R)
    (h₁ : t₁ ^ 2 = 1) (h₂ : t₂ ^ 2 = 1) (h₃ : t₃ ^ 2 = 1)
    (k₁ : s₁ ^ 2 = 1) (k₂ : s₂ ^ 2 = 1) (k₃ : s₃ ^ 2 = 1)
    (hT : t₁ + t₂ + t₃ = s₁ + s₂ + s₃) :
    2 * (e t₁ * e t₂ + e t₁ * e t₃ + e t₂ * e t₃) =
      2 * (e s₁ * e s₂ + e s₁ * e s₃ + e s₂ * e s₃) := by
  rw [pairSum_eq t₁ t₂ t₃ h₁ h₂ h₃, pairSum_eq s₁ s₂ s₃ k₁ k₂ k₃, hT]

/-- Proton `uud`: `Σ e² = 36`, doubled pair sum `0`. -/
theorem proton_values :
    e (1 : R) ^ 2 + e 1 ^ 2 + e (-1) ^ 2 = 36 ∧
      2 * (e (1 : R) * e 1 + e 1 * e (-1) + e 1 * e (-1)) = 0 := by
  unfold e; constructor <;> ring

/-- Neutron `udd`: `Σ e² = 24`, doubled pair sum `−24`. -/
theorem neutron_values :
    e (1 : R) ^ 2 + e (-1) ^ 2 + e (-1) ^ 2 = 24 ∧
      2 * (e (1 : R) * e (-1) + e 1 * e (-1) + e (-1) * e (-1)) = -24 := by
  unfold e; constructor <;> ring

end QOU.Nuclear.NucleonChargeSumsSectorOnly
