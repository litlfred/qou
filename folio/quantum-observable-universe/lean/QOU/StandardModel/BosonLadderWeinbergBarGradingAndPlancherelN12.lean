import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# `QOU.StandardModel.BosonLadderWeinbergBarGradingAndPlancherelN12`

Division-free commutative-ring and strict-ordered-ring theorems for Named Choice `N12`
(electroweak boson triplet `W± ↔ T(2,4)`, `Z⁰ ↔ T(2,6)`, `H ↔ T(2,8)`), resolving the three
algebraic questions around the `Z ↔ H` carrier-swap audit (`#14762`, tracking issue `#15356`)
with zero fitted parameters beyond `(Cal_e, Cal_q, Cal_pi)` (`selected = "none"`):

1. **Section 1 — Two-Strand Torus-Link Seifert Ribbon Window & Bar-Grading Separation of
   `T(2,8) = σ₀⁸` Into `(B, H)` Without Spin-Swap Ambiguity:**
   - Formalises on two-strand even torus links `T(2, 2n) = σ₀^{2n}` (`n ≥ 1`) the canonical
     Seifert ribbon surface `(discs = 2, bands = 2n, boundaryComponents = 2)` with
     `χ_rib = 2 - 2n` and `g_rib(T(2, 2n)) = n - 1`, proving that strict Bring genus-4
     sub-saturation with positive Seifert genus (`0 < g_rib < 4`) holds if and only if
     `n ∈ {2, 3, 4}` (`2n ∈ {4, 6, 8}`, `g_rib ∈ {1, 2, 3}`, `1 + 2 + 3 = 6 = -χ(Σ₄)`), while
     including the `g_rib = 0` Hopf link `T(2,2)` gives `2n ∈ {2, 4, 6, 8}`.
   - Proves over any `[CommRing A]` equipped with a bar involution `bar : A → A`
     (`bar (bar x) = x`, `bar (x + y) = bar x + bar y`, `bar (-x) = -bar x`) that every element
     splits in cleared form as `2 x = (x + bar x) + (x - bar x)` into `A₊` (`bar e = e`, spin-0
     scalar sector `2s = 0`) and `A₋` (`bar o = -o`, spin-1 vector sector `2s = 2`), with
     `A₊ ∩ A₋ = {0}` whenever `2` is regular in `A`.
   - Proves on any Hecke generator `s` (`s² = (q - q⁻¹) s + 1`, `q · q⁻¹ = 1`,
     `s⁻¹ = s - (q - q⁻¹)`) that across `2n ∈ {2, 4, 6, 8}`:
     * the cleared bar-even scalar part `s^{2n} + s^{-2n} = q^{2n} + q^{-2n}` is a pure mirror-even
       scalar (with zero `[2]_q` denominator);
     * the cleared bar-odd vector part `s^{2n} - s^{-2n}` satisfies both
       `(q + q⁻¹)(s^{2n} - s^{-2n}) = (q^{2n} - q^{-2n})(2s - (q - q⁻¹))` and the discrete
       Plancherel-derivative identity
       `(q - q⁻¹)(s^{2n} - s^{-2n}) = (2P_n(q - q⁻¹) - 2P_{n-1}(q - q⁻¹))(2s - (q - q⁻¹))`.
   - Proves at `2n = 8` (`T(2,8)`) on the two-channel spin-involution carrier `SpinChannelPair R`
     that the `A₊` projection uniquely isolates the scalar Higgs `H ∈ A₊` while the `A₋`
     projection isolates the pre-mixing `U(1)_Y` hypercharge vector `B ∈ A₋`, that Weinberg
     mixing `Z = c W³ - s B`, `γ = s W³ + c B` preserves `A₋`, and that `Z ∈ A₋` can never equal
     or swap sector with non-zero `H ∈ A₊` when `2` is regular (`A₊ ∩ A₋ = {0}`). Also records the
     orthogonal linear-charge sum-of-squares identity `Q(Z)² + Q(γ)² = Q(W³)² + Q(B)²`.

2. **Section 2 — Strict Positivity & Monotonicity of Both Two-Row Markov / Plancherel Observables
   Across `2n ∈ {2, 4, 6, 8}` Over `q(x) > 1`:**
   - Note that the deformation field `q(x) > 1` varies locally across spacetime patches, with `q₀`
     serving solely as our local ambient patch benchmark; all monotonicity theorems hold
     universally at every `q > 1` (and for `plancherelTwoP` at every `q - q⁻¹ ≠ 0`).
   - Defines `plancherelTwoP : ℕ → R → R` division-free over `[CommRing R]` and proves for all
     `n : ℕ` the exact two-row `H₂(R, q)` Schur–Plancherel Laurent identity
     `(q + q⁻¹) · plancherelTwoP n (q - q⁻¹) = q · q^{2n} + q⁻¹ · (-q⁻¹)^{2n} = q^{2n+1} + q^{-(2n+1)}`,
     mirror invariance `plancherelTwoP n (q⁻¹ - q) = plancherelTwoP n (q - q⁻¹)`, binomial closed
     forms for `n = 1, 2, 3, 4`, factored positive steps, and strict monotonicity
     `0 < 1 < 2P₁(q - q⁻¹) < 2P₂(q - q⁻¹) < 2P₃(q - q⁻¹) < 2P₄(q - q⁻¹)` for every `q > 1`.
   - Also proves strict positivity and strict monotonicity across all `n : ℕ` (in particular
     `2n = 2 < 4 < 6 < 8`) for the `[2]_q²`-cleared two-row `SU(2)` Reshetikhin–Turaev / Ocneanu
     Markov trace `M_{2n}(q) = (q² + 1 + q⁻²) q^{2n} + q^{-2n}` at every `q > 1`.

3. **Section 3 — `Z ↔ H` Swap Falsification Certificate Across All `3! = 6` Permutations:**
   - Proves that `(4, 6, 8)` is the unique permutation of `{4, 6, 8}` preserving strict
     monotonicity `F(c_W) < F(c_Z) < F(c_H)` for any monotone carrier observable `F`.
   - Proves that all three `c_Z < c_W` permutations (`(6,4,8)`, `(8,4,6)`, `(8,6,4)`) violate
     Weinberg mixing `cos θ_W = m_W / m_Z < 1` (`sin²θ_W < 0`, tachyonic Sirlin `M_W² < 0`)
     universally for every `q > 1`.
   - Proves three independent algebraic falsifications of the `Z ↔ H` swap `(4, 8, 6)`:
     (i) bare Plancherel and two-row Ocneanu trace ordering reversal (`2P₃ < 2P₄`, `M₆ < M₈`);
     (ii) universal scale-free Weinberg–Sirlin vs `[3]_q v / 6` Higgs collapse for every `q > 1`:
     the cleared Sirlin Higgs denominator jumps by `[2]_q⁴ ((2P₄)² - (2P₃)²) > 0`, making
     simultaneous Weinberg–Sirlin and `6 m_H = [3]_q v` consistency algebraically impossible; and
     (iii) Georgi–Quinn–Weinberg `Λ^{even} 5` UV ceiling violation (`sin²θ_W^swap > 3/8`, i.e.
     `8 m_W² < 5 m_Z²`, negative RG flow time `t < 0`) whenever `25 (q - q⁻¹)² ≥ 1`, while
     canonical `(4, 6, 8)` satisfies `0 < sin²θ_W < 3/8` (`t > 0`) and `m_W < m_Z < m_H` across
     `1 ≤ 25 (q - q⁻¹)² ∧ 16 (q - q⁻¹)² ≤ 1`.
   - Isolates the physical carrier-to-mass monotonicity tie-breaker in zero-instance
     `BosonTripletPlancherelOrderingPremise` (`selected = "none"`), with a constructive `ℤ`
     non-vacuity witness.

-- Ref: [peskin-schroeder1995] Ch. 20
-- Ref: [georgi-quinn-weinberg1974]
-- Ref: [wenzl1988]
-- Ref: [geck-pfeiffer2000] Ch. 8-9
-/

set_option autoImplicit false

namespace QOU.StandardModel.BosonLadderWeinbergBarGradingAndPlancherelN12

/-- Constructive strict-ordered-ring helper: deduce `0 < b` from `0 < a` and `0 < a * b`. -/
private lemma pos_of_pos_mul_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_or_ge 0 b with hb | hb_le
  · exact hb
  · exfalso
    have hle : a * b ≤ a * 0 := mul_le_mul_of_nonneg_left hb_le (le_of_lt ha)
    rw [mul_zero] at hle
    exact not_lt_of_ge hle hab

/-- Constructive strict-ordered-ring helper: if `0 ≤ t` and `t ≤ 1`, then `t ^ k ≤ 1`. -/
private lemma pow_le_one_of_unit_interval
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {t : R} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) : ∀ k : ℕ, t ^ k ≤ 1 := by
  intro k
  induction k with
  | zero => simp
  | succ m ih =>
    rw [pow_succ]
    have hpm : 0 ≤ t ^ m := pow_nonneg ht0 m
    calc t ^ m * t ≤ t ^ m * 1 := mul_le_mul_of_nonneg_left ht1 hpm
      _ = t ^ m := mul_one _
      _ ≤ 1 := ih

/-! ## Section 1: Two-Strand Seifert Ribbon Window & Bar-Grading Separation of `T(2,8)` -/

/-- Canonical braid-projection Seifert ribbon surface data `(discs, bands, boundaryComponents)` for
a closed braid word. -/
structure TorusLinkRibbonSurface where
  discs : ℕ
  bands : ℕ
  boundaryComponents : ℕ
  deriving DecidableEq, Repr

/-- Canonical Seifert ribbon surface of the 2-strand even torus link `T(2, 2n) = σ₀^{2n}` (`n ≥ 1`):
`2` Seifert discs, `2n` half-twist bands, and `2` boundary components (since `σ₀^{2n}` induces the
identity permutation on `2` strands). -/
def evenTwoStrandRibbon (n : ℕ) : TorusLinkRibbonSurface :=
  { discs := 2, bands := 2 * n, boundaryComponents := 2 }

/-- Ribbon Euler characteristic `χ_rib = discs - bands` in `ℤ`. -/
def ribbonEulerChar (S : TorusLinkRibbonSurface) : ℤ :=
  (S.discs : ℤ) - (S.bands : ℤ)

/-- Doubled Seifert ribbon genus `2 g_rib = bands - discs - boundaryComponents + 2` in `ℤ`. -/
def twoMulRibbonGenus (S : TorusLinkRibbonSurface) : ℤ :=
  (S.bands : ℤ) - (S.discs : ℤ) - (S.boundaryComponents : ℤ) + 2

/-- Exact Seifert ribbon genus `g_rib(T(2, 2n)) = n - 1` for `n ≥ 1` (`0` at `n = 0`). -/
def evenTwoStrandGenus (n : ℕ) : ℕ :=
  n - 1

/-- **Two-Strand Even Torus-Link Ribbon Invariants (`T(2, 2n)`):**
For every `n ≥ 1`, `χ_rib(T(2, 2n)) = 2 - 2n` and `2 g_rib(T(2, 2n)) = 2(n - 1)`. -/
theorem even_two_strand_seifert_ribbon_formula {n : ℕ} (hn : 1 ≤ n) :
    ribbonEulerChar (evenTwoStrandRibbon n) = 2 - 2 * (n : ℤ) ∧
    twoMulRibbonGenus (evenTwoStrandRibbon n) = 2 * (evenTwoStrandGenus n : ℤ) := by
  unfold ribbonEulerChar twoMulRibbonGenus evenTwoStrandRibbon evenTwoStrandGenus
  dsimp only
  have hcast : ((n - 1 : ℕ) : ℤ) = (n : ℤ) - 1 := Int.ofNat_sub hn
  rw [hcast]
  push_cast
  constructor <;> ring

/-- **Unbounded Bring Genus-4 Sub-Saturation Window for `N12` Boson Carriers:**
1. Among all `n ≥ 1`, non-negative Bring sub-saturation `g_rib(T(2, 2n)) < 4` holds iff
   `n ∈ {1, 2, 3, 4}` (`2n ∈ {2, 4, 6, 8}`, `g_rib ∈ {0, 1, 2, 3}`).
2. Positive-genus Bring sub-saturation `0 < g_rib(T(2, 2n)) < 4` holds iff `n ∈ {2, 3, 4}`
   (`2n ∈ {4, 6, 8}`, `g_rib ∈ {1, 2, 3}`), and the positive genera sum to
   `1 + 2 + 3 = 6 = -(2 - 2·4) = -χ(Σ₄)`. -/
theorem bring_subsaturating_even_torus_window_iff :
    (∀ n : ℕ, (1 ≤ n ∧ evenTwoStrandGenus n < 4) ↔ (n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4)) ∧
    (∀ n : ℕ, (0 < evenTwoStrandGenus n ∧ evenTwoStrandGenus n < 4) ↔ (n = 2 ∨ n = 3 ∨ n = 4)) ∧
    evenTwoStrandGenus 2 + evenTwoStrandGenus 3 + evenTwoStrandGenus 4 = 6 := by
  unfold evenTwoStrandGenus
  refine ⟨?_, ?_, by decide⟩
  · intro n
    omega
  · intro n
    omega

/-- Predicate for an additive involution `bar : A → A` on a commutative ring `A`. -/
structure IsBarInvolution {A : Type*} [CommRing A] (bar : A → A) : Prop where
  involutive : ∀ x : A, bar (bar x) = x
  map_add : ∀ x y : A, bar (x + y) = bar x + bar y
  map_neg : ∀ x : A, bar (-x) = -bar x

/-- Membership in the bar-even spin-0 scalar sector `A₊ = {x | bar x = x}` (`2s = 0`). -/
def IsBarEven {A : Type*} (bar : A → A) (x : A) : Prop :=
  bar x = x

/-- Membership in the bar-odd spin-1 vector sector `A₋ = {x | bar x = -x}` (`2s = 2`). -/
def IsBarOdd {A : Type*} [Neg A] (bar : A → A) (x : A) : Prop :=
  bar x = -x

/-- **Division-Free `A = A₊ ⊕ A₋` Bar-Grading Decomposition & Disjointness (`A₊ ∩ A₋ = {0}`):**
For any additive involution `bar : A → A` over `[CommRing A]`:
1. Every `x : A` decomposes in cleared form as `2 * x = (x + bar x) + (x - bar x)` with
   `x + bar x ∈ A₊` and `x - bar x ∈ A₋`.
2. Any `x ∈ A₊ ∩ A₋` satisfies `2 * x = 0`; whenever `2` is regular (`∀ z, 2 * z = 0 → z = 0`),
   `A₊ ∩ A₋ = {0}` and the cleared `(A₊, A₋)` decomposition of `2 * x` is unique. -/
theorem bar_grading_direct_sum_and_disjointness
    {A : Type*} [CommRing A] {bar : A → A} (hbar : IsBarInvolution bar) :
    (∀ x : A,
      2 * x = (x + bar x) + (x - bar x) ∧
      IsBarEven bar (x + bar x) ∧
      IsBarOdd bar (x - bar x)) ∧
    (∀ x : A, IsBarEven bar x → IsBarOdd bar x → 2 * x = 0) ∧
    ((∀ z : A, 2 * z = 0 → z = 0) →
      (∀ x : A, IsBarEven bar x → IsBarOdd bar x → x = 0) ∧
      (∀ x e o : A, IsBarEven bar e → IsBarOdd bar o → 2 * x = e + o →
        e = x + bar x ∧ o = x - bar x)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x
    refine ⟨by ring, ?_, ?_⟩
    · unfold IsBarEven
      rw [hbar.map_add, hbar.involutive]
      ring
    · unfold IsBarOdd
      have hsub : x - bar x = x + -bar x := sub_eq_add_neg x (bar x)
      rw [hsub, hbar.map_add, hbar.map_neg, hbar.involutive]
      ring
  · intro x he ho
    unfold IsBarEven at he
    unfold IsBarOdd at ho
    have hxeq : x = -x := he.symm.trans ho
    linear_combination hxeq
  · intro hreg
    refine ⟨fun x he ho => hreg x ?_, ?_⟩
    · unfold IsBarEven at he
      unfold IsBarOdd at ho
      have hxeq : x = -x := he.symm.trans ho
      linear_combination hxeq
    · intro x e o he ho hsum
      unfold IsBarEven at he
      unfold IsBarOdd at ho
      have hbar_sum : bar (2 * x) = bar e + bar o := by
        rw [hsum, hbar.map_add]
      have htwo_x : 2 * x = x + x := two_mul x
      have hbar_2x : bar (2 * x) = 2 * bar x := by
        rw [htwo_x, hbar.map_add]; ring
      rw [hbar_2x, he, ho] at hbar_sum
      have he2 : 2 * (e - (x + bar x)) = 0 := by
        linear_combination -hsum - hbar_sum
      have ho2 : 2 * (o - (x - bar x)) = 0 := by
        linear_combination -hsum + hbar_sum
      exact ⟨sub_eq_zero.mp (hreg _ he2), sub_eq_zero.mp (hreg _ ho2)⟩

/-- Two-channel spin-involution carrier `(sym, alt)` representing the symmetric (`λ = q`) and
alternating (`λ = -q⁻¹`) eigenspaces of `H₂(R, q)`, on which the spin involution acts by channel
swap `(x, y) ↦ (y, x)`. -/
structure SpinChannelPair (R : Type*) where
  sym : R
  alt : R
  deriving DecidableEq, Repr

namespace SpinChannelPair

variable {R : Type*} [CommRing R]

/-- Componentwise addition on `SpinChannelPair R`. -/
def add (u v : SpinChannelPair R) : SpinChannelPair R :=
  ⟨u.sym + v.sym, u.alt + v.alt⟩

/-- Componentwise negation on `SpinChannelPair R`. -/
def neg (u : SpinChannelPair R) : SpinChannelPair R :=
  ⟨-u.sym, -u.alt⟩

/-- Scalar action `r • u` on `SpinChannelPair R`. -/
def smul (r : R) (u : SpinChannelPair R) : SpinChannelPair R :=
  ⟨r * u.sym, r * u.alt⟩

/-- Zero vector `(0, 0)` on `SpinChannelPair R`. -/
def zero : SpinChannelPair R :=
  ⟨0, 0⟩

/-- Spin/bar channel-swap involution `(x, y) ↦ (y, x)`. -/
def swap (u : SpinChannelPair R) : SpinChannelPair R :=
  ⟨u.alt, u.sym⟩

/-- Bar-even spin-0 scalar predicate `swap u = u` (`u.alt = u.sym`, `A₊`). -/
def isEven (u : SpinChannelPair R) : Prop :=
  swap u = u

/-- Bar-odd spin-1 vector predicate `swap u = neg u` (`u.alt = -u.sym`, `A₋`). -/
def isOdd (u : SpinChannelPair R) : Prop :=
  swap u = neg u

/-- Skew linear charge readout `skew(x, y) = x - y` of `electroweak-triplet-charge-spin`. -/
def skewCharge (u : SpinChannelPair R) : R :=
  u.sym - u.alt

end SpinChannelPair

/-- **`T(2,8) = σ₅⁸` Bar-Grading Separation Into `(B ∈ A₋, H ∈ A₊)` & No-Spin-Swap Theorem:**
On `SpinChannelPair R` with `q * qi = 1`:
1. The `2n = 8` carrier `u₈ = (q⁸, qi⁸)` splits into cleared `A₊` Higgs scalar
   `H₈ = (q⁸ + qi⁸, q⁸ + qi⁸)` (`isEven H₈`, `skewCharge H₈ = 0`) and cleared `A₋` pre-mixing
   hypercharge vector `B₈ = (q⁸ - qi⁸, -(q⁸ - qi⁸))` (`isOdd B₈`), with `2 • u₈ = H₈ + B₈`.
2. For any `W³ ∈ A₋`, `B ∈ A₋`, and Weinberg rotation parameters `c, s : R`, both
   `Z = c • W³ + (-s) • B` and `γ = s • W³ + c • B` belong to the spin-1 vector sector `A₋`.
3. Whenever `2` is regular in `R`, `A₊ ∩ A₋ = {0}`: no non-zero spin-1 vector `Z ∈ A₋` can equal
   or exchange sector with any spin-0 scalar `H ∈ A₊` (`Z ≠ H`).
4. Under any orthogonal rotation `c² + s² = 1`, the linear skew charge satisfies
   `skewCharge(Z)² + skewCharge(γ)² = skewCharge(W³)² + skewCharge(B)²`. -/
theorem t28_bar_grading_separates_b_and_h_and_blocks_sector_swap
    {R : Type*} [CommRing R] (q qi : R) :
    let u8 : SpinChannelPair R := ⟨q ^ 8, qi ^ 8⟩
    let h8 : SpinChannelPair R := ⟨q ^ 8 + qi ^ 8, q ^ 8 + qi ^ 8⟩
    let b8 : SpinChannelPair R := ⟨q ^ 8 - qi ^ 8, -(q ^ 8 - qi ^ 8)⟩
    (SpinChannelPair.smul 2 u8 = SpinChannelPair.add h8 b8 ∧
      SpinChannelPair.isEven h8 ∧
      SpinChannelPair.skewCharge h8 = 0 ∧
      SpinChannelPair.isOdd b8) ∧
    (∀ (w3 b : SpinChannelPair R) (c s : R),
      SpinChannelPair.isOdd w3 → SpinChannelPair.isOdd b →
      let zVec := SpinChannelPair.add (SpinChannelPair.smul c w3) (SpinChannelPair.smul (-s) b)
      let gVec := SpinChannelPair.add (SpinChannelPair.smul s w3) (SpinChannelPair.smul c b)
      SpinChannelPair.isOdd zVec ∧ SpinChannelPair.isOdd gVec ∧
      (c ^ 2 + s ^ 2 = 1 →
        (SpinChannelPair.skewCharge zVec) ^ 2 + (SpinChannelPair.skewCharge gVec) ^ 2 =
          (SpinChannelPair.skewCharge w3) ^ 2 + (SpinChannelPair.skewCharge b) ^ 2)) ∧
    ((∀ r : R, 2 * r = 0 → r = 0) →
      ∀ zVec hScalar : SpinChannelPair R,
        SpinChannelPair.isOdd zVec → SpinChannelPair.isEven hScalar →
        hScalar ≠ SpinChannelPair.zero → zVec ≠ hScalar) := by
  dsimp only
  refine ⟨?_, ?_, ?_⟩
  · unfold SpinChannelPair.smul SpinChannelPair.add SpinChannelPair.isEven
      SpinChannelPair.isOdd SpinChannelPair.swap SpinChannelPair.neg SpinChannelPair.skewCharge
    dsimp only
    refine ⟨?_, rfl, by ring, ?_⟩
    · rw [SpinChannelPair.mk.injEq]; constructor <;> ring
    · rw [SpinChannelPair.mk.injEq]; constructor <;> ring
  · intro w3 b c s hw3 hb
    unfold SpinChannelPair.isOdd SpinChannelPair.swap SpinChannelPair.neg at hw3 hb
    have hw3_alt : w3.alt = -w3.sym := (SpinChannelPair.mk.inj hw3).1
    have hb_alt : b.alt = -b.sym := (SpinChannelPair.mk.inj hb).1
    refine ⟨?_, ?_, ?_⟩
    · unfold SpinChannelPair.isOdd SpinChannelPair.swap SpinChannelPair.neg
        SpinChannelPair.add SpinChannelPair.smul
      dsimp only
      rw [hw3_alt, hb_alt, SpinChannelPair.mk.injEq]
      constructor <;> ring
    · unfold SpinChannelPair.isOdd SpinChannelPair.swap SpinChannelPair.neg
        SpinChannelPair.add SpinChannelPair.smul
      dsimp only
      rw [hw3_alt, hb_alt, SpinChannelPair.mk.injEq]
      constructor <;> ring
    · intro hcs
      unfold SpinChannelPair.skewCharge SpinChannelPair.add SpinChannelPair.smul
      dsimp only
      linear_combination
        ((w3.sym - w3.alt) ^ 2 + (b.sym - b.alt) ^ 2) * hcs
  · intro hreg zVec hScalar hz hh hne heq
    rw [heq] at hz
    unfold SpinChannelPair.isOdd SpinChannelPair.swap SpinChannelPair.neg at hz
    unfold SpinChannelPair.isEven SpinChannelPair.swap at hh
    have hev : hScalar.alt = hScalar.sym := (SpinChannelPair.mk.inj hh).1
    have hod : hScalar.alt = -hScalar.sym := (SpinChannelPair.mk.inj hz).1
    have h2sym : 2 * hScalar.sym = 0 := by linear_combination hod - hev
    have hsym0 : hScalar.sym = 0 := hreg _ h2sym
    have halt0 : hScalar.alt = 0 := by rw [hev, hsym0]
    apply hne
    cases hScalar
    dsimp only at hsym0 halt0
    rw [hsym0, halt0]
    rfl

/-! ## Section 2: Two-Row Schur–Plancherel & Ocneanu–Markov Monotonicity Across `2n ∈ {2, 4, 6, 8}` -/

/-- Cleared two-row `H₂(R, q)` Schur–Plancherel trace polynomial `2 P_n(h)` (`h = q - q⁻¹`), defined
recursively over `[CommRing R]` without division or `Finset` sums:
`2 P₀(h) = 1`, `2 P₁(h) = 1 + h²`, `2 P_{n+2}(h) = (2 + h²) · 2 P_{n+1}(h) - 2 P_n(h)`. -/
def plancherelTwoP {R : Type*} [CommRing R] : ℕ → R → R
  | 0, _ => 1
  | 1, h => 1 + h ^ 2
  | n + 2, h => (2 + h ^ 2) * plancherelTwoP (n + 1) h - plancherelTwoP n h

/-- **Exact Binomial Closed Forms of `2 P_n(h)` for `2n ∈ {2, 4, 6, 8}` (`[CommRing R]`):**
Matches `∑_{j=0}^n C(n+j, 2j) h^{2j}` identically for `n = 1, 2, 3, 4`. -/
theorem plancherelTwoP_binomial_closed_forms {R : Type*} [CommRing R] (h : R) :
    plancherelTwoP 1 h = 1 + h ^ 2 ∧
    plancherelTwoP 2 h = 1 + 3 * h ^ 2 + h ^ 4 ∧
    plancherelTwoP 3 h = 1 + 6 * h ^ 2 + 5 * h ^ 4 + h ^ 6 ∧
    plancherelTwoP 4 h = 1 + 10 * h ^ 2 + 15 * h ^ 4 + 7 * h ^ 6 + h ^ 8 := by
  refine ⟨rfl, ?_, ?_, ?_⟩
  · change (2 + h ^ 2) * (1 + h ^ 2) - 1 = _
    ring
  · change (2 + h ^ 2) * ((2 + h ^ 2) * (1 + h ^ 2) - 1) - (1 + h ^ 2) = _
    ring
  · change (2 + h ^ 2) * ((2 + h ^ 2) * ((2 + h ^ 2) * (1 + h ^ 2) - 1) - (1 + h ^ 2)) -
        ((2 + h ^ 2) * (1 + h ^ 2) - 1) = _
    ring

/-- **Mirror Parity of `2 P_n(h)` (`q ↔ q⁻¹` Invariance for All `n : ℕ`):**
`plancherelTwoP n (-h) = plancherelTwoP n h` and `plancherelTwoP n (qi - q) = plancherelTwoP n (q - qi)`. -/
theorem plancherelTwoP_mirror_invariance {R : Type*} [CommRing R] :
    (∀ (n : ℕ) (h : R), plancherelTwoP n (-h) = plancherelTwoP n h) ∧
    (∀ (n : ℕ) (q qi : R), plancherelTwoP n (qi - q) = plancherelTwoP n (q - qi)) := by
  have hneg : ∀ (n : ℕ) (h : R), plancherelTwoP n (-h) = plancherelTwoP n h := by
    intro n h
    induction n using Nat.strong_induction_on with
    | h k ih =>
      rcases k with _ | _ | m
      · rfl
      · simp [plancherelTwoP]
      · simp only [plancherelTwoP, neg_sq]
        rw [ih (m + 1) (by omega), ih m (by omega)]
  refine ⟨hneg, fun n q qi => ?_⟩
  have hsub : qi - q = -(q - qi) := by ring
  rw [hsub, hneg]

/-- **Universal Two-Row `H₂(R, q)` Schur–Plancherel Laurent Theorem (`∀ n : ℕ`):**
Over any `[CommRing R]` with `q * qi = 1`, weighting the `σ₀^{2n}` eigenvalues `(q^{2n}, (-qi)^{2n})`
on the symmetric `(2)` and alternating `(1,1)` irreps of `H₂(R, q)` by their Wenzl–Plancherel
weights `(q / [2]_q, qi / [2]_q)` yields `plancherelTwoP n (q - qi)` identically:
`(q + qi) · plancherelTwoP n (q - qi) = q^{2n+1} + qi^{2n+1}`. -/
theorem plancherelTwoP_laurent_schur_identity
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    ∀ n : ℕ, (q + qi) * plancherelTwoP n (q - qi) = q ^ (2 * n + 1) + qi ^ (2 * n + 1) := by
  intro n
  induction n using Nat.strong_induction_on with
  | h k ih =>
    rcases k with _ | _ | m
    · simp [plancherelTwoP]
    · simp only [plancherelTwoP]
      linear_combination (-(q + qi)) * hq
    · have ih1 : (q + qi) * plancherelTwoP (m + 1) (q - qi) =
          q ^ (2 * m + 3) + qi ^ (2 * m + 3) := ih (m + 1) (by omega)
      have ih0 : (q + qi) * plancherelTwoP m (q - qi) =
          q ^ (2 * m + 1) + qi ^ (2 * m + 1) := ih m (by omega)
      have hstep : 2 + (q - qi) ^ 2 = q ^ 2 + qi ^ 2 := by
        linear_combination -2 * hq
      have hq2 : q ^ 2 * qi ^ 2 = 1 := by
        calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
          _ = 1 := by rw [hq]; norm_num
      simp only [plancherelTwoP]
      calc (q + qi) * ((2 + (q - qi) ^ 2) * plancherelTwoP (m + 1) (q - qi) -
              plancherelTwoP m (q - qi))
          = (2 + (q - qi) ^ 2) * ((q + qi) * plancherelTwoP (m + 1) (q - qi)) -
              (q + qi) * plancherelTwoP m (q - qi) := by ring
        _ = (q ^ 2 + qi ^ 2) * (q ^ (2 * m + 3) + qi ^ (2 * m + 3)) -
              (q ^ (2 * m + 1) + qi ^ (2 * m + 1)) := by rw [hstep, ih1, ih0]
        _ = q ^ (2 * (m + 2) + 1) + qi ^ (2 * (m + 2) + 1) +
              (q ^ (2 * m + 1) + qi ^ (2 * m + 1)) * (q ^ 2 * qi ^ 2 - 1) := by
            have e1 : 2 * (m + 2) + 1 = (2 * m + 3) + 2 := by omega
            have e2 : 2 * m + 3 = (2 * m + 1) + 2 := by omega
            rw [e1, e2, pow_add, pow_add, pow_add, pow_add]
            ring
        _ = q ^ (2 * (m + 2) + 1) + qi ^ (2 * (m + 2) + 1) := by
            rw [hq2, sub_self, mul_zero, add_zero]

/-- **Hecke Generator Carrier Bar Parts & Discrete Plancherel-Step Bridge (`2n ∈ {2, 4, 6, 8}`):**
For any element `s : R` satisfying `s² = (q - qi) s + 1` with `q * qi = 1` and `s_inv := s - (q - qi)`:
1. `s * s_inv = 1` and `(2 s - (q - qi))² = (q + qi)²`;
2. Across `n ∈ {1, 2, 3, 4}` (`2n ∈ {2, 4, 6, 8}`), the cleared bar-even scalar part satisfies
   `s^{2n} + s_inv^{2n} = q^{2n} + qi^{2n}` (zero `[2]_q` prefactor required);
3. Across `n ∈ {1, 2, 3, 4}`, the cleared bar-odd vector part `s^{2n} - s_inv^{2n}` equals the
   discrete Plancherel step `(2 P_n(h) - 2 P_{n-1}(h))` divided by `h = q - qi`:
   `(q - qi) * (s^{2n} - s_inv^{2n}) = (plancherelTwoP n (q - qi) - plancherelTwoP (n - 1) (q - qi)) * (2 s - (q - qi))`. -/
theorem hecke_carrier_bar_parts_and_plancherel_derivative_2_4_6_8
    {R : Type*} [CommRing R] {q qi s : R} (hq : q * qi = 1)
    (hs : s ^ 2 = (q - qi) * s + 1) :
    let h := q - qi
    let si := s - h
    let eps := 2 * s - h
    (s * si = 1 ∧ eps ^ 2 = (q + qi) ^ 2) ∧
    (s ^ 2 + si ^ 2 = q ^ 2 + qi ^ 2 ∧
      s ^ 4 + si ^ 4 = q ^ 4 + qi ^ 4 ∧
      s ^ 6 + si ^ 6 = q ^ 6 + qi ^ 6 ∧
      s ^ 8 + si ^ 8 = q ^ 8 + qi ^ 8) ∧
    (h * (s ^ 2 - si ^ 2) = (plancherelTwoP 1 h - plancherelTwoP 0 h) * eps ∧
      h * (s ^ 4 - si ^ 4) = (plancherelTwoP 2 h - plancherelTwoP 1 h) * eps ∧
      h * (s ^ 6 - si ^ 6) = (plancherelTwoP 3 h - plancherelTwoP 2 h) * eps ∧
      h * (s ^ 8 - si ^ 8) = (plancherelTwoP 4 h - plancherelTwoP 3 h) * eps) := by
  dsimp only
  obtain ⟨hp1, hp2, hp3, hp4⟩ := plancherelTwoP_binomial_closed_forms (q - qi)
  have hp0 : plancherelTwoP 0 (q - qi) = 1 := rfl
  have hsi2 : (s - (q - qi)) ^ 2 = -(q - qi) * s + ((q - qi) ^ 2 + 1) := by
    linear_combination hs
  have hs4 : s ^ 4 = ((q - qi) ^ 3 + 2 * (q - qi)) * s + ((q - qi) ^ 2 + 1) := by
    calc s ^ 4 = (s ^ 2) ^ 2 := by ring
      _ = ((q - qi) * s + 1) ^ 2 := by rw [hs]
      _ = (q - qi) ^ 2 * s ^ 2 + 2 * (q - qi) * s + 1 := by ring
      _ = (q - qi) ^ 2 * ((q - qi) * s + 1) + 2 * (q - qi) * s + 1 := by rw [hs]
      _ = _ := by ring
  have hsi4 : (s - (q - qi)) ^ 4 =
      -((q - qi) ^ 3 + 2 * (q - qi)) * s + ((q - qi) ^ 4 + 3 * (q - qi) ^ 2 + 1) := by
    calc (s - (q - qi)) ^ 4 = ((s - (q - qi)) ^ 2) ^ 2 := by ring
      _ = (-(q - qi) * s + ((q - qi) ^ 2 + 1)) ^ 2 := by rw [hsi2]
      _ = (q - qi) ^ 2 * s ^ 2 - 2 * (q - qi) * ((q - qi) ^ 2 + 1) * s +
            ((q - qi) ^ 2 + 1) ^ 2 := by ring
      _ = (q - qi) ^ 2 * ((q - qi) * s + 1) - 2 * (q - qi) * ((q - qi) ^ 2 + 1) * s +
            ((q - qi) ^ 2 + 1) ^ 2 := by rw [hs]
      _ = _ := by ring
  have hs6 : s ^ 6 =
      ((q - qi) ^ 5 + 4 * (q - qi) ^ 3 + 3 * (q - qi)) * s +
        ((q - qi) ^ 4 + 3 * (q - qi) ^ 2 + 1) := by
    calc s ^ 6 = s ^ 4 * s ^ 2 := by ring
      _ = (((q - qi) ^ 3 + 2 * (q - qi)) * s + ((q - qi) ^ 2 + 1)) * ((q - qi) * s + 1) := by
          rw [hs4, hs]
      _ = (q - qi) * ((q - qi) ^ 3 + 2 * (q - qi)) * s ^ 2 +
            (((q - qi) ^ 3 + 2 * (q - qi)) + (q - qi) * ((q - qi) ^ 2 + 1)) * s +
            ((q - qi) ^ 2 + 1) := by ring
      _ = (q - qi) * ((q - qi) ^ 3 + 2 * (q - qi)) * ((q - qi) * s + 1) +
            (((q - qi) ^ 3 + 2 * (q - qi)) + (q - qi) * ((q - qi) ^ 2 + 1)) * s +
            ((q - qi) ^ 2 + 1) := by rw [hs]
      _ = _ := by ring
  have hsi6 : (s - (q - qi)) ^ 6 =
      -((q - qi) ^ 5 + 4 * (q - qi) ^ 3 + 3 * (q - qi)) * s +
        ((q - qi) ^ 6 + 5 * (q - qi) ^ 4 + 6 * (q - qi) ^ 2 + 1) := by
    calc (s - (q - qi)) ^ 6 = (s - (q - qi)) ^ 4 * (s - (q - qi)) ^ 2 := by ring
      _ = (-((q - qi) ^ 3 + 2 * (q - qi)) * s + ((q - qi) ^ 4 + 3 * (q - qi) ^ 2 + 1)) *
            (-(q - qi) * s + ((q - qi) ^ 2 + 1)) := by rw [hsi4, hsi2]
      _ = (q - qi) * ((q - qi) ^ 3 + 2 * (q - qi)) * s ^ 2 -
            (((q - qi) ^ 3 + 2 * (q - qi)) * ((q - qi) ^ 2 + 1) +
              (q - qi) * ((q - qi) ^ 4 + 3 * (q - qi) ^ 2 + 1)) * s +
            ((q - qi) ^ 4 + 3 * (q - qi) ^ 2 + 1) * ((q - qi) ^ 2 + 1) := by ring
      _ = (q - qi) * ((q - qi) ^ 3 + 2 * (q - qi)) * ((q - qi) * s + 1) -
            (((q - qi) ^ 3 + 2 * (q - qi)) * ((q - qi) ^ 2 + 1) +
              (q - qi) * ((q - qi) ^ 4 + 3 * (q - qi) ^ 2 + 1)) * s +
            ((q - qi) ^ 4 + 3 * (q - qi) ^ 2 + 1) * ((q - qi) ^ 2 + 1) := by rw [hs]
      _ = _ := by ring
  have hs8 : s ^ 8 =
      ((q - qi) ^ 7 + 6 * (q - qi) ^ 5 + 10 * (q - qi) ^ 3 + 4 * (q - qi)) * s +
        ((q - qi) ^ 6 + 5 * (q - qi) ^ 4 + 6 * (q - qi) ^ 2 + 1) := by
    calc s ^ 8 = (s ^ 4) ^ 2 := by ring
      _ = (((q - qi) ^ 3 + 2 * (q - qi)) * s + ((q - qi) ^ 2 + 1)) ^ 2 := by rw [hs4]
      _ = ((q - qi) ^ 3 + 2 * (q - qi)) ^ 2 * s ^ 2 +
            2 * ((q - qi) ^ 3 + 2 * (q - qi)) * ((q - qi) ^ 2 + 1) * s +
            ((q - qi) ^ 2 + 1) ^ 2 := by ring
      _ = ((q - qi) ^ 3 + 2 * (q - qi)) ^ 2 * ((q - qi) * s + 1) +
            2 * ((q - qi) ^ 3 + 2 * (q - qi)) * ((q - qi) ^ 2 + 1) * s +
            ((q - qi) ^ 2 + 1) ^ 2 := by rw [hs]
      _ = _ := by ring
  have hsi8 : (s - (q - qi)) ^ 8 =
      -((q - qi) ^ 7 + 6 * (q - qi) ^ 5 + 10 * (q - qi) ^ 3 + 4 * (q - qi)) * s +
        ((q - qi) ^ 8 + 7 * (q - qi) ^ 6 + 15 * (q - qi) ^ 4 + 10 * (q - qi) ^ 2 + 1) := by
    calc (s - (q - qi)) ^ 8 = ((s - (q - qi)) ^ 4) ^ 2 := by ring
      _ = (-((q - qi) ^ 3 + 2 * (q - qi)) * s + ((q - qi) ^ 4 + 3 * (q - qi) ^ 2 + 1)) ^ 2 := by
          rw [hsi4]
      _ = ((q - qi) ^ 3 + 2 * (q - qi)) ^ 2 * s ^ 2 -
            2 * ((q - qi) ^ 3 + 2 * (q - qi)) * ((q - qi) ^ 4 + 3 * (q - qi) ^ 2 + 1) * s +
            ((q - qi) ^ 4 + 3 * (q - qi) ^ 2 + 1) ^ 2 := by ring
      _ = ((q - qi) ^ 3 + 2 * (q - qi)) ^ 2 * ((q - qi) * s + 1) -
            2 * ((q - qi) ^ 3 + 2 * (q - qi)) * ((q - qi) ^ 4 + 3 * (q - qi) ^ 2 + 1) * s +
            ((q - qi) ^ 4 + 3 * (q - qi) ^ 2 + 1) ^ 2 := by rw [hs]
      _ = _ := by ring
  have hh2 : (q - qi) ^ 2 + 2 = q ^ 2 + qi ^ 2 := by
    linear_combination -2 * hq
  have hq2i2 : q ^ 2 * qi ^ 2 = 1 := by
    calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
      _ = 1 := by rw [hq]; norm_num
  have hh4 : ((q - qi) ^ 2 + 2) ^ 2 - 2 = q ^ 4 + qi ^ 4 := by
    rw [hh2]; linear_combination 2 * hq2i2
  have hq4i4 : q ^ 4 * qi ^ 4 = 1 := by
    calc q ^ 4 * qi ^ 4 = (q * qi) ^ 4 := by ring
      _ = 1 := by rw [hq]; norm_num
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩
  · linear_combination hs
  · linear_combination 4 * hs - 4 * hq
  · rw [hs, hsi2]; linear_combination hh2
  · rw [hs4, hsi4]
    calc ((q - qi) ^ 3 + 2 * (q - qi)) * s + ((q - qi) ^ 2 + 1) +
            (-((q - qi) ^ 3 + 2 * (q - qi)) * s + ((q - qi) ^ 4 + 3 * (q - qi) ^ 2 + 1))
        = ((q - qi) ^ 2 + 2) ^ 2 - 2 := by ring
      _ = q ^ 4 + qi ^ 4 := hh4
  · rw [hs6, hsi6]
    calc (((q - qi) ^ 5 + 4 * (q - qi) ^ 3 + 3 * (q - qi)) * s +
            ((q - qi) ^ 4 + 3 * (q - qi) ^ 2 + 1)) +
            (-((q - qi) ^ 5 + 4 * (q - qi) ^ 3 + 3 * (q - qi)) * s +
              ((q - qi) ^ 6 + 5 * (q - qi) ^ 4 + 6 * (q - qi) ^ 2 + 1))
        = ((q - qi) ^ 2 + 2) ^ 3 - 3 * ((q - qi) ^ 2 + 2) := by ring
      _ = (q ^ 2 + qi ^ 2) ^ 3 - 3 * (q ^ 2 + qi ^ 2) := by rw [hh2]
      _ = q ^ 6 + qi ^ 6 := by linear_combination 3 * (q ^ 2 + qi ^ 2) * hq2i2
  · rw [hs8, hsi8]
    calc (((q - qi) ^ 7 + 6 * (q - qi) ^ 5 + 10 * (q - qi) ^ 3 + 4 * (q - qi)) * s +
            ((q - qi) ^ 6 + 5 * (q - qi) ^ 4 + 6 * (q - qi) ^ 2 + 1)) +
            (-((q - qi) ^ 7 + 6 * (q - qi) ^ 5 + 10 * (q - qi) ^ 3 + 4 * (q - qi)) * s +
              ((q - qi) ^ 8 + 7 * (q - qi) ^ 6 + 15 * (q - qi) ^ 4 + 10 * (q - qi) ^ 2 + 1))
        = (((q - qi) ^ 2 + 2) ^ 2 - 2) ^ 2 - 2 := by ring
      _ = (q ^ 4 + qi ^ 4) ^ 2 - 2 := by rw [hh4]
      _ = q ^ 8 + qi ^ 8 := by linear_combination 2 * hq4i4
  · rw [hs, hsi2, hp1, hp0]; ring
  · rw [hs4, hsi4, hp2, hp1]; ring
  · rw [hs6, hsi6, hp3, hp2]; ring
  · rw [hs8, hsi8, hp4, hp3]; ring

/-- **Factored Plancherel Step Differences & Strict Monotonicity Across `2n ∈ {2, 4, 6, 8}`:**
1. Factored step identities over `[CommRing R]`:
   - `2 P₂(h) - 2 P₁(h) = h² (h² + 2)`
   - `2 P₃(h) - 2 P₂(h) = h² (h² + 1)(h² + 3)`
   - `2 P₄(h) - 2 P₃(h) = h² (h² + 2)(h⁴ + 4 h² + 2)`.
2. Strict positivity and strict monotonicity over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
   for every `h ≠ 0` (and in particular at `h = q - qi` for every `q > 1` with `q * qi = 1`):
   `0 < 1 < 2 P₁(h) < 2 P₂(h) < 2 P₃(h) < 2 P₄(h)`. -/
theorem plancherelTwoP_steps_and_strict_monotonicity_2_4_6_8
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    (∀ h : R,
      plancherelTwoP 2 h - plancherelTwoP 1 h = h ^ 2 * (h ^ 2 + 2) ∧
      plancherelTwoP 3 h - plancherelTwoP 2 h = h ^ 2 * (h ^ 2 + 1) * (h ^ 2 + 3) ∧
      plancherelTwoP 4 h - plancherelTwoP 3 h =
        h ^ 2 * (h ^ 2 + 2) * (h ^ 4 + 4 * h ^ 2 + 2)) ∧
    (∀ h : R, h ≠ 0 →
      0 < plancherelTwoP 1 h ∧
      1 < plancherelTwoP 1 h ∧
      plancherelTwoP 1 h < plancherelTwoP 2 h ∧
      plancherelTwoP 2 h < plancherelTwoP 3 h ∧
      plancherelTwoP 3 h < plancherelTwoP 4 h) ∧
    (∀ q qi : R, q * qi = 1 → 1 < q →
      1 < plancherelTwoP 1 (q - qi) ∧
      plancherelTwoP 1 (q - qi) < plancherelTwoP 2 (q - qi) ∧
      plancherelTwoP 2 (q - qi) < plancherelTwoP 3 (q - qi) ∧
      plancherelTwoP 3 (q - qi) < plancherelTwoP 4 (q - qi)) := by
  have hsteps : ∀ h : R,
      plancherelTwoP 2 h - plancherelTwoP 1 h = h ^ 2 * (h ^ 2 + 2) ∧
      plancherelTwoP 3 h - plancherelTwoP 2 h = h ^ 2 * (h ^ 2 + 1) * (h ^ 2 + 3) ∧
      plancherelTwoP 4 h - plancherelTwoP 3 h =
        h ^ 2 * (h ^ 2 + 2) * (h ^ 4 + 4 * h ^ 2 + 2) := by
    intro h
    obtain ⟨hp1, hp2, hp3, hp4⟩ := plancherelTwoP_binomial_closed_forms h
    rw [hp1, hp2, hp3, hp4]
    exact ⟨by ring, by ring, by ring⟩
  have hmono : ∀ h : R, h ≠ 0 →
      0 < plancherelTwoP 1 h ∧
      1 < plancherelTwoP 1 h ∧
      plancherelTwoP 1 h < plancherelTwoP 2 h ∧
      plancherelTwoP 2 h < plancherelTwoP 3 h ∧
      plancherelTwoP 3 h < plancherelTwoP 4 h := by
    intro h hh
    have hsq_pos : 0 < h ^ 2 := by
      rcases lt_or_gt_of_ne hh with hlt | hgt
      · have hpos : 0 < -h := neg_pos.mpr hlt
        have heq : (-h) ^ 2 = h ^ 2 := neg_sq h
        rw [← heq]
        exact pow_pos hpos 2
      · exact pow_pos hgt 2
    have h4_nn : 0 ≤ h ^ 4 := by
      have heq : h ^ 4 = (h ^ 2) ^ 2 := by ring
      rw [heq]; exact sq_nonneg _
    obtain ⟨hs12, hs23, hs34⟩ := hsteps h
    have hp1_eq : plancherelTwoP 1 h = 1 + h ^ 2 := rfl
    have hd12 : 0 < h ^ 2 * (h ^ 2 + 2) := mul_pos hsq_pos (by linarith)
    have hd23 : 0 < h ^ 2 * (h ^ 2 + 1) * (h ^ 2 + 3) :=
      mul_pos (mul_pos hsq_pos (by linarith)) (by linarith)
    have hd34 : 0 < h ^ 2 * (h ^ 2 + 2) * (h ^ 4 + 4 * h ^ 2 + 2) :=
      mul_pos (mul_pos hsq_pos (by linarith)) (by linarith)
    refine ⟨by linarith, by linarith, by linarith, by linarith, by linarith⟩
  refine ⟨hsteps, hmono, ?_⟩
  intro q qi hq hq_gt1
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := lt_trans h1 hq_gt1
  have hsub : q * (1 - qi) = q - 1 := by linear_combination -hq
  have hqi_lt1 : qi < 1 := sub_pos.mp (pos_of_pos_mul_pos hq_pos (by rw [hsub]; linarith))
  have hh_ne : q - qi ≠ 0 := ne_of_gt (by linarith)
  obtain ⟨_, h01, h12, h23, h34⟩ := hmono (q - qi) hh_ne
  exact ⟨h01, h12, h23, h34⟩

/-- `[2]_q²`-cleared two-row `SU(2)` Reshetikhin–Turaev / Ocneanu Markov trace of `σ₀^{2n} ∈ H₂(R, q)`:
`M_{2n}(q) = (q² + 1 + qi²) q^{2n} + qi^{2n}` (weights `[3]_q / [2]_q²` on `(2)` and `1 / [2]_q²`
on `(1,1)`, summing to `([3]_q + 1) / [2]_q² = 1`). -/
def ocneanuTwoRowCleared {R : Type*} [CommRing R] (n : ℕ) (q qi : R) : R :=
  (q ^ 2 + 1 + qi ^ 2) * q ^ (2 * n) + qi ^ (2 * n)

/-- **Strict Positivity & Monotonicity of the Two-Row Ocneanu–Markov Trace Across `2n ∈ {2, 4, 6, 8}`:**
1. Partition-of-unity sum of the cleared two-row weights: `(q² + 1 + qi²) + 1 = (q + qi)²`
   whenever `q * qi = 1`.
2. For every `q > 1` with `q * qi = 1` and every `n : ℕ`,
   `0 < ocneanuTwoRowCleared n q qi < ocneanuTwoRowCleared (n + 1) q qi`, forcing in particular
   `0 < M₂(q) < M₄(q) < M₆(q) < M₈(q)`. -/
theorem ocneanuTwoRowCleared_partition_and_strict_monotonicity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq_gt1 : 1 < q) :
    (q ^ 2 + 1 + qi ^ 2) + 1 = (q + qi) ^ 2 ∧
    (∀ n : ℕ, 0 < ocneanuTwoRowCleared n q qi ∧
      ocneanuTwoRowCleared n q qi < ocneanuTwoRowCleared (n + 1) q qi) ∧
    (ocneanuTwoRowCleared 1 q qi < ocneanuTwoRowCleared 2 q qi ∧
      ocneanuTwoRowCleared 2 q qi < ocneanuTwoRowCleared 3 q qi ∧
      ocneanuTwoRowCleared 3 q qi < ocneanuTwoRowCleared 4 q qi) := by
  have hpart : (q ^ 2 + 1 + qi ^ 2) + 1 = (q + qi) ^ 2 := by
    linear_combination -2 * hq
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := lt_trans h1 hq_gt1
  have hqi_pos : 0 < qi := pos_of_pos_mul_pos hq_pos (by rw [hq]; exact h1)
  have hsub : q * (1 - qi) = q - 1 := by linear_combination -hq
  have hqi_lt1 : qi < 1 := sub_pos.mp (pos_of_pos_mul_pos hq_pos (by rw [hsub]; linarith))
  have hq2_gt1 : 1 < q ^ 2 := by
    have hm := mul_lt_mul hq_gt1 (le_of_lt hq_gt1) h1 (le_of_lt hq_pos)
    simpa [sq] using hm
  have hq3_gt3 : 3 < q ^ 2 + 1 + qi ^ 2 := by
    have hq3_sk : q ^ 2 + 1 + qi ^ 2 - 3 = (q - qi) ^ 2 := by
      linear_combination 2 * hq
    have hh_sq_pos : 0 < (q - qi) ^ 2 := pow_pos (by linarith) 2
    linarith
  have hqn_ge1 : ∀ k : ℕ, 1 ≤ q ^ k := by
    intro k
    induction k with
    | zero => simp
    | succ m ih =>
      rw [pow_succ]
      calc (1 : R) = 1 * 1 := by ring
        _ ≤ q ^ m * q := mul_le_mul ih (le_of_lt hq_gt1) (le_of_lt h1) (pow_nonneg (le_of_lt hq_pos) m)
  have hqin_le1 : ∀ k : ℕ, qi ^ k ≤ 1 :=
    pow_le_one_of_unit_interval (le_of_lt hqi_pos) (le_of_lt hqi_lt1)
  have hall : ∀ n : ℕ, 0 < ocneanuTwoRowCleared n q qi ∧
      ocneanuTwoRowCleared n q qi < ocneanuTwoRowCleared (n + 1) q qi := by
    intro n
    unfold ocneanuTwoRowCleared
    have hpos : 0 < (q ^ 2 + 1 + qi ^ 2) * q ^ (2 * n) + qi ^ (2 * n) :=
      add_pos (mul_pos (by linarith) (pow_pos hq_pos _)) (pow_pos hqi_pos _)
    have hdiff :
        ((q ^ 2 + 1 + qi ^ 2) * q ^ (2 * (n + 1)) + qi ^ (2 * (n + 1))) -
          ((q ^ 2 + 1 + qi ^ 2) * q ^ (2 * n) + qi ^ (2 * n)) =
        (q ^ 2 + 1 + qi ^ 2) * q ^ (2 * n) * (q ^ 2 - 1) +
          qi ^ (2 * n) * (qi ^ 2 - 1) := by
      have he : 2 * (n + 1) = 2 * n + 2 := by omega
      rw [he, pow_add, pow_add]
      ring
    have hqi2_eq : q ^ 2 * (1 - qi ^ 2) = q ^ 2 - 1 := by
      have hq2i2 : q ^ 2 * qi ^ 2 = 1 := by
        calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
          _ = 1 := by rw [hq]; norm_num
      linear_combination -hq2i2
    -- Using `q^2 * (1 - qi^2) = q^2 - 1` makes the difference manifestly positive!
    have hdiff_q2 :
        q ^ 2 * (((q ^ 2 + 1 + qi ^ 2) * q ^ (2 * (n + 1)) + qi ^ (2 * (n + 1))) -
          ((q ^ 2 + 1 + qi ^ 2) * q ^ (2 * n) + qi ^ (2 * n))) =
        (q ^ 2 - 1) * (q ^ 2 * (q ^ 2 + 1 + qi ^ 2) * q ^ (2 * n) - qi ^ (2 * n)) := by
      linear_combination
        (q ^ 2 + 1 + qi ^ 2) * q ^ (2 * n + 2) * (0 : R) +
        q ^ 2 * hdiff - qi ^ (2 * n) * hqi2_eq
    have hq2n_ge1 : 1 ≤ q ^ (2 * n) := hqn_ge1 (2 * n)
    have hqi2n_le1 : qi ^ (2 * n) ≤ 1 := hqin_le1 (2 * n)
    have hterm1 : 3 ≤ (q ^ 2 + 1 + qi ^ 2) * q ^ (2 * n) := by
      calc (3 : R) = 3 * 1 := by ring
        _ ≤ (q ^ 2 + 1 + qi ^ 2) * q ^ (2 * n) :=
            mul_le_mul (le_of_lt hq3_gt3) hq2n_ge1 (le_of_lt h1) (by linarith)
    have hterm2 : 3 ≤ q ^ 2 * ((q ^ 2 + 1 + qi ^ 2) * q ^ (2 * n)) := by
      calc (3 : R) = 1 * 3 := by ring
        _ ≤ q ^ 2 * ((q ^ 2 + 1 + qi ^ 2) * q ^ (2 * n)) :=
            mul_le_mul (le_of_lt hq2_gt1) hterm1 (by norm_num) (le_of_lt (lt_trans h1 hq2_gt1))
    have hinner_pos : 0 < q ^ 2 * (q ^ 2 + 1 + qi ^ 2) * q ^ (2 * n) - qi ^ (2 * n) := by
      have hassoc : q ^ 2 * (q ^ 2 + 1 + qi ^ 2) * q ^ (2 * n) =
          q ^ 2 * ((q ^ 2 + 1 + qi ^ 2) * q ^ (2 * n)) := by ring
      linarith
    have hscaled_pos :
        0 < q ^ 2 * (((q ^ 2 + 1 + qi ^ 2) * q ^ (2 * (n + 1)) + qi ^ (2 * (n + 1))) -
          ((q ^ 2 + 1 + qi ^ 2) * q ^ (2 * n) + qi ^ (2 * n))) := by
      rw [hdiff_q2]
      exact mul_pos (by linarith) hinner_pos
    have hstep_pos := pos_of_pos_mul_pos (lt_trans h1 hq2_gt1) hscaled_pos
    exact ⟨hpos, sub_pos.mp hstep_pos⟩
  exact ⟨hpart, hall, ⟨(hall 1).2, (hall 2).2, (hall 3).2⟩⟩

/-! ## Section 3: `Z ↔ H` Swap Falsification Certificate Across All `3! = 6` Permutations -/

/-- Predicate enumerating the `3! = 6` bijective carrier assignments `(c_W, c_Z, c_H)` of the
positive-genus Bring sub-saturating torus-link twists `{4, 6, 8}`. -/
def IsCarrierTripletPermutation (cW cZ cH : ℕ) : Prop :=
  (cW = 4 ∧ cZ = 6 ∧ cH = 8) ∨
  (cW = 4 ∧ cZ = 8 ∧ cH = 6) ∨
  (cW = 6 ∧ cZ = 4 ∧ cH = 8) ∨
  (cW = 6 ∧ cZ = 8 ∧ cH = 4) ∨
  (cW = 8 ∧ cZ = 4 ∧ cH = 6) ∨
  (cW = 8 ∧ cZ = 6 ∧ cH = 4)

/-- **Six-Permutation Monotonicity Uniqueness Theorem (`(4, 6, 8)` Unique Among `3! = 6`):**
For any carrier observable `F : ℕ → R` satisfying `F 4 < F 6` and `F 6 < F 8` in `[LinearOrder R]`,
among all `3! = 6` permutations `(cW, cZ, cH)` of `{4, 6, 8}`, strict ordering
`F cW < F cZ ∧ F cZ < F cH` holds if and only if `(cW, cZ, cH) = (4, 6, 8)`. -/
theorem unique_monotone_carrier_permutation_4_6_8
    {R : Type*} [LinearOrder R] (F : ℕ → R) (h46 : F 4 < F 6) (h68 : F 6 < F 8)
    {cW cZ cH : ℕ} (hperm : IsCarrierTripletPermutation cW cZ cH) :
    (F cW < F cZ ∧ F cZ < F cH) ↔ (cW = 4 ∧ cZ = 6 ∧ cH = 8) := by
  have h48 : F 4 < F 8 := lt_trans h46 h68
  constructor
  · rintro ⟨hWZ, hZH⟩
    rcases hperm with h1 | h2 | h3 | h4 | h5 | h6
    · exact h1
    · rcases h2 with ⟨rfl, rfl, rfl⟩; exact absurd hZH (not_lt_of_gt h68)
    · rcases h3 with ⟨rfl, rfl, rfl⟩; exact absurd hWZ (not_lt_of_gt h46)
    · rcases h4 with ⟨rfl, rfl, rfl⟩; exact absurd hZH (not_lt_of_gt h48)
    · rcases h5 with ⟨rfl, rfl, rfl⟩; exact absurd hWZ (not_lt_of_gt h48)
    · rcases h6 with ⟨rfl, rfl, rfl⟩; exact absurd hWZ (not_lt_of_gt h68)
  · rintro ⟨rfl, rfl, rfl⟩
    exact ⟨h46, h68⟩

/-- **Universal Exclusion of All Three `c_Z < c_W` Permutations (`cos θ_W > 1`, `sin²θ_W < 0`):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` and every `h ≠ 0` (`q > 1`),
all three inverted-vector permutations `(cW, cZ) ∈ {(6, 4), (8, 4), (8, 6)}` violate tree/on-shell
Weinberg mixing `m_W < m_Z` even WITH the `([2]_q / 2)² = (4 + h²) / 4` dressing:
`plancherelTwoP (cZ / 2) h * (4 + h ^ 2) < 4 * plancherelTwoP (cW / 2) h`
(giving `m_Z / m_W < 1`, `cos²θ_W > 1`, `sin²θ_W < 0`, and tachyonic Sirlin `M_W² < 0`). -/
theorem inverted_wz_permutations_violate_weinberg_universally
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {h : R} (hh : h ≠ 0) :
    plancherelTwoP 2 h * (4 + h ^ 2) < 4 * plancherelTwoP 3 h ∧
    plancherelTwoP 2 h * (4 + h ^ 2) < 4 * plancherelTwoP 4 h ∧
    plancherelTwoP 3 h * (4 + h ^ 2) < 4 * plancherelTwoP 4 h := by
  obtain ⟨_, hp2, hp3, hp4⟩ := plancherelTwoP_binomial_closed_forms h
  have hsq_pos : 0 < h ^ 2 := by
    rcases lt_or_gt_of_ne hh with hlt | hgt
    · have heq : (-h) ^ 2 = h ^ 2 := neg_sq h
      rw [← heq]; exact pow_pos (neg_pos.mpr hlt) 2
    · exact pow_pos hgt 2
  have h4_nn : 0 ≤ h ^ 4 := by
    have heq : h ^ 4 = (h ^ 2) ^ 2 := by ring
    rw [heq]; exact sq_nonneg _
  have h6_nn : 0 ≤ h ^ 6 := by
    have heq : h ^ 6 = (h ^ 3) ^ 2 := by ring
    rw [heq]; exact sq_nonneg _
  have h8_nn : 0 ≤ h ^ 8 := by
    have heq : h ^ 8 = (h ^ 4) ^ 2 := by ring
    rw [heq]; exact sq_nonneg _
  have e64 : 4 * plancherelTwoP 3 h - plancherelTwoP 2 h * (4 + h ^ 2) =
      11 * h ^ 2 + 13 * h ^ 4 + 3 * h ^ 6 := by
    rw [hp2, hp3]; ring
  have e86 : 4 * plancherelTwoP 4 h - plancherelTwoP 3 h * (4 + h ^ 2) =
      15 * h ^ 2 + 34 * h ^ 4 + 19 * h ^ 6 + 3 * h ^ 8 := by
    rw [hp3, hp4]; ring
  have h64 : plancherelTwoP 2 h * (4 + h ^ 2) < 4 * plancherelTwoP 3 h := by linarith
  have h86 : plancherelTwoP 3 h * (4 + h ^ 2) < 4 * plancherelTwoP 4 h := by linarith
  have hp2_lt_p3 : plancherelTwoP 2 h < plancherelTwoP 3 h :=
    ((plancherelTwoP_steps_and_strict_monotonicity_2_4_6_8).2.1 h hh).2.2.2.1
  have h84 : plancherelTwoP 2 h * (4 + h ^ 2) < 4 * plancherelTwoP 4 h := by
    have hm : plancherelTwoP 2 h * (4 + h ^ 2) < plancherelTwoP 3 h * (4 + h ^ 2) :=
      mul_lt_mul_of_pos_right hp2_lt_p3 (by linarith)
    exact lt_trans hm h86
  exact ⟨h64, h84, h86⟩

/-- **Canonical `(4, 6, 8)` Dressed Boson Ordering `m_W < m_Z < m_H` (`∀ h ≠ 0`):**
Under canonical `(W, Z, H) = (T(2,4), T(2,6), T(2,8))`:
1. `4 · 2 P₂(h) < (4 + h²) · 2 P₃(h)` (`m_W < m_Z`, `0 < cos θ_W < 1`, `sin²θ_W > 0`), with exact
   gap `h² (13 + 22 h² + 9 h⁴ + h⁶) > 0` for every `h ≠ 0`;
2. `25 (4 + h²) (2 P₃(h))² < 144 (2 P₄(h))²` (`m_Z < m_H^(tree)` in
   `m_H / m_Z = (P₄ / P₃) (6 / 5) (2 / [2]_q)`, holding for EVERY `h : R` including `h = 0`). -/
theorem canonical_dressed_boson_ordering_4_6_8
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {h : R} (hh : h ≠ 0) :
    (plancherelTwoP 3 h * (4 + h ^ 2) - 4 * plancherelTwoP 2 h =
        h ^ 2 * (13 + 22 * h ^ 2 + 9 * h ^ 4 + h ^ 6) ∧
      4 * plancherelTwoP 2 h < plancherelTwoP 3 h * (4 + h ^ 2)) ∧
    (144 * (plancherelTwoP 4 h) ^ 2 - 25 * (4 + h ^ 2) * (plancherelTwoP 3 h) ^ 2 =
        144 * h ^ 16 + 1991 * h ^ 14 + 11026 * h ^ 12 + 31195 * h ^ 10 +
          47598 * h ^ 8 + 37866 * h ^ 6 + 13820 * h ^ 4 + 1655 * h ^ 2 + 44 ∧
      25 * (4 + h ^ 2) * (plancherelTwoP 3 h) ^ 2 < 144 * (plancherelTwoP 4 h) ^ 2) := by
  obtain ⟨_, hp2, hp3, hp4⟩ := plancherelTwoP_binomial_closed_forms h
  have hsq_pos : 0 < h ^ 2 := by
    rcases lt_or_gt_of_ne hh with hlt | hgt
    · have heq : (-h) ^ 2 = h ^ 2 := neg_sq h
      rw [← heq]; exact pow_pos (neg_pos.mpr hlt) 2
    · exact pow_pos hgt 2
  have heven_nn : ∀ k : ℕ, 0 ≤ h ^ (2 * k) := by
    intro k
    rw [pow_mul]
    exact pow_nonneg (le_of_lt hsq_pos) k
  have h4 := heven_nn 2; norm_num at h4
  have h6 := heven_nn 3; norm_num at h6
  have h8 := heven_nn 4; norm_num at h8
  have h10 := heven_nn 5; norm_num at h10
  have h12 := heven_nn 6; norm_num at h12
  have h14 := heven_nn 7; norm_num at h14
  have h16 := heven_nn 8; norm_num at h16
  have eZW : plancherelTwoP 3 h * (4 + h ^ 2) - 4 * plancherelTwoP 2 h =
      h ^ 2 * (13 + 22 * h ^ 2 + 9 * h ^ 4 + h ^ 6) := by
    rw [hp2, hp3]; ring
  have hZW_pos : 0 < h ^ 2 * (13 + 22 * h ^ 2 + 9 * h ^ 4 + h ^ 6) :=
    mul_pos hsq_pos (by linarith)
  have eZH : 144 * (plancherelTwoP 4 h) ^ 2 - 25 * (4 + h ^ 2) * (plancherelTwoP 3 h) ^ 2 =
      144 * h ^ 16 + 1991 * h ^ 14 + 11026 * h ^ 12 + 31195 * h ^ 10 +
        47598 * h ^ 8 + 37866 * h ^ 6 + 13820 * h ^ 4 + 1655 * h ^ 2 + 44 := by
    rw [hp3, hp4]; ring
  exact ⟨⟨eZW, by linarith⟩, ⟨eZH, by linarith⟩⟩

/-- **`Z ↔ H` Swap Falsification Certificate (`(4, 8, 6)` vs Canonical `(4, 6, 8)`):**
Proves three division-free algebraic falsifications of swapping `Z ↔ T(2,8)` and `H ↔ T(2,6)`:
1. **Bare Plancherel & Ocneanu Ordering Reversal (`∀ q > 1`):**
   `plancherelTwoP 3 (q - qi) < plancherelTwoP 4 (q - qi)` and
   `ocneanuTwoRowCleared 3 q qi < ocneanuTwoRowCleared 4 q qi`, reversing `M_bare(Z) < M_bare(H)`.
2. **Scale-Free Weinberg–Sirlin vs `[3]_q v / 6` Higgs Collapse (`∀ h ≠ 0`):**
   Cancelling `v²`, `π α_EM`, `1 - Δr`, `6/5`, and `cLoop`, the cleared Sirlin Higgs squared-mass
   denominator `D(cZ) = (2 P_{cZ/2}(h) (4 + h²))² - 16 (2 P₂(h))²` jumps under `cZ : 6 ↦ 8` by
   `D(8) - D(6) = (4 + h²)² ((2 P₄(h))² - (2 P₃(h))²) > 0`, so `D(6) < D(8)` universally:
   whenever canonical `(4, 6, 8)` matches the spin-1 Plancherel Higgs scale `6 m_H = [3]_q v`
   (`A = D(6) * mH_Pl²`), the `Z ↔ H` swap strictly undershoots `mH_Pl²` (`A < D(8) * mH_Pl²`
   for every `mH_Pl ≠ 0`).
3. **Georgi–Quinn–Weinberg `Λ^{even} 5` UV Ceiling Violation (`sin²θ_W^swap > 3/8` vs
   `0 < sin²θ_W^can < 3/8`):**
   Across the integer-cleared window `1 ≤ 25 h²` and `16 h² ≤ 1` (which traps `h₀² ≈ 0.04371` at
   our local ambient patch benchmark `q₀` with zero decimal literals):
   - **Swapped `(4, 8, 6)` violates the `3/8` UV ceiling:**
     `128 (2 P₂(h))² < 5 (2 P₄(h) (4 + h²))²` (`cos²θ_W^swap < 5/8`, `sin²θ_W^swap > 3/8`, forcing
     unphysical negative RG running time `t < 0` in `24 invAEM sinSqW = 9 invAEM - 109 t`);
   - **Canonical `(4, 6, 8)` lies strictly inside `(0, 3/8)` (`t > 0`):**
     `5 (2 P₃(h) (4 + h²))² < 128 (2 P₂(h))² < 8 (2 P₃(h) (4 + h²))²`. -/
theorem zh_swap_falsification_certificate
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    (∀ q qi : R, q * qi = 1 → 1 < q →
      plancherelTwoP 3 (q - qi) < plancherelTwoP 4 (q - qi) ∧
      ocneanuTwoRowCleared 3 q qi < ocneanuTwoRowCleared 4 q qi) ∧
    (∀ h : R, h ≠ 0 →
      let dCan := (plancherelTwoP 3 h * (4 + h ^ 2)) ^ 2 - 16 * (plancherelTwoP 2 h) ^ 2
      let dSwap := (plancherelTwoP 4 h * (4 + h ^ 2)) ^ 2 - 16 * (plancherelTwoP 2 h) ^ 2
      dSwap - dCan =
        (4 + h ^ 2) ^ 2 * ((plancherelTwoP 4 h) ^ 2 - (plancherelTwoP 3 h) ^ 2) ∧
      0 < dCan ∧
      dCan < dSwap ∧
      (∀ A mHPl : R, mHPl ≠ 0 → A = dCan * mHPl ^ 2 → A < dSwap * mHPl ^ 2)) ∧
    (∀ h : R, 1 ≤ 25 * h ^ 2 →
      128 * (plancherelTwoP 2 h) ^ 2 < 5 * (plancherelTwoP 4 h * (4 + h ^ 2)) ^ 2) ∧
    (∀ h : R, h ≠ 0 → 16 * h ^ 2 ≤ 1 →
      5 * (plancherelTwoP 3 h * (4 + h ^ 2)) ^ 2 < 128 * (plancherelTwoP 2 h) ^ 2 ∧
      128 * (plancherelTwoP 2 h) ^ 2 < 8 * (plancherelTwoP 3 h * (4 + h ^ 2)) ^ 2) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro q qi hq hq_gt1
    exact ⟨((plancherelTwoP_steps_and_strict_monotonicity_2_4_6_8).2.2 q qi hq hq_gt1).2.2.2,
      ((ocneanuTwoRowCleared_partition_and_strict_monotonicity hq hq_gt1).2.2).2.2⟩
  · intro h hh
    dsimp only
    have hstep := ((plancherelTwoP_steps_and_strict_monotonicity_2_4_6_8).2.1 h hh)
    have hp1_pos : 0 < plancherelTwoP 1 h := hstep.1
    have hp12 : plancherelTwoP 1 h < plancherelTwoP 2 h := hstep.2.2.1
    have hp23 : plancherelTwoP 2 h < plancherelTwoP 3 h := hstep.2.2.2.1
    have hp34 : plancherelTwoP 3 h < plancherelTwoP 4 h := hstep.2.2.2.2
    have hp2_pos : 0 < plancherelTwoP 2 h := lt_trans hp1_pos hp12
    have hp3_pos : 0 < plancherelTwoP 3 h := lt_trans hp2_pos hp23
    have hp4_pos : 0 < plancherelTwoP 4 h := lt_trans hp3_pos hp34
    have hZW : 4 * plancherelTwoP 2 h < plancherelTwoP 3 h * (4 + h ^ 2) :=
      ((canonical_dressed_boson_ordering_4_6_8 hh).1).2
    have hdiff_eq :
        ((plancherelTwoP 4 h * (4 + h ^ 2)) ^ 2 - 16 * (plancherelTwoP 2 h) ^ 2) -
          ((plancherelTwoP 3 h * (4 + h ^ 2)) ^ 2 - 16 * (plancherelTwoP 2 h) ^ 2) =
        (4 + h ^ 2) ^ 2 * ((plancherelTwoP 4 h) ^ 2 - (plancherelTwoP 3 h) ^ 2) := by ring
    have hdCan_pos :
        0 < (plancherelTwoP 3 h * (4 + h ^ 2)) ^ 2 - 16 * (plancherelTwoP 2 h) ^ 2 := by
      have hfac : (plancherelTwoP 3 h * (4 + h ^ 2)) ^ 2 - 16 * (plancherelTwoP 2 h) ^ 2 =
          (plancherelTwoP 3 h * (4 + h ^ 2) - 4 * plancherelTwoP 2 h) *
            (plancherelTwoP 3 h * (4 + h ^ 2) + 4 * plancherelTwoP 2 h) := by ring
      rw [hfac]
      exact mul_pos (by linarith) (by linarith)
    have hgap_pos :
        0 < (4 + h ^ 2) ^ 2 * ((plancherelTwoP 4 h) ^ 2 - (plancherelTwoP 3 h) ^ 2) := by
      have h4h2_pos : 0 < 4 + h ^ 2 := by
        have h2nn : 0 ≤ h ^ 2 := sq_nonneg h
        linarith
      have hp43_sq : 0 < (plancherelTwoP 4 h) ^ 2 - (plancherelTwoP 3 h) ^ 2 := by
        have hf : (plancherelTwoP 4 h) ^ 2 - (plancherelTwoP 3 h) ^ 2 =
            (plancherelTwoP 4 h - plancherelTwoP 3 h) *
              (plancherelTwoP 4 h + plancherelTwoP 3 h) := by ring
        rw [hf]
        exact mul_pos (by linarith) (by linarith)
      exact mul_pos (pow_pos h4h2_pos 2) hp43_sq
    refine ⟨hdiff_eq, hdCan_pos, by linarith, ?_⟩
    intro A mHPl hm_ne hA
    have hm_sq_pos : 0 < mHPl ^ 2 := by
      rcases lt_or_gt_of_ne hm_ne with hlt | hgt
      · have heq : (-mHPl) ^ 2 = mHPl ^ 2 := neg_sq mHPl
        rw [← heq]; exact pow_pos (neg_pos.mpr hlt) 2
      · exact pow_pos hgt 2
    rw [hA]
    exact mul_lt_mul_of_pos_right (by linarith) hm_sq_pos
  · intro h h25
    obtain ⟨_, hp2, _, hp4⟩ := plancherelTwoP_binomial_closed_forms h
    have hs_nn : 0 ≤ h ^ 2 := sq_nonneg h
    have heven_nn : ∀ k : ℕ, 0 ≤ h ^ (2 * k) := by
      intro k; rw [pow_mul]; exact pow_nonneg hs_nn k
    have h6 := heven_nn 3; norm_num at h6
    have h8 := heven_nn 4; norm_num at h8
    have h10 := heven_nn 5; norm_num at h10
    have h12 := heven_nn 6; norm_num at h12
    have h14 := heven_nn 7; norm_num at h14
    have h16 := heven_nn 8; norm_num at h16
    have h18 := heven_nn 9; norm_num at h18
    have h20 := heven_nn 10; norm_num at h20
    have h25_sq : 1 ≤ (25 * h ^ 2) ^ 2 := by
      calc (1 : R) = 1 * 1 := by ring
        _ ≤ (25 * h ^ 2) * (25 * h ^ 2) :=
            mul_le_mul h25 h25 zero_le_one (by linarith)
        _ = (25 * h ^ 2) ^ 2 := by ring
    have hid :
        625 * (5 * (plancherelTwoP 4 h * (4 + h ^ 2)) ^ 2 - 128 * (plancherelTwoP 2 h) ^ 2) =
          625 * (5 * h ^ 20 + 110 * h ^ 18 + 1035 * h ^ 16 + 5430 * h ^ 14 +
            17355 * h ^ 12 + 34650 * h ^ 10 + 42442 * h ^ 8 + 29652 * h ^ 6) +
          9797 * ((25 * h ^ 2) ^ 2 - 1) + 21800 * (25 * h ^ 2 - 1) + 1597 := by
      rw [hp2, hp4]; ring
    have h625_pos : (0 : R) < 625 := by norm_num
    have hscaled :
        0 < 625 * (5 * (plancherelTwoP 4 h * (4 + h ^ 2)) ^ 2 - 128 * (plancherelTwoP 2 h) ^ 2) := by
      linarith
    have hpos := pos_of_pos_mul_pos h625_pos hscaled
    linarith
  · intro h hh h16
    obtain ⟨_, hp2, hp3, _⟩ := plancherelTwoP_binomial_closed_forms h
    -- Upper bound `128 * (2 P₂)² < 8 * (2 P₃ (4 + h²))²` holds for every `h ≠ 0`:
    have hZW : 4 * plancherelTwoP 2 h < plancherelTwoP 3 h * (4 + h ^ 2) :=
      ((canonical_dressed_boson_ordering_4_6_8 hh).1).2
    have hp2_pos : 0 < plancherelTwoP 2 h := by
      have hs : 0 ≤ h ^ 2 := sq_nonneg h
      have h4 : 0 ≤ h ^ 4 := by
        have heq : h ^ 4 = (h ^ 2) ^ 2 := by ring
        rw [heq]; exact sq_nonneg _
      rw [hp2]; linarith
    have hup : 128 * (plancherelTwoP 2 h) ^ 2 < 8 * (plancherelTwoP 3 h * (4 + h ^ 2)) ^ 2 := by
      have hfac : 8 * (plancherelTwoP 3 h * (4 + h ^ 2)) ^ 2 - 128 * (plancherelTwoP 2 h) ^ 2 =
          8 * (plancherelTwoP 3 h * (4 + h ^ 2) - 4 * plancherelTwoP 2 h) *
            (plancherelTwoP 3 h * (4 + h ^ 2) + 4 * plancherelTwoP 2 h) := by ring
      have hprod : 0 < 8 * (plancherelTwoP 3 h * (4 + h ^ 2) - 4 * plancherelTwoP 2 h) *
            (plancherelTwoP 3 h * (4 + h ^ 2) + 4 * plancherelTwoP 2 h) :=
        mul_pos (mul_pos (by norm_num) (by linarith)) (by linarith)
      linarith
    -- Lower bound `5 * (2 P₃ (4 + h²))² < 128 * (2 P₂)²` on `16 * h² ≤ 1`:
    set t : R := 16 * h ^ 2
    have ht0 : 0 ≤ t := mul_nonneg (by norm_num) (sq_nonneg h)
    have ht_pow : ∀ k : ℕ, t ^ k ≤ 1 := pow_le_one_of_unit_interval ht0 h16
    have ht1 := ht_pow 1; simp only [pow_one] at ht1
    have ht2 := ht_pow 2
    have ht3 := ht_pow 3
    have ht4 := ht_pow 4
    have ht5 := ht_pow 5
    have ht6 := ht_pow 6
    have ht7 := ht_pow 7
    have ht8 := ht_pow 8
    have hid_can :
        (16 : R) ^ 8 *
          (128 * (plancherelTwoP 2 h) ^ 2 - 5 * (plancherelTwoP 3 h * (4 + h ^ 2)) ^ 2) =
          206158430208 -
            (5 * t ^ 8 + 1440 * t ^ 7 + 170240 * t ^ 6 + 10608640 * t ^ 5 +
              363200512 * t ^ 4 + 6387924992 * t ^ 3 + 46254784512 * t ^ 2 +
              62277025792 * t) := by
      dsimp only [t]
      rw [hp2, hp3]
      ring
    have h16_8_pos : (0 : R) < (16 : R) ^ 8 := by norm_num
    have hscaled_can :
        0 < (16 : R) ^ 8 *
          (128 * (plancherelTwoP 2 h) ^ 2 - 5 * (plancherelTwoP 3 h * (4 + h ^ 2)) ^ 2) := by
      linarith
    have hlow_pos := pos_of_pos_mul_pos h16_8_pos hscaled_can
    exact ⟨by linarith, hup⟩

/-- **Non-Vacuous Conditional Premise Carrier (`0` Global Instances, `selected = "none"`):**
Isolates the physical carrier-to-mass monotonicity identification linking the proved `[CommRing R]`
two-row Plancherel ladder `plancherelTwoP` on `{T(2,4), T(2,6), T(2,8)}` (`2n ∈ {4, 6, 8}`) to the
electroweak boson mass ordering `(W±, Z⁰, H)`:
- Without this premise, pure set-level carrier algebra leaves the top two slots `{T(2,6), T(2,8)}`
  as `N12`'s one-bit named choice (`#14762`);
- Under this premise, `(cW, cZ, cH) = (4, 6, 8)` is forced uniquely among all `3! = 6`
  permutations. -/
class BosonTripletPlancherelOrderingPremise
    {R : Type*} [CommRing R] [LinearOrder R]
    (h : R) (cW cZ cH : ℕ) (mW mZ mH : R) : Prop where
  skein_ne_zero : h ≠ 0
  carrier_perm : IsCarrierTripletPermutation cW cZ cH
  mass_order_matches_plancherel :
    (mW < mZ ∧ mZ < mH) ↔
      (plancherelTwoP (cW / 2) h < plancherelTwoP (cZ / 2) h ∧
       plancherelTwoP (cZ / 2) h < plancherelTwoP (cH / 2) h)
  physical_boson_hierarchy : mW < mZ ∧ mZ < mH

/-- **Unique `(4, 6, 8)` Slot Selection Under `BosonTripletPlancherelOrderingPremise`:**
Over any strict ordered commutative ring, any instance of
`BosonTripletPlancherelOrderingPremise h cW cZ cH mW mZ mH` (in particular at `h = q - qi` for
any `1 < q` with `q * qi = 1`) forces `(cW, cZ, cH) = (4, 6, 8)`. -/
theorem boson_triplet_slots_forced_of_premise
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (h : R) (cW cZ cH : ℕ) (mW mZ mH : R)
    [inst : BosonTripletPlancherelOrderingPremise h cW cZ cH mW mZ mH] :
    cW = 4 ∧ cZ = 6 ∧ cH = 8 := by
  have hmono := (plancherelTwoP_steps_and_strict_monotonicity_2_4_6_8).2.1 h inst.skein_ne_zero
  have hp_ord := inst.mass_order_matches_plancherel.mp inst.physical_boson_hierarchy
  let F : ℕ → R := fun k => plancherelTwoP (k / 2) h
  have h46 : F 4 < F 6 := hmono.2.2.2.1
  have h68 : F 6 < F 8 := hmono.2.2.2.2
  exact (unique_monotone_carrier_permutation_4_6_8 F h46 h68 inst.carrier_perm).mp hp_ord

/-- **Constructive `ℤ` Satisfiability & Refutability Witnesses (`0` Global Instances, `0` `ℚ`/`ℝ`):**
Over `ℤ` at `h = 1`:
1. `BosonTripletPlancherelOrderingPremise (1 : ℤ) 4 6 8 5 13 34` is inhabited (non-vacuous);
2. `¬ BosonTripletPlancherelOrderingPremise (1 : ℤ) 4 8 6 5 13 34` holds (falsifiable under `Z ↔ H` swap). -/
theorem n12_int_satisfiability_and_refutability_witness :
    BosonTripletPlancherelOrderingPremise (1 : ℤ) 4 6 8 5 13 34 ∧
    ¬ BosonTripletPlancherelOrderingPremise (1 : ℤ) 4 8 6 5 13 34 := by
  obtain ⟨_, hp2, hp3, hp4⟩ := plancherelTwoP_binomial_closed_forms (1 : ℤ)
  refine ⟨?_, ?_⟩
  · exact
      { skein_ne_zero := by norm_num
        carrier_perm := Or.inl ⟨rfl, rfl, rfl⟩
        mass_order_matches_plancherel := by
          change ((5 : ℤ) < 13 ∧ (13 : ℤ) < 34) ↔
            (plancherelTwoP 2 (1 : ℤ) < plancherelTwoP 3 (1 : ℤ) ∧
             plancherelTwoP 3 (1 : ℤ) < plancherelTwoP 4 (1 : ℤ))
          rw [hp2, hp3, hp4]
          norm_num
        physical_boson_hierarchy := by norm_num }
  · intro hbad
    have hforced :=
      @boson_triplet_slots_forced_of_premise ℤ _ _ _ (1 : ℤ) 4 8 6 5 13 34 hbad
    omega

end QOU.StandardModel.BosonLadderWeinbergBarGradingAndPlancherelN12
