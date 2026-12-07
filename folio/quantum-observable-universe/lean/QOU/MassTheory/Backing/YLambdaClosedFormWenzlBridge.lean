import BraidKnotOctonion.OcneanuMarkovTraceEveryZ

/-!
# Backing for `prop:y-lambda-closed-form-wenzl-bridge`

Hecke generators `σ` with `σ² = (q − q⁻¹)σ + 1` (eigenvalues `q, −q⁻¹`), over a field `K` with `q`
generic (`q ≠ 0`, `q` and `q²` not roots of unity). Put `Q = q²` and, for a level `r ≥ 1`,
`z_r = Q^r / (q · [r]_Q)`, `[r]_Q = 1 + Q + ⋯ + Q^{r−1}`. Then:

1. **bridge equation**: `q · z_r = Q^r (1 − Q)/(1 − Q^r)`;
2. **uniqueness of the level**: if `z_s = z_r` with `s ≥ 1` then `s = r`;
3. **closed form**: every normalised Markov trace on the Hecke tower with parameter `z_r` expands
   as `tr(x) = Σ_λ y_λ χ_λ(x)` (`χ_λ` the seminormal character, `|λ| = n + 1`), with

     `y_λ = s_λ(1, Q, …, Q^{r−1}) / Σ_{|μ| = n+1} d_μ s_μ(1, Q, …, Q^{r−1})`,

   `s_λ(1, …, Q^{r−1}) = schurPrincipal r Q λ` (hook-content principal specialisation) and
   `d_μ = #SYT(μ)`.

The theorem covers integer levels `r`, which is where `s_λ(1, Q, …, Q^{r−1})` is defined; at
`z = q³/(q²+1)` the level is `r = 2`.
-/

namespace QOU.MassTheory.Backing.YLambdaClosedFormWenzlBridge

open QOU.SchurWeyl QOU.QBeta.WenzlWeight QOU.Mathlib

variable {K : Type*} [Field K]

/-- **`prop:y-lambda-closed-form-wenzl-bridge`.** -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/y-lambda-closed-form-wenzl-bridge.md
theorem y_lambda_closed_form_wenzl_bridge (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q)
    (hgen : ∀ k : ℤ, k ≠ 0 → ((q ^ 2 : K)) ^ k ≠ 1) {r : ℕ} (hr : r ≠ 0) :
    q * wenzlZ q r = (q ^ 2) ^ r * (1 - q ^ 2) / (1 - (q ^ 2) ^ r) ∧
    (∀ s : ℕ, s ≠ 0 → wenzlZ q s = wenzlZ q r → s = r) ∧
    (∀ (T : HeckeCoset.MarkovTraceFamily K q q⁻¹ (wenzlZ q r)) (n : ℕ) (x : Hecke K q q⁻¹ n),
      T.tr n x = ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
        (schurPrincipal r (q ^ 2) ν.1 /
            ∑ μ : {μ : YoungDiagram // μ.cells.card = n + 1},
              (Fintype.card (StandardYoungTableau μ.1) : K) * schurPrincipal r (q ^ 2) μ.1)
          * (SeminormalRep.seminormalRep q hq0 hq2 n ν.2 x).trace) := by
  have hL : levelBracket r (q ^ 2) ≠ 0 := levelBracket_ne_zero_of_gen hgen hr
  have hQ1 : (1 : K) - q ^ 2 ≠ 0 := sub_ne_zero.2 (Ne.symm (ne_one_of_gen hgen))
  refine ⟨?_, ?_, ?_⟩
  · rw [wenzlMarkovParam_eq r (q ^ 2) hL hQ1, wenzlZ, ← mul_div_assoc,
      mul_div_mul_left _ _ hq0]
  · intro s hs h
    exact level_unique_of_wenzlMarkovParam_eq hq0 hgen hs hr h
  · intro T n x
    -- every Markov trace at `z_r` is the `wenzlWeight r`-weighted seminormal trace
    have hT : ∀ y : Hecke K q q⁻¹ n, T.tr n y =
        ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
          wenzlWeight r (q ^ 2) ν.1 * (SeminormalRep.seminormalRep q hq0 hq2 n ν.2 y).trace := by
      intro y
      rw [HeckeCoset.markovTrace_unique T
          (SeminormalRep.ocneanuMarkovTraceEveryZ q hq0 hq2 hgen (wenzlZ q r)) n y,
        SeminormalRep.ocneanuMarkovTraceEveryZ_tr_wenzl q hq0 hq2 hgen hr n y,
        SeminormalRep.wtraceW_apply]
    -- normalisation `Σ d_ν w_ν = 1`, from `tr 1 = 1`
    have hnorm : ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
        wenzlWeight r (q ^ 2) ν.1 * (Fintype.card (StandardYoungTableau ν.1) : K) = 1 := by
      have h1 := hT 1
      rw [T.tr_one] at h1
      rw [h1]
      refine Finset.sum_congr rfl fun ν _ => ?_
      rw [map_one, Matrix.trace_one]
    -- hence `Σ d_μ s_μ = [r]_Q^{n+1}`
    have hZ : ∑ μ : {μ : YoungDiagram // μ.cells.card = n + 1},
        (Fintype.card (StandardYoungTableau μ.1) : K) * schurPrincipal r (q ^ 2) μ.1
          = levelBracket r (q ^ 2) ^ (n + 1) := by
      have hLn : levelBracket r (q ^ 2) ^ (n + 1) ≠ 0 := pow_ne_zero _ hL
      have : ∑ μ : {μ : YoungDiagram // μ.cells.card = n + 1},
          (Fintype.card (StandardYoungTableau μ.1) : K) * schurPrincipal r (q ^ 2) μ.1
            = levelBracket r (q ^ 2) ^ (n + 1) *
              ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
                wenzlWeight r (q ^ 2) ν.1 * (Fintype.card (StandardYoungTableau ν.1) : K) := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun μ _ => ?_
        rw [wenzlWeight, μ.2, div_mul_eq_mul_div, ← mul_div_assoc, mul_div_cancel_left₀ _ hLn,
          mul_comm]
      rw [this, hnorm, mul_one]
    rw [hT x, hZ]
    refine Finset.sum_congr rfl fun ν _ => ?_
    rw [wenzlWeight, ν.2]

end QOU.MassTheory.Backing.YLambdaClosedFormWenzlBridge
