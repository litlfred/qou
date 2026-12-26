import Mathlib.Tactic

/-!
# The Coulomb cell radius as two meridian steps in the exceptional divisor

Issue #11005; audit `docs/audits/2026-12-03-coulomb-cell-radius-routes.md` §5.

The nucleus size law is `R_A = c · λ̄_π · A^{1/3}` (`QOU/Nuclear/CoulombBlockSize.lean`), with
`λ̄_π` the CAL-3 length and `c` open (owner card, 2026-11-28).

**Corpus fact (used, not assumed).** In the exceptional-divisor fibre `𝒮_p` one meridian turn is
one crossing, and its holonomy is multiplication by `q`. Turns compose multiplicatively
(`meridian-holonomy-boost`, `meridian-exceptional-divisor-note`). Below, `stepHolonomy q n` is
the holonomy of `n` turns, defined by that recursion.

**Conjecture `CellFibreSteps` (no instance; owner proposal 2026-12-03).** The nucleon cell is
`λ̄_π` carried through the unknot's meridian steps inside the divisor, and the unknot takes two
of them. Then `c = q²`. The two-step count is the owner's hypothesis. The step holonomy is the
corpus fact. The class is not blind: a comparison had already pointed at `c ≈ q₀^{2.07}`.

Generic field. No numerals from measurement.
-/

namespace QOU.Nuclear.CoulombCellFibreSteps

variable {R : Type*} [CommRing R]

local notation "inv" => Ring.inverse

/-- Holonomy of `n` meridian turns: each turn multiplies by `q`. -/
def stepHolonomy (q : R) : ℕ → R
  | 0 => 1
  | n + 1 => stepHolonomy q n * q

theorem stepHolonomy_eq_pow (q : R) (n : ℕ) : stepHolonomy q n = q ^ n := by
  induction n with
  | zero => simp [stepHolonomy]
  | succ n ih => simp [stepHolonomy, ih, pow_succ]

/-- Turns compose: `m` turns then `n` turns is `m + n` turns. Unconditional. -/
theorem stepHolonomy_add (q : R) (m n : ℕ) :
    stepHolonomy q (m + n) = stepHolonomy q m * stepHolonomy q n := by
  simp [stepHolonomy_eq_pow, pow_add]

/-- Coulomb energy scales as `1/c`, so moving the cell from `m` steps to `m + k` steps divides
the Coulomb energy by `q^k`. Unconditional: this is what the step count controls. -/
theorem coulomb_step_ratio (q K r : R) (m k : ℕ) :
    K * inv (stepHolonomy q (m + k) * r) = (K * inv (stepHolonomy q m * r)) * inv (q ^ k) := by
  rw [stepHolonomy_add, stepHolonomy_eq_pow q k, Ring.mul_inverse_rev, Ring.mul_inverse_rev,
    Ring.mul_inverse_rev]
  ring

/-- The light-cone reading `q²` against the bar-even reading `(q² + q⁻²)/2` (`cosh 2η`):
for `q > 1` the light-cone value is strictly larger, so the two readings are different
numbers and the fork is real. Ordered field (archimedean side of the wall). -/
theorem lightcone_gt_barEven {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    (q : F) (hq : 1 < q) (hqu : IsUnit q) : q ^ 2 + Ring.inverse (q ^ 2) < 2 * q ^ 2 := by
  have h0 : 0 < q := lt_trans zero_lt_one hq
  have hq2 : 1 < q ^ 2 := one_lt_pow₀ hq (by norm_num)
  have e := Ring.mul_inverse_cancel _ (hqu.pow 2)
  have hpos : 0 < Ring.inverse (q ^ 2) :=
    pos_of_mul_pos_right (by rw [e]; exact one_pos) (by positivity)
  have hinv : Ring.inverse (q ^ 2) < 1 := by nlinarith
  linarith

/-- **Conjecture (no instance).** The cell coefficient `c` is the holonomy of the unknot's
meridian steps in the exceptional divisor, and that step count is two. -/
class CellFibreSteps (R : Type*) [CommRing R] where
  /-- the aether deformation parameter -/
  q : R
  q_ne : IsUnit q
  /-- number of meridian steps the nucleon's unknot takes inside the divisor -/
  steps : ℕ
  /-- the cell coefficient in `R_A = c · λ̄_π · A^{1/3}` -/
  c : R
  /-- the cell is `λ̄_π` carried through those steps -/
  cell_eq : c = stepHolonomy q steps
  /-- owner hypothesis: the unknot is two steps -/
  steps_eq : steps = 2

/-- Under the conjecture, `c = q²`. -/
theorem c_eq_sq [h : CellFibreSteps R] : h.c = h.q ^ 2 := by
  rw [h.cell_eq, h.steps_eq, stepHolonomy_eq_pow]

/-- The two-step cell lies on the boost hyperbola at doubled rapidity:
`c + c⁻¹ = (q + q⁻¹)² − 2`. -/
theorem c_add_inv [h : CellFibreSteps R] :
    h.c + inv h.c = (h.q + inv h.q) ^ 2 - 2 := by
  rw [c_eq_sq, ← Ring.inverse_pow]
  have e := Ring.mul_inverse_cancel _ h.q_ne
  linear_combination (-2 : R) * e

/-- Its bar-odd part factors through one step: `c − c⁻¹ = (q + q⁻¹)(q − q⁻¹)`. -/
theorem c_sub_inv [h : CellFibreSteps R] :
    h.c - inv h.c = (h.q + inv h.q) * (h.q - inv h.q) := by
  rw [c_eq_sq, ← Ring.inverse_pow]
  ring

/-- Any Coulomb energy `K / (c · r)` on the cell is the `c = 1` energy divided by `q²`. -/
theorem coulomb_scale [h : CellFibreSteps R] (K r : R) :
    K * inv (h.c * r) = (K * inv r) * inv (h.q ^ 2) := by
  rw [c_eq_sq, Ring.mul_inverse_rev]
  ring

end QOU.Nuclear.CoulombCellFibreSteps
