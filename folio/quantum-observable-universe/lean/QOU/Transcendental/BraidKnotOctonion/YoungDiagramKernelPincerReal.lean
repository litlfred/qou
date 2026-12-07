import BraidKnotOctonion.YoungDiagramKernelPincer
import BraidKnotOctonion.PlancherelNormalisation
import BraidKnotOctonion.SecondMomentKernelVanishes
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.Deriv.Slope

/-!
# Transcendental `θ`-Tilted Pincer, Derivative Identification, and Fractional-Moment Bridge

Transcendental / analytic half of `QOU.BraidsAndKnots.YoungDiagramKernelPincer`:
* `θ`-tilted family `tilt`, `tiltNorm`, `tiltOmega`, `tiltedMean`, and `covLnF`;
* `KernelPincerLegs` and conditional capstone `kernelValue_nonpos_of_legs`;
* Real differentiation `hasDerivAt_tiltedMean_zero : HasDerivAt (tiltedMean k) (covLnF k) 0`;
* Logarithmic hook covariance `covLnHooks`, `covLnF_eq_neg_covLnHooks`, `sum_log_nuV`;
* Fractional-moment family `fracMoment`, `FractionalMomentPositivity`, and `covLnF_nonpos_of_FMP`.

-- Ref: [leitner2026] docs/audits/2026-07-18-deltalambda-covariance-kernel-frontier.md
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer

open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-! ## The tilted objects -/

/-- The tilted weight `f² · exp(θ·ln f)` — at `θ = 0` this is the Plancherel-squared weight `f²`;
at `θ = 1` (for `f > 0`) it is `f³`, the kernel's weight. -/
noncomputable def tilt (θ : ℝ) (f : ℕ) : ℝ := (f : ℝ) ^ 2 * Real.exp (θ * Real.log f)

/-- Tilted partition function `Z(θ) = Σ_{λ⊢k} f^{2+θ}`. -/
noncomputable def tiltNorm (k : ℕ) (θ : ℝ) : ℝ :=
  ((partsOf k).map (fun l => tilt θ (sytDim l))).sum

/-- Tilted `ω₃`-sum `W(θ) = Σ_{λ⊢k} f^{2+θ}·ω₃(λ)`. -/
noncomputable def tiltOmega (k : ℕ) (θ : ℝ) : ℝ :=
  ((partsOf k).map (fun l => tilt θ (sytDim l) * (omega3 k l : ℝ))).sum

/-- The tilted mean `g(θ) = E_{2+θ}[ω₃] = W(θ)/Z(θ)` — the pincer's interpolating function.
`g(0) = 0` exactly; the kernel sign is `g(1) ≤ 0`. -/
noncomputable def tiltedMean (k : ℕ) (θ : ℝ) : ℝ := tiltOmega k θ / tiltNorm k θ

/-- First mixed moment `E₂[ln f · ω₃]`. -/
noncomputable def lnDimOmegaMoment (k : ℕ) : ℝ :=
  ((partsOf k).map (fun l =>
    tilt 0 (sytDim l) * Real.log (sytDim l) * (omega3 k l : ℝ))).sum / tiltNorm k 0

/-- First log-dimension moment `E₂[ln f]`. -/
noncomputable def lnDimMoment (k : ℕ) : ℝ :=
  ((partsOf k).map (fun l => tilt 0 (sytDim l) * Real.log (sytDim l))).sum / tiltNorm k 0

/-- **The [A2] quantity**: the finite-sum covariance
`Cov₂(ln f, ω₃) = E₂[ln f·ω₃] − E₂[ln f]·E₂[ω₃]` — the first-order response of the tilted mean,
whose nonpositivity is the log-dimension/content-spread anti-correlation leg. -/
noncomputable def covLnF (k : ℕ) : ℝ :=
  lnDimOmegaMoment k - lnDimMoment k * tiltedMean k 0


/-! ## The conditional legs (§3b-cond, content-bearing, NO instance — the open targets) -/

/-- **The two pincer legs + the exact tilt-mean-zero identity** for level `k`. Content-bearing
`Prop` class with **no instance** — providing an instance for all `k` IS closing the covariance
kernel. Fields:

* `mean_zero` — `g(0) = E₂[ω₃] = 0`: exact (regular-character orthogonality); ℤ-form
  `decide`-verified `k ≤ 7` in `YoungDiagramKernel.secondMomentKernel_eq_zero_of_le_seven`.
* `leg_A2` — `Cov₂(ln f, ω₃) ≤ 0`: the anti-correlation leg (hook/Frullani route).
* `leg_A3` — `|g(1) − Cov₂(ln f, ω₃)| ≤ −Cov₂(ln f, ω₃)`: the remainder-domination leg (uniform
  mixed-cumulant route; its *interpretation* as a second-order Taylor bound rides the separate
  `g′(0) = covLnF` identification, not asserted in this file). -/
class KernelPincerLegs (k : ℕ) : Prop where
  mean_zero : tiltedMean k 0 = 0
  leg_A2 : covLnF k ≤ 0
  leg_A3 : |tiltedMean k 1 - covLnF k| ≤ -(covLnF k)

/-- **Conditional kernel sign at the tilted-mean level**: the legs force `g(1) ≤ 0`. -/
theorem tiltedMean_one_nonpos (k : ℕ) [h : KernelPincerLegs k] : tiltedMean k 1 ≤ 0 :=
  pincer_arith h.leg_A3


/-- The tilted weight is positive at positive dimension. -/
theorem tilt_pos {f : ℕ} (θ : ℝ) (hf : 0 < f) : 0 < tilt θ f := by
  unfold tilt
  have hfR : (0 : ℝ) < (f : ℝ) := by exact_mod_cast hf
  exact mul_pos (pow_pos hfR 2) (Real.exp_pos _)

/-- The tilted partition function is positive (given the dimension positivity, which is true —
`f^λ = #SYT ≥ 1` — and discharged list-level when the HLF divisibility bridge lands). -/
theorem tiltNorm_pos (k : ℕ) (θ : ℝ) (hk : 1 ≤ k)
    (hf : ∀ l ∈ partsOf k, 0 < sytDim l) : 0 < tiltNorm k θ := by
  unfold tiltNorm
  apply List.sum_pos
  · intro x hx
    obtain ⟨l, hl, rfl⟩ := List.mem_map.mp hx
    exact tilt_pos θ (hf l hl)
  · simp only [ne_eq, List.map_eq_nil_iff]
    exact List.ne_nil_of_mem (singleRow_mem_partsOf k hk)

/-- **At `θ = 1` the tilted `ω₃`-sum IS the kernel**: `W(1) = kernelValue k` (cast to `ℝ`), since
`f²·exp(ln f) = f³` at positive dimension. -/
theorem tiltOmega_one_eq_kernelValue (k : ℕ)
    (hf : ∀ l ∈ partsOf k, 0 < sytDim l) :
    tiltOmega k 1 = (kernelValue k : ℝ) := by
  have hcast : ((kernelValue k : ℤ) : ℝ)
      = ((partsOf k).map (fun l => ((sytDim l : ℝ)) ^ 3 * (omega3 k l : ℝ))).sum := by
    unfold kernelValue
    rw [Int.cast_list_sum, List.map_map]
    refine congrArg List.sum (List.map_congr_left fun l _ => ?_)
    simp only [Function.comp_apply, omega3]
    push_cast
    ring
  rw [hcast]
  unfold tiltOmega
  refine congrArg List.sum (List.map_congr_left fun l hl => ?_)
  have hfl : (0 : ℝ) < (sytDim l : ℝ) := by exact_mod_cast hf l hl
  unfold tilt
  rw [one_mul, Real.exp_log hfl]
  ring

/-! ### Discharging `mean_zero` on the certified range

`mean_zero` is the one member of `KernelPincerLegs` that is **not** conjectural — it is the exact
identity `k!·E_Planch[ω₃] = 0`. Its ℤ-form `secondMomentKernel k = 0` is `decide`-verified for
`k ≤ 20` (`YoungDiagramKernel.secondMomentKernel_eq_zero_of_le_twenty`). The three lemmas below
build the missing ℝ-side bridge, so that on the certified range the hypothesis is **discharged**
rather than assumed: a `[KernelPincerLegs k]` instance for `3 ≤ k ≤ 20` needs only the two
genuinely open legs `A2` and `A3`.

The general-`k` statement remains open *as Lean* (not as mathematics): the character-orthogonality
proof needs the Jucys–Murphy-eigenvalue ⇒ Plancherel-mean bridge — the identity coefficient of
`Σ_i X_i²` is `#{(i,j) : j < i} = C(k,2)` — which is Sₙ representation-theory infrastructure the
corpus does not yet carry. Recording it as a certified floor keeps a provable premise from sitting
silently beside two open ones (the `conditional-proved ≠ premise-established` discipline). -/

/-- At `θ = 0` the tilt is the plain squared dimension: `tilt 0 f = f²` (no positivity needed —
the exponent `0 · log f` vanishes even at `f = 0`). -/
theorem tilt_zero (f : ℕ) : tilt 0 f = (f : ℝ) ^ 2 := by
  unfold tilt
  rw [zero_mul, Real.exp_zero, mul_one]

/-- **At `θ = 0` the tilted `ω₃`-sum IS the dim²-weighted content-spread total**:
`W(0) = secondMomentKernel k` (cast to `ℝ`). The ℝ-side twin of
`tiltOmega_one_eq_kernelValue`. -/
theorem tiltOmega_zero_eq_secondMomentKernel (k : ℕ) :
    tiltOmega k 0 = (secondMomentKernel k : ℝ) := by
  have hcast : ((secondMomentKernel k : ℤ) : ℝ)
      = ((partsOf k).map (fun l => ((sytDim l : ℝ)) ^ 2 * (omega3 k l : ℝ))).sum := by
    unfold secondMomentKernel
    rw [Int.cast_list_sum, List.map_map]
    refine congrArg List.sum (List.map_congr_left fun l _ => ?_)
    simp only [Function.comp_apply]
    push_cast
    ring
  rw [hcast]
  unfold tiltOmega
  refine congrArg List.sum (List.map_congr_left fun l _ => ?_)
  rw [tilt_zero]

/-- **The mean-zero bridge**: the ℤ-form vanishing `Σ_λ (f^λ)²·ω₃(λ) = 0` gives the scaffold's
`mean_zero` hypothesis `E₂[ω₃] = 0` outright (the quotient's numerator vanishes, so no
non-degeneracy of the normalisation is needed). -/
theorem tiltedMean_zero_of_secondMomentKernel_eq_zero (k : ℕ) (h : secondMomentKernel k = 0) :
    tiltedMean k 0 = 0 := by
  unfold tiltedMean
  rw [tiltOmega_zero_eq_secondMomentKernel, h, Int.cast_zero, zero_div]

/-- **`mean_zero` is discharged for `3 ≤ k ≤ 20`** — not assumed. On this range the pincer's
premise set reduces to the two genuinely open legs. -/
theorem tiltedMean_zero_of_le_twenty (k : ℕ) (hk : 3 ≤ k) (hk' : k ≤ 20) :
    tiltedMean k 0 = 0 :=
  tiltedMean_zero_of_secondMomentKernel_eq_zero k
    (YoungDiagramKernel.secondMomentKernel_eq_zero_of_le_twenty k hk hk')

/-- **The conditional kernel bound (capstone, hypothesis-free)**: the two pincer legs close the
covariance-kernel conjecture at level `k` — `kernelValue k ≤ 0` is *derived* from
`KernelPincerLegs k` through the positivity of the tilted partition function (dimension
positivity now *proved*, `YoungDiagramKernelDimPos.sytDim_pos_of_mem_partsOf`) and the `θ = 1`
bridge. Providing the (currently absent) instance for all `k` is exactly the open problem. -/
theorem kernelValue_nonpos_of_legs (k : ℕ) [KernelPincerLegs k] (hk : 1 ≤ k) :
    kernelValue k ≤ 0 := by
  have hf := YoungDiagramKernelDimPos.sytDim_pos_of_mem_partsOf k
  have hZ := tiltNorm_pos k 1 hk hf
  have hg := tiltedMean_one_nonpos k
  have hW : tiltOmega k 1 ≤ 0 := by
    have h2 : tiltOmega k 1 = tiltedMean k 1 * tiltNorm k 1 := by
      unfold tiltedMean
      rw [div_mul_cancel₀ _ (ne_of_gt hZ)]
    rw [h2]
    have h3 := mul_le_mul_of_nonneg_right hg (le_of_lt hZ)
    simpa using h3
  rw [tiltOmega_one_eq_kernelValue k hf] at hW
  exact_mod_cast hW


/-- Bridge identifying `tilt 0` with the algebraic `tiltZero`. -/
theorem tilt_zero_eq_tiltZero (f : ℕ) : tilt 0 f = tiltZero f :=
  tilt_zero f

/-- Bridge identifying `tiltNorm k 0` with `tiltNormZero k`. -/
theorem tiltNorm_zero_eq_tiltNormZero (k : ℕ) : tiltNorm k 0 = tiltNormZero k := by
  unfold tiltNorm tiltNormZero
  refine congrArg List.sum (List.map_congr_left fun l _ => tilt_zero_eq_tiltZero _)

/-- Bridge identifying `tiltOmega k 0` with `tiltOmegaZero k`. -/
theorem tiltOmega_zero_eq_tiltOmegaZero (k : ℕ) : tiltOmega k 0 = tiltOmegaZero k := by
  unfold tiltOmega tiltOmegaZero
  refine congrArg List.sum (List.map_congr_left fun l _ => by rw [tilt_zero_eq_tiltZero])

/-- Bridge identifying `tiltedMean k 0` with `tiltedMeanZero k`. -/
theorem tiltedMean_zero_eq_tiltedMeanZero (k : ℕ) : tiltedMean k 0 = tiltedMeanZero k := by
  unfold tiltedMean tiltedMeanZero
  rw [tiltOmega_zero_eq_tiltOmegaZero, tiltNorm_zero_eq_tiltNormZero]

/-- Unconditional `tiltedMean k 0 = 0` at every `k`. -/
theorem tiltedMean_theta_zero (k : ℕ) : tiltedMean k 0 = 0 := by
  rw [tiltedMean_zero_eq_tiltedMeanZero]
  exact QOU.BraidsAndKnots.SecondMomentKernelVanishes.tiltedMean_zero k

/-- Unconditional `tiltNorm k 0 = k!` at every `k`. -/
theorem tiltNorm_theta_zero_eq_factorial (k : ℕ) : tiltNorm k 0 = (Nat.factorial k : ℝ) := by
  rw [tiltNorm_zero_eq_tiltNormZero]
  exact QOU.BraidsAndKnots.PlancherelNormalisation.tiltNorm_zero_eq_factorial k

/-! ## The derivative identification: `g′(0) = covLnF`

The remaining analytic content of the scaffold: the [A2] quantity `covLnF` **is** the derivative
of the tilted mean at `θ = 0`, so `leg_A2`/`leg_A3` genuinely are the first-order coefficient and
Taylor remainder of the pincer interpolation — closing the gap flagged in this file's header
("the identification `g′(0) = covLnF k` … is the next analytic tranche"). -/

/-- Derivative of a finite list sum, term by term. -/
theorem hasDerivAt_list_sum {ι : Type*} (L : List ι) (F : ι → ℝ → ℝ) (F' : ι → ℝ) (x : ℝ)
    (h : ∀ i ∈ L, HasDerivAt (F i) (F' i) x) :
    HasDerivAt (fun θ => (L.map (fun i => F i θ)).sum) ((L.map F').sum) x := by
  induction L with
  | nil => simpa using hasDerivAt_const x (0 : ℝ)
  | cons a t ih =>
      simp only [List.map_cons, List.sum_cons]
      exact (h a List.mem_cons_self).add
        (ih fun i hi => h i (List.mem_cons_of_mem a hi))

/-- The tilted weight is differentiable in `θ` with logarithmic derivative `ln f`:
`(d/dθ) f^{2+θ} = f^{2+θ}·ln f`. -/
theorem hasDerivAt_tilt (f : ℕ) (θ₀ : ℝ) :
    HasDerivAt (fun θ => tilt θ f) (tilt θ₀ f * Real.log f) θ₀ := by
  unfold tilt
  have h1 : HasDerivAt (fun θ : ℝ => θ * Real.log f) (Real.log f) θ₀ := by
    simpa using (hasDerivAt_id θ₀).mul_const (Real.log f)
  have h2 := h1.exp
  have h3 := h2.const_mul ((f : ℝ) ^ 2)
  convert h3 using 1
  ring

/-- The tilted partition function differentiates term by term:
`Z′(0) = Σ f²·ln f` (the `lnDimMoment` numerator). -/
theorem hasDerivAt_tiltNorm_zero (k : ℕ) :
    HasDerivAt (fun θ => tiltNorm k θ)
      (((partsOf k).map (fun l => tilt 0 (sytDim l) * Real.log (sytDim l))).sum) 0 := by
  unfold tiltNorm
  exact hasDerivAt_list_sum (partsOf k) _ _ 0 fun l _ => hasDerivAt_tilt (sytDim l) 0

/-- The tilted `ω₃`-sum differentiates term by term:
`W′(0) = Σ f²·ln f·ω₃` (the `lnDimOmegaMoment` numerator). -/
theorem hasDerivAt_tiltOmega_zero (k : ℕ) :
    HasDerivAt (fun θ => tiltOmega k θ)
      (((partsOf k).map (fun l =>
        tilt 0 (sytDim l) * Real.log (sytDim l) * (omega3 k l : ℝ))).sum) 0 := by
  unfold tiltOmega
  exact hasDerivAt_list_sum (partsOf k) _ _ 0 fun l _ =>
    (hasDerivAt_tilt (sytDim l) 0).mul_const ((omega3 k l : ℝ))

/-- **The derivative identification (the analytic leg of the scaffold, now closed)**:
`g′(0) = covLnF k` — the tilted mean has derivative exactly the finite-sum covariance
`Cov₂(ln f, ω₃)` at `θ = 0`. Quotient rule on the term-by-term derivatives, with the tilted
partition function nonvanishing by the (proved) dimension positivity. Hence `leg_A2` is
literally the sign of `g′(0)`, and `leg_A3` is literally the first-order Taylor-remainder
bound: the class fields are the pincer's genuine analytic legs. -/
theorem hasDerivAt_tiltedMean_zero (k : ℕ) (hk : 1 ≤ k) :
    HasDerivAt (tiltedMean k) (covLnF k) 0 := by
  have hf := YoungDiagramKernelDimPos.sytDim_pos_of_mem_partsOf k
  have hZ0 : tiltNorm k 0 ≠ 0 := (tiltNorm_pos k 0 hk hf).ne'
  have hquot := (hasDerivAt_tiltOmega_zero k).div (hasDerivAt_tiltNorm_zero k) hZ0
  have hEq : covLnF k
      = ((((partsOf k).map (fun l =>
            tilt 0 (sytDim l) * Real.log (sytDim l) * (omega3 k l : ℝ))).sum) * tiltNorm k 0
          - tiltOmega k 0 *
            (((partsOf k).map (fun l => tilt 0 (sytDim l) * Real.log (sytDim l))).sum))
        / tiltNorm k 0 ^ 2 := by
    unfold covLnF lnDimOmegaMoment lnDimMoment tiltedMean
    field_simp
  rw [show tiltedMean k = fun θ => tiltOmega k θ / tiltNorm k θ from rfl, hEq]
  exact hquot

/-- The `deriv`-form restatement: `deriv (g k) 0 = Cov₂(ln f, ω₃)`. -/
theorem deriv_tiltedMean_zero (k : ℕ) (hk : 1 ≤ k) :
    deriv (tiltedMean k) 0 = covLnF k :=
  (hasDerivAt_tiltedMean_zero k hk).deriv

/-! ## The hook form of leg [A2]

The FRT quotient turns the log-dimension into log-factorial-minus-log-hooks,
`ln f = ln k! − ln ∏h`, and covariance kills the constant, so

    `covLnF k = − Cov₂(ln ∏h, ω₃)`.

Hence **[A2] ⇔ the hook–spread positive correlation** `Cov₂(ln ∏h, ω₃) ≥ 0` — two "spread"
functionals of the diagram positively correlated under the Plancherel-squared weight. This is the
first *exact* step of the A2 hook/Frullani reduction
(`wlambda-covariance-epic-A2-hook-reduction.witness.json`). **Status of the further Frullani
step (corrected 2026-07-25):** the integral representation
`Cov₂(ln f, ω₃) = ∫₀^∞ (1/s)·Cov₂(Σ_□ e^{−s·h}, ω₃) ds` itself survives, but the once-conjectured
*pointwise* sign of its integrand is **FALSE for `n ≥ 29`** (first failure `max_s ≈ +0.056` at
`s ≈ 0.52`, growing with `n`) — A2 holds by cancellation in `s`, not pointwise; see
`docs/audits/2026-07-25-covariance-kernel-A2-pointwise-reduction-falsified.md`. The live lead is
the moment-skeleton / even-hook-power route (`a168710a0d`: even hook-power moment positivity
PROVED). -/


/-- **The FRT log identity** on enumerated partitions: `ln f = ln k! − ln ∏h` — the real form of
`numSYTenum · prodHooks = n!` through the (proved) hook-product bridge and dimension
positivity. -/
theorem log_sytDim_eq (l : List ℕ) (hs : l.Sorted (· ≥ ·)) (hpos : ∀ x ∈ l, 0 < x) :
    Real.log (sytDim l) = Real.log (l.sum).factorial - Real.log (hookProd l) := by
  have hph : 0 < hookProd l := by
    rw [YoungDiagramKernelDimPos.hookProd_eq_prodHooks l hs]
    exact QOU.Mathlib.SYTEnum.prodHooks_pos l hs hpos
  have hmul : sytDim l * hookProd l = (l.sum).factorial := by
    rw [YoungDiagramKernelDimPos.sytDim_eq_numSYTenum l hs hpos,
      YoungDiagramKernelDimPos.hookProd_eq_prodHooks l hs]
    exact QOU.Mathlib.SYTEnum.numSYTenum_mul_prodHooks l hs hpos
  have hcast : (sytDim l : ℝ) = ((l.sum).factorial : ℝ) / (hookProd l : ℝ) := by
    have hphR : (hookProd l : ℝ) ≠ 0 := by exact_mod_cast hph.ne'
    field_simp
    exact_mod_cast hmul
  rw [hcast, Real.log_div (by
      exact_mod_cast (Nat.factorial_pos (l.sum)).ne') (by exact_mod_cast hph.ne')]

/-- First log-hook moment `E₂[ln ∏h]`. -/
noncomputable def lnHookMoment (k : ℕ) : ℝ :=
  ((partsOf k).map (fun l => tilt 0 (sytDim l) * Real.log (hookProd l))).sum / tiltNorm k 0

/-- First mixed log-hook moment `E₂[ln ∏h · ω₃]`. -/
noncomputable def lnHookOmegaMoment (k : ℕ) : ℝ :=
  ((partsOf k).map (fun l =>
    tilt 0 (sytDim l) * Real.log (hookProd l) * (omega3 k l : ℝ))).sum / tiltNorm k 0

/-- **The hook–spread covariance** `Cov₂(ln ∏h, ω₃)` — the [A2] quantity in hook form. -/
noncomputable def covLnHooks (k : ℕ) : ℝ :=
  lnHookOmegaMoment k - lnHookMoment k * tiltedMean k 0

/-- **The exact hook reduction of leg [A2]**: `Cov₂(ln f, ω₃) = −Cov₂(ln ∏h, ω₃)`. The
log-factorial is constant on `partsOf k` (every enumerated partition sums to `k`), and covariance
kills constants. -/
theorem covLnF_eq_neg_covLnHooks (k : ℕ) : covLnF k = -covLnHooks k := by
  have hlog : ∀ l ∈ partsOf k,
      tilt 0 (sytDim l) * Real.log (sytDim l)
        = tilt 0 (sytDim l) * Real.log (k.factorial)
          - tilt 0 (sytDim l) * Real.log (hookProd l) := by
    intro l hl
    obtain ⟨hsum, hpos, hsort⟩ := partsOf_facts k l hl
    rw [log_sytDim_eq l hsort hpos, hsum]
    ring
  have hlogω : ∀ l ∈ partsOf k,
      tilt 0 (sytDim l) * Real.log (sytDim l) * (omega3 k l : ℝ)
        = Real.log (k.factorial) * (tilt 0 (sytDim l) * (omega3 k l : ℝ))
          - tilt 0 (sytDim l) * Real.log (hookProd l) * (omega3 k l : ℝ) := by
    intro l hl
    obtain ⟨hsum, hpos, hsort⟩ := partsOf_facts k l hl
    rw [log_sytDim_eq l hsort hpos, hsum]
    ring
  have hnum1 : ((partsOf k).map (fun l => tilt 0 (sytDim l) * Real.log (sytDim l))).sum
      = Real.log (k.factorial) * tiltNorm k 0
        - ((partsOf k).map (fun l => tilt 0 (sytDim l) * Real.log (hookProd l))).sum := by
    rw [List.map_congr_left hlog, list_sum_map_sub]
    congr 1
    unfold tiltNorm
    rw [show (fun l => tilt 0 (sytDim l) * Real.log (k.factorial))
          = (fun l => Real.log (k.factorial) * tilt 0 (sytDim l)) from
        funext fun l => mul_comm _ _, list_sum_map_mul_left]
  have hnum2 : ((partsOf k).map (fun l =>
        tilt 0 (sytDim l) * Real.log (sytDim l) * (omega3 k l : ℝ))).sum
      = Real.log (k.factorial) * tiltOmega k 0
        - ((partsOf k).map (fun l =>
            tilt 0 (sytDim l) * Real.log (hookProd l) * (omega3 k l : ℝ))).sum := by
    rw [List.map_congr_left hlogω, list_sum_map_sub]
    congr 1
    unfold tiltOmega
    rw [list_sum_map_mul_left]
  unfold covLnF lnDimOmegaMoment lnDimMoment covLnHooks lnHookOmegaMoment lnHookMoment
    tiltedMean
  rw [hnum1, hnum2]
  rcases eq_or_ne (tiltNorm k 0) 0 with hZ | hZ
  · simp [hZ]
  · field_simp
    ring

/-- **Leg [A2] in hook form**: `Cov₂(ln f, ω₃) ≤ 0 ↔ 0 ≤ Cov₂(ln ∏h, ω₃)` — the anti-correlation
of dimension with spread is exactly the *positive* correlation of total log-hook with spread. The
open [A2] target, restated on the hook statistic. (The pointwise-in-`s` Frullani attack on it is
refuted for `n ≥ 29`; the surviving routes are integral-level cancellation and the
moment-skeleton / even-hook-power lead.) -/
theorem covLnF_nonpos_iff (k : ℕ) : covLnF k ≤ 0 ↔ 0 ≤ covLnHooks k := by
  rw [covLnF_eq_neg_covLnHooks]
  constructor <;> intro h <;> linarith


/-- The tilted weight is nonnegative (with no positivity hypothesis). -/
theorem tilt_nonneg (θ : ℝ) (f : ℕ) : 0 ≤ tilt θ f :=
  mul_nonneg (sq_nonneg _) (Real.exp_pos _).le


/-- `ln ∏h` as a cell-set sum of hook logs (`hookProd_eq_prod_cells` + `Real.log_prod`). -/
theorem log_hookProd_eq_sum_cells (l : List ℕ) (hs : l.Sorted (· ≥ ·)) :
    Real.log (hookProd l) = ∑ p ∈ cells l, Real.log (hookLen l p) := by
  rw [hookProd_eq_prod_cells l]
  show Real.log ((∏ p ∈ cells l, hookLen l p : ℕ) : ℝ) = _
  rw [Nat.cast_prod]
  exact Real.log_prod _ _ fun p hp => by
    exact_mod_cast (hookLen_pos l hs p hp).ne'


/-- Spectral instance `φ = ln`: `Σ_v ln(v)·N_v = ln ∏h` per diagram. -/
theorem spectral_log (k : ℕ) (l : List ℕ) (hl : l ∈ partsOf k) :
    ∑ v ∈ Finset.range (2 * k + 1), Real.log v * (hookCount l v : ℝ)
      = Real.log (hookProd l) := by
  have hsort := (partsOf_facts k l hl).2.2
  rw [hookSpectrum_sum k l hl (fun v => Real.log v),
    log_hookProd_eq_sum_cells l hsort]


/-- **The ν-system's log moment is the [A2] hook covariance**:
`Σ_v ln(v)·ν_v = Cov₂(ln ∏h, ω₃)`. -/
theorem sum_log_nuV (k : ℕ) :
    ∑ v ∈ Finset.range (2 * k + 1), Real.log v * nuV k v = covLnHooks k := by
  rw [sum_weighted_nuV k (fun v => Real.log v),
    covStat_congr k (fun l hl => spectral_log k l hl)]
  unfold covStat covLnHooks lnHookOmegaMoment lnHookMoment
  simp only [tilt_zero_eq_tiltZero, tiltNorm_zero_eq_tiltNormZero, tiltedMean_zero_eq_tiltedMeanZero]

/-- **Leg [A2] in pure ν-form (capstone)**: `Cov₂(ln f, ω₃) ≤ 0 ↔ Σ_v ln(v)·ν_v ≥ 0`. The open
kernel leg is exactly: *the mean-zero (`sum_nuV_eq_zero`), positive-second-moment
(`sum_sq_nuV_nonneg`) signed measure `ν` has nonnegative log moment.* -/
theorem covLnF_nonpos_iff_nu_log (k : ℕ) :
    covLnF k ≤ 0 ↔ 0 ≤ ∑ v ∈ Finset.range (2 * k + 1), Real.log v * nuV k v := by
  rw [sum_log_nuV]
  exact covLnF_nonpos_iff k

/-! ## The fractional-moment family and the FMP ⇒ [A2] bridge

The fractional-moment family `M_α = Σ_v v^α·ν_v` interpolates the proved even anchors
(`α = 2, 4, 6`: even hook-power moment positivity) and has [A2] as its `α → 0⁺` boundary: since
`M(0) = Σν_v = 0` (proved, `sum_nuV_eq_zero`) and `M′(0) = Σ ln(v)·ν_v` (proved below), positivity
of `M` on any right neighborhood of `0` forces the log moment — i.e. leg [A2] — to be
nonnegative. **FMP** (`M_α ≥ 0` for all `α > 0`) is the new instance-less target *above*
`KernelPincerLegs.leg_A2`; exact-`Fraction` verified `n ≤ 30`, `α ∈ [0.02, 6]`, with the minimum
always at the [A2] boundary
(`wlambda-covariance-epic-A2-fractional-moment-family.witness.json`). -/

/-- **The fractional-moment family** `M_α = Σ_v v^α·ν_v`, in `exp(α·ln v)` form (the `v = 0` term
is the constant `exp(α·ln 0) = exp(0) = 1` under Lean's `Real.log 0 = 0`, and is annihilated by
`nuV_zero`, so the convention is harmless). -/
noncomputable def fracMoment (k : ℕ) (α : ℝ) : ℝ :=
  ∑ v ∈ Finset.range (2 * k + 1), Real.exp (α * Real.log v) * nuV k v

/-- `M(0) = Σ_v ν_v = 0` — the zeroth-moment constraint. -/
theorem fracMoment_zero (k : ℕ) : fracMoment k 0 = 0 := by
  unfold fracMoment
  simp only [zero_mul, Real.exp_zero, one_mul]
  exact sum_nuV_eq_zero k

/-- **`M′(0) = Σ ln(v)·ν_v`** — the fractional-moment family's derivative at the boundary is
exactly the [A2] log moment (term-by-term `exp` differentiation). -/
theorem hasDerivAt_fracMoment_zero (k : ℕ) :
    HasDerivAt (fracMoment k)
      (∑ v ∈ Finset.range (2 * k + 1), Real.log v * nuV k v) 0 := by
  have h : ∀ v ∈ Finset.range (2 * k + 1),
      HasDerivAt (fun α : ℝ => Real.exp (α * Real.log v) * nuV k v)
        (Real.log v * nuV k v) 0 := by
    intro v _
    have h1 : HasDerivAt (fun α : ℝ => α * Real.log v) (Real.log v) 0 := by
      simpa using (hasDerivAt_id (0 : ℝ)).mul_const (Real.log v)
    have h2 := (h1.exp).mul_const (nuV k v)
    convert h2 using 1
    simp [Real.exp_zero]
  have h2 := HasDerivAt.sum h
  have hfun : (∑ i ∈ Finset.range (2 * k + 1), fun α : ℝ =>
      Real.exp (α * Real.log i) * nuV k i) = fracMoment k := by
    funext α
    rw [Finset.sum_apply]
    rfl
  rwa [hfun] at h2

/-- **The FMP ⇒ [A2] bridge**: if the fractional-moment family is nonnegative on any right
neighborhood `(0, ε)` of the boundary, the log moment is nonnegative — `0 = M(0) ≤ M(α)` near `0`
forces the one-sided derivative, which IS the [A2] quantity, to be `≥ 0`. -/
theorem nu_log_nonneg_of_fracMoment_nonneg (k : ℕ) {ε : ℝ} (hε : 0 < ε)
    (hFMP : ∀ α ∈ Set.Ioo (0 : ℝ) ε, 0 ≤ fracMoment k α) :
    0 ≤ ∑ v ∈ Finset.range (2 * k + 1), Real.log v * nuV k v := by
  have hD := (hasDerivAt_fracMoment_zero k).hasDerivWithinAt (s := Set.Ioi (0 : ℝ))
  rw [hasDerivWithinAt_iff_tendsto_slope,
    show Set.Ioi (0 : ℝ) \ {0} = Set.Ioi 0 from
      Set.diff_singleton_eq_self (by simp)] at hD
  refine ge_of_tendsto hD (Filter.eventually_of_mem (Ioo_mem_nhdsGT hε) ?_)
  intro α hα
  have hslope : slope (fracMoment k) 0 α = fracMoment k α / α := by
    rw [slope_def_field, fracMoment_zero, sub_zero, sub_zero]
  rw [hslope]
  exact div_nonneg (hFMP α hα) (le_of_lt hα.1)

/-- **Fractional-moment positivity (FMP)** — the new instance-less target *above* leg [A2]: the
family `M_α` is nonnegative on some right neighborhood of the boundary. Exact-`Fraction` verified
`n ≤ 30` on `α ∈ [0.02, 6]` (with the minimum always at the [A2] boundary `α → 0⁺` and survival
past the `n ≥ 29` pointwise falsification — the failing bounded weights lie outside the power
family). Providing this instance for all `k` closes leg [A2] via the bridge below. NO instance is
provided — that is the open problem, one level sharper than [A2] itself. -/
class FractionalMomentPositivity (k : ℕ) : Prop where
  pos : ∃ ε > 0, ∀ α ∈ Set.Ioo (0 : ℝ) ε, 0 ≤ fracMoment k α

/-- **FMP ⇒ leg [A2] (machine-checked)**: fractional-moment positivity near the boundary forces
`Cov₂(ln f, ω₃) ≤ 0`. -/
theorem covLnF_nonpos_of_FMP (k : ℕ) [h : FractionalMomentPositivity k] :
    covLnF k ≤ 0 := by
  obtain ⟨ε, hε, hpos⟩ := h.pos
  exact (covLnF_nonpos_iff_nu_log k).mpr (nu_log_nonneg_of_fracMoment_nonneg k hε hpos)

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
