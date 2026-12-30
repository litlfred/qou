import HeckeTemperleyLieb.SeminormalDiagonalPoleOrder
import HeckeTemperleyLieb.SeminormalRep
import Mathlib.Tactic.Linarith

/-!
# prop:crystal-r-matrix-sub-lemma — pole order of the seminormal diagonal entry

**Statement.** Let `R` be a commutative ring in which `q` and every `1 - q^m`, `m ≠ 0`, are units, and let
`v` be a valuation of `R` with `v q < 1`; it measures the order at `q = 0`. Let
`ρ = ρ_T(i) = c(cell of i+1 in T) − c(cell of i in T)` be the axial distance (`c = col − row`). In the
seminormal representation the generator `σ_i` acts on the basis vector `v_T` with diagonal entry

    a_T(i) = (q − q⁻¹) / (1 − q^{−2ρ}).

Then `ρ ≠ 0`, and

* `ρ = −(m+1)`: `v(a_T(i)) = v(q)⁻¹`, a simple pole;
* `ρ = m + 1`: `v(a_T(i)) = v(q)^{2m+1}`, a zero of order `2m + 1`.

So the pole order is the indicator `𝟙[ρ ≤ −1]`. (Orientation: a column tableau has `ρ = −1` and the entry is
`−q⁻¹`, the sign-representation eigenvalue; a row tableau has `ρ = +1` and the entry is `q`.)

The units are needed for the seminormal representation to exist: they are its denominators. No field is
assumed. `generator_diag_pole_order` states this for the matrix of `σ_i` in `seminormalRepOf`.

**Scope.** This is the diagonal entry. Off-diagonal entries are not covered. No crystal hypothesis is used.

Ref: [hoefsmit1974] seminormal form; [wenzl1988] branching.
-/

namespace QOU.BraidKnot.CrystalRMatrix

open QOU.BraidKnot.SeminormalDiagonalPoleOrder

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

/-- **Pole order of the generator at a tableau.** Let `v` be a valuation with `v q < 1`, so `q = 0`
is the place, and let `ρ` be the axial distance of `T` at the generator. Then `ρ ≠ 0`; the diagonal
entry has a simple pole when `ρ ≤ -1`, and a zero of order `2ρ - 1` when `ρ ≥ 1`. The base is any
commutative ring in which `q` and every `1 - q^m`, `m ≠ 0`, are units. -/
theorem generator_diag_pole_order {R : Type*} [CommRing R] {Γ₀ : Type*}
    [LinearOrderedCommGroupWithZero Γ₀] (v : Valuation R Γ₀) {q qi : R} (hqi : q * qi = 1)
    (hg : GenericParameter.GenericUnits q) (hvq : v q < 1) {μ : YoungDiagram} {n : ℕ}
    (hμ : μ.cells.card = n + 1) (i : Fin n) (T : StandardYoungTableau μ) :
    axialDist T (i + 1) ≠ 0 ∧
    (axialDist T (i + 1) ≤ -1 →
      v (SeminormalRep.seminormalRepOf q qi hqi hg n hμ (Hecke.σ R q qi n i) T T) = (v q)⁻¹) ∧
    (1 ≤ axialDist T (i + 1) →
      v (SeminormalRep.seminormalRepOf q qi hqi hg n hμ (Hecke.σ R q qi n i) T T) =
        v q ^ (2 * axialDist T (i + 1) - 1)) := by
  have hq : IsUnit q := isUnit_iff_exists_inv.2 ⟨qi, hqi⟩
  refine ⟨axialDist_ne_zero T ⟨by omega, by omega⟩ ⟨by omega, by omega⟩, fun h => ?_, fun h => ?_⟩
  · obtain ⟨m, hm⟩ : ∃ m : ℕ, axialDist T (i + 1) = -((m : ℤ) + 1) :=
      ⟨(-axialDist T (i + 1) - 1).toNat, by omega⟩
    rw [generator_diag, hm]
    exact valuation_param_neg v hq hvq m (hg _ (by omega))
  · obtain ⟨m, hm⟩ : ∃ m : ℕ, axialDist T (i + 1) = (m : ℤ) + 1 :=
      ⟨(axialDist T (i + 1) - 1).toNat, by omega⟩
    rw [generator_diag, hm, valuation_param_pos v hq hvq m (hg _ (by omega)), ← zpow_natCast]
    congr 1; push_cast; ring

/-- In both cases the entry is regular at `q = 0` exactly when `ρ ≥ 1`: the pole order is
`poleOrderIndicator ρ`. -/
theorem generator_diag_pole_indicator {R : Type*} [CommRing R] {Γ₀ : Type*}
    [LinearOrderedCommGroupWithZero Γ₀] (v : Valuation R Γ₀) {q qi : R} (hqi : q * qi = 1)
    (hg : GenericParameter.GenericUnits q) (hvq : v q < 1) {μ : YoungDiagram} {n : ℕ}
    (hμ : μ.cells.card = n + 1) (i : Fin n) (T : StandardYoungTableau μ) :
    max 1 (v (SeminormalRep.seminormalRepOf q qi hqi hg n hμ (Hecke.σ R q qi n i) T T)) =
      (v q)⁻¹ ^ poleOrderIndicator (axialDist T (i + 1)) := by
  obtain ⟨h0, h1, h2⟩ := generator_diag_pole_order v hqi hg hvq hμ i T
  have hne : v q ≠ 0 := left_ne_zero_of_mul_eq_one (b := v qi) (by rw [← map_mul, hqi, map_one])
  have hpos : 0 < v q := zero_lt_iff.2 hne
  unfold poleOrderIndicator
  rcases lt_or_gt_of_ne h0 with h | h
  · rw [if_pos (by omega), h1 (by omega), pow_one]
    exact max_eq_right ((one_le_inv₀ hpos).2 hvq.le)
  · rw [if_neg (by omega), h2 (by omega), pow_zero]
    obtain ⟨m, hm⟩ : ∃ m : ℕ, 2 * axialDist T (i + 1) - 1 = (m : ℤ) :=
      ⟨(2 * axialDist T (i + 1) - 1).toNat, by omega⟩
    rw [hm, zpow_natCast]
    exact max_eq_left (pow_le_one₀ hpos.le hvq.le)

end QOU.BraidKnot.CrystalRMatrix
