/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Stage-`T2` `γγ` `(2, 1)`-Hook Quark-Pair Projection (`qou-qs1d`, `qou-usxh`), `(q - 1)³` Triple-Zero Flavour Valuation (`qou-agc6`), and Second-Order Coleman–Glashow Discriminator (`qou-8q7e`)

Drains four Eightfold Way and Standard Model derivation-gap beans under Epics `qou-8lxd` and
`qou-4iop`, strictly at pre-transcription Stage `T2`
(`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorry`,
`0` custom axioms, `0` `Matrix`, `0` post-transcription `Module`/`LinearMap`/`Algebra`,
`0` `[Field]`, `0` `Classical`, `0` `noncomputable`, `0` `ℝ`/`ℂ`, `0` empirical literals,
`NO FITTING, EXCEPT CAL-1/2/3`, `selected = "none"`):

- **`qou-qs1d` + `qou-usxh`:** Defines the explicit 6-basis normal-form ring `H3NF R`
  (`[1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀]`), constructs the `[3]_q`-cleared central `(2, 1)` Wedderburn
  hook idempotent `hookIdemp21 h = 2 · 1 + h (σ₀ + σ₁) - (σ₀σ₁ + σ₁σ₀)` (`e² = (h² + 3) e`) and
  complete `6 = 4 + 1 + 1` Wedderburn decomposition over `[CommRing R]`, defines the `(2, 1)`-hook
  projected degree-`≥ 1` photon-pair state `quarkHookPairState h φ ψ`, proves exact vacuum
  vanishing at `φ = ψ = 0`, and proves that opposite-helicity `N1` chiral photons
  `γ₊ = 1 + q h V`, `γ₋ = 1 - q⁻¹ h V` (`V = σ₀ σ₁⁻¹`) satisfy `γ₊ γ₋ = 1 + h² (V - V²)` with
  `V - V²` lying `100%` inside the 4D `(2, 1)` hook block and strictly positive hook amplitudes
  (`c₀₁ - c₁₀ = h² (h² + 2)(h² + 3) > 0`, single-letter quark-channel split
  `c_{σ₁} - c_{σ₀} = h³ (h² + 2)(h² + 3) > 0` for `1 < q`).
- **`qou-agc6`:** Proves over `[CommRing R]` (`0 [Field]`) the `(q - 1)³` triple-zero valuation
  `q³ (h² ħ_q) = (q + 1)² (q - 1)³`, non-bar-oddness `A(q⁻¹) = -q² A(q)` of `h² ħ_q / √q`, exact
  bar-oddness and matching `4 (q - 1)³` leading jet of the rational chiral hook amplitude
  `h³ / [2]_q` (`q (q³ h³) - (q² + 1) (q³ (h² ħ_q)) = (q + 1)² (q - 1)⁴`), `U_q(sl₂)` Casimir
  `p–n` degeneracy, and the `(q - 1)¹` simple-zero obstruction for every Schur–Weyl pivot power `q^{2k}`.
- **`qou-8q7e`:** Proves over `[CommRing R]` the first-order Coleman–Glashow octet identity
  `(Δ_Σ - Δ_N) - Δ_Ξ = 0`, unconstrained `SU(3)_f` `27`-plet freedom `CG = c₂₇`, Morpurgo 1+2-body
  blindness vs 3-strand Borromean Vandermonde `-κ₃ (w_d - w_u)(w_s - w_u)(w_s - w_d) < 0`, and the
  zero-parameter `q`-Chebyshev strangeness-curvature law
  `(d² - 2) ((Δ_Σ - Δ_N) - Δ_Ξ) = -d (d - 2) (Δ_Ξ - Δ_N)` (`CG < 0` for `1 < q` and `Δ_N < Δ_Ξ`).

Across the framework `q(x) > 1` varies locally across spacetime patches; `q_0` enters only in the
companion 85-dps witness as our local proton-pinned ambient patch benchmark.

-- Ref: [colemanglashow1961] S. Coleman & S. L. Glashow, Phys. Rev. Lett. 6 (1961), 423–426
-- Ref: [gellmann1962] M. Gell-Mann, Phys. Rev. 125 (1962), 1067–1084
-- Ref: [morpurgo1989] G. Morpurgo, Phys. Rev. D 40 (1989), 2997–3011
-- Ref: [iwahori1964] N. Iwahori, J. Fac. Sci. Univ. Tokyo 10 (1964), 215–236
-- Ref: [wenzl1988] H. Wenzl, Invent. Math. 92 (1988), 349–383
-/

namespace QOU.EightfoldWay.GammaGammaQuarkHookAndColemanGlashow

open scoped BigOperators

/-! ## Part I — `qou-qs1d` & `qou-usxh`: Stage-`T2` `H₃(h)` Normal Form, `(2, 1)` Hook Idempotent & Chiral `γ₊ γ₋` Quark-Pair Projection -/

section GammaGammaHookProjection

/-- Six-basis normal-form element of `H₃(h)` (`[1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀]`, `0` `Matrix`/`Module`). -/
@[ext]
structure H3NF (R : Type*) where
  c0 : R
  cs0 : R
  cs1 : R
  c01 : R
  c10 : R
  c010 : R
  deriving DecidableEq, Repr

namespace H3NF

def zero {R : Type*} [CommRing R] : H3NF R := ⟨0, 0, 0, 0, 0, 0⟩
def one {R : Type*} [CommRing R] : H3NF R := ⟨1, 0, 0, 0, 0, 0⟩
def s0 {R : Type*} [CommRing R] : H3NF R := ⟨0, 1, 0, 0, 0, 0⟩
def s1 {R : Type*} [CommRing R] : H3NF R := ⟨0, 0, 1, 0, 0, 0⟩

def add {R : Type*} [CommRing R] (x y : H3NF R) : H3NF R :=
  ⟨x.c0 + y.c0, x.cs0 + y.cs0, x.cs1 + y.cs1,
   x.c01 + y.c01, x.c10 + y.c10, x.c010 + y.c010⟩

def sub {R : Type*} [CommRing R] (x y : H3NF R) : H3NF R :=
  ⟨x.c0 - y.c0, x.cs0 - y.cs0, x.cs1 - y.cs1,
   x.c01 - y.c01, x.c10 - y.c10, x.c010 - y.c010⟩

def smul {R : Type*} [CommRing R] (a : R) (x : H3NF R) : H3NF R :=
  ⟨a * x.c0, a * x.cs0, a * x.cs1, a * x.c01, a * x.c10, a * x.c010⟩

/-- Left multiplication by `σ₀` (`σ₀² = h σ₀ + 1`, `σ₀ σ₁ σ₀ = σ₁ σ₀ σ₁`). -/
def mulL0 {R : Type*} [CommRing R] (h : R) (y : H3NF R) : H3NF R :=
  ⟨y.cs0,
   y.c0 + h * y.cs0,
   y.c01,
   y.cs1 + h * y.c01,
   y.c010,
   y.c10 + h * y.c010⟩

/-- Left multiplication by `σ₁` (`σ₁² = h σ₁ + 1`, `σ₁ σ₀ σ₁ = σ₀ σ₁ σ₀`). -/
def mulL1 {R : Type*} [CommRing R] (h : R) (y : H3NF R) : H3NF R :=
  ⟨y.cs1,
   y.c10,
   y.c0 + h * y.cs1,
   y.c010,
   y.cs0 + h * y.c10,
   y.c01 + h * y.c010⟩

/-- Full bilinear associative multiplication on `H₃(h)`. -/
def mul {R : Type*} [CommRing R] (h : R) (x y : H3NF R) : H3NF R :=
  let y1 := mulL0 h y
  let y2 := mulL1 h y
  let y3 := mulL0 h y2
  let y4 := mulL1 h y1
  let y5 := mulL0 h y4
  add (add (add (smul x.c0 y) (smul x.cs0 y1)) (add (smul x.cs1 y2) (smul x.c01 y3)))
      (add (smul x.c10 y4) (smul x.c010 y5))

/-- Word-degree `≥ 1` projection (zeros out the `1`-channel `c0`). -/
def degPos {R : Type*} [CommRing R] (x : H3NF R) : H3NF R :=
  ⟨0, x.cs0, x.cs1, x.c01, x.c10, x.c010⟩

theorem mulL0_add {R : Type*} [CommRing R] (h : R) (u v : H3NF R) :
    mulL0 h (add u v) = add (mulL0 h u) (mulL0 h v) := by
  ext <;> (simp only [mulL0, add]; try ring)

theorem mulL1_add {R : Type*} [CommRing R] (h : R) (u v : H3NF R) :
    mulL1 h (add u v) = add (mulL1 h u) (mulL1 h v) := by
  ext <;> (simp only [mulL1, add]; try ring)

theorem mulL0_smul {R : Type*} [CommRing R] (h r : R) (u : H3NF R) :
    mulL0 h (smul r u) = smul r (mulL0 h u) := by
  ext <;> (simp only [mulL0, smul]; try ring)

theorem mulL1_smul {R : Type*} [CommRing R] (h r : R) (u : H3NF R) :
    mulL1 h (smul r u) = smul r (mulL1 h u) := by
  ext <;> (simp only [mulL1, smul]; try ring)

theorem mulL0_sq {R : Type*} [CommRing R] (h : R) (y : H3NF R) :
    mulL0 h (mulL0 h y) = add y (smul h (mulL0 h y)) := by
  ext <;> (simp only [mulL0, add, smul]; try ring)

theorem mulL1_sq {R : Type*} [CommRing R] (h : R) (y : H3NF R) :
    mulL1 h (mulL1 h y) = add y (smul h (mulL1 h y)) := by
  ext <;> (simp only [mulL1, add, smul]; try ring)

theorem mulL_braid {R : Type*} [CommRing R] (h : R) (y : H3NF R) :
    mulL1 h (mulL0 h (mulL1 h y)) = mulL0 h (mulL1 h (mulL0 h y)) := by
  ext <;> (simp only [mulL0, mulL1]; try ring)

theorem mul_eq_sum {R : Type*} [CommRing R] (h : R) (x y : H3NF R) :
    mul h x y =
      add (add (add (smul x.c0 y) (smul x.cs0 (mulL0 h y)))
               (add (smul x.cs1 (mulL1 h y)) (smul x.c01 (mulL0 h (mulL1 h y)))))
          (add (smul x.c10 (mulL1 h (mulL0 h y)))
               (smul x.c010 (mulL0 h (mulL1 h (mulL0 h y))))) := rfl

theorem mul_add_left {R : Type*} [CommRing R] (h : R) (a1 a2 c : H3NF R) :
    mul h (add a1 a2) c = add (mul h a1 c) (mul h a2 c) := by
  ext <;> (simp only [mul, add, smul]; ring)

theorem mul_smul_left {R : Type*} [CommRing R] (h r : R) (a c : H3NF R) :
    mul h (smul r a) c = smul r (mul h a c) := by
  ext <;> (simp only [mul, add, smul]; ring)

theorem mulL0_mul {R : Type*} [CommRing R] (h : R) (b c : H3NF R) :
    mulL0 h (mul h b c) = mul h (mulL0 h b) c := by
  simp only [mul, mulL0_add, mulL0_smul, mulL0_sq]
  ext <;> (simp only [mulL0, add, smul]; ring)

theorem mulL1_mul {R : Type*} [CommRing R] (h : R) (b c : H3NF R) :
    mulL1 h (mul h b c) = mul h (mulL1 h b) c := by
  have h5 : mulL1 h (mulL0 h (mulL1 h (mulL0 h c))) =
      add (mulL0 h (mulL1 h c)) (smul h (mulL0 h (mulL1 h (mulL0 h c)))) := by
    rw [mulL_braid h (mulL0 h c), mulL0_sq h c, mulL1_add, mulL1_smul, mulL0_add, mulL0_smul]
  simp only [mul, mulL1_add, mulL1_smul, mulL1_sq, mulL_braid h c, h5]
  ext <;> (simp only [mulL1, add, smul]; ring)

theorem mul_assoc {R : Type*} [CommRing R] (h : R) (a b c : H3NF R) :
    mul h (mul h a b) c = mul h a (mul h b c) := by
  calc
    mul h (mul h a b) c
        = add (add (add (smul a.c0 (mul h b c)) (smul a.cs0 (mul h (mulL0 h b) c)))
                   (add (smul a.cs1 (mul h (mulL1 h b) c)) (smul a.c01 (mul h (mulL0 h (mulL1 h b)) c))))
              (add (smul a.c10 (mul h (mulL1 h (mulL0 h b)) c))
                   (smul a.c010 (mul h (mulL0 h (mulL1 h (mulL0 h b))) c))) := by
      conv_lhs => rw [mul_eq_sum h a b]
      simp only [mul_add_left, mul_smul_left]
    _ = mul h a (mul h b c) := by
      conv_rhs => rw [mul_eq_sum h a (mul h b c)]
      simp only [mulL0_mul, mulL1_mul]

end H3NF

/-- **Hecke Relations, Artin Braid Law, and Associativity of `H3NF` (`[CommRing R]`):** -/
theorem h3nf_hecke_artin_and_assoc {R : Type*} [CommRing R] (h : R) :
    H3NF.mul h H3NF.s0 H3NF.s0 = H3NF.add (H3NF.smul h H3NF.s0) H3NF.one ∧
    H3NF.mul h H3NF.s1 H3NF.s1 = H3NF.add (H3NF.smul h H3NF.s1) H3NF.one ∧
    H3NF.mul h (H3NF.mul h H3NF.s0 H3NF.s1) H3NF.s0 =
      H3NF.mul h (H3NF.mul h H3NF.s1 H3NF.s0) H3NF.s1 ∧
    ∀ a b c : H3NF R, H3NF.mul h (H3NF.mul h a b) c = H3NF.mul h a (H3NF.mul h b c) := by
  refine ⟨?_, ?_, ?_, H3NF.mul_assoc h⟩
  · ext <;> (simp [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.s0, H3NF.one]; try ring)
  · ext <;> (simp [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.s1, H3NF.one]; try ring)
  · ext <;> (simp [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.s0, H3NF.s1]; try ring)

/-- `[3]_q`-cleared central `(2, 1)` Wedderburn hook idempotent `2 · 1 + h (σ₀ + σ₁) - (σ₀σ₁ + σ₁σ₀)`
(dimension `4` block of `H₃`, defined over every `[CommRing R]` with zero division or `q⁻¹`). -/
def hookIdemp21 {R : Type*} [CommRing R] (h : R) : H3NF R :=
  ⟨2, h, h, -1, -1, 0⟩

/-- `[2]_q [3]_q`-cleared 1D trivial `(3)` Wedderburn idempotent (`σᵢ ↦ q`). -/
def trivIdemp3 {R : Type*} [CommRing R] (qi : R) : H3NF R :=
  ⟨qi ^ 3, qi ^ 2, qi ^ 2, qi, qi, 1⟩

/-- `[2]_q [3]_q`-cleared 1D sign `(1, 1, 1)` Wedderburn idempotent (`σᵢ ↦ -q⁻¹`). -/
def signIdemp111 {R : Type*} [CommRing R] (q : R) : H3NF R :=
  ⟨q ^ 3, -(q ^ 2), -(q ^ 2), q, q, -1⟩

/-- **Centrality, `[3]_q`-Idempotency, and `6 = 4 + 1 + 1` Wedderburn Decomposition (`[CommRing R]`):**
1. Over *every* `[CommRing R]` and `h : R`, `hookIdemp21 h` lies in the centre `Z(H₃(h))` and
   satisfies `(hookIdemp21 h)² = (h² + 3) • hookIdemp21 h`;
2. Whenever `q * qi = 1` and `h = q - qi` (`d = q + qi`), the three Wedderburn idempotents satisfy
   `(d * (h² + 3)) • 1 = d • hookIdemp21 h + trivIdemp3 qi + signIdemp111 q` and annihilate
   pairwise (`e₂₁ * e₃ = 0`, `e₂₁ * e₁₁₁ = 0`, `e₃ * e₁₁₁ = 0`). -/
theorem hookIdemp21_central_idempotent_and_wedderburn_split {R : Type*} [CommRing R]
    (q qi h : R) :
    (∀ x : H3NF R, H3NF.mul h (hookIdemp21 h) x = H3NF.mul h x (hookIdemp21 h)) ∧
    H3NF.mul h (hookIdemp21 h) (hookIdemp21 h) = H3NF.smul (h ^ 2 + 3) (hookIdemp21 h) ∧
    (q * qi = 1 → h = q - qi →
      H3NF.add (H3NF.add (H3NF.smul (q + qi) (hookIdemp21 h)) (trivIdemp3 qi)) (signIdemp111 q) =
        H3NF.smul ((q + qi) * (h ^ 2 + 3)) H3NF.one ∧
      H3NF.mul h (hookIdemp21 h) (trivIdemp3 qi) = H3NF.zero ∧
      H3NF.mul h (hookIdemp21 h) (signIdemp111 q) = H3NF.zero ∧
      H3NF.mul h (trivIdemp3 qi) (signIdemp111 q) = H3NF.zero) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x
    ext <;> (simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, hookIdemp21]; ring)
  · ext <;> (simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, hookIdemp21]; ring)
  · intro hUnit hh
    subst hh
    refine ⟨?_, ?_, ?_, ?_⟩
    · ext
      · simp only [H3NF.add, H3NF.smul, H3NF.one, hookIdemp21, trivIdemp3, signIdemp111]
        linear_combination (q + qi) * hUnit
      · simp [H3NF.add, H3NF.smul, H3NF.one, hookIdemp21, trivIdemp3, signIdemp111]; try ring
      · simp [H3NF.add, H3NF.smul, H3NF.one, hookIdemp21, trivIdemp3, signIdemp111]; try ring
      · simp [H3NF.add, H3NF.smul, H3NF.one, hookIdemp21, trivIdemp3, signIdemp111]; try ring
      · simp [H3NF.add, H3NF.smul, H3NF.one, hookIdemp21, trivIdemp3, signIdemp111]; try ring
      · simp [H3NF.add, H3NF.smul, H3NF.one, hookIdemp21, trivIdemp3, signIdemp111]
    · ext
      · simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.zero, hookIdemp21, trivIdemp3]
        linear_combination (2 * qi) * hUnit
      · simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.zero, hookIdemp21, trivIdemp3]
        linear_combination (q * qi - qi ^ 2 + 1) * hUnit
      · simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.zero, hookIdemp21, trivIdemp3]
        linear_combination (q * qi - qi ^ 2 + 1) * hUnit
      · simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.zero, hookIdemp21, trivIdemp3]
        linear_combination (q - 2 * qi) * hUnit
      · simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.zero, hookIdemp21, trivIdemp3]
        linear_combination (q - 2 * qi) * hUnit
      · simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.zero, hookIdemp21, trivIdemp3]
        linear_combination (-2) * hUnit
    · ext
      · simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.zero, hookIdemp21, signIdemp111]
        linear_combination (2 * q) * hUnit
      · simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.zero, hookIdemp21, signIdemp111]
        linear_combination (q ^ 2 - q * qi - 1) * hUnit
      · simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.zero, hookIdemp21, signIdemp111]
        linear_combination (q ^ 2 - q * qi - 1) * hUnit
      · simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.zero, hookIdemp21, signIdemp111]
        linear_combination (-2 * q + qi) * hUnit
      · simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.zero, hookIdemp21, signIdemp111]
        linear_combination (-2 * q + qi) * hUnit
      · simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.zero, hookIdemp21, signIdemp111]
        linear_combination 2 * hUnit
    · ext
      · simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.zero, trivIdemp3, signIdemp111]
        linear_combination (q ^ 2 * qi ^ 2 - q * qi + 1) * hUnit
      · simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.zero, trivIdemp3, signIdemp111]
        ring
      · simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.zero, trivIdemp3, signIdemp111]
        ring
      · simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.zero, trivIdemp3, signIdemp111]
        linear_combination (q * qi) * hUnit
      · simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.zero, trivIdemp3, signIdemp111]
        linear_combination (q * qi) * hUnit
      · simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.zero, trivIdemp3, signIdemp111]
        linear_combination (q - qi) * hUnit

/-- Chiral photon vertex `V = σ₀ σ₁⁻¹ = σ₀(σ₁ - h) = -h σ₀ + σ₀σ₁` (`N1`). -/
def chiralVertexV {R : Type*} [CommRing R] (h : R) : H3NF R :=
  ⟨0, -h, 0, 1, 0, 0⟩

/-- Three-component photon polarisation parameters `(p0, p1, p01)`. -/
@[ext]
structure PhotonParam (R : Type*) where
  p0 : R
  p1 : R
  p01 : R
  deriving DecidableEq, Repr

def barePhoton {R : Type*} [CommRing R] : PhotonParam R := ⟨0, 0, 0⟩

/-- Chiral 4-term photon `γ(φ) = 1 + φ₀ σ₀ + φ₁ σ₁ + φ₀₁ V` in `H3NF R`. -/
def photonChiral {R : Type*} [CommRing R] (h : R) (φ : PhotonParam R) : H3NF R :=
  ⟨1, φ.p0 - h * φ.p01, φ.p1, φ.p01, 0, 0⟩

/-- **`[3]_q`-Cleared `(2, 1)`-Hook Projected Degree-`≥ 1` Photon-Pair State (`qou-qs1d`, `qou-usxh`):**
Projects `degPos (NF (γ(φ) · γ(ψ)))` onto the 4D `(2, 1)` Wedderburn hook block via `hookIdemp21 h`. -/
def quarkHookPairState {R : Type*} [CommRing R] (h : R) (φ ψ : PhotonParam R) : H3NF R :=
  H3NF.mul h (hookIdemp21 h)
    (H3NF.degPos (H3NF.mul h (photonChiral h φ) (photonChiral h ψ)))

/-- Single-letter `(σ₀, σ₁)` flavour-channel extraction map from `quarkHookPairState` (`qou-usxh`). -/
def extractHookLetterChannels {R : Type*} [CommRing R] (h : R) (φ ψ : PhotonParam R) : R × R :=
  let st := quarkHookPairState h φ ψ
  (st.cs0, st.cs1)

theorem photonVertex_pair_mul {R : Type*} [CommRing R] (h a b : R) :
    let V := chiralVertexV h
    let V2 := H3NF.mul h V V
    H3NF.mul h (photonChiral h ⟨0, 0, a⟩) (photonChiral h ⟨0, 0, b⟩) =
      H3NF.add (H3NF.add H3NF.one (H3NF.smul (a + b) V)) (H3NF.smul (a * b) V2) := by
  ext <;> (simp only [photonChiral, chiralVertexV, H3NF.mul, H3NF.mulL0, H3NF.mulL1,
    H3NF.add, H3NF.smul, H3NF.one]; ring)

/-- **Vacuum Reference Collapse vs Chiral `γ₊ γ₋` `(2, 1)` Hook Population (`qou-qs1d`, `qou-usxh`):**
1. At the bare reference point `φ = ψ = 0`, `degPos (NF (γ₀ · γ₀)) = 0` and
   `quarkHookPairState h 0 0 = 0` for every `h : R` (`extractHookLetterChannels = (0, 0)`);
2. For opposite-helicity `N1` chiral vertex photons `γ₊ = ⟨0, 0, q * h⟩` and
   `γ₋ = ⟨0, 0, -qi * h⟩` (`q * qi = 1`, `h = q - qi`):
   - `γ₊ · γ₋ = 1 + h² • (V - V²)`;
   - `V - V²` lies **100% inside the 4D `(2, 1)` Wedderburn hook block**:
     `hookIdemp21 h * (V - V²) = (h² + 3) • (V - V²)`;
   - `quarkHookPairState h γ₊ γ₋` has chiral 3-cycle hook asymmetry
     `c₀₁ - c₁₀ = h² * (h² + 2) * (h² + 3)` and single-letter quark-flavour asymmetry
     `c_{σ₁} - c_{σ₀} = h³ * (h² + 2) * (h² + 3)`. -/
theorem bare_vacuum_vs_chiral_photon_pair_hook21_population {R : Type*} [CommRing R]
    (q qi h : R) (hUnit : q * qi = 1) (hh : h = q - qi) :
    let γPlus : PhotonParam R := ⟨0, 0, q * h⟩
    let γMinus : PhotonParam R := ⟨0, 0, -qi * h⟩
    let V := chiralVertexV h
    let V2 := H3NF.mul h V V
    let st := quarkHookPairState h γPlus γMinus
    (H3NF.degPos (H3NF.mul h (photonChiral h barePhoton) (photonChiral h barePhoton)) = H3NF.zero ∧
     quarkHookPairState h barePhoton barePhoton = H3NF.zero ∧
     extractHookLetterChannels h barePhoton barePhoton = (0, 0)) ∧
    H3NF.mul h (photonChiral h γPlus) (photonChiral h γMinus) =
      H3NF.add H3NF.one (H3NF.smul (h ^ 2) (H3NF.sub V V2)) ∧
    H3NF.mul h (hookIdemp21 h) (H3NF.sub V V2) =
      H3NF.smul (h ^ 2 + 3) (H3NF.sub V V2) ∧
    st.c01 - st.c10 = h ^ 2 * (h ^ 2 + 2) * (h ^ 2 + 3) ∧
    st.cs1 = h ^ 3 * (2 * h ^ 2 + 3) ∧
    st.cs0 = -(h ^ 3 * (h ^ 4 + 3 * h ^ 2 + 3)) ∧
    st.cs1 - st.cs0 = h ^ 3 * (h ^ 2 + 2) * (h ^ 2 + 3) := by
  have hSum : q * h + -qi * h = h ^ 2 := by subst hh; ring
  have hProd : (q * h) * (-qi * h) = -(h ^ 2) := by
    linear_combination -(h ^ 2) * hUnit
  have hPair :
      H3NF.mul h (photonChiral h ⟨0, 0, q * h⟩) (photonChiral h ⟨0, 0, -qi * h⟩) =
        H3NF.add H3NF.one
          (H3NF.smul (h ^ 2) (H3NF.sub (chiralVertexV h) (H3NF.mul h (chiralVertexV h) (chiralVertexV h)))) := by
    rw [photonVertex_pair_mul h (q * h) (-qi * h), hSum, hProd]
    ext <;> (simp only [H3NF.add, H3NF.sub, H3NF.smul, H3NF.one]; ring)
  have hSt :
      quarkHookPairState h ⟨0, 0, q * h⟩ ⟨0, 0, -qi * h⟩ =
        H3NF.mul h (hookIdemp21 h)
          (H3NF.degPos (H3NF.add H3NF.one
            (H3NF.smul (h ^ 2) (H3NF.sub (chiralVertexV h) (H3NF.mul h (chiralVertexV h) (chiralVertexV h)))))) := by
    unfold quarkHookPairState
    rw [hPair]
  dsimp only
  refine ⟨⟨?_, ?_, ?_⟩, hPair, ?_, ?_, ?_, ?_, ?_⟩
  · ext <;> simp [H3NF.degPos, H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul,
      H3NF.zero, photonChiral, barePhoton]
  · ext <;> simp [quarkHookPairState, H3NF.degPos, H3NF.mul, H3NF.mulL0, H3NF.mulL1,
      H3NF.add, H3NF.smul, H3NF.zero, photonChiral, barePhoton, hookIdemp21]
  · simp [extractHookLetterChannels, quarkHookPairState, H3NF.degPos, H3NF.mul, H3NF.mulL0,
      H3NF.mulL1, H3NF.add, H3NF.smul, photonChiral, barePhoton, hookIdemp21]
  · ext <;> (simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.sub,
      H3NF.smul, hookIdemp21, chiralVertexV]; ring)
  · rw [hSt]
    simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.sub, H3NF.smul,
      H3NF.degPos, H3NF.one, hookIdemp21, chiralVertexV]
    ring
  · rw [hSt]
    simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.sub, H3NF.smul,
      H3NF.degPos, H3NF.one, hookIdemp21, chiralVertexV]
    ring
  · rw [hSt]
    simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.sub, H3NF.smul,
      H3NF.degPos, H3NF.one, hookIdemp21, chiralVertexV]
    ring
  · rw [hSt]
    simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.sub, H3NF.smul,
      H3NF.degPos, H3NF.one, hookIdemp21, chiralVertexV]
    ring

/-- **Strict Positivity of Chiral `γ₊ γ₋` `(2, 1)` Hook Amplitudes For `1 < q` (`[IsStrictOrderedRing R]`):** -/
theorem chiral_photon_pair_hook21_strictly_nonzero
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi h : R) (hq1 : 1 < q) (hUnit : q * qi = 1) (hh : h = q - qi) :
    let st := quarkHookPairState h ⟨0, 0, q * h⟩ ⟨0, 0, -qi * h⟩
    0 < h ∧
    0 < st.c01 - st.c10 ∧
    0 < st.cs1 - st.cs0 ∧
    st ≠ H3NF.zero := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hqi0 : 0 < qi := by
    rcases le_or_gt qi 0 with hle | hgt
    · exfalso
      have hnp : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hle
      linarith
    · exact hgt
  have hh_fac : h = qi * (q + 1) * (q - 1) := by
    subst hh
    linear_combination -q * hUnit
  have hh_pos : 0 < h := by
    rw [hh_fac]
    exact mul_pos (mul_pos hqi0 (by linarith)) (sub_pos.mpr hq1)
  have hpop := bare_vacuum_vs_chiral_photon_pair_hook21_population q qi h hUnit hh
  have hh2_pos : 0 < h ^ 2 := pow_pos hh_pos 2
  have hh3_pos : 0 < h ^ 3 := pow_pos hh_pos 3
  have hf2 : 0 < h ^ 2 + 2 := by linarith
  have hf3 : 0 < h ^ 2 + 3 := by linarith
  dsimp only
  refine ⟨hh_pos, ?_, ?_, ?_⟩
  · rw [hpop.2.2.2.1]
    exact mul_pos (mul_pos hh2_pos hf2) hf3
  · rw [hpop.2.2.2.2.2.2]
    exact mul_pos (mul_pos hh3_pos hf2) hf3
  · intro hZero
    have hc : (quarkHookPairState h ⟨0, 0, q * h⟩ ⟨0, 0, -qi * h⟩).cs1 = 0 := by
      rw [hZero]; rfl
    rw [hpop.2.2.2.2.1] at hc
    have hpos : 0 < h ^ 3 * (2 * h ^ 2 + 3) := mul_pos hh3_pos (by linarith)
    linarith

end GammaGammaHookProjection

/-! ## Part II — `qou-agc6`: `(q - 1)³` Triple-Zero Flavour Valuation vs `U_q(sl₂)` Casimir & Pivot Simple-Zero Obstruction -/

section TripleZeroFlavourValuation

/-- **Ring-First `(q - 1)³` Triple-Zero Valuation, Bar-Parity Dichotomy, and `4(q - 1)³` Jet Equivalence (`qou-agc6`, `[CommRing R]`):**
Let `s * si = 1` (`q := s²`, `qi := si²`, `h := q - qi`, `hbar := 1 - qi`, `t := q - 1`). Over *every* `[CommRing R]`:
1. **Exact `(q - 1)³` Valuation of `h² * hbar`:**
   `q³ * (h² * hbar) = (q + 1)² * (q - 1)³ = (4 + 4 t + t²) * t³` (non-zero leading coefficient `4`);
2. **Non-Bar-Oddness of `A(s) := h² * hbar * si`:**
   Under `s ↔ si` (`q ↔ qi`), `A_inv = -q² * A` (`A_inv + A = -(q² - 1) * A`);
3. **Exact Bar-Oddness & Matching `4(q - 1)³` Jet of the Chiral Hook Differentiator `h³ / [2]_q`:**
   - `(qi - q)³ = -(q - qi)³` and `qi + q = q + qi` (exact bar-oddness);
   - `q³ * h³ = (q + 1)³ * (q - 1)³ = (8 + 12 t + 6 t² + t³) * t³`;
   - `q * (q³ * h³) - (q² + 1) * (q³ * (h² * hbar)) = (q + 1)² * (q - 1)⁴`, proving
     `h³ / [2]_q` and `h² * hbar` share the identical `4 (q - 1)³` leading jet and diverge first at `(q - 1)⁴`. -/
theorem triple_zero_valuation_and_bar_parity_commRing {R : Type*} [CommRing R]
    (s si : R) (hs : s * si = 1) :
    let q := s ^ 2
    let qi := si ^ 2
    let h := q - qi
    let hbar := 1 - qi
    let t := q - 1
    let aFwd := h ^ 2 * hbar * si
    let aInv := (qi - q) ^ 2 * (1 - q) * s
    (q ^ 3 * (h ^ 2 * hbar) = (q + 1) ^ 2 * t ^ 3 ∧
     (q + 1) ^ 2 = 4 + 4 * t + t ^ 2) ∧
    (aInv = -(q ^ 2) * aFwd) ∧
    ((qi - q) ^ 3 = -(h ^ 3) ∧
     q ^ 3 * h ^ 3 = (q + 1) ^ 3 * t ^ 3 ∧
     (q + 1) ^ 3 = 8 + 12 * t + 6 * t ^ 2 + t ^ 3 ∧
     q * (q ^ 3 * h ^ 3) - (q ^ 2 + 1) * (q ^ 3 * (h ^ 2 * hbar)) =
       (q + 1) ^ 2 * t ^ 4) := by
  have hq : s ^ 2 * si ^ 2 = 1 := by
    calc s ^ 2 * si ^ 2 = (s * si) ^ 2 := by ring
    _ = 1 := by rw [hs]; ring
  have hqh : s ^ 2 * (s ^ 2 - si ^ 2) = s ^ 4 - 1 := by
    linear_combination -hq
  have hqhbar : s ^ 2 * (1 - si ^ 2) = s ^ 2 - 1 := by
    linear_combination -hq
  have h1 : (s ^ 2) ^ 3 * ((s ^ 2 - si ^ 2) ^ 2 * (1 - si ^ 2)) =
      (s ^ 2 + 1) ^ 2 * (s ^ 2 - 1) ^ 3 := by
    calc
      (s ^ 2) ^ 3 * ((s ^ 2 - si ^ 2) ^ 2 * (1 - si ^ 2))
          = (s ^ 2 * (s ^ 2 - si ^ 2)) ^ 2 * (s ^ 2 * (1 - si ^ 2)) := by ring
      _ = (s ^ 4 - 1) ^ 2 * (s ^ 2 - 1) := by rw [hqh, hqhbar]
      _ = (s ^ 2 + 1) ^ 2 * (s ^ 2 - 1) ^ 3 := by ring
  have h2 : (s ^ 2) ^ 3 * (s ^ 2 - si ^ 2) ^ 3 =
      (s ^ 2 + 1) ^ 3 * (s ^ 2 - 1) ^ 3 := by
    calc
      (s ^ 2) ^ 3 * (s ^ 2 - si ^ 2) ^ 3
          = (s ^ 2 * (s ^ 2 - si ^ 2)) ^ 3 := by ring
      _ = (s ^ 4 - 1) ^ 3 := by rw [hqh]
      _ = (s ^ 2 + 1) ^ 3 * (s ^ 2 - 1) ^ 3 := by ring
  have hBar : (si ^ 2 - s ^ 2) ^ 2 * (1 - s ^ 2) * s =
      -(s ^ 2) ^ 2 * ((s ^ 2 - si ^ 2) ^ 2 * (1 - si ^ 2) * si) := by
    linear_combination
      (-s ^ 7 * si ^ 2 + s ^ 7 - s ^ 6 * si + 2 * s ^ 5 * si ^ 4 - 2 * s ^ 5 * si ^ 2 -
        s ^ 5 + 2 * s ^ 4 * si ^ 3 - s ^ 3 * si ^ 6 + s ^ 3 * si ^ 4 + 2 * s ^ 3 * si ^ 2 -
        s ^ 2 * si ^ 5 - s * si ^ 4) * hs
  dsimp only
  refine ⟨⟨h1, by ring⟩, hBar, ⟨by ring, h2, by ring, ?_⟩⟩
  rw [h1, h2]
  ring

/-- Geometric sum `∑_{j=0}^{m-1} q^j` factoring `q^m - 1 = (q - 1) * geomSum q m`. -/
def geomSum {R : Type*} [CommRing R] (q : R) : ℕ → R
  | 0 => 0
  | m + 1 => geomSum q m + q ^ m

theorem sub_one_mul_geomSum {R : Type*} [CommRing R] (q : R) :
    ∀ m : ℕ, (q - 1) * geomSum q m = q ^ m - 1
  | 0 => by simp [geomSum]
  | m + 1 => by
      simp only [geomSum, mul_add, sub_one_mul_geomSum q m]
      ring

theorem geomSum_at_one {R : Type*} [CommRing R] :
    ∀ m : ℕ, geomSum (1 : R) m = (m : R)
  | 0 => by simp [geomSum]
  | m + 1 => by
      simp [geomSum, geomSum_at_one m]

/-- **`U_q(sl₂)` Casimir Degeneracy & Schur–Weyl Pivot Simple-Zero Obstruction (`qou-agc6`, `[CommRing R]`):**
1. **Casimir `p–n` Degeneracy:** Any `U_q(sl₂)`-invariant operator `C : State → State` commuting
   with the isospin lowering step `F` (`C (F x) = F (C x)`) and acting on `p` by scalar `smul c`
   (`F (smul c x) = smul c (F x)`) acts on `n = F p` with the **identical** scalar `c` (`C n = smul c n`);
2. **Pivot Simple-Zero Obstruction:** For every integer pivot power `k ≥ 1`, the cleared Schur–Weyl
   pivot numerator `6 * (1 - q^(2k))` factors as `(q - 1) * (-6 * geomSum q (2k))`, whose cofactor
   evaluates at `q = 1` to `-12 * (k : R)` (strictly `< 0` in every `[IsStrictOrderedRing R]`, so
   its `(q - 1)`-valuation is `1`, never `3`). -/
theorem uq_casimir_degeneracy_and_pivot_simple_zero_obstruction
    {R State : Type*} [CommRing R]
    (smulS : R → State → State) (casimirC stepF : State → State)
    (hComm : ∀ x, casimirC (stepF x) = stepF (casimirC x))
    (hLin : ∀ c x, stepF (smulS c x) = smulS c (stepF x))
    (cEig : R) (pState : State) (hEigenP : casimirC pState = smulS cEig pState)
    (q : R) (k : ℕ) :
    casimirC (stepF pState) = smulS cEig (stepF pState) ∧
    6 * (1 - q ^ (2 * k)) = (q - 1) * (-6 * geomSum q (2 * k)) ∧
    (-6 * geomSum (1 : R) (2 * k)) = -12 * (k : R) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [hComm, hEigenP, hLin]
  · have hg := sub_one_mul_geomSum q (2 * k)
    linear_combination 6 * hg
  · rw [geomSum_at_one (2 * k)]
    push_cast; ring

end TripleZeroFlavourValuation

/-! ## Part III — `qou-8q7e`: Coleman–Glashow `U`-Spin Identity, 3-Body Borromean Vandermonde, & Zero-Parameter `q`-Chebyshev Second-Order Breaking -/

section ColemanGlashowSecondOrderDiscriminator

/-- Alternating Coleman–Glashow baryon-octet isospin-splitting combination `(Δ_Σ - Δ_N) - Δ_Ξ`
where `Δ_N = M_n - M_p`, `Δ_Σ = M_{Σ⁻} - M_{Σ⁺}`, `Δ_Ξ = M_{Ξ⁻} - M_{Ξ⁰}`. -/
def colemanGlashowOp {R : Type*} [CommRing R] (dN dSig dXi : R) : R :=
  (dSig - dN) - dXi

/-- **First-Order `U`-Spin Cancellation vs Unconstrained `SU(3)_f` `27`-plet Freedom (`qou-8q7e`, `[CommRing R]`):**
1. Under exact strong isospin `(N, S, X)` plus `U`-spin-invariant EM shifts `(a, b, c)` on
   `(p ↔ Σ⁺, n ↔ Ξ⁰, Σ⁻ ↔ Ξ⁻)`, `colemanGlashowOp (b - a) (c - a) (c - b) = 0`;
2. Adding an arbitrary `SU(3)_f` second-order `27`-plet `ΔI = 1` matrix element `c27 : R` shifts
   `colemanGlashowOp` to `c27`, demonstrating that ordinary `SU(3)_f` leaves both sign and
   magnitude completely unconstrained. -/
theorem coleman_glashow_first_order_and_su3_27plet_freedom {R : Type*} [CommRing R]
    (a b c c27 : R) :
    colemanGlashowOp (b - a) (c - a) (c - b) = 0 ∧
    colemanGlashowOp (b - a) (c - a + c27) (c - b) = c27 := by
  unfold colemanGlashowOp
  exact ⟨by ring, by ring⟩

/-- **Morpurgo `1 + 2`-Body Blindness vs `3`-Strand Borromean Vandermonde Sign Theorem (`qou-8q7e`):**
1. For *any* 1-body + symmetric 2-body constituent Hamiltonian
   `M_{1+2}(q₁, q₂, q₃) = m(q₁) + m(q₂) + m(q₃) + V(q₁, q₂) + V(q₁, q₃) + V(q₂, q₃)`
   (even with arbitrary `U`-spin-violating `V_{ds} ≠ V_{us}` and `V_{dd} ≠ V_{uu}`!),
   `colemanGlashowOp Δ_N Δ_Σ Δ_Ξ = 0` identically;
2. Adding a 3-strand multiplicative Borromean trace interaction `κ₃ * w(q₁) * w(q₂) * w(q₃)` gives
   `colemanGlashowOp = -κ₃ * (w_d - w_u) * (w_s - w_u) * (w_s - w_d)`, which is **strictly negative**
   over `[IsStrictOrderedRing R]` whenever `0 < κ₃` and `w_u < w_d ∧ w_d < w_s`. -/
theorem coleman_glashow_two_body_blind_and_borromean_vandermonde
    {R : Type*} [CommRing R]
    (mu md ms vuu vud vus vdd vds vss κ3 wu wd ws : R) :
    let mB (m1 m2 m3 v12 v13 v23 w1 w2 w3 : R) : R :=
      (m1 + m2 + m3) + (v12 + v13 + v23) + κ3 * w1 * w2 * w3
    let m_p := mB mu mu md vuu vud vud wu wu wd
    let m_n := mB mu md md vud vud vdd wu wd wd
    let m_sp := mB mu mu ms vuu vus vus wu wu ws
    let m_sm := mB md md ms vdd vds vds wd wd ws
    let m_x0 := mB mu ms ms vus vus vss wu ws ws
    let m_xm := mB md ms ms vds vds vss wd ws ws
    colemanGlashowOp (m_n - m_p) (m_sm - m_sp) (m_xm - m_x0) =
      -κ3 * (wd - wu) * (ws - wu) * (ws - wd) := by
  dsimp only
  unfold colemanGlashowOp
  ring

theorem borromean_vandermonde_cg_neg_of_ordered
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (κ3 wu wd ws : R) (hκ : 0 < κ3) (hud : wu < wd) (hds : wd < ws) :
    -κ3 * (wd - wu) * (ws - wu) * (ws - wd) < 0 := by
  have h1 : 0 < wd - wu := sub_pos.mpr hud
  have h2 : 0 < ws - wd := sub_pos.mpr hds
  have h3 : 0 < ws - wu := by linarith
  have hpos : 0 < κ3 * (wd - wu) * (ws - wu) * (ws - wd) :=
    mul_pos (mul_pos (mul_pos hκ h1) h3) h2
  linarith

/-- **Zero-Parameter `q`-Chebyshev Strangeness-Curvature Coleman–Glashow Law (`qou-8q7e`):**
For `(-I₃)`-linear isospin breaking modulated across strangeness rungs `s ∈ {0, 1, 2}` by the
balanced `q`-Chebyshev ladder `f(s) = α + κ_I [s + 1]_q` (`[1]_q = 1, [2]_q = d, [3]_q = d² - 1`,
with `Δ_N = f(0)`, `Δ_Σ = 2 f(1)`, `Δ_Ξ = f(2)`):
1. `Δ_Ξ - Δ_N = κ_I * (d² - 2)` and `colemanGlashowOp Δ_N Δ_Σ Δ_Ξ = -κ_I * d * (d - 2)`;
2. Eliminating `(α, κ_I)` yields the **zero-free-parameter universal relation**
   `(d² - 2) * colemanGlashowOp Δ_N Δ_Σ Δ_Ξ = -d * (d - 2) * (Δ_Ξ - Δ_N)`;
3. Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for `1 < q` (`q * qi = 1`, `d = q + qi`)
   and `Δ_N < Δ_Ξ`, `2 < d`, `2 < d² - 2`, and `colemanGlashowOp Δ_N Δ_Σ Δ_Ξ < 0` (matching the
   negative experimental Coleman–Glashow sign with zero fitted parameters). -/
theorem coleman_glashow_qCheb_second_order_zero_parameter_law
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi α κI : R) (hq1 : 1 < q) (hUnit : q * qi = 1) :
    let d := q + qi
    let dN := α + κI * 1
    let dSig := 2 * (α + κI * d)
    let dXi := α + κI * (d ^ 2 - 1)
    let cg := colemanGlashowOp dN dSig dXi
    dXi - dN = κI * (d ^ 2 - 2) ∧
    cg = -κI * d * (d - 2) ∧
    (d ^ 2 - 2) * cg = -d * (d - 2) * (dXi - dN) ∧
    2 < d ∧
    2 < d ^ 2 - 2 ∧
    (dN < dXi → cg < 0) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hqi0 : 0 < qi := by
    rcases le_or_gt qi 0 with hle | hgt
    · exfalso
      have hnp : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hle
      linarith
    · exact hgt
  have hd_sub2 : q + qi - 2 = qi * (q - 1) ^ 2 := by
    linear_combination (2 - q) * hUnit
  have hd_gt2 : 2 < q + qi := by
    have hp : 0 < qi * (q - 1) ^ 2 := mul_pos hqi0 (pow_pos (sub_pos.mpr hq1) 2)
    linarith
  have hd2_gt4 : 4 < (q + qi) ^ 2 := by
    have hp : 0 < (q + qi - 2) * (q + qi + 2) := mul_pos (by linarith) (by linarith)
    nlinarith
  dsimp only
  refine ⟨by ring, ?_, ?_, hd_gt2, by linarith, ?_⟩
  · unfold colemanGlashowOp; ring
  · unfold colemanGlashowOp; ring
  · intro hLt
    have hDiffPos : 0 < κI * ((q + qi) ^ 2 - 2) := by linarith
    have hd2m2_pos : 0 < (q + qi) ^ 2 - 2 := by linarith
    have hκ_pos : 0 < κI := by
      rcases le_or_gt κI 0 with hle | hgt
      · exfalso
        have hnp : κI * ((q + qi) ^ 2 - 2) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle hd2m2_pos.le
        linarith
      · exact hgt
    have hcg_eq : colemanGlashowOp (α + κI * 1) (2 * (α + κI * (q + qi))) (α + κI * ((q + qi) ^ 2 - 1)) =
        -(κI * (q + qi) * (q + qi - 2)) := by
      unfold colemanGlashowOp; ring
    rw [hcg_eq]
    have hprod : 0 < κI * (q + qi) * (q + qi - 2) :=
      mul_pos (mul_pos hκ_pos (by linarith)) (by linarith)
    linarith

/-- **Two-Step `[2s + 2]_q` Companion Coleman–Glashow Second-Order Law (`selected = "none"`):**
For `f₂(s) = α + κ₂ [2s + 2]_q` (`[2]_q = d`, `[4]_q = d (d² - 2)`, `[6]_q = d (d⁴ - 4 d² + 3)`),
eliminating `(α, κ₂)` yields `([6]_q - [2]_q) * CG₂ = -h² * [4]_q * (Δ_Ξ - Δ_N)`. -/
theorem coleman_glashow_twoStep_qCheb_companion_law {R : Type*} [CommRing R]
    (q qi α κ2 : R) (hUnit : q * qi = 1) :
    let d := q + qi
    let h := q - qi
    let q2 := d
    let q4 := d * (d ^ 2 - 2)
    let q6 := d * (d ^ 4 - 4 * d ^ 2 + 3)
    let dN := α + κ2 * q2
    let dSig := 2 * (α + κ2 * q4)
    let dXi := α + κ2 * q6
    (q6 - q2) * colemanGlashowOp dN dSig dXi = -(h ^ 2) * q4 * (dXi - dN) := by
  have hh2 : (q - qi) ^ 2 = (q + qi) ^ 2 - 4 := by
    linear_combination -4 * hUnit
  dsimp only
  unfold colemanGlashowOp
  rw [hh2]
  ring

/-- **Rule-13a Zero-Instance Provenance Split (`EightfoldQuarkAndCgProvenanceSpec`):**
Packages a concrete deformation parameter `h`, `(2, 1)`-hook photon pair `(φ, ψ)`, and
`q`-Chebyshev Coleman–Glashow parameters `(d, α, κI)` over `[CommRing R]` with zero global
instances, separating the proved Stage-`T2` hook/Coleman–Glashow identities from the open
`U_q(sl₂)`-breaking physical origin of the single-quark `(q - 1)³` splitting amplitude (`qou-agc6`). -/
structure EightfoldQuarkAndCgProvenanceSpec (R : Type*) [CommRing R] where
  h : R
  d : R
  φ : PhotonParam R
  ψ : PhotonParam R
  α : R
  κI : R
  h_hook_idem :
    H3NF.mul h (hookIdemp21 h) (hookIdemp21 h) = H3NF.smul (h ^ 2 + 3) (hookIdemp21 h)
  h_cg_zero_param :
    let dN := α + κI * 1
    let dSig := 2 * (α + κI * d)
    let dXi := α + κI * (d ^ 2 - 1)
    (d ^ 2 - 2) * colemanGlashowOp dN dSig dXi = -d * (d - 2) * (dXi - dN)

/-- Constructive `ℤ` witness 1: classical `q = 1` (`h = 0, d = 2`) where `CG = 0` (`first-order exact`). -/
def classicalQOneWitness : EightfoldQuarkAndCgProvenanceSpec ℤ where
  h := 0
  d := 2
  φ := barePhoton
  ψ := barePhoton
  α := 1
  κI := 3
  h_hook_idem := (hookIdemp21_central_idempotent_and_wedderburn_split (1 : ℤ) 1 0).2.1
  h_cg_zero_param := by dsimp only; unfold colemanGlashowOp; ring

/-- Constructive `ℤ` witness 2: deformed `h = 1, d = 3` with active photon pair and `CG = -9 < 0`. -/
def deformedHookAndCgWitness : EightfoldQuarkAndCgProvenanceSpec ℤ where
  h := 1
  d := 3
  φ := ⟨0, 0, 2⟩
  ψ := ⟨0, 0, -1⟩
  α := 1
  κI := 3
  h_hook_idem := (hookIdemp21_central_idempotent_and_wedderburn_split (0 : ℤ) 0 1).2.1
  h_cg_zero_param := by dsimp only; unfold colemanGlashowOp; ring

theorem eightfold_witnesses_separate_classical_from_deformed :
    quarkHookPairState classicalQOneWitness.h classicalQOneWitness.φ classicalQOneWitness.ψ = H3NF.zero ∧
    quarkHookPairState deformedHookAndCgWitness.h deformedHookAndCgWitness.φ deformedHookAndCgWitness.ψ ≠ H3NF.zero ∧
    colemanGlashowOp
      (classicalQOneWitness.α + classicalQOneWitness.κI * 1)
      (2 * (classicalQOneWitness.α + classicalQOneWitness.κI * classicalQOneWitness.d))
      (classicalQOneWitness.α + classicalQOneWitness.κI * (classicalQOneWitness.d ^ 2 - 1)) = 0 ∧
    colemanGlashowOp
      (deformedHookAndCgWitness.α + deformedHookAndCgWitness.κI * 1)
      (2 * (deformedHookAndCgWitness.α + deformedHookAndCgWitness.κI * deformedHookAndCgWitness.d))
      (deformedHookAndCgWitness.α + deformedHookAndCgWitness.κI * (deformedHookAndCgWitness.d ^ 2 - 1)) = -9 := by
  decide

end ColemanGlashowSecondOrderDiscriminator

end QOU.EightfoldWay.GammaGammaQuarkHookAndColemanGlashow
