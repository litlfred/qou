import HeckeTemperleyLieb.QIntegerCanonical
import QOU.Transcendental.FluidDynamics.q_ns_wellposedness
import QOU.Transcendental.FluidDynamics.q_ns_wellposedness.CanonicalQNsWellposedness

/-!
# QOU.FluidDynamics.q_ns_enstrophy_order_parameter

Content block: [`conj:regularity-breakdown`](../../../quantum-observable-universe/fluid-dynamics/regularity-breakdown.md),
**Part A** (the `q`-family): the enstrophy order parameter

  `Ω(q) = sup_{t ≥ 0} ∑_k [k]_q² |v̂_k(t)|²`

is asserted to diverge as `q → 1⁺`, "for suitable data".  Bean `qou-innq`.

## Status after the 2026-11-27 weakening (read first)

On 2026-11-27 the owner ruled (card "Weaken decay clause, keep Part A")
that the per-mode decay field of `QNsWellposednessContext` was too strong:
it was the linear Stokes law. The field is now `modal_balance`, with a
nonlinear transfer term `T_k`. So the negative below holds for
**transfer-free** flows only (`T_k ≤ 0`; Stokes, Beltrami eigenfields), and
Part A is open again for the nonlinear flow.

But the weakened class cannot carry Part A non-vacuously by itself.
`junkContext` (end of this file) satisfies every field, has the
`q`-independent datum `δ_{k,1}`, and has unbounded enstrophy along its
solution as `q → 1⁺` (`partA_trivial_over_weakened_class`). The class
does not tie the amplitudes `|v̂_k|` to the energy, nor `T_k` to a triad
nonlinearity. A non-vacuous Part A needs a modal model of the actual
nonlinearity. Gap bean filed.

## What this file proves (sorry-free)

**Part A is incompatible with the corpus's own formalisation of
`thm:q-ns-wellposedness` (`QNsWellposednessContext`) whenever the initial
modal amplitudes do not depend on `q`; and with `q`-dependent data it carries
no content.**  Four steps.

1. **Algebraic, over any ordered field.**  The balanced quantum integer
   `[n]_q = (qⁿ − q⁻ⁿ)/(q − q⁻¹)` is the Chebyshev sequence `U_{n-1}` evaluated
   at `s = q + q⁻¹` (`qIntBal_eq_chebU`), and that sequence is nonnegative,
   nondecreasing in `n` and nondecreasing in `s` for `s ≥ 2`
   (`chebU_nonneg_mono`, `chebU_mono_param`).  Since `q ↦ q + q⁻¹` is
   nondecreasing on `q ≥ 1`, `[n]_q` is nondecreasing in `q` on `q > 1`
   (`qIntBal_mono`).  No analysis: induction and ring identities.
2. **The supremum over time is attained at `t = 0`, for transfer-free
   flows.**  The context's modal balance with `T_k ≤ 0` gives
   `|v̂_k(t)| ≤ |v̂_k(0)| e^{−ν_q [k]_q² t} ≤ |v̂_k(0)|`
   (`q_ns_spectral_decay_of_no_transfer`), so the enstrophy at every
   `t ≥ 0` is at most the initial enstrophy, and `Ω(q)` *equals* the initial
   enstrophy (`q_ns_enstrophy_isGreatest`).
3. **Monotone in `q`, hence bounded as `q → 1⁺`.**  For `q`-independent
   amplitudes `a_k`, `Ω(q) = ∑ [k]_q² a_k²` is nondecreasing in `q`, so
   `Ω(q) ≤ Ω(q₀)` on `(1, q₀]` and `Ω` does not tend to `+∞` as `q → 1⁺`
   (`omega_not_tendsto_atTop`, and for families of contexts
   `partA_fails_for_q_independent_data`).
4. **`q`-dependent data makes Part A empty.**  Every nonnegative function of
   `q` is `Ω(q)` for some `q`-dependent datum (`omega_realises_any`), so
   "`Ω(q) ~ (q − 1)^{−α}` for suitable data" holds for every `α` and constrains
   nothing.

**The hypotheses are not vacuous.**  `stokesContext` instantiates every field
of `QNsWellposednessContext`, for every `q > 1` and every amplitude sequence,
with the linear Stokes flow `v̂_k(t) = a_k e^{−ν_q [k]_q² t}`.  It shows two things.
The family hypotheses of step 3 hold with nonzero data
(`partA_fails_stokes`). The context also does not tell Stokes flow from
Navier–Stokes flow. That is the
diagnosis: the former field `modal_inequality` forbade the nonlinear transfer between
modes that Part A's heuristic ("loss of UV regularisation", "cascade becomes
continuous") relies on.

## Scope of the negative

(b), relative to transfer-free solutions of `QNsWellposednessContext`
(formerly: relative to the whole class, via the field `modal_inequality`,
removed 2026-11-27): the invariant is `T_k ≤ 0` together with the monotonicity of `[k]_q` (step 1).  It is
**not** a statement about any equation whose modes exchange energy; a context
whose modal law keeps the triad transfer term is not covered, and there Part A
remains open.  No empirical value enters any proof.

## References
- [leitner2026] quantum-observable-universe/fluid-dynamics/regularity-breakdown.md
  (`conj:regularity-breakdown`, Part A)
- [leitner2026] quantum-observable-universe/fluid-dynamics/q-ns-wellposedness.md
  (`thm:q-ns-wellposedness`, property 3)

Archimedean step: T3 `junkAmp_hasDerivAt`. The remaining 13 statement(s) of this file are one per module in the `q_ns_enstrophy_order_parameter/` chain; import `QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter.PartATrivialOverWeakenedClass` for all of them.
-/

namespace QOU.FluidDynamics.EnstrophyOrderParameter

open Filter Topology Set
open QOU.QInteger

/-! ### Step 1: the balanced quantum integer is monotone in `q` -/

/-- The Chebyshev sequence `U_{n-1}(s/2)`: `u₀ = 0`, `u₁ = 1`,
    `u_{n+2} = s·u_{n+1} − u_n`.  Defined over any commutative ring. -/
def chebU {K : Type*} [CommRing K] (s : K) : ℕ → K
  | 0 => 0
  | 1 => 1
  | (n + 2) => s * chebU s (n + 1) - chebU s n

section Ordered

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- For `s ≥ 2` the Chebyshev sequence is nonnegative and nondecreasing. -/
theorem chebU_nonneg_mono {s : K} (hs : 2 ≤ s) :
    ∀ n, 0 ≤ chebU s n ∧ chebU s n ≤ chebU s (n + 1) := by
  intro n
  induction n with
  | zero => simp [chebU]
  | succ n ih =>
    obtain ⟨h0, h1⟩ := ih
    refine ⟨le_trans h0 h1, ?_⟩
    show chebU s (n + 1) ≤ s * chebU s (n + 1) - chebU s n
    have hu : 0 ≤ chebU s (n + 1) := le_trans h0 h1
    nlinarith [mul_nonneg (sub_nonneg.mpr hs) hu]

/-- For `2 ≤ s ≤ t`, the difference `U(t) − U(s)` is nonnegative and
    nondecreasing in `n`; in particular `U_n(s) ≤ U_n(t)`. -/
theorem chebU_mono_param {s t : K} (hs : 2 ≤ s) (hst : s ≤ t) :
    ∀ n, 0 ≤ chebU t n - chebU s n ∧
      chebU t n - chebU s n ≤ chebU t (n + 1) - chebU s (n + 1) := by
  intro n
  induction n with
  | zero => simp [chebU]
  | succ n ih =>
    obtain ⟨h0, h1⟩ := ih
    refine ⟨le_trans h0 h1, ?_⟩
    show chebU t (n + 1) - chebU s (n + 1) ≤
      (t * chebU t (n + 1) - chebU t n) - (s * chebU s (n + 1) - chebU s n)
    have hu : 0 ≤ chebU s (n + 1) := (chebU_nonneg_mono hs (n + 1)).1
    have hw : 0 ≤ chebU t (n + 1) - chebU s (n + 1) := le_trans h0 h1
    have ht2 : 0 ≤ t - 2 := by linarith
    nlinarith [mul_nonneg ht2 hw, mul_nonneg (sub_nonneg.mpr hst) hu]

/-- The three-term recurrence of the balanced quantum integer. -/
theorem qIntBal_rec (q : K) (hq0 : q ≠ 0) (n : ℕ) :
    qIntBal q (n + 2) = (q + q⁻¹) * qIntBal q (n + 1) - qIntBal q n := by
  have hqq : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  have hnum : q ^ (n + 2) - q⁻¹ ^ (n + 2)
      = (q + q⁻¹) * (q ^ (n + 1) - q⁻¹ ^ (n + 1)) - (q ^ n - q⁻¹ ^ n) := by
    linear_combination (q⁻¹ ^ n - q ^ n) * hqq
  simp only [qIntBal_def]
  rw [hnum]
  ring

/-- **`[n]_q = U_{n-1}` at `s = q + q⁻¹`.** -/
theorem qIntBal_eq_chebU (q : K) (hq0 : q ≠ 0) (hq : q - q⁻¹ ≠ 0) :
    ∀ n, qIntBal q n = chebU (q + q⁻¹) n
  | 0 => by simp [chebU]
  | 1 => by simp [chebU, div_self hq]
  | (n + 2) => by
    rw [qIntBal_rec q hq0 n, qIntBal_eq_chebU q hq0 hq (n + 1),
      qIntBal_eq_chebU q hq0 hq n]
    rfl

/-- `q + q⁻¹ ≥ 2` for `q > 0`. -/
theorem two_le_add_inv {q : K} (hq : 0 < q) : 2 ≤ q + q⁻¹ := by
  have hi : 0 < q⁻¹ := inv_pos.mpr hq
  have hqq : q * q⁻¹ = 1 := mul_inv_cancel₀ hq.ne'
  nlinarith [mul_nonneg (sq_nonneg (q - 1)) hi.le]

/-- `q ↦ q + q⁻¹` is nondecreasing on `q ≥ 1`. -/
theorem add_inv_mono {q p : K} (hq : 1 ≤ q) (hqp : q ≤ p) :
    q + q⁻¹ ≤ p + p⁻¹ := by
  have hq0 : 0 < q := lt_of_lt_of_le zero_lt_one hq
  have hp0 : 0 < p := lt_of_lt_of_le hq0 hqp
  have key : q⁻¹ - p⁻¹ ≤ p - q := by
    rw [inv_sub_inv hq0.ne' hp0.ne']
    apply div_le_self (sub_nonneg.mpr hqp)
    nlinarith
  linarith

theorem sub_inv_ne_zero {q : K} (hq : 1 < q) : q - q⁻¹ ≠ 0 := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  intro h
  linarith

/-- `[n]_q ≥ 0` for `q > 1`. -/
theorem qIntBal_nonneg {q : K} (hq : 1 < q) (n : ℕ) : 0 ≤ qIntBal q n := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  rw [qIntBal_eq_chebU q hq0.ne' (sub_inv_ne_zero hq)]
  exact (chebU_nonneg_mono (two_le_add_inv hq0) n).1

/-- **`[n]_q` is nondecreasing in `q` on `q > 1`.**  Algebraic: no limits,
    no derivatives. -/
theorem qIntBal_mono {q p : K} (hq : 1 < q) (hqp : q ≤ p) (n : ℕ) :
    qIntBal q n ≤ qIntBal p n := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hp : 1 < p := lt_of_lt_of_le hq hqp
  have hp0 : 0 < p := lt_trans zero_lt_one hp
  rw [qIntBal_eq_chebU q hq0.ne' (sub_inv_ne_zero hq),
    qIntBal_eq_chebU p hp0.ne' (sub_inv_ne_zero hp)]
  have := (chebU_mono_param (two_le_add_inv hq0) (add_inv_mono hq.le hqp) n).1
  linarith

end Ordered

/-! ### Step 3 (abstract form): `Ω(q) = ∑ [k]_q² a_k²` is monotone in `q` -/

/-- The enstrophy of `q`-independent modal amplitudes `a`, at parameter `q`. -/
noncomputable def omega (a : ℕ → ℝ) (q : ℝ) : ℝ :=
  ∑' k, qIntBal q k ^ 2 * a k ^ 2

theorem omega_term_mono {a : ℕ → ℝ} {q p : ℝ} (hq : 1 < q) (hqp : q ≤ p) (k : ℕ) :
    qIntBal q k ^ 2 * a k ^ 2 ≤ qIntBal p k ^ 2 * a k ^ 2 :=
  mul_le_mul_of_nonneg_right
    (pow_le_pow_left₀ (qIntBal_nonneg hq k) (qIntBal_mono hq hqp k) 2) (sq_nonneg _)

/-! ### Step 4: with `q`-dependent data, Part A says nothing -/

/-! ### Step 2: inside `QNsWellposednessContext`, `Ω(q)` is the initial enstrophy -/

/-- The enstrophy `∑_k [k]_q² |v̂_k|²` of a velocity, in a context. -/
noncomputable def qnsEnstrophy [ctx : QNsWellposednessContext] (v : ctx.Velocity) : ℝ :=
  ∑' k, ctx.q_int k ^ 2 * ctx.v_hat k v ^ 2

/-! ### Non-vacuity: the linear Stokes flow satisfies every field -/

/-- **The linear Stokes flow as a `QNsWellposednessContext`.**  At parameter
    `q > 1`, with any amplitudes `a`: the velocity carrier is the elapsed time,
    the unique solution is `t ↦ t`, and `|v̂_k| = a_k e^{−ν_q [k]_q² t}`.  Every
    field holds, including the modal inequality (with equality).  This both
    shows the hypotheses of `partA_fails_for_q_independent_data` are satisfiable
    with nonzero data, and shows that the context cannot tell a flow without
    nonlinear mode transfer from one with it. -/
noncomputable def stokesContext (q : ℝ) (hq : 1 < q) (a : ℕ → ℝ) :
    QNsWellposednessContext where
  q := q
  q_gt_one := hq
  ν_q := (1 - q⁻¹) / 2
  ν_q_eq := rfl
  ν_q_pos := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  Velocity := ℝ
  Pressure := Unit
  v₀ := 0
  norm_sq := fun _ => 0
  dissipation := fun _ _ => 0
  v_hat := fun k τ => a k * Real.exp (-((1 - q⁻¹) / 2 * qIntBal q k ^ 2) * τ)
  q_int := fun k => qIntBal q k
  Smooth := fun _ => True
  IsSolution := fun sol => sol = fun t => (t, ())
  energyRate := fun _ _ => 0
  dissipationRate := fun _ _ => 0
  modalRate := fun k traj t =>
    -((1 - q⁻¹) / 2 * qIntBal q k ^ 2) *
      (a k * Real.exp (-((1 - q⁻¹) / 2 * qIntBal q k ^ 2) * traj t))
  transfer := fun _ _ _ => 0
  existence_uniqueness := ⟨fun t => (t, ()), rfl, fun _ h => h⟩
  smooth_of_isSolution := fun _ _ => trivial
  initial_datum := fun _ h => by subst h; rfl
  dissipation_zero := fun _ _ => rfl
  energy_continuousOn := fun _ _ _ => by simpa using continuousOn_const
  energy_hasDeriv := fun _ _ _ t _ => by
    simpa using (hasDerivWithinAt_const t (Ici t) (0 : ℝ))
  energy_balance := fun _ _ _ _ => by norm_num
  modal_continuousOn := fun sol h k T => by
    subst h
    exact (continuous_const.mul (Real.continuous_exp.comp
      (continuous_const.mul continuous_id))).continuousOn
  modal_hasDeriv := fun sol h k T t _ => by
    subst h
    set c := (1 - q⁻¹) / 2 * qIntBal q k ^ 2
    have hd : HasDerivAt (fun s : ℝ => a k * Real.exp (-c * s))
        (a k * (Real.exp (-c * t) * (-c * 1))) t :=
      (((hasDerivAt_id t).const_mul (-c)).exp).const_mul (a k)
    have : a k * (Real.exp (-c * t) * (-c * 1)) = -c * (a k * Real.exp (-c * t)) := by ring
    rw [this] at hd
    exact hd.hasDerivWithinAt
  modal_balance := fun sol h k t _ => by
    subst h
    simp

/-- The family `q ↦ stokesContext q`, extended arbitrarily to `q ≤ 1`. -/
noncomputable def stokesFamily (a : ℕ → ℝ) (q : ℝ) : QNsWellposednessContext :=
  if hq : 1 < q then stokesContext q hq a else stokesContext 2 one_lt_two a

/-! ### The physical-layer reading is a unit artifact

`def:qns-unit-layers`: enstrophies convert between the layers by `(q − 1)²`,
`Ω_sub = Ω_phys / (q − 1)²`.  If the data are held fixed in the **physical**
layer, with physical enstrophy `Ω_phys > 0`, the substrate-layer value
diverges like `(q − 1)^{−2}` by the conversion alone, whatever the dynamics.
So that reading of Part A is satisfied with `α = 2` by unit conversion and
carries no dynamical content; and the **substrate**-layer reading (data fixed
there) is the one refuted above inside `QNsWellposednessContext`. -/

/-! ### The weakened class cannot carry Part A by itself

After the 2026-11-27 weakening the modal law reads
`d/dt|v̂_k| ≤ −ν_q[k]_q²|v̂_k| + T_k` with `T_k` free data. The class ties
neither `|v̂_k|` to the energy nor `T_k` to a triad nonlinearity, so it admits
contexts whose amplitudes grow for no dynamical reason. `junkContext` is one:
mode 1 grows from `1` towards `1 + c_q`, `c_q = 1/(q−1)`. It satisfies every
field, its initial datum `δ_{k,1}` does not depend on `q`, and its enstrophy
along the solution exceeds any bound as `q → 1⁺`. So "Part A holds for some
family of contexts" is **trivially true** over the weakened class, and a
non-vacuous Part A needs a modal model of the actual nonlinearity. -/

/-- Mode-1 amplitude profile of `junkContext`: `1 + c(1 − e^{−τ})`. -/
noncomputable def junkAmp (c τ : ℝ) : ℝ := 1 + c * (1 - Real.exp (-τ))

theorem junkAmp_hasDerivAt (c t : ℝ) :
    HasDerivAt (junkAmp c) (c * Real.exp (-t)) t := by
  have h1 : HasDerivAt (fun s : ℝ => Real.exp (-s)) (Real.exp (-t) * (-1)) t :=
    (hasDerivAt_neg t).exp
  have h2 := ((h1.const_sub 1).const_mul c).const_add 1
  unfold junkAmp
  convert h2 using 1
  ring

/-- **A context of the weakened class with spurious growth.**  Velocity
    carrier = elapsed time, unique solution `t ↦ t`, amplitudes
    `|v̂_1(τ)| = 1 + c_q(1 − e^{−τ})` and `|v̂_k| = 0` otherwise.  The
    transfer term is whatever the modal balance requires. -/
noncomputable def junkContext (q : ℝ) (hq : 1 < q) : QNsWellposednessContext where
  q := q
  q_gt_one := hq
  ν_q := (1 - q⁻¹) / 2
  ν_q_eq := rfl
  ν_q_pos := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  Velocity := ℝ
  Pressure := Unit
  v₀ := 0
  norm_sq := fun _ => 0
  dissipation := fun _ _ => 0
  v_hat := fun k τ => if k = 1 then junkAmp (1 / (q - 1)) τ else 0
  q_int := fun k => qIntBal q k
  Smooth := fun _ => True
  IsSolution := fun sol => sol = fun t => (t, ())
  energyRate := fun _ _ => 0
  dissipationRate := fun _ _ => 0
  modalRate := fun k traj t =>
    if k = 1 then 1 / (q - 1) * Real.exp (-(traj t)) else 0
  transfer := fun k traj t =>
    (if k = 1 then 1 / (q - 1) * Real.exp (-(traj t)) else 0)
      + (1 - q⁻¹) / 2 * qIntBal q k ^ 2
        * (if k = 1 then junkAmp (1 / (q - 1)) (traj t) else 0)
  existence_uniqueness := ⟨fun t => (t, ()), rfl, fun _ h => h⟩
  smooth_of_isSolution := fun _ _ => trivial
  initial_datum := fun _ h => by subst h; rfl
  dissipation_zero := fun _ _ => rfl
  energy_continuousOn := fun _ _ _ => by simpa using continuousOn_const
  energy_hasDeriv := fun _ _ _ t _ => by
    simpa using (hasDerivWithinAt_const t (Ici t) (0 : ℝ))
  energy_balance := fun _ _ _ _ => by norm_num
  modal_continuousOn := fun sol h k T => by
    subst h
    by_cases hk : k = 1
    · simp only [hk, if_true]
      exact (continuous_iff_continuousAt.mpr fun t =>
        (junkAmp_hasDerivAt _ t).continuousAt).continuousOn
    · simp only [hk, if_false]
      exact continuousOn_const
  modal_hasDeriv := fun sol h k T t _ => by
    subst h
    by_cases hk : k = 1
    · simp only [hk, if_true]
      exact (junkAmp_hasDerivAt _ t).hasDerivWithinAt
    · simp only [hk, if_false]
      exact hasDerivWithinAt_const t (Ici t) (0 : ℝ)
  modal_balance := fun sol h k t _ => by
    subst h
    apply le_of_eq
    ring

end QOU.FluidDynamics.EnstrophyOrderParameter
