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

**Base ring.** Every statement is proved over an ordered commutative ring, with `Ring.inverse`
for each division and `IsUnit` for each denominator (the `*_ring` lemmas, and `delta` itself,
which halves with `Ring.inverse 2`). The ordered-field forms, with their original names and
hypotheses, are corollaries in the final `FieldForm` section (over a field `Ring.inverse = (·)⁻¹`,
and every denominator is a unit by positivity).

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

/-- The `p–n` symmetry slope `δ = (L(b_pp) + L(b_nn)) / 2 - L(b_pn)`, the halving written
`Ring.inverse 2` so that any commutative ring `G` serves (over a field it is `/ 2`,
`delta_eq_div`). Positive means mixing binds more (the SEMF sign). -/
noncomputable def delta {K G : Type*} [CommRing G] (L : K → G) (bpp bpn bnn : K) : G :=
  (L bpp + L bnn) * Ring.inverse 2 - L bpn

section CommRingForms

/-! ## Identities over any commutative ring (no order) -/

variable {K : Type*} [CommRing K]

private theorem two_mul_inverse_two' (h2 : IsUnit (2 : K)) : 2 * Ring.inverse (2 : K) = 1 :=
  Ring.mul_inverse_cancel _ h2

/-- **The crossing weight, ring form.** With `b_pp = q²/[2]_q` and `b_nn = q⁻²/[2]_q`,
the convex weight landing on `1/[2]_q` is `w = 1 / (q² + 1)`. -/
theorem crossing_weight_ring {q : K} (hq : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    Ring.inverse (q ^ 2 + 1) * (q ^ 2 * Ring.inverse (q + Ring.inverse q))
      + (1 - Ring.inverse (q ^ 2 + 1))
        * (Ring.inverse (q ^ 2) * Ring.inverse (q + Ring.inverse q))
      = Ring.inverse (q + Ring.inverse q) := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have eD : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h1
  rw [← Ring.inverse_pow]
  generalize Ring.inverse q = r at e ⊢
  generalize Ring.inverse (q + r) = S
  generalize Ring.inverse (q ^ 2 + 1) = D at eD ⊢
  linear_combination (D * S * (q * r + 1)) * e + (-S * (r - 1) * (r + 1)) * eD

/-- **The AM–GM gap equals `h² / (2[2]_q)`, ring form**, with `h = q - q⁻¹`. -/
theorem am_sub_gm_eq_ring (h2 : IsUnit (2 : K)) {q : K} (hq : IsUnit q) :
    (q ^ 2 * Ring.inverse (q + Ring.inverse q)
        + Ring.inverse (q ^ 2) * Ring.inverse (q + Ring.inverse q)) * Ring.inverse 2
      - Ring.inverse (q + Ring.inverse q)
      = (q - Ring.inverse q) ^ 2 * (Ring.inverse 2 * Ring.inverse (q + Ring.inverse q)) := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have e2 := two_mul_inverse_two' h2
  rw [← Ring.inverse_pow]
  generalize Ring.inverse q = r at e ⊢
  generalize Ring.inverse (q + r) = S
  generalize Ring.inverse (2 : K) = t at e2 ⊢
  linear_combination (2 * S * t) * e + S * e2

/-- **The convex weight is forced by the averaging convention, ring form**:
`w = 2⁻¹ + δ · 4⁻¹` whenever `2` is a unit. -/
theorem weight_of_convention_ring (h2 : IsUnit (2 : K)) (z h d : K) :
    z - h * (Ring.inverse 2 - d * Ring.inverse 4)
      = (Ring.inverse 2 + d * Ring.inverse 4) * z
        + (1 - (Ring.inverse 2 + d * Ring.inverse 4)) * (z - h) := by
  have e2 := two_mul_inverse_two' h2
  generalize Ring.inverse (2 : K) = t at e2 ⊢
  linear_combination (-h) * e2

/-- **The miss against the crossing, split, ring form**:
`(2⁻¹ + δ 4⁻¹) - (q² + 1)⁻¹ = (q² - 1) · (2⁻¹ (q² + 1)⁻¹) + δ 4⁻¹`. -/
theorem weight_miss_ring (h2 : IsUnit (2 : K)) {q d : K} (h1 : IsUnit (q ^ 2 + 1)) :
    (Ring.inverse 2 + d * Ring.inverse 4) - Ring.inverse (q ^ 2 + 1)
      = (q ^ 2 - 1) * (Ring.inverse 2 * Ring.inverse (q ^ 2 + 1)) + d * Ring.inverse 4 := by
  have eD : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h1
  have e2 := two_mul_inverse_two' h2
  generalize Ring.inverse (q ^ 2 + 1) = D at eD ⊢
  generalize Ring.inverse (2 : K) = t at e2 ⊢
  linear_combination (-t) * eD + D * e2

/-- `HM · AM = a · b`, ring form. -/
theorem harmonic_mul_arithmetic_ring (h2 : IsUnit (2 : K))
    {a b : K} (hab : IsUnit (a + b)) :
    (2 * a * b * Ring.inverse (a + b)) * ((a + b) * Ring.inverse 2) = a * b := by
  have eT : (a + b) * Ring.inverse (a + b) = 1 := Ring.mul_inverse_cancel _ hab
  have e2 := two_mul_inverse_two' h2
  generalize Ring.inverse (a + b) = T at eT ⊢
  generalize Ring.inverse (2 : K) = t at e2 ⊢
  linear_combination (2 * a * b * t) * eT + a * b * e2

/-- `AM = [2]_{q²} / (2[2]_q)`, ring form (a pure ring identity). -/
theorem arithmetic_pinned_ring (q : K) :
    (q ^ 2 * Ring.inverse (q + Ring.inverse q)
        + Ring.inverse (q ^ 2) * Ring.inverse (q + Ring.inverse q)) * Ring.inverse 2
      = (q ^ 2 + Ring.inverse (q ^ 2))
        * (Ring.inverse 2 * Ring.inverse (q + Ring.inverse q)) := by
  ring

/-- `HM = 2 / ([2]_q · [2]_{q²})`, ring form. -/
theorem harmonic_pinned_ring {q : K} (hq : IsUnit q)
    (h4 : IsUnit (q ^ 2 + Ring.inverse (q ^ 2)))
    (h5 : IsUnit (q ^ 2 * Ring.inverse (q + Ring.inverse q)
      + Ring.inverse (q ^ 2) * Ring.inverse (q + Ring.inverse q))) :
    2 * (q ^ 2 * Ring.inverse (q + Ring.inverse q))
        * (Ring.inverse (q ^ 2) * Ring.inverse (q + Ring.inverse q))
        * Ring.inverse (q ^ 2 * Ring.inverse (q + Ring.inverse q)
          + Ring.inverse (q ^ 2) * Ring.inverse (q + Ring.inverse q))
      = 2 * (Ring.inverse (q + Ring.inverse q)
        * Ring.inverse (q ^ 2 + Ring.inverse (q ^ 2))) := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have eV := Ring.mul_inverse_cancel _ h4
  have eU := Ring.mul_inverse_cancel _ h5
  rw [← Ring.inverse_pow] at eV eU ⊢
  generalize Ring.inverse q = r at e eV eU ⊢
  generalize Ring.inverse (q + r) = S at eU ⊢
  generalize Ring.inverse (q ^ 2 + r ^ 2) = V at eV ⊢
  generalize Ring.inverse (q ^ 2 * S + r ^ 2 * S) = U at eU ⊢
  linear_combination (2 * S ^ 2 * U * V * (q ^ 2 + r ^ 2) * (q * r + 1)) * e
    + (-2 * S ^ 2 * U * q ^ 2 * r ^ 2) * eV + (2 * S * V) * eU

end CommRingForms

section Ring

/-! ## Ring forms over ordered commutative rings -/

variable {K G : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    [CommRing G] [LinearOrder G] [IsStrictOrderedRing G]

/-- In an ordered ring where `2` is a unit, `Ring.inverse 2` is a positive half of `1`. -/
private theorem two_mul_inverse_two {R : Type*} [CommRing R] (h2 : IsUnit (2 : R)) :
    2 * Ring.inverse (2 : R) = 1 :=
  Ring.mul_inverse_cancel _ h2

private theorem inverse_pos_of_mul {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {x : R} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x := by
  have e : x * Ring.inverse x = 1 := Ring.mul_inverse_cancel _ hu
  exact (pos_iff_pos_of_mul_pos (e ▸ one_pos : 0 < x * Ring.inverse x)).mp hx

/-- **Root-free AM–GM sign criterion, ring form**: for any ordered logarithm `L` into an
ordered ring where `2` is a unit, `δ ≤ 0 ↔ b_pp · b_nn ≤ b_pn²`. -/
theorem delta_nonpos_iff_sq_ring (h2 : IsUnit (2 : G))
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
  rw [← hiff, hmul1, hmul2]
  unfold delta
  have e := two_mul_inverse_two h2
  generalize Ring.inverse (2 : G) = t at e ⊢
  generalize L.toFun bpp + L.toFun bnn = X
  have hX : X = 2 * (X * t) := by linear_combination (-X) * e
  constructor <;> intro h <;> linarith

/-- **Root-parameterised AM–GM sign criterion, ring form**: if `g ≥ 0` satisfies
`g² = b_pp · b_nn`, then `δ ≤ 0 ↔ g ≤ b_pn`. -/
theorem delta_nonpos_iff_ring (h2 : IsUnit (2 : G))
    (L : OrderedLogHom K G) {bpp bpn bnn g : K}
    (hpp : 0 < bpp) (hpn : 0 < bpn) (hnn : 0 < bnn)
    (hg0 : 0 ≤ g) (hg : g ^ 2 = bpp * bnn) :
    delta L.toFun bpp bpn bnn ≤ 0 ↔ g ≤ bpn := by
  rw [delta_nonpos_iff_sq_ring h2 L hpp hpn hnn, ← hg]
  exact ⟨fun h => le_of_pow_le_pow_left₀ (by omega) hpn.le h,
    fun h => pow_le_pow_left₀ hg0 h 2⟩

/-- **Algebraic AM–GM, ring form**: for `a, b, g ≥ 0` with `g² = a · b`,
`g ≤ (a + b) · 2⁻¹` whenever `2` is a unit. -/
theorem gm_le_midpoint_ring (h2 : IsUnit (2 : K))
    {a b g : K} (ha : 0 ≤ a) (hb : 0 ≤ b) (_hg0 : 0 ≤ g) (hg : g ^ 2 = a * b) :
    g ≤ (a + b) * Ring.inverse 2 := by
  have ht := inverse_pos_of_mul (two_pos : (0 : K) < 2) h2
  have e := two_mul_inverse_two h2
  generalize Ring.inverse (2 : K) = t at e ht ⊢
  have hsq : g ^ 2 ≤ ((a + b) * t) ^ 2 := by
    have hd : ((a + b) * t) ^ 2 - g ^ 2 = ((a - b) * t) ^ 2 := by
      rw [hg]; linear_combination (a * b * (2 * t + 1)) * e
    nlinarith [sq_nonneg ((a - b) * t)]
  have hmid : 0 ≤ (a + b) * t := mul_nonneg (by linarith) ht.le
  exact le_of_pow_le_pow_left₀ (by omega) hmid hsq

/-- **An equal-weight `p–n` bond is always wrong-signed, ring form.** -/
theorem delta_midpoint_nonpos_ring (h2K : IsUnit (2 : K)) (h2G : IsUnit (2 : G))
    (L : OrderedLogHom K G) {bpp bnn : K}
    (hpp : 0 < bpp) (hnn : 0 < bnn) :
    delta L.toFun bpp ((bpp + bnn) * Ring.inverse 2) bnn ≤ 0 := by
  have ht := inverse_pos_of_mul (two_pos : (0 : K) < 2) h2K
  rw [delta_nonpos_iff_sq_ring h2G L hpp (mul_pos (by linarith) ht) hnn]
  have e := two_mul_inverse_two h2K
  generalize Ring.inverse (2 : K) = t at e ht ⊢
  have hd : ((bpp + bnn) * t) ^ 2 - bpp * bnn = ((bpp - bnn) * t) ^ 2 := by
    linear_combination (bpp * bnn * (2 * t + 1)) * e
  nlinarith [sq_nonneg ((bpp - bnn) * t)]

/-- Strict monotonicity of the convex combination in `w` when `b_nn < b_pp`
(no division: any ordered commutative ring). -/
theorem convex_strictMono
    {bpp bnn w w' : K} (h : bnn < bpp) (hw : w < w') :
    w * bpp + (1 - w) * bnn < w' * bpp + (1 - w') * bnn := by nlinarith

/-- **No `q > 1` rescues an equal-weight construction, ring form**: `(q² + 1)⁻¹ < 2⁻¹`. -/
theorem crossing_lt_half_ring (h2 : IsUnit (2 : K))
    {q : K} (hq : 1 < q) (h1 : IsUnit (q ^ 2 + 1)) :
    Ring.inverse (q ^ 2 + 1) < Ring.inverse 2 := by
  have hq2 : (1 : K) < q ^ 2 := by nlinarith
  have hpos : (0 : K) < q ^ 2 + 1 := by linarith
  have hD := inverse_pos_of_mul hpos h1
  have eD : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h1
  have e := two_mul_inverse_two h2
  generalize Ring.inverse (q ^ 2 + 1) = D at eD hD ⊢
  generalize Ring.inverse (2 : K) = t at e ⊢
  nlinarith [mul_lt_mul_of_pos_right hq2 hD]

/-- **The harmonic mean mirrors the arithmetic mean with opposite `δ`, ring form.** -/
theorem delta_harmonic_eq_neg_delta_arithmetic_ring (h2K : IsUnit (2 : K))
    (h2G : IsUnit (2 : G)) (L : OrderedLogHom K G) {a b : K} (ha : 0 < a) (hb : 0 < b)
    (hab : IsUnit (a + b)) :
    delta L.toFun a (2 * a * b * Ring.inverse (a + b)) b
      = -delta L.toFun a ((a + b) * Ring.inverse 2) b := by
  have hab0 : (0 : K) < a + b := by linarith
  have hT := inverse_pos_of_mul hab0 hab
  have ht := inverse_pos_of_mul (two_pos : (0 : K) < 2) h2K
  have hH : (0 : K) < 2 * a * b * Ring.inverse (a + b) := by
    have : (0 : K) < 2 * a * b := by positivity
    exact mul_pos this hT
  have hA : (0 : K) < (a + b) * Ring.inverse 2 := mul_pos hab0 ht
  have hmul := harmonic_mul_arithmetic_ring h2K hab
  have hsum : L.toFun (2 * a * b * Ring.inverse (a + b)) + L.toFun ((a + b) * Ring.inverse 2)
      = L.toFun a + L.toFun b := by
    rw [← L.map_mul_pos hH hA, hmul, L.map_mul_pos ha hb]
  have e := two_mul_inverse_two h2G
  simp only [delta]
  generalize Ring.inverse (2 : G) = t at e ⊢
  linear_combination (L.toFun a + L.toFun b) * e - hsum

/-- **Consequently the harmonic mean satisfies `0 ≤ δ` for all positive bonds, ring form.** -/
theorem delta_harmonic_nonneg_ring (h2K : IsUnit (2 : K)) (h2G : IsUnit (2 : G))
    (L : OrderedLogHom K G) {a b : K} (ha : 0 < a) (hb : 0 < b) (hab : IsUnit (a + b)) :
    0 ≤ delta L.toFun a (2 * a * b * Ring.inverse (a + b)) b := by
  rw [delta_harmonic_eq_neg_delta_arithmetic_ring h2K h2G L ha hb hab, neg_nonneg]
  exact delta_midpoint_nonpos_ring h2K h2G L ha hb

end Ring

section FieldForm

/-! ## Field forms (corollaries of the ring forms)

Over a field `Ring.inverse = (·)⁻¹`, `2` is a unit in an ordered field, and every denominator
below is a unit by positivity, so the ring forms give back the original statements. -/

variable {K G : Type*} [Field K] [Field G]

/-- Over a field `delta` is the division form `(L b_pp + L b_nn) / 2 - L b_pn`. -/
theorem delta_eq_div (L : K → G) (bpp bpn bnn : K) :
    delta L bpp bpn bnn = (L bpp + L bnn) / 2 - L bpn := by
  rw [delta, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- **Root-free AM–GM sign criterion**: for any ordered logarithm `L`,
`δ ≤ 0 ↔ b_pp · b_nn ≤ b_pn²`. -/
theorem delta_nonpos_iff_sq
    [LinearOrder K] [IsStrictOrderedRing K]
    [LinearOrder G] [IsStrictOrderedRing G]
    (L : OrderedLogHom K G) {bpp bpn bnn : K}
    (hpp : 0 < bpp) (hpn : 0 < bpn) (hnn : 0 < bnn) :
    delta L.toFun bpp bpn bnn ≤ 0 ↔ bpp * bnn ≤ bpn ^ 2 :=
  delta_nonpos_iff_sq_ring (two_ne_zero : (2 : G) ≠ 0).isUnit L hpp hpn hnn

/-- **Root-parameterised AM–GM sign criterion**: if `g ≥ 0` satisfies
`g² = b_pp · b_nn`, then `δ ≤ 0 ↔ g ≤ b_pn`. -/
theorem delta_nonpos_iff
    [LinearOrder K] [IsStrictOrderedRing K]
    [LinearOrder G] [IsStrictOrderedRing G]
    (L : OrderedLogHom K G) {bpp bpn bnn g : K}
    (hpp : 0 < bpp) (hpn : 0 < bpn) (hnn : 0 < bnn)
    (hg0 : 0 ≤ g) (hg : g ^ 2 = bpp * bnn) :
    delta L.toFun bpp bpn bnn ≤ 0 ↔ g ≤ bpn :=
  delta_nonpos_iff_ring (two_ne_zero : (2 : G) ≠ 0).isUnit L hpp hpn hnn hg0 hg

/-- **Algebraic AM–GM in root-parameterised two-variable form**: for `a, b, g ≥ 0`
with `g² = a · b`, `g ≤ (a + b) / 2`. -/
theorem gm_le_midpoint [LinearOrder K] [IsStrictOrderedRing K]
    {a b g : K} (ha : 0 ≤ a) (hb : 0 ≤ b) (hg0 : 0 ≤ g) (hg : g ^ 2 = a * b) :
    g ≤ (a + b) / 2 := by
  have := gm_le_midpoint_ring (two_ne_zero : (2 : K) ≠ 0).isUnit ha hb hg0 hg
  rwa [Ring.inverse_eq_inv', ← div_eq_mul_inv] at this

/-- **An equal-weight `p–n` bond is always wrong-signed**, over every ordered
field without needing square roots. -/
theorem delta_midpoint_nonpos
    [LinearOrder K] [IsStrictOrderedRing K]
    [LinearOrder G] [IsStrictOrderedRing G]
    (L : OrderedLogHom K G) {bpp bnn : K}
    (hpp : 0 < bpp) (hnn : 0 < bnn) :
    delta L.toFun bpp ((bpp + bnn) / 2) bnn ≤ 0 := by
  have := delta_midpoint_nonpos_ring (two_ne_zero : (2 : K) ≠ 0).isUnit
    (two_ne_zero : (2 : G) ≠ 0).isUnit L hpp hnn
  rwa [Ring.inverse_eq_inv' (G₀ := K), ← div_eq_mul_inv] at this

/-- **The crossing weight, in the pinned case.** With `b_pp = q²/[2]_q` and
`b_nn = q⁻²/[2]_q`, the convex weight landing on `1/[2]_q` is `w = 1 / (q² + 1)`. -/
theorem crossing_weight [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 0 < q) :
    (1 / (q ^ 2 + 1)) * (q ^ 2 / (q + 1 / q))
      + (1 - 1 / (q ^ 2 + 1)) * ((q ^ 2)⁻¹ / (q + 1 / q))
      = 1 / (q + 1 / q) := by
  have := crossing_weight_ring (ne_of_gt hq).isUnit (by positivity : (q ^ 2 + 1 : K) ≠ 0).isUnit
  simp only [Ring.inverse_eq_inv'] at this
  simpa only [div_eq_mul_inv, one_mul] using this

/-- **No `q > 1` rescues an equal-weight construction**: `1 / (q² + 1) < 1 / 2`. -/
theorem crossing_lt_half [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 1 < q) : 1 / (q ^ 2 + 1) < 1 / 2 := by
  have hpos : (0 : K) < q ^ 2 + 1 := by positivity
  have := crossing_lt_half_ring (two_ne_zero : (2 : K) ≠ 0).isUnit hq hpos.ne'.isUnit
  simp only [Ring.inverse_eq_inv'] at this
  simpa only [one_div] using this

/-- **The AM–GM gap equals `h² / (2[2]_q)`** with `h = q - 1 / q`. -/
theorem am_sub_gm_eq [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 0 < q) :
    (q ^ 2 / (q + 1 / q) + (q ^ 2)⁻¹ / (q + 1 / q)) / 2 - 1 / (q + 1 / q)
      = (q - 1 / q) ^ 2 / (2 * (q + 1 / q)) := by
  have := am_sub_gm_eq_ring (two_ne_zero : (2 : K) ≠ 0).isUnit (ne_of_gt hq).isUnit
  simp only [Ring.inverse_eq_inv'] at this
  simpa only [div_eq_mul_inv, one_mul, mul_inv] using this

/-! ## Deriving the convex weight `w` -/

/-- **The convex weight is forced by the averaging convention**:
`w = 1 / 2 + δ / 4` identically over any field `K` (`char ≠ 2`). -/
theorem weight_of_convention [CharZero K] (z h d : K) :
    z - h * (1 / 2 - d / 4)
      = (1 / 2 + d / 4) * z + (1 - (1 / 2 + d / 4)) * (z - h) := by
  have := weight_of_convention_ring (two_ne_zero : (2 : K) ≠ 0).isUnit z h d
  simp only [Ring.inverse_eq_inv'] at this
  simpa only [div_eq_mul_inv, one_mul] using this

/-- **The miss against the crossing, split** into `(q² - 1) / (2(q² + 1)) + d / 4`. -/
theorem weight_miss [LinearOrder K] [IsStrictOrderedRing K]
    {q d : K} (hq : 0 < q) :
    (1 / 2 + d / 4) - 1 / (q ^ 2 + 1)
      = (q ^ 2 - 1) / (2 * (q ^ 2 + 1)) + d / 4 := by
  have := weight_miss_ring (two_ne_zero : (2 : K) ≠ 0).isUnit (d := d)
    (by positivity : (q ^ 2 + 1 : K) ≠ 0).isUnit
  simp only [Ring.inverse_eq_inv'] at this
  simpa only [div_eq_mul_inv, one_mul, mul_inv] using this

/-! ## Harmonic vs arithmetic mean mirror symmetry -/

/-- `HM · AM = a · b`, the `p = ±1` duality of power means. -/
theorem harmonic_mul_arithmetic [CharZero K]
    {a b : K} (hab : a + b ≠ 0) :
    (2 * a * b / (a + b)) * ((a + b) / 2) = a * b := by
  have := harmonic_mul_arithmetic_ring (two_ne_zero : (2 : K) ≠ 0).isUnit hab.isUnit
  simp only [Ring.inverse_eq_inv'] at this
  simpa only [div_eq_mul_inv] using this

/-- **The harmonic mean mirrors the arithmetic mean with opposite `δ`.** -/
theorem delta_harmonic_eq_neg_delta_arithmetic
    [LinearOrder K] [IsStrictOrderedRing K]
    [LinearOrder G] [IsStrictOrderedRing G]
    (L : OrderedLogHom K G) {a b : K} (ha : 0 < a) (hb : 0 < b) :
    delta L.toFun a (2 * a * b / (a + b)) b = -delta L.toFun a ((a + b) / 2) b := by
  have := delta_harmonic_eq_neg_delta_arithmetic_ring (two_ne_zero : (2 : K) ≠ 0).isUnit
    (two_ne_zero : (2 : G) ≠ 0).isUnit L ha hb (by positivity : (a + b : K) ≠ 0).isUnit
  rwa [Ring.inverse_eq_inv' (G₀ := K), ← div_eq_mul_inv, ← div_eq_mul_inv] at this

/-- **Consequently the harmonic mean satisfies `0 ≤ δ` for all positive bonds.** -/
theorem delta_harmonic_nonneg
    [LinearOrder K] [IsStrictOrderedRing K]
    [LinearOrder G] [IsStrictOrderedRing G]
    (L : OrderedLogHom K G) {a b : K} (ha : 0 < a) (hb : 0 < b) :
    0 ≤ delta L.toFun a (2 * a * b / (a + b)) b := by
  have := delta_harmonic_nonneg_ring (two_ne_zero : (2 : K) ≠ 0).isUnit
    (two_ne_zero : (2 : G) ≠ 0).isUnit L ha hb (by positivity : (a + b : K) ≠ 0).isUnit
  rwa [Ring.inverse_eq_inv' (G₀ := K), ← div_eq_mul_inv] at this

/-! ## The three means in `[2]_q` form -/

/-- `AM = [2]_{q²} / (2[2]_q)`. -/
theorem arithmetic_pinned [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (_hq : 0 < q) :
    (q ^ 2 / (q + 1 / q) + (q ^ 2)⁻¹ / (q + 1 / q)) / 2
      = (q ^ 2 + 1 / q ^ 2) / (2 * (q + 1 / q)) := by
  have := arithmetic_pinned_ring q
  simp only [Ring.inverse_eq_inv'] at this
  simpa only [div_eq_mul_inv, one_mul, mul_inv] using this

/-- `HM = 2 / ([2]_q · [2]_{q²})`. -/
theorem harmonic_pinned [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 0 < q) :
    2 * (q ^ 2 / (q + 1 / q)) * ((q ^ 2)⁻¹ / (q + 1 / q))
        / (q ^ 2 / (q + 1 / q) + (q ^ 2)⁻¹ / (q + 1 / q))
      = 2 / ((q + 1 / q) * (q ^ 2 + 1 / q ^ 2)) := by
  have h4 : q ^ 2 + (q ^ 2)⁻¹ ≠ 0 := by positivity
  have h5 : q ^ 2 * (q + q⁻¹)⁻¹ + (q ^ 2)⁻¹ * (q + q⁻¹)⁻¹ ≠ 0 := by positivity
  have := harmonic_pinned_ring (ne_of_gt hq).isUnit
    (by rw [Ring.inverse_eq_inv']; exact h4.isUnit)
    (by simp only [Ring.inverse_eq_inv']; exact h5.isUnit)
  simp only [Ring.inverse_eq_inv'] at this
  simpa only [div_eq_mul_inv, one_mul, mul_inv] using this

end FieldForm

end QOU.Hecke.SymmetrySignAmGm
