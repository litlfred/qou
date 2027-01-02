import CompactQuantumMetrics.OqSU2SpinCorep
import CompactQuantumMetrics.OqSU2PeterWeylFiltration

/-!
# Quantum Peter–Weyl for `O_q(SU(2))`

Let `D^n_ij = spinCoeff q n i j` be the matrix coefficients of the spin-`n/2` corepresentation,
`h` the Haar state and `S` the antipode. When `q^k − 1` is a unit for every `k > 0`:

* `haarState_spinCoeff_antipode`: `h(D^m_ak S(D^n_lb)) = 0` unless `m = n`, `a = b`, `k = l`, and then
  it is `q^{2k} / (1 + q² + ⋯ + q^{2n})`;
* `haarState_antipode_spinCoeff`: `h(S(D^n_lb) D^m_ak) = 0` unless `m = n`, `a = b`, `k = l`, and then
  it is `q^{2(n−a)} / (1 + q² + ⋯ + q^{2n})`;
* `span_spinCoeff` and `spinBasis`: the `D^n_ij`, over all `n` and `0 ≤ i, j ≤ n`, form a basis of
  `O_q(SU(2))`.

The weights depend on the column index in the first formula and on the row index in the second.
This is the twist: `h` is not a trace.

## Proof

A linear map `T` between two spin corepresentations that commutes with the coaction also commutes
with every functional applied to the matrix entries. Three functionals are enough: `ε ∘ E` and
`ε ∘ F` shift the index, and a torus character compares the highest weights. They give `T = 0` for
`m ≠ n` and `T` scalar for `m = n` (`coMap_eq`). Averaging a matrix unit with `h` produces such a map,
which leaves one unknown `c_k` for each column `k`. Torus invariance removes the terms `k ≠ l`,
`h ∘ F = 0` gives `c_{k+1} = q² c_k`, and `∑_k D_ak S(D_ka) = 1` gives `∑ c_k = 1`. The second formula
follows from the modular property `h(xy) = h(y σ(x))`.

For completeness, `D^n_ij` is a unit times one ordered monomial of degree `n` plus monomials of lower
degree (`raw_lead`), and every ordered monomial is the leading one of exactly one coefficient.
Independence follows from the first formula.

Base ring: any commutative ring, `q` a unit, `q^k − 1` a unit for `k > 0`.

-- Ref: [woronowicz1987] Thm. 5.7
-- Ref: [klimyk-schmudgen1997] §4.2–4.3, Ch. 11
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqSU2.SpinCorep

open TensorProduct Finset
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.FluidDynamics.HaarFieldInvarianceFull QOU.FluidDynamics.HaarCoproductInvariance

section Weights

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "A" => OqSU2 R q
local notation "qi" => (((q⁻¹ : Rˣ) : R))
local notation "P" => (qi * qi)

/-! ## Torus weights -/

theorem transpose_torus (u v : Rˣ) (x : A) :
    transpose q (torusScaleAlgHom q u v x) = torusScaleAlgHom q u v⁻¹ (transpose q x) := by
  have : (transpose q).comp (torusScaleAlgHom q u v) =
      (torusScaleAlgHom (R := R) q u v⁻¹).comp (transpose q) := by
    apply algHom_ext <;> simp [torusScaleAlgHom]
  exact AlgHom.congr_fun this x

theorem torus_fieldMinus' (u v : Rˣ) (x : A) :
    torusScaleAlgHom q u v (fieldMinus' q x) =
      (((v⁻¹ * u⁻¹ : Rˣ) : R)) • fieldMinus' q (torusScaleAlgHom q u v x) := by
  obtain ⟨y, rfl⟩ : ∃ y, transpose q y = x := ⟨transpose q x, transpose_transpose q x⟩
  have h := transpose_torus q u v⁻¹
  rw [inv_inv] at h
  rw [fieldMinus'_transpose, ← h, ← h, torus_fieldMinus, map_smul, fieldMinus'_transpose,
    Units.val_mul]

/-- The weight of `F'^i F^j α^n` under `(α, β, γ, δ) ↦ (uα, vβ, v⁻¹γ, u⁻¹δ)`. -/
def wt (u v : Rˣ) (n i j : ℕ) : Rˣ := u ^ n * (v * u⁻¹) ^ j * (v⁻¹ * u⁻¹) ^ i

theorem torus_raw (u v : Rˣ) (n i j : ℕ) :
    torusScaleAlgHom q u v (raw q n i j) = ((wt u v n i j : Rˣ) : R) • raw q n i j := by
  induction i with
  | zero =>
    induction j with
    | zero =>
      show torusScaleAlgHom q u v (α q ^ n) = _ • (α q ^ n)
      rw [map_pow]
      simp [torusScaleAlgHom, wt, smul_pow]
    | succ j ih =>
      rw [← fieldMinus_raw, torus_fieldMinus, ih, map_smul, smul_smul]
      congr 1
      simp only [wt, pow_succ, pow_zero, mul_one, Units.val_mul]
      ring
  | succ i ih =>
    rw [raw_succ_left, torus_fieldMinus', ih, map_smul, smul_smul]
    congr 1
    simp only [wt, pow_succ, Units.val_mul]
    ring

theorem torus_spinCoeff (u v : Rˣ) (n i j : ℕ) :
    torusScaleAlgHom q u v (spinCoeff q n i j) =
      ((wt u v n i j : Rˣ) : R) • spinCoeff q n i j := by
  rw [spinCoeff, map_smul, torus_raw, smul_comm]

theorem torus_antipode (u v : Rˣ) (x : A) :
    torusScaleAlgHom q u v (antipode q x) = antipode q (torusScaleAlgHom q u⁻¹ v x) := by
  induction x using induction q with
  | h_alg r =>
    rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one, map_smul, antipode_one, map_smul, map_one]
  | h_gen i =>
    fin_cases i
    · show torusScaleAlgHom q u v (antipode q (α q)) = antipode q (torusScaleAlgHom q u⁻¹ v (α q))
      simp [torusScaleAlgHom]
    · show torusScaleAlgHom q u v (antipode q (β q)) = antipode q (torusScaleAlgHom q u⁻¹ v (β q))
      simp [torusScaleAlgHom, smul_smul, mul_comm]
    · show torusScaleAlgHom q u v (antipode q (γ q)) = antipode q (torusScaleAlgHom q u⁻¹ v (γ q))
      simp [torusScaleAlgHom, smul_smul, mul_comm]
    · show torusScaleAlgHom q u v (antipode q (δ q)) = antipode q (torusScaleAlgHom q u⁻¹ v (δ q))
      simp [torusScaleAlgHom]
  | h_add x y hx hy => simp only [map_add, hx, hy]
  | h_mul x y hx hy => rw [antipode_mul, map_mul, hx, hy, map_mul, antipode_mul]

/-! ## The fields on the matrix coefficients -/

theorem fieldMinus_spinCoeff (n i j : ℕ) :
    fieldMinus q (spinCoeff q n i j) = spinCoeff q n i (j + 1) := by
  rw [spinCoeff, map_smul, fieldMinus_raw, spinCoeff]

theorem fieldPlus_spinCoeff (n i j : ℕ) :
    fieldPlus q (spinCoeff q n i (j + 1)) = step q n j • spinCoeff q n i j := by
  rw [spinCoeff, map_smul, fieldPlus_raw, spinCoeff, smul_comm]

theorem fieldPlus_spinCoeff_zero (n i : ℕ) : fieldPlus q (spinCoeff q n i 0) = 0 := by
  rw [spinCoeff, map_smul, fieldPlus_raw_zero, smul_zero]

theorem spinCoeff_eq_zero {n j : ℕ} (i : ℕ) (h : n < j) : spinCoeff q n i j = 0 := by
  rw [spinCoeff, raw, chain_eq_zero q h, iterate_map_zero, smul_zero]

end Weights

/-! ## Comodule maps between spin corepresentations -/

section Schur

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "A" => OqSU2 K q
local notation "qi" => (((q⁻¹ : Kˣ) : K))
local notation "D" n => fun i j : Fin (n + 1) => spinCoeff q n (i : ℕ) (j : ℕ)

/-- A comodule map commutes with every functional of the matrix entries. -/
theorem coMap_functional {ι κ : Type*} [Fintype ι] [Fintype κ] {C : ι → ι → A} {E : κ → κ → A}
    {T : κ → ι → K} (hT : IsCoMap C E T) (φ : A →ₗ[K] K) (a : κ) (b : ι) :
    ∑ k, T a k * φ (C k b) = ∑ k, T k b * φ (E a k) := by
  have h := congrArg φ (hT a b)
  simpa only [map_sum, map_smul, smul_eq_mul] using h

variable (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1))

include hq

theorem isCorep (n : ℕ) : IsCorep q (D n) := spinCorep_isCorep q fun _ hk => isUnit_norm q hq hk

theorem counit_spinCoeff (n : ℕ) (i j : Fin (n + 1)) :
    counit q (spinCoeff q n i j) = if i = j then 1 else 0 := (isCorep q hq n).counit_eq i j

/-- Comparing highest weights: `T_00 = 0` unless `m = n`. -/
theorem coMap_zero_zero {m n : ℕ} {T : Fin (m + 1) → Fin (n + 1) → K}
    (hT : IsCoMap (D n) (D m) T) (hmn : m ≠ n) : T 0 0 = 0 := by
  have h := coMap_functional q hT
    ((counit q).toLinearMap ∘ₗ (torusScaleAlgHom q q q⁻¹).toLinearMap) 0 0
  simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, torus_spinCoeff, map_smul,
    counit_spinCoeff q hq, smul_eq_mul, mul_ite, mul_one, mul_zero, sum_ite_eq, sum_ite_eq',
    mem_univ, if_true] at h
  have hw : ∀ k : ℕ, wt q q⁻¹ k ((0 : Fin (m + 1)) : ℕ) ((0 : Fin (m + 1)) : ℕ) = q ^ k := by
    intro k; simp [wt]
  have hn : ((q ^ n : Kˣ) : K) * T 0 0 = ((q ^ m : Kˣ) : K) * T 0 0 := by
    have e1 : wt q q⁻¹ n ((0 : Fin (n + 1)) : ℕ) ((0 : Fin (n + 1)) : ℕ) = q ^ n := by simp [wt]
    rw [hw m, e1] at h
    linear_combination h
  have hz := zpow_sub_one_isUnit q hq (z := (n : ℤ) - m) (by omega)
  refine (hz.mul (q ^ m).isUnit).mul_left_cancel ?_
  have : ((q ^ ((n : ℤ) - m) : Kˣ) : K) * ((q ^ m : Kˣ) : K) = ((q ^ n : Kˣ) : K) := by
    rw [← Units.val_mul]; congr 1; rw [← zpow_natCast, ← zpow_add, sub_add_cancel, zpow_natCast]
  rw [mul_zero, sub_mul, one_mul, sub_mul, this, hn, sub_self]

/-- A comodule map `V_n → V_m` is `T_00` times the identity. -/
theorem coMap_eq {m n : ℕ} {T : Fin (m + 1) → Fin (n + 1) → K} (hT : IsCoMap (D n) (D m) T)
    (a : Fin (m + 1)) (b : Fin (n + 1)) : T a b = if (a : ℕ) = b then T 0 0 else 0 := by
  have hcol : ∀ a : Fin (m + 1), (a : ℕ) ≠ 0 → T a 0 = 0 := by
    intro a ha
    obtain ⟨a', ha'⟩ : ∃ a' : ℕ, (a : ℕ) = a' + 1 := ⟨a - 1, by omega⟩
    have hlt : a' < m := by have := a.2; omega
    have h := coMap_functional q hT ((counit q).toLinearMap ∘ₗ fieldPlus q)
      ⟨a', by omega⟩ 0
    simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply] at h
    rw [Finset.sum_eq_zero (fun k _ => by
      rw [show ((0 : Fin (n + 1)) : ℕ) = 0 from rfl, fieldPlus_spinCoeff_zero, map_zero,
        mul_zero]), Finset.sum_eq_single a] at h
    · rw [ha', fieldPlus_spinCoeff, map_smul,
        counit_spinCoeff q hq m ⟨a', by omega⟩ ⟨a', by omega⟩, if_pos rfl, smul_eq_mul,
        mul_one] at h
      have hu : IsUnit (step q m a') := by
        have := isUnit_norm q hq (n := m) (k := a' + 1) (by omega)
        rw [norm_succ] at this
        exact isUnit_of_mul_isUnit_right this
      exact hu.mul_right_cancel (by rw [← h, zero_mul])
    · intro k _ hk
      rcases Nat.eq_zero_or_pos (k : ℕ) with h0 | h0
      · rw [h0, fieldPlus_spinCoeff_zero, map_zero, mul_zero]
      · obtain ⟨k', hk'⟩ : ∃ k' : ℕ, (k : ℕ) = k' + 1 := ⟨k - 1, by omega⟩
        have := k.2
        rw [hk', fieldPlus_spinCoeff, map_smul,
          counit_spinCoeff q hq m ⟨a', by omega⟩ ⟨k', by omega⟩, if_neg, smul_zero, mul_zero]
        intro e
        apply hk
        apply Fin.ext
        have := congrArg Fin.val e
        simp only at this
        omega
    · intro h; exact absurd (mem_univ _) h
  have key : ∀ (b : ℕ) (hb : b < n + 1) (a : Fin (m + 1)),
      T a ⟨b, hb⟩ = if (a : ℕ) = b then T 0 0 else 0 := by
    intro b
    induction b with
    | zero =>
      intro hb a
      by_cases ha : (a : ℕ) = 0
      · rw [if_pos ha]; congr 1; exact Fin.ext ha
      · rw [if_neg ha]; exact hcol a ha
    | succ b ih =>
      intro hb a
      have h := coMap_functional q hT ((counit q).toLinearMap ∘ₗ fieldMinus q) a
        ⟨b, by omega⟩
      simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, fieldMinus_spinCoeff] at h
      rw [Finset.sum_eq_single (⟨b + 1, hb⟩ : Fin (n + 1)) (fun k _ hk => by
          rw [counit_spinCoeff q hq n k ⟨b + 1, hb⟩, if_neg hk, mul_zero])
          (fun h => absurd (mem_univ _) h),
        counit_spinCoeff q hq n ⟨b + 1, hb⟩ ⟨b + 1, hb⟩, if_pos rfl, mul_one] at h
      rw [h]
      have hE : ∀ k : Fin (m + 1), T k ⟨b, by omega⟩ * counit q (spinCoeff q m a (k + 1)) =
          if (a : ℕ) = k + 1 then T k ⟨b, by omega⟩ else 0 := by
        intro k
        rcases Nat.lt_or_ge (k + 1 : ℕ) (m + 1) with hk | hk
        · rw [counit_spinCoeff q hq m a ⟨k + 1, hk⟩, mul_ite, mul_one, mul_zero]
          simp only [Fin.ext_iff]
        · rw [spinCoeff_eq_zero q _ (by omega), map_zero, mul_zero, if_neg]
          have := a.2; omega
      rw [Finset.sum_congr rfl fun k _ => hE k]
      simp only [ih (by omega)]
      by_cases ha : (a : ℕ) = b + 1
      · have hbm : b < m + 1 := by have := a.2; omega
        rw [if_pos ha, Finset.sum_eq_single (⟨b, hbm⟩ : Fin (m + 1))]
        · simp [ha]
        · intro k _ hk
          rw [if_neg]
          intro e; apply hk; apply Fin.ext; simp only; omega
        · intro h; exact absurd (mem_univ _) h
      · rw [if_neg ha]
        refine Finset.sum_eq_zero fun k _ => ?_
        split_ifs with h1 h2
        · omega
        · rfl
        · rfl
  exact key b b.2 a

/-! ## Twisted orthogonality -/

/-- `F S(D_{l+1,b}) = −r_l S(D_lb)`, where `r_l = q^{n−2l}` is the scale of `S(D_lb)` under the
Leibniz twist of `F`. -/
theorem fieldMinus_antipode {n l : ℕ} (hl : l + 1 < n + 1) (b : Fin (n + 1)) :
    fieldMinus q (antipode q (spinCoeff q n (l + 1) b)) =
      (-((wt (q⁻¹)⁻¹ (q⁻¹)⁻¹ n l b : Kˣ) : K)) • antipode q (spinCoeff q n l b) := by
  have hC := isCorep q hq n
  set S : Fin (n + 1) → A := fun k => antipode q (spinCoeff q n k b) with hS
  have htw : ∀ k : Fin (n + 1), torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ (S k) =
      ((wt (q⁻¹)⁻¹ (q⁻¹)⁻¹ n k b : Kˣ) : K) • S k := by
    intro k
    rw [hS]
    simp only
    rw [torus_antipode, torus_spinCoeff, map_smul]
  have h1 : ∀ a : Fin (n + 1), ∑ k : Fin (n + 1),
      (((wt (q⁻¹)⁻¹ (q⁻¹)⁻¹ n k b : Kˣ) : K) • (spinCoeff q n a (k + 1) * S k) +
        spinCoeff q n a k * fieldMinus q (S k)) = 0 := by
    intro a
    have h := congrArg (fieldMinus q) (hC.mul_antipode a b)
    rw [map_sum] at h
    have h0 : fieldMinus q (if a = b then (1 : A) else 0) = 0 := by
      split_ifs
      · exact field_one q 0 0 1
      · exact map_zero _
    rw [h0] at h
    rw [← h]
    refine Finset.sum_congr rfl fun k _ => ?_
    show _ = fieldMinus q (spinCoeff q n a k * S k)
    rw [field_leibniz, htw, mul_smul_comm]
    congr 2
    rw [← fieldMinus_spinCoeff]
  let l1 : Fin (n + 1) := ⟨l + 1, hl⟩
  have h2 : ∑ a : Fin (n + 1), antipode q (spinCoeff q n l1 a) * ∑ k : Fin (n + 1),
      (((wt (q⁻¹)⁻¹ (q⁻¹)⁻¹ n k b : Kˣ) : K) • (spinCoeff q n a (k + 1) * S k) +
        spinCoeff q n a k * fieldMinus q (S k)) = 0 :=
    Finset.sum_eq_zero fun a _ => by rw [h1, mul_zero]
  have h3 : ∀ k : ℕ, ∑ a : Fin (n + 1), antipode q (spinCoeff q n l1 a) * spinCoeff q n a k =
      if l + 1 = k then 1 else 0 := by
    intro k
    rcases Nat.lt_or_ge k (n + 1) with hk | hk
    · have := hC.antipode_mul l1 ⟨k, hk⟩
      simp only [l1, Fin.mk.injEq] at this
      exact this
    · rw [if_neg (by omega)]
      exact Finset.sum_eq_zero fun a _ => by
        rw [spinCoeff_eq_zero q (n := n) (j := k) _ (by omega), mul_zero]
  simp only [Finset.mul_sum] at h2
  rw [Finset.sum_comm] at h2
  have h4 : ∀ k : Fin (n + 1), ∑ a : Fin (n + 1), antipode q (spinCoeff q n l1 a) *
      (((wt (q⁻¹)⁻¹ (q⁻¹)⁻¹ n k b : Kˣ) : K) • (spinCoeff q n a (k + 1) * S k) +
        spinCoeff q n a k * fieldMinus q (S k)) =
      (if l = (k : ℕ) then ((wt (q⁻¹)⁻¹ (q⁻¹)⁻¹ n k b : Kˣ) : K) • S k else 0) +
        (if l + 1 = (k : ℕ) then fieldMinus q (S k) else 0) := by
    intro k
    have e : ∀ a : Fin (n + 1), antipode q (spinCoeff q n l1 a) *
        (((wt (q⁻¹)⁻¹ (q⁻¹)⁻¹ n k b : Kˣ) : K) • (spinCoeff q n a (k + 1) * S k) +
          spinCoeff q n a k * fieldMinus q (S k)) =
        ((wt (q⁻¹)⁻¹ (q⁻¹)⁻¹ n k b : Kˣ) : K) •
          ((antipode q (spinCoeff q n l1 a) * spinCoeff q n a (k + 1)) * S k) +
        (antipode q (spinCoeff q n l1 a) * spinCoeff q n a k) * fieldMinus q (S k) := by
      intro a; rw [mul_add, mul_smul_comm, mul_assoc, mul_assoc]
    rw [Finset.sum_congr rfl fun a _ => e a, Finset.sum_add_distrib, ← Finset.smul_sum,
      ← Finset.sum_mul, ← Finset.sum_mul, h3, h3]
    congr 1
    · by_cases hlk : l = (k : ℕ)
      · rw [if_pos (by omega), if_pos hlk, one_mul]
      · rw [if_neg (by omega), if_neg hlk, zero_mul, smul_zero]
    · split_ifs <;> simp
  rw [Finset.sum_congr rfl fun k _ => h4 k, Finset.sum_add_distrib,
    Finset.sum_eq_single (⟨l, by omega⟩ : Fin (n + 1)) (fun k _ hk => if_neg fun e =>
      hk (Fin.ext e.symm)) (fun h => absurd (mem_univ _) h),
    Finset.sum_eq_single l1 (fun k _ hk => if_neg fun e => hk (Fin.ext e.symm))
      (fun h => absurd (mem_univ _) h), if_pos rfl, if_pos rfl] at h2
  exact (eq_neg_of_add_eq_zero_right h2).trans (neg_smul (R := K) (M := A) _ _).symm

omit hq in
/-- The average of a matrix unit. -/
theorem avg_unit {m n : ℕ} (k : Fin (m + 1)) (l : Fin (n + 1)) (a : Fin (m + 1))
    (b : Fin (n + 1)) :
    avg q (haarState q) (D n) (D m) (fun k' l' => if k' = k ∧ l' = l then 1 else 0) a b =
      haarState q (spinCoeff q m a k * antipode q (spinCoeff q n l b)) := by
  rw [avg, avgArr, Finset.sum_eq_single k, Finset.sum_eq_single l]
  · simp
  · intro l' _ h; simp [h]
  · intro h; exact absurd (mem_univ _) h
  · intro k' _ h; simp [h]
  · intro h; exact absurd (mem_univ _) h

theorem haar_isCoMap {m n : ℕ} (k : Fin (m + 1)) (l : Fin (n + 1)) :
    IsCoMap (D n) (D m) fun (a : Fin (m + 1)) (b : Fin (n + 1)) =>
      haarState q (spinCoeff q m a k * antipode q (spinCoeff q n l b)) := by
  have h := avg_isCoMap (haarState_leftInvOp q hq) (isCorep q hq n) (isCorep q hq m)
    (fun k' l' => if k' = k ∧ l' = l then 1 else 0)
  have e : avg q (haarState q) (D n) (D m) (fun k' l' => if k' = k ∧ l' = l then 1 else 0) =
      fun (a : Fin (m + 1)) (b : Fin (n + 1)) => haarState q (spinCoeff q m a k * antipode q (spinCoeff q n l b)) := by
    funext a b; exact avg_unit q k l a b
  rwa [e] at h

/-- Coefficients of different spins are orthogonal. -/
theorem haar_ne {m n : ℕ} (hmn : m ≠ n) (a k : Fin (m + 1)) (l b : Fin (n + 1)) :
    haarState q (spinCoeff q m a k * antipode q (spinCoeff q n l b)) = 0 := by
  have hT := haar_isCoMap q hq k l
  have h1 := coMap_eq q hq hT a b
  have h0 := coMap_zero_zero q hq hT hmn
  (try simp only at h1 h0)
  rw [h1, h0, ite_self]

/-- Torus invariance removes the terms with `k ≠ l`. -/
theorem haar_col_ne {n : ℕ} (a k l b : Fin (n + 1)) (hkl : k ≠ l) :
    haarState q (spinCoeff q n a k * antipode q (spinCoeff q n l b)) = 0 := by
  have h := haarState_torus q q q⁻¹ (spinCoeff q n a k * antipode q (spinCoeff q n l b))
  rw [map_mul, torus_antipode, torus_spinCoeff, torus_spinCoeff, map_smul, smul_mul_smul_comm,
    map_smul, smul_eq_mul, ← Units.val_mul] at h
  have hw : wt q q⁻¹ n a k * wt q⁻¹ q⁻¹ n l b = q ^ (2 * ((l : ℤ) - k)) := by
    simp only [wt, ← zpow_natCast, ← zpow_neg_one, ← zpow_add, ← zpow_mul]
    congr 1; push_cast; ring
  rw [hw] at h
  have hz := zpow_sub_one_isUnit q hq (z := 2 * ((l : ℤ) - k)) (by
    have : (k : ℕ) ≠ l := fun e => hkl (Fin.ext e)
    omega)
  refine hz.mul_left_cancel ?_
  linear_combination h

/-- `h(D_{0,k+1} S(D_{k+1,0})) = q² h(D_{0k} S(D_{k0}))`. -/
theorem haar_step {n k : ℕ} (hk : k + 1 < n + 1) :
    haarState q (spinCoeff q n 0 (k + 1) * antipode q (spinCoeff q n (k + 1) 0)) =
      (q : K) ^ 2 * haarState q (spinCoeff q n 0 k * antipode q (spinCoeff q n k 0)) := by
  have h := haarState_fieldMinus_eq_zero q hq
    (spinCoeff q n 0 k * antipode q (spinCoeff q n (k + 1) 0))
  have hF := fieldMinus_antipode q hq hk 0
  simp only [Fin.val_zero] at hF
  rw [field_leibniz] at h
  change haarState q (fieldMinus q (spinCoeff q n 0 k) * _ + _ * fieldMinus q _) = 0 at h
  rw [hF, fieldMinus_spinCoeff, torus_antipode, torus_spinCoeff, map_smul, mul_smul_comm,
    mul_smul_comm, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul] at h
  have hw : ((wt q⁻¹⁻¹ q⁻¹⁻¹ n k 0 : Kˣ) : K) =
      (q : K) ^ 2 * ((wt q⁻¹⁻¹ q⁻¹⁻¹ n (k + 1) 0 : Kˣ) : K) := by
    rw [← Units.val_pow_eq_pow_val, ← Units.val_mul]
    congr 1
    simp only [wt, ← zpow_natCast, ← zpow_neg_one, ← zpow_add, ← zpow_mul]
    congr 1; push_cast; ring
  rw [hw] at h
  refine (wt q⁻¹⁻¹ q⁻¹⁻¹ n (k + 1) 0).isUnit.mul_left_cancel ?_
  linear_combination h

/-- **Twisted orthogonality** of the matrix coefficients of `O_q(SU(2))`:
`h(D^m_ak S(D^n_lb))` vanishes unless `m = n`, `a = b` and `k = l`, and then it is
`q^{2k} / (1 + q² + ⋯ + q^{2n})`. This is the diagonal case. -/
theorem haar_diag {n : ℕ} (a k : Fin (n + 1)) :
    haarState q (spinCoeff q n a k * antipode q (spinCoeff q n k a)) =
      (q : K) ^ (2 * (k : ℕ)) * Ring.inverse (qSqNum q n) := by
  set c : ℕ → K := fun k => haarState q (spinCoeff q n 0 k * antipode q (spinCoeff q n k 0)) with hc
  have hck : ∀ k : ℕ, k < n + 1 → c k = (q : K) ^ (2 * k) * c 0 := by
    intro k
    induction k with
    | zero => intro _; simp
    | succ k ih =>
      intro hk
      rw [hc]; simp only
      rw [haar_step q hq hk]
      have := ih (by omega)
      rw [hc] at this; simp only at this
      rw [this]; ring
  have hsum : qSqNum q n * c 0 = 1 := by
    have h := congrArg (haarState q) ((isCorep q hq n).mul_antipode 0 0)
    rw [map_sum, if_pos rfl, haarState_one] at h
    rw [← h, qSqNum, Finset.sum_mul, ← Fin.sum_univ_eq_sum_range
      (fun k => (q : K) ^ (2 * k) * c 0)]
    exact Finset.sum_congr rfl fun k _ => (hck k k.2).symm
  have hu : IsUnit (qSqNum q n) := IsUnit.of_mul_eq_one (a := _) _ hsum
  have hT := coMap_eq q hq (haar_isCoMap q hq k k) a a
  simp only [if_true] at hT
  rw [hT]
  refine (hck k k.2).trans ?_
  congr 1
  exact hu.mul_left_cancel (by rw [hsum, Ring.mul_inverse_cancel _ hu])

/-- **Twisted orthogonality**, first form: `h(D^m_ak S(D^n_lb))` is `0` unless `m = n`, `a = b` and
`k = l`, and then it is `q^{2k} / (1 + q² + ⋯ + q^{2n})`. -/
theorem haarState_spinCoeff_antipode {m n : ℕ} (a k : Fin (m + 1)) (l b : Fin (n + 1)) :
    haarState q (spinCoeff q m a k * antipode q (spinCoeff q n l b)) =
      if m = n ∧ (a : ℕ) = b ∧ (k : ℕ) = l then
        (q : K) ^ (2 * (k : ℕ)) * Ring.inverse (qSqNum q n) else 0 := by
  by_cases hmn : m = n
  · subst hmn
    by_cases hkl : k = l
    · subst hkl
      by_cases hab : (a : ℕ) = b
      · obtain rfl : a = b := Fin.ext hab
        simp only [and_self, if_true]
        exact haar_diag q hq a k
      · have h := coMap_eq q hq (haar_isCoMap q hq k k) a b
        simp only [hab, if_false] at h
        simp only [hab, false_and, and_false, if_false]
        exact h
    · rw [haar_col_ne q hq a k l b hkl, if_neg fun h => hkl (Fin.ext h.2.2)]
  · rw [haar_ne q hq hmn, if_neg fun h => hmn h.1]

/-- **Twisted orthogonality**, second form: `h(S(D^n_lb) D^m_ak)` is `0` unless `m = n`, `a = b` and
`k = l`, and then it is `q^{2(n−a)} / (1 + q² + ⋯ + q^{2n})`. -/
theorem haarState_antipode_spinCoeff {m n : ℕ} (a k : Fin (m + 1)) (l b : Fin (n + 1)) :
    haarState q (antipode q (spinCoeff q n l b) * spinCoeff q m a k) =
      if m = n ∧ (a : ℕ) = b ∧ (k : ℕ) = l then
        (q : K) ^ (2 * (n - (a : ℕ))) * Ring.inverse (qSqNum q n) else 0 := by
  rw [haarState_modular q (qSqNum_isUnit_of_not_root q hq), modularAut, torus_antipode,
    torus_spinCoeff, map_smul, mul_smul_comm, map_smul, smul_eq_mul,
    haarState_spinCoeff_antipode q hq]
  split_ifs with h
  · obtain ⟨rfl, hab, hkl⟩ := h
    rw [← mul_assoc]
    congr 1
    rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, ← Units.val_pow_eq_pow_val]
    congr 1
    have ha : (a : ℕ) ≤ m := Nat.lt_succ_iff.1 a.2
    rw [← hab, ← hkl]
    simp only [wt, ← zpow_natCast, ← zpow_neg_one, ← zpow_add, ← zpow_mul, one_mul, one_zpow]
    congr 1; push_cast [Nat.cast_sub ha]; ring
  · rw [mul_zero]

/-! ## Completeness -/

omit hq in
/-- `q^{2c} [c]_{q⁻²} = q² [c]_{q²}`. -/
theorem jk_flip (c : ℕ) : (q : K) ^ (2 * c) * jk (qi * qi) c = (q : K) ^ 2 * jk ((q : K) * q) c := by
  have hqq : (q : K) * qi = 1 := by simp
  induction c with
  | zero => simp
  | succ c ih =>
    have h1 : (q : K) ^ (2 * c) * (qi * qi) ^ c = 1 := by
      rw [pow_mul, ← mul_pow, show (q : K) ^ 2 * (qi * qi) = 1 by
        rw [show (q : K) ^ 2 * (qi * qi) = ((q : K) * qi) * ((q : K) * qi) by ring, hqq, one_mul],
        one_pow]
    rw [jk_succ, jk_succ' ((q : K) * q)]
    have h2 : (q : K) ^ (2 * (c + 1)) = (q : K) ^ 2 * (q : K) ^ (2 * c) := by ring
    rw [h2]
    linear_combination (q : K) ^ 2 * ih + (q : K) ^ 2 * h1

omit hq in
/-- `F (α^{m+1} β^b γ^c)` is a multiple of `α^m β^{b+1} γ^c` plus a term of lower degree. -/
theorem fieldMinus_monoA (m b c : ℕ) :
    fieldMinus q (monoA (R := K) q (m + 1) b c) =
      ((q : K) ^ b * (q : K) ^ c * jk (qi * qi) (m + 1 + c)) • monoA q m (b + 1) c +
        (if c = 0 then 0 else (q : K) ^ b * qi ^ (c - 1) * jk ((q : K) * q) c) •
          monoA q m b (c - 1) := by
  have hqq : (q : K) * qi = 1 := by simp
  have hc : (q : K) ^ c * qi ^ c = 1 := by rw [← mul_pow, hqq, one_pow]
  have e0 : monoA (R := K) q (m + 1) b c = (α q ^ (m + 1) * β q ^ b) * γ q ^ c := by
    rw [monoA, monoY, mul_assoc]
  rw [e0, field_leibniz, fieldMinus_alpha_beta, map_pow, (field_twist_generators q).2.2.1, smul_pow,
    smul_mul_smul_comm, Nat.add_sub_cancel, mul_assoc (α q ^ m)]
  change _ • monoA q m (b + 1) c + _ = _
  rcases c with _ | c
  · have h1 : field q 0 0 1 (γ q ^ 0) = 0 := by rw [pow_zero]; exact field_one q 0 0 1
    rw [h1, mul_zero, add_zero, if_pos rfl, zero_smul, add_zero]
    simp
  · rw [fieldMinus_gamma_pow_succ, mul_smul_comm, if_neg (Nat.succ_ne_zero c), Nat.add_sub_cancel]
    have e1 : α q ^ (m + 1) * β q ^ b * (δ q * γ q ^ c) = (q : K) ^ b •
        (monoA q m b c + (q : K) • monoA q m (b + 1) (c + 1)) := by
      rw [← mul_assoc, mul_assoc (α q ^ (m + 1)), skew_pow_left (rel_bd q), mul_smul_comm,
        smul_mul_assoc, pow_succ, mul_assoc (α q ^ m), ← mul_assoc (α q), det_left', add_mul,
        one_mul, smul_mul_assoc, mul_add, mul_smul_comm, add_mul, smul_mul_assoc]
      congr 1
      congr 1
      · rw [monoA, monoY, mul_assoc]
      · congr 1
        rw [mul_assoc, mul_assoc]
        change α q ^ m * (β q * γ q * monoY q b c) = α q ^ m * monoY q (b + 1) (c + 1)
        rw [betaGamma_mul_monoY]
    rw [e1, smul_smul, smul_add, smul_smul, add_comm (_ • monoA q m b c), ← add_assoc, ← add_smul]
    congr 1
    · congr 1
      have h2 := jk_flip q (c + 1)
      have h3 : jk (qi * qi) (m + 1 + (c + 1)) = jk (qi * qi) (c + 1) +
          (qi * qi) ^ (c + 1) * jk (qi * qi) (m + 1) := by rw [← jk_add]; congr 1; omega
      have h4 : (q : K) ^ (c + 1) * (qi * qi) ^ (c + 1) = qi ^ (c + 1) := by
        rw [mul_pow, ← mul_assoc, hc, one_mul]
      have h5 : (q : K) ^ (c + 1) * jk (qi * qi) (c + 1) =
          qi ^ c * ((q : K) * jk ((q : K) * q) (c + 1)) := by
        have h6 : qi ^ (c + 1) * (q : K) ^ (2 * (c + 1)) = (q : K) ^ (c + 1) := by
          rw [two_mul, pow_add]
          linear_combination (q : K) ^ (c + 1) * hc
        rw [← h6, mul_assoc, h2, pow_succ]
        linear_combination qi ^ c * (q : K) * jk ((q : K) * q) (c + 1) * hqq
      rw [h3]
      linear_combination (-(q : K) ^ b) * h5 - (q : K) ^ b * jk (qi * qi) (m + 1) * h4
    · congr 1; ring

/-- The ordered monomials of degree below `N`. -/
def low (N : ℕ) : Submodule K A := Submodule.span K (pbwMono q '' {i | pbwDeg i < N})

omit hq in
theorem pbwMono_mem_low {i : MonoIdx} {N : ℕ} (h : pbwDeg i < N) : pbwMono (R := K) q i ∈ low q N :=
  Submodule.subset_span ⟨i, h, rfl⟩

omit hq in
theorem monoA_mem_low {m b c N : ℕ} (h : m + b + c < N) : monoA (R := K) q m b c ∈ low q N := by
  rw [← pbwMono_nat]
  exact pbwMono_mem_low q (by simpa [pbwDeg] using h)

omit hq in
theorem monoD_mem_low {m b c N : ℕ} (h : m + b + c < N) : monoD (R := K) q m b c ∈ low q N := by
  rw [← pbwMono_neg_nat]
  exact pbwMono_mem_low q (by simpa [pbwDeg] using h)

omit hq in
theorem fieldMinus_mem_low {N : ℕ} {x : A} (hx : x ∈ low q N) : fieldMinus q x ∈ low q N := by
  suffices h : low q N ≤ (low q N).comap (fieldMinus q) from h hx
  rw [low, Submodule.span_le]
  rintro _ ⟨⟨a, b, c⟩, hi, rfl⟩
  simp only [Set.mem_setOf_eq, pbwDeg] at hi
  show fieldMinus q (pbwMono q (a, b, c)) ∈ low q N
  rcases le_or_gt a 0 with ha | ha
  · obtain ⟨n, rfl⟩ : ∃ n : ℕ, a = -(n : ℤ) := ⟨a.natAbs, by omega⟩
    rw [pbwMono_neg_nat]
    rcases c with _ | c
    · have h0 : fieldMinus q (monoD (R := K) q n b 0) = 0 := by
        rw [monoD, monoY, pow_zero, mul_one, field_leibniz, fieldMinus_delta_pow,
          fieldMinus_beta_pow, zero_mul, mul_zero, add_zero]
      rw [h0]
      exact Submodule.zero_mem _
    · rw [fieldMinus_monoD]
      exact Submodule.smul_mem _ _ (monoD_mem_low q (by omega))
  · obtain ⟨n, rfl⟩ : ∃ n : ℕ, a = ((n + 1 : ℕ) : ℤ) := ⟨a.natAbs - 1, by omega⟩
    rw [pbwMono_nat, fieldMinus_monoA]
    refine Submodule.add_mem _ (Submodule.smul_mem _ _ (monoA_mem_low q (by omega))) ?_
    split_ifs
    · rw [zero_smul]; exact Submodule.zero_mem _
    · exact Submodule.smul_mem _ _ (monoA_mem_low q (by omega))

omit hq in
/-- If every `1 + q² + ⋯ + q^{2k}` is a unit, so is every `1 + q⁻² + ⋯ + q^{−2k}`. -/
theorem isUnit_jk_of_qSqNum (hN : ∀ k : ℕ, IsUnit (qSqNum q k)) {k : ℕ} (hk : 0 < k) :
    IsUnit (jk (qi * qi) k) := by
  obtain ⟨c, rfl⟩ : ∃ c, k = c + 1 := ⟨k - 1, by omega⟩
  have h := jk_flip q (c + 1)
  have e : jk ((q : K) * q) (c + 1) = qSqNum q c := by
    simp only [jk, qSqNum, pow_mul, sq]
  rw [e] at h
  refine isUnit_of_mul_isUnit_right (x := (q : K) ^ (2 * (c + 1))) ?_
  rw [h]
  exact (q.isUnit.pow _).mul (hN c)

omit hq in
/-- Every quantum integer `1 + q⁻² + ⋯ + q^{−2(k−1)}`, `k > 0`, is a unit. -/
def QuantumIntegersUnits : Prop :=
  ∀ k : ℕ, 0 < k → IsUnit (jk ((((q⁻¹ : Kˣ) : K)) * (((q⁻¹ : Kˣ) : K))) k)

omit hq in
variable {q} in
theorem QuantumIntegersUnits.u (hJ : QuantumIntegersUnits q) {k : ℕ} (hk : 0 < k) :
    IsUnit (jk (qi * qi) k) := hJ k hk

omit hq in
/-- It is enough that every `1 + q² + ⋯ + q^{2k}` is a unit. -/
theorem quantumIntegersUnits_of_qSqNum (hN : ∀ k : ℕ, IsUnit (qSqNum q k)) :
    QuantumIntegersUnits q := fun _ hk => isUnit_jk_of_qSqNum q hN hk

omit hq in
theorem isUnit_norm_of_jk (hJ : QuantumIntegersUnits q) {n k : ℕ} (hk : k ≤ n) : IsUnit (norm q n k) := by
  refine (IsUnit.prod_iff).2 fun l hl => ?_
  have := mem_range.1 hl
  exact ((q.isUnit.pow l).mul (q.isUnit.pow l)).mul ((hJ.u (by omega)).mul (hJ.u (Nat.succ_pos l)))

theorem quantumIntegersUnits_of_not_root : QuantumIntegersUnits q := fun _ hk => isUnit_jk q hq hk

omit hq in
theorem isUnit_jk_sq_of_jk (hJ : QuantumIntegersUnits q) {k : ℕ} (hk : 0 < k) : IsUnit (jk ((q : K) * q) k) := by
  have h := jk_flip q k
  refine isUnit_of_mul_isUnit_right (x := (q : K) ^ 2) ?_
  rw [← h]
  exact (q.isUnit.pow _).mul (hJ.u hk)

theorem isUnit_jk_sq {k : ℕ} (hk : 0 < k) : IsUnit (jk ((q : K) * q) k) :=
  isUnit_jk_sq_of_jk q (quantumIntegersUnits_of_not_root q hq) hk

omit hq in
/-- **The leading monomial.** `F'^i F^j α^n`, with `i, j ≤ n`, is a unit times an ordered monomial of
degree `n`, plus monomials of lower degree. The monomial is `α^{n−i−j} β^j γ^i` if `i + j ≤ n`, and
`δ^{i+j−n} β^{n−i} γ^{n−j}` otherwise. -/
theorem raw_lead_of_jk (hJ : QuantumIntegersUnits q) {n i j : ℕ} (hi : i ≤ n) (hj : j ≤ n) :
    ∃ u : K, IsUnit u ∧ raw q n i j -
      u • pbwMono q ((n : ℤ) - i - j, min j (n - i), min i (n - j)) ∈ low q n := by
  induction j with
  | zero =>
    refine ⟨(∏ l ∈ range i, (q : K) ^ l) * descFact (qi * qi) n i, ?_, ?_⟩
    · refine ((IsUnit.prod_iff).2 fun l _ => q.isUnit.pow l).mul ((IsUnit.prod_iff).2 fun l hl => ?_)
      have := mem_range.1 hl
      exact hJ.u (by omega)
    · have hidx : (((n : ℤ) - i - (0 : ℕ), min 0 (n - i), min i (n - 0)) : MonoIdx) =
          (((n - i : ℕ) : ℤ), 0, i) := by
        refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp <;> omega
      rw [raw_zero_right, chain_eq, map_smul, map_mul, map_pow, map_pow, transpose_alpha,
        transpose_beta, hidx, pbwMono_nat, monoA, monoY, pow_zero, one_mul, sub_self]
      exact Submodule.zero_mem _
  | succ j ih =>
    obtain ⟨u, hu, hlow⟩ := ih (by omega)
    have h1 := fieldMinus_mem_low q hlow
    rw [map_sub, map_smul, fieldMinus_raw] at h1
    rcases Nat.lt_or_ge (i + j) n with h | h
    · obtain ⟨m, hm⟩ : ∃ m : ℕ, n = i + j + m + 1 := ⟨n - (i + j) - 1, by omega⟩
      have e1 : (((n : ℤ) - i - j, min j (n - i), min i (n - j)) : MonoIdx) =
          (((m + 1 : ℕ) : ℤ), j, i) := by
        refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only <;> omega
      have e2 : (((n : ℤ) - i - (j + 1 : ℕ), min (j + 1) (n - i), min i (n - (j + 1))) : MonoIdx) =
          ((m : ℤ), j + 1, i) := by
        refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only <;> omega
      rw [e1, pbwMono_nat, fieldMinus_monoA, smul_add, smul_smul, ← sub_sub] at h1
      refine ⟨_, hu.mul (((q.isUnit.pow j).mul (q.isUnit.pow i)).mul
        (hJ.u (k := m + 1 + i) (by omega))), ?_⟩
      rw [e2, pbwMono_nat]
      have h2 := Submodule.add_mem _ h1 (Submodule.smul_mem (low q n) u
        (show (if i = 0 then 0 else (q : K) ^ j * qi ^ (i - 1) * jk ((q : K) * q) i) •
          monoA q m j (i - 1) ∈ low q n from by
            split_ifs
            · rw [zero_smul]; exact Submodule.zero_mem _
            · exact Submodule.smul_mem _ _ (monoA_mem_low q (by omega))))
      rwa [sub_add_cancel] at h2
    · obtain ⟨m, hm⟩ : ∃ m : ℕ, i + j = n + m := ⟨i + j - n, by omega⟩
      obtain ⟨c, hc⟩ : ∃ c : ℕ, n = j + c + 1 := ⟨n - j - 1, by omega⟩
      have e1 : (((n : ℤ) - i - j, min j (n - i), min i (n - j)) : MonoIdx) =
          (-(m : ℤ), n - i, c + 1) := by
        refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only <;> omega
      have e2 : (((n : ℤ) - i - (j + 1 : ℕ), min (j + 1) (n - i), min i (n - (j + 1))) : MonoIdx) =
          (-((m + 1 : ℕ) : ℤ), n - i, c) := by
        refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only <;> omega
      rw [e1, pbwMono_neg_nat, fieldMinus_monoD, smul_smul] at h1
      refine ⟨_, hu.mul ((((q⁻¹).isUnit.pow c).mul (isUnit_jk_sq_of_jk q hJ (Nat.succ_pos c))).mul
        (q.isUnit.pow (n - i))), ?_⟩
      rwa [e2, pbwMono_neg_nat]

theorem raw_lead {n i j : ℕ} (hi : i ≤ n) (hj : j ≤ n) :
    ∃ u : K, IsUnit u ∧ raw q n i j -
      u • pbwMono q ((n : ℤ) - i - j, min j (n - i), min i (n - j)) ∈ low q n :=
  raw_lead_of_jk q (quantumIntegersUnits_of_not_root q hq) hi hj

/-- The indices `(n, i, j)` with `0 ≤ i, j ≤ n`. -/
abbrev SpinIdx := Σ n : ℕ, Fin (n + 1) × Fin (n + 1)

/-- The family of all matrix coefficients. -/
noncomputable def spinFamily (x : SpinIdx) : A := spinCoeff q x.1 x.2.1 x.2.2

/-- The Peter–Weyl piece: the span of the matrix coefficients `D^n_ij` with `n < N`. -/
def spinTrunc (N : ℕ) : Submodule K A := Submodule.span K (spinFamily (K := K) q '' {x | x.1 < N})

omit hq in
theorem spinCoeff_mem_spinTrunc {n i j N : ℕ} (hn : n < N) (hi : i ≤ n) (hj : j ≤ n) :
    spinCoeff q n i j ∈ spinTrunc (K := K) q N :=
  Submodule.subset_span ⟨⟨n, ⟨i, by omega⟩, ⟨j, by omega⟩⟩, hn, rfl⟩

omit hq in
theorem spinTrunc_mono {M N : ℕ} (h : M ≤ N) : spinTrunc (K := K) q M ≤ spinTrunc q N :=
  Submodule.span_mono (Set.image_mono fun _ hx => lt_of_lt_of_le hx h)

omit hq in
/-- **The Peter–Weyl pieces are the pieces of the degree filtration.** -/
theorem spinTrunc_eq_low_of_jk (hJ : QuantumIntegersUnits q) (N : ℕ) : spinTrunc (K := K) q N = low q N := by
  refine le_antisymm (Submodule.span_le.2 ?_) ?_
  · rintro _ ⟨⟨n, i, j⟩, hn, rfl⟩
    obtain ⟨u, -, h⟩ := raw_lead_of_jk q hJ (Nat.lt_succ_iff.1 i.2) (Nat.lt_succ_iff.1 j.2)
    have hn : n < N := hn
    have hi := i.2
    have hj := j.2
    have h1 : low q n ≤ low (K := K) q N :=
      Submodule.span_mono (Set.image_mono fun _ hx => lt_trans hx hn)
    have h2 := Submodule.add_mem _ (h1 h) (Submodule.smul_mem _ u (pbwMono_mem_low (K := K) q
      (i := ((n : ℤ) - i - j, min (j : ℕ) (n - i), min (i : ℕ) (n - j))) (N := N)
      (by simp only [pbwDeg]; omega)))
    rw [sub_add_cancel] at h2
    exact Submodule.smul_mem _ _ h2
  · induction N with
    | zero =>
      rw [low, Submodule.span_le]
      rintro _ ⟨i, hi, -⟩
      exact absurd hi (Nat.not_lt_zero _)
    | succ N ih =>
      rw [low, Submodule.span_le]
      rintro _ ⟨⟨a, b, c⟩, hi, rfl⟩
      simp only [Set.mem_ofPred_eq, pbwDeg] at hi
      have ih' := ih.trans (spinTrunc_mono q (Nat.le_succ N))
      rcases Nat.lt_or_ge (a.natAbs + b + c) N with h | h
      · exact ih' (pbwMono_mem_low q h)
      · have hN : N = a.natAbs + b + c := by omega
        obtain ⟨i, j, hi', hj', e⟩ : ∃ i j : ℕ, i ≤ N ∧ j ≤ N ∧
            (((N : ℤ) - i - j, min j (N - i), min i (N - j)) : MonoIdx) = (a, b, c) := by
          rcases le_or_gt 0 a with ha | ha
          · exact ⟨c, b, by omega, by omega,
              Prod.ext (by simp only; omega) (Prod.ext (by simp only; omega) (by simp only; omega))⟩
          · exact ⟨N - b, N - c, by omega, by omega,
              Prod.ext (by simp only; omega) (Prod.ext (by simp only; omega) (by simp only; omega))⟩
        obtain ⟨u, ⟨u, rfl⟩, hlow⟩ := raw_lead_of_jk q hJ hi' hj'
        rw [e] at hlow
        have hraw : raw q N i j ∈ spinTrunc (K := K) q (N + 1) := by
          have h := Submodule.smul_mem _ (norm q N i)
            (spinCoeff_mem_spinTrunc (K := K) q (Nat.lt_succ_self N) hi' hj')
          rwa [spinCoeff, smul_smul, Ring.mul_inverse_cancel _ (isUnit_norm_of_jk q hJ hi'), one_smul] at h
        have h1 := Submodule.sub_mem _ hraw (ih' hlow)
        rw [sub_sub_cancel] at h1
        have h2 := Submodule.smul_mem _ ((u⁻¹ : Kˣ) : K) h1
        rwa [smul_smul, Units.inv_mul, one_smul] at h2

theorem spinTrunc_eq_low (N : ℕ) : spinTrunc (K := K) q N = low q N :=
  spinTrunc_eq_low_of_jk q (quantumIntegersUnits_of_not_root q hq) N

omit hq in
/-- **Completeness**: the matrix coefficients of all spins span `O_q(SU(2))`. -/
theorem span_spinCoeff_of_jk (hJ : QuantumIntegersUnits q) : Submodule.span K (Set.range (spinFamily (K := K) q)) = ⊤ := by
  rw [eq_top_iff, ← pbwMono_span q, monoSpan, Submodule.span_le]
  rintro _ ⟨i, rfl⟩
  have h := (spinTrunc_eq_low_of_jk q hJ (pbwDeg i + 1)).ge (pbwMono_mem_low q (Nat.lt_succ_self _))
  exact Submodule.span_mono (Set.image_subset_range _ _) h

theorem span_spinCoeff : Submodule.span K (Set.range (spinFamily (K := K) q)) = ⊤ :=
  span_spinCoeff_of_jk q (quantumIntegersUnits_of_not_root q hq)

/-- The matrix coefficients are linearly independent, by orthogonality. -/
theorem linearIndependent_spinFamily : LinearIndependent K (spinFamily (K := K) q) := by
  rw [linearIndependent_iff']
  rintro s g hg ⟨n, a, k⟩ hx
  have h := congrArg (fun x => haarState q (x * antipode q (spinCoeff q n k a))) hg
  simp only [Finset.sum_mul, map_sum, smul_mul_assoc, map_smul, smul_eq_mul, zero_mul,
    map_zero] at h
  rw [Finset.sum_eq_single (⟨n, a, k⟩ : SpinIdx)] at h
  · have hu : IsUnit ((q : K) ^ (2 * (k : ℕ)) * Ring.inverse (qSqNum q n)) :=
      (q.isUnit.pow _).mul ((qSqNum_isUnit_of_not_root q hq n).ringInverse)
    refine hu.mul_right_cancel ?_
    rw [zero_mul, ← h, spinFamily, haar_diag q hq]
  · rintro ⟨m, a', k'⟩ _ hne
    rw [spinFamily, haarState_spinCoeff_antipode q hq, if_neg, mul_zero]
    rintro ⟨h1, h2, h3⟩
    simp only at h1
    subst h1
    obtain rfl : a' = a := Fin.ext h2
    obtain rfl : k' = k := Fin.ext h3
    exact hne rfl
  · exact fun h => absurd hx h

/-- **The Peter–Weyl basis** of `O_q(SU(2))`: the matrix coefficients `D^n_ij`, over all `n` and
`0 ≤ i, j ≤ n`. -/
noncomputable def spinBasis : Module.Basis SpinIdx K A :=
  Module.Basis.mk (linearIndependent_spinFamily q hq) (span_spinCoeff q hq).ge

theorem spinBasis_apply (x : SpinIdx) :
    spinBasis q hq x = spinCoeff q x.1 x.2.1 x.2.2 := by
  simp [spinBasis, spinFamily]

end Schur

end QOU.AlgebraicSubstrate.OqSU2.SpinCorep
