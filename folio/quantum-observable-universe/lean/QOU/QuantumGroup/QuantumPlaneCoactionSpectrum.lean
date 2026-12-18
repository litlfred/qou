/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import CompactQuantumMetrics.OqSU2LittleQJacobiBasis
import QOU.QuantumGroup.QuantumPlaneFrobenius

/-!
# The `SU_q(2)` coaction on the quantum plane: matrix coefficients and the Casimir spectrum

Thread "Derive q-Askey spectrum on the quantum plane" (2026-12-18), brief 3 of the Noetherian
vacuum-ring siblings (PR #15560: at `n = 2` the vacuum ring is the quantum plane
`x y = q y x`).

## Results (over a commutative ring `R`, `q : Rˣ`; ring-first, no division)

* `coact_rel`, `coact`: `x ↦ α ⊗ x + β ⊗ y`, `y ↦ γ ⊗ x + δ ⊗ y` respects `x y = q y x`, so it
  is an algebra map `QPlane R q → O_q(SU(2)) ⊗ QPlane R q` (the quantum plane is an
  `O_q(SU(2))`-comodule algebra).
* `coact_monomial`: `coact (x^a y^b) = Σ_{j ≤ a+b} mc a b j ⊗ x^{a+b-j} y^j`. The row
  `mc a b` (the degree `k = a + b` matrix coefficients) is built by the recursion `newRow`.
* `mc_isRow`: every row of every degree `k` satisfies the **ladder** (`IsRow`):
  - `X₋ t_j = [j+1] t_{j+1}`,
  - `X₊ t_{j+1} = q^{j+1} q^{-(n+1)} [n+1] t_j` when `k = j + n + 1`, and `X₊ t_0 = 0`,
  - the twist `K` (the right torus translation of `field_leibniz`) acts by `q^j q^{-n}` and its
    inverse by `q^{-j} q^n` when `k = j + n`.
  Here `[m] = q^{m-1} + q^{m-3} + ⋯ + q^{1-m}` is the symmetric quantum integer `sym`.
* `IsRow.lap`: `L t_j = [j+1] q^{j+1} q^{-n} [n] · t_j` for `L = X₊ X₋`, `k = j + n`.
* `IsRow.casimirOp`: **the Casimir is diagonal by degree.** With
  `Ω = (q − q⁻¹)² q⁻¹ · K⁻¹ L + q K + q⁻¹ K⁻¹`, every degree-`k` matrix coefficient satisfies
  `Ω t = (q^{k+1} + q^{-k-1}) t`. Dividing by `(q − q⁻¹)²` (not done here: ring-first) gives
  the usual `U_q(sl₂)` Casimir `q⁻¹K⁻¹L + (qK + q⁻¹K⁻¹)/(q − q⁻¹)²` with eigenvalue
  `(q^{k+1} + q^{-k-1})/(q − q⁻¹)²` on spin `k/2`.
* `lap_mc_middle`: the zero-weight middle coefficient `t = mc l l l` of degree `2l` satisfies
  `L t = lam l · t`, with `lam l = [l]_{q⁻²}[l+1]_{q²}` the little q-Jacobi eigenvalue of
  `OqSU2LittleQJacobiBasis`.
* `mc_one_one_one`, `mc_middle_two_eq_jacobiPoly`: at degree 2 the middle coefficient is
  `1 + (q + q⁻¹) ζ`, and over a field `q · t = p_1(ζ)`, the little q-Jacobi polynomial
  `jacobiPoly 1`.
* Degrees `k ≤ 3`: `mc_deg1`, `mc_deg2` (all rows) and `mc_deg3_row` (the row of `x²y`)
  list the coefficients explicitly.

## Not established here

* That the middle coefficient lies in `R[ζ]` for every `l` (bi-weight zero); proved for
  `l ≤ 1`. With it, `lap_mc_middle` and the simple spectrum (`lam_injective_of_not_root`) would
  identify `mc l l l` with `jacobiPoly l` up to a scalar for every `l` (Vaksman–Soibelman 1988;
  Koornwinder 1989; Masuda et al. 1991).
* The `q`-Krawtchouk polynomials (Clebsch–Gordan / matrix elements at group-like points): cited,
  not formalised.

Everything is algebraic. No empirical value enters any proof.
-/

namespace QOU.QuantumGroup.QuantumPlaneCoactionSpectrum

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 Finset TensorProduct
open QOU.QuantumGroup.QuantumPlaneFrobenius (QPlane gen gen_rel)

/-! ## Symmetric quantum integers -/

section Sym

variable {S : Type*} [CommRing S]

/-- `[0] = 0`, `[m + 1] = q⁻ᵐ + q [m]`: the symmetric quantum integer
`[m] = q^{m-1} + q^{m-3} + ⋯ + q^{1-m}`, with `qi` standing for `q⁻¹`. -/
def sym (q qi : S) : ℕ → S
  | 0 => 0
  | m + 1 => qi ^ m + q * sym q qi m

@[simp] theorem sym_zero (q qi : S) : sym q qi 0 = 0 := rfl

theorem sym_succ (q qi : S) (m : ℕ) : sym q qi (m + 1) = qi ^ m + q * sym q qi m := rfl

@[simp] theorem sym_one (q qi : S) : sym q qi 1 = 1 := by simp [sym]

variable {q qi : S} (h : q * qi = 1)
include h

omit h in
/-- The other recursion: `[m + 1] = qᵐ + q⁻¹ [m]`. -/
theorem sym_succ' (m : ℕ) : sym q qi (m + 1) = q ^ m + qi * sym q qi m := by
  induction m with
  | zero => simp [sym]
  | succ m ih =>
    rw [sym_succ q qi (m + 1), sym_succ q qi m]
    rw [sym_succ] at ih
    linear_combination q * ih

omit h in
/-- `(q − q⁻¹) [m] = qᵐ − q⁻ᵐ`. -/
theorem sub_mul_sym (m : ℕ) : (q - qi) * sym q qi m = q ^ m - qi ^ m := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [sym_succ, pow_succ, pow_succ]
    linear_combination q * ih

/-- The Casimir identity `(q − q⁻¹)² [a] [b] + q^a q^{-b} + q^{-a} q^b = q^{a+b} + q^{-a-b}`. -/
theorem casimir_scalar (a b : ℕ) :
    (q - qi) ^ 2 * (sym q qi a * sym q qi b) + q ^ a * qi ^ b + qi ^ a * q ^ b =
      q ^ (a + b) + qi ^ (a + b) := by
  have ha := sub_mul_sym (q := q) (qi := qi) a
  have hb := sub_mul_sym (q := q) (qi := qi) b
  have hab : (q * qi) ^ (a + b) = 1 := by rw [h, one_pow]
  calc (q - qi) ^ 2 * (sym q qi a * sym q qi b) + q ^ a * qi ^ b + qi ^ a * q ^ b
      = ((q - qi) * sym q qi a) * ((q - qi) * sym q qi b) + q ^ a * qi ^ b + qi ^ a * q ^ b := by
        ring
    _ = (q ^ a - qi ^ a) * (q ^ b - qi ^ b) + q ^ a * qi ^ b + qi ^ a * q ^ b := by rw [ha, hb]
    _ = q ^ (a + b) + qi ^ (a + b) := by rw [pow_add, pow_add]; ring

/-- `[m+1] = q⁻ᵐ · [m+1]_{q²}` (the `jk` geometric sum of `OqSU2BudgetLittleQJacobi`). -/
theorem sym_eq_jk (m : ℕ) : sym q qi (m + 1) = qi ^ m * jk (q * q) (m + 1) := by
  induction m with
  | zero => simp [sym]
  | succ m ih =>
    rw [sym_succ, ih, jk_succ' (q * q) (m + 1), pow_succ]
    linear_combination (-(q * qi ^ m * jk (q * q) (m + 1))) * h

/-- `[m+1] = qᵐ · [m+1]_{q⁻²}`. -/
theorem sym_eq_jk' (m : ℕ) : sym q qi (m + 1) = q ^ m * jk (qi * qi) (m + 1) := by
  induction m with
  | zero => simp [sym]
  | succ m ih =>
    rw [sym_succ' (m + 1), ih, jk_succ' (qi * qi) (m + 1), pow_succ]
    linear_combination (-(q ^ m * qi * jk (qi * qi) (m + 1))) * h

end Sym

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "qi" => (((q⁻¹ : Rˣ) : R))

local notation "O" => OqSU2 R q

theorem q_mul_qi' : (q : R) * qi = 1 := by simp

theorem qq (a : ℕ) : (q : R) ^ a * qi ^ a = 1 := by rw [← mul_pow, q_mul_qi', one_pow]

/-- The twist `K` of `field_leibniz`: `(α, β, γ, δ) ↦ (q⁻¹α, qβ, q⁻¹γ, qδ)`. -/
noncomputable abbrev K : O →ₐ[R] O := torusScaleAlgHom q q⁻¹ q⁻¹⁻¹

/-- Its inverse `K⁻¹ : (α, β, γ, δ) ↦ (qα, q⁻¹β, qγ, q⁻¹δ)`. -/
noncomputable abbrev Kinv : O →ₐ[R] O := torusScaleAlgHom q q q⁻¹

theorem Kinv_generators :
    Kinv q (α q) = (q : R) • α q ∧ Kinv q (β q) = qi • β q ∧
    Kinv q (γ q) = (q : R) • γ q ∧ Kinv q (δ q) = qi • δ q := by
  simp [torusScaleAlgHom]

/-! ## Rows of matrix coefficients and their ladder -/

/-- A pair `(u, v)` that behaves like a row `(α, β)` or `(γ, δ)` of the fundamental matrix. -/
structure IsPair (u v : O) : Prop where
  minus_u : fieldMinus q u = v
  minus_v : fieldMinus q v = 0
  plus_u : fieldPlus q u = 0
  plus_v : fieldPlus q v = u
  K_u : K q u = qi • u
  K_v : K q v = (q : R) • v
  Kinv_u : Kinv q u = (q : R) • u
  Kinv_v : Kinv q v = qi • v

theorem isPair_alpha_beta : IsPair q (α q) (β q) := by
  obtain ⟨m1, m2, -, -⟩ := fieldMinus_generators (R := R) q
  obtain ⟨p1, p2, -, -⟩ := fieldPlus_generators (R := R) q
  obtain ⟨k1, k2, -, -⟩ := field_twist_generators (R := R) q
  obtain ⟨i1, i2, -, -⟩ := Kinv_generators q
  exact ⟨m1, m2, p1, p2, k1, k2, i1, i2⟩

theorem isPair_gamma_delta : IsPair q (γ q) (δ q) := by
  obtain ⟨-, -, m3, m4⟩ := fieldMinus_generators (R := R) q
  obtain ⟨-, -, p3, p4⟩ := fieldPlus_generators (R := R) q
  obtain ⟨-, -, k3, k4⟩ := field_twist_generators (R := R) q
  obtain ⟨-, -, i3, i4⟩ := Kinv_generators q
  exact ⟨m3, m4, p3, p4, k3, k4, i3, i4⟩

/-- The **ladder** satisfied by a row `t_0, …, t_k` of degree-`k` matrix coefficients. -/
structure IsRow (k : ℕ) (c : ℕ → O) : Prop where
  vanish : ∀ j, k < j → c j = 0
  minus : ∀ j, fieldMinus q (c j) = sym (q : R) qi (j + 1) • c (j + 1)
  plus_zero : fieldPlus q (c 0) = 0
  plus : ∀ j n, k = j + n + 1 →
    fieldPlus q (c (j + 1)) = ((q : R) ^ (j + 1) * qi ^ (n + 1) * sym (q : R) qi (n + 1)) • c j
  wt : ∀ j n, k = j + n → K q (c j) = ((q : R) ^ j * qi ^ n) • c j
  wtInv : ∀ j n, k = j + n → Kinv q (c j) = (qi ^ j * (q : R) ^ n) • c j

/-- The degree-0 row `(1, 0, 0, …)`. -/
def baseRow : ℕ → O := fun j => if j = 0 then 1 else 0

theorem isRow_base : IsRow q 0 (baseRow q) := by
  refine ⟨fun j hj => by simp [baseRow, Nat.pos_iff_ne_zero.mp hj], fun j => ?_, ?_,
    fun j n h => by omega, fun j n h => ?_, fun j n h => ?_⟩
  · rcases j with _ | j <;> simp [baseRow, fieldMinus_one]
  · simp [baseRow, fieldPlus_one]
  · obtain ⟨rfl, rfl⟩ : j = 0 ∧ n = 0 := by omega
    simp [baseRow]
  · obtain ⟨rfl, rfl⟩ : j = 0 ∧ n = 0 := by omega
    simp [baseRow]

/-- Right multiplication of a row by the linear form `u x + v y` (in the basis `x^{k-j} y^j`,
using `y^j x = q^{-j} x y^j`). -/
noncomputable def newRow (c : ℕ → O) (u v : O) : ℕ → O
  | 0 => c 0 * u
  | j + 1 => qi ^ (j + 1) • (c (j + 1) * u) + c j * v

theorem newRow_zero (c : ℕ → O) (u v : O) : newRow q c u v 0 = c 0 * u := rfl

theorem newRow_succ (c : ℕ → O) (u v : O) (j : ℕ) :
    newRow q c u v (j + 1) = qi ^ (j + 1) • (c (j + 1) * u) + c j * v := rfl

section Ladder

variable {q}

theorem fieldMinus_mul (a b : O) :
    fieldMinus q (a * b) = fieldMinus q a * K q b + a * fieldMinus q b := field_leibniz q 0 0 1 a b

theorem fieldPlus_mul (a b : O) :
    fieldPlus q (a * b) = fieldPlus q a * K q b + a * fieldPlus q b := field_leibniz q 0 1 0 a b

/-- **The ladder is preserved by `newRow`.** -/
theorem IsRow.newRow {k : ℕ} {c : ℕ → O} (hc : IsRow q k c) {u v : O} (hp : IsPair q u v) :
    IsRow q (k + 1) (newRow q c u v) := by
  have hq := q_mul_qi' q
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- vanishing
    intro j hj
    obtain ⟨j, rfl⟩ : ∃ j', j = j' + 1 := ⟨j - 1, by omega⟩
    rw [newRow_succ, hc.vanish (j + 1) (by omega), hc.vanish j (by omega)]
    simp
  · -- lowering
    intro j
    cases j with
    | zero =>
      rw [newRow_zero, fieldMinus_mul, hc.minus, hp.K_u, hp.minus_u, newRow_succ]
      simp only [smul_mul_assoc, mul_smul_comm, smul_add, smul_smul]
      match_scalars <;> simp [sym]
    | succ j =>
      rw [newRow_succ, map_add, map_smul, fieldMinus_mul, fieldMinus_mul, hc.minus, hc.minus,
        hp.K_u, hp.K_v, hp.minus_u, hp.minus_v, newRow_succ]
      simp only [smul_mul_assoc, mul_smul_comm, smul_add, smul_smul, mul_zero, add_zero]
      rw [sym_succ (q : R) qi (j + 1)]
      match_scalars <;> ring
  · -- raising kills the top of the row
    rw [newRow_zero, fieldPlus_mul, hc.plus_zero, hp.plus_u]
    simp
  · -- raising
    intro j n hk
    cases j with
    | zero =>
      rw [newRow_succ, map_add, map_smul, fieldPlus_mul, fieldPlus_mul, hp.plus_u, hp.plus_v,
        hp.K_u, hp.K_v, hc.plus_zero, newRow_zero]
      rcases n with _ | n
      · rw [hc.vanish 1 (by omega)]
        simp
      · rw [hc.plus 0 n (by omega), sym_succ' (n + 1)]
        simp only [smul_mul_assoc, mul_smul_comm, smul_add, smul_smul, mul_zero, add_zero,
          zero_mul, zero_add]
        match_scalars
        linear_combination -(qq q (n + 2))
    | succ j =>
      rw [newRow_succ, map_add, map_smul, fieldPlus_mul, fieldPlus_mul, hp.plus_u, hp.plus_v,
        hp.K_u, hp.K_v, newRow_succ]
      rcases n with _ | n
      · -- top of the new row: `c (j + 2) = 0`
        rw [hc.vanish (j + 1 + 1) (by omega), hc.plus j 0 (by omega)]
        simp only [smul_mul_assoc, mul_smul_comm, smul_add, smul_smul, mul_zero, add_zero,
          zero_mul, zero_add, smul_zero, map_zero, sym_one]
        match_scalars <;>
          first | ring1 | linear_combination -(qq q (j + 2))
      · rw [hc.plus (j + 1) n (by omega), hc.plus j (n + 1) (by omega), sym_succ' (n + 1)]
        simp only [smul_mul_assoc, mul_smul_comm, smul_add, smul_smul, mul_zero, add_zero]
        match_scalars
        · linear_combination -(qq q (j + n + 3))
        · ring
  · -- weight of `K`
    intro j n hk
    cases j with
    | zero =>
      rw [newRow_zero, map_mul, hc.wt 0 k (by omega), hp.K_u]
      obtain rfl : n = k + 1 := by omega
      simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
      match_scalars
      ring
    | succ j =>
      rw [newRow_succ, map_add, map_smul, map_mul, map_mul, hp.K_u, hp.K_v]
      rcases n with _ | n
      · rw [hc.vanish (j + 1) (by omega), hc.wt j 0 (by omega)]
        simp only [smul_mul_assoc, mul_smul_comm, smul_smul, zero_mul, smul_zero, map_zero,
          zero_add, smul_add]
        match_scalars
        ring
      · rw [hc.wt (j + 1) n (by omega), hc.wt j (n + 1) (by omega)]
        simp only [smul_mul_assoc, mul_smul_comm, smul_smul, smul_add]
        match_scalars <;> ring
  · -- weight of `K⁻¹`
    intro j n hk
    cases j with
    | zero =>
      rw [newRow_zero, map_mul, hc.wtInv 0 k (by omega), hp.Kinv_u]
      obtain rfl : n = k + 1 := by omega
      simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
      match_scalars
      ring
    | succ j =>
      rw [newRow_succ, map_add, map_smul, map_mul, map_mul, hp.Kinv_u, hp.Kinv_v]
      rcases n with _ | n
      · rw [hc.vanish (j + 1) (by omega), hc.wtInv j 0 (by omega)]
        simp only [smul_mul_assoc, mul_smul_comm, smul_smul, zero_mul, smul_zero, map_zero,
          zero_add, smul_add]
        match_scalars
        ring
      · rw [hc.wtInv (j + 1) n (by omega), hc.wtInv j (n + 1) (by omega)]
        simp only [smul_mul_assoc, mul_smul_comm, smul_smul, smul_add]
        match_scalars <;> ring

/-- **Every degree-`k` row.** `mc a b` is the row of `coact (x^a y^b)`, degree `k = a + b`. -/
noncomputable def mcX : ℕ → ℕ → O
  | 0 => baseRow q
  | a + 1 => QuantumPlaneCoactionSpectrum.newRow q (mcX a) (α q) (β q)

/-- The row of matrix coefficients of `x^a y^b` (see `coact_monomial`). -/
noncomputable def mc (a : ℕ) : ℕ → ℕ → O
  | 0 => mcX (q := q) a
  | b + 1 => QuantumPlaneCoactionSpectrum.newRow q (mc a b) (γ q) (δ q)

theorem mcX_isRow (a : ℕ) : IsRow q a (mcX (q := q) a) := by
  induction a with
  | zero => exact isRow_base q
  | succ a ih => exact ih.newRow (isPair_alpha_beta q)

/-- **The ladder holds in every degree and every row.** -/
theorem mc_isRow (a b : ℕ) : IsRow q (a + b) (mc (q := q) a b) := by
  induction b with
  | zero => exact mcX_isRow a
  | succ b ih => exact ih.newRow (isPair_gamma_delta q)

/-! ## The Casimir is diagonal by degree -/

/-- `L t_j = [j+1] q^{j+1} q^{-n} [n] · t_j` on a degree-`k` row, `k = j + n`. -/
theorem IsRow.lap {k : ℕ} {c : ℕ → O} (hc : IsRow q k c) (j n : ℕ) (hk : k = j + n) :
    lap q (c j) =
      (sym (q : R) qi (j + 1) * ((q : R) ^ (j + 1) * qi ^ n * sym (q : R) qi n)) • c j := by
  rw [lap_apply, hc.minus, map_smul]
  rcases n with _ | n
  · rw [hc.vanish (j + 1) (by omega)]
    simp
  · rw [hc.plus j n (by omega), smul_smul]

/-- The `U_q(sl₂)` Casimir, cleared of the denominator `(q − q⁻¹)²`:
`Ω = (q − q⁻¹)² q⁻¹ · K⁻¹ L + q K + q⁻¹ K⁻¹`. -/
noncomputable def casimirOp : O →ₗ[R] O :=
  (((q : R) - qi) ^ 2 * qi) • ((Kinv q).toLinearMap ∘ₗ lap q) + (q : R) • (K q).toLinearMap +
    qi • (Kinv q).toLinearMap

/-- **The Casimir is diagonal by degree.** On every degree-`k` matrix coefficient,
`Ω t = (q^{k+1} + q^{-k-1}) t`. -/
theorem IsRow.casimirOp {k : ℕ} {c : ℕ → O} (hc : IsRow q k c) (j : ℕ) (hj : j ≤ k) :
    casimirOp (q := q) (c j) = ((q : R) ^ (k + 1) + qi ^ (k + 1)) • c j := by
  obtain ⟨n, rfl⟩ : ∃ n, k = j + n := ⟨k - j, by omega⟩
  have hq := q_mul_qi' q
  simp only [QuantumPlaneCoactionSpectrum.casimirOp, LinearMap.add_apply, LinearMap.smul_apply,
    LinearMap.comp_apply, AlgHom.toLinearMap_apply]
  rw [hc.lap j n rfl, map_smul, hc.wtInv j n rfl, hc.wt j n rfl]
  simp only [smul_smul, ← add_smul]
  congr 1
  have hcs := casimir_scalar hq (j + 1) n
  rw [show j + 1 + n = j + n + 1 by omega] at hcs
  linear_combination hcs + (((q : R) - qi) ^ 2 * (sym (q : R) qi (j + 1) * sym (q : R) qi n)) *
    qq q (j + n + 1)

/-- The zero-weight middle coefficient `mc l l l` of degree `2l` is an eigenvector of
`L = X₊X₋` with the little q-Jacobi eigenvalue `lam l = [l]_{q⁻²} [l+1]_{q²}`. -/
theorem lap_mc_middle (l : ℕ) :
    lap q (mc (q := q) l l l) =
      (jk (qi * qi) l * jk ((q : R) * q) (l + 1)) • mc (q := q) l l l := by
  rw [(mc_isRow l l).lap l l rfl]
  congr 1
  have hq := q_mul_qi' q
  rcases l with _ | m
  · simp
  · rw [sym_eq_jk hq (m + 1), sym_eq_jk' hq m]
    linear_combination (jk (qi * qi) (m + 1) * jk ((q : R) * q) (m + 1 + 1)) *
      qq q (2 * m + 2)


/-! ## Degree 2: the middle coefficient is the little q-Jacobi polynomial `p₁(ζ)` -/

/-- The degree-1 rows are the fundamental matrix: `(α, β)` and `(γ, δ)`. -/
theorem mc_deg1 :
    (mc (q := q) 1 0 0 = α q ∧ mc (q := q) 1 0 1 = β q) ∧
      (mc (q := q) 0 1 0 = γ q ∧ mc (q := q) 0 1 1 = δ q) := by
  simp [mc, mcX, newRow, baseRow]

/-- The degree-2 rows: `x² ↦ (α², (1 + q⁻²) αβ, β²)`, `xy ↦ (αγ, αδ + q⁻¹βγ, βδ)`,
`y² ↦ (γ², (1 + q⁻²) γδ, δ²)`, in the basis `(x², xy, y²)`. -/
theorem mc_deg2 :
    (mc (q := q) 2 0 0 = α q * α q ∧ mc (q := q) 2 0 1 = qi • (β q * α q) + α q * β q ∧
      mc (q := q) 2 0 2 = β q * β q) ∧
    (mc (q := q) 1 1 0 = α q * γ q ∧ mc (q := q) 1 1 1 = qi • (β q * γ q) + α q * δ q ∧
      mc (q := q) 1 1 2 = β q * δ q) ∧
    (mc (q := q) 0 2 0 = γ q * γ q ∧ mc (q := q) 0 2 1 = qi • (δ q * γ q) + γ q * δ q ∧
      mc (q := q) 0 2 2 = δ q * δ q) := by
  simp [mc, mcX, newRow, baseRow]

/-- The zero-weight degree-2 coefficient: `t₁₁ = 1 + (q + q⁻¹) ζ`. -/
theorem mc_one_one_one : mc (q := q) 1 1 1 = 1 + ((q : R) + qi) • zetaB q := by
  rw [mc_deg2.2.1.2.1, alpha_delta]
  unfold zetaB
  module

/-- The degree-3 row of `x²y`: `(α²γ, q⁻²·βαγ + q⁻¹ αβγ + α²δ, q⁻¹ β²γ + q⁻¹·βαδ + αβδ, β²δ)`
(unnormalised products, read off from the recursion). -/
theorem mc_deg3_row :
    mc (q := q) 2 1 0 = α q * α q * γ q ∧
    mc (q := q) 2 1 1 = qi • ((qi • (β q * α q) + α q * β q) * γ q) + α q * α q * δ q ∧
    mc (q := q) 2 1 2 = (qi * qi) • (β q * β q * γ q) + (qi • (β q * α q) + α q * β q) * δ q ∧
    mc (q := q) 2 1 3 = β q * β q * δ q := by
  simp [mc, mcX, newRow, baseRow, pow_succ, smul_smul]

end Ladder

/-! ## The coaction on the quantum plane -/

section Coaction

local notation "P" => QPlane R (q : R)

/-- `x` and `y` of the quantum plane `x y = q y x`. -/
noncomputable abbrev px : P := gen (q : R) 0
noncomputable abbrev py : P := gen (q : R) 1

theorem px_py : px q * py q = (q : R) • (py q * px q) := gen_rel (q : R)

/-- `y x = q⁻¹ x y`. -/
theorem py_px : py q * px q = qi • (px q * py q) := by
  have h : qi * (q : R) = 1 := by simp
  rw [px_py, smul_smul, h, one_smul]

/-- `yʲ x = q⁻ʲ x yʲ`. -/
theorem py_pow_px (j : ℕ) : py q ^ j * px q = qi ^ j • (px q * py q ^ j) := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [pow_succ, mul_assoc, py_px, mul_smul_comm, ← mul_assoc, ih, smul_mul_assoc, smul_smul,
      mul_assoc, ← pow_succ, pow_succ qi j, mul_comm qi (qi ^ j)]

/-- The image of `x`: `α ⊗ x + β ⊗ y`. -/
noncomputable def cU : O ⊗[R] P := α q ⊗ₜ px q + β q ⊗ₜ py q

/-- The image of `y`: `γ ⊗ x + δ ⊗ y`. -/
noncomputable def cV : O ⊗[R] P := γ q ⊗ₜ px q + δ q ⊗ₜ py q

/-- **The coaction respects the quantum-plane relation**: `U V = q V U`. -/
theorem coact_rel : cU q * cV q = (q : R) • (cV q * cU q) := by
  have hq : (q : R) * qi = 1 := q_mul_qi' q
  have hdr : δ q * α q = 1 + qi • (β q * γ q) := by
    rw [← rel_det_right q]; abel
  have hdl : α q * δ q = 1 + (q : R) • (β q * γ q) := by
    rw [← rel_det_left q]; abel
  simp only [cU, cV, mul_add, add_mul, Algebra.TensorProduct.tmul_mul_tmul]
  rw [px_py, rel_ag, rel_bd, ← rel_bg, hdr, hdl]
  simp only [TensorProduct.tmul_smul, TensorProduct.smul_tmul', TensorProduct.add_tmul,
    smul_add, smul_smul, hq, one_smul]
  module

/-- **The quantum plane is an `O_q(SU(2))`-comodule algebra**: the coaction as an algebra map. -/
noncomputable def coact : P →ₐ[R] O ⊗[R] P :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R ![cU q, cV q], fun a b h => by
    cases h
    simp only [map_mul, map_smul, FreeAlgebra.lift_ι_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_fin_one]
    exact coact_rel q⟩

theorem coact_px : coact q (px q) = cU q := by
  simp [coact, px, QuantumPlaneFrobenius.gen]

theorem coact_py : coact q (py q) = cV q := by
  simp [coact, py, QuantumPlaneFrobenius.gen]

/-- `Σ_{j ≤ k} c_j ⊗ x^{k-j} y^j`. -/
noncomputable def rowSum (c : ℕ → O) (k : ℕ) : O ⊗[R] P :=
  ∑ j ∈ range (k + 1), c j ⊗ₜ (px q ^ (k - j) * py q ^ j)

/-- Right multiplication by `u ⊗ x + v ⊗ y` is `newRow`. -/
theorem rowSum_mul {c : ℕ → O} {k : ℕ} (hv : ∀ j, k < j → c j = 0) (u v : O) :
    rowSum q c k * (u ⊗ₜ px q + v ⊗ₜ py q) = rowSum q (newRow q c u v) (k + 1) := by
  unfold rowSum
  rw [sum_mul]
  simp only [mul_add, Algebra.TensorProduct.tmul_mul_tmul, sum_add_distrib]
  -- the `x` part
  have hx : ∀ j ∈ range (k + 1), (c j * u) ⊗ₜ[R] (px q ^ (k - j) * py q ^ j * px q) =
      qi ^ j • ((c j * u) ⊗ₜ[R] (px q ^ (k + 1 - j) * py q ^ j)) := by
    intro j hj
    have hjk : k + 1 - j = k - j + 1 := by have := mem_range.mp hj; omega
    rw [mul_assoc, py_pow_px, mul_smul_comm, ← mul_assoc, ← pow_succ, hjk,
      TensorProduct.tmul_smul]
  rw [sum_congr rfl hx]
  -- the `y` part
  have hy : ∀ j ∈ range (k + 1), (c j * v) ⊗ₜ[R] (px q ^ (k - j) * py q ^ j * py q) =
      (c j * v) ⊗ₜ[R] (px q ^ (k + 1 - (j + 1)) * py q ^ (j + 1)) := by
    intro j _
    rw [mul_assoc, ← pow_succ, Nat.add_sub_add_right]
  rw [sum_congr rfl hy]
  rw [sum_range_succ' _ (k + 1)]
  simp only [newRow_succ, newRow_zero, TensorProduct.add_tmul, sum_add_distrib,
    TensorProduct.smul_tmul']
  rw [Finset.sum_range_succ' (fun x => (qi ^ x • (c x * u)) ⊗ₜ[R] (px q ^ (k + 1 - x) * py q ^ x)),
    Finset.sum_range_succ (fun x => (qi ^ (x + 1) • (c (x + 1) * u)) ⊗ₜ[R]
      (px q ^ (k + 1 - (x + 1)) * py q ^ (x + 1))) k, hv (k + 1) (by omega)]
  simp only [zero_mul, smul_zero, TensorProduct.zero_tmul, add_zero, pow_zero, one_smul]
  abel

theorem rowSum_base : rowSum q (baseRow q) 0 = 1 := by
  simp [rowSum, baseRow, Algebra.TensorProduct.one_def]

/-- **The matrix coefficients of the coaction.**
`coact (x^a y^b) = Σ_{j ≤ a+b} mc a b j ⊗ x^{a+b-j} y^j`. -/
theorem coact_monomial (a b : ℕ) :
    coact q (px q ^ a * py q ^ b) = rowSum q (mc (q := q) a b) (a + b) := by
  induction b with
  | zero =>
    rw [pow_zero, mul_one, add_zero]
    induction a with
    | zero => rw [pow_zero, map_one]; exact (rowSum_base q).symm
    | succ a ih =>
      rw [pow_succ, map_mul, ih, coact_px, cU]
      exact rowSum_mul q (mcX_isRow a).vanish _ _
  | succ b ih =>
    rw [pow_succ, ← mul_assoc, map_mul, ih, coact_py, cV, ← add_assoc]
    exact rowSum_mul q (mc_isRow a b).vanish _ _

end Coaction

section Field

open Polynomial

variable {K : Type*} [Field K] (q : Kˣ)

/-- **Degree 2 is the little q-Jacobi polynomial.** `q · t₁₁ = p₁(ζ)`, where
`p₁ = jacobiPoly 1` is the first little q-Jacobi eigenpolynomial of `OqSU2LittleQJacobiBasis`. -/
theorem mc_middle_two_eq_jacobiPoly :
    (q : K) • mc (q := q) 1 1 1 = ev q (jacobiPoly q 1) := by
  rw [mc_one_one_one]
  simp only [jacobiPoly, range_one, prod_singleton, lam_zero, map_zero, sub_zero, aeval_X,
    pow_one]
  rw [← pow_one (X : K[X]), Lp_X_pow, lapX, pow_zero, pow_one, map_add, map_mul, map_mul,
    ev, aeval_C, aeval_C, aeval_X, map_one, mul_one]
  simp only [subd, lam, jk, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
  simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, pow_zero, pow_one,
    zero_add, one_mul]
  have hq : (q : K) * (((q⁻¹ : Kˣ) : K)) = 1 := by simp
  rw [smul_add, smul_smul, mul_add, hq]
  module

end Field

end QOU.QuantumGroup.QuantumPlaneCoactionSpectrum
