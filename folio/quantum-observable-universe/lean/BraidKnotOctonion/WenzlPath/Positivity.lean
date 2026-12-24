import BraidKnotOctonion.SchenstedPartitionShape
import BraidKnotOctonion.WenzlPath.StarPositivity
import BraidKnotOctonion.WenzlPath.WeightSigns

/-!
# Positive Markov traces (Wenzl 1988, Theorem 3.6(a))

Let `K` be an Archimedean ordered commutative ring with square roots of its nonnegative elements, and
`L ⊇ K` a commutative star-ordered domain whose selfadjoint elements are the elements of `K`; the
example is `ℝ ⊂ ℂ` (`Scalars`). Let `p > 0` be a unit of `K` with every `1 - p^m`, `m ≠ 0`, a unit, and
`Q = p²`, which is Wenzl's `q`. For `η : L` let `tr` be the Markov trace on `H_∞` with `tr(e_n) = η`.

* `positive_iff`: `tr(x x⋆) ≥ 0` for all `x` if and only if `η` is an element of `K` that lies between
  `1/(1+Q)` and `Q/(1+Q)`, or `η = a_k(q)` for some `k ≠ 0`.
* `faithful_of_mem`: in the first case `tr(x x⋆) = 0` only for `x = 0`.
* `weight_columns`, `weight_rows`: for `η = a_k(q)` the weight of `λ` is nonzero, and then positive, if
  and only if `λ` has at most `k` columns (`k > 0`) or at most `-k` rows (`k < 0`).

At `Q = 1`, a root of unity, the formula for the weights has the denominators `1 - Q^h = 0`, and that
case is not covered.
-/

set_option autoImplicit false

namespace QOU.WenzlPath

open Finset QOU.SchurWeyl QOU.SchurWeyl.TableauCells QOU.SchurWeyl.HeckeSeparable
open QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.SemisimpleCriterion
open QOU.BraidKnot QOU.BraidKnot.SeminormalGeneral
open QOU.Mathlib (partitionShape)

/-! ## The parameters `a_k(q)` -/

section Param

variable {R : Type*} [CommRing R] (v : Rˣ) (hg : GenericUnits (v : R))

include hg

theorem isUnit_num_of_ne {d : ℤ} (hd : d ≠ 0) : IsUnit (num (v : R) ((v⁻¹ : Rˣ) : R) d) :=
  isUnit_num v.mul_inv (regular_of_genericUnits hg d.natAbs) hd le_rfl

/-- `η = a_d(q)` if and only if `a = Q^d b`, for `a = 1 - η (1 + Q)` and `b = Q - η (1 + Q)`. -/
theorem eq_coeff_iff (y : R) {d : ℤ} (hd : d ≠ 0) :
    y = coeff (v : R) ((v⁻¹ : Rˣ) : R) d ↔
      1 - y * (1 + (v : R) ^ 2) = ((v ^ (2 * d) : Rˣ) : R) * ((v : R) ^ 2 - y * (1 + (v : R) ^ 2)) := by
  have hv := v.mul_inv
  have h2 := isUnit_two (regular_of_genericUnits hg 2)
  have hN := isUnit_num_of_ne v hg hd
  have e1 := Ring.mul_inverse_cancel _ h2
  have e2 := Ring.mul_inverse_cancel _ hN
  have e3 := sub_mul_num v d
  have e4 := num_one_add v.mul_inv d
  have hS : coeff (v : R) ((v⁻¹ : Rˣ) : R) d * (1 + (v : R) ^ 2) * num (v : R) ((v⁻¹ : Rˣ) : R) d
      = num (v : R) ((v⁻¹ : Rˣ) : R) (d + 1) := by
    rw [coeff]
    linear_combination (num (v : R) ((v⁻¹ : Rˣ) : R) (d + 1)
      * (Ring.inverse (num (v : R) ((v⁻¹ : Rˣ) : R) d) * num (v : R) ((v⁻¹ : Rˣ) : R) d)) * e1
      + num (v : R) ((v⁻¹ : Rˣ) : R) (d + 1) * e2
  have hu := isUnit_sub_inv hg
  have key : 1 - y * (1 + (v : R) ^ 2)
      - ((v ^ (2 * d) : Rˣ) : R) * ((v : R) ^ 2 - y * (1 + (v : R) ^ 2))
      = ((v : R) - ((v⁻¹ : Rˣ) : R)) * num (v : R) ((v⁻¹ : Rˣ) : R) d * (1 + (v : R) ^ 2)
        * (y - coeff (v : R) ((v⁻¹ : Rˣ) : R) d) := by
    linear_combination ((v : R) ^ 2 - y * (1 + (v : R) ^ 2)) * e3
      + ((v : R) - ((v⁻¹ : Rˣ) : R)) * hS + ((v : R) - ((v⁻¹ : Rˣ) : R)) * e4 - hv
  constructor
  · intro h
    rw [← sub_eq_zero, key, h, sub_self, mul_zero]
  · intro h
    rw [← sub_eq_zero, key] at h
    exact sub_eq_zero.1 ((((hu.mul hN).mul h2).mul_right_eq_zero).1 h)

end Param

/-! ## The scalars -/

/-- `ℝ ⊂ ℂ`, for the purpose of this file. -/
structure Scalars {K L : Type*} [CommRing K] [LinearOrder K] [CommRing L] [StarRing L]
    [PartialOrder L] (φ : K →+* L) : Prop where
  nonneg_iff : ∀ x, 0 ≤ φ x ↔ 0 ≤ x
  star_map : ∀ x, star (φ x) = φ x
  exists_of_star : ∀ z, star z = z → ∃ x, φ x = z
  exists_sqrt : ∀ x : K, 0 ≤ x → ∃ y, y * y = x

section

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
  {L : Type*} [CommRing L] [StarRing L] [PartialOrder L]
  {φ : K →+* L} (hφ : Scalars φ) {p : Kˣ} (hp : 0 < (p : K)) (hg : GenericUnits (p : K))

omit [LinearOrder K] [IsStrictOrderedRing K] [StarRing L] [PartialOrder L] in
theorem map_coeff_of_ne (hg : GenericUnits (p : K)) (φ : K →+* L) {d : ℤ} (hd : d ≠ 0) :
    φ (coeff (p : K) ((p⁻¹ : Kˣ) : K) d)
      = coeff (φ (p : K)) (φ ((p⁻¹ : Kˣ) : K)) d := by
  rw [coeff, coeff, map_mul, map_mul,
    WenzlRingTransfer.map_inverse_of_isUnit φ (isUnit_two (regular_of_genericUnits hg 2)),
    WenzlRingTransfer.map_inverse_of_isUnit φ (isUnit_num_of_ne p hg hd), map_num, map_num]
  simp only [map_add, map_one, map_pow]

include hp in
theorem num_pos {d : ℤ} (hd : 0 < d) : 0 < num (p : K) ((p⁻¹ : Kˣ) : K) d := by
  obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le hd.le
  change 0 < ∑ i ∈ range m, (p : K) ^ (2 * i + 1)
  exact sum_pos (fun i _ => pow_pos hp _) ⟨0, mem_range.2 (by omega)⟩

include hp in
theorem num_neg {d : ℤ} (hd : d < 0) : num (p : K) ((p⁻¹ : Kˣ) : K) d < 0 := by
  have hi : 0 < ((p⁻¹ : Kˣ) : K) := (mul_pos_iff_of_pos_left hp).1 (p.mul_inv ▸ one_pos)
  obtain ⟨m, rfl⟩ := Int.eq_negSucc_of_lt_zero hd
  change -∑ i ∈ range (m + 1), ((p⁻¹ : Kˣ) : K) ^ (2 * i + 1) < 0
  exact neg_neg_of_pos (sum_pos (fun i _ => pow_pos hi _) ⟨0, mem_range.2 (by omega)⟩)

include hp hg in
/-- `a_d > 0` for `d` not in `{0, -1}`. -/
theorem coeff_pos {d : ℤ} (hd : d ≠ 0) (hd1 : d ≠ -1) :
    0 < coeff (p : K) ((p⁻¹ : Kˣ) : K) d := by
  have h2 := isUnit_two (regular_of_genericUnits hg 2)
  have hN := isUnit_num_of_ne p hg hd
  have hpos : ∀ x : K, 0 < x → IsUnit x → 0 < Ring.inverse x := fun x hx hu =>
    (mul_pos_iff_of_pos_left hx).1 (by rw [Ring.mul_inverse_cancel _ hu]; exact one_pos)
  refine mul_pos (hpos _ (by positivity) h2) ?_
  rcases lt_or_gt_of_ne hd with h | h
  · have h1 := num_neg hp h
    have h3 := num_neg hp (d := d + 1) (by omega)
    refine mul_pos_of_neg_of_neg h3 ?_
    by_contra h4
    have h5 := mul_nonpos_of_nonpos_of_nonneg h1.le (not_lt.1 h4)
    rw [Ring.mul_inverse_cancel _ hN] at h5
    exact absurd h5 (not_le.2 one_pos)
  · exact mul_pos (num_pos hp (by omega)) (hpos _ (num_pos hp h) hN)

variable (p φ) in
/-- The parameter of the Hecke algebra over `L`. -/
abbrev up : Lˣ := Units.map (φ : K →* L) p

omit [LinearOrder K] [IsStrictOrderedRing K] [StarRing L] [PartialOrder L] in
include hg in
theorem generic_up : GenericUnits ((up φ p : Lˣ) : L) := OcneanuRingTransfer.genericUnits_map φ p.isUnit hg

omit [IsStrictOrderedRing K] in
include hφ in
theorem star_up : star ((up φ p : Lˣ) : L) = up φ p := hφ.star_map _

omit [IsStrictOrderedRing K] in
include hφ in
theorem star_up_inv : star (((up φ p)⁻¹ : Lˣ) : L) = (((up φ p)⁻¹ : Lˣ) : L) := hφ.star_map _

include hφ hp hg in
/-- The square roots `s(d) = √(a_d a_{-d})`, selfadjoint and even. -/
theorem exists_couplings (m : ℕ) : ∃ s : ℤ → L, (∀ d, star (s d) = s d) ∧ (∀ d, s (-d) = s d) ∧
    Couplings (up φ p) m s := by
  choose r hr using hφ.exists_sqrt
  let c : ℤ → K := fun d => coeff (p : K) ((p⁻¹ : Kˣ) : K) d * coeff (p : K) ((p⁻¹ : Kˣ) : K) (-d)
  have hc : ∀ d : ℤ, 2 ≤ d.natAbs → 0 ≤ c d := fun d hd =>
    (mul_pos (coeff_pos hp hg (by omega) (by omega)) (coeff_pos hp hg (by omega) (by omega))).le
  have hc' : ∀ d, c (-d) = c d := fun d => by simp only [c, neg_neg]; exact mul_comm _ _
  let t : ℤ → K := fun d => if hd : 2 ≤ d.natAbs then r (c d) (hc d hd) else 0
  have ht : ∀ d, t (-d) = t d := fun d => by simp only [t, Int.natAbs_neg, hc']
  refine ⟨fun d => φ (t d), fun d => hφ.star_map _, fun d => congrArg φ (ht d), ?_, ?_, ?_⟩
  · simp [t]
  · simp [t]
  · intro d hd _
    have h1 : t d * t d = c d := by simp only [t, dif_pos hd]; exact hr _ _
    change φ (t d) * φ (t (-d)) = _
    rw [ht, ← map_mul, h1, map_mul, map_coeff_of_ne hg φ (by omega : d ≠ 0),
      map_coeff_of_ne hg φ (by omega : -d ≠ 0)]
    rfl

/-! ## Positivity -/

theorem projGen_mul_self {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1)
    (h2 : IsUnit (1 + q ^ 2)) {n : ℕ} (i : Fin n) :
    projGen q qi i * projGen q qi i = projGen q qi i := by
  have e1 := Ring.mul_inverse_cancel _ h2
  have e2 := Hecke.σ_quadratic R q qi n i
  rw [hqi] at e2
  have e3 : (q ^ 2 • (1 : Hecke R q qi n) - q • Hecke.σ R q qi n i)
      * (q ^ 2 • 1 - q • Hecke.σ R q qi n i)
      = (1 + q ^ 2) • (q ^ 2 • 1 - q • Hecke.σ R q qi n i) := by
    simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, e2, smul_sub,
      smul_add, smul_smul]
    match_scalars <;> first | ring1 | linear_combination q * hqi | linear_combination (-q) * hqi
  rw [projGen, smul_mul_smul_comm, e3, smul_smul]
  congr 1
  linear_combination Ring.inverse (1 + q ^ 2) * e1

theorem hstar_projGen {A : Type*} [CommRing A] [StarRing A] {q qi : A} (hs : star q = q)
    (hsi : star qi = qi) (h2 : IsUnit (1 + q ^ 2)) {n : ℕ} (i : Fin n) :
    hstar hs hsi n (projGen q qi i) = projGen q qi i := by
  have e : star (Ring.inverse (1 + q ^ 2)) = Ring.inverse (1 + q ^ 2) := by
    have h := WenzlRingTransfer.map_inverse_of_isUnit (starRingEnd A) h2
    change star _ = Ring.inverse (star _) at h
    rwa [star_add, star_one, star_pow, hs] at h
  have e2 : hstar hs hsi n (q ^ 2 • 1 - q • Hecke.σ A q qi n i)
      = q ^ 2 • 1 - q • Hecke.σ A q qi n i := by
    rw [sub_eq_add_neg, ← neg_smul, hstar_add, hstar_smul, hstar_smul, hstar_one, hstar_σ, star_neg,
      star_pow, hs]
  rw [projGen, hstar_smul, e, e2]

variable (φ p) in
/-- The Hecke algebra `H_{n+1}` over `L`. -/
abbrev HL (n : ℕ) : Type _ := Hecke L ((up φ p : Lˣ) : L) (((up φ p)⁻¹ : Lˣ) : L) n

/-- The trace is positive: `tr(x x⋆) ≥ 0`. -/
def TraceTower.IsPositive (τ : TraceTower ((up φ p : Lˣ) : L) (((up φ p)⁻¹ : Lˣ) : L)) : Prop :=
  ∀ n (x : HL φ p n), 0 ≤ τ.tr n (x * hstar (star_up hφ) (star_up_inv hφ) n x)

variable (p) in
/-- The weights over `K`. -/
noncomputable def realWeight (y : K) (μ : YoungDiagram) : K :=
  schurWeight (p : K) (1 - y * (1 + (p : K) ^ 2)) ((p : K) ^ 2 - y * (1 + (p : K) ^ 2)) μ

omit [LinearOrder K] [IsStrictOrderedRing K] [StarRing L] [PartialOrder L] in
omit [LinearOrder K] [IsStrictOrderedRing K] [StarRing L] [PartialOrder L] in
include hg in
/-- The weights of the Markov trace for `η ∈ K`. -/
theorem weight_eq {τ : TraceTower ((up φ p : Lˣ) : L) (((up φ p)⁻¹ : Lˣ) : L)} {y : K}
    (hτ : τ.IsMarkov (φ y)) : τ.IsWeight fun μ => φ (realWeight p y μ) := by
  have hN := regular_of_genericUnits (generic_up (φ := φ) hg)
  obtain ⟨W, hW⟩ := τ.exists_isWeight (Units.mul_inv _) hN
  intro n T
  rw [hW n T, (isMarkov_iff_weight (Units.mul_inv _) (generic_up hg) τ hW (φ y)).1 hτ n T.1]
  simp only [realWeight]
  rw [map_schurWeight φ hg]
  simp only [map_sub, map_mul, map_add, map_one, map_pow]
  rfl

theorem exists_shape {μ : YoungDiagram} (h : μ.cells.Nonempty) :
    ∃ (n : ℕ) (lam : Nat.Partition (n + 1)), partitionShape lam = μ := by
  obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero (card_pos.2 h).ne'
  obtain ⟨lam, hl⟩ := QOU.Mathlib.exists_partitionShape_eq μ hn
  exact ⟨n, lam, hl⟩

theorem shape_nonempty {n : ℕ} (lam : Nat.Partition (n + 1)) : (partitionShape lam).cells.Nonempty :=
  card_pos.1 (by rw [partitionShape_card_succ]; exact Nat.succ_pos n)

variable [StarOrderedRing L]

include hp hg in
/-- For `η ∈ K` the trace is positive if and only if all weights are nonnegative. -/
theorem isPositive_iff_weight {τ : TraceTower ((up φ p : Lˣ) : L) (((up φ p)⁻¹ : Lˣ) : L)} {y : K}
    (hτ : τ.IsMarkov (φ y)) : τ.IsPositive hφ ↔
      ∀ μ : YoungDiagram, μ.cells.Nonempty → 0 ≤ realWeight p y μ := by
  have hW := weight_eq hg hτ
  have key : ∀ n, (∀ x : HL φ p n, 0 ≤ τ.tr n (x * hstar (star_up hφ) (star_up_inv hφ) n x)) ↔
      ∀ lam : Nat.Partition (n + 1), 0 ≤ φ (realWeight p y (partitionShape lam)) := fun n => by
    obtain ⟨s, h1, h2, h3⟩ := exists_couplings hφ hp hg n
    exact nonneg_iff_weight (star_up hφ) (star_up_inv hφ) h1 h2 h3 (generic_up hg)
      (τ.tr_cyclic n) (W := fun μ => φ (realWeight p y μ)) (hW n)
  constructor
  · intro h μ hμ
    obtain ⟨n, lam, rfl⟩ := exists_shape hμ
    exact (hφ.nonneg_iff _).1 ((key n).1 (h n) lam)
  · intro h n
    exact (key n).2 fun lam => (hφ.nonneg_iff _).2 (h _ (shape_nonempty lam))

/-- The interval between `1/(1+Q)` and `Q/(1+Q)`. -/
def InInterval (Q y : K) : Prop := min 1 Q ≤ y * (1 + Q) ∧ y * (1 + Q) ≤ max 1 Q

theorem inInterval_iff (Q y : K) : InInterval Q y ↔
    0 ≤ sgn Q * (1 - y * (1 + Q)) ∧ sgn Q * (Q - y * (1 + Q)) ≤ 0 := by
  unfold InInterval sgn
  split_ifs with h
  · rw [min_eq_right h.le, max_eq_left h.le]
    constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
  · rw [min_eq_left (not_lt.1 h), max_eq_right (not_lt.1 h)]
    constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem ab_sub (y : K) : (1 - y * (1 + (p : K) ^ 2)) - ((p : K) ^ 2 - y * (1 + (p : K) ^ 2))
    = 1 - (p : K) ^ 2 := by ring

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem columns_iff (hg : GenericUnits (p : K)) (y : K) {k : ℕ} (hk : k ≠ 0) :
    y = coeff (p : K) ((p⁻¹ : Kˣ) : K) k ↔
      1 - y * (1 + (p : K) ^ 2) = ((p : K) ^ 2 - y * (1 + (p : K) ^ 2)) * ((p : K) ^ 2) ^ k := by
  rw [eq_coeff_iff p hg y (Int.natCast_ne_zero.2 hk), ← pow_mul,
    show (2 * (k : ℤ)) = ((2 * k : ℕ) : ℤ) by push_cast; ring, zpow_natCast,
    Units.val_pow_eq_pow_val, mul_comm (_ - _) ((p : K) ^ (2 * k))]

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem rows_iff (hg : GenericUnits (p : K)) (y : K) {k : ℕ} (hk : k ≠ 0) :
    y = coeff (p : K) ((p⁻¹ : Kˣ) : K) (-k) ↔
      (p : K) ^ 2 - y * (1 + (p : K) ^ 2) = (1 - y * (1 + (p : K) ^ 2)) * ((p : K) ^ 2) ^ k := by
  rw [eq_coeff_iff p hg y (neg_ne_zero.2 (Int.natCast_ne_zero.2 hk)), ← pow_mul,
    show (2 * -(k : ℤ)) = -((2 * k : ℕ) : ℤ) by push_cast; ring, zpow_neg, zpow_natCast,
    Units.eq_inv_mul_iff_mul_eq, Units.val_pow_eq_pow_val, mul_comm, eq_comm]

include hp hg in
/-- **`η = a_k(q)`, `k > 0`**: the weight of `λ` is positive if `λ` has at most `k` columns, and zero if
not. -/
theorem weight_columns {k : ℕ} (hk : k ≠ 0) (μ : YoungDiagram) :
    0 ≤ realWeight p (coeff (p : K) ((p⁻¹ : Kˣ) : K) k) μ ∧
      (realWeight p (coeff (p : K) ((p⁻¹ : Kˣ) : K) k) μ ≠ 0 ↔ ∀ c ∈ μ.cells, c.2 < k) := by
  have h := (columns_iff hg _ hk).1 rfl
  by_cases hμ : ∀ c ∈ μ.cells, c.2 < k
  · have h1 := schurWeight_pos_of_columns hp hg (ab_sub _) hk h hμ
    exact ⟨h1.le, iff_of_true h1.ne' hμ⟩
  · have hμ' := hμ
    push_neg at hμ'
    obtain ⟨c, hc, hck⟩ := hμ'
    have h0 : ((0, k) : ℕ × ℕ) ∈ μ.cells := (YoungDiagram.mem_cells _).2
      (μ.up_left_mem (Nat.zero_le _) hck ((YoungDiagram.mem_cells _).1 hc))
    have h1 : realWeight p (coeff (p : K) ((p⁻¹ : Kˣ) : K) k) μ = 0 :=
      schurWeight_eq_zero h0 (by rw [pow_zero, mul_one]; exact h)
    exact ⟨h1.ge, iff_of_false (fun h => h h1) hμ⟩

include hp hg in
/-- **`η = a_{-k}(q)`, `k > 0`**: the weight of `λ` is positive if `λ` has at most `k` rows, and zero if
not. -/
theorem weight_rows {k : ℕ} (hk : k ≠ 0) (μ : YoungDiagram) :
    0 ≤ realWeight p (coeff (p : K) ((p⁻¹ : Kˣ) : K) (-k)) μ ∧
      (realWeight p (coeff (p : K) ((p⁻¹ : Kˣ) : K) (-k)) μ ≠ 0 ↔ ∀ c ∈ μ.cells, c.1 < k) := by
  have h := (rows_iff hg _ hk).1 rfl
  by_cases hμ : ∀ c ∈ μ.cells, c.1 < k
  · have h1 := schurWeight_pos_of_rows hp hg (ab_sub _) hk h hμ
    exact ⟨h1.le, iff_of_true h1.ne' hμ⟩
  · have hμ' := hμ
    push_neg at hμ'
    obtain ⟨c, hc, hck⟩ := hμ'
    have h0 : ((k, 0) : ℕ × ℕ) ∈ μ.cells := (YoungDiagram.mem_cells _).2
      (μ.up_left_mem hck (Nat.zero_le _) ((YoungDiagram.mem_cells _).1 hc))
    have h1 : realWeight p (coeff (p : K) ((p⁻¹ : Kˣ) : K) (-k)) μ = 0 :=
      schurWeight_eq_zero h0 (by rw [pow_zero, mul_one]; exact h.symm)
    exact ⟨h1.ge, iff_of_false (fun h => h h1) hμ⟩

include hp hg in
/-- In the interval all weights are positive. -/
theorem weight_pos_of_mem {y : K} (hy : InInterval ((p : K) ^ 2) y) (μ : YoungDiagram) :
    0 < realWeight p y μ :=
  schurWeight_pos_of_interval hp hg (ab_sub y) ((inInterval_iff _ _).1 hy) μ

include hp hg in
/-- **Wenzl 1988, Theorem 3.6(a), positivity.** The Markov trace with parameter `η` is positive if and
only if `η` lies between `1/(1+Q)` and `Q/(1+Q)`, or `η = a_k(q)` for some `k ≠ 0`. -/
theorem positive_iff [Archimedean K] {τ : TraceTower ((up φ p : Lˣ) : L) (((up φ p)⁻¹ : Lˣ) : L)}
    {η : L} (hτ : τ.IsMarkov η) : τ.IsPositive hφ ↔
      ∃ y : K, φ y = η ∧ (InInterval ((p : K) ^ 2) y ∨
        ∃ k : ℤ, k ≠ 0 ∧ y = coeff (p : K) ((p⁻¹ : Kˣ) : K) k) := by
  constructor
  · intro h
    -- `η` is selfadjoint
    have hs : star η = η := by
      have h1 := h 1 (projGen _ _ (Fin.last 0))
      have h2 := hτ 0 1
      rw [map_one, one_mul, τ.tr_one, mul_one] at h2
      have hN := regular_of_genericUnits (generic_up (φ := φ) hg) 2
      rw [hstar_projGen (star_up hφ) (star_up_inv hφ) (isUnit_two hN),
        projGen_mul_self (Units.mul_inv _) (isUnit_two hN), h2] at h1
      exact (IsSelfAdjoint.of_nonneg h1).star_eq
    obtain ⟨y, rfl⟩ := hφ.exists_of_star η hs
    refine ⟨y, rfl, ?_⟩
    have h1 := (isPositive_iff_weight hφ hp hg hτ).1 h
    rcases interval_or_point hp hg (ab_sub y) p.mul_inv h1 with h2 | ⟨k, hk, h2 | h2⟩
    · exact Or.inl ((inInterval_iff _ _).2 h2)
    · exact Or.inr ⟨k, Int.natCast_ne_zero.2 hk, (columns_iff hg y hk).2 h2⟩
    · exact Or.inr ⟨-k, neg_ne_zero.2 (Int.natCast_ne_zero.2 hk), (rows_iff hg y hk).2 h2⟩
  · rintro ⟨y, rfl, h⟩
    refine (isPositive_iff_weight hφ hp hg hτ).2 fun μ _ => ?_
    rcases h with h | ⟨k, hk, rfl⟩
    · exact (weight_pos_of_mem hp hg h μ).le
    · obtain ⟨m, rfl | rfl⟩ := k.eq_nat_or_neg
      · exact (weight_columns hp hg (Int.natCast_ne_zero.1 hk) μ).1
      · exact (weight_rows hp hg (Int.natCast_ne_zero.1 (neg_ne_zero.1 hk)) μ).1

include hp hg in
/-- **The traces are faithful in the interval.** -/
theorem faithful_of_mem [NoZeroDivisors L]
    {τ : TraceTower ((up φ p : Lˣ) : L) (((up φ p)⁻¹ : Lˣ) : L)} {y : K}
    (hτ : τ.IsMarkov (φ y)) (hy : InInterval ((p : K) ^ 2) y) (n : ℕ) (x : HL φ p n) :
    τ.tr n (x * hstar (star_up hφ) (star_up_inv hφ) n x) = 0 ↔ x = 0 := by
  obtain ⟨s, h1, h2, h3⟩ := exists_couplings hφ hp hg n
  have hW := weight_eq hg hτ
  have hS := separated_of_genericUnits (generic_up (φ := φ) hg) (n + 1)
  have hinj : ∀ z : K, φ z = 0 → z = 0 := fun z hz =>
    le_antisymm (neg_nonneg.1 ((hφ.nonneg_iff _).1 (by rw [map_neg, hz, neg_zero])))
      ((hφ.nonneg_iff _).1 hz.ge)
  rw [null_iff (star_up hφ) (star_up_inv hφ) h1 h2 h3 (generic_up hg) hS (τ.tr_cyclic n)
    (W := fun μ => φ (realWeight p y μ)) (hW n)
    fun lam => (hφ.nonneg_iff _).2 (weight_pos_of_mem hp hg hy _).le]
  constructor
  · intro h
    apply (tabRepAll_bijective (good_wenzlScalars hS h3)).1
    erw [map_zero]
    funext lam
    exact h lam fun h0 => (weight_pos_of_mem hp hg hy _).ne' (hinj _ h0)
  · intro h lam _
    subst h
    exact map_zero _

end

end QOU.WenzlPath
