import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.IsOpenConfSet
import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.GenPathOne
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# Two points that turn by a half turn, in logarithmic coordinates

A configuration of three points in `ℂ` of which the first two are closer to each other than twice
their distance to the third is written with the centre `m` of the first two as

    cfg (m, v, u) = (m - e^{v+u}/2, m + e^{v+u}/2, m + e^v),     Re u < log 2.

The triples `(m, v, u)` with `Re u < log 2` form a convex set `Near`, and `cfg` is a continuous map
from it to the configuration space. Adding `πi` to `u` exchanges the first two points
(`cfg_add_pi`), and along `u = u₀ + πi t` they turn by a counterclockwise half turn.

`turn_homotopic`: every path of configurations that lifts to a path in `Near` from `(m, v, u)` to
`(m, v, u + πi)` is, up to a path to the base configuration `(0, 1, 2)`, homotopic to the standard
half turn `genPath 0`. The reason is that `Near` is convex, so any two paths in it with the same end
points are homotopic.

Archimedean step: T1 turn_homotopic
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set Complex _root_.KZHolonomy

/-- The parameters `(m, v, u)` with `Re u < log 2`. -/
def Near : Set (ℂ × ℂ × ℂ) := {p | p.2.2.re < Real.log 2}

lemma convex_near : Convex ℝ Near := by
  intro p hp q hq a b ha hb hab
  simp only [Near, mem_ofPred_eq, Prod.snd_add, Prod.smul_snd, add_re, smul_re, smul_eq_mul] at *
  have h1 : a * p.2.2.re ≤ a * Real.log 2 := mul_le_mul_of_nonneg_left hp.le ha
  have h2 : b * q.2.2.re ≤ b * Real.log 2 := mul_le_mul_of_nonneg_left hq.le hb
  have h3 : a * Real.log 2 + b * Real.log 2 = Real.log 2 := by rw [← add_mul, hab, one_mul]
  rcases eq_or_lt_of_le ha with h | h
  · subst h
    have : b = 1 := by linarith
    subst this; linarith
  · have := mul_lt_mul_of_pos_left hp h
    linarith

/-- The three points. -/
noncomputable def cfg (p : ℂ × ℂ × ℂ) : Fin 3 → ℂ :=
  ![p.1 - exp (p.2.1 + p.2.2) / 2, p.1 + exp (p.2.1 + p.2.2) / 2, p.1 + exp p.2.1]

lemma continuous_cfg : Continuous cfg := by
  refine continuous_pi fun i => ?_
  fin_cases i <;> simp [cfg] <;> fun_prop

lemma cfg_mem {p : ℂ × ℂ × ℂ} (hp : p ∈ Near) : cfg p ∈ confSet 3 := by
  obtain ⟨m, v, u⟩ := p
  have hu : ‖exp u‖ < 2 := by
    rw [norm_exp]
    calc Real.exp u.re < Real.exp (Real.log 2) := Real.exp_lt_exp.mpr hp
      _ = 2 := Real.exp_log two_pos
  have h1 : exp (v + u) ≠ 0 := exp_ne_zero _
  have h2 : ∀ s : ℂ, ‖s‖ = 1 / 2 → exp v ≠ s * exp (v + u) := by
    intro s hs h
    rw [exp_add] at h
    have h3 : s * exp u = 1 := by
      have := mul_right_cancel₀ (exp_ne_zero v)
        (show (s * exp u) * exp v = 1 * exp v by rw [one_mul]; conv_rhs => rw [h]
                                                 ring)
      exact this
    have h4 := congrArg norm h3
    rw [norm_mul, hs, norm_one] at h4
    linarith
  have a1 : exp v ≠ exp (v + u) / 2 := fun h => h2 (1 / 2) (by norm_num) (by rw [h]; ring)
  have a2 : exp v ≠ -(exp (v + u) / 2) := fun h => h2 (-(1 / 2)) (by norm_num) (by rw [h]; ring)
  intro i j hij
  fin_cases i <;> fin_cases j <;> simp [cfg] at hij ⊢
  · exact h1 (by linear_combination -hij)
  · exact a2 (by linear_combination -hij)
  · exact h1 (by linear_combination hij)
  · exact a1 (by linear_combination -hij)
  · exact a2 (by linear_combination hij)
  · exact a1 (by linear_combination hij)

/-- **Adding `πi` exchanges the first two points.** -/
lemma cfg_add_pi (m v u : ℂ) :
    cfg (m, v, u + Real.pi * I) = cfg (m, v, u) ∘ Equiv.swap (0 : Fin 3) 1 := by
  have h : exp (v + (u + Real.pi * I)) = -exp (v + u) := by
    rw [← add_assoc, exp_add, exp_pi_mul_I, mul_neg_one]
  funext i
  fin_cases i
  · simp [cfg, h]; ring
  · simp [cfg, h]; ring
  · show cfg _ 2 = cfg _ (Equiv.swap (0 : Fin 3) 1 2)
    rw [Equiv.swap_apply_of_ne_of_ne (by decide) (by decide)]; rfl

lemma add_pi_mem {m v u : ℂ} (h : (m, v, u) ∈ Near) : (m, v, u + Real.pi * I) ∈ Near := by
  simpa [Near] using h

/-- The configuration in the configuration space. -/
noncomputable def cfgC (p : Near) : confSet 3 := ⟨cfg p, cfg_mem p.2⟩

lemma continuous_cfgC : Continuous cfgC :=
  (continuous_cfg.comp continuous_subtype_val).subtype_mk _

/-- The parameters of the base configuration `(0, 1, 2)`. -/
noncomputable def base : Near :=
  ⟨(1 / 2, (Real.log (3 / 2) : ℝ), (Real.log (2 / 3) : ℝ)), by
    simp only [Near, mem_ofPred_eq, ofReal_re]
    exact Real.log_lt_log (by norm_num) (by norm_num)⟩

/-- The shift of the parameters by `πi`. -/
noncomputable def shift (p : Near) : Near :=
  ⟨(p.1.1, p.1.2.1, p.1.2.2 + Real.pi * I), add_pi_mem p.2⟩

lemma continuous_shift : Continuous shift := by
  refine Continuous.subtype_mk ?_ _
  fun_prop

/-- The standard half turn in the parameters. -/
noncomputable def turn (p : Near) : Path p (shift p) where
  toFun t := ⟨(p.1.1, p.1.2.1, p.1.2.2 + ((t : ℝ) : ℂ) * (Real.pi * I)), by
    have := p.2
    simpa [Near] using this⟩
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    fun_prop
  source' := by ext <;> simp
  target' := by ext <;> simp [shift]

/-- At the base configuration it is the half turn `genPath 0` of the braid representation. -/
lemma turn_base (t : unitInterval) :
    (cfgC (turn base t) : Fin 3 → ℂ) = genPath (0 : Fin 2) (t : ℝ) := by
  have h1 : exp ((Real.log (3 / 2) : ℝ) : ℂ) = 3 / 2 := by
    rw [← ofReal_exp, Real.exp_log (by norm_num)]; push_cast; ring
  have h2 : exp ((Real.log (3 / 2) : ℝ) + ((Real.log (2 / 3) : ℝ) +
      ((t : ℝ) : ℂ) * (Real.pi * I))) = eArc t := by
    rw [exp_add, exp_add, h1, ← ofReal_exp, Real.exp_log (by norm_num), eArc,
      show ((t : ℝ) : ℂ) * (Real.pi * I) = ((Real.pi * t : ℝ) : ℂ) * I by push_cast; ring,
      exp_mul_I, ofReal_cos, ofReal_sin]
    push_cast; ring
  funext i
  show cfg (1 / 2, ((Real.log (3 / 2) : ℝ) : ℂ), ((Real.log (2 / 3) : ℝ) : ℂ) +
      ((t : ℝ) : ℂ) * (Real.pi * I)) i = _
  fin_cases i
  · simp only [cfg, h1, h2, genPath]; simp
  · simp only [cfg, h1, h2, genPath]; simp
  · simp only [cfg, h1, h2, genPath]; simp [Fin.ext_iff]; norm_num

instance : ContractibleSpace Near := convex_near.contractibleSpace ⟨base, base.2⟩

/-- **A path whose parameters go from `p` to `p + πi` is a half turn of the first two points**, seen
from the base configuration along the path `α`. -/
theorem turn_homotopic {p : Near} (r : Path p (shift p)) (α : Path base p) :
    ((α.map continuous_cfgC).trans (r.map continuous_cfgC)).Homotopic
      (((turn base).map continuous_cfgC).trans
        ((α.map continuous_shift).map continuous_cfgC)) := by
  have h : (α.trans r).Homotopic ((turn base).trans (α.map continuous_shift)) :=
    SimplyConnectedSpace.paths_homotopic _ _
  have := h.map (⟨cfgC, continuous_cfgC⟩ : C(Near, confSet 3))
  simpa only [Path.map_trans] using this

end QOU.Mass.RootHalfTurn
