import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Instances.RealVectorSpace

/-!
# The logarithm is the only continuous additive reading of a positive multiplicative trace

`QOU.Brings.AtomWordCut.chain_paired_tr` (#10484) shows that the paired Markov trace of a
word cut into pieces is the product of the pieces' paired traces, τ(x†x) = ∏ τ(aₖ†aₖ). The
energy bridge B = E₀·ln(τ(free)/τ(atom)) reads that product as a sum. This file proves the
one step of that reading that is a theorem: if the energy depends on the word only through a
positive value v, through a function g that is continuous on (0, ∞) and turns products into
sums, then g = c·log with c = g(e).

What this does NOT prove (these remain premises of the bridge, item 2 of
`mtower-assumed-principles`):
* that the energy depends on the word only through τ(x†x) (piece-counting functionals are
  additive too);
* that the dependence is continuous (without it any ℚ-linear map on the logarithms of the
  piece values is additive);
* which trace is read (plain or paired, and the Markov parameter);
* the constant c, i.e. the unit E₀ and its sign.

Audit: `docs/audits/2026-12-03-energy-bridge-log-uniqueness-and-eigenphase-wraps.md`.
-/

namespace QOU.MassTheory.LogEnergyUniqueness

open Real

/-- **Cauchy on (0, ∞).** A function continuous on (0, ∞) that turns products of positive
numbers into sums is `c · log`, with `c = g (exp 1)`. -/
theorem eq_mul_log_of_mul_add {g : ℝ → ℝ}
    (hmul : ∀ x y, 0 < x → 0 < y → g (x * y) = g x + g y)
    (hcont : ContinuousOn g (Set.Ioi 0)) :
    ∀ x, 0 < x → g x = g (exp 1) * log x := by
  let f : ℝ →+ ℝ :=
    { toFun := fun t => g (exp t)
      map_zero' := by
        have h := hmul 1 1 one_pos one_pos
        rw [mul_one] at h
        show g (exp 0) = 0
        rw [exp_zero]
        linarith
      map_add' := fun s t => by
        show g (exp (s + t)) = g (exp s) + g (exp t)
        rw [exp_add]
        exact hmul _ _ (exp_pos s) (exp_pos t) }
  have hf : Continuous f :=
    hcont.comp_continuous continuous_exp (fun t => exp_pos t)
  intro x hx
  have h := map_real_smul f hf (log x) 1
  simp only [smul_eq_mul, mul_one] at h
  have hx' : g x = f (log x) := by
    show g x = g (exp (log x))
    rw [exp_log hx]
  rw [hx', h]
  show log x * g (exp 1) = g (exp 1) * log x
  ring

/-- **The energy reading.** Let `v` be a positive value attached to each word (for the bridge,
the paired trace τ(x†x)), and let the energy be `E w = g (v w)` with `g` continuous on (0, ∞)
and additive on products. Then `E w = c · log (v w)` with `c = g (exp 1)`. The constant `c`
is not fixed. -/
theorem energy_eq_mul_log {W : Type*} (v : W → ℝ) (hpos : ∀ w, 0 < v w)
    {g : ℝ → ℝ} (hmul : ∀ x y, 0 < x → 0 < y → g (x * y) = g x + g y)
    (hcont : ContinuousOn g (Set.Ioi 0)) (E : W → ℝ) (hE : ∀ w, E w = g (v w)) :
    ∀ w, E w = g (exp 1) * log (v w) := fun w => by
  rw [hE w]
  exact eq_mul_log_of_mul_add hmul hcont (v w) (hpos w)

/-- Additivity alone does not fix the constant: every `c · log` satisfies the hypotheses. -/
theorem mul_log_mul_add (c : ℝ) :
    ∀ x y, 0 < x → 0 < y → c * log (x * y) = c * log x + c * log y := by
  intro x y hx hy
  rw [log_mul hx.ne' hy.ne']
  ring

end QOU.MassTheory.LogEnergyUniqueness
