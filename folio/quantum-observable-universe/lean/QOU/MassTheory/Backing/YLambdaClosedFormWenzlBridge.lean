import BraidKnotOctonion.WenzlRingTransfer

/-!
# Backing for `prop:y-lambda-closed-form-wenzl-bridge`

Hecke generators `σ` with `σ² = (q − qi)σ + 1` (eigenvalues `q, −qi`), over a nontrivial commutative
ring `K` with `q` a unit of inverse `qi` and every `1 − q^m` (`m ≠ 0`) a unit
(`GenericParameter.GenericUnits q`, the seminormal denominators); divisions are `Ring.inverse`.
Over a field these hypotheses are `q ≠ 0` and `q` not a root of unity, and `qi = q⁻¹`. Put `Q = q²`
and, for a level `r ≥ 1`, `z_r = Q^r / (q · [r]_Q)` (`wenzlZR`), `[r]_Q = 1 + Q + ⋯ + Q^{r−1}`.
Then:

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

variable {K : Type*} [CommRing K] [Nontrivial K]

open WenzlRingTransfer GenericParameter

/-- `q · z_t · (1 − Q^t) = Q^t (1 − Q)` for every level `t ≥ 1`. -/
theorem q_mul_wenzlZR_mul (q : K) (hq : IsUnit q) (hq2 : GenericUnits q) {t : ℕ} (ht : t ≠ 0) :
    q * wenzlZR q t * (1 - (q ^ 2) ^ t) = (q ^ 2) ^ t * (1 - q ^ 2) := by
  have hB := isUnit_levelBracket hq2 ht
  have hb : levelBracket t (q ^ 2) * Ring.inverse (levelBracket t (q ^ 2)) = 1 :=
    Ring.mul_inverse_cancel _ hB
  have hqq : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  unfold wenzlZR
  rw [one_sub_pow_eq_mul_levelBracket, Ring.mul_inverse_rev]
  linear_combination (norm := ring1)
    ((q ^ 2) ^ t * (1 - q ^ 2)) * hb
      + ((q ^ 2) ^ t * Ring.inverse (levelBracket t (q ^ 2)) * (1 - q ^ 2)
          * levelBracket t (q ^ 2)) * hqq

/-- **`prop:y-lambda-closed-form-wenzl-bridge`.** -/
-- Ref: [leitner2026] quantum-observable-universe/mass-habiro-plancherel/y-lambda-closed-form-wenzl-bridge.md
theorem y_lambda_closed_form_wenzl_bridge (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericUnits q) {r : ℕ} (hr : r ≠ 0) :
    q * wenzlZR q r = (q ^ 2) ^ r * (1 - q ^ 2) * Ring.inverse (1 - (q ^ 2) ^ r) ∧
    (∀ s : ℕ, s ≠ 0 → wenzlZR q s = wenzlZR q r → s = r) ∧
    (∀ (T : HeckeCoset.MarkovTraceFamily K q qi (wenzlZR q r)) (n : ℕ) (x : Hecke K q qi n),
      T.tr n x = ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
        (schurPrincipal r (q ^ 2) ν.1 *
            Ring.inverse (∑ μ : {μ : YoungDiagram // μ.cells.card = n + 1},
              (Fintype.card (StandardYoungTableau μ.1) : K) * schurPrincipal r (q ^ 2) μ.1))
          * (SeminormalRep.seminormalRepOf q qi hqi hq2 n ν.2 x).trace) := by
  have hq : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hqi
  have hQ : IsUnit (q ^ 2) := hq.pow 2
  have hQ1 : IsUnit (1 - q ^ 2) := by simpa using isUnit_one_sub_sq_pow hq2 (m := 1) one_pos
  refine ⟨?_, ?_, ?_⟩
  · have h := q_mul_wenzlZR_mul q hq hq2 hr
    have hu : (1 - (q ^ 2) ^ r) * Ring.inverse (1 - (q ^ 2) ^ r) = 1 :=
      Ring.mul_inverse_cancel _ (isUnit_one_sub_sq_pow hq2 (by omega))
    linear_combination (norm := ring1) Ring.inverse (1 - (q ^ 2) ^ r) * h
      - (q * wenzlZR q r) * hu
  · intro s hs h
    have e1 := q_mul_wenzlZR_mul q hq hq2 hs
    have e2 := q_mul_wenzlZR_mul q hq hq2 hr
    rw [h] at e1
    -- `Q^s (1 − Q)(1 − Q^r) = Q^r (1 − Q)(1 − Q^s)`, so `Q^s = Q^r`
    have e3 : (1 - q ^ 2) * ((q ^ 2) ^ s - (q ^ 2) ^ r) = 0 := by
      linear_combination (norm := ring1) (1 - (q ^ 2) ^ s) * e2 - (1 - (q ^ 2) ^ r) * e1
    have e4 : (q ^ 2) ^ s = (q ^ 2) ^ r := sub_eq_zero.mp (hQ1.mul_right_eq_zero.mp e3)
    by_contra hsr
    rcases lt_or_gt_of_ne hsr with hlt | hgt
    · obtain ⟨d, rfl⟩ : ∃ d, r = s + d + 1 := ⟨r - s - 1, by omega⟩
      have e5 : (q ^ 2) ^ s * (1 - (q ^ 2) ^ (d + 1)) = 0 := by
        rw [mul_sub, mul_one, ← pow_add, ← add_assoc, ← e4, sub_self]
      exact not_isUnit_zero ((hQ.pow s).mul_right_eq_zero.mp e5 ▸
        isUnit_one_sub_sq_pow hq2 (by omega : 0 < d + 1))
    · obtain ⟨d, rfl⟩ : ∃ d, s = r + d + 1 := ⟨s - r - 1, by omega⟩
      have e5 : (q ^ 2) ^ r * (1 - (q ^ 2) ^ (d + 1)) = 0 := by
        rw [mul_sub, mul_one, ← pow_add, ← add_assoc, e4, sub_self]
      exact not_isUnit_zero ((hQ.pow r).mul_right_eq_zero.mp e5 ▸
        isUnit_one_sub_sq_pow hq2 (by omega : 0 < d + 1))
  · intro T n x
    have hB := isUnit_levelBracket hq2 hr
    -- the normalisation `Σ d_μ s_μ = [r]_Q^{n+1}`
    have hnorm := sum_dim_wenzlWeightR_eq_one q hq hq2 hr (n + 1)
    have hZ : ∑ μ : {μ : YoungDiagram // μ.cells.card = n + 1},
        (Fintype.card (StandardYoungTableau μ.1) : K) * schurPrincipal r (q ^ 2) μ.1
          = levelBracket r (q ^ 2) ^ (n + 1) := by
      have hb : levelBracket r (q ^ 2) ^ (n + 1) * Ring.inverse (levelBracket r (q ^ 2) ^ (n + 1))
          = 1 := Ring.mul_inverse_cancel _ (hB.pow _)
      have e : ∑ μ : {μ : YoungDiagram // μ.cells.card = n + 1},
          (Fintype.card (StandardYoungTableau μ.1) : K) * schurPrincipal r (q ^ 2) μ.1
            = levelBracket r (q ^ 2) ^ (n + 1) *
              ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
                (numStandardYoungTableaux ν.1 : K) * wenzlWeightR r (q ^ 2) ν.1 := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun μ _ => ?_
        rw [wenzlWeightR, μ.2, numStandardYoungTableaux_eq_natCard, Nat.card_eq_fintype_card]
        linear_combination (norm := ring1)
          (-((Fintype.card (StandardYoungTableau μ.1) : K) * schurPrincipal r (q ^ 2) μ.1)) * hb
      rw [e, hnorm, mul_one]
    rw [SeminormalRep.eq_wenzlWtraceOf_of_markov q qi hqi hq2 hr T n x,
      SeminormalRep.wtraceWOf_apply, hZ]
    refine Finset.sum_congr rfl fun ν _ => ?_
    rw [wenzlWeightR, ν.2]

end QOU.MassTheory.Backing.YLambdaClosedFormWenzlBridge
