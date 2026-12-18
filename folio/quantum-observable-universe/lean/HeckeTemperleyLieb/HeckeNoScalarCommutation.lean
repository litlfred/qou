import HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

/-!
# Adjacent Hecke generators satisfy no scalar commutation relation

Serves `rem:hecke-satisfies-blitvic-commutation-and-odd-moments` (bean `qou-dhn4`).

Blitvić's two-parameter central limit theorem (arXiv:1205.4003, Theorem 2) assumes the
commutation relation (10), `b_i b_j = μ(j, i) b_j b_i` with a scalar `μ(j, i)`, for all `i ≠ j`.
For the generators of the Hecke algebra `H_3(q)` (here `Hecke R q qi 2`, relation
`σ² = (q − qi)σ + 1`) this fails for the adjacent pair:

* `no_scalar_commutation` — no `μ ∈ R` gives `σ₀σ₁ = μ σ₁σ₀`, over any commutative ring in which
  `q` and `1 + q²` are units and `q⁴ + q² + 1 ≠ 0`;
* `far_commute` — distant generators do commute, so for them `μ = 1`.

The proof uses the Markov trace as a witness rather than a basis. If `σ₀σ₁ = μ σ₁σ₀`, the trace
`tr(σ₀σ₁) = z² = tr(σ₁σ₀)` with `z = q³(1 + q²)⁻¹` a unit forces `μ = 1`. Then the generators
commute, the braid relation `σ₀σ₁σ₀ = σ₁σ₀σ₁` becomes `σ₁σ₀² = σ₁²σ₀`, and cancelling the units
gives `σ₀ = σ₁`. But `tr(σ₀²) = (q − qi) z + 1` while `tr(σ₀σ₁) = z²`, and the two differ by
`(q⁴ + q² + 1)(1 + q²)⁻²`.

The hypothesis `q⁴ + q² + 1 ≠ 0` (that is, `q²` is not a primitive cube root of unity) is needed
by this argument only; it holds for every `q > 0` in an ordered ring and for every `q` that is not a
root of unity.

Base ring (§7c): `[CommRing R]`, units carried as `q * qi = 1` and `(1 + q²) * wi = 1`.

-- Ref: [blitvic2012-clt] arXiv:1205.4003, eq. (10)
-- Ref: [leitner2026] bean qou-dhn4
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.HeckeNoScalarCommutation

open QOU.SchurWeyl HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

variable {R : Type*} [CommRing R] {q qi wi : R}

/-- The values of the convention-D Markov trace used in the argument. -/
theorem trace_values (hqi : q * qi = 1) (hw : (1 + q ^ 2) * wi = 1) :
    let t := normalizedOcneanuTrace R hqi 2 wi
    t 2 (Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1) = (q ^ 3 * wi) ^ 2 ∧
      t 2 (Hecke.σ R q qi 2 1 * Hecke.σ R q qi 2 0) = (q ^ 3 * wi) ^ 2 ∧
      t 2 (Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 0) = (q - qi) * (q ^ 3 * wi) + 1 := by
  intro t
  have hD : qDimPoly q 2 * wi = 1 := by rw [(conventionD_d2_parameters R q).1, hw]
  have ax := fun n (x y : Hecke R q qi n) =>
    normalizedOcneanuTrace_axioms R hqi (d := 2) (by norm_num) hD n x y
  have hz : q ^ (2 * 2 - 1) = q ^ 3 := (conventionD_d2_parameters R q).2
  -- `σ₀` in `H_2`, and its trace.
  have e1 : Hecke.σ R q qi 1 0 = heckeEmbed R q qi 0 1 * Hecke.σ R q qi 1 (Fin.last 0) := by
    rw [map_one, one_mul]; rfl
  have t1 : t 1 (Hecke.σ R q qi 1 0) = q ^ 3 * wi := by
    rw [e1, (ax 0 1 1).2.2.2.1, (ax 0 1 1).1, hz, mul_one]
  -- `σ₀` and `σ₁` in `H_3`.
  have e0 : Hecke.σ R q qi 2 0 = heckeEmbed R q qi 1 (Hecke.σ R q qi 1 0) := by
    rw [heckeEmbed_σ]; rfl
  have el : Hecke.σ R q qi 2 1 = Hecke.σ R q qi 2 (Fin.last 1) := rfl
  have h01 : t 2 (Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1) = (q ^ 3 * wi) ^ 2 := by
    rw [e0, el, (ax 1 (Hecke.σ R q qi 1 0) 1).2.2.2.1, hz, t1, sq]
  refine ⟨h01, ?_, ?_⟩
  · rw [(ax 2 (Hecke.σ R q qi 2 1) (Hecke.σ R q qi 2 0)).2.1, h01]
  · rw [e0, ← map_mul, (ax 1 (Hecke.σ R q qi 1 0 * Hecke.σ R q qi 1 0) 1).2.2.1,
      Hecke.σ_quadratic_qou R q qi 1 hqi, map_add, map_smul, t1, (ax 1 1 1).1, smul_eq_mul]

/-- **No scalar commutation relation for adjacent generators in `H_3(q)`.** -/
theorem no_scalar_commutation (hqi : q * qi = 1) (hw : (1 + q ^ 2) * wi = 1)
    (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) (μ : R) :
    Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1 ≠ μ • (Hecke.σ R q qi 2 1 * Hecke.σ R q qi 2 0) := by
  intro hμ
  obtain ⟨v01, v10, v00⟩ := trace_values (q := q) (qi := qi) (wi := wi) hqi hw
  set t := normalizedOcneanuTrace R hqi 2 wi
  -- Step 1: the trace forces `μ = 1`.
  have hzu : IsUnit ((q ^ 3 * wi) ^ 2) := by
    refine IsUnit.pow 2 (IsUnit.mul (IsUnit.pow 3 ?_) ?_)
    · exact IsUnit.of_mul_eq_one (a := q) qi hqi
    · exact IsUnit.of_mul_eq_one (a := wi) (1 + q ^ 2) (by rw [mul_comm]; exact hw)
  have hμ1 : μ = 1 := by
    have h := congrArg (t 2) hμ
    rw [map_smul, v01, v10, smul_eq_mul] at h
    have h' : (q ^ 3 * wi) ^ 2 * μ = (q ^ 3 * wi) ^ 2 * 1 := by rw [mul_one, mul_comm]; exact h.symm
    exact hzu.mul_left_cancel h'
  rw [hμ1, one_smul] at hμ
  -- Step 2: commuting generators that satisfy the braid relation are equal.
  set a := Hecke.σ R q qi 2 0
  set b := Hecke.σ R q qi 2 1
  have hbr : a * b * a = b * a * b := Hecke.σ_braid R q qi 2 0 (by norm_num)
  have hab : a = b := by
    have ua := Hecke.isUnit_σ R q qi 2 hqi 0
    have ub := Hecke.isUnit_σ R q qi 2 hqi 1
    have e : b * (a * a) = b * (b * a) := by
      calc b * (a * a) = a * b * a := by rw [hμ, mul_assoc]
        _ = b * a * b := hbr
        _ = b * (b * a) := by rw [mul_assoc, ← hμ]
    have e2 : a * a = b * a := ub.mul_left_cancel e
    exact ua.mul_right_cancel (e2.trans rfl)
  -- Step 3: the trace separates `σ₀²` from `σ₀σ₁`.
  have hE : (q ^ 3 * wi) ^ 2 = (q - qi) * (q ^ 3 * wi) + 1 := by
    rw [← v01, ← v00, ← hab]
  apply h3
  linear_combination (-(1 + q ^ 2) ^ 2) * hE + (q ^ 2 + q ^ 4) * hqi
    + (q ^ 6 * ((1 + q ^ 2) * wi + 1) - (q - qi) * q ^ 3 * (1 + q ^ 2)) * hw

/-- Distant generators commute: for them Blitvić's relation (10) holds with `μ = 1`. -/
theorem far_commute (n : ℕ) (i j : Fin n) (h : (j : ℕ) + 2 ≤ (i : ℕ)) :
    Hecke.σ R q qi n i * Hecke.σ R q qi n j = (1 : R) • (Hecke.σ R q qi n j * Hecke.σ R q qi n i) := by
  rw [one_smul]
  exact Hecke.σ_commute R q qi n i j h

end HeckeTemperleyLieb.HeckeNoScalarCommutation
