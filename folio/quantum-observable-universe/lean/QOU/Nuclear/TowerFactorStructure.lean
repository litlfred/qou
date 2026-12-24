import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic

/-!
# The E₀ tower factor `1/(1 − ℏ_q²)`: exact structure, mode family, and parity

Beans `qou-y3bm` (tower sum never derived), `qou-mc6a` (filament length `L_q`), `qou-b7w0`.
Thread "Derive the E₀ tower sum and filament length" (Dec 4 2026, sibling M4).
Audit: `docs/audits/2026-12-04-e0-tower-sum-filament-length.md`.

Everything here is algebraic, over an arbitrary commutative ring `K` (base ring, §7c): the
generator `q` comes with an explicit inverse `i` (`h : q * i = 1`) and `ℏ_q = 1 − i`. Divisions
are stated cleared (as products equal to `1`). Numerical evaluations are over `ℚ`. No measured
value, no `q₀`, no limit, no `sorry`.

1. `q_mul_one_sub_hbar`: `q · (1 − ℏ_q) = 1`. So `q` is the generator `1/(1 − ℏ_q)`; its
   `ℏ_q`-adic coefficients are all `1` (`q_partial`: `(1 − ℏ)·Σ_{n<N} ℏⁿ = 1 − ℏᴺ`).
2. `tower_partial`: every finite truncation of the tower is exact,
   `(1 − ℏ²)·Σ_{n<N} ℏ^{2n} = 1 − ℏ^{2N}`. No infinite series is needed to state it.
3. `tower_factor_inv`: `(1 − ℏ_q²)⁻¹ = q²/(2q − 1)`, a rational function. The canonical scale
   (U-1 class unit times the tower factor) is `m_e·(q⁴ + 1)/((q² − 1)(2q − 1))`
   (`canonical_scale_closed`).
4. `tower_is_diagonal`: the tower `Σ_{n<N} ℏ^{2n}` is the diagonal `i = j` of the product of
   the `ℏ`-expansion of `q` with itself, i.e. the sum of the squares of `q`'s jet coefficients
   weighted by `ℏ^{2n}`. It is a statement about orthogonal jet levels, not about a length.
5. `mode_tower_eq_ruled_iff`: on the algebraic `q`-Laplacian mode `k` (eigenvalue `[k]_q²`,
   no length appears) the all-plus tower is `1/(1 − ℏ²[k]²)`; it equals the ruled factor iff
   `[k]² = 1`. Mode `k = 1` has `[1] = 1` (`qint_one`).
6. Parity (`θ : q ↦ −q`, the Hecke sign automorphism of `QOU.Observations.E0ParityNoGo`):
   the U-1 class-unit factor `(q⁴ + 1)/(q²(q² − 1))` is θ-even (`classUnit_theta_even`), while
   the tower factor `q²/(2q − 1)` is not θ-homogeneous (`towerFactor_not_theta_homogeneous`).
   So after the U-1 ruling the tower factor is the **only** θ-breaking factor in the canonical
   scale; the defect comes from `ℏ_q` itself (`hbar_theta`: `ℏ_{−q} = 1 + q⁻¹`).

7. Pairing (`frobeniusDual_pair_self`): with the corpus Frobenius dual (`def:frobenius-dual-h3`),
   a state paired with its dual gives the sum of squares of its NF coefficients, so a jet-up step
   with coefficient `ℏ_q^n` has weight `ℏ_q^{2n}` with the all-plus sign. The bar pairing would
   give `−Δ₂` (`hbar_mul_bar`); the corpus does not use it.

Human-readable equivalents of each item are in the audit doc §2 and §4.
-/

set_option autoImplicit false

namespace QOU.Nuclear.TowerFactorStructure

open Finset

variable {K : Type*} [CommRing K]

/-- `ℏ_q = 1 − q⁻¹`, written with the explicit inverse `i` of `q`. -/
def hbar (i : K) : K := 1 - i

/-- `q` is the generator `1/(1 − ℏ_q)`. -/
theorem q_mul_one_sub_hbar {q i : K} (h : q * i = 1) : q * (1 - hbar i) = 1 := by
  unfold hbar; linear_combination h

/-- The `ℏ_q`-adic coefficients of `q` are all `1`: exact finite form. -/
theorem q_partial (i : K) (N : ℕ) :
    (1 - hbar i) * ∑ n ∈ range N, hbar i ^ n = 1 - hbar i ^ N :=
  mul_neg_geom_sum (hbar i) N

/-- Every finite truncation of the tower is exact. -/
theorem tower_partial (i : K) (N : ℕ) :
    (1 - hbar i ^ 2) * ∑ n ∈ range N, (hbar i ^ 2) ^ n = 1 - (hbar i ^ 2) ^ N :=
  mul_neg_geom_sum (hbar i ^ 2) N

/-- `q² (1 − ℏ_q²) = 2q − 1`. -/
theorem tower_closed {q i : K} (h : q * i = 1) : q ^ 2 * (1 - hbar i ^ 2) = 2 * q - 1 := by
  unfold hbar; linear_combination (2 * q - (q * i + 1)) * h

/-- The tower factor is `q²/(2q − 1)`: if `w` inverts `2q − 1` then `q² w` inverts `1 − ℏ_q²`. -/
theorem tower_factor_inv {q i w : K} (h : q * i = 1) (hw : (2 * q - 1) * w = 1) :
    (1 - hbar i ^ 2) * (q ^ 2 * w) = 1 := by
  linear_combination hw + w * tower_closed h

/-- The canonical scale in units of `m_e`: with `a` inverting `q²(q² − 1)` (U-1 class unit
`(q⁴+1)·a`) and `w` inverting `2q − 1`, the product `(q⁴+1)·a·q²w` inverts-to
`(q⁴ + 1)/((q² − 1)(2q − 1))`. -/
theorem canonical_scale_closed {q a w : K} (ha : a * (q ^ 2 * (q ^ 2 - 1)) = 1)
    (hw : w * (2 * q - 1) = 1) :
    (q ^ 4 + 1) * a * (q ^ 2 * w) * ((q ^ 2 - 1) * (2 * q - 1)) = q ^ 4 + 1 := by
  linear_combination (q ^ 4 + 1) * w * (2 * q - 1) * ha + (q ^ 4 + 1) * hw

/-- The tower is the diagonal of the product of `q`'s `ℏ`-expansion with itself. -/
theorem tower_is_diagonal (i : K) (N : ℕ) :
    ∑ a ∈ range N, ∑ b ∈ range N, (if a = b then hbar i ^ a * hbar i ^ b else 0)
      = ∑ n ∈ range N, (hbar i ^ 2) ^ n := by
  refine sum_congr rfl fun a ha => ?_
  rw [sum_ite_eq (range N) a (fun b => hbar i ^ a * hbar i ^ b), if_pos ha, ← pow_add,
    ← pow_mul, two_mul]

/-- Symmetric `q`-integer `[k] = Σ_{j<k} q^j q^{−(k−1−j)}` (`def:q-step`), with `i = q⁻¹`. -/
def qint (q i : K) (k : ℕ) : K := ∑ j ∈ range k, q ^ j * i ^ (k - 1 - j)

theorem qint_one (q i : K) : qint q i 1 = 1 := by simp [qint]

/-- On the algebraic `q`-Laplacian mode `k` (eigenvalue `[k]_q²`) the all-plus tower has
denominator `1 − ℏ²[k]²`; it is the ruled one iff `[k]² = 1` (when `ℏ²` is not a zero divisor). -/
theorem mode_tower_eq_ruled_iff [IsDomain K] (q i : K) (k : ℕ) (hne : hbar i ^ 2 ≠ 0) :
    1 - hbar i ^ 2 * qint q i k ^ 2 = 1 - hbar i ^ 2 ↔ qint q i k ^ 2 = 1 := by
  constructor
  · intro h
    have : hbar i ^ 2 * qint q i k ^ 2 = hbar i ^ 2 * 1 := by linear_combination -h
    exact mul_left_cancel₀ hne this
  · intro h; rw [h, mul_one]

/-- `ℏ_{−q} = 1 + q⁻¹`: the inverse of `−q` is `−i`, so `ℏ_q` is not θ-covariant. -/
theorem hbar_theta (i : K) : hbar (-i) = 1 + i := by unfold hbar; ring

/-- The U-1 class-unit factor's numerator and denominator are θ-even. -/
theorem classUnit_theta_even (q : K) :
    (-q) ^ 4 + 1 = q ^ 4 + 1 ∧ (-q) ^ 2 * ((-q) ^ 2 - 1) = q ^ 2 * (q ^ 2 - 1) := by
  constructor <;> ring

/-- The tower factor `q²/(2q − 1)` as a function on `ℚ`. -/
def towerFactorQ (x : ℚ) : ℚ := x ^ 2 / (2 * x - 1)

/-- The tower factor is not θ-homogeneous: no sign `s = ±1` has `T(−x) = s·T(x)` for all
`x`. Witness `x = 2`: `T(2) = 4/3`, `T(−2) = −4/5`. -/
theorem towerFactor_not_theta_homogeneous :
    ¬ ∃ s : ℚ, (s = 1 ∨ s = -1) ∧ ∀ x : ℚ, towerFactorQ (-x) = s * towerFactorQ x := by
  rintro ⟨s, hs, h⟩
  have h2 := h 2
  unfold towerFactorQ at h2
  rcases hs with rfl | rfl <;> norm_num at h2

/-! ## The pairing datum: which form pairs a jet-up step with its dual

`prop:jet-tower-convergence` says the weight `ℏ_q²` per level comes from each jet-up step
"pairing a Kähler form with its Frobenius dual". The corpus defines the Frobenius dual
(`def:frobenius-dual-h3`) by `⟨K^∨, b_j⟩_F = c_j` for `K = Σ c_j b_j` in NF, with the
**bilinear** Markov-trace pairing. Then `⟨K^∨, K⟩_F = Σ c_j²` whatever the Gram matrix is
(`frobeniusDual_pair_self`): a sum of squares of coefficients, never barred. For a level-`n`
state with the single jet coefficient `ℏ_q^n` this is `ℏ_q^{2n}`, all plus
(`frobeniusDual_single`, `frobeniusDual_pair_nonneg`). So the corpus's own mechanism gives the
ruled weight and the ruled sign; it cannot give the dissipative sign.

For comparison, two pairings the corpus does NOT use:
* a step `w(q)` met by its **bar image** `w(q⁻¹)` (swap `q ↔ i`): `ℏ_q · ℏ_{q⁻¹} = −Δ₂`,
  `Δ₂ = q ℏ_q² = (q−1)²/q` (`hbar_mul_bar`), bar-invariant (`delta2_bar`), tower denominator
  `(q² − q + 1)/q` (`tower_delta2_minus`);
* a modular half-twist `q` on the self-pairing: `+Δ₂`, tower denominator `(−q² + 3q − 1)/q`
  (`tower_delta2_plus`).
The ruled factor is the only one of the three that is not bar-invariant
(`towerFactor_not_bar_invariant`).
-/

/-- **The corpus Frobenius dual pairs a state with itself as the sum of squares of its NF
coefficients.** `φ = ⟨K^∨, ·⟩_F` is any linear functional with `φ(b_j) = c_j`; then
`φ(K) = Σ c_j²`. No Gram matrix and no bar enter. -/
theorem frobeniusDual_pair_self {R M ι : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (s : Finset ι) (b : ι → M) (c : ι → R) (φ : M →ₗ[R] R) (hφ : ∀ j ∈ s, φ (b j) = c j) :
    φ (∑ j ∈ s, c j • b j) = ∑ j ∈ s, c j ^ 2 := by
  rw [map_sum]
  refine sum_congr rfl fun j hj => ?_
  rw [map_smul, hφ j hj, smul_eq_mul, sq]

/-- A level-`n` state with the single jet coefficient `ℏ_q^n` has self-pairing `ℏ_q^{2n}`. -/
theorem frobeniusDual_single {M : Type*} [AddCommGroup M] [Module K M] (i : K) (n : ℕ) (b : M)
    (φ : M →ₗ[K] K) (hφ : φ b = hbar i ^ n) :
    φ (hbar i ^ n • b) = (hbar i ^ 2) ^ n := by
  rw [map_smul, hφ, smul_eq_mul, ← pow_mul, ← pow_add]; ring_nf

/-- Over an ordered ring the self-pairing weight is nonnegative: this mechanism forces the
all-plus sign. -/
theorem frobeniusDual_pair_nonneg {L ι : Type*} [CommRing L] [LinearOrder L]
    [IsStrictOrderedRing L] (s : Finset ι) (c : ι → L) : 0 ≤ ∑ j ∈ s, c j ^ 2 :=
  sum_nonneg fun j _ => sq_nonneg (c j)

/-- `Δ₂ = q ℏ_q²`. -/
def delta2 (q i : K) : K := q * hbar i ^ 2

/-- `Δ₂ · q = (q − 1)²`. -/
theorem delta2_eq {q i : K} (h : q * i = 1) : delta2 q i * q = (q - 1) ^ 2 := by
  unfold delta2 hbar; linear_combination (-2 * q + q * i + 1) * h

/-- Bar image of `ℏ_q` (swap `q ↔ i`): `ℏ_{q⁻¹} = 1 − q`. -/
theorem hbar_bar (q : K) : hbar q = 1 - q := rfl

/-- A step paired with its bar (Frobenius-basis) dual has weight `−Δ₂`. -/
theorem hbar_mul_bar {q i : K} (h : q * i = 1) : hbar i * hbar q = -delta2 q i := by
  unfold delta2 hbar; linear_combination (i - 1) * h

/-- `Δ₂` is bar-invariant: `Δ₂(i, q) = Δ₂(q, i)`. -/
theorem delta2_bar {q i : K} (h : q * i = 1) : delta2 i q = delta2 q i := by
  unfold delta2 hbar; linear_combination (q - i) * h

/-- All-plus tower in `Δ₂`: `(1 − Δ₂)·q = −q² + 3q − 1`. -/
theorem tower_delta2_plus {q i : K} (h : q * i = 1) :
    (1 - delta2 q i) * q = -q ^ 2 + 3 * q - 1 := by
  have := delta2_eq h; linear_combination -this

/-- Alternating tower in `Δ₂`: `(1 + Δ₂)·q = q² − q + 1`. -/
theorem tower_delta2_minus {q i : K} (h : q * i = 1) :
    (1 + delta2 q i) * q = q ^ 2 - q + 1 := by
  have := delta2_eq h; linear_combination this

/-- The ruled factor `q²/(2q − 1)` is not bar-invariant: `T(3) = 9/5`, `T(1/3) = −1/3`. -/
theorem towerFactor_not_bar_invariant : towerFactorQ 3 ≠ towerFactorQ 3⁻¹ := by
  unfold towerFactorQ; norm_num

/-! ## The jet coordinate: why the step is `ℏ_q = Δ₋`

Of the corpus `q`-steps `Δ₊ = q − 1`, `Δ₋ = ℏ_q`, `h` (`def:q-step`), the generator `q` has a
full jet tower only in `Δ₋`: `q = Σ_n Δ₋ⁿ`, every level populated with coefficient `1`
(`q_partial`). In `Δ₊` it is `q = 1 + Δ₊` (`q_forward`): two levels, then zero, so the
Frobenius self-pairing tower of `q` stops at `1 + Δ₊²` (the terminating picture). The bar
involution swaps the two: `ℏ_{q⁻¹} = 1 − q = −Δ₊` (`hbar_bar`), so the full tower of `q⁻¹` in `Δ₊` is
the bar image of the ruled tower (`tower_bar`). Reading: the 2026-09-03 full-tower ruling
("make use of the full tower") selects the coordinate in which the generator's every jet level
is populated, which is `Δ₋ = ℏ_q`.
-/

/-- In the forward step the generator has two jet levels: `q = 1 + Δ₊`. -/
theorem q_forward (q : K) : q = 1 + (q - 1) := by ring

/-- `q⁻¹` has the full alternating tower in `Δ₊`: `(1 + Δ₊)·Σ_{n<N}(−Δ₊)ⁿ = 1 − (−Δ₊)ᴺ`. -/
theorem qinv_forward_partial (q : K) (N : ℕ) :
    (1 + (q - 1)) * ∑ n ∈ range N, (-(q - 1)) ^ n = 1 - (-(q - 1)) ^ N := by
  have := mul_neg_geom_sum (-(q - 1)) N
  rw [sub_neg_eq_add] at this; exact this

/-- Bar image of the ruled tower denominator: `1 − ℏ_{q⁻¹}² = 1 − Δ₊²`. -/
theorem tower_bar (q : K) : 1 - hbar q ^ 2 = 1 - (q - 1) ^ 2 := by
  rw [hbar_bar]; ring

/-! ## Whose jet tower: the generator, not the electron's class mass

The electron's class mass `[4]/q³` (`def:mass-identity`) is a polynomial of degree 6 in `ℏ_q`
(`classMass_hbar_poly`): `4 − 12ℏ + 22ℏ² − 24ℏ³ + 16ℏ⁴ − 6ℏ⁵ + ℏ⁶`. Its jet tower stops at level 6
and its coefficients are not units, so its Frobenius self-pairing is a polynomial, not the ruled
geometric factor. Among the generator `q`, the class mass and the rewrite share `f`, only `q` has
a full tower with unit coefficients (`q_partial`).
-/

/-- `[4]_q · q⁻³ = 1 + q⁻² + q⁻⁴ + q⁻⁶`, with `[4] = q³ + q + q⁻¹ + q⁻³` and `i = q⁻¹`. -/
theorem classMass_eq {q i : K} (h : q * i = 1) :
    (q ^ 3 + q + i + i ^ 3) * i ^ 3 = 1 + i ^ 2 + i ^ 4 + i ^ 6 := by
  linear_combination (q ^ 2 * i ^ 2 + q * i + 1 + i ^ 2) * h

/-- The class mass as a polynomial of degree 6 in `ℏ_q`. -/
theorem classMass_hbar_poly (i : K) :
    1 + i ^ 2 + i ^ 4 + i ^ 6
      = 4 - 12 * hbar i + 22 * hbar i ^ 2 - 24 * hbar i ^ 3 + 16 * hbar i ^ 4
        - 6 * hbar i ^ 5 + hbar i ^ 6 := by
  unfold hbar; ring

end QOU.Nuclear.TowerFactorStructure
