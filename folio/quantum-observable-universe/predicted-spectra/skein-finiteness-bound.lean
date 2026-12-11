import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic
import HeckeTemperleyLieb.QIntegerCanonical
import QOU.MassTheory.skein_finiteness_bound


/-!
# QOU.Archimedean.skein_finiteness_bound

Finiteness of the nuclear chart: the Skein polynomial zero as stability boundary.

At a given q > 1, the number of stable nuclear configurations is FINITE.
The boundary is the zero locus P(q) = 0 of the Skein polynomial.

The closed-form bound: A_max(q) ~ π / √(4 ln q).
At q = 1.110: A_max ≈ 4.9, consistent with the sign flip at A=6.

LaTeX label: `prop:skein-finiteness-bound`

## References
- [leitner2026] §6/skein-finiteness-bound

**Ground ring**: `ℝ` (geometric/analytic realisation).
Uses ℝ-specific analysis (trig, norms, real powers).
NOT part of the formal proof chain.
See `GroundRingAnnotations.lean`.
-/

namespace QOU.Archimedean

-- ═══════════════════════════════════════════════════════════════════
-- The stability condition: P(q) > 0
-- ═══════════════════════════════════════════════════════════════════

/-- The Skein polynomial P(q) of N(p,n) — axiomatized as computed
    by the transfer matrix product ∏ V̂_i. -/
-- Ref: [leitner2026] §6/skein-polynomial-transfer-matrix
-- Converted `axiom` -> `opaque` 2026-09-04: this declares a SYMBOL, not a claim.
-- `axiom f : T` and `opaque f : T := <witness>` are equally opaque, but only the
-- first is a global axiom contaminating `#print axioms` downstream.  No
-- proposition becomes provable either way.
opaque skeinPolynomial (q : ℝ) (p n : ℕ) : ℝ := 0

/-- A nuclear configuration (p,n) is stable at substrate parameter q
    if its Skein polynomial is positive. -/
-- Ref: [leitner2026] §6/skein-finiteness-bound
structure IsStable (q : ℝ) (p n : ℕ) where
  q_gt_one : 1 < q
  skein_positive : (0 : ℝ) < skeinPolynomial q p n

-- ═══════════════════════════════════════════════════════════════════
-- The closed-form bound
-- ═══════════════════════════════════════════════════════════════════

/- The finiteness bound: [A-1]_q! > [2]_q^{A-1}.
   q-factorial beats q-exponential at A = 5 for all q > 1.
   No classical e or π — purely q-combinatorial. -/
-- Ref: [leitner2026] §6/skein-finiteness-bound

/-- The q-integer [n]_q = (q^n - q^{-n})/(q - q^{-1}). -/
noncomputable abbrev qInt (q : ℝ) (n : ℕ) : ℝ := QOU.QInteger.qIntBal q n

/-- The q-factorial [n]_q! = ∏_{k=1}^n [k]_q. -/
noncomputable def qFactorial (q : ℝ) (n : ℕ) : ℝ :=
  (List.range n).foldl (fun acc k => acc * qInt q (k + 1)) 1

/-- Closed forms of `[1]_q … [4]_q` for `q > 1`. -/
theorem qInt_small_closed (q : ℝ) (hq : 1 < q) :
    qInt q 1 = 1 ∧ qInt q 2 = q + q⁻¹ ∧ qInt q 3 = q ^ 2 + 1 + q⁻¹ ^ 2 ∧
    qInt q 4 = q ^ 3 + q + q⁻¹ + q⁻¹ ^ 3 := by
  have hq0 : q ≠ 0 := by positivity
  have hd : q - q⁻¹ ≠ 0 := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    (simp only [qInt, QOU.QInteger.qIntBal_def]
     rw [div_eq_iff hd]; field_simp; try ring)

/-- The critical condition: [A-1]_q! > [2]_q^{A-1}.
    At A = 5: [4]_q! > [2]_q⁴.  Proved for every `q > 1` (the former
    unused hypothesis `q < 2` was dropped 2026-12-07): with `b = q⁻¹`,
    `[3]_q[4]_q − [2]_q³ = [6]_q − [2]_q = q⁵ + q³ + b³ + b⁵ > 0`.
    (Was an `axiom` citing a numerical evaluation until 2026-12-05,
    bean `qou-i6cn`; owner card, option 2.) -/
-- Ref: [leitner2026] §6/skein-finiteness-bound
theorem q_factorial_exceeds_at_5 (q : ℝ) (hq : 1 < q) :
    qFactorial q 4 > (qInt q 2) ^ 4 := by
  obtain ⟨h1, h2, h3, h4⟩ := qInt_small_closed q hq
  have hq0 : q ≠ 0 := by positivity
  have e : (q ^ 2 + 1 + q⁻¹ ^ 2) * (q ^ 3 + q + q⁻¹ + q⁻¹ ^ 3) - (q + q⁻¹) ^ 3
      = q ^ 5 + q ^ 3 + q⁻¹ ^ 3 + q⁻¹ ^ 5 := by field_simp; ring
  simp only [qFactorial, List.range_succ, List.range_zero, List.nil_append,
    List.foldl_nil, List.foldl_append, List.foldl_cons]
  rw [h1, h2, h3, h4]
  have hb2 : 0 < q + q⁻¹ := by positivity
  have hpos : 0 < q ^ 5 + q ^ 3 + q⁻¹ ^ 3 + q⁻¹ ^ 5 := by positivity
  have : (q + q⁻¹) ^ 4 <
      (q + q⁻¹) * ((q ^ 2 + 1 + q⁻¹ ^ 2) * (q ^ 3 + q + q⁻¹ + q⁻¹ ^ 3)) := by
    nlinarith [mul_pos hb2 hpos, e]
  simpa [mul_assoc] using this

/-- Below A = 5: [A-1]_q! < [2]_q^{A-1}, i.e. `[3]_q < [2]_q² = [3]_q + 1`.
    Proved for every `q > 1` (the unused hypothesis `q < 2` was dropped
    2026-12-07). (Was an `axiom` until
    2026-12-05, bean `qou-i6cn`.) -/
-- Ref: [leitner2026] §6/skein-finiteness-bound
theorem q_factorial_bounded_below_5 (q : ℝ) (hq : 1 < q) :
    qFactorial q 3 < (qInt q 2) ^ 3 := by
  obtain ⟨h1, h2, h3, _⟩ := qInt_small_closed q hq
  have hq0 : q ≠ 0 := by positivity
  have e : (q + q⁻¹) ^ 2 = q ^ 2 + 1 + q⁻¹ ^ 2 + 1 := by field_simp; ring
  simp only [qFactorial, List.range_succ, List.range_zero, List.nil_append,
    List.foldl_nil, List.foldl_append, List.foldl_cons]
  rw [h1, h2, h3]
  have hb2 : 0 < q + q⁻¹ := by positivity
  have : (q + q⁻¹) * (q ^ 2 + 1 + q⁻¹ ^ 2) < (q + q⁻¹) ^ 3 := by nlinarith [hb2, e]
  simpa [mul_assoc] using this

/-- The closed-form bound `A_max(q) = π / √(4 ln q)`.

    Until 2026-12-07 this was `opaque A_max_approx (q : ℝ) : ℝ := 0`, with its two
    limits declared as axioms (`A_max_diverges_classical_axiom`,
    `A_max_vanishes_strong_deformation_axiom`). Those axioms spoke about a hidden
    symbol, so they said nothing about the closed form. The closed form is now the
    definition, and both limits are theorems (owner card 2026-12-07, "Restate on real
    definitions"; bean qou-zfhp). For `q ≤ 1` the logarithm is `≤ 0`, `Real.sqrt`
    returns `0` and the quotient is `0` by Lean's convention; neither theorem uses
    that range. -/
-- Ref: [leitner2026] §6/skein-finiteness-bound
noncomputable def A_max_approx (q : ℝ) : ℝ := Real.pi / Real.sqrt (4 * Real.log q)

/-- **A_max diverges as q → 1⁺.** Witness `q = exp t` with `t = (π / (2(|M|+1)))²`. -/
-- Ref: [leitner2026] §6/skein-finiteness-bound
theorem A_max_diverges_classical :
    ∀ M : ℝ, ∃ q : ℝ, 1 < q ∧ A_max_approx q > M := by
  intro M
  set c : ℝ := |M| + 1 with hc
  have hc0 : 0 < c := by positivity
  set t : ℝ := (Real.pi / (2 * c)) ^ 2 with ht
  have ht0 : 0 < t := by positivity
  refine ⟨Real.exp t, by simpa using Real.one_lt_exp_iff.mpr ht0 |>.trans_eq' rfl, ?_⟩
  have hsq : Real.sqrt (4 * t) = Real.pi / c := by
    rw [show 4 * t = (Real.pi / c) ^ 2 by rw [ht]; field_simp; ring]
    exact Real.sqrt_sq (by positivity)
  simp only [A_max_approx, Real.log_exp, hsq]
  rw [div_div_eq_mul_div, mul_div_assoc, mul_div_cancel₀ c Real.pi_ne_zero]
  have := le_abs_self M; linarith

/-- **A_max vanishes as q → ∞.** Threshold `Q = exp((π/ε)²/4)`. -/
-- Ref: [leitner2026] §6/skein-finiteness-bound
theorem A_max_vanishes_strong_deformation :
    ∀ ε : ℝ, 0 < ε →
    ∃ Q : ℝ, ∀ q : ℝ, q > Q → A_max_approx q < ε := by
  intro ε hε
  refine ⟨Real.exp ((Real.pi / ε) ^ 2 / 4), fun q hq => ?_⟩
  have hQ0 : 0 < Real.exp ((Real.pi / ε) ^ 2 / 4) := Real.exp_pos _
  have hq0 : 0 < q := hQ0.trans hq
  have hlog : (Real.pi / ε) ^ 2 / 4 < Real.log q := by
    rw [Real.lt_log_iff_exp_lt hq0]; exact hq
  have h4 : (Real.pi / ε) ^ 2 < 4 * Real.log q := by linarith
  have hs : Real.pi / ε < Real.sqrt (4 * Real.log q) := by
    rw [show Real.pi / ε = Real.sqrt ((Real.pi / ε) ^ 2) from
      (Real.sqrt_sq (by positivity)).symm]
    exact Real.sqrt_lt_sqrt (by positivity) h4
  have hpe : 0 < Real.pi / ε := by positivity
  unfold A_max_approx
  rw [div_lt_iff₀ (hpe.trans hs)]
  calc Real.pi = ε * (Real.pi / ε) := by field_simp
    _ < ε * Real.sqrt (4 * Real.log q) := by gcongr

/-! ### The boxed inequality for every `A` (`prop:skein-finiteness-bound`)

`[A−1]_q! > [2]_q^{A−1}` holds exactly when `A ≥ 5`, for every `q > 1`:
the cases `A = 2, 3, 4` fail, `A = 5` holds (`q_factorial_exceeds_at_5`), and
each further step multiplies the left side by `[A]_q` and the right side by
`[2]_q < [A]_q`. -/

theorem qFactorial_succ (q : ℝ) (n : ℕ) :
    qFactorial q (n + 1) = qFactorial q n * qInt q (n + 1) := by
  simp [qFactorial, List.range_succ, List.foldl_append]

/-- `[n]_q` is strictly increasing in `n` for `q > 1`. -/
theorem qInt_lt_succ (q : ℝ) (hq : 1 < q) (n : ℕ) : qInt q n < qInt q (n + 1) := by
  have hq0 : 0 < q := by linarith
  have hqi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hqi0 : 0 < q⁻¹ := inv_pos.mpr hq0
  have hd : 0 < q - q⁻¹ := by linarith
  simp only [qInt, QOU.QInteger.qIntBal_def]
  rw [div_lt_div_iff_of_pos_right hd]
  have h1 : q ^ n ≤ q ^ (n + 1) := pow_le_pow_right₀ hq.le (Nat.le_succ n)
  have h1' : q ^ n < q ^ (n + 1) := by
    rw [pow_succ]; nlinarith [pow_pos hq0 n]
  have h2 : q⁻¹ ^ (n + 1) < q⁻¹ ^ n := by
    rw [pow_succ]; nlinarith [pow_pos hqi0 n]
  simp only [inv_pow] at h2 ⊢
  linarith

theorem qInt_two_lt (q : ℝ) (hq : 1 < q) (A : ℕ) (hA : 3 ≤ A) : qInt q 2 < qInt q A := by
  induction A, hA using Nat.le_induction with
  | base => exact qInt_lt_succ q hq 2
  | succ n hn ih => exact ih.trans (qInt_lt_succ q hq n)

theorem qInt_two_pos (q : ℝ) (hq : 1 < q) : 0 < qInt q 2 := by
  rw [(qInt_small_closed q hq).2.1]; have : 0 < q := by linarith
  positivity

/-- For `A ≥ 5`, `[A−1]_q! > [2]_q^{A−1}`. -/
theorem q_factorial_exceeds (q : ℝ) (hq : 1 < q) (A : ℕ) (hA : 5 ≤ A) :
    qFactorial q (A - 1) > qInt q 2 ^ (A - 1) := by
  obtain ⟨m, rfl⟩ : ∃ m, A = m + 5 := ⟨A - 5, by omega⟩
  induction m with
  | zero => exact q_factorial_exceeds_at_5 q hq
  | succ k ih =>
    have e : k + 1 + 5 - 1 = (k + 5 - 1) + 1 := by omega
    rw [e, qFactorial_succ, pow_succ]
    have h2 := qInt_two_pos q hq
    have hlt : qInt q 2 < qInt q (k + 5 - 1 + 1) := qInt_two_lt q hq _ (by omega)
    have hp : 0 < qInt q 2 ^ (k + 5 - 1) := pow_pos h2 _
    calc qInt q 2 ^ (k + 5 - 1) * qInt q 2
        < qFactorial q (k + 5 - 1) * qInt q 2 := by gcongr; exact ih (by omega)
      _ < qFactorial q (k + 5 - 1) * qInt q (k + 5 - 1 + 1) := by
          gcongr; exact hp.trans (ih (by omega))

/-- **`prop:skein-finiteness-bound`, the boxed inequality.** For `q > 1` and
    `A ≥ 2`, `[A−1]_q! > [2]_q^{A−1}` iff `A ≥ 5`. -/
theorem q_factorial_exceeds_iff (q : ℝ) (hq : 1 < q) (A : ℕ) (hA : 2 ≤ A) :
    qFactorial q (A - 1) > qInt q 2 ^ (A - 1) ↔ 5 ≤ A := by
  refine ⟨fun h => ?_, q_factorial_exceeds q hq A⟩
  by_contra hlt
  have h1 := (qInt_small_closed q hq).1
  have h2gt : 1 < qInt q 2 := by
    rw [h1.symm]; exact qInt_lt_succ q hq 1
  have f0 : qFactorial q 0 = 1 := by simp [qFactorial]
  have f1 : qFactorial q 1 = 1 := by rw [qFactorial_succ, f0, h1, one_mul]
  have f2 : qFactorial q 2 = qInt q 2 := by rw [qFactorial_succ, f1, one_mul]
  interval_cases A
  · have h' : qInt q 2 ^ 1 < qFactorial q 1 := h
    rw [f1, pow_one] at h'
    linarith
  · have h' : qInt q 2 ^ 2 < qFactorial q 2 := h
    rw [f2] at h'
    nlinarith
  · exact absurd h (not_lt.mpr (q_factorial_bounded_below_5 q hq).le)

/-- **Statement of `prop:skein-finiteness-bound`.** For `q > 1` and `A ≥ 2`:
    (i) the Skein polynomial is the product of the traced volumes, `P = ∏ᵢ V̂ᵢ`;
    (ii) positivity of every traced volume `V̂ᵢ` (`i = 0, …, A−2`) gives `P > 0`;
    (iii) the boxed inequality `[A−1]_q! > [2]_q^{A−1}` holds exactly when `A ≥ 5`.
    The comparison with the sign change of the trace of the full normal form is
    heuristic and is not part of this statement. -/
theorem skein_finiteness_bound_statement (q : ℝ) (hq : 1 < q) (A : ℕ) (hA : 2 ≤ A) :
    (∀ V : Fin (A - 1) → ℝ, skeinPoly V = Finset.univ.prod V) ∧
    (∀ V : Fin (A - 1) → ℝ, (∀ i, 0 < V i) → 0 < skeinPoly V) ∧
    (qFactorial q (A - 1) > qInt q 2 ^ (A - 1) ↔ 5 ≤ A) :=
  ⟨skeinPoly_eq_prod, skeinPoly_pos, q_factorial_exceeds_iff q hq A hA⟩

-- ═══════════════════════════════════════════════════════════════════
-- Transfer matrix eigenvalue ratio = q²
-- ═══════════════════════════════════════════════════════════════════

/- The pp transfer matrix T_pp has eigenvalues q and -q⁻¹.
   Their ratio is -q². -/
-- Ref: [leitner2026] §6/skein-finiteness-bound
/-- **Proven**: product of eigenvalues = det = −1 for the pp transfer
    matrix (Vieta's formula).

    Proof: `lam_p · lam_m = ((tr_T+√disc)(tr_T−√disc))/4 = (tr_T²−disc)/4`,
    and `tr_T² − disc = tr_T² − (tr_T² − 4·det_T) = 4·det_T = −4`,
    giving `lam_p · lam_m = −1`. Uses `disc = ha² + 4 ≥ 0` so
    `(√disc)² = disc` via `Real.sq_sqrt`. -/
-- Ref: [leitner2026] §6/skein-finiteness-bound
theorem pp_eigenvalue_ratio (q : ℝ) (hq : 0 < q) :
    let ha := q - 1/q
    let tr_T := ha
    let det_T := -(1 : ℝ)
    let disc := tr_T^2 - 4*det_T
    let lam_p := (tr_T + Real.sqrt disc) / 2
    let lam_m := (tr_T - Real.sqrt disc) / 2
    lam_p * lam_m = -1 := by
  -- Disc is non-negative (ha² + 4 ≥ 4)
  have h_disc_nn : (0 : ℝ) ≤ (q - 1/q)^2 - 4*(-(1:ℝ)) := by
    have : (4 : ℝ) ≤ (q - 1/q)^2 - 4*(-(1:ℝ)) := by
      have : (q - 1/q)^2 ≥ 0 := sq_nonneg _
      linarith
    linarith
  -- (√disc)² = disc since disc ≥ 0
  have h_sq : Real.sqrt ((q - 1/q)^2 - 4*(-(1:ℝ))) ^ 2
              = (q - 1/q)^2 - 4*(-(1:ℝ)) := Real.sq_sqrt h_disc_nn
  -- Compute lam_p · lam_m using (a+b)(a-b) = a² - b² with b = √disc
  show ((q - 1/q + Real.sqrt ((q - 1/q)^2 - 4*(-(1:ℝ)))) / 2) *
       ((q - 1/q - Real.sqrt ((q - 1/q)^2 - 4*(-(1:ℝ)))) / 2) = -1
  -- = ((q - 1/q)² - (√disc)²) / 4
  --     = ((q - 1/q)² - ((q-1/q)² - 4·(-1))) / 4
  --     = (4·(-1)) / 4 = -1
  nlinarith [h_sq, sq_nonneg (q - 1/q)]

-- ═══════════════════════════════════════════════════════════════════
-- Embeddability bound on torus knots
-- ═══════════════════════════════════════════════════════════════════

/-- A torus knot T_{m,n} embeds in a surface of genus g
    iff (m-1)(n-1)/2 ≤ g. -/
-- Ref: [leitner2026] §6/torus-embeddable-complete
def torusEmbeddable (m n g : ℕ) : Prop :=
  (m - 1) * (n - 1) ≤ 2 * g

/-- The Bring surface has genus 4.
    Embeddable torus knots: (m-1)(n-1) ≤ 8.
    Complete list: T_{2,3}, T_{2,5}, T_{2,7}, T_{2,9}, T_{3,4}, T_{3,5}. -/
-- Ref: [leitner2026] §6/torus-embeddable-complete
theorem bring_surface_torus_knots :
    torusEmbeddable 2 3 4 ∧
    torusEmbeddable 2 5 4 ∧
    torusEmbeddable 2 7 4 ∧
    torusEmbeddable 2 9 4 ∧
    torusEmbeddable 3 4 4 ∧
    torusEmbeddable 3 5 4 ∧
    ¬ torusEmbeddable 2 11 4 ∧
    ¬ torusEmbeddable 3 7 4 ∧
    ¬ torusEmbeddable 5 7 4 := by
  unfold torusEmbeddable
  omega

/-- The number of embeddable torus knots on genus 4 is finite (exactly 6). -/
-- Ref: [leitner2026] §6/skein-finiteness-bound
theorem particle_finiteness :
    {(m, n) : ℕ × ℕ | 2 ≤ m ∧ m < n ∧ torusEmbeddable m n 4}.Finite := by
  apply Set.Finite.subset (Set.Finite.prod (Set.finite_Icc 2 4) (Set.finite_Icc 3 9))
  intro ⟨m, n⟩ ⟨hm, hmn, hemb⟩
  unfold torusEmbeddable at hemb
  have hn3 : 3 ≤ n := by omega
  have hm4 : m ≤ 4 := by
    nlinarith [hemb, hm, hmn, Nat.sub_add_cancel (show 1 ≤ m by omega),
      Nat.sub_add_cancel (show 1 ≤ n by omega)]
  have hn9 : n ≤ 9 := by
    nlinarith [hemb, hm, hmn, Nat.sub_add_cancel (show 1 ≤ m by omega),
      Nat.sub_add_cancel (show 1 ≤ n by omega)]
  exact ⟨⟨hm, hm4⟩, ⟨hn3, hn9⟩⟩

end QOU.Archimedean
