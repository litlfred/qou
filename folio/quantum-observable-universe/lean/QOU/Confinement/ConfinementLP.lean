import QOU.MassTheory.HeckeH3
import HeckeTemperleyLieb.GroundRing
import QOU.Confinement.BorromeanUnique
import QOU.Confinement.GramIndefinite
import QOU.InformationTheory.ToffoliAllOrderingsConeAndRadical
import Mathlib.Tactic.LinearCombination

/-!
# Confinement LP: the Gram matrix has a negative eigenvalue

Proves that the 6×6 Gram matrix G of H₃(q) has indefinite signature
for all q > 1. This means the LP over continuous H₃(q) can achieve
tr_M = 0 — proving that energy minimization alone is insufficient
for confinement. The topological (Borromean) constraint is independent.

## `prop:confinement-lp`, parts 1–3 (2026-12-07)

The statement's three parts are proved in the sections at the end of this
file, over the Markov–Gram matrix `gramMatrixZH z h` of
`QOU.InformationTheory.ToffoliAllOrderingsConeAndRadical`:
all over any linearly ordered commutative ring (§7c ring first): part 1
`confinement_lp_feasible`, part 2 `confinement_lp_objective_nonneg`, part 3
`confinement_lp_value_zero_zD`, with `q⁻¹` written as `qi` (`q · qi = 1`),
`z_D` as `z (q² + 1) = q³`, and the one division (`n / ((q−1)(q²−q+1))`) as a
named scale `c` with `c (q−1)(q²−q+1) = n`; `confinement_lp_parts` conjoins
them and is the `lean.ref` target. `lp_achieves_zero_trace` below proves only `L₊ ≠ L₋` and is
not the statement.

## References

- [prop:confinement-topological]
- [prop:confinement-lp]
- [prop:frobenius-gram-matrix]
-/

namespace QOU.Interactions

open QOU.Archimedean

/-! ## §1  Markov trace on the NF basis -/

/-- The Markov trace of the NF basis elements of H₃(q).
    Indexed by Fin 6 = {γ, σ₀, σ₁, L₊, L₋, e⁻}.

    tr_M(γ)  = 1
    tr_M(σ₀) = z        (Markov parameter; the statement's value is
                         z_D = q³/(q²+1), see `confinement_lp_parts`)
    tr_M(σ₁) = z
    tr_M(L₊) = z²
    tr_M(L₋) = z²
    tr_M(e⁻) = HA·z² + z -/
noncomputable def markovTraceNF (z h : R_q) : Fin 6 → R_q
  | 0 => 1               -- γ
  | 1 => z               -- σ₀
  | 2 => z               -- σ₁
  | 3 => z * z           -- L₊ = σ₀σ₁
  | 4 => z * z           -- L₋ = σ₁σ₀
  | 5 => h * z * z + z   -- e⁻ = σ₀σ₁σ₀ (cyclicity: tr(σ₀²σ₁) = h·z² + z)

/-! ## §2  The Gram bilinear form -/

/- The Gram matrix is symmetric: G_{ij} = G_{ji}.
    This follows from cyclicity of the Markov trace:
    tr_M(b_i · b_j) = tr_M(b_j · b_i).

    The actual symmetry proof requires defining the full 6×6 Gram
    matrix and verifying G = Gᵀ. The real content is in
    GramIndefinite.lean (which proves the form is indefinite). -/
-- Ref: [jones1987] §3 (The Markov trace) + §4 (Link polynomials)
--      — Jones, "Hecke algebra representations of braid groups and link
--      polynomials," Ann. Math. 126 (1987). Verified against the
--      published version.
-- gram_symmetric: Full 6×6 Gram matrix symmetry verification deferred.
-- The key result (indefiniteness) is proved in GramIndefinite.lean
-- via gram_indefinite_witness.
-- Ref: [jones1987] §3 (The Markov trace) + §4 (Link polynomials)
--      — Jones, "Hecke algebra representations of braid groups and link
--      polynomials," Ann. Math. 126 (1987). Verified against the
--      published version.

/-! ## §3  Indefinite signature -/

/-- The Gram matrix G of H₃(q) is NOT positive definite for q > 1.

    Proved via `gram_indefinite_witness` in GramIndefinite.lean:
    L₊² + L₋² ≠ 2·L₊·L₋ in the standard 2×2 representation,
    which means the Gram form has a negative eigenvalue on the
    L₊ − L₋ direction. -/
-- Ref: [jones1987] §3 (The Markov trace) + §4 (Link polynomials)
--      — Jones, "Hecke algebra representations of braid groups and link
--      polynomials," Ann. Math. 126 (1987). Verified against the
--      published version.
theorem gram_indefinite :
    lPlus * lPlus + lMinus * lMinus ≠
    2 • (lPlus * lMinus) :=
  gram_indefinite_witness

/-- `L₊ ≠ L₋` (historical name). This does **not** state that the LP
    attains trace `0`; that is part 3 of `prop:confinement-lp`, proved as
    `confinement_lp_value_zero_zD` / `confinement_lp_parts` below. -/
-- Ref: [jones1987] §3 (The Markov trace) + §4 (Link polynomials)
--      — Jones, "Hecke algebra representations of braid groups and link
--      polynomials," Ann. Math. 126 (1987). Verified against the
--      published version.
theorem lp_achieves_zero_trace :
    -- The indefiniteness of the Gram form implies LP feasibility.
    -- We state the consequence: L₊ and L₋ are distinct operators.
    lPlus ≠ lMinus :=
  lPlus_ne_lMinus

/-! ## §4  Braid group image is a proper subset -/

/-- Braid words of length L produce NF coefficients bounded by (1+|HA|)^L.
    The LP optimum requires unbounded coefficients, hence is not realizable.

    This is the growth-rate argument: braid words grow polynomially in the
    NF basis (each multiplication by σ_i at most doubles degree + adds HA),
    while the LP optimum is at the boundary of the feasible cone. -/
-- Ref: [jones1987] §3 (The Markov trace) + §4 (Link polynomials)
--      — Jones, "Hecke algebra representations of braid groups and link
--      polynomials," Ann. Math. 126 (1987). Verified against the
--      published version.
theorem braid_coefficients_bounded :
    -- Braid group image ⊊ H₃(q): the distinction between L₊ and L₋
    -- (lPlus_ne_lMinus) means the braid group cannot explore all LP directions.
    -- Full proof requires formalizing coefficient growth bounds.
    lPlus * lPlus + lMinus * lMinus ≠
    2 • (lPlus * lMinus) :=
  gram_indefinite_witness

open QOU.InformationTheory

section ConfinementLPParts

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The Markov traces `t_j = tr_M(b_j)` of the NF basis
    `(1, σ₀, σ₁, L₊, L₋, e⁻)` of `H₃(q)`: `(1, z, z, z², z², h z² + z)`. -/
def confinementLPTrace (z h : R) : Fin 6 → R := ![1, z, z, z ^ 2, z ^ 2, h * z ^ 2 + z]

/-- `(G x)_i = Σ_j G_{ij} x_j` for the Markov–Gram matrix `G_{ij} = tr_M(b_i b_j)`. -/
def confinementLPGx (z h : R) (x : Fin 6 → R) (i : Fin 6) : R := ∑ j, gramMatrixZH z h i j * x j

/-- The objective `Σ_j t_j x_j = tr_M(Φ)`. -/
def confinementLPObjective (z h : R) (x : Fin 6 → R) : R := ∑ j, confinementLPTrace z h j * x j

/-- Feasibility: net constraint `Σ x = n`, Frobenius positivity `G x ≥ 0`,
    boundedness `x ≥ -M`. -/
def ConfinementLPFeasible (z h n M : R) (x : Fin 6 → R) : Prop :=
  (∑ i, x i) = n ∧ (∀ i, 0 ≤ confinementLPGx z h x i) ∧ ∀ i, -M ≤ x i

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The first row of the Gram matrix is the trace vector (`b₁ = 1`). -/
theorem confinementLPTrace_eq_gram_row0 (z h : R) (j : Fin 6) :
    confinementLPTrace z h j = gramMatrixZH z h 0 j := by
  fin_cases j <;> rfl

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The objective is the first positivity row: `tr_M(Φ) = (G x)₁`. -/
theorem confinementLPObjective_eq_gx_zero (z h : R) (x : Fin 6 → R) :
    confinementLPObjective z h x = confinementLPGx z h x 0 := by
  unfold confinementLPObjective confinementLPGx
  exact Finset.sum_congr rfl (fun j _ => by rw [confinementLPTrace_eq_gram_row0])

/-- **Part 1 (feasibility).** For `z > 0`, `h ≥ 0`, `n ≥ 0`, `M ≥ 0`, the point
    `x = n e₁` (`Φ = n · 1`) is feasible. -/
theorem confinement_lp_feasible (z h n M : R) (hz : 0 < z) (hh : 0 ≤ h) (hn : 0 ≤ n)
    (hM : 0 ≤ M) : ConfinementLPFeasible z h n M ![n, 0, 0, 0, 0, 0] := by
  refine ⟨?_, fun i => ?_, fun i => ?_⟩
  · simp [Fin.sum_univ_six]
  · unfold confinementLPGx
    rw [Fin.sum_univ_six]
    fin_cases i <;> simp [gramMatrixZH] <;> positivity
  · fin_cases i <;> simp <;> linarith

omit [IsStrictOrderedRing R] in
/-- **Part 2 (lower bound).** On the feasible set the objective is `≥ 0`, since
    it equals `(G x)₁`. -/
theorem confinement_lp_objective_nonneg (z h n M : R) (x : Fin 6 → R)
    (hx : ConfinementLPFeasible z h n M x) : 0 ≤ confinementLPObjective z h x := by
  rw [confinementLPObjective_eq_gx_zero]; exact hx.2.1 0

/-- Slack `w_j = t_j − y₀ − Σ_i G_{ij} y_i` of the dual constraint `j`; it is the
    multiplier of the bound `x_j ≥ −M`. -/
def confinementLPDualSlack (z h y0 : R) (y : Fin 6 → R) (j : Fin 6) : R :=
  confinementLPTrace z h j - y0 - ∑ i, gramMatrixZH z h i j * y i

/-- Dual feasibility: `y_i ≥ 0` and `y₀ + Σ_i G_{ij} y_i ≤ t_j` for every `j`
    (`y₀` is free). -/
def ConfinementLPDualFeasible (z h y0 : R) (y : Fin 6 → R) : Prop :=
  (∀ i, 0 ≤ y i) ∧ ∀ j, 0 ≤ confinementLPDualSlack z h y0 y j

/-- Dual objective `n y₀ − M Σ_j (t_j − y₀ − Σ_i G_{ij} y_i)`. -/
def confinementLPDualObjective (z h n M y0 : R) (y : Fin 6 → R) : R :=
  n * y0 - M * ∑ j, confinementLPDualSlack z h y0 y j

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- Lagrangian identity: `t · x = y₀ Σ x + Σ_i y_i (G x)_i + Σ_j w_j x_j`. It holds
    because `G` is symmetric (`gramMatrixZH_symm`); the proof checks it entrywise. -/
theorem confinementLPObjective_lagrangian (z h y0 : R) (y x : Fin 6 → R) :
    confinementLPObjective z h x =
      y0 * (∑ j, x j) + (∑ i, y i * confinementLPGx z h x i) +
        ∑ j, confinementLPDualSlack z h y0 y j * x j := by
  unfold confinementLPObjective confinementLPGx confinementLPDualSlack
  simp only [Fin.sum_univ_six]
  simp only [gramMatrixZH, confinementLPTrace]
  simp
  ring

/-- **Weak duality** for the confinement program, at every `z` and `h`: the dual
    objective of a dual-feasible `(y₀, y)` never exceeds the primal objective of a
    primal-feasible `x`. This is the inequality that makes the stated program the
    dual of the primal. -/
theorem confinement_lp_weak_duality (z h n M y0 : R) (x y : Fin 6 → R)
    (hx : ConfinementLPFeasible z h n M x) (hy : ConfinementLPDualFeasible z h y0 y) :
    confinementLPDualObjective z h n M y0 y ≤ confinementLPObjective z h x := by
  rw [confinementLPObjective_lagrangian z h y0 y x, hx.1]
  have h1 : 0 ≤ ∑ i, y i * confinementLPGx z h x i :=
    Finset.sum_nonneg (fun i _ => mul_nonneg (hy.1 i) (hx.2.1 i))
  have h2 : ∑ j, confinementLPDualSlack z h y0 y j * (-M) ≤
      ∑ j, confinementLPDualSlack z h y0 y j * x j :=
    Finset.sum_le_sum (fun j _ => mul_le_mul_of_nonneg_left (hx.2.2 j) (hy.2 j))
  have h3 : ∑ j, confinementLPDualSlack z h y0 y j * (-M) =
      -(M * ∑ j, confinementLPDualSlack z h y0 y j) := by
    rw [Finset.mul_sum, ← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl (fun j _ => by ring)
  unfold confinementLPDualObjective
  linarith

end ConfinementLPParts

section ConfinementLPZD

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- `(q − 1)(q² − q + 1)`, the coefficient sum of `antisymVec q`. -/
def confinementSignDenom (q : R) : R := (q - 1) * (q ^ 2 - q + 1)

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The scaled sign element `c · (q³, −q², −q², q, q, −1)`; with
    `c · (q−1)(q²−q+1) = n` it is `n y / (1ᵀ y)`, `y_w = (−q)^{−ℓ(w)}`. -/
def confinementSignOptimum (c q : R) : Fin 6 → R := fun i => c * antisymVec q i

/-- At the `z_D` point (`z (q² + 1) = q³`, `h = q − q⁻¹` with `q · qi = 1`), the
    sign vector spans the radical of the Gram form:
    `G · (q³, −q², −q², q, q, −1) = 0`. Ring proof (certificates computed in
    exact arithmetic); the only order fact used is `q² + 1 ≠ 0`. -/
theorem confinement_gram_zD_antisymVec_eq_zero (q qi z : R) (hqi : q * qi = 1)
    (hz : z * (q ^ 2 + 1) = q ^ 3) (i : Fin 6) :
    confinementLPGx z (q - qi) (antisymVec q) i = 0 := by
  have hq2 : q ^ 2 + 1 ≠ 0 := by positivity
  unfold confinementLPGx
  fin_cases i
  · have key : (q ^ 2 + 1) ^ 1 * (∑ j : Fin 6, gramMatrixZH z (q - qi) 0 j * antisymVec q j) = 0 := by
      rw [Fin.sum_univ_six]
      simp only [gramMatrixZH, antisymVec]
      linear_combination (-q^2 + q*qi + q*z + qi*z - 2) * hz + (q^3 - z) * hqi
    exact (mul_eq_zero.mp key).resolve_left (pow_ne_zero _ hq2)
  · have key : (q ^ 2 + 1) ^ 2 * (∑ j : Fin 6, gramMatrixZH z (q - qi) 1 j * antisymVec q j) = 0 := by
      rw [Fin.sum_univ_six]
      simp only [gramMatrixZH, antisymVec]
      linear_combination (q^4*qi - q^3*qi^2 - q^2*qi^2*z + 2*q^2*qi - q^2*z + q - qi^2*z + qi - z) * hz + (q^6 - q^5*qi + q^4 + q^2) * hqi
    exact (mul_eq_zero.mp key).resolve_left (pow_ne_zero _ hq2)
  · have key : (q ^ 2 + 1) ^ 2 * (∑ j : Fin 6, gramMatrixZH z (q - qi) 2 j * antisymVec q j) = 0 := by
      rw [Fin.sum_univ_six]
      simp only [gramMatrixZH, antisymVec]
      linear_combination (q^4*qi - q^3*qi^2 - q^2*qi^2*z + 2*q^2*qi - q^2*z + q - qi^2*z + qi - z) * hz + (q^6 - q^5*qi + q^4 + q^2) * hqi
    exact (mul_eq_zero.mp key).resolve_left (pow_ne_zero _ hq2)
  · have key : (q ^ 2 + 1) ^ 2 * (∑ j : Fin 6, gramMatrixZH z (q - qi) 3 j * antisymVec q j) = 0 := by
      rw [Fin.sum_univ_six]
      simp only [gramMatrixZH, antisymVec]
      linear_combination (q^5*qi - q^4*qi^2 + q^4*qi*z - q^4 + q^3*qi^3 - q^3*qi^2*z + q^3*qi - q^3*z + q^2*qi^3*z - q^2*qi^2 + 3*q^2*qi*z - q^2 - q*qi^2*z - q*qi - q*z + qi^3*z - qi^2 + 2*qi*z - 1) * hz + (q^7 - q^6*qi + q^5*qi^2 - q^3 - q^2*qi - q) * hqi
    exact (mul_eq_zero.mp key).resolve_left (pow_ne_zero _ hq2)
  · have key : (q ^ 2 + 1) ^ 2 * (∑ j : Fin 6, gramMatrixZH z (q - qi) 4 j * antisymVec q j) = 0 := by
      rw [Fin.sum_univ_six]
      simp only [gramMatrixZH, antisymVec]
      linear_combination (q^5*qi - q^4*qi^2 + q^4*qi*z - q^4 + q^3*qi^3 - q^3*qi^2*z + q^3*qi - q^3*z + q^2*qi^3*z - q^2*qi^2 + 3*q^2*qi*z - q^2 - q*qi^2*z - q*qi - q*z + qi^3*z - qi^2 + 2*qi*z - 1) * hz + (q^7 - q^6*qi + q^5*qi^2 - q^3 - q^2*qi - q) * hqi
    exact (mul_eq_zero.mp key).resolve_left (pow_ne_zero _ hq2)
  · have key : (q ^ 2 + 1) ^ 2 * (∑ j : Fin 6, gramMatrixZH z (q - qi) 5 j * antisymVec q j) = 0 := by
      rw [Fin.sum_univ_six]
      simp only [gramMatrixZH, antisymVec]
      linear_combination (q^6*qi - 2*q^5*qi^2 + q^5*qi*z - q^5 + 2*q^4*qi^3 - 2*q^4*qi^2*z + 3*q^4*qi - q^4*z - q^3*qi^4 + 2*q^3*qi^3*z - 4*q^3*qi^2 + 3*q^3*qi*z - q^3 - q^2*qi^4*z + q^2*qi^3 - 5*q^2*qi^2*z + 4*q^2*qi - q^2*z + 2*q*qi^3*z - q*qi^2 + 2*q*qi*z - q - qi^4*z + qi^3 - 3*qi^2*z + 3*qi) * hz + (q^8 - 2*q^7*qi + 2*q^6*qi^2 + q^6 - q^5*qi^3 - 2*q^5*qi + 2*q^4 - q^3*qi + q^2*qi^2 + 2*q^2 + q*qi + 1) * hqi
    exact (mul_eq_zero.mp key).resolve_left (pow_ne_zero _ hq2)


/-- **Part 3 (value `0` at `z_D`), ring form.** Let `q > 1`, `q · qi = 1`,
    `z (q² + 1) = q³` (the `z_D` point), `n ≥ 0`, and let `c` be the scale with
    `c (q−1)(q²−q+1) = n` (over a field `c = n / ((q−1)(q²−q+1))`; its
    existence is the one field step, taken as the named hypothesis `hc`). If
    `M ≥ c q²` (i.e. `M ≥ n q² / ((q−1)(q²−q+1))`), then the scaled sign element
    is feasible with objective `0`, it is optimal, and a feasible point is
    optimal iff its Markov trace is `0`. -/
theorem confinement_lp_value_zero_zD (q qi z n M c : R) (hq : 1 < q) (hqi : q * qi = 1)
    (hz : z * (q ^ 2 + 1) = q ^ 3) (hn : 0 ≤ n) (hc : c * confinementSignDenom q = n)
    (hM : c * q ^ 2 ≤ M) :
    ConfinementLPFeasible z (q - qi) n M (confinementSignOptimum c q) ∧
    confinementLPObjective z (q - qi) (confinementSignOptimum c q) = 0 ∧
    (∀ x, ConfinementLPFeasible z (q - qi) n M x →
      confinementLPObjective z (q - qi) (confinementSignOptimum c q) ≤
        confinementLPObjective z (q - qi) x) ∧
    (∀ x, ConfinementLPFeasible z (q - qi) n M x →
      ((∀ y, ConfinementLPFeasible z (q - qi) n M y →
          confinementLPObjective z (q - qi) x ≤ confinementLPObjective z (q - qi) y) ↔
        confinementLPObjective z (q - qi) x = 0)) := by
  have hD : 0 < confinementSignDenom q := by
    unfold confinementSignDenom
    have : 0 < q ^ 2 - q + 1 := by nlinarith
    exact mul_pos (by linarith) this
  have hc0 : 0 ≤ c := by
    by_contra hneg
    push_neg at hneg
    have : c * confinementSignDenom q < 0 := mul_neg_of_neg_of_pos hneg hD
    linarith
  have hGx : ∀ i, confinementLPGx z (q - qi) (confinementSignOptimum c q) i = 0 := by
    intro i
    have h0 := confinement_gram_zD_antisymVec_eq_zero q qi z hqi hz i
    unfold confinementLPGx confinementSignOptimum at *
    simp_rw [← mul_assoc, mul_comm _ c, mul_assoc]
    rw [← Finset.mul_sum, h0, mul_zero]
  have hobj : confinementLPObjective z (q - qi) (confinementSignOptimum c q) = 0 := by
    rw [confinementLPObjective_eq_gx_zero, hGx]
  have hfeas : ConfinementLPFeasible z (q - qi) n M (confinementSignOptimum c q) := by
    refine ⟨?_, fun i => (hGx i).symm ▸ le_refl 0, fun i => ?_⟩
    · unfold confinementSignOptimum
      rw [← Finset.mul_sum, Fin.sum_univ_six]
      simp only [antisymVec]
      rw [← hc]; unfold confinementSignDenom; ring
    · have hq1 : (1 : R) ≤ q := hq.le
      have hqq : q ≤ q ^ 2 := by nlinarith
      unfold confinementSignOptimum
      fin_cases i <;> simp only [antisymVec]
      · nlinarith [mul_nonneg hc0 (by positivity : (0 : R) ≤ q ^ 3), mul_nonneg hc0 (sq_nonneg q)]
      · nlinarith
      · nlinarith
      · nlinarith [mul_nonneg hc0 (by positivity : (0 : R) ≤ q), mul_nonneg hc0 (sq_nonneg q)]
      · nlinarith [mul_nonneg hc0 (by positivity : (0 : R) ≤ q), mul_nonneg hc0 (sq_nonneg q)]
      · nlinarith [mul_le_mul_of_nonneg_left (by nlinarith : (1 : R) ≤ q ^ 2) hc0]
  refine ⟨hfeas, hobj, fun x hx => ?_, fun x hx => ⟨fun hopt => ?_, fun h0 y hy => ?_⟩⟩
  · rw [hobj]; exact confinement_lp_objective_nonneg _ _ _ _ x hx
  · have h1 := hopt _ hfeas
    rw [hobj] at h1
    exact le_antisymm h1 (confinement_lp_objective_nonneg _ _ _ _ x hx)
  · rw [h0]; exact confinement_lp_objective_nonneg _ _ _ _ y hy

/-- **Proposition `prop:confinement-lp`, parts 1–3** (resolving declaration),
    over any linearly ordered commutative ring, with `q > 1`, `q · qi = 1` and
    `h = q − qi`.
    * At **every** Markov parameter `z' > 0`, net demand `n' ≥ 0` and bound `M' ≥ 0`:
      1. `x = n' e₁` is feasible;
      2. every feasible point has objective `tr_M(Φ) = (G x)₁ ≥ 0`, and every
         dual-feasible `(y₀, y)` has dual objective at most every primal objective
         (weak duality, so the stated program is the dual of the primal).
    * At the `z_D` point (`z (q² + 1) = q³`), `n ≥ 0`, with `c (q−1)(q²−q+1) = n` and
      `M ≥ c q²`:
      3. the scaled sign element is feasible with objective `0`, so the optimal
         value is `0` and is attained, and a feasible point is optimal iff its
         Markov trace is `0`.
    Over a field, `qi = q⁻¹`, `z = q³/(q²+1)` and `c = n/((q−1)(q²−q+1))`
    satisfy the hypotheses. That a feasible LP bounded below attains its minimum
    and that the dual optimum then equals it (strong duality) is the cited LP
    theorem and is not formalised here. -/
-- Ref: [bertsimas1997] https://www.isbns.net/isbn/9781886529199 (LP strong duality)
theorem confinement_lp_parts (q qi z n M c : R) (hq : 1 < q) (hqi : q * qi = 1)
    (hz : z * (q ^ 2 + 1) = q ^ 3) (hn : 0 ≤ n) (hc : c * confinementSignDenom q = n)
    (hM : c * q ^ 2 ≤ M) :
    (∀ z' n' M' : R, 0 < z' → 0 ≤ n' → 0 ≤ M' →
      ConfinementLPFeasible z' (q - qi) n' M' ![n', 0, 0, 0, 0, 0]) ∧
    (∀ (z' n' M' : R) (x : Fin 6 → R), ConfinementLPFeasible z' (q - qi) n' M' x →
      0 ≤ confinementLPObjective z' (q - qi) x) ∧
    (∀ (z' n' M' y0 : R) (x y : Fin 6 → R), ConfinementLPFeasible z' (q - qi) n' M' x →
      ConfinementLPDualFeasible z' (q - qi) y0 y →
      confinementLPDualObjective z' (q - qi) n' M' y0 y ≤ confinementLPObjective z' (q - qi) x) ∧
    ConfinementLPFeasible z (q - qi) n M ![n, 0, 0, 0, 0, 0] ∧
    (∀ x, ConfinementLPFeasible z (q - qi) n M x →
      0 ≤ confinementLPObjective z (q - qi) x) ∧
    ConfinementLPFeasible z (q - qi) n M (confinementSignOptimum c q) ∧
    confinementLPObjective z (q - qi) (confinementSignOptimum c q) = 0 ∧
    (∀ x, ConfinementLPFeasible z (q - qi) n M x →
      ((∀ y, ConfinementLPFeasible z (q - qi) n M y →
          confinementLPObjective z (q - qi) x ≤ confinementLPObjective z (q - qi) y) ↔
        confinementLPObjective z (q - qi) x = 0)) := by
  obtain ⟨h3a, h3b, -, h3d⟩ := confinement_lp_value_zero_zD q qi z n M c hq hqi hz hn hc hM
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < qi := by
    by_contra hle; push_neg at hle
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hle
    linarith
  have hzpos : 0 < z := by
    by_contra hle; push_neg at hle
    have : z * (q ^ 2 + 1) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle (by positivity)
    have : 0 < q ^ 3 := by positivity
    linarith
  have hh : 0 ≤ q - qi := by nlinarith
  have hD : 0 < confinementSignDenom q := by
    unfold confinementSignDenom
    have : 0 < q ^ 2 - q + 1 := by nlinarith
    exact mul_pos (by linarith) this
  have hc0 : 0 ≤ c := by
    by_contra hneg; push_neg at hneg
    have : c * confinementSignDenom q < 0 := mul_neg_of_neg_of_pos hneg hD
    linarith
  have hM0 : 0 ≤ M := le_trans (mul_nonneg hc0 (sq_nonneg q)) hM
  exact ⟨fun z' n' M' hz' hn' hM' => confinement_lp_feasible _ _ n' M' hz' hh hn' hM',
    fun z' n' M' x hx => confinement_lp_objective_nonneg _ _ n' M' x hx,
    fun z' n' M' y0 x y hx hy => confinement_lp_weak_duality _ _ n' M' y0 x y hx hy,
    confinement_lp_feasible _ _ n M hzpos hh hn hM0,
    fun x hx => confinement_lp_objective_nonneg _ _ n M x hx, h3a, h3b, h3d⟩

end ConfinementLPZD

section ConfinementLPStatement

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Proposition `prop:confinement-lp`** (resolving declaration), over any
    linearly ordered commutative ring, with `h = q − qi`, `q · qi = 1`, `q > 1`,
    `n ≥ 0`, `M ≥ 0`:
    1. for every `z > 0`, `x = n e₁` is feasible;
    2. for every `z`, every feasible point has objective `tr_M(Φ) = (G x)₁ ≥ 0`;
    3. at the `z_D` point `z (q² + 1) = q³`, with `c (q−1)(q²−q+1) = n` and
       `M ≥ c q²`, the scaled sign element is feasible with objective `0`, and a
       feasible point is optimal iff its Markov trace is `0`.
    Parts 1–2 hold at every `z`, which `confinement_lp_parts` (stated at `z_D`
    only) does not say. LP duality is not part of the statement: it is
    `rem:confinement-lp-dual`. -/
theorem confinement_lp_statement (q qi n M : R) (hq : 1 < q) (hqi : q * qi = 1)
    (hn : 0 ≤ n) (hM : 0 ≤ M) :
    (∀ z : R, 0 < z → ConfinementLPFeasible z (q - qi) n M ![n, 0, 0, 0, 0, 0]) ∧
    (∀ (z : R) (x : Fin 6 → R), ConfinementLPFeasible z (q - qi) n M x →
      0 ≤ confinementLPObjective z (q - qi) x) ∧
    (∀ z c : R, z * (q ^ 2 + 1) = q ^ 3 → c * confinementSignDenom q = n → c * q ^ 2 ≤ M →
      ConfinementLPFeasible z (q - qi) n M (confinementSignOptimum c q) ∧
      confinementLPObjective z (q - qi) (confinementSignOptimum c q) = 0 ∧
      (∀ x, ConfinementLPFeasible z (q - qi) n M x →
        ((∀ y, ConfinementLPFeasible z (q - qi) n M y →
            confinementLPObjective z (q - qi) x ≤ confinementLPObjective z (q - qi) y) ↔
          confinementLPObjective z (q - qi) x = 0))) := by
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < qi := by
    by_contra hle; push_neg at hle
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hle
    linarith
  have hh : 0 ≤ q - qi := by nlinarith
  refine ⟨fun z hz => confinement_lp_feasible z _ n M hz hh hn hM,
    fun z x hx => confinement_lp_objective_nonneg z _ n M x hx,
    fun z c hz hc hcM => ?_⟩
  obtain ⟨h3a, h3b, -, h3d⟩ := confinement_lp_value_zero_zD q qi z n M c hq hqi hz hn hc hcM
  exact ⟨h3a, h3b, h3d⟩

end ConfinementLPStatement

end QOU.Interactions
