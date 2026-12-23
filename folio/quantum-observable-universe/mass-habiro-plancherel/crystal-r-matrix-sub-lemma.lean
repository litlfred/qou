import HeckeTemperleyLieb.SeminormalDiagonalPoleOrder
import HeckeTemperleyLieb.SeminormalRep
import Mathlib.RingTheory.Valuation.Basic
import Mathlib.Tactic.Linarith

/-!
# prop:crystal-r-matrix-sub-lemma — pole order of the seminormal diagonal entry

**Statement.** Let `ρ = ρ_T(i) = c(cell of i+1 in T) − c(cell of i in T)`
be the axial distance (`c = col − row`). In Hoefsmit's seminormal form the
boundary generator `σ_i` acts on the basis vector `v_T` with diagonal entry

    a_T(i) = (q − q⁻¹) / (1 − q^{−2ρ}).

(Check of the orientation: a column tableau has `ρ = −1` and the entry is
`−q⁻¹`, the sign-representation eigenvalue; a row tableau has `ρ = +1` and the
entry is `q`.)

The pole order of `a_T(i)` at `q = 0` is the indicator `𝟙[ρ ≤ −1]`:

* `ρ = −(m+1)`: `a_T(i) = q⁻¹ · (q² − 1)/(1 − q^{2(m+1)})`, and the second
  factor has numerator `−1` and denominator `1` at `q = 0`: a simple pole;
* `ρ = m + 1`: `a_T(i) = q^{2m+1} · (q² − 1)/(q^{2(m+1)} − 1)`, and the second
  factor has numerator `−1` and denominator `−1` at `q = 0`: no pole.

No crystal hypothesis is used. Until 2026-11-21 this block was stated
conditional on `conj:crystal-graph-realization`, carried as a class whose field
was the boxed identity itself.

`generator_diag_pole_order` states this for the matrix of `σ_i` in the seminormal
representation `seminormalRepOf`, which is constructed in `SeminormalRep`.

**Scope.** This is the diagonal entry. Off-diagonal entries are not covered.

Ref: [hoefsmit1974] seminormal form; [wenzl1988] branching.
-/

namespace QOU.BraidKnot.CrystalRMatrix

open QOU.BraidKnot.SeminormalDiagonalPoleOrder

variable {K : Type*} [Field K]

/-- The seminormal diagonal entry at axial distance `ρ`. -/
noncomputable def seminormalDiag (q : K) (ρ : ℤ) : K :=
  (q - q⁻¹) / (1 - q ^ (-2 * ρ))

/-- **`ρ ≤ −1`: simple pole.** The entry is `q⁻¹` times a factor whose
numerator `q² − 1` and denominator `1 − q^{2(m+1)}` are `−1` and `1` at
`q = 0`. -/
theorem seminormalDiag_of_le_neg_one {q : K} (hq : q ≠ 0) (m : ℕ)
    (hd : 1 - q ^ (2 * (m + 1)) ≠ 0) :
    seminormalDiag q (-((m : ℤ) + 1)) =
      q⁻¹ * ((q ^ 2 - 1) / (1 - q ^ (2 * (m + 1)))) := by
  unfold seminormalDiag
  have e : (-2 : ℤ) * -((m : ℤ) + 1) = ((2 * (m + 1) : ℕ) : ℤ) := by push_cast; ring
  rw [e, zpow_natCast]
  exact diag_pos_axial hq m hd

/-- **`ρ ≥ 1`: no pole.** The entry is `q^{2m+1}` times a factor whose
numerator `q² − 1` and denominator `q^{2(m+1)} − 1` are both `−1` at
`q = 0`. -/
theorem seminormalDiag_of_ge_one {q : K} (hq : q ≠ 0) (m : ℕ)
    (hd : q ^ (2 * (m + 1)) - 1 ≠ 0) :
    seminormalDiag q ((m : ℤ) + 1) =
      q ^ (2 * m + 1) * ((q ^ 2 - 1) / (q ^ (2 * (m + 1)) - 1)) := by
  unfold seminormalDiag
  have e : (-2 : ℤ) * ((m : ℤ) + 1) = -(((2 * (m + 1) : ℕ) : ℤ)) := by push_cast; ring
  rw [e, zpow_neg, zpow_natCast]
  exact diag_neg_axial hq m hd

/-- **Orientation check.** At `ρ = −1` the entry is `−q⁻¹` and at `ρ = 1` it
is `q`: the sign and trivial eigenvalues of `σ_i`. -/
theorem seminormalDiag_neg_one_and_one {q : K} (hq : q ≠ 0) (h2 : q ^ 2 ≠ 1) :
    seminormalDiag q (-1) = -q⁻¹ ∧ seminormalDiag q 1 = q := by
  have h2' : q ^ 2 - 1 ≠ 0 := sub_ne_zero.mpr h2
  have h2'' : 1 - q ^ 2 ≠ 0 := sub_ne_zero.mpr (Ne.symm h2)
  unfold seminormalDiag
  constructor
  · norm_num
    field_simp
    ring
  · norm_num
    field_simp

/-- **Axial distance of consecutive SYT entries is never zero.**
    If `T : ℕ → ℕ → ℕ` increases strictly along rows and down columns, and
    `T r₁ c₁ = i`, `T r₂ c₂ = i + 1` inside the diagram (including the intermediate
    corner `(r₂ − 1, c₂)` when `r₁ < r₂`), then `(c₂ : ℤ) − r₂ ≠ (c₁ : ℤ) − r₁`. -/
theorem syt_axial_distance_ne_zero (T : ℕ → ℕ → ℕ)
    (hrow : ∀ r c₁ c₂, c₁ < c₂ → T r c₁ < T r c₂)
    (hcol : ∀ r₁ r₂ c, r₁ < r₂ → T r₁ c < T r₂ c)
    (r₁ c₁ r₂ c₂ i : ℕ) (hi : T r₁ c₁ = i) (hi1 : T r₂ c₂ = i + 1) :
    ((c₂ : ℤ) - (r₂ : ℤ)) - ((c₁ : ℤ) - (r₁ : ℤ)) ≠ 0 := by
  intro hzero
  rcases lt_trichotomy r₁ r₂ with hlt | rfl | hgt
  · have hc : c₁ < c₂ := by omega
    have hr1 : r₁ ≤ r₂ - 1 := by omega
    have hlow : i < T (r₂ - 1) c₂ := by
      rcases eq_or_lt_of_le hr1 with heq | hlt'
      · rw [← hi, heq]
        exact hrow (r₂ - 1) c₁ c₂ hc
      · have h1 : T r₁ c₁ < T (r₂ - 1) c₁ := hcol r₁ (r₂ - 1) c₁ hlt'
        have h2 : T (r₂ - 1) c₁ < T (r₂ - 1) c₂ := hrow (r₂ - 1) c₁ c₂ hc
        omega
    have hhigh : T (r₂ - 1) c₂ < i + 1 := by
      rw [← hi1]
      exact hcol (r₂ - 1) r₂ c₂ (by omega)
    omega
  · have hc : c₁ = c₂ := by omega
    subst hc
    omega
  · have hc : c₂ < c₁ := by omega
    have h1 : T r₂ c₂ < T r₁ c₂ := hcol r₂ r₁ c₂ hgt
    have h2 : T r₁ c₂ < T r₁ c₁ := hrow r₁ c₂ c₁ hc
    omega

/-- The boxed pole-order indicator `1[ρ ≤ −1]`. -/
def poleOrderIndicator (ρ : ℤ) : ℕ :=
  if ρ ≤ -1 then 1 else 0

/-- **Boxed pole-order theorem (`prop:crystal-r-matrix-sub-lemma`).**
    For any ultrametric valuation `v` at `q = 0` (`q ≠ 0` and `v(q) < 1`, so a
    pole of order `d` has valuation `v(q)^{−d}` and regularity at `q = 0` means
    valuation `≤ 1`), and any nonzero axial distance `ρ ≠ 0`:
    * when `ρ ≤ −1`, `v(a_T(i)) = v(q)⁻¹` (pole order `1 = poleOrderIndicator ρ`);
    * when `1 ≤ ρ`, `v(a_T(i)) ≤ 1` (no pole, pole order `0 = poleOrderIndicator ρ`). -/
theorem seminormalDiag_pole_order_valuation
    {Γ₀ : Type*} [LinearOrderedCommGroupWithZero Γ₀]
    (v : Valuation K Γ₀) {q : K} (hq : q ≠ 0) (hvq : v q < 1)
    (ρ : ℤ) (hρ : ρ ≠ 0) :
    (ρ ≤ -1 → v (seminormalDiag q ρ) = (v q)⁻¹ ∧ poleOrderIndicator ρ = 1) ∧
    (1 ≤ ρ → v (seminormalDiag q ρ) ≤ 1 ∧ poleOrderIndicator ρ = 0) := by
  have hvq_pos : 0 < v q := (Valuation.pos_iff v).mpr hq
  have hvq_pow_lt : ∀ n : ℕ, 1 ≤ n → v (q ^ n) < 1 := by
    intro n hn
    rw [map_pow]
    exact pow_lt_one₀ hvq_pos.le hvq (by omega)
  have hv_q2_sub : v (q ^ 2 - 1) = 1 := by
    have hlt : v (q ^ 2) < v (1 : K) := by
      rw [map_one]
      exact hvq_pow_lt 2 (by omega)
    rw [Valuation.map_sub_eq_of_lt_right v hlt, map_one]
  refine ⟨fun hneg => ?_, fun hpos => ?_⟩
  · obtain ⟨m, hm⟩ : ∃ m : ℕ, ρ = -((m : ℤ) + 1) :=
      ⟨(-ρ - 1).toNat, by omega⟩
    have hv_den : v (1 - q ^ (2 * (m + 1))) = 1 := by
      have hlt : v (q ^ (2 * (m + 1))) < v (1 : K) := by
        rw [map_one]
        exact hvq_pow_lt (2 * (m + 1)) (by omega)
      rw [Valuation.map_sub_eq_of_lt_left v hlt, map_one]
    have hd_ne : 1 - q ^ (2 * (m + 1)) ≠ 0 := by
      intro h0
      rw [h0, map_zero] at hv_den
      exact zero_ne_one hv_den
    refine ⟨?_, by simp [poleOrderIndicator, hneg]⟩
    rw [hm, seminormalDiag_of_le_neg_one hq m hd_ne, map_mul, map_inv₀, map_div₀,
      hv_q2_sub, hv_den, div_one, mul_one]
  · obtain ⟨m, hm⟩ : ∃ m : ℕ, ρ = (m : ℤ) + 1 :=
      ⟨(ρ - 1).toNat, by omega⟩
    have hv_den : v (q ^ (2 * (m + 1)) - 1) = 1 := by
      have hlt : v (q ^ (2 * (m + 1))) < v (1 : K) := by
        rw [map_one]
        exact hvq_pow_lt (2 * (m + 1)) (by omega)
      rw [Valuation.map_sub_eq_of_lt_right v hlt, map_one]
    have hd_ne : q ^ (2 * (m + 1)) - 1 ≠ 0 := by
      intro h0
      rw [h0, map_zero] at hv_den
      exact zero_ne_one hv_den
    have hnot : ¬ ρ ≤ -1 := by omega
    refine ⟨?_, by simp [poleOrderIndicator, hnot]⟩
    rw [hm, seminormalDiag_of_ge_one hq m hd_ne, map_mul, map_pow, map_div₀,
      hv_q2_sub, hv_den, div_one, mul_one]
    exact pow_le_one₀ hvq_pos.le hvq.le

/-! ## The entry of the generator in the seminormal representation -/

open QOU.SchurWeyl QOU.SchurWeyl.Seminormal QOU.Mathlib TableauCells

/-- The diagonal entry of `σ_i` at `T` in the seminormal representation is the seminormal
parameter of the axial distance between the cells of `i + 1` and `i + 2`; generators are numbered
from `0`. Over any commutative ring in which `q` and every `1 - q^m`, `m ≠ 0`, are units. -/
theorem generator_diag {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1)
    (hg : GenericParameter.GenericUnits q) {μ : YoungDiagram} {n : ℕ} (hμ : μ.cells.card = n + 1)
    (i : Fin n) (T : StandardYoungTableau μ) :
    SeminormalRep.seminormalRepOf q qi hqi hg n hμ (Hecke.σ R q qi n i) T T
      = seminormalParam q (axialDist T (i + 1)) := by
  rw [SeminormalRep.seminormalRepOf_σ, SeminormalRep.seminormalGen, SeminormalRep.genMat_diag]

theorem seminormalParam_eq_diag (q : K) (ρ : ℤ) : seminormalParam q ρ = seminormalDiag q ρ := by
  rw [seminormalParam, seminormalDiag, Ring.inverse_eq_inv',
    GenericParameter.rzpow_eq_zpow, div_eq_mul_inv]

/-- **Pole order of the generator at a tableau.** Let `v` be a valuation with `v q < 1`, so `q = 0`
is the place, and let `ρ` be the axial distance of `T` at the generator. Then `ρ ≠ 0`; the diagonal
entry has a simple pole when `ρ ≤ -1` and no pole when `ρ ≥ 1`. -/
theorem generator_diag_pole_order {Γ₀ : Type*} [LinearOrderedCommGroupWithZero Γ₀]
    (v : Valuation K Γ₀) {q qi : K} (hqi : q * qi = 1) (hg : GenericParameter.GenericUnits q)
    (hvq : v q < 1) {μ : YoungDiagram} {n : ℕ} (hμ : μ.cells.card = n + 1) (i : Fin n)
    (T : StandardYoungTableau μ) :
    axialDist T (i + 1) ≠ 0 ∧
    (axialDist T (i + 1) ≤ -1 →
      v (SeminormalRep.seminormalRepOf q qi hqi hg n hμ (Hecke.σ K q qi n i) T T) = (v q)⁻¹) ∧
    (1 ≤ axialDist T (i + 1) →
      v (SeminormalRep.seminormalRepOf q qi hqi hg n hμ (Hecke.σ K q qi n i) T T) ≤ 1) := by
  have h0 : axialDist T (i + 1) ≠ 0 :=
    axialDist_ne_zero T ⟨by omega, by omega⟩ ⟨by omega, by omega⟩
  have h := seminormalDiag_pole_order_valuation v (left_ne_zero_of_mul_eq_one hqi) hvq _ h0
  rw [generator_diag, seminormalParam_eq_diag]
  exact ⟨h0, fun hn => (h.1 hn).1, fun hp => (h.2 hp).1⟩

end QOU.BraidKnot.CrystalRMatrix
