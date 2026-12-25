/-
# The symmetry energy's sign is locked by AM–GM

For any bond graph and any proton/neutron assignment with total edge count
`E = E_pp + E_pn + E_nn` and additive bond energy `L = -log b`,

```
Σ = (L_pp + L_nn)/2 · E  +  (L_pp - L_nn)/2 · (E_pp - E_nn)  +  δ · E_pn
δ = (L_bpp + L_bnn)/2 - L_bpn   (where L_x = +log x).
```

Holding `E` and `E_pp - E_nn` fixed, `Σ` is affine in `E_pn` with slope `δ`.
Symmetric nuclei maximise `E_pn`, so the law binds symmetric nuclei more (the
SEMF sign) iff `δ > 0`, i.e. `b_pn² < b_pp · b_nn`.

This module formalises the entire sign structure purely algebraically over any
ordered field `K` (and any order-preserving logarithm homomorphism `OrderedLogHom K G`):

* `delta_nonpos_iff_sq` / `delta_nonpos_iff` — `δ ≤ 0` iff `b_pp · b_nn ≤ b_pn²`
  (equivalently `g ≤ b_pn` for any root `g ≥ 0` of `g² = b_pp · b_nn`).
* `gm_le_midpoint` and `delta_midpoint_nonpos` — an equal-weight `p–n` bond
  satisfies `δ ≤ 0` over every ordered field without needing square roots.
* `crossing_weight`, `convex_strictMono`, `crossing_lt_half` — with
  `b_pp = q²/[2]_q` and `b_nn = q⁻²/[2]_q`, the geometric-mean crossing weight
  is `w = 1 / (q² + 1) < 1 / 2` for every `q > 1`.
* `am_sub_gm_eq` — `(b_pp + b_nn)/2 - 1/[2]_q = h² / (2[2]_q)` with `h = q - 1/q`.
* `weight_of_convention` / `weight_miss` — `w = 1/2 + δ/4` misses the crossing
  by `(q² - 1)/(2(q² + 1)) + δ/4`.
* `harmonic_mul_arithmetic` / `delta_harmonic_eq_neg_delta_arithmetic` /
  `delta_harmonic_nonneg` — the harmonic mean mirrors the arithmetic mean with
  opposite `δ`.

The archimedean `Real.log` / `Real.sqrt` instantiation lives in
`QOU.Transcendental.HeckeTemperleyLieb.SymmetrySignAmGmReal`.
-/

import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic

namespace QOU.Hecke.SymmetrySignAmGm

/-- Order-preserving homomorphism from positive elements of an ordered field `K`
to an ordered additive target field `G`, abstracting `log : K_{>0} → G`.  The
structure itself only uses `*`, `0`, `+` and the order, so it asks for no more. -/
structure OrderedLogHom (K G : Type*) [Mul K] [Zero K] [LinearOrder K]
    [Add G] [LinearOrder G] where
  /-- Underlying additive valuation on bond weights. -/
  toFun : K → G
  /-- Multiplicativity `L(x · y) = L(x) + L(y)` on positive weights. -/
  map_mul_pos : ∀ {x y : K}, 0 < x → 0 < y → toFun (x * y) = toFun x + toFun y
  /-- Order-isomorphism property `L(x) ≤ L(y) ↔ x ≤ y` on positive weights. -/
  le_iff_le : ∀ {x y : K}, 0 < x → 0 < y → (toFun x ≤ toFun y ↔ x ≤ y)

variable {K G : Type*} [Field K] [Field G]

omit [Field K] in
/-- The `p–n` symmetry slope `δ = (L(b_pp) + L(b_nn)) / 2 - L(b_pn)`. Positive
means mixing binds more (the SEMF sign). -/
def delta (L : K → G) (bpp bpn bnn : K) : G :=
  (L bpp + L bnn) / 2 - L bpn

/-- **Root-free AM–GM sign criterion**: for any ordered logarithm `L`,
`δ ≤ 0 ↔ b_pp · b_nn ≤ b_pn²`. -/
theorem delta_nonpos_iff_sq
    [LinearOrder K] [IsStrictOrderedRing K]
    [LinearOrder G] [IsStrictOrderedRing G]
    (L : OrderedLogHom K G) {bpp bpn bnn : K}
    (hpp : 0 < bpp) (hpn : 0 < bpn) (hnn : 0 < bnn) :
    delta L.toFun bpp bpn bnn ≤ 0 ↔ bpp * bnn ≤ bpn ^ 2 := by
  have hprod : 0 < bpp * bnn := mul_pos hpp hnn
  have hpn2 : 0 < bpn * bpn := mul_pos hpn hpn
  have hmul1 : L.toFun (bpp * bnn) = L.toFun bpp + L.toFun bnn :=
    L.map_mul_pos hpp hnn
  have hmul2 : L.toFun (bpn * bpn) = L.toFun bpn + L.toFun bpn :=
    L.map_mul_pos hpn hpn
  have hiff : L.toFun (bpp * bnn) ≤ L.toFun (bpn * bpn) ↔ bpp * bnn ≤ bpn ^ 2 := by
    rw [sq]
    exact L.le_iff_le hprod hpn2
  rw [ ← hiff, hmul1, hmul2]
  unfold delta
  constructor <;> intro h <;> linarith

/-- **Root-parameterised AM–GM sign criterion**: if `g ≥ 0` satisfies
`g² = b_pp · b_nn`, then `δ ≤ 0 ↔ g ≤ b_pn`. -/
theorem delta_nonpos_iff
    [LinearOrder K] [IsStrictOrderedRing K]
    [LinearOrder G] [IsStrictOrderedRing G]
    (L : OrderedLogHom K G) {bpp bpn bnn g : K}
    (hpp : 0 < bpp) (hpn : 0 < bpn) (hnn : 0 < bnn)
    (hg0 : 0 ≤ g) (hg : g ^ 2 = bpp * bnn) :
    delta L.toFun bpp bpn bnn ≤ 0 ↔ g ≤ bpn := by
  rw [delta_nonpos_iff_sq L hpp hpn hnn, ← hg]
  exact ⟨fun h => le_of_pow_le_pow_left₀ (by omega) hpn.le h,
    fun h => pow_le_pow_left₀ hg0 h 2⟩

/-- **Algebraic AM–GM in root-parameterised two-variable form**: for `a, b, g ≥ 0`
with `g² = a · b`, `g ≤ (a + b) / 2`. -/
theorem gm_le_midpoint [LinearOrder K] [IsStrictOrderedRing K]
    {a b g : K} (ha : 0 ≤ a) (hb : 0 ≤ b) (_hg0 : 0 ≤ g) (hg : g ^ 2 = a * b) :
    g ≤ (a + b) / 2 := by
  have hsq : g ^ 2 ≤ ((a + b) / 2) ^ 2 := by
    rw [hg]
    nlinarith [sq_nonneg (a - b)]
  have hmid : 0 ≤ (a + b) / 2 := by linarith
  exact le_of_pow_le_pow_left₀ (by omega) hmid hsq

/-- **An equal-weight `p–n` bond is always wrong-signed**, over every ordered
field without needing square roots. -/
theorem delta_midpoint_nonpos
    [LinearOrder K] [IsStrictOrderedRing K]
    [LinearOrder G] [IsStrictOrderedRing G]
    (L : OrderedLogHom K G) {bpp bnn : K}
    (hpp : 0 < bpp) (hnn : 0 < bnn) :
    delta L.toFun bpp ((bpp + bnn) / 2) bnn ≤ 0 := by
  rw [delta_nonpos_iff_sq L hpp (by linarith) hnn]
  nlinarith [sq_nonneg (bpp - bnn)]

/-- **The crossing weight, in the pinned case.** With `b_pp = q²/[2]_q` and
`b_nn = q⁻²/[2]_q`, the convex weight landing on `1/[2]_q` is `w = 1 / (q² + 1)`. -/
theorem crossing_weight [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 0 < q) :
    (1 / (q ^ 2 + 1)) * (q ^ 2 / (q + 1 / q))
      + (1 - 1 / (q ^ 2 + 1)) * ((q ^ 2)⁻¹ / (q + 1 / q))
      = 1 / (q + 1 / q) := by
  have hq0 : q ≠ 0 := ne_of_gt hq
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have h2 : q + 1 / q ≠ 0 := by positivity
  have e := mul_inv_cancel₀ hq0
  have eD := mul_inv_cancel₀ h1
  simp only [div_eq_mul_inv, one_mul, mul_inv, ← inv_pow]
  generalize q⁻¹ = r at e ⊢
  generalize (q + r)⁻¹ = S
  generalize (q ^ 2 + 1)⁻¹ = D at eD ⊢
  linear_combination (D * S * (q * r + 1)) * e + (-S * (r - 1) * (r + 1)) * eD

/-- Strict monotonicity of the convex combination in `w` when `b_nn < b_pp`. -/
theorem convex_strictMono [LinearOrder K] [IsStrictOrderedRing K]
    {bpp bnn w w' : K} (h : bnn < bpp) (hw : w < w') :
    w * bpp + (1 - w) * bnn < w' * bpp + (1 - w') * bnn := by nlinarith

/-- **No `q > 1` rescues an equal-weight construction**: `1 / (q² + 1) < 1 / 2`. -/
theorem crossing_lt_half [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 1 < q) : 1 / (q ^ 2 + 1) < 1 / 2 := by
  have hq2 : (1 : K) < q ^ 2 := by nlinarith
  have hpos : (0 : K) < q ^ 2 + 1 := by linarith
  rw [div_lt_div_iff₀ hpos (by norm_num : (0 : K) < 2)]
  linarith

/-- **The AM–GM gap equals `h² / (2[2]_q)`** with `h = q - 1 / q`. -/
theorem am_sub_gm_eq [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 0 < q) :
    (q ^ 2 / (q + 1 / q) + (q ^ 2)⁻¹ / (q + 1 / q)) / 2 - 1 / (q + 1 / q)
      = (q - 1 / q) ^ 2 / (2 * (q + 1 / q)) := by
  have hq0 : q ≠ 0 := ne_of_gt hq
  have hsum : q + 1 / q ≠ 0 := by positivity
  have e := mul_inv_cancel₀ hq0
  simp only [div_eq_mul_inv, one_mul, mul_inv, ← inv_pow]
  generalize q⁻¹ = r at e ⊢
  generalize (q + r)⁻¹ = S
  linear_combination S * e

/-! ## Deriving the convex weight `w` -/

/-- **The convex weight is forced by the averaging convention**:
`w = 1 / 2 + δ / 4` identically over any field `K` (`char ≠ 2`). -/
theorem weight_of_convention [CharZero K] (z h d : K) :
    z - h * (1 / 2 - d / 4)
      = (1 / 2 + d / 4) * z + (1 - (1 / 2 + d / 4)) * (z - h) := by ring

/-- **The miss against the crossing, split** into `(q² - 1) / (2(q² + 1)) + d / 4`. -/
theorem weight_miss [LinearOrder K] [IsStrictOrderedRing K]
    {q d : K} (hq : 0 < q) :
    (1 / 2 + d / 4) - 1 / (q ^ 2 + 1)
      = (q ^ 2 - 1) / (2 * (q ^ 2 + 1)) + d / 4 := by
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have eD := mul_inv_cancel₀ h1
  simp only [div_eq_mul_inv, one_mul, mul_inv, ← inv_pow]
  generalize (q ^ 2 + 1)⁻¹ = D at eD ⊢
  linear_combination (-1 / 2 : K) * eD

/-! ## Harmonic vs arithmetic mean mirror symmetry -/

/-- `HM · AM = a · b`, the `p = ±1` duality of power means. -/
theorem harmonic_mul_arithmetic [CharZero K]
    {a b : K} (hab : a + b ≠ 0) :
    (2 * a * b / (a + b)) * ((a + b) / 2) = a * b := by
  have eT := mul_inv_cancel₀ hab
  simp only [div_eq_mul_inv]
  generalize (a + b)⁻¹ = T at eT ⊢
  linear_combination (a * b) * eT

/-- **The harmonic mean mirrors the arithmetic mean with opposite `δ`.** -/
theorem delta_harmonic_eq_neg_delta_arithmetic
    [LinearOrder K] [IsStrictOrderedRing K]
    [LinearOrder G] [IsStrictOrderedRing G]
    (L : OrderedLogHom K G) {a b : K} (ha : 0 < a) (hb : 0 < b) :
    delta L.toFun a (2 * a * b / (a + b)) b = -delta L.toFun a ((a + b) / 2) b := by
  have hab : (0 : K) < a + b := by linarith
  have hH : (0 : K) < 2 * a * b / (a + b) := by positivity
  have hA : (0 : K) < (a + b) / 2 := by linarith
  have hmul := harmonic_mul_arithmetic (ne_of_gt hab)
  have hsum : L.toFun (2 * a * b / (a + b)) + L.toFun ((a + b) / 2)
      = L.toFun a + L.toFun b := by
    rw [← L.map_mul_pos hH hA, hmul, L.map_mul_pos ha hb]
  simp only [delta]
  linarith

/-- **Consequently the harmonic mean satisfies `0 ≤ δ` for all positive bonds.** -/
theorem delta_harmonic_nonneg
    [LinearOrder K] [IsStrictOrderedRing K]
    [LinearOrder G] [IsStrictOrderedRing G]
    (L : OrderedLogHom K G) {a b : K} (ha : 0 < a) (hb : 0 < b) :
    0 ≤ delta L.toFun a (2 * a * b / (a + b)) b := by
  rw [delta_harmonic_eq_neg_delta_arithmetic L ha hb, neg_nonneg]
  exact delta_midpoint_nonpos L ha hb

/-! ## The three means in `[2]_q` form -/

/-- `AM = [2]_{q²} / (2[2]_q)`. -/
theorem arithmetic_pinned [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 0 < q) :
    (q ^ 2 / (q + 1 / q) + (q ^ 2)⁻¹ / (q + 1 / q)) / 2
      = (q ^ 2 + 1 / q ^ 2) / (2 * (q + 1 / q)) := by
  have hq0 : q ≠ 0 := ne_of_gt hq
  simp only [div_eq_mul_inv, one_mul, mul_inv, ← inv_pow]
  ring

/-- `HM = 2 / ([2]_q · [2]_{q²})`. -/
theorem harmonic_pinned [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 0 < q) :
    2 * (q ^ 2 / (q + 1 / q)) * ((q ^ 2)⁻¹ / (q + 1 / q))
        / (q ^ 2 / (q + 1 / q) + (q ^ 2)⁻¹ / (q + 1 / q))
      = 2 / ((q + 1 / q) * (q ^ 2 + 1 / q ^ 2)) := by
  have hq0 : q ≠ 0 := ne_of_gt hq
  have h2 : q + 1 / q ≠ 0 := by positivity
  have h4 : q ^ 2 + 1 / q ^ 2 ≠ 0 := by positivity
  have h5 : q ^ 2 / (q + 1 / q) + (q ^ 2)⁻¹ / (q + 1 / q) ≠ 0 := by positivity
  have e := mul_inv_cancel₀ hq0
  have eV := mul_inv_cancel₀ h4
  have eU := mul_inv_cancel₀ h5
  simp only [div_eq_mul_inv, one_mul, mul_inv, ← inv_pow] at eV eU ⊢
  generalize q⁻¹ = r at e eV eU ⊢
  generalize (q + r)⁻¹ = S at eU ⊢
  generalize (q ^ 2 + r ^ 2)⁻¹ = V at eV ⊢
  generalize (q ^ 2 * S + r ^ 2 * S)⁻¹ = U at eU ⊢
  linear_combination (2 * S ^ 2 * U * V * (q ^ 2 + r ^ 2) * (q * r + 1)) * e
    + (-2 * S ^ 2 * U * q ^ 2 * r ^ 2) * eV + (2 * S * V) * eU

end QOU.Hecke.SymmetrySignAmGm
