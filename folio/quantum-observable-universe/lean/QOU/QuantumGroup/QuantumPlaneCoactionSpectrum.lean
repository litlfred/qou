/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import CompactQuantumMetrics.OqSU2LittleQJacobiBasis
import CompactQuantumMetrics.OqSU2PBW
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
  `1 + (q + q⁻¹) ζ`, and `q · t = p_1(ζ)`, the little q-Jacobi polynomial `jacobiPoly 1`.
* `mc_mem_W`, `mc_middle_mem`: the two torus weights of the PBW monomials. The `j`-th
  coefficient of `x^a y^b` has weight `(a − j, j − b)`, so the middle coefficient of `x^l y^l`
  is a polynomial in `ζ = βγ`, for every `l`.
* `W_le`, `mc_entry`: every weight piece is one PBW monomial times a polynomial in `ζ`. So the
  `j`-th coefficient of `x^a y^b` is `pbwMono (a − j, (j − b)⁺, (b − j)⁺) · P(ζ)`, every entry.
* `mcX_eq`, `mc_eq`, `mc_eq_pbw`: **every entry in closed form.** The first row is
  `t_{a0,j} = [a, j]_{q⁻²} α^{a−j} β^j`; every row is the double q-binomial sum
  `t_{ab,j} = Σ_{i+l=j} q^{−i(b−l)} [a, i]_{q⁻²} [b, l]_{q⁻²} α^{a−i} β^i γ^{b−l} δ^l`; and normal
  ordering (`alpha_delta_pow`: `α^n δ^{s+n} = δ^s ∏_{r<n} (1 + q^{2(s+r)+1} ζ)`) gives
  `t_{ab,j} = pbwMono (a − j, (j − b)⁺, (b − j)⁺) · Pq(ζ)` with `Pq a b j` an explicit
  q-hypergeometric sum in Pochhammer form.
* `F_rec`, `mc_eq_F`: **every entry in power form.** `t_{ab,j} = pbwMono (a − j, (j − b)⁺,
  (b − j)⁺) · F(ζ)` with `F a b j = Σ_t cco a b j t · X^t`, where for `t ≤ n` (and `0` beyond)
  `cco a b j t = q^{m₀(M₀ − m₀) + t(2m₀ − t)} · gp`, `m₀ = min(b, j)`, `M₀ = max(b, j)`, and
  `gp = [b, m − t]·[a + b − m + t, a + b − j]` (`j ≤ a`, `m = min(b, j)`) or
  `gp = [a, m′ − t]·[a + b − m′ + t, j]` (`j > a`, `m′ = min(a, a + b − j)`), all Gaussian
  binomials in base `q⁻²`; the degree is `n = min(j, a, b, a + b − j)`. The proof is the row
  recursion `F(a, b+1, j+1) = q^{−(j+1)}(X or 1)F(a, b, j+1) + q^{|j−b|}((1 + qX) or 1)F(a, b, j)(q²X)`,
  read off from `γ`, `δ` moves on PBW monomials, plus one Gaussian identity per case (Pascal,
  symmetry and the trinomial revision `gs_rev`, `gs_bnd`). Written with the ratios of the
  Gaussian binomials, `F` is the little q-Jacobi polynomial with parameters
  `(q^{2|a−j|}, q^{2|j−b|})` in `ζ` (Koornwinder 1989; Masuda et al. 1991).
* `counit_mc`, `mc_middle_normalised`: `ε(t_{ab,j}) = [j = b]`, and over such a domain
  `p_l(0) ≠ 0` and `p_l(0) · mc l l l = p_l(ζ)`: the scalar is `1 / p_l(0)`.
* `ev_injective`, `mc_middle_eq_smul_jacobiPoly`: over a domain with `q²` not a root of unity,
  `b · mc l l l = c · p_l(ζ)` with `b ≠ 0`. Over a field the degree-`2l` zero-weight matrix
  coefficient is a scalar multiple of the little q-Jacobi polynomial `p_l(ζ)`, every `l`.
* Degrees `k ≤ 3`: `mc_deg1`, `mc_deg2` (all rows) and `mc_deg3_row` (the row of `x²y`)
  list the coefficients explicitly.

## Not established here

* The renaming of `F` into the `₂φ₁` notation of the little q-Jacobi polynomial is not stated
  as a separate theorem: that notation needs the inverse of `1 − q²`, which a general ring
  does not have.
* The `q`-Krawtchouk side (a twisted primitive on the degree-`N` plane) is treated separately.

Everything is algebraic. No empirical value enters any proof.
-/

namespace QOU.QuantumGroup.QuantumPlaneCoactionSpectrum

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 Finset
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
noncomputable def casimirOp (t : O) : O :=
  (((q : R) - qi) ^ 2 * qi) • Kinv q (lap q t) + (q : R) • K q t + qi • Kinv q t

/-- **The Casimir is diagonal by degree.** On every degree-`k` matrix coefficient,
`Ω t = (q^{k+1} + q^{-k-1}) t`. -/
theorem IsRow.casimirOp {k : ℕ} {c : ℕ → O} (hc : IsRow q k c) (j : ℕ) (hj : j ≤ k) :
    casimirOp (q := q) (c j) = ((q : R) ^ (k + 1) + qi ^ (k + 1)) • c j := by
  obtain ⟨n, rfl⟩ : ∃ n, k = j + n := ⟨k - j, by omega⟩
  have hq := q_mul_qi' q
  simp only [QuantumPlaneCoactionSpectrum.casimirOp]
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

/-! ## The coaction on the quantum plane

Ring-first form, with no tensor product: take any `R`-algebra `B`, an algebra map
`φ : O_q(SU(2)) → B`, and `x, y ∈ B` with `x y = q y x` that commute with the image of `φ`.
The classical coaction is the case `B = O_q(SU(2)) ⊗ O_q(ℂ²)`, `φ g = g ⊗ 1`, `x = 1 ⊗ x`,
`y = 1 ⊗ y`. -/

section Coaction

local notation "P" => QPlane R (q : R)

/-- `x` and `y` of the quantum plane `x y = q y x`. -/
noncomputable abbrev px : P := gen (q : R) 0
noncomputable abbrev py : P := gen (q : R) 1

theorem px_py : px q * py q = (q : R) • (py q * px q) := gen_rel (q : R)

variable {B : Type*} [Ring B] [Algebra R B] (ψ : OqSU2 R q →ₐ[R] B) {x y : B}

/-- `y x = q⁻¹ x y`. -/
theorem yx_of (hxy : x * y = (q : R) • (y * x)) : y * x = qi • (x * y) := by
  have h : qi * (q : R) = 1 := by simp
  rw [hxy, smul_smul, h, one_smul]

/-- `yʲ x = q⁻ʲ x yʲ`. -/
theorem y_pow_x (hxy : x * y = (q : R) • (y * x)) (j : ℕ) :
    y ^ j * x = qi ^ j • (x * y ^ j) := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [pow_succ, mul_assoc, yx_of q hxy, mul_smul_comm, ← mul_assoc, ih, smul_mul_assoc,
      smul_smul, mul_assoc, ← pow_succ, pow_succ qi j, mul_comm qi (qi ^ j)]

/-- The image of `x`: `α x + β y`. -/
noncomputable def cU (x y : B) : B := ψ (α q) * x + ψ (β q) * y

/-- The image of `y`: `γ x + δ y`. -/
noncomputable def cV (x y : B) : B := ψ (γ q) * x + ψ (δ q) * y

theorem pull (a b : O) (m m' : B) (hc : Commute (ψ b) m) :
    ψ a * m * (ψ b * m') = ψ (a * b) * (m * m') := by
  rw [mul_assoc, ← mul_assoc m, ← hc.eq, mul_assoc, ← mul_assoc, ← map_mul]

variable (hxy : x * y = (q : R) • (y * x)) (hx : ∀ g, Commute (ψ g) x)
  (hy : ∀ g, Commute (ψ g) y)
include hxy hx hy

/-- **The coaction respects the quantum-plane relation**: `U V = q V U`. -/
theorem coact_rel : cU q ψ x y * cV q ψ x y = (q : R) • (cV q ψ x y * cU q ψ x y) := by
  have hq : (q : R) * qi = 1 := q_mul_qi' q
  have hdr : δ q * α q = 1 + qi • (β q * γ q) := by
    rw [← rel_det_right q]; abel
  have hdl : α q * δ q = 1 + (q : R) • (β q * γ q) := by
    rw [← rel_det_left q]; abel
  simp only [cU, cV, mul_add, add_mul]
  rw [pull q ψ _ _ _ _ (hx _), pull q ψ _ _ _ _ (hx _), pull q ψ _ _ _ _ (hy _),
    pull q ψ _ _ _ _ (hy _), pull q ψ _ _ _ _ (hx _), pull q ψ _ _ _ _ (hx _),
    pull q ψ _ _ _ _ (hy _), pull q ψ _ _ _ _ (hy _)]
  rw [hxy, rel_ag, rel_bd, ← rel_bg, hdr, hdl]
  simp only [map_add, map_smul, map_one, add_mul, one_mul, smul_mul_assoc, mul_smul_comm,
    smul_add, smul_smul]
  linear_combination (norm := module) hq.symm • (ψ (β q * γ q) * (y * x))

/-- **The quantum plane coacts**: `x ↦ U`, `y ↦ V` as an algebra map `O_q(ℂ²) → B`. -/
noncomputable def coact : P →ₐ[R] B :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R
    (fun i : Fin 2 => if i = 0 then cU q ψ x y else cV q ψ x y),
    fun a b h => by
      cases h
      simp only [map_mul, map_smul, FreeAlgebra.lift_ι_apply, if_pos rfl,
        show ((1 : Fin 2) = 0) = False from by decide, if_false]
      exact coact_rel q ψ hxy hx hy⟩

theorem coact_px : coact q ψ hxy hx hy (px q) = cU q ψ x y := by
  simp [coact, px, QuantumPlaneFrobenius.gen]

theorem coact_py : coact q ψ hxy hx hy (py q) = cV q ψ x y := by
  simp [coact, py, QuantumPlaneFrobenius.gen]

omit hxy hx hy in
/-- `Σ_{j ≤ k} ψ(c_j) x^{k-j} y^j`. -/
noncomputable def rowSum (x y : B) (c : ℕ → O) (k : ℕ) : B :=
  ∑ j ∈ range (k + 1), ψ (c j) * (x ^ (k - j) * y ^ j)

/-- Right multiplication by `u x + v y` is `newRow`. -/
theorem rowSum_mul {c : ℕ → O} {k : ℕ} (hv : ∀ j, k < j → c j = 0) (u v : O) :
    rowSum q ψ x y c k * (ψ u * x + ψ v * y) = rowSum q ψ x y (newRow q c u v) (k + 1) := by
  have hcm : ∀ (g : O) (a b : ℕ), Commute (ψ g) (x ^ a * y ^ b) := fun g a b =>
    ((hx g).pow_right a).mul_right ((hy g).pow_right b)
  unfold rowSum
  rw [sum_mul]
  simp only [mul_add, sum_add_distrib]
  -- the `x` part
  have hX : ∀ j ∈ range (k + 1), ψ (c j) * (x ^ (k - j) * y ^ j) * (ψ u * x) =
      ψ (qi ^ j • (c j * u)) * (x ^ (k + 1 - j) * y ^ j) := by
    intro j hj
    have hjk : k + 1 - j = k - j + 1 := by have := mem_range.mp hj; omega
    rw [pull q ψ _ _ _ _ (hcm u _ _), mul_assoc (x ^ (k - j)), y_pow_x q hxy, mul_smul_comm,
      ← mul_assoc, ← pow_succ, hjk, map_smul, mul_smul_comm, smul_mul_assoc]
  rw [sum_congr rfl hX]
  -- the `y` part
  have hY : ∀ j ∈ range (k + 1), ψ (c j) * (x ^ (k - j) * y ^ j) * (ψ v * y) =
      ψ (c j * v) * (x ^ (k + 1 - (j + 1)) * y ^ (j + 1)) := by
    intro j _
    rw [pull q ψ _ _ _ _ (hcm v _ _), mul_assoc (x ^ (k - j)), ← pow_succ, Nat.add_sub_add_right]
  rw [sum_congr rfl hY]
  rw [sum_range_succ' _ (k + 1)]
  simp only [newRow_succ, newRow_zero, map_add, add_mul, sum_add_distrib]
  rw [Finset.sum_range_succ' (fun j => ψ (qi ^ j • (c j * u)) * (x ^ (k + 1 - j) * y ^ j)),
    Finset.sum_range_succ (fun j => ψ (qi ^ (j + 1) • (c (j + 1) * u)) *
      (x ^ (k + 1 - (j + 1)) * y ^ (j + 1))) k, hv (k + 1) (by omega)]
  simp only [zero_mul, smul_zero, map_zero, add_zero, pow_zero, one_smul]
  abel

omit hxy hx hy in
theorem rowSum_base : rowSum q ψ x y (baseRow q) 0 = 1 := by
  simp [rowSum, baseRow]

/-- **The matrix coefficients of the coaction.**
`coact (x^a y^b) = Σ_{j ≤ a+b} ψ(mc a b j) x^{a+b-j} y^j`. -/
theorem coact_monomial (a b : ℕ) :
    coact q ψ hxy hx hy (px q ^ a * py q ^ b) = rowSum q ψ x y (mc (q := q) a b) (a + b) := by
  induction b with
  | zero =>
    rw [pow_zero, mul_one, add_zero]
    induction a with
    | zero => rw [pow_zero, map_one]; exact (rowSum_base q ψ).symm
    | succ a ih =>
      rw [pow_succ, map_mul, ih, coact_px, cU]
      exact rowSum_mul q ψ hxy hx hy (mcX_isRow a).vanish _ _
  | succ b ih =>
    rw [pow_succ, ← mul_assoc, map_mul, ih, coact_py, cV, ← add_assoc]
    exact rowSum_mul q ψ hxy hx hy (mc_isRow a b).vanish _ _

end Coaction

/-! ## The two torus weights: the middle coefficient lies in `R[ζ]`

`W e₁ e₂` is the span of the PBW monomials `α^n β^s γ^t` (`n ≥ 0`) and `δ^{-n} β^s γ^t`
(`n < 0`) with `n = e₁` and `s − t = e₂`. Right multiplication by `α, β, γ, δ` shifts the
weight by `(1,0), (0,1), (0,−1), (−1,0)`. The row of `x^a y^b` has its `j`-th entry in
`W (a − j) (j − b)`, so the middle entry of `x^l y^l` lies in `W 0 0`, which is spanned by
`β^s γ^s = ζ^s`. -/

section Weight

open Polynomial

/-- `InW q e₁ e₂ x`: `x` is an `R`-combination of PBW monomials of weight `(e₁, e₂)`. -/
inductive InW (q : Rˣ) (e₁ e₂ : ℤ) : OqSU2 R q → Prop
  | zero : InW q e₁ e₂ 0
  | add {x y : OqSU2 R q} : InW q e₁ e₂ x → InW q e₁ e₂ y → InW q e₁ e₂ (x + y)
  | smul (r : R) {x : OqSU2 R q} : InW q e₁ e₂ x → InW q e₁ e₂ (r • x)
  | mono (i : MonoIdx) : i.1 = e₁ → (i.2.1 : ℤ) - i.2.2 = e₂ → InW q e₁ e₂ (pbwMono q i)

theorem monoA_mem_W (n s t : ℕ) : InW q n ((s : ℤ) - t) (monoA q n s t) := by
  have h := InW.mono (q := q) ((n : ℤ), s, t) rfl rfl
  rwa [pbwMono_nat] at h

theorem monoD_mem_W (n s t : ℕ) : InW q (-(n : ℤ)) ((s : ℤ) - t) (monoD q n s t) := by
  have h := InW.mono (q := q) (-(n : ℤ), s, t) rfl rfl
  rwa [pbwMono_neg_nat] at h

theorem mem_W_of_eq {e₁ e₂ f₁ f₂ : ℤ} {x : O} (hx : InW q e₁ e₂ x) (h₁ : e₁ = f₁)
    (h₂ : e₂ = f₂) : InW q f₁ f₂ x := by
  subst h₁; subst h₂; exact hx

/-- Right multiplication by `g` shifts weights once it shifts every monomial. -/
theorem mul_mem_W_of {g : O} {d₁ d₂ : ℤ}
    (hA : ∀ n s t : ℕ, InW q ((n : ℤ) + d₁) ((s : ℤ) - t + d₂) (monoA q n s t * g))
    (hD : ∀ n s t : ℕ, InW q (-(n : ℤ) + d₁) ((s : ℤ) - t + d₂) (monoD q n s t * g))
    {e₁ e₂ : ℤ} {x : O} (hx : InW q e₁ e₂ x) : InW q (e₁ + d₁) (e₂ + d₂) (x * g) := by
  induction hx with
  | zero => rw [zero_mul]; exact InW.zero
  | add _ _ ihx ihy => rw [add_mul]; exact InW.add ihx ihy
  | smul r _ ih => rw [smul_mul_assoc]; exact InW.smul r ih
  | mono i ha hst =>
    obtain ⟨a, s, t⟩ := i
    simp only at ha hst
    subst ha; subst hst
    rcases le_or_gt 0 a with h0 | h0
    · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le h0
      rw [pbwMono_nat]; exact hA n s t
    · obtain ⟨n, hn⟩ := Int.exists_eq_neg_ofNat h0.le
      subst hn
      rw [pbwMono_neg_nat]; exact hD n s t

theorem monoY_mul_beta (s t : ℕ) : monoY q s t * β q = monoY (R := R) q (s + 1) t := by
  have h := skew_pow_left (gamma_beta_skew (R := R) q) t
  rw [one_pow, one_smul] at h
  simp only [monoY]
  rw [mul_assoc, h, ← mul_assoc, ← pow_succ]

theorem monoY_mul_gamma (s t : ℕ) : monoY q s t * γ q = monoY (R := R) q s (t + 1) := by
  simp only [monoY]
  rw [mul_assoc, ← pow_succ]

theorem monoY_mul_alpha (s t : ℕ) :
    monoY q s t * α q = (qi ^ t * qi ^ s) • (α q * monoY (R := R) q s t) := by
  simp only [monoY]
  rw [mul_assoc, skew_pow_left (gamma_alpha_skew (R := R) q) t, mul_smul_comm,
    ← mul_assoc, skew_pow_left (beta_alpha_skew (R := R) q) s, smul_mul_assoc, smul_smul,
    mul_assoc]

theorem monoY_mul_delta (s t : ℕ) :
    monoY q s t * δ q = (((q : R)) ^ t * (q : R) ^ s) • (δ q * monoY (R := R) q s t) := by
  simp only [monoY]
  rw [mul_assoc, skew_pow_left (rel_gd (R := R) q) t, mul_smul_comm,
    ← mul_assoc, skew_pow_left (rel_bd (R := R) q) s, smul_mul_assoc, smul_smul,
    mul_assoc]

theorem mul_beta_mem {e₁ e₂ : ℤ} {x : O} (hx : InW q e₁ e₂ x) :
    InW q e₁ (e₂ + 1) (x * β q) := by
  have := mul_mem_W_of (g := β q) (d₁ := 0) (d₂ := 1) q
    (fun n s t => by
      rw [monoA, mul_assoc, monoY_mul_beta, ← monoA]
      exact mem_W_of_eq q (monoA_mem_W q n (s + 1) t) (by omega) (by omega))
    (fun n s t => by
      rw [monoD, mul_assoc, monoY_mul_beta, ← monoD]
      exact mem_W_of_eq q (monoD_mem_W q n (s + 1) t) (by omega) (by omega)) hx
  simpa using this

theorem mul_gamma_mem {e₁ e₂ : ℤ} {x : O} (hx : InW q e₁ e₂ x) :
    InW q e₁ (e₂ - 1) (x * γ q) := by
  have := mul_mem_W_of (g := γ q) (d₁ := 0) (d₂ := -1) q
    (fun n s t => by
      rw [monoA, mul_assoc, monoY_mul_gamma, ← monoA]
      exact mem_W_of_eq q (monoA_mem_W q n s (t + 1)) (by omega) (by omega))
    (fun n s t => by
      rw [monoD, mul_assoc, monoY_mul_gamma, ← monoD]
      exact mem_W_of_eq q (monoD_mem_W q n s (t + 1)) (by omega) (by omega)) hx
  simpa [sub_eq_add_neg] using this

theorem mul_alpha_mem {e₁ e₂ : ℤ} {x : O} (hx : InW q e₁ e₂ x) :
    InW q (e₁ + 1) e₂ (x * α q) := by
  have := mul_mem_W_of (g := α q) (d₁ := 1) (d₂ := 0) q
    (fun n s t => by
      rw [monoA, mul_assoc, monoY_mul_alpha, mul_smul_comm, ← mul_assoc, ← pow_succ, ← monoA]
      exact InW.smul _
        (mem_W_of_eq q (monoA_mem_W q (n + 1) s t) (by omega) (by omega)))
    (fun n s t => by
      rw [monoD, mul_assoc, monoY_mul_alpha, mul_smul_comm]
      refine InW.smul _ ?_
      rcases n with _ | m
      · rw [pow_zero, one_mul, ← monoA_zero, alpha_mul_monoA]
        exact mem_W_of_eq q (monoA_mem_W q 1 s t) (by omega) (by omega)
      · have hdr : δ q * α q = 1 + qi • (β (R := R) q * γ q) := by
          rw [← rel_det_right q]; abel
        rw [← mul_assoc, pow_succ, mul_assoc (δ q ^ m), hdr, mul_add, mul_one, add_mul,
          mul_smul_comm, smul_mul_assoc, mul_assoc, betaGamma_mul_monoY, ← monoD, ← monoD]
        refine InW.add ?_ (InW.smul _ ?_)
        · exact mem_W_of_eq q (monoD_mem_W q m s t) (by omega) (by omega)
        · exact mem_W_of_eq q (monoD_mem_W q m (s + 1) (t + 1)) (by omega)
            (by omega)) hx
  simpa using this

theorem mul_delta_mem {e₁ e₂ : ℤ} {x : O} (hx : InW q e₁ e₂ x) :
    InW q (e₁ - 1) e₂ (x * δ q) := by
  have := mul_mem_W_of (g := δ q) (d₁ := -1) (d₂ := 0) q
    (fun n s t => by
      rw [monoA, mul_assoc, monoY_mul_delta, mul_smul_comm]
      refine InW.smul _ ?_
      rcases n with _ | m
      · rw [pow_zero, one_mul, ← monoD_zero, delta_mul_monoD]
        exact mem_W_of_eq q (monoD_mem_W q 1 s t) (by omega) (by omega)
      · have hdl : α q * δ q = 1 + (q : R) • (β (R := R) q * γ q) := by
          rw [← rel_det_left q]; abel
        rw [← mul_assoc, pow_succ, mul_assoc (α q ^ m), hdl, mul_add, mul_one, add_mul,
          mul_smul_comm, smul_mul_assoc, mul_assoc, betaGamma_mul_monoY, ← monoA, ← monoA]
        refine InW.add ?_ (InW.smul _ ?_)
        · exact mem_W_of_eq q (monoA_mem_W q m s t) (by omega) (by omega)
        · exact mem_W_of_eq q (monoA_mem_W q m (s + 1) (t + 1)) (by omega)
            (by omega))
    (fun n s t => by
      rw [monoD, mul_assoc, monoY_mul_delta, mul_smul_comm, ← mul_assoc, ← pow_succ, ← monoD]
      exact InW.smul _
        (mem_W_of_eq q (monoD_mem_W q (n + 1) s t) (by omega) (by omega))) hx
  simpa [sub_eq_add_neg] using this

/-- **Weights of the rows.** The `j`-th coefficient of `x^a y^b` has weight `(a − j, j − b)`. -/
theorem mcX_mem_W (a j : ℕ) : InW q ((a : ℤ) - j) (j : ℤ) (mcX (q := q) a j) := by
  induction a generalizing j with
  | zero =>
    rcases j with _ | j
    · simp only [mcX, baseRow]
      rw [← pbwMono_zero q]
      exact InW.mono (0, 0, 0) rfl rfl
    · simpa [mcX, baseRow] using (InW.zero : InW q (-1 + -(j : ℤ)) ((j : ℤ) + 1) 0)
  | succ a ih =>
    rcases j with _ | j
    · simp only [mcX, newRow_zero]
      exact mem_W_of_eq q (mul_alpha_mem q (ih 0)) (by omega) (by simp)
    · simp only [mcX, newRow_succ]
      refine InW.add (InW.smul _ ?_) ?_
      · exact mem_W_of_eq q (mul_alpha_mem q (ih (j + 1))) (by omega) rfl
      · exact mem_W_of_eq q (mul_beta_mem q (ih j)) (by omega) (by omega)

theorem mc_mem_W (a b j : ℕ) : InW q ((a : ℤ) - j) ((j : ℤ) - b) (mc (q := q) a b j) := by
  induction b generalizing j with
  | zero => simpa [mc] using mcX_mem_W q a j
  | succ b ih =>
    rcases j with _ | j
    · simp only [mc, newRow_zero]
      exact mem_W_of_eq q (mul_gamma_mem q (ih 0)) rfl (by omega)
    · simp only [mc, newRow_succ]
      refine InW.add (InW.smul _ ?_) ?_
      · exact mem_W_of_eq q (mul_gamma_mem q (ih (j + 1))) rfl (by omega)
      · exact mem_W_of_eq q (mul_delta_mem q (ih j)) (by omega) (by omega)

theorem monoY_diag (s : ℕ) : monoY q s s = zetaB (R := R) q ^ s := by
  rw [monoY, zetaB, Commute.mul_pow (show Commute (β (R := R) q) (γ q) from rel_bg q) s]
/-- The weight-`(0,0)` combinations are the polynomials in `ζ`. -/
theorem W_zero_le {x : O} (hx : InW q 0 0 x) : ∃ P : R[X], Polynomial.aeval (zetaB q) P = x := by
  induction hx with
  | zero => exact ⟨0, map_zero _⟩
  | add _ _ ihx ihy =>
    obtain ⟨P, hP⟩ := ihx; obtain ⟨Q, hQ⟩ := ihy
    exact ⟨P + Q, by rw [map_add, hP, hQ]⟩
  | smul r _ ih =>
    obtain ⟨P, hP⟩ := ih
    exact ⟨r • P, by rw [map_smul, hP]⟩
  | mono i ha hst =>
    obtain ⟨a, s, t⟩ := i
    simp only at ha hst
    subst ha
    obtain rfl : s = t := by omega
    refine ⟨X ^ s, ?_⟩
    rw [map_pow, aeval_X, ← monoY_diag, ← monoA_zero]
    simpa using (pbwMono_nat q 0 s s).symm

/-- **The middle coefficient is a polynomial in `ζ`, for every `l`.** -/
theorem mc_middle_mem (l : ℕ) :
    ∃ P : R[X], Polynomial.aeval (zetaB q) P = mc (q := q) l l l := by
  exact W_zero_le q (mem_W_of_eq q (mc_mem_W q l l l) (by omega) (by omega))

theorem monoY_add_diag (b c m : ℕ) :
    monoY q (b + m) (c + m) = monoY (R := R) q b c * zetaB q ^ m := by
  have hc : Commute (β (R := R) q ^ m) (γ q ^ c) :=
    (show Commute (β (R := R) q) (γ q) from rel_bg q).pow_pow m c
  rw [← monoY_diag, monoY, monoY, monoY, pow_add, pow_add, mul_assoc, ← mul_assoc (β q ^ m),
    hc.eq]
  simp only [mul_assoc]

theorem pbwMono_add_diag (a : ℤ) (b c m : ℕ) :
    pbwMono q (a, b + m, c + m) = pbwMono (R := R) q (a, b, c) * zetaB q ^ m := by
  unfold pbwMono
  split_ifs <;> simp only [monoA, monoD, monoY_add_diag, mul_assoc]

/-- **Every weight piece is a monomial times a polynomial in `ζ`.** -/
theorem W_le {e₁ e₂ : ℤ} {x : OqSU2 R q} (hx : InW q e₁ e₂ x) :
    ∃ P : R[X], pbwMono q (e₁, e₂.toNat, (-e₂).toNat) * Polynomial.aeval (zetaB q) P = x := by
  induction hx with
  | zero => exact ⟨0, by simp⟩
  | add _ _ ihx ihy =>
    obtain ⟨P, hP⟩ := ihx; obtain ⟨Q, hQ⟩ := ihy
    exact ⟨P + Q, by rw [map_add, mul_add, hP, hQ]⟩
  | smul r _ ih =>
    obtain ⟨P, hP⟩ := ih
    exact ⟨r • P, by rw [map_smul, mul_smul_comm, hP]⟩
  | mono i ha hst =>
    obtain ⟨a, s, t⟩ := i
    simp only at ha hst
    subst ha
    refine ⟨X ^ min s t, ?_⟩
    rw [map_pow, aeval_X, ← pbwMono_add_diag]
    subst hst
    congr 2
    exact Prod.ext (by simp only; omega) (by simp only; omega)

/-- **General entries.** The `j`-th coefficient of `x^a y^b` is the PBW monomial of weight
`(a − j, j − b)` times a polynomial in `ζ = βγ`. -/
theorem mc_entry (a b j : ℕ) :
    ∃ P : R[X], pbwMono q ((a : ℤ) - j, ((j : ℤ) - b).toNat, ((b : ℤ) - j).toNat) *
      Polynomial.aeval (zetaB q) P = mc (q := q) a b j := by
  obtain ⟨P, hP⟩ := W_le q (mc_mem_W q a b j)
  exact ⟨P, by rw [← hP, neg_sub]⟩

end Weight

/-! ## The counit of the rows

The counit `ε` (`α, δ ↦ 1`, `β, γ ↦ 0`) of `O_q(SU(2))` picks out the identity: the `j`-th
coefficient of `x^a y^b` has counit `1` if `j = b` and `0` otherwise. In particular the middle
coefficient has counit `1`, which fixes the normalisation of the little q-Jacobi polynomial. -/

section Counit

open Polynomial

private theorem cα : counit q (α q) = 1 := by simp [counit, diagCharAlgHom]
private theorem cβ : counit q (β q) = 0 := by simp [counit, diagCharAlgHom]
private theorem cγ : counit q (γ q) = 0 := by simp [counit, diagCharAlgHom]
private theorem cδ : counit q (δ q) = 1 := by simp [counit, diagCharAlgHom]

theorem counit_mcX (a j : ℕ) :
    counit q (mcX (q := q) a j) = if j = 0 then 1 else 0 := by
  induction a generalizing j with
  | zero => rcases j with _ | j <;> simp [mcX, baseRow]
  | succ a ih =>
    rcases j with _ | j
    · simp [mcX, newRow_zero, ih, cα, cβ]
    · simp [mcX, newRow_succ, ih, cα, cβ]

theorem counit_mc (a b j : ℕ) :
    counit q (mc (q := q) a b j) = if j = b then 1 else 0 := by
  induction b generalizing j with
  | zero => simpa [mc] using counit_mcX q a j
  | succ b ih =>
    rcases j with _ | j
    · simp [mc, newRow_zero, cγ]
    · simp [mc, newRow_succ, ih, cγ, cδ]

theorem counit_mc_middle (l : ℕ) : counit q (mc (q := q) l l l) = 1 := by
  simp [counit_mc]

/-- `ε(P(ζ)) = P(0)`. -/
theorem counit_aeval_zetaB (P : R[X]) : counit q (aeval (zetaB q) P) = P.coeff 0 := by
  rw [← aeval_algHom_apply, coeff_zero_eq_eval_zero]
  simp [zetaB, cβ]

end Counit

/-! ## Every matrix coefficient in closed form

Expanding `(αx + βy)^a (γx + δy)^b` row by row gives a double q-binomial sum of ordered
monomials `α^{a−i} β^i γ^{b−l} δ^l` (`mc_eq`). Normal ordering with
`α^n δ^{s+n} = δ^s ∏_{r<n} (1 + q^{2(s+r)+1} ζ)` (`alpha_delta_pow`) turns every term into the PBW
monomial of weight `(a − j, j − b)` times a polynomial in `ζ` (`om_term`), so
`t_{ab,j} = pbwMono · Pq(ζ)` with an explicit q-hypergeometric sum `Pq` in Pochhammer form
(`mc_eq_pbw`). -/

section Gauss
variable {S : Type*} [CommRing S]

/-- Gaussian binomial in base `Q`, by the Pascal rule
`[a+1, j+1] = Q^{j+1} [a, j+1] + [a, j]`. -/
def gs (Q : S) : ℕ → ℕ → S
  | _, 0 => 1
  | 0, _ + 1 => 0
  | a + 1, j + 1 => Q ^ (j + 1) * gs Q a (j + 1) + gs Q a j

theorem gs_zero_right (Q : S) (a : ℕ) : gs Q a 0 = 1 := by cases a <;> simp [gs]
theorem gs_zero_succ (Q : S) (j : ℕ) : gs Q 0 (j + 1) = 0 := by simp [gs]
theorem gs_succ (Q : S) (a j : ℕ) :
    gs Q (a + 1) (j + 1) = Q ^ (j + 1) * gs Q a (j + 1) + gs Q a j := by simp [gs]

theorem gs_gt (Q : S) : ∀ a j, a < j → gs Q a j = 0
  | 0, j + 1, _ => gs_zero_succ Q j
  | a + 1, j + 1, h => by
    rw [gs_succ, gs_gt Q a (j + 1) (by omega), gs_gt Q a j (by omega)]; ring
end Gauss


/-- **The first row in closed form**: `t_{a0, j} = [a choose j]_{q⁻²} α^{a−j} β^j`. -/
theorem mcX_eq (a j : ℕ) :
    mcX (q := q) a j = gs (qi * qi) a j • (α q ^ (a - j) * β q ^ j) := by
  induction a generalizing j with
  | zero =>
    rcases j with _ | j
    · simp [mcX, baseRow, gs_zero_right]
    · simp [mcX, baseRow, gs_zero_succ]
  | succ a ih =>
    rcases j with _ | j
    · simp only [mcX, newRow_zero, ih, gs_zero_right, one_smul, Nat.sub_zero, pow_zero,
        mul_one, pow_succ]
    · simp only [mcX, newRow_succ] at *
      rw [ih, ih, gs_succ]
      rcases Nat.lt_or_ge a (j + 1) with h | h
      · rw [gs_gt _ a (j + 1) h]
        rcases Nat.lt_or_ge a j with h' | h'
        · rw [gs_gt _ a j h']; simp
        · obtain rfl : j = a := by omega
          simp [pow_succ]
      · obtain ⟨m, rfl⟩ : ∃ m, a = j + 1 + m := ⟨a - (j + 1), by omega⟩
        rw [show j + 1 + m - (j + 1) = m by omega, show j + 1 + m + 1 - (j + 1) = m + 1 by omega,
          show j + 1 + m - j = m + 1 by omega]
        rw [smul_mul_assoc, mul_assoc, skew_pow_left (beta_alpha_skew (R := R) q),
          mul_smul_comm, ← mul_assoc, ← pow_succ, smul_mul_assoc, mul_assoc, ← pow_succ]
        simp only [smul_smul, ← add_smul]
        congr 1
        rw [mul_pow]; ring


/-- The ordered monomial `α^{a−i} β^i γ^c δ^l`. -/
noncomputable def om (a i c l : ℕ) : O := α q ^ (a - i) * β q ^ i * γ q ^ c * δ q ^ l

theorem om_mul_gamma (a i c l : ℕ) : om q a i c l * γ q = qi ^ l • om q a i (c + 1) l := by
  have h : δ q * γ (R := R) q = qi • (γ q * δ q) := by
    rw [rel_gd, smul_smul]; simp
  simp only [om]
  rw [mul_assoc, skew_pow_left h, mul_smul_comm, ← mul_assoc, pow_succ (γ q) c]
  simp only [mul_assoc]

theorem om_mul_delta (a i c l : ℕ) : om q a i c l * δ q = om q a i c (l + 1) := by
  simp only [om, mul_assoc, ← pow_succ]

/-- The coefficient of `om a i (b−l) l` in `t_{ab, i+l}`. -/
def cf (a b i l : ℕ) : R := qi ^ (i * (b - l)) * gs (qi * qi) a i * gs (qi * qi) b l

/-- **Every row in closed form** (double q-binomial sum). -/
theorem mc_eq (a b j : ℕ) :
    mc (q := q) a b j = ∑ i ∈ range (j + 1), cf q a b i (j - i) • om q a i (b - (j - i)) (j - i) := by
  induction b generalizing j with
  | zero =>
    rw [sum_range_succ, sum_eq_zero]
    · simp [mc, mcX_eq, cf, om, gs_zero_right]
    · intro i hi
      rw [mem_range] at hi
      simp [cf, gs_gt _ 0 (j - i) (by omega)]
  | succ b ih =>
    rcases j with _ | j
    · simp only [mc, newRow_zero, ih, zero_add, range_one, sum_singleton, Nat.sub_self,
        smul_mul_assoc, om_mul_gamma, smul_smul, cf, gs_zero_right]
      congr 1
      · ring
    · simp only [mc, newRow_succ, ih, sum_mul, smul_sum, smul_mul_assoc, om_mul_gamma,
        om_mul_delta, smul_smul]
      rw [sum_range_succ _ (j + 1), sum_range_succ _ (j + 1), add_right_comm,
        ← sum_add_distrib]
      congr 1
      · refine sum_congr rfl fun i hi => ?_
        rw [mem_range] at hi
        obtain ⟨l, hl⟩ : ∃ l, j - i = l := ⟨_, rfl⟩
        rw [show j + 1 - i = l + 1 by omega, hl]
        rcases Nat.lt_or_ge b (l + 1) with hb | hb
        · rw [show b - (l + 1) = 0 by omega, show b + 1 - (l + 1) = b - l by omega]
          simp only [cf, gs_gt _ b (l + 1) hb, mul_zero, zero_mul, zero_smul, zero_add, gs_succ]
          rw [show b + 1 - (l + 1) = b - l by omega]
        · rw [show b - (l + 1) + 1 = b - l by omega, show b + 1 - (l + 1) = b - l by omega,
            ← add_smul]
          congr 1
          simp only [cf, gs_succ, show b + 1 - (l + 1) = b - l by omega]
          obtain ⟨n, rfl⟩ : ∃ n, b = l + 1 + n := ⟨b - (l + 1), by omega⟩
          obtain rfl : j = i + l := by omega
          rw [show l + 1 + n - (l + 1) = n by omega, show l + 1 + n - l = n + 1 by omega]
          ring
      · simp [cf, gs_zero_right]
        congr 1; ring


open Polynomial in
theorem aeval_zeta_commute {y : O} (h : Commute (zetaB q) y) (P : R[X]) :
    Commute (aeval (zetaB q) P) y := by
  induction P using Polynomial.induction_on' with
  | add p r hp hr => rw [map_add]; exact hp.add_left hr
  | monomial n a =>
    rw [aeval_monomial]
    exact (Algebra.commute_algebraMap_left a y).mul_left (h.pow_left n)

theorem zeta_commute_monoY (i c : ℕ) : Commute (zetaB q) (monoY (R := R) q i c) := by
  have hbg : Commute (β (R := R) q) (γ q) := rel_bg q
  unfold zetaB monoY
  exact (((Commute.refl _).pow_right i).mul_right (hbg.pow_right c)).mul_left
    ((hbg.symm.pow_right i).mul_right ((Commute.refl _).pow_right c))

theorem zeta_delta_pow' (n : ℕ) : zetaB q * δ q ^ n = ((q : R) * q) ^ n • (δ q ^ n * zetaB (R := R) q) := by
  apply skew_pow_right
  have := monoY_mul_delta (R := R) q 1 1
  rw [monoY_diag (R := R) q 1, pow_one] at this
  rw [this, pow_one]

theorem alpha_delta_succ (n : ℕ) :
    α q * δ q ^ (n + 1) = δ q ^ n * (1 + (q : R) ^ (2 * n + 1) • zetaB (R := R) q) := by
  rw [pow_succ', ← mul_assoc, alpha_delta, add_mul, one_mul, smul_mul_assoc, zeta_delta_pow',
    smul_smul, mul_add, mul_one, mul_smul_comm]
  congr 2; ring

open Polynomial in
/-- `∏_{r<n} (1 + q^{2(s+r)+1} X)`. -/
noncomputable def poch (s n : ℕ) : R[X] := ∏ r ∈ range n, (1 + C ((q : R) ^ (2 * (s + r) + 1)) * X)

open Polynomial in
theorem alpha_delta_pow (s n : ℕ) :
    α q ^ n * δ q ^ (s + n) = δ q ^ s * aeval (zetaB q) (poch q s n) := by
  induction n with
  | zero => simp [poch]
  | succ n ih =>
    rw [pow_succ, mul_assoc, show s + (n + 1) = (s + n) + 1 by omega, alpha_delta_succ,
      ← mul_assoc, ih]
    simp only [poch, prod_range_succ, map_mul, mul_assoc]
    congr 2
    simp [Algebra.smul_def]

open Polynomial in
/-- **Normal ordering** of `α^m β^i γ^c δ^l`. -/
theorem om_normal (m i c l : ℕ) :
    α q ^ m * β q ^ i * γ q ^ c * δ q ^ l =
      ((q : R) ^ ((c + i) * l)) • (α q ^ (m - min m l) * δ q ^ (l - min m l) * monoY q i c *
        aeval (zetaB q) (poch q (l - min m l) (min m l))) := by
  have hY : monoY q i c * δ q ^ l = ((q : R) ^ ((c + i) * l)) • (δ q ^ l * monoY (R := R) q i c) := by
    rw [skew_pow_right (monoY_mul_delta (R := R) q i c), ← pow_add, ← pow_mul]
  have hA : α q ^ m * δ q ^ l = α q ^ (m - min m l) * (δ q ^ (l - min m l) *
      aeval (zetaB q) (poch q (l - min m l) (min m l))) := by
    rw [← alpha_delta_pow, ← mul_assoc, ← pow_add, Nat.sub_add_cancel (min_le_left _ _),
      Nat.sub_add_cancel (min_le_right _ _)]
  rw [mul_assoc (α q ^ m), show β q ^ i * γ q ^ c = monoY (R := R) q i c from rfl, mul_assoc, hY, mul_smul_comm, ← mul_assoc, hA]
  congr 1
  simp only [mul_assoc]
  rw [(aeval_zeta_commute q (zeta_commute_monoY q i c) _).eq]


theorem pbwMono_split (m l i c : ℕ) :
    pbwMono q ((m : ℤ) - l, i, c) = α q ^ (m - min m l) * δ q ^ (l - min m l) * monoY (R := R) q i c := by
  rcases le_total l m with h | h
  · rw [min_eq_right h, Nat.sub_self, pow_zero, mul_one,
      show (m : ℤ) - l = ((m - l : ℕ) : ℤ) by omega, pbwMono_nat, monoA]
  · rw [min_eq_left h, Nat.sub_self, pow_zero, one_mul,
      show (m : ℤ) - l = -((l - m : ℕ) : ℤ) by omega, pbwMono_neg_nat, monoD]

open Polynomial in
/-- One term of the double sum as a PBW monomial times a polynomial in `ζ`. -/
theorem om_term (i m c l : ℕ) :
    om q (i + m) i c l = ((q : R) ^ ((c + i) * l)) •
      (pbwMono q ((m : ℤ) - l, i - min i c, c - min i c) *
        aeval (zetaB q) (X ^ min i c * poch q (l - min m l) (min m l))) := by
  rw [om, show i + m - i = m by omega, om_normal]
  congr 1
  have h := pbwMono_add_diag (R := R) q ((m : ℤ) - l) (i - min i c) (c - min i c) (min i c)
  rw [Nat.sub_add_cancel (min_le_left _ _), Nat.sub_add_cancel (min_le_right _ _)] at h
  rw [map_mul, map_pow, aeval_X, ← mul_assoc, ← h, pbwMono_split]

open Polynomial in
/-- The polynomial of `t_{ab,j}` in closed form (a q-hypergeometric sum in Pochhammer form). -/
noncomputable def Pq (a b j : ℕ) : R[X] :=
  ∑ i ∈ range (j + 1), C (cf q a b i (j - i) * (q : R) ^ ((b - (j - i) + i) * (j - i))) *
    (X ^ min i (b - (j - i)) * poch q ((j - i) - min (a - i) (j - i)) (min (a - i) (j - i)))

open Polynomial in
/-- **Every matrix coefficient in closed form**: `t_{ab,j} = (PBW monomial of weight
`(a − j, j − b)`) · P_{abj}(ζ)` with the explicit `P_{abj} = Pq a b j`. -/
theorem mc_eq_pbw (a b j : ℕ) :
    mc (q := q) a b j = pbwMono q ((a : ℤ) - j, ((j : ℤ) - b).toNat, ((b : ℤ) - j).toNat) *
      aeval (zetaB q) (Pq q a b j) := by
  rw [mc_eq, Pq, map_sum, mul_sum]
  refine sum_congr rfl fun i hi => ?_
  rw [mem_range] at hi
  rw [map_mul, aeval_C, ← Algebra.smul_def, mul_smul_comm, ← smul_smul]
  rcases Nat.lt_or_ge a i with ha | ha
  · simp [cf, gs_gt _ a i ha]
  rcases Nat.lt_or_ge b (j - i) with hb | hb
  · simp [cf, gs_gt _ b (j - i) hb]
  congr 1
  obtain ⟨m, rfl⟩ : ∃ m, a = i + m := ⟨a - i, by omega⟩
  obtain ⟨l, hl⟩ : ∃ l, j - i = l := ⟨_, rfl⟩
  obtain ⟨c, rfl⟩ : ∃ c, b = l + c := ⟨b - l, by omega⟩
  obtain rfl : j = i + l := by omega
  rw [hl, show l + c - l = c by omega, show i + m - i = m by omega, om_term]
  rw [show ((i + m : ℕ) : ℤ) - ((i + l : ℕ) : ℤ) = (m : ℤ) - l by push_cast; ring]
  rw [show (((i + l : ℕ) : ℤ) - ((l + c : ℕ) : ℤ)).toNat = i - min i c by omega,
    show (((l + c : ℕ) : ℤ) - ((i + l : ℕ) : ℤ)).toNat = c - min i c by omega]

section PowerForm

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 Finset

section Gauss2
variable {S : Type*} [CommRing S]

theorem gs_self (Q : S) : ∀ n, gs Q n n = 1
  | 0 => gs_zero_right Q 0
  | n + 1 => by rw [gs_succ, gs_gt Q n (n + 1) (by omega), gs_self Q n]; ring

theorem gs_pascal_eq (Q : S) : ∀ n k,
    Q ^ (k + 1) * gs Q n (k + 1) + gs Q n k = gs Q n (k + 1) + Q ^ (n - k) * gs Q n k
  | 0, 0 => by simp [gs_zero_right, gs_zero_succ]
  | 0, k + 1 => by simp [gs_zero_succ]
  | n + 1, 0 => by
    have I := gs_pascal_eq Q n 0
    rw [gs_succ Q n 0, gs_zero_right, gs_zero_right] at *
    rw [show n + 1 - 0 = n + 1 by omega]
    rw [show n - 0 = n by omega] at I
    linear_combination Q * I
  | n + 1, k + 1 => by
    rw [gs_succ Q n (k + 1), gs_succ Q n k]
    rcases Nat.lt_or_ge k n with h | h
    · obtain ⟨m, rfl⟩ : ∃ m, n = k + 1 + m := ⟨n - (k + 1), by omega⟩
      have I1 := gs_pascal_eq Q (k + 1 + m) (k + 1)
      have I0 := gs_pascal_eq Q (k + 1 + m) k
      rw [show k + 1 + m - (k + 1) = m by omega] at I1
      rw [show k + 1 + m - k = m + 1 by omega] at I0
      rw [show k + 1 + m + 1 - (k + 1) = m + 1 by omega]
      linear_combination Q ^ (k + 1 + 1) * I1 + I0
    · rw [gs_gt Q n (k + 1 + 1) (by omega), gs_gt Q n (k + 1) (by omega),
        show n + 1 - (k + 1) = 0 by omega]
      ring

/-- The second Pascal rule `[n+1, k+1] = [n, k+1] + Q^{n−k} [n, k]`. -/
theorem gs_succ' (Q : S) (n k : ℕ) :
    gs Q (n + 1) (k + 1) = gs Q n (k + 1) + Q ^ (n - k) * gs Q n k := by
  rw [gs_succ, gs_pascal_eq]

theorem gs_symm (Q : S) : ∀ n k, k ≤ n → gs Q n (n - k) = gs Q n k
  | n, 0, _ => by simp [gs_self, gs_zero_right]
  | 0, k + 1, h => by omega
  | n + 1, k + 1, h => by
    rw [show n + 1 - (k + 1) = n - k by omega]
    rcases Nat.eq_or_lt_of_le h with h' | h'
    · obtain rfl : n = k := by omega
      simp [gs_self, gs_zero_right]
    · obtain ⟨m, hm⟩ : ∃ m, n - k = m + 1 := ⟨n - k - 1, by omega⟩
      have I1 := gs_symm Q n (k + 1) (by omega)
      have I0 := gs_symm Q n k (by omega)
      rw [show n - (k + 1) = m by omega] at I1
      rw [hm] at I0
      rw [hm, gs_succ', gs_succ, show n - m = k + 1 by omega, I1, I0]
      ring
end Gauss2



open Polynomial

theorem zeta_mul_gamma : Commute (zetaB q) (γ (R := R) q) := by
  have hbg : Commute (β (R := R) q) (γ q) := rel_bg q
  unfold zetaB; exact hbg.mul_left (Commute.refl _)

theorem zeta_mul_delta : zetaB q * δ q = ((q : R) * q) • (δ q * zetaB (R := R) q) := by
  have := zeta_delta_pow' q 1; simpa using this

theorem aeval_mul_delta (P : R[X]) :
    aeval (zetaB q) P * δ q = δ q * aeval (zetaB q) (P.comp (C ((q : R) * q) * X)) := by
  induction P using Polynomial.induction_on' with
  | add p r hp hr => simp only [map_add, add_mul, mul_add, hp, hr, add_comp]
  | monomial n a =>
    have hz : zetaB q ^ n * δ q = (((q : R) * q) ^ n) • (δ q * zetaB (R := R) q ^ n) :=
      skew_pow_left (zeta_mul_delta q) n
    rw [monomial_comp, mul_pow, ← C_pow, ← mul_assoc, ← C_mul, map_mul, aeval_C, map_pow, aeval_X,
      aeval_monomial, mul_assoc, hz, Algebra.smul_def, ← mul_assoc, ← mul_assoc,
      ← Algebra.commutes, ← Algebra.commutes, map_mul, mul_assoc, mul_assoc, mul_assoc]
    simp only [← Algebra.smul_def, mul_smul_comm, smul_smul]

theorem pbw_mul_gamma_pos (e : ℤ) (s : ℕ) :
    pbwMono q (e, s + 1, 0) * γ q = pbwMono q (e, s, 0) * zetaB (R := R) q := by
  have h := pbwMono_add_diag (R := R) q e s 0 1
  rw [pow_one, zero_add] at h
  rw [← h]
  unfold pbwMono
  split_ifs <;> simp [monoA, monoD, monoY, mul_assoc]

theorem pbw_mul_gamma_neg (e : ℤ) (t : ℕ) :
    pbwMono q (e, 0, t) * γ q = pbwMono (R := R) q (e, 0, t + 1) := by
  unfold pbwMono
  split_ifs <;> simp [monoA, monoD, monoY, mul_assoc, pow_succ]

theorem pbw_mul_delta_pos (n s t : ℕ) :
    pbwMono q (((n + 1 : ℕ) : ℤ), s, t) * δ q =
      ((q : R) ^ (t + s)) • (pbwMono q ((n : ℤ), s, t) * (1 + (q : R) • zetaB (R := R) q)) := by
  rw [pbwMono_nat, pbwMono_nat, monoA, monoA, mul_assoc, monoY_mul_delta, mul_smul_comm,
    ← mul_assoc, pow_succ, mul_assoc (α q ^ n), alpha_delta, ← pow_add]
  congr 1
  rw [mul_assoc, (show Commute (1 + (q : R) • zetaB q) (monoY (R := R) q s t) from
    (Commute.one_left _).add_left ((zeta_commute_monoY q s t).smul_left _)).eq]
  simp only [mul_assoc]

theorem pbw_mul_delta_neg (n s t : ℕ) :
    pbwMono q (-(n : ℤ), s, t) * δ q =
      ((q : R) ^ (t + s)) • pbwMono (R := R) q (-((n + 1 : ℕ) : ℤ), s, t) := by
  rw [pbwMono_neg_nat, pbwMono_neg_nat, monoD, monoD, mul_assoc, monoY_mul_delta, mul_smul_comm,
    ← mul_assoc, ← pow_succ, ← pow_add]


/-! ## The power form of the matrix-coefficient polynomial -/

/-- The degree of the polynomial of `t_{ab,j}`: `min(j, a, b, a+b−j)`, written by half-plane. -/
def nM (a b j : ℕ) : ℕ := if j ≤ a then min b j else min a (a + b - j)

/-- The Gaussian part of the `t`-th coefficient (base `q⁻²`). -/
noncomputable def gp (a b j t : ℕ) : R :=
  if j ≤ a then gs (qi * qi) b (min b j - t) * gs (qi * qi) (a + b - min b j + t) (a + b - j)
  else gs (qi * qi) a (min a (a + b - j) - t) * gs (qi * qi) (a + b - min a (a + b - j) + t) j

/-- The `t`-th coefficient of the polynomial of `t_{ab,j}`. -/
noncomputable def cco (a b j t : ℕ) : R :=
  if t ≤ nM a b j then
    (q : R) ^ (min b j * (max b j - min b j) + t * (2 * min b j - t)) * gp q a b j t
  else 0

/-- **The polynomial of `t_{ab,j}` in power form.** -/
noncomputable def F (a b j : ℕ) : R[X] := ∑ t ∈ range (a + b + 1), monomial t (cco q a b j t)

theorem cco_eq_zero (a b j t : ℕ) (h : a + b < t) : cco q a b j t = 0 := by
  unfold cco nM; split_ifs <;> first | rfl | omega

theorem coeff_F (a b j t : ℕ) : (F q a b j).coeff t = cco q a b j t := by
  unfold F
  rw [finset_sum_coeff]
  simp only [coeff_monomial]
  rw [sum_eq_single t]
  · simp
  · intro i _ hi; simp [hi]
  · intro ht; rw [mem_range] at ht; simp [cco_eq_zero q a b j t (by omega)]

theorem F_zero_col (a b : ℕ) : F q a b 0 = 1 := by
  ext t
  rw [coeff_F, coeff_one]
  unfold cco nM gp
  rcases t with _ | t
  · simp [gs_zero_right, gs_self]
  · simp

theorem F_row_zero (a j : ℕ) : F q a 0 j = C (gs (qi * qi) a j) := by
  ext t
  rw [coeff_F, coeff_C]
  unfold cco nM gp
  by_cases hj : j ≤ a
  · rcases t with _ | t
    · simp [hj, gs_zero_right, gs_symm _ a j hj]
    · simp [hj]
  · rw [gs_gt _ a j (by omega)]
    rcases t with _ | t
    · simp [hj, show a - j = 0 by omega, gs_zero_right, gs_gt _ a j (by omega)]
    · simp [hj, show a - j = 0 by omega]

theorem term1 (a b j : ℕ) :
    pbwMono q ((a : ℤ) - (j + 1 : ℕ), (((j + 1 : ℕ) : ℤ) - b).toNat, ((b : ℤ) - (j + 1 : ℕ)).toNat) *
        γ q =
      pbwMono q ((a : ℤ) - (j + 1 : ℕ), (((j + 1 : ℕ) : ℤ) - (b + 1 : ℕ)).toNat,
        (((b + 1 : ℕ) : ℤ) - (j + 1 : ℕ)).toNat) * aeval (zetaB q) (if b ≤ j then X else (1 : R[X])) := by
  by_cases h : b ≤ j
  · rw [if_pos h, aeval_X, show (((j + 1 : ℕ) : ℤ) - b).toNat = (j - b) + 1 by omega,
      show ((b : ℤ) - (j + 1 : ℕ)).toNat = 0 by omega,
      show (((j + 1 : ℕ) : ℤ) - (b + 1 : ℕ)).toNat = j - b by omega,
      show (((b + 1 : ℕ) : ℤ) - (j + 1 : ℕ)).toNat = 0 by omega, pbw_mul_gamma_pos]
  · rw [if_neg h, map_one, mul_one, show (((j + 1 : ℕ) : ℤ) - b).toNat = 0 by omega,
      show ((b : ℤ) - (j + 1 : ℕ)).toNat = b - j - 1 by omega,
      show (((j + 1 : ℕ) : ℤ) - (b + 1 : ℕ)).toNat = 0 by omega,
      show (((b + 1 : ℕ) : ℤ) - (j + 1 : ℕ)).toNat = b - j - 1 + 1 by omega, pbw_mul_gamma_neg]

theorem term2 (a b j : ℕ) :
    pbwMono q ((a : ℤ) - j, ((j : ℤ) - b).toNat, ((b : ℤ) - j).toNat) * δ q =
      ((q : R) ^ ((b - j) + (j - b))) •
        (pbwMono q ((a : ℤ) - (j + 1 : ℕ), (((j + 1 : ℕ) : ℤ) - (b + 1 : ℕ)).toNat,
          (((b + 1 : ℕ) : ℤ) - (j + 1 : ℕ)).toNat) *
          aeval (zetaB q) (if j + 1 ≤ a then 1 + C (q : R) * X else (1 : R[X]))) := by
  rw [show (((j + 1 : ℕ) : ℤ) - (b + 1 : ℕ)).toNat = ((j : ℤ) - b).toNat by omega,
    show (((b + 1 : ℕ) : ℤ) - (j + 1 : ℕ)).toNat = ((b : ℤ) - j).toNat by omega,
    show (b - j) + (j - b) = ((b : ℤ) - j).toNat + ((j : ℤ) - b).toNat by omega]
  by_cases h : j + 1 ≤ a
  · rw [if_pos h, map_add, map_one, map_mul, aeval_C, aeval_X, ← Algebra.smul_def,
      show (a : ℤ) - j = ((a - j - 1 + 1 : ℕ) : ℤ) by omega,
      show (a : ℤ) - (j + 1 : ℕ) = ((a - j - 1 : ℕ) : ℤ) by omega, pbw_mul_delta_pos]
  · rw [if_neg h, map_one, mul_one, show (a : ℤ) - j = -((j - a : ℕ) : ℤ) by omega,
      show (a : ℤ) - (j + 1 : ℕ) = -((j - a + 1 : ℕ) : ℤ) by omega, pbw_mul_delta_neg]


section Gauss3
variable {S : Type*} [CommRing S]

/-- **Trinomial revision** `[i+j+l, i+j][i+j, i] = [i+j+l, i][j+l, j]`. -/
theorem gs_rev (Q : S) : ∀ i j l : ℕ,
    gs Q (i + j + l) (i + j) * gs Q (i + j) i = gs Q (i + j + l) i * gs Q (j + l) j
  | i, j, 0 => by simp [gs_self]
  | 0, j, l => by simp [gs_zero_right]
  | i + 1, 0, l => by simp [gs_self, gs_zero_right]
  | i + 1, j + 1, l + 1 => by
    have I1 : gs Q (i + j + l + 2) (i + j + 2) * gs Q (i + j + 2) (i + 1) =
        gs Q (i + j + l + 2) (i + 1) * gs Q (j + l + 1) (j + 1) := by
      have h := gs_rev Q (i + 1) (j + 1) l
      rw [show i + 1 + (j + 1) + l = i + j + l + 2 by ring, show i + 1 + (j + 1) = i + j + 2 by ring,
        show j + 1 + l = j + l + 1 by ring] at h
      exact h
    have I2 : gs Q (i + j + l + 2) (i + j + 1) * gs Q (i + j + 1) (i + 1) =
        gs Q (i + j + l + 2) (i + 1) * gs Q (j + l + 1) j := by
      have h := gs_rev Q (i + 1) j (l + 1)
      rw [show i + 1 + j + (l + 1) = i + j + l + 2 by ring, show i + 1 + j = i + j + 1 by ring,
        show j + (l + 1) = j + l + 1 by ring] at h
      exact h
    have I3 : gs Q (i + j + l + 2) (i + j + 1) * gs Q (i + j + 1) i =
        gs Q (i + j + l + 2) i * gs Q (j + l + 2) (j + 1) := by
      have h := gs_rev Q i (j + 1) (l + 1)
      rw [show i + (j + 1) + (l + 1) = i + j + l + 2 by ring, show i + (j + 1) = i + j + 1 by ring,
        show j + 1 + (l + 1) = j + l + 2 by ring] at h
      exact h
    have f1 := gs_succ Q (i + j + l + 2) (i + j + 1)
    have f2 := gs_succ Q (i + j + 1) i
    have g1 := gs_succ Q (i + j + l + 2) i
    have g2 := gs_succ Q (j + l + 1) j
    rw [show i + 1 + (j + 1) + (l + 1) = i + j + l + 2 + 1 by ring,
      show i + 1 + (j + 1) = i + j + 1 + 1 by ring, show j + 1 + (l + 1) = j + l + 1 + 1 by ring]
    linear_combination gs Q (i + j + 1 + 1) (i + 1) * f1 +
      gs Q (i + j + l + 2) (i + j + 1) * f2 - gs Q (j + l + 1 + 1) (j + 1) * g1 -
      Q ^ (i + 1) * gs Q (i + j + l + 2) (i + 1) * g2 +
      Q ^ (i + j + 2) * I1 + Q ^ (i + 1) * I2 + I3
  termination_by i j l => i + j + l

/-- The two half-plane forms agree on the line `j = a`:
`[i+β, i][i+α+β, i+β] = [i+α, i][i+α+β, i+α]`. -/
theorem gs_bnd (Q : S) (i α β : ℕ) :
    gs Q (i + β) i * gs Q (i + α + β) (i + β) = gs Q (i + α) i * gs Q (i + α + β) (i + α) := by
  have h1 := gs_rev Q i β α
  have h2 := gs_rev Q i α β
  have hs := gs_symm Q (α + β) α (by omega)
  rw [show α + β - α = β by omega] at hs
  rw [show i + β + α = i + α + β by ring, add_comm β α] at h1
  rw [mul_comm, h1, mul_comm (gs Q (i + α) i), h2, hs]

end Gauss3


macro "qpf_nat_eq" : tactic => `(tactic| first | omega | (simp (disch := omega) only [← Nat.cast_inj (R := ℤ), Nat.cast_add,
  Nat.cast_mul, Nat.cast_sub, Nat.cast_ofNat, Nat.cast_one, Nat.cast_pow]; ring))

theorem rA1t0 (j r s : ℕ) {z1} {z2} {z3} {z4} {z5} {z6} {z7} {z8} {z9} {z10} {z11} {z12} {z13} {z14} {z15} {z16} {z17}
    (h1 : z1 = j*s + j + s + 1 := by qpf_nat_eq) (h2 : z2 = j + s + 2 := by qpf_nat_eq) (h3 : z3 = j + 1 := by qpf_nat_eq) (h4 : z4 = j + r + s + 2 := by qpf_nat_eq) (h5 : z5 = j + r + s + 2 := by qpf_nat_eq) (h6 : z6 = j + 1 := by qpf_nat_eq) (h7 : z7 = j*s + s := by qpf_nat_eq) (h8 : z8 = j + s + 1 := by qpf_nat_eq) (h9 : z9 = j + 1 := by qpf_nat_eq) (h10 : z10 = j + r + s + 1 := by qpf_nat_eq) (h11 : z11 = j + r + s + 1 := by qpf_nat_eq) (h12 : z12 = s + 1 := by qpf_nat_eq) (h13 : z13 = j*s + j := by qpf_nat_eq) (h14 : z14 = j + s + 1 := by qpf_nat_eq) (h15 : z15 = j := by qpf_nat_eq) (h16 : z16 = j + r + s + 2 := by qpf_nat_eq) (h17 : z17 = j + r + s + 2 := by qpf_nat_eq) :
    (q : R) ^ z1 * (gs (qi * qi) z2 z3 * gs (qi * qi) z4 z5) =
      qi ^ z6 * ((q : R) ^ z7 * (gs (qi * qi) z8 z9 * gs (qi * qi) z10 z11)) + (q : R) ^ z12 * (((q : R) ^ z13 * (gs (qi * qi) z14 z15 * gs (qi * qi) z16 z17))) := by
  subst z1 z2 z3 z4 z5 z6 z7 z8 z9 z10 z11 z12 z13 z14 z15 z16 z17
  have hP0 : gs (qi * qi) (j + s + 2) (j + 1) = (qi * qi) ^ (j + 1) * gs (qi * qi) (j + s + 1) (j + 1) + gs (qi * qi) (j + s + 1) (j) := by have h := gs_succ (qi * qi) (j + s + 1) (j); simp only [show j + s + 1 + 1 = j + s + 2 by ring, show j + 1 = j + 1 by ring] at h; exact h
  rw [hP0]
  try simp only [gs_zero_right, gs_self]
  linear_combination (q : R)^(j*s + s) * qi^(j + 1) * gs (qi * qi) (j + s + 1) (j + 1) * (qq q (j + 1))

theorem rA1mid (p u s r : ℕ) {z1} {z2} {z3} {z4} {z5} {z6} {z7} {z8} {z9} {z10} {z11} {z12} {z13} {z14} {z15} {z16} {z17} {z18} {z19} {z20} {z21} {z22} {z23} {z24}
    (h1 : z1 = p^2 + p*s + 2*p*u + 5*p + s*u + 2*s + 3*u + 5 := by qpf_nat_eq) (h2 : z2 = p + s + u + 3 := by qpf_nat_eq) (h3 : z3 = u + 1 := by qpf_nat_eq) (h4 : z4 = 2*p + r + s + u + 4 := by qpf_nat_eq) (h5 : z5 = p + r + s + u + 3 := by qpf_nat_eq) (h6 : z6 = p + u + 2 := by qpf_nat_eq) (h7 : z7 = p^2 + p*s + 2*p*u + 4*p + s*u + 2*s + 2*u + 3 := by qpf_nat_eq) (h8 : z8 = p + s + u + 2 := by qpf_nat_eq) (h9 : z9 = u + 1 := by qpf_nat_eq) (h10 : z10 = 2*p + r + s + u + 3 := by qpf_nat_eq) (h11 : z11 = p + r + s + u + 2 := by qpf_nat_eq) (h12 : z12 = s + 1 := by qpf_nat_eq) (h13 : z13 = p + 1 := by qpf_nat_eq) (h14 : z14 = p^2 + p*s + 2*p*u + 3*p + s*u + s + 3*u + 2 := by qpf_nat_eq) (h15 : z15 = p + s + u + 2 := by qpf_nat_eq) (h16 : z16 = u := by qpf_nat_eq) (h17 : z17 = 2*p + r + s + u + 4 := by qpf_nat_eq) (h18 : z18 = p + r + s + u + 3 := by qpf_nat_eq) (h19 : z19 = p := by qpf_nat_eq) (h20 : z20 = p^2 + p*s + 2*p*u + 3*p + s*u + s + u + 1 := by qpf_nat_eq) (h21 : z21 = p + s + u + 2 := by qpf_nat_eq) (h22 : z22 = u + 1 := by qpf_nat_eq) (h23 : z23 = 2*p + r + s + u + 3 := by qpf_nat_eq) (h24 : z24 = p + r + s + u + 3 := by qpf_nat_eq) :
    (q : R) ^ z1 * (gs (qi * qi) z2 z3 * gs (qi * qi) z4 z5) =
      qi ^ z6 * ((q : R) ^ z7 * (gs (qi * qi) z8 z9 * gs (qi * qi) z10 z11)) + (q : R) ^ z12 * (((q : R) * q) ^ z13 * ((q : R) ^ z14 * (gs (qi * qi) z15 z16 * gs (qi * qi) z17 z18)) + (q : R) * ((q : R) * q) ^ z19 * ((q : R) ^ z20 * (gs (qi * qi) z21 z22 * gs (qi * qi) z23 z24))) := by
  subst z1 z2 z3 z4 z5 z6 z7 z8 z9 z10 z11 z12 z13 z14 z15 z16 z17 z18 z19 z20 z21 z22 z23 z24
  have hP0 : gs (qi * qi) (p + s + u + 3) (u + 1) = (qi * qi) ^ (u + 1) * gs (qi * qi) (p + s + u + 2) (u + 1) + gs (qi * qi) (p + s + u + 2) (u) := by have h := gs_succ (qi * qi) (p + s + u + 2) (u); simp only [show p + s + u + 2 + 1 = p + s + u + 3 by ring, show u + 1 = u + 1 by ring] at h; exact h
  have hP1 : gs (qi * qi) (2*p + r + s + u + 4) (p + r + s + u + 3) = gs (qi * qi) (2*p + r + s + u + 3) (p + r + s + u + 3) + (qi * qi) ^ (p + 1) * gs (qi * qi) (2*p + r + s + u + 3) (p + r + s + u + 2) := by have h := gs_succ' (qi * qi) (2*p + r + s + u + 3) (p + r + s + u + 2); simp only [show 2*p + r + s + u + 3 + 1 = 2*p + r + s + u + 4 by ring, show p + r + s + u + 2 + 1 = p + r + s + u + 3 by ring, show 2*p + r + s + u + 3 - (p + r + s + u + 2) = p + 1 by omega] at h; exact h
  rw [hP0, hP1]
  try simp only [gs_zero_right, gs_self]
  linear_combination (q : R)^(p^2 + p*s + 2*p*u + 5*p + s*u + 2*s + u + 3) * qi^(0) * gs (qi * qi) (2*p + r + s + u + 3) (p + r + s + u + 3) * gs (qi * qi) (p + s + u + 2) (u + 1) * (qq q (2*u + 2)) + (q : R)^(p^2 + p*s + 2*p*u + 4*p + s*u + 2*s + 2*u + 3) * qi^(p + u + 2) * gs (qi * qi) (2*p + r + s + u + 3) (p + r + s + u + 2) * gs (qi * qi) (p + s + u + 2) (u + 1) * (qq q (p + u + 2))

theorem rA1top (j r s : ℕ) {z1} {z2} {z3} {z4} {z5} {z6} {z7} {z8} {z9} {z10} {z11} {z12} {z13} {z14} {z15} {z16} {z17} {z18}
    (h1 : z1 = j^2 + j*s + 3*j + s + 2 := by qpf_nat_eq) (h2 : z2 = j + s + 2 := by qpf_nat_eq) (h3 : z3 = 0 := by qpf_nat_eq) (h4 : z4 = 2*j + r + s + 3 := by qpf_nat_eq) (h5 : z5 = j + r + s + 2 := by qpf_nat_eq) (h6 : z6 = j + 1 := by qpf_nat_eq) (h7 : z7 = j^2 + j*s + 2*j + s + 1 := by qpf_nat_eq) (h8 : z8 = j + s + 1 := by qpf_nat_eq) (h9 : z9 = 0 := by qpf_nat_eq) (h10 : z10 = 2*j + r + s + 2 := by qpf_nat_eq) (h11 : z11 = j + r + s + 1 := by qpf_nat_eq) (h12 : z12 = s + 1 := by qpf_nat_eq) (h13 : z13 = j := by qpf_nat_eq) (h14 : z14 = j^2 + j*s + j := by qpf_nat_eq) (h15 : z15 = j + s + 1 := by qpf_nat_eq) (h16 : z16 = 0 := by qpf_nat_eq) (h17 : z17 = 2*j + r + s + 2 := by qpf_nat_eq) (h18 : z18 = j + r + s + 2 := by qpf_nat_eq) :
    (q : R) ^ z1 * (gs (qi * qi) z2 z3 * gs (qi * qi) z4 z5) =
      qi ^ z6 * ((q : R) ^ z7 * (gs (qi * qi) z8 z9 * gs (qi * qi) z10 z11)) + (q : R) ^ z12 * ((q : R) * ((q : R) * q) ^ z13 * ((q : R) ^ z14 * (gs (qi * qi) z15 z16 * gs (qi * qi) z17 z18))) := by
  subst z1 z2 z3 z4 z5 z6 z7 z8 z9 z10 z11 z12 z13 z14 z15 z16 z17 z18
  have hP0 : gs (qi * qi) (2*j + r + s + 3) (j + r + s + 2) = gs (qi * qi) (2*j + r + s + 2) (j + r + s + 2) + (qi * qi) ^ (j + 1) * gs (qi * qi) (2*j + r + s + 2) (j + r + s + 1) := by have h := gs_succ' (qi * qi) (2*j + r + s + 2) (j + r + s + 1); simp only [show 2*j + r + s + 2 + 1 = 2*j + r + s + 3 by ring, show j + r + s + 1 + 1 = j + r + s + 2 by ring, show 2*j + r + s + 2 - (j + r + s + 1) = j + 1 by omega] at h; exact h
  rw [hP0]
  try simp only [gs_zero_right, gs_self]
  linear_combination (q : R)^(j^2 + j*s + 2*j + s + 1) * qi^(j + 1) * gs (qi * qi) (2*j + r + s + 2) (j + r + s + 1) * (qq q (j + 1))

theorem rA2t0 (b s r : ℕ) {z1} {z2} {z3} {z4} {z5} {z6} {z7} {z8} {z9} {z10} {z11}
    (h1 : z1 = b*s + s := by qpf_nat_eq) (h2 : z2 = b + 1 := by qpf_nat_eq) (h3 : z3 = b + 1 := by qpf_nat_eq) (h4 : z4 = b + r + s + 1 := by qpf_nat_eq) (h5 : z5 = b + r + 1 := by qpf_nat_eq) (h6 : z6 = s := by qpf_nat_eq) (h7 : z7 = b*s := by qpf_nat_eq) (h8 : z8 = b := by qpf_nat_eq) (h9 : z9 = b := by qpf_nat_eq) (h10 : z10 = b + r + s + 1 := by qpf_nat_eq) (h11 : z11 = b + r + 1 := by qpf_nat_eq) :
    (q : R) ^ z1 * (gs (qi * qi) z2 z3 * gs (qi * qi) z4 z5) =
      (q : R) ^ z6 * (((q : R) ^ z7 * (gs (qi * qi) z8 z9 * gs (qi * qi) z10 z11))) := by
  subst z1 z2 z3 z4 z5 z6 z7 z8 z9 z10 z11

  try simp only [gs_zero_right, gs_self]
  linear_combination 0

theorem rA2mid (p u s r : ℕ) {z1} {z2} {z3} {z4} {z5} {z6} {z7} {z8} {z9} {z10} {z11} {z12} {z13} {z14} {z15} {z16} {z17} {z18} {z19} {z20} {z21} {z22} {z23} {z24}
    (h1 : z1 = p^2 + p*s + 2*p*u + 4*p + s*u + 2*s + 2*u + 3 := by qpf_nat_eq) (h2 : z2 = p + u + 2 := by qpf_nat_eq) (h3 : z3 = u + 1 := by qpf_nat_eq) (h4 : z4 = 2*p + r + s + u + 3 := by qpf_nat_eq) (h5 : z5 = p + r + u + 2 := by qpf_nat_eq) (h6 : z6 = p + s + u + 2 := by qpf_nat_eq) (h7 : z7 = p^2 + p*s + 2*p*u + 3*p + s*u + s + u + 1 := by qpf_nat_eq) (h8 : z8 = p + u + 1 := by qpf_nat_eq) (h9 : z9 = u + 1 := by qpf_nat_eq) (h10 : z10 = 2*p + r + s + u + 2 := by qpf_nat_eq) (h11 : z11 = p + r + u + 1 := by qpf_nat_eq) (h12 : z12 = s := by qpf_nat_eq) (h13 : z13 = p + 1 := by qpf_nat_eq) (h14 : z14 = p^2 + p*s + 2*p*u + 2*p + s*u + s + 2*u + 1 := by qpf_nat_eq) (h15 : z15 = p + u + 1 := by qpf_nat_eq) (h16 : z16 = u := by qpf_nat_eq) (h17 : z17 = 2*p + r + s + u + 3 := by qpf_nat_eq) (h18 : z18 = p + r + u + 2 := by qpf_nat_eq) (h19 : z19 = p := by qpf_nat_eq) (h20 : z20 = p^2 + p*s + 2*p*u + 2*p + s*u + s := by qpf_nat_eq) (h21 : z21 = p + u + 1 := by qpf_nat_eq) (h22 : z22 = u + 1 := by qpf_nat_eq) (h23 : z23 = 2*p + r + s + u + 2 := by qpf_nat_eq) (h24 : z24 = p + r + u + 2 := by qpf_nat_eq) :
    (q : R) ^ z1 * (gs (qi * qi) z2 z3 * gs (qi * qi) z4 z5) =
      qi ^ z6 * ((q : R) ^ z7 * (gs (qi * qi) z8 z9 * gs (qi * qi) z10 z11)) + (q : R) ^ z12 * (((q : R) * q) ^ z13 * ((q : R) ^ z14 * (gs (qi * qi) z15 z16 * gs (qi * qi) z17 z18)) + (q : R) * ((q : R) * q) ^ z19 * ((q : R) ^ z20 * (gs (qi * qi) z21 z22 * gs (qi * qi) z23 z24))) := by
  subst z1 z2 z3 z4 z5 z6 z7 z8 z9 z10 z11 z12 z13 z14 z15 z16 z17 z18 z19 z20 z21 z22 z23 z24
  have hP0 : gs (qi * qi) (p + u + 2) (u + 1) = (qi * qi) ^ (u + 1) * gs (qi * qi) (p + u + 1) (u + 1) + gs (qi * qi) (p + u + 1) (u) := by have h := gs_succ (qi * qi) (p + u + 1) (u); simp only [show p + u + 1 + 1 = p + u + 2 by ring, show u + 1 = u + 1 by ring] at h; exact h
  have hP1 : gs (qi * qi) (2*p + r + s + u + 3) (p + r + u + 2) = gs (qi * qi) (2*p + r + s + u + 2) (p + r + u + 2) + (qi * qi) ^ (p + s + 1) * gs (qi * qi) (2*p + r + s + u + 2) (p + r + u + 1) := by have h := gs_succ' (qi * qi) (2*p + r + s + u + 2) (p + r + u + 1); simp only [show 2*p + r + s + u + 2 + 1 = 2*p + r + s + u + 3 by ring, show p + r + u + 1 + 1 = p + r + u + 2 by ring, show 2*p + r + s + u + 2 - (p + r + u + 1) = p + s + 1 by omega] at h; exact h
  rw [hP0, hP1]
  try simp only [gs_zero_right, gs_self]
  linear_combination (q : R)^(p^2 + p*s + 2*p*u + 4*p + s*u + 2*s + 1) * qi^(0) * gs (qi * qi) (2*p + r + s + u + 2) (p + r + u + 2) * gs (qi * qi) (p + u + 1) (u + 1) * (qq q (2*u + 2)) + (q : R)^(p^2 + p*s + 2*p*u + 3*p + s*u + s + u + 1) * qi^(p + s + u + 2) * gs (qi * qi) (2*p + r + s + u + 2) (p + r + u + 1) * gs (qi * qi) (p + u + 1) (u + 1) * (qq q (p + s + u + 2))

theorem rA2top (b s r : ℕ) {z1} {z2} {z3} {z4} {z5} {z6} {z7} {z8} {z9} {z10} {z11} {z12} {z13} {z14} {z15} {z16} {z17} {z18}
    (h1 : z1 = b^2 + b*s + 2*b + s + 1 := by qpf_nat_eq) (h2 : z2 = b + 1 := by qpf_nat_eq) (h3 : z3 = 0 := by qpf_nat_eq) (h4 : z4 = 2*b + r + s + 2 := by qpf_nat_eq) (h5 : z5 = b + r + 1 := by qpf_nat_eq) (h6 : z6 = b + s + 1 := by qpf_nat_eq) (h7 : z7 = b^2 + b*s + b := by qpf_nat_eq) (h8 : z8 = b := by qpf_nat_eq) (h9 : z9 = 0 := by qpf_nat_eq) (h10 : z10 = 2*b + r + s + 1 := by qpf_nat_eq) (h11 : z11 = b + r := by qpf_nat_eq) (h12 : z12 = s := by qpf_nat_eq) (h13 : z13 = b := by qpf_nat_eq) (h14 : z14 = b^2 + b*s := by qpf_nat_eq) (h15 : z15 = b := by qpf_nat_eq) (h16 : z16 = 0 := by qpf_nat_eq) (h17 : z17 = 2*b + r + s + 1 := by qpf_nat_eq) (h18 : z18 = b + r + 1 := by qpf_nat_eq) :
    (q : R) ^ z1 * (gs (qi * qi) z2 z3 * gs (qi * qi) z4 z5) =
      qi ^ z6 * ((q : R) ^ z7 * (gs (qi * qi) z8 z9 * gs (qi * qi) z10 z11)) + (q : R) ^ z12 * ((q : R) * ((q : R) * q) ^ z13 * ((q : R) ^ z14 * (gs (qi * qi) z15 z16 * gs (qi * qi) z17 z18))) := by
  subst z1 z2 z3 z4 z5 z6 z7 z8 z9 z10 z11 z12 z13 z14 z15 z16 z17 z18
  have hP0 : gs (qi * qi) (2*b + r + s + 2) (b + r + 1) = gs (qi * qi) (2*b + r + s + 1) (b + r + 1) + (qi * qi) ^ (b + s + 1) * gs (qi * qi) (2*b + r + s + 1) (b + r) := by have h := gs_succ' (qi * qi) (2*b + r + s + 1) (b + r); simp only [show 2*b + r + s + 1 + 1 = 2*b + r + s + 2 by ring, show b + r + 1 = b + r + 1 by ring, show 2*b + r + s + 1 - (b + r) = b + s + 1 by omega] at h; exact h
  rw [hP0]
  try simp only [gs_zero_right, gs_self]
  linear_combination (q : R)^(b^2 + b*s + b) * qi^(b + s + 1) * gs (qi * qi) (2*b + r + s + 1) (b + r) * (qq q (b + s + 1))

theorem rB0a (w u s : ℕ) {z1} {z2} {z3} {z4} {z5} {z6} {z7} {z8} {z9} {z10} {z11} {z12} {z13} {z14} {z15} {z16} {z17} {z18}
    (h1 : z1 = s*u + s*w + s + 2*u*w + u + w^2 + 3*w + 1 := by qpf_nat_eq) (h2 : z2 = u + w := by qpf_nat_eq) (h3 : z3 = u := by qpf_nat_eq) (h4 : z4 = s + u + 2*w + 2 := by qpf_nat_eq) (h5 : z5 = u + w + 1 := by qpf_nat_eq) (h6 : z6 = u + w + 1 := by qpf_nat_eq) (h7 : z7 = s*u + s*w + s + 2*u*w + w^2 + 2*w := by qpf_nat_eq) (h8 : z8 = u + w := by qpf_nat_eq) (h9 : z9 = u := by qpf_nat_eq) (h10 : z10 = s + u + 2*w + 1 := by qpf_nat_eq) (h11 : z11 = u + w + 1 := by qpf_nat_eq) (h12 : z12 = s + 1 := by qpf_nat_eq) (h13 : z13 = w := by qpf_nat_eq) (h14 : z14 = s*u + s*w + 2*u*w + u + w^2 + w := by qpf_nat_eq) (h15 : z15 = s + u + w + 1 := by qpf_nat_eq) (h16 : z16 = u := by qpf_nat_eq) (h17 : z17 = s + u + 2*w + 1 := by qpf_nat_eq) (h18 : z18 = s + u + w + 1 := by qpf_nat_eq) :
    (q : R) ^ z1 * (gs (qi * qi) z2 z3 * gs (qi * qi) z4 z5) =
      qi ^ z6 * ((q : R) ^ z7 * (gs (qi * qi) z8 z9 * gs (qi * qi) z10 z11)) + (q : R) ^ z12 * (((q : R) * q) ^ z13 * ((q : R) ^ z14 * (gs (qi * qi) z15 z16 * gs (qi * qi) z17 z18))) := by
  subst z1 z2 z3 z4 z5 z6 z7 z8 z9 z10 z11 z12 z13 z14 z15 z16 z17 z18
  have hB : gs (qi * qi) (s + u + w + 1) (u) * gs (qi * qi) (s + u + 2*w + 1) (s + u + w + 1) = gs (qi * qi) (u + w) (u) * gs (qi * qi) (s + u + 2*w + 1) (u + w) := by have h := gs_bnd (qi * qi) (u) (w) (s + w + 1); rw [show (u) + (w) + (s + w + 1) = s + u + 2*w + 1 by ring, show (u) + (s + w + 1) = s + u + w + 1 by ring, show (u) + (w) = u + w by ring] at h; exact h
  have hP0 : gs (qi * qi) (s + u + 2*w + 2) (u + w + 1) = (qi * qi) ^ (u + w + 1) * gs (qi * qi) (s + u + 2*w + 1) (u + w + 1) + gs (qi * qi) (s + u + 2*w + 1) (u + w) := by have h := gs_succ (qi * qi) (s + u + 2*w + 1) (u + w); simp only [show s + u + 2*w + 1 + 1 = s + u + 2*w + 2 by ring, show u + w + 1 = u + w + 1 by ring] at h; exact h
  rw [hB]
  rw [hP0]
  try simp only [gs_zero_right, gs_self]
  linear_combination (q : R)^(s*u + s*w + s + 2*u*w + w^2 + 2*w) * qi^(u + w + 1) * gs (qi * qi) (s + u + 2*w + 1) (u + w + 1) * gs (qi * qi) (u + w) (u) * (qq q (u + w + 1))

theorem rB0b0t0 (s : ℕ) {z1} {z2} {z3} {z4} {z5} {z6} {z7} {z8} {z9} {z10} {z11}
    (h1 : z1 = s := by qpf_nat_eq) (h2 : z2 = s := by qpf_nat_eq) (h3 : z3 = 0 := by qpf_nat_eq) (h4 : z4 = s + 1 := by qpf_nat_eq) (h5 : z5 = s + 1 := by qpf_nat_eq) (h6 : z6 = s := by qpf_nat_eq) (h7 : z7 = 0 := by qpf_nat_eq) (h8 : z8 = 0 := by qpf_nat_eq) (h9 : z9 = 0 := by qpf_nat_eq) (h10 : z10 = s := by qpf_nat_eq) (h11 : z11 = 0 := by qpf_nat_eq) :
    (q : R) ^ z1 * (gs (qi * qi) z2 z3 * gs (qi * qi) z4 z5) =
      (q : R) ^ z6 * (((q : R) ^ z7 * (gs (qi * qi) z8 z9 * gs (qi * qi) z10 z11))) := by
  subst z1 z2 z3 z4 z5 z6 z7 z8 z9 z10 z11
  have hB : gs (qi * qi) (0) (0) * gs (qi * qi) (s) (0) = gs (qi * qi) (s) (0) * gs (qi * qi) (s) (s) := by have h := gs_bnd (qi * qi) (0) (s) (0); rw [show (0) + (s) + (0) = s by ring, show (0) + (0) = 0 by ring, show (0) + (s) = s by ring] at h; exact h
  rw [hB]
  try simp only [gs_zero_right, gs_self]
  linear_combination 0

theorem rB0bt0 (b s : ℕ) {z1} {z2} {z3} {z4} {z5} {z6} {z7} {z8} {z9} {z10} {z11}
    (h1 : z1 = b*s + 2*s := by qpf_nat_eq) (h2 : z2 = b + s + 1 := by qpf_nat_eq) (h3 : z3 = b + 1 := by qpf_nat_eq) (h4 : z4 = b + s + 2 := by qpf_nat_eq) (h5 : z5 = b + s + 2 := by qpf_nat_eq) (h6 : z6 = s := by qpf_nat_eq) (h7 : z7 = b*s + s := by qpf_nat_eq) (h8 : z8 = b + 1 := by qpf_nat_eq) (h9 : z9 = b + 1 := by qpf_nat_eq) (h10 : z10 = b + s + 1 := by qpf_nat_eq) (h11 : z11 = b + 1 := by qpf_nat_eq) :
    (q : R) ^ z1 * (gs (qi * qi) z2 z3 * gs (qi * qi) z4 z5) =
      (q : R) ^ z6 * (((q : R) ^ z7 * (gs (qi * qi) z8 z9 * gs (qi * qi) z10 z11))) := by
  subst z1 z2 z3 z4 z5 z6 z7 z8 z9 z10 z11
  have hB : gs (qi * qi) (b + 1) (b + 1) * gs (qi * qi) (b + s + 1) (b + 1) = gs (qi * qi) (b + s + 1) (b + 1) * gs (qi * qi) (b + s + 1) (b + s + 1) := by have h := gs_bnd (qi * qi) (b + 1) (s) (0); rw [show (b + 1) + (s) + (0) = b + s + 1 by ring, show (b + 1) + (0) = b + 1 by ring, show (b + 1) + (s) = b + s + 1 by ring] at h; exact h
  rw [hB]
  try simp only [gs_zero_right, gs_self]
  linear_combination 0

theorem rB0bmid (w u s : ℕ) {z1} {z2} {z3} {z4} {z5} {z6} {z7} {z8} {z9} {z10} {z11} {z12} {z13} {z14} {z15} {z16} {z17} {z18}
    (h1 : z1 = s*u + s*w + 2*s + 2*u*w + 2*u + w^2 + 4*w + 3 := by qpf_nat_eq) (h2 : z2 = s + u + w + 1 := by qpf_nat_eq) (h3 : z3 = u := by qpf_nat_eq) (h4 : z4 = s + u + 2*w + 3 := by qpf_nat_eq) (h5 : z5 = s + u + w + 2 := by qpf_nat_eq) (h6 : z6 = s + u + w + 2 := by qpf_nat_eq) (h7 : z7 = s*u + s*w + s + 2*u*w + u + w^2 + 3*w + 1 := by qpf_nat_eq) (h8 : z8 = s + u + w + 1 := by qpf_nat_eq) (h9 : z9 = u := by qpf_nat_eq) (h10 : z10 = s + u + 2*w + 2 := by qpf_nat_eq) (h11 : z11 = s + u + w + 2 := by qpf_nat_eq) (h12 : z12 = s := by qpf_nat_eq) (h13 : z13 = w + 1 := by qpf_nat_eq) (h14 : z14 = s*u + s*w + s + 2*u*w + 2*u + w^2 + 2*w + 1 := by qpf_nat_eq) (h15 : z15 = u + w + 1 := by qpf_nat_eq) (h16 : z16 = u := by qpf_nat_eq) (h17 : z17 = s + u + 2*w + 2 := by qpf_nat_eq) (h18 : z18 = u + w + 1 := by qpf_nat_eq) :
    (q : R) ^ z1 * (gs (qi * qi) z2 z3 * gs (qi * qi) z4 z5) =
      qi ^ z6 * ((q : R) ^ z7 * (gs (qi * qi) z8 z9 * gs (qi * qi) z10 z11)) + (q : R) ^ z12 * (((q : R) * q) ^ z13 * ((q : R) ^ z14 * (gs (qi * qi) z15 z16 * gs (qi * qi) z17 z18))) := by
  subst z1 z2 z3 z4 z5 z6 z7 z8 z9 z10 z11 z12 z13 z14 z15 z16 z17 z18
  have hB : gs (qi * qi) (u + w + 1) (u) * gs (qi * qi) (s + u + 2*w + 2) (u + w + 1) = gs (qi * qi) (s + u + w + 1) (u) * gs (qi * qi) (s + u + 2*w + 2) (s + u + w + 1) := by have h := gs_bnd (qi * qi) (u) (s + w + 1) (w + 1); rw [show (u) + (s + w + 1) + (w + 1) = s + u + 2*w + 2 by ring, show (u) + (w + 1) = u + w + 1 by ring, show (u) + (s + w + 1) = s + u + w + 1 by ring] at h; exact h
  have hP0 : gs (qi * qi) (s + u + 2*w + 3) (s + u + w + 2) = (qi * qi) ^ (s + u + w + 2) * gs (qi * qi) (s + u + 2*w + 2) (s + u + w + 2) + gs (qi * qi) (s + u + 2*w + 2) (s + u + w + 1) := by have h := gs_succ (qi * qi) (s + u + 2*w + 2) (s + u + w + 1); simp only [show s + u + 2*w + 2 + 1 = s + u + 2*w + 3 by ring, show s + u + w + 1 + 1 = s + u + w + 2 by ring] at h; exact h
  rw [hB]
  rw [hP0]
  try simp only [gs_zero_right, gs_self]
  linear_combination (q : R)^(s*u + s*w + s + 2*u*w + u + w^2 + 3*w + 1) * qi^(s + u + w + 2) * gs (qi * qi) (s + u + 2*w + 2) (s + u + w + 2) * gs (qi * qi) (s + u + w + 1) (u) * (qq q (s + u + w + 2))

theorem rBp1 (w u v s : ℕ) {z1} {z2} {z3} {z4} {z5} {z6} {z7} {z8} {z9} {z10} {z11} {z12} {z13} {z14} {z15} {z16} {z17} {z18}
    (h1 : z1 = s*u + s*v + s*w + 2*s + 2*u*w + u + 2*v*w + v + w^2 + 5*w + 2 := by qpf_nat_eq) (h2 : z2 = u + w := by qpf_nat_eq) (h3 : z3 = u := by qpf_nat_eq) (h4 : z4 = s + u + v + 2*w + 3 := by qpf_nat_eq) (h5 : z5 = u + v + w + 2 := by qpf_nat_eq) (h6 : z6 = u + v + w + 2 := by qpf_nat_eq) (h7 : z7 = s*u + s*v + s*w + 2*s + 2*u*w + 2*v*w + w^2 + 4*w := by qpf_nat_eq) (h8 : z8 = u + w := by qpf_nat_eq) (h9 : z9 = u := by qpf_nat_eq) (h10 : z10 = s + u + v + 2*w + 2 := by qpf_nat_eq) (h11 : z11 = u + v + w + 2 := by qpf_nat_eq) (h12 : z12 = s + 1 := by qpf_nat_eq) (h13 : z13 = w := by qpf_nat_eq) (h14 : z14 = s*u + s*v + s*w + s + 2*u*w + u + 2*v*w + v + w^2 + 3*w + 1 := by qpf_nat_eq) (h15 : z15 = u + w := by qpf_nat_eq) (h16 : z16 = u := by qpf_nat_eq) (h17 : z17 = s + u + v + 2*w + 2 := by qpf_nat_eq) (h18 : z18 = u + v + w + 1 := by qpf_nat_eq) :
    (q : R) ^ z1 * (gs (qi * qi) z2 z3 * gs (qi * qi) z4 z5) =
      qi ^ z6 * ((q : R) ^ z7 * (gs (qi * qi) z8 z9 * gs (qi * qi) z10 z11)) + (q : R) ^ z12 * (((q : R) * q) ^ z13 * ((q : R) ^ z14 * (gs (qi * qi) z15 z16 * gs (qi * qi) z17 z18))) := by
  subst z1 z2 z3 z4 z5 z6 z7 z8 z9 z10 z11 z12 z13 z14 z15 z16 z17 z18
  have hP0 : gs (qi * qi) (s + u + v + 2*w + 3) (u + v + w + 2) = (qi * qi) ^ (u + v + w + 2) * gs (qi * qi) (s + u + v + 2*w + 2) (u + v + w + 2) + gs (qi * qi) (s + u + v + 2*w + 2) (u + v + w + 1) := by have h := gs_succ (qi * qi) (s + u + v + 2*w + 2) (u + v + w + 1); simp only [show s + u + v + 2*w + 2 + 1 = s + u + v + 2*w + 3 by ring, show u + v + w + 1 + 1 = u + v + w + 2 by ring] at h; exact h
  rw [hP0]
  try simp only [gs_zero_right, gs_self]
  linear_combination (q : R)^(s*u + s*v + s*w + 2*s + 2*u*w + 2*v*w + w^2 + 4*w) * qi^(u + v + w + 2) * gs (qi * qi) (s + u + v + 2*w + 2) (u + v + w + 2) * gs (qi * qi) (u + w) (u) * (qq q (u + v + w + 2))

theorem rBp2t0 (c x v : ℕ) {z1} {z2} {z3} {z4} {z5} {z6} {z7} {z8} {z9} {z10} {z11}
    (h1 : z1 = c*x + v*x + 2*x := by qpf_nat_eq) (h2 : z2 = c + x := by qpf_nat_eq) (h3 : z3 = c := by qpf_nat_eq) (h4 : z4 = c + v + x + 2 := by qpf_nat_eq) (h5 : z5 = c + v + x + 2 := by qpf_nat_eq) (h6 : z6 = x := by qpf_nat_eq) (h7 : z7 = c*x + v*x + x := by qpf_nat_eq) (h8 : z8 = c + x := by qpf_nat_eq) (h9 : z9 = c := by qpf_nat_eq) (h10 : z10 = c + v + x + 1 := by qpf_nat_eq) (h11 : z11 = c + v + x + 1 := by qpf_nat_eq) :
    (q : R) ^ z1 * (gs (qi * qi) z2 z3 * gs (qi * qi) z4 z5) =
      (q : R) ^ z6 * (((q : R) ^ z7 * (gs (qi * qi) z8 z9 * gs (qi * qi) z10 z11))) := by
  subst z1 z2 z3 z4 z5 z6 z7 z8 z9 z10 z11

  try simp only [gs_zero_right, gs_self]
  linear_combination 0

theorem rBp2mid (w y x v : ℕ) {z1} {z2} {z3} {z4} {z5} {z6} {z7} {z8} {z9} {z10} {z11} {z12} {z13} {z14} {z15} {z16} {z17} {z18}
    (h1 : z1 = 2*v*w + v*x + 2*v + w^2 + w*x + 2*w*y + 6*w + x*y + 3*x + 2*y + 5 := by qpf_nat_eq) (h2 : z2 = w + x + y + 1 := by qpf_nat_eq) (h3 : z3 = y := by qpf_nat_eq) (h4 : z4 = v + 2*w + x + y + 4 := by qpf_nat_eq) (h5 : z5 = v + w + x + y + 3 := by qpf_nat_eq) (h6 : z6 = v + w + x + y + 3 := by qpf_nat_eq) (h7 : z7 = 2*v*w + v*x + v + w^2 + w*x + 2*w*y + 5*w + x*y + 2*x + y + 2 := by qpf_nat_eq) (h8 : z8 = w + x + y + 1 := by qpf_nat_eq) (h9 : z9 = y := by qpf_nat_eq) (h10 : z10 = v + 2*w + x + y + 3 := by qpf_nat_eq) (h11 : z11 = v + w + x + y + 3 := by qpf_nat_eq) (h12 : z12 = x := by qpf_nat_eq) (h13 : z13 = w + 1 := by qpf_nat_eq) (h14 : z14 = 2*v*w + v*x + 2*v + w^2 + w*x + 2*w*y + 4*w + x*y + 2*x + 2*y + 3 := by qpf_nat_eq) (h15 : z15 = w + x + y + 1 := by qpf_nat_eq) (h16 : z16 = y := by qpf_nat_eq) (h17 : z17 = v + 2*w + x + y + 3 := by qpf_nat_eq) (h18 : z18 = v + w + x + y + 2 := by qpf_nat_eq) :
    (q : R) ^ z1 * (gs (qi * qi) z2 z3 * gs (qi * qi) z4 z5) =
      qi ^ z6 * ((q : R) ^ z7 * (gs (qi * qi) z8 z9 * gs (qi * qi) z10 z11)) + (q : R) ^ z12 * (((q : R) * q) ^ z13 * ((q : R) ^ z14 * (gs (qi * qi) z15 z16 * gs (qi * qi) z17 z18))) := by
  subst z1 z2 z3 z4 z5 z6 z7 z8 z9 z10 z11 z12 z13 z14 z15 z16 z17 z18
  have hP0 : gs (qi * qi) (v + 2*w + x + y + 4) (v + w + x + y + 3) = (qi * qi) ^ (v + w + x + y + 3) * gs (qi * qi) (v + 2*w + x + y + 3) (v + w + x + y + 3) + gs (qi * qi) (v + 2*w + x + y + 3) (v + w + x + y + 2) := by have h := gs_succ (qi * qi) (v + 2*w + x + y + 3) (v + w + x + y + 2); simp only [show v + 2*w + x + y + 3 + 1 = v + 2*w + x + y + 4 by ring, show v + w + x + y + 2 + 1 = v + w + x + y + 3 by ring] at h; exact h
  rw [hP0]
  try simp only [gs_zero_right, gs_self]
  linear_combination (q : R)^(2*v*w + v*x + v + w^2 + w*x + 2*w*y + 5*w + x*y + 2*x + y + 2) * qi^(v + w + x + y + 3) * gs (qi * qi) (v + 2*w + x + y + 3) (v + w + x + y + 3) * gs (qi * qi) (w + x + y + 1) (y) * (qq q (v + w + x + y + 3))

theorem rB0b0t1 (s : ℕ) {z1} {z2} {z3} {z4} {z5} {z6}
    (h1 : z1 = s + 1 := by qpf_nat_eq) (h2 : z2 = 0 := by qpf_nat_eq) (h3 : z3 = s := by qpf_nat_eq) (h4 : z4 = 0 := by qpf_nat_eq) (h5 : z5 = s := by qpf_nat_eq) (h6 : z6 = s + 1 := by qpf_nat_eq) :
    0 =
      qi ^ z1 * ((q : R) ^ z2 * (gs (qi * qi) z3 z4 * gs (qi * qi) z5 z6)) := by
  subst z1 z2 z3 z4 z5 z6

  rw [gs_gt (qi * qi) (s) (s + 1) (by omega)]
  try simp only [gs_zero_right, gs_self]
  linear_combination 0

theorem rBp2c0t1 (x v : ℕ) {z1} {z2} {z3} {z4} {z5} {z6}
    (h1 : z1 = v + x + 2 := by qpf_nat_eq) (h2 : z2 = v*x + v + x + 1 := by qpf_nat_eq) (h3 : z3 = x := by qpf_nat_eq) (h4 : z4 = 0 := by qpf_nat_eq) (h5 : z5 = v + x + 1 := by qpf_nat_eq) (h6 : z6 = v + x + 2 := by qpf_nat_eq) :
    0 =
      qi ^ z1 * ((q : R) ^ z2 * (gs (qi * qi) z3 z4 * gs (qi * qi) z5 z6)) := by
  subst z1 z2 z3 z4 z5 z6

  rw [gs_gt (qi * qi) (v + x + 1) (v + x + 2) (by omega)]
  try simp only [gs_zero_right, gs_self]
  linear_combination 0

theorem cco_zero_of_gt (a b j t : ℕ) (h : a + b < j) : cco q a b j t = 0 := by
  have hj : ¬ j ≤ a := by omega
  simp only [cco, nM, gp, if_neg hj]
  split_ifs with ht
  · rw [show t = 0 by omega, show a + b - j = 0 by omega, min_eq_right (Nat.zero_le a),
      gs_gt _ (a + b - 0 + 0) j (by omega)]
    ring
  · rfl

macro "qpf_leaf" : tactic => `(tactic| simp (disch := omega) only [if_pos, if_neg, min_eq_left, min_eq_right,
  max_eq_left, max_eq_right, if_true, mul_zero, add_zero, zero_add, pow_zero, one_mul])

set_option maxHeartbeats 4000000 in
theorem cco_rec (a b j t : ℕ) :
    cco q a (b + 1) (j + 1) t =
      qi ^ (j + 1) * (if b ≤ j then (if t = 0 then 0 else cco q a b (j + 1) (t - 1))
        else cco q a b (j + 1) t) +
      (q : R) ^ ((b - j) + (j - b)) * (((q : R) * q) ^ t * cco q a b j t +
        (if j + 1 ≤ a then (if t = 0 then 0 else (q : R) * ((q : R) * q) ^ (t - 1) * cco q a b j (t - 1))
          else 0)) := by
  by_cases hz : a + b < j
  · have z0 : ∀ t, cco q a (b + 1) (j + 1) t = 0 := fun t => cco_zero_of_gt q _ _ _ _ (by omega)
    have z1 : ∀ t, cco q a b (j + 1) t = 0 := fun t => cco_zero_of_gt q _ _ _ _ (by omega)
    have z2 : ∀ t, cco q a b j t = 0 := fun t => cco_zero_of_gt q _ _ _ _ hz
    simp only [z0, z1, z2]
    split_ifs <;> simp
  simp only [cco, nM, gp]
  rcases Nat.lt_or_ge j a with hA | hA
  · rcases Nat.lt_or_ge j b with hb | hb
    · obtain ⟨r, rfl⟩ : ∃ r, a = j + 1 + r := ⟨a - (j + 1), by omega⟩
      obtain ⟨s, rfl⟩ : ∃ s, b = j + 1 + s := ⟨b - (j + 1), by omega⟩
      rcases t with _ | p
      · qpf_leaf; exact rA1t0 q j r s
      rcases Nat.lt_or_ge j (p + 1) with ht | ht
      · rcases Nat.eq_or_lt_of_le ht with ht | ht
        · have e : j = p := by omega
          subst e
          qpf_leaf
          exact rA1top q j r s
        · qpf_leaf
      obtain ⟨u, rfl⟩ : ∃ u, j = p + 1 + u := ⟨j - (p + 1), by omega⟩
      qpf_leaf; exact rA1mid q p u s r
    · obtain ⟨r, rfl⟩ : ∃ r, a = j + 1 + r := ⟨a - (j + 1), by omega⟩
      obtain ⟨s, rfl⟩ : ∃ s, j = b + s := ⟨j - b, by omega⟩
      rcases t with _ | p
      · qpf_leaf; exact rA2t0 q b s r
      rcases Nat.lt_or_ge b (p + 1) with ht | ht
      · rcases Nat.eq_or_lt_of_le ht with ht | ht
        · have e : b = p := by omega
          subst e
          qpf_leaf; exact rA2top q b s r
        · qpf_leaf
      obtain ⟨u, rfl⟩ : ∃ u, b = p + 1 + u := ⟨b - (p + 1), by omega⟩
      qpf_leaf; exact rA2mid q p u s r
  · rcases Nat.eq_or_lt_of_le hA with hA | hA
    · subst hA
      rcases Nat.lt_or_ge a b with hb | hb
      · obtain ⟨s, rfl⟩ : ∃ s, b = a + 1 + s := ⟨b - (a + 1), by omega⟩
        rcases Nat.lt_or_ge a t with ht | ht
        · qpf_leaf
        obtain ⟨u, rfl⟩ : ∃ u, a = t + u := ⟨a - t, by omega⟩
        qpf_leaf; exact rB0a q t u s
      · obtain ⟨s, rfl⟩ : ∃ s, a = b + s := ⟨a - b, by omega⟩
        rcases b with _ | b
        · rcases t with _ | t
          · qpf_leaf; exact rB0b0t0 q s
          · rcases t with _ | t
            · qpf_leaf; exact rB0b0t1 q s
            · qpf_leaf
        rcases t with _ | w
        · qpf_leaf; exact rB0bt0 q b s
        rcases Nat.lt_or_ge (b + 1) (w + 1) with ht | ht
        · qpf_leaf
        obtain ⟨u, hu⟩ : ∃ u, b = w + u := ⟨b - w, by omega⟩
        subst hu
        qpf_leaf; exact rB0bmid q w u s
    · obtain ⟨v, rfl⟩ : ∃ v, j = a + 1 + v := ⟨j - (a + 1), by omega⟩
      rcases Nat.lt_or_ge (a + 1 + v) b with hb | hb
      · obtain ⟨s, rfl⟩ : ∃ s, b = a + 1 + v + 1 + s := ⟨b - (a + 1 + v + 1), by omega⟩
        rcases Nat.lt_or_ge a t with ht | ht
        · qpf_leaf
        obtain ⟨u, rfl⟩ : ∃ u, a = t + u := ⟨a - t, by omega⟩
        qpf_leaf; exact rBp1 q t u v s
      · obtain ⟨c, hc⟩ : ∃ c, a + b = a + 1 + v + c := ⟨a + b - (a + 1 + v), by omega⟩
        obtain ⟨x, rfl⟩ : ∃ x, a = c + x := ⟨a - c, by omega⟩
        obtain rfl : b = c + 1 + v := by omega
        rcases t with _ | w
        · qpf_leaf; exact rBp2t0 q c x v
        rcases Nat.lt_or_ge c (w + 1) with ht | ht
        · by_cases h0 : c = 0 ∧ w = 0
          · obtain ⟨rfl, rfl⟩ := h0
            qpf_leaf; exact rBp2c0t1 q x v
          · qpf_leaf
        obtain ⟨y, rfl⟩ : ∃ y, c = w + 1 + y := ⟨c - (w + 1), by omega⟩
        qpf_leaf; exact rBp2mid q w y x v


theorem F_rec (a b j : ℕ) :
    F q a (b + 1) (j + 1) =
      C (qi ^ (j + 1)) * ((if b ≤ j then X else 1) * F q a b (j + 1)) +
      C ((q : R) ^ ((b - j) + (j - b))) * ((if j + 1 ≤ a then 1 + C (q : R) * X else 1) *
        (F q a b j).comp (C ((q : R) * q) * X)) := by
  ext t
  have hcomp : ∀ n, ((F q a b j).comp (C ((q : R) * q) * X)).coeff n = ((q : R) * q) ^ n * cco q a b j n := by
    intro n
    rw [F, Polynomial.sum_comp]
    simp only [monomial_comp, finset_sum_coeff, mul_pow, ← C_pow, coeff_C_mul, coeff_C_mul_X_pow,
      ← mul_assoc]
    rw [sum_eq_single n]
    · rw [← C_mul, coeff_C_mul_X_pow, if_pos rfl]
      ring
    · intro i _ hi
      simp only [← C_pow, ← C_mul, coeff_C_mul_X_pow, if_neg (Ne.symm hi)]
    · intro hn; rw [mem_range] at hn; simp [cco_eq_zero q a b j n (by omega)]
  rw [coeff_F, cco_rec, coeff_add, coeff_C_mul, coeff_C_mul]
  congr 1
  · congr 1
    split_ifs with h1 h2
    · rw [h2, coeff_X_mul_zero]
    · obtain ⟨n, rfl⟩ : ∃ n, t = n + 1 := ⟨t - 1, by omega⟩
      rw [coeff_X_mul, coeff_F]; rfl
    · rw [one_mul, coeff_F]
  · congr 1
    split_ifs with h1 h2
    · rw [h2, add_mul, one_mul, coeff_add, hcomp, mul_assoc (C _) X, coeff_C_mul, coeff_X_mul_zero, mul_zero]
    · obtain ⟨n, rfl⟩ : ∃ n, t = n + 1 := ⟨t - 1, by omega⟩
      rw [add_mul, one_mul, coeff_add, hcomp, mul_assoc (C _) X, coeff_C_mul, coeff_X_mul, hcomp,
        Nat.add_sub_cancel]
      ring
    · rw [one_mul, hcomp, add_zero]
/-- **Every matrix coefficient in power form**: `t_{ab,j} = pbwMono · F(ζ)`. -/
theorem mc_eq_F (a b j : ℕ) :
    mc (q := q) a b j = pbwMono q ((a : ℤ) - j, ((j : ℤ) - b).toNat, ((b : ℤ) - j).toNat) *
      aeval (zetaB q) (F q a b j) := by
  induction b generalizing j with
  | zero =>
    rw [F_row_zero, aeval_C, ← Algebra.commutes, ← Algebra.smul_def]
    simp only [mc]
    rw [mcX_eq]
    rcases Nat.lt_or_ge a j with h | h
    · rw [gs_gt _ a j h, zero_smul, zero_smul]
    · congr 1
      rw [show (a : ℤ) - j = ((a - j : ℕ) : ℤ) by omega, pbwMono_nat, monoA, monoY,
        show ((j : ℤ) - (0 : ℕ)).toNat = j by omega, show (((0 : ℕ) : ℤ) - j).toNat = 0 by omega,
        pow_zero, mul_one]
  | succ b ih =>
    rcases j with _ | j
    · simp only [mc, newRow_zero]
      rw [ih, F_zero_col, F_zero_col, map_one, mul_one, mul_one]
      rw [show ((0 : ℕ) : ℤ) - (b : ℤ) = -(b : ℤ) by simp,
        show ((0 : ℕ) : ℤ) - ((b + 1 : ℕ) : ℤ) = -((b + 1 : ℕ) : ℤ) by simp]
      simp only [Int.toNat_neg_natCast, Int.toNat_natCast, Nat.cast_zero, sub_zero]
      rw [pbw_mul_gamma_neg]
    · simp only [mc, newRow_succ]
      rw [ih, ih, F_rec]
      simp only [map_add, map_mul, aeval_C]
      rw [← C_mul, mul_assoc (pbwMono q _), (aeval_zeta_commute q (zeta_mul_gamma q) _).eq,
        ← mul_assoc, term1, mul_assoc _ (aeval (zetaB q) (F q a b j)) (δ q), aeval_mul_delta,
        ← mul_assoc _ (δ q), term2]
      simp only [← Algebra.smul_def, smul_mul_assoc, mul_smul_comm, mul_add, mul_assoc]

end PowerForm

section Field

open Polynomial

variable {K : Type*} [CommRing K] [IsDomain K] (q : Kˣ)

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

omit [IsDomain K] in
/-- `ev : K[X] → O_q(SU(2))`, `X ↦ ζ`, is injective: the `ζ^n = β^n γ^n` are PBW monomials. -/
theorem ev_injective : Function.Injective (ev q) := by
  rw [injective_iff_map_eq_zero]
  intro P hP
  have hli : LinearIndependent K (fun n : ℕ => zetaB q ^ n) := by
    have h := (pbwMono_linearIndependent (R := K) q).comp (fun n : ℕ => ((0 : ℤ), n, n))
      (fun a b h => by simpa using congrArg (fun i : MonoIdx => i.2.1) h)
    convert h using 1
    funext n
    simp only [Function.comp_apply]
    rw [← monoY_diag, ← monoA_zero]
    simpa using (pbwMono_nat q 0 n n).symm
  have hsum : ∑ n ∈ P.support, P.coeff n • zetaB q ^ n = 0 := by
    rw [← hP, ev, aeval_eq_sum_range' (n := P.natDegree + 1)]
    · apply Finset.sum_subset
      · intro n hn
        exact mem_range.mpr (Nat.lt_succ_of_le (le_natDegree_of_mem_supp n hn))
      · intro n _ hn
        rw [notMem_support_iff.mp hn, zero_smul]
    · exact Nat.lt_succ_self _
  ext n
  by_cases hn : n ∈ P.support
  · exact (linearIndependent_iff'.mp hli) P.support (fun n => P.coeff n) hsum n hn
  · simpa using notMem_support_iff.mp hn

variable {q} in
/-- An `L`-eigenpolynomial with eigenvalue `lam l` and zero `X^l` coefficient vanishes. -/
theorem eq_zero_of_eigen (hp : ∀ m : ℕ, ((q : K) * q) ^ (m + 1) ≠ 1) {l : ℕ} {P : K[X]}
    (hL : Lp q P = lam q l • P) (hc : P.coeff l = 0) : P = 0 := by
  suffices h : ∀ m, P ∈ degreeLT K m → P = 0 from
    h (P.natDegree + 1) (mem_degreeLT.mpr ((degree_le_natDegree).trans_lt
      (by exact_mod_cast Nat.lt_succ_self _)))
  intro m
  induction m with
  | zero => exact eq_zero_of_mem_degreeLT_zero
  | succ m ih =>
    intro hP
    apply ih
    have hcm : P.coeff m = 0 := by
      have h := (Lp_sub_coeff q m (lam q l) hP).2
      rw [hL, sub_self, coeff_zero] at h
      rcases lt_trichotomy m l with hml | rfl | hml
      · exact (mul_eq_zero.mp h.symm).resolve_left
          (sub_ne_zero.mpr (lam_injective_of_not_root q hp hml).symm)
      · exact hc
      · exact (mul_eq_zero.mp h.symm).resolve_left
          (sub_ne_zero.mpr (lam_injective_of_not_root q hp hml))
    rw [mem_degreeLT, degree_lt_iff_coeff_zero] at hP ⊢
    intro k hk
    rcases eq_or_lt_of_le hk with h | h
    · rw [← Nat.cast_inj (R := WithBot ℕ)] at h
      have : k = m := by exact_mod_cast h.symm
      rw [this, hcm]
    · exact hP k (by exact_mod_cast h)

variable {q} in
/-- **The degree-`2l` middle coefficient is the little q-Jacobi polynomial.** For `q²` not a
root of unity, `b · mc l l l = c · p_l(ζ)` with `b`, the leading coefficient of `p_l`, nonzero:
over a field, `mc l l l` is a scalar multiple of `p_l(ζ)`, for every `l`. -/
theorem mc_middle_eq_smul_jacobiPoly (hp : ∀ m : ℕ, ((q : K) * q) ^ (m + 1) ≠ 1) (l : ℕ) :
    (jacobiPoly q l).coeff l ≠ 0 ∧ ∃ c : K,
      (jacobiPoly q l).coeff l • mc (q := q) l l l = c • ev q (jacobiPoly q l) := by
  obtain ⟨P, hP⟩ := mc_middle_mem q l
  have hev : ev q P = mc (q := q) l l l := hP
  have hL : Lp q P = lam q l • P := by
    apply ev_injective q
    rw [ev_Lp, hev, lap_mc_middle, map_smul, hev]
    rfl
  refine ⟨coeff_jacobiPoly_ne_zero q hp l, P.coeff l, ?_⟩
  have hQ : (jacobiPoly q l).coeff l • P - P.coeff l • jacobiPoly q l = 0 := by
    apply eq_zero_of_eigen hp (l := l)
    · rw [map_sub, map_smul, map_smul, Lp_jacobiPoly, hL, smul_sub, smul_comm (lam q l),
        smul_comm (lam q l)]
    · rw [coeff_sub, coeff_smul, coeff_smul, smul_eq_mul, smul_eq_mul, mul_comm, sub_self]
  rw [← hev, ← map_smul, sub_eq_zero.mp hQ, map_smul]

/-- **The scalar.** Over a domain with `q²` not a root of unity, `p_l(0) ≠ 0` and
`p_l(0) · t^l_{ll} = p_l(ζ)`: the middle coefficient is the little q-Jacobi polynomial normalised
to value `1` at `ζ = 0`, i.e. the scalar in front of `p_l(ζ)` is `1 / p_l(0)`. -/
theorem mc_middle_normalised (hp : ∀ m : ℕ, ((q : K) * q) ^ (m + 1) ≠ 1) (l : ℕ) :
    (jacobiPoly q l).coeff 0 ≠ 0 ∧
      (jacobiPoly q l).coeff 0 • mc (q := q) l l l = ev q (jacobiPoly q l) := by
  obtain ⟨P, hP⟩ := mc_middle_mem q l
  have hev : ev q P = mc (q := q) l l l := hP
  have hP0 : P.coeff 0 = 1 := by
    rw [← counit_aeval_zetaB, ← counit_mc_middle q l, ← hev]; rfl
  have hL : Lp q P = lam q l • P := by
    apply ev_injective q
    rw [ev_Lp, hev, lap_mc_middle, map_smul, hev]
    rfl
  have hlead := coeff_jacobiPoly_ne_zero q hp l
  have hQ : (jacobiPoly q l).coeff l • P - P.coeff l • jacobiPoly q l = 0 := by
    apply eq_zero_of_eigen hp (l := l)
    · rw [map_sub, map_smul, map_smul, Lp_jacobiPoly, hL, smul_sub, smul_comm (lam q l),
        smul_comm (lam q l)]
    · rw [coeff_sub, coeff_smul, coeff_smul, smul_eq_mul, smul_eq_mul, mul_comm, sub_self]
  have hQ' := sub_eq_zero.mp hQ
  -- constant terms: lead = P_l · p(0)
  have h0 : (jacobiPoly q l).coeff l = P.coeff l * (jacobiPoly q l).coeff 0 := by
    have := congrArg (fun f : K[X] => f.coeff 0) hQ'
    simpa [coeff_smul, hP0] using this
  have hpoly : (jacobiPoly q l).coeff 0 • P = jacobiPoly q l := by
    apply smul_right_injective K[X] hlead
    simp only
    rw [smul_comm, hQ', smul_smul, h0, mul_comm]
  refine ⟨fun h0' => hlead (by rw [h0, h0', mul_zero]), ?_⟩
  rw [← hev, ← map_smul, hpoly]

end Field

end QOU.QuantumGroup.QuantumPlaneCoactionSpectrum
