import Mathlib.Tactic

/-!
# The two rank-four readings of N28 and N40 differ by `[3] h²`

Named choice N40 reads the kaon-to-pion ratio from `[3][4] = [2]·dim_q Λ²(ℂ⁴)` with `ℂ⁴` a q-deformed
rank-four space, and named choice N28 needs a rank-four frame. If the frame is `V ⊗ V'` for two
doublets (spin(4) as SU_q(2) × SU_q(2)), then `Λ²(V ⊗ V') = (Sym²V ⊗ Λ²V') ⊕ (Λ²V ⊗ Sym²V')` has
q-dimension `[3] + [3] = 2[3]`. The identity below says the two q-dimensions, multiplied by `[2]`,
differ exactly by `[2]·[3]·h²` with `h = q − q⁻¹`. At `q = 1` they agree; for `q ≠ ±1` they do not.

Division-free: `qi` stands for `q⁻¹` with `q * qi = 1`. No physics claim, no measured value.
-/

namespace QOU.StandardModel.RankFourReadingsDiffer

variable {K : Type*} [CommRing K]

/-- `[2]`, `[3]`, `[4]` with `qi = q⁻¹`. -/
def q2 (q qi : K) : K := q + qi
def q3 (q qi : K) : K := q ^ 2 + 1 + qi ^ 2
def q4 (q qi : K) : K := q ^ 3 + q + qi + qi ^ 3

/-- `[4] = [2] (q² + q⁻²) = [2] (2 + h²)`. -/
theorem q4_eq (q qi : K) (h : q * qi = 1) : q4 q qi = q2 q qi * (2 + (q - qi) ^ 2) := by
  unfold q4 q2
  linear_combination (q + qi) * h

/-- **The two rank-four readings differ by `[2][3]h²`.** `[3][4]` (the `ℂ⁴` reading of N40) minus
`[2]·2[3]` (the `SU_q(2) × SU_q(2)` frame reading of N28) equals `[2]·[3]·h²`. -/
theorem readings_differ (q qi : K) (h : q * qi = 1) :
    q3 q qi * q4 q qi - q2 q qi * (2 * q3 q qi) = q2 q qi * q3 q qi * (q - qi) ^ 2 := by
  rw [q4_eq q qi h]; ring

/-- They agree exactly when `[2][3]h² = 0`, in particular at `q = qi` (i.e. `q = ±1`). -/
theorem readings_agree_at_one (q qi : K) (h : q * qi = 1) (hq : q = qi) :
    q3 q qi * q4 q qi = q2 q qi * (2 * q3 q qi) := by
  have := readings_differ q qi h
  rw [hq] at this ⊢
  linear_combination this

end QOU.StandardModel.RankFourReadingsDiffer
