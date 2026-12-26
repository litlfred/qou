/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Option 4 Chiral Weak Vertex `L_+ · T_{3,5}` and Linking-3 `r_loop` (`[CommRing R]`)

Pure ring-first (`{R : Type*} [CommRing R]`, zero `ℝ`/`ℂ`, zero `[Field]`, zero `Matrix`,
zero `sorry`, zero empirical literals) formalisation of the Option 4 weak-decay vertex on the
6-dimensional weight-0 sector of `V^{⊗ 4}` (combining the 4-strand chiral passage
`L_+ = σ₁ σ₂ σ₃` with the 3-strand nucleon weak vertex `T_{3,5} = (σ₁ σ₂)⁵`) together with
the linking-3 Borromean ratio `r_loop`:

1. **Exact Chirality (`option4_Lp_T35_chiral_zero`):**
   On the reverse `p e⁻ → ν n` input subspace (`v₂ = v₄ = v₅ = 0`), `L_+ · T_{3,5}` has
   identically zero projection onto the `ν n` output coordinates `(v₀, v₁, v₂)`.
2. **Zero `I = 1/2 → I = 3/2` Leakage (`option4_Lp_T35_no_isospin_leakage`):**
   On the two orthogonal `I = 1/2` nucleon basis vectors `e₁ = (-q, 1, 0)` and
   `e₂ = (-q², -q³, q² + 1)` in `W₋`, the `e⁻ p` output image `M(L_+ · T_{3,5}) eₖ` is
   strictly orthogonal to the `I = 3/2` vector `v₃₂⁺ = (q², q, 1)` in `W₊`.
3. **Exact `I = 1/2` Gram Spectrum (`option4_Lp_T35_Ihalf_trace_det_charpoly`):**
   With denominator-cleared Gram trace `T_cl := ‖e₂‖² g₁₁ + ‖e₁‖² g₂₂` and determinant
   `D_cl := g₁₁ g₂₂ - g₁₂²` (normalised by `N := ‖e₁‖² ‖e₂‖²`), over any `[CommRing R]`
   with `q · qi = 1`:
   - `T_cl = N · (q² - 1)² · (q² + qi²)`,
   - `D_cl = N · (q² - 1)⁴`,
   - `N · λ² - T_cl · λ + D_cl = N · (λ - q² (q² - 1)²) · (λ - qi² (q² - 1)²)`.
4. **Exact `I = 3/2` Norm (`option4_Lp_T35_Ithreehalf_norm`):**
   On `v₃₂⁻ = (qi², qi, 1)`, `‖M(L_+ · T_{3,5}) v₃₂⁻‖² = q²⁰ (q² - 1)² (q + qi)² ‖v₃₂⁻‖²`.
5. **Linking-3 `r_loop` Classical Limit & Slope (`rLoop_classical_val_and_deriv`):**
   Writing `r_loop = rLoopNum / rLoopDen` in `δ = q + qi`, at `q = 1` (`δ = 2`) the cleared
   numerator and denominator satisfy `rLoopNum 1 = rLoopDen 1` (`r_loop(1) = 1`) and
   `rLoopNum' 1 - rLoopDen' 1 = 3 * rLoopDen 1` (`r_loop'(1) = 3`).

-- Ref: [jones1987] V. F. R. Jones, Hecke algebra representations of braid groups and link polynomials, Ann. of Math. 126 (1987) 335–388.
-- Ref: [jimbo1986] M. Jimbo, A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang–Baxter equation, Lett. Math. Phys. 11 (1986) 247–252.
-/

set_option autoImplicit false

namespace QOU.StandardModel.Option4WeakVertex

variable {R : Type*} [CommRing R]

/-! ## Section 1 — Six-Dimensional Weight-0 Carrier `V^{⊗ 4}` (Zero `Matrix`) -/

/-- Weight-0 basis carrier on `V^{⊗ 4}` (6 coordinates, division-free, zero `Matrix`).
Indices correspond to `(uud.d, udu.d, udd.u, duu.d, dud.u, ddu.u)` with:
- `inNnu = (v2, v4, v5)` (`udd.u, dud.u, ddu.u`),
- `outEp = (v5, v4, v3)` (`d.duu, d.udu, d.uud`),
- `outNuN = (v0, v1, v2)` (`u.udd, u.dud, u.ddu`),
- `inPe = (v3, v1, v0)` (`duu.d, udu.d, uud.d`). -/
@[ext]
structure Vec6 (R : Type*) where
  v0 : R
  v1 : R
  v2 : R
  v3 : R
  v4 : R
  v5 : R

/-- Three-component nucleon-isospin vector carrier (zero `Matrix`). -/
@[ext]
structure Vec3 (R : Type*) where
  x0 : R
  x1 : R
  x2 : R

/-- Dot product on `Vec3 R`. -/
def dot3 (u v : Vec3 R) : R :=
  u.x0 * v.x0 + u.x1 * v.x1 + u.x2 * v.x2

/-- Jimbo Hecke generator `σ₁` acting on the weight-0 sector `Vec6 R`. -/
def s1 (q qi : R) (v : Vec6 R) : Vec6 R :=
  let h := q - qi
  ⟨q * v.v0, v.v3, v.v4, v.v1 + h * v.v3, v.v2 + h * v.v4, q * v.v5⟩

/-- Jimbo Hecke generator `σ₂` acting on the weight-0 sector `Vec6 R`. -/
def s2 (q qi : R) (v : Vec6 R) : Vec6 R :=
  let h := q - qi
  ⟨v.v1, v.v0 + h * v.v1, q * v.v2, q * v.v3, v.v5, v.v4 + h * v.v5⟩

/-- Jimbo Hecke generator `σ₃` acting on the weight-0 sector `Vec6 R`. -/
def s3 (q qi : R) (v : Vec6 R) : Vec6 R :=
  let h := q - qi
  ⟨q * v.v0, v.v2, v.v1 + h * v.v2, v.v4, v.v3 + h * v.v4, q * v.v5⟩

/-- Composition `σ₁ σ₂` on `Vec6 R`. -/
def s12 (q qi : R) (v : Vec6 R) : Vec6 R :=
  s1 q qi (s2 q qi v)

/-- Four-strand chiral passage `L_+ = σ₁ σ₂ σ₃` on `Vec6 R`. -/
def lPlus (q qi : R) (v : Vec6 R) : Vec6 R :=
  s1 q qi (s2 q qi (s3 q qi v))

/-- Three-strand nucleon weak vertex `T_{3,5} = (σ₁ σ₂)⁵` on `Vec6 R`. -/
def t35 (q qi : R) (v : Vec6 R) : Vec6 R :=
  s12 q qi (s12 q qi (s12 q qi (s12 q qi (s12 q qi v))))

/-- Combined Option 4 operator `L_+ · T_{3,5}` on `Vec6 R`. -/
def option4Op (q qi : R) (v : Vec6 R) : Vec6 R :=
  lPlus q qi (t35 q qi v)

/-- Extract the `e⁻ p` output triple `(v5, v4, v3)` from `Vec6 R`. -/
def outEp (v : Vec6 R) : Vec3 R :=
  ⟨v.v5, v.v4, v.v3⟩

/-- Embed a `W₋` nucleon state `(x0, x1, x2)` into `inNnu` coordinates `(v2, v4, v5)` of `Vec6 R`. -/
def inNnu (x : Vec3 R) : Vec6 R :=
  ⟨0, 0, x.x0, 0, x.x1, x.x2⟩

/-- First orthogonal `I = 1/2` nucleon basis vector `e₁ = (-q, 1, 0)` in `W₋`. -/
def e1Vec (q : R) : Vec3 R :=
  ⟨-q, 1, 0⟩

/-- Second orthogonal `I = 1/2` nucleon basis vector `e₂ = (-q², -q³, q² + 1)` in `W₋`. -/
def e2Vec (q : R) : Vec3 R :=
  ⟨-(q ^ 2), -(q ^ 3), q ^ 2 + 1⟩

/-- `I = 3/2` nucleon basis vector `v₃₂⁻ = (q⁻², q⁻¹, 1)` in `W₋`. -/
def v32Minus (qi : R) : Vec3 R :=
  ⟨qi ^ 2, qi, 1⟩

/-- `I = 3/2` proton basis vector `v₃₂⁺ = (q², q, 1)` in `W₊`. -/
def v32Plus (q : R) : Vec3 R :=
  ⟨q ^ 2, q, 1⟩

/-! ## Section 2 — Exact Chirality of `L_+ · T_{3,5}` -/

lemma s12_preserves_inPe (q qi : R) (v : Vec6 R)
    (h2 : v.v2 = 0) (h4 : v.v4 = 0) (h5 : v.v5 = 0) :
    (s12 q qi v).v2 = 0 ∧ (s12 q qi v).v4 = 0 ∧ (s12 q qi v).v5 = 0 := by
  simp [s12, s1, s2, h2, h4, h5]

lemma t35_preserves_inPe (q qi : R) (v : Vec6 R)
    (h2 : v.v2 = 0) (h4 : v.v4 = 0) (h5 : v.v5 = 0) :
    (t35 q qi v).v2 = 0 ∧ (t35 q qi v).v4 = 0 ∧ (t35 q qi v).v5 = 0 := by
  unfold t35
  obtain ⟨a2, a4, a5⟩ := s12_preserves_inPe q qi v h2 h4 h5
  obtain ⟨b2, b4, b5⟩ := s12_preserves_inPe q qi _ a2 a4 a5
  obtain ⟨c2, c4, c5⟩ := s12_preserves_inPe q qi _ b2 b4 b5
  obtain ⟨d2, d4, d5⟩ := s12_preserves_inPe q qi _ c2 c4 c5
  exact s12_preserves_inPe q qi _ d2 d4 d5

/-- **Exact Chirality (`option4_Lp_T35_chiral_zero`):**
For every `p e⁻` input state (`v₂ = v₄ = v₅ = 0`), the reverse-channel `ν n` output
coordinates `(v₀, v₁, v₂)` of `L_+ · T_{3,5}` vanish identically over any `[CommRing R]`. -/
theorem option4_Lp_T35_chiral_zero (q qi : R) (v : Vec6 R)
    (h2 : v.v2 = 0) (h4 : v.v4 = 0) (h5 : v.v5 = 0) :
    (option4Op q qi v).v0 = 0 ∧ (option4Op q qi v).v1 = 0 ∧ (option4Op q qi v).v2 = 0 := by
  unfold option4Op lPlus
  obtain ⟨t2, t4, t5⟩ := t35_preserves_inPe q qi v h2 h4 h5
  simp [s1, s2, s3, t2, t4, t5]

/-! ## Section 3 — Exact `T_{3,5}` and `L_+ · T_{3,5}` Action on `I = 1/2` and `I = 3/2` -/

lemma s12_e1 (q qi : R) :
    s12 q qi (inNnu (e1Vec q)) = ⟨0, 0, 0, 0, -(q ^ 2), q⟩ := by
  ext <;> simp [s12, s1, s2, inNnu, e1Vec]
  ring

lemma s12_sq_e1 (q qi : R) (hq : q * qi = 1) :
    s12 q qi (s12 q qi (inNnu (e1Vec q))) = ⟨0, 0, q, 0, q ^ 2 - 1, -q⟩ := by
  rw [s12_e1 q qi]
  ext <;> simp [s12, s1, s2]
  · linear_combination (-1 : R) * hq
  · linear_combination (-q) * hq

lemma s12_cube_e1 (q qi : R) (hq : q * qi = 1) :
    s12 q qi (s12 q qi (s12 q qi (inNnu (e1Vec q)))) = inNnu (e1Vec q) := by
  rw [s12_sq_e1 q qi hq]
  ext <;> simp [s12, s1, s2, inNnu, e1Vec]
  · linear_combination (1 : R) * hq
  · linear_combination q * hq

lemma t35_e1 (q qi : R) (hq : q * qi = 1) :
    t35 q qi (inNnu (e1Vec q)) = ⟨0, 0, q, 0, q ^ 2 - 1, -q⟩ := by
  unfold t35
  rw [s12_cube_e1 q qi hq, s12_sq_e1 q qi hq]

/-- Closed-form `e⁻ p` output `M(L_+ · T_{3,5}) e₁ = (1 - q², 0, q⁴ - q²)`. -/
theorem option4_outEp_e1 (q qi : R) (hq : q * qi = 1) :
    outEp (option4Op q qi (inNnu (e1Vec q))) = ⟨1 - q ^ 2, 0, q ^ 4 - q ^ 2⟩ := by
  unfold option4Op
  rw [t35_e1 q qi hq]
  ext <;> simp [outEp, lPlus, s1, s2, s3]
  · linear_combination (1 : R) * hq
  · ring
  · linear_combination (-(q ^ 2)) * hq

lemma s12_e2 (q qi : R) (hq : q * qi = 1) :
    s12 q qi (inNnu (e2Vec q)) = ⟨0, 0, q ^ 2 + 1, 0, -qi, -1⟩ := by
  ext <;> simp [s12, s1, s2, inNnu, e2Vec]
  · linear_combination (-q) * hq
  · linear_combination (-(q ^ 2) - 1) * hq

lemma s12_sq_e2 (q qi : R) (hq : q * qi = 1) :
    s12 q qi (s12 q qi (inNnu (e2Vec q))) = ⟨0, 0, -1, 0, q ^ 3 + qi, -(q ^ 2)⟩ := by
  rw [s12_e2 q qi hq]
  ext <;> simp [s12, s1, s2] <;> ring

lemma s12_cube_e2 (q qi : R) (hq : q * qi = 1) :
    s12 q qi (s12 q qi (s12 q qi (inNnu (e2Vec q)))) = inNnu (e2Vec q) := by
  rw [s12_sq_e2 q qi hq]
  ext <;> simp [s12, s1, s2, inNnu, e2Vec]
  · linear_combination q * hq
  · linear_combination (q ^ 2 + 1) * hq

lemma t35_e2 (q qi : R) (hq : q * qi = 1) :
    t35 q qi (inNnu (e2Vec q)) = ⟨0, 0, -1, 0, q ^ 3 + qi, -(q ^ 2)⟩ := by
  unfold t35
  rw [s12_cube_e2 q qi hq, s12_sq_e2 q qi hq]

/-- Closed-form `e⁻ p` output `M(L_+ · T_{3,5}) e₂ = (q - q⁻¹, 1 - q⁴, q⁵ - q³)`. -/
theorem option4_outEp_e2 (q qi : R) (hq : q * qi = 1) :
    outEp (option4Op q qi (inNnu (e2Vec q))) = ⟨q - qi, 1 - q ^ 4, q ^ 5 - q ^ 3⟩ := by
  unfold option4Op
  rw [t35_e2 q qi hq]
  ext <;> simp [outEp, lPlus, s1, s2, s3]
  · linear_combination (q - qi) * hq
  · linear_combination (q ^ 2 + 1) * hq
  · linear_combination (-(q ^ 3) + q - qi) * hq

lemma s12_v32Minus (q qi : R) (hq : q * qi = 1) :
    s12 q qi (inNnu (v32Minus qi)) = ⟨0, 0, 1, 0, q, q ^ 2⟩ := by
  ext <;> simp [s12, s1, s2, inNnu, v32Minus]
  · linear_combination qi * hq
  · ring

lemma s12_scale_v32 (q qi c : R) (hq : q * qi = 1) :
    s12 q qi ⟨0, 0, c, 0, c * q, c * q ^ 2⟩ = ⟨0, 0, c * q ^ 2, 0, c * q ^ 3, c * q ^ 4⟩ := by
  ext <;> simp [s12, s1, s2]
  · linear_combination (-c * q) * hq
  · linear_combination (-c * q ^ 2) * hq

lemma t35_v32Minus (q qi : R) (hq : q * qi = 1) :
    t35 q qi (inNnu (v32Minus qi)) = ⟨0, 0, q ^ 8, 0, q ^ 9, q ^ 10⟩ := by
  unfold t35
  rw [s12_v32Minus q qi hq]
  have h1 : (⟨0, 0, (1 : R), 0, q, q ^ 2⟩ : Vec6 R) = ⟨0, 0, 1, 0, 1 * q, 1 * q ^ 2⟩ := by
    ext <;> simp
  rw [h1, s12_scale_v32 q qi 1 hq]
  have h2 : (⟨0, 0, 1 * q ^ 2, 0, 1 * q ^ 3, 1 * q ^ 4⟩ : Vec6 R) =
      ⟨0, 0, q ^ 2, 0, q ^ 2 * q, q ^ 2 * q ^ 2⟩ := by ext <;> simp <;> ring
  rw [h2, s12_scale_v32 q qi (q ^ 2) hq]
  have h3 : (⟨0, 0, q ^ 2 * q ^ 2, 0, q ^ 2 * q ^ 3, q ^ 2 * q ^ 4⟩ : Vec6 R) =
      ⟨0, 0, q ^ 4, 0, q ^ 4 * q, q ^ 4 * q ^ 2⟩ := by ext <;> simp <;> ring
  rw [h3, s12_scale_v32 q qi (q ^ 4) hq]
  have h4 : (⟨0, 0, q ^ 4 * q ^ 2, 0, q ^ 4 * q ^ 3, q ^ 4 * q ^ 4⟩ : Vec6 R) =
      ⟨0, 0, q ^ 6, 0, q ^ 6 * q, q ^ 6 * q ^ 2⟩ := by ext <;> simp <;> ring
  rw [h4, s12_scale_v32 q qi (q ^ 6) hq]
  ext <;> simp <;> ring

/-- Closed-form `e⁻ p` output `M(L_+ · T_{3,5}) v₃₂⁻ = (q¹³ - q⁹, q¹² - q⁸, q¹¹ - q⁷)`. -/
theorem option4_outEp_v32Minus (q qi : R) (hq : q * qi = 1) :
    outEp (option4Op q qi (inNnu (v32Minus qi))) = ⟨q ^ 13 - q ^ 9, q ^ 12 - q ^ 8, q ^ 11 - q ^ 7⟩ := by
  unfold option4Op
  rw [t35_v32Minus q qi hq]
  ext <;> simp [outEp, lPlus, s1, s2, s3]
  · linear_combination (-(q ^ 11) - q ^ 9) * hq
  · linear_combination (-(q ^ 10) - q ^ 8) * hq
  · linear_combination (-(q ^ 9) - q ^ 7) * hq

/-- **Zero `I = 1/2 → I = 3/2` Leakage (`option4_Lp_T35_no_isospin_leakage`):**
Both `I = 1/2` basis vectors `e₁, e₂` are orthogonal to `v₃₂⁻` and to each other, and
their `L_+ · T_{3,5}` images are strictly orthogonal to the `I = 3/2` proton vector `v₃₂⁺`. -/
theorem option4_Lp_T35_no_isospin_leakage (q qi : R) (hq : q * qi = 1) :
    dot3 (v32Minus qi) (e1Vec q) = 0 ∧
    dot3 (v32Minus qi) (e2Vec q) = 0 ∧
    dot3 (e1Vec q) (e2Vec q) = 0 ∧
    dot3 (v32Plus q) (outEp (option4Op q qi (inNnu (e1Vec q)))) = 0 ∧
    dot3 (v32Plus q) (outEp (option4Op q qi (inNnu (e2Vec q)))) = 0 := by
  rw [option4_outEp_e1 q qi hq, option4_outEp_e2 q qi hq]
  unfold dot3 v32Minus v32Plus e1Vec e2Vec
  refine ⟨?_, ?_, by ring, by ring, ?_⟩
  · linear_combination -qi * hq
  · linear_combination (-q * qi - q ^ 2 - 1) * hq
  · linear_combination -q * hq

/-- **Exact `I = 1/2` Gram Trace, Determinant, and Eigenvalue Factorization
(`option4_Lp_T35_Ihalf_trace_det_charpoly`):**
With `n₁ = ‖e₁‖² = q² + 1`, `n₂ = ‖e₂‖² = (q² + 1)(q⁴ + q² + 1)`, `N = n₁ · n₂`,
and `gᵢⱼ = ⟨M eᵢ, M eⱼ⟩`:
- `n₂ g₁₁ + n₁ g₂₂ = N · (q² - 1)² (q² + q⁻²)`,
- `g₁₁ g₂₂ - g₁₂² = N · (q² - 1)⁴`,
- `N λ² - (n₂ g₁₁ + n₁ g₂₂) λ + (g₁₁ g₂₂ - g₁₂²) = N (λ - q²(q²-1)²) (λ - q⁻²(q²-1)²)`. -/
theorem option4_Lp_T35_Ihalf_trace_det_charpoly (q qi lam : R) (hq : q * qi = 1) :
    let m1 := outEp (option4Op q qi (inNnu (e1Vec q)))
    let m2 := outEp (option4Op q qi (inNnu (e2Vec q)))
    let n1 := dot3 (e1Vec q) (e1Vec q)
    let n2 := dot3 (e2Vec q) (e2Vec q)
    let g11 := dot3 m1 m1
    let g12 := dot3 m1 m2
    let g22 := dot3 m2 m2
    let tCl := n2 * g11 + n1 * g22
    let dCl := g11 * g22 - g12 ^ 2
    tCl = (n1 * n2) * (q ^ 2 - 1) ^ 2 * (q ^ 2 + qi ^ 2) ∧
    dCl = (n1 * n2) * (q ^ 2 - 1) ^ 4 ∧
    (n1 * n2) * lam ^ 2 - tCl * lam + dCl =
      (n1 * n2) * (lam - q ^ 2 * (q ^ 2 - 1) ^ 2) * (lam - qi ^ 2 * (q ^ 2 - 1) ^ 2) := by
  dsimp only
  rw [option4_outEp_e1 q qi hq, option4_outEp_e2 q qi hq]
  have htr :
      dot3 (e2Vec q) (e2Vec q) * dot3 ⟨1 - q ^ 2, 0, q ^ 4 - q ^ 2⟩ ⟨1 - q ^ 2, 0, q ^ 4 - q ^ 2⟩ +
        dot3 (e1Vec q) (e1Vec q) * dot3 ⟨q - qi, 1 - q ^ 4, q ^ 5 - q ^ 3⟩ ⟨q - qi, 1 - q ^ 4, q ^ 5 - q ^ 3⟩ =
      (dot3 (e1Vec q) (e1Vec q) * dot3 (e2Vec q) (e2Vec q)) * (q ^ 2 - 1) ^ 2 * (q ^ 2 + qi ^ 2) := by
    unfold dot3 e1Vec e2Vec
    linear_combination
      (-q ^ 11 * qi - q ^ 10 - q ^ 9 * qi - q ^ 8 + q ^ 7 * qi + q ^ 6 + 2 * q ^ 5 * qi +
        2 * q ^ 4 + q ^ 3 * qi - q ^ 2 - 2) * hq
  have hdet :
      dot3 ⟨1 - q ^ 2, 0, q ^ 4 - q ^ 2⟩ ⟨1 - q ^ 2, 0, q ^ 4 - q ^ 2⟩ *
          dot3 ⟨q - qi, 1 - q ^ 4, q ^ 5 - q ^ 3⟩ ⟨q - qi, 1 - q ^ 4, q ^ 5 - q ^ 3⟩ -
        (dot3 ⟨1 - q ^ 2, 0, q ^ 4 - q ^ 2⟩ ⟨q - qi, 1 - q ^ 4, q ^ 5 - q ^ 3⟩) ^ 2 =
      (dot3 (e1Vec q) (e1Vec q) * dot3 (e2Vec q) (e2Vec q)) * (q ^ 2 - 1) ^ 4 := by
    unfold dot3 e1Vec e2Vec
    linear_combination
      (-2 * q ^ 10 + 4 * q ^ 8 + q ^ 7 * qi - q ^ 6 - 2 * q ^ 5 * qi - 2 * q ^ 4 +
        q ^ 3 * qi + q ^ 2) * hq
  refine ⟨htr, hdet, ?_⟩
  rw [htr, hdet]
  have hq2 : q ^ 2 * qi ^ 2 = 1 := by linear_combination (q * qi + 1) * hq
  linear_combination
    -(dot3 (e1Vec q) (e1Vec q) * dot3 (e2Vec q) (e2Vec q)) * (q ^ 2 - 1) ^ 4 * hq2

/-- **Exact `I = 3/2` Squared Norm (`option4_Lp_T35_Ithreehalf_norm`):**
`‖M(L_+ · T_{3,5}) v₃₂⁻‖² = q²⁰ (q² - 1)² (q + q⁻¹)² ‖v₃₂⁻‖²`. -/
theorem option4_Lp_T35_Ithreehalf_norm (q qi : R) (hq : q * qi = 1) :
    let m32 := outEp (option4Op q qi (inNnu (v32Minus qi)))
    dot3 m32 m32 = q ^ 20 * (q ^ 2 - 1) ^ 2 * (q + qi) ^ 2 * dot3 (v32Minus qi) (v32Minus qi) := by
  dsimp only
  rw [option4_outEp_v32Minus q qi hq]
  unfold dot3 v32Minus
  linear_combination
    (-q ^ 25 * qi ^ 3 - q ^ 25 * qi - 2 * q ^ 24 * qi ^ 4 - 3 * q ^ 24 * qi ^ 2 - 3 * q ^ 24 -
      q ^ 23 * qi ^ 5 - q ^ 23 * qi ^ 3 - 2 * q ^ 23 * qi + 3 * q ^ 22 * qi ^ 4 +
      3 * q ^ 22 * qi ^ 2 + 2 * q ^ 22 + 2 * q ^ 21 * qi ^ 5 + 4 * q ^ 21 * qi ^ 3 +
      4 * q ^ 21 * qi + 2 * q ^ 20 * qi ^ 2 + 2 * q ^ 20 - q ^ 19 * qi ^ 5 - q ^ 19 * qi ^ 3 +
      q ^ 19 * qi - q ^ 18 * qi ^ 4 - q ^ 18 * qi ^ 2 + q ^ 18 - q ^ 17 * qi ^ 3 - q ^ 17 * qi -
      q ^ 16 * qi ^ 2 - q ^ 16 - q ^ 15 * qi - q ^ 14) * hq

/-! ## Section 4 — Linking-3 `r_loop` Classical Value & Derivative (`q = 1`) -/

/-- Cleared numerator of `r_loop(q, q⁻¹) = q³ (δ² - 2) (δ⁶ - 10 δ⁴ + 28 δ² - 20) / (δ (δ⁶ - 9 δ⁴ + 23 δ² - 16))`
with `δ = q + qi`. -/
def rLoopNum (q qi : R) : R :=
  let d := q + qi
  q ^ 3 * (d ^ 2 - 2) * (d ^ 6 - 10 * d ^ 4 + 28 * d ^ 2 - 20)

/-- Cleared denominator of `r_loop(q, q⁻¹)`. -/
def rLoopDen (q qi : R) : R :=
  let d := q + qi
  d * (d ^ 6 - 9 * d ^ 4 + 23 * d ^ 2 - 16)

/-- Formal `q`-derivative of `rLoopNum(q, q⁻¹)` (using `d(qi)/dq = -qi²`, `dδ/dq = 1 - qi²`). -/
def rLoopNumDeriv (q qi : R) : R :=
  let d := q + qi
  let dd := 1 - qi ^ 2
  3 * q ^ 2 * (d ^ 2 - 2) * (d ^ 6 - 10 * d ^ 4 + 28 * d ^ 2 - 20) +
    q ^ 3 * (2 * d * dd) * (d ^ 6 - 10 * d ^ 4 + 28 * d ^ 2 - 20) +
    q ^ 3 * (d ^ 2 - 2) * (6 * d ^ 5 - 40 * d ^ 3 + 56 * d) * dd

/-- Formal `q`-derivative of `rLoopDen(q, q⁻¹)`. -/
def rLoopDenDeriv (q qi : R) : R :=
  let d := q + qi
  let dd := 1 - qi ^ 2
  dd * (d ^ 6 - 9 * d ^ 4 + 23 * d ^ 2 - 16) +
    d * (6 * d ^ 5 - 36 * d ^ 3 + 46 * d) * dd

/-- **Linking-3 Classical Limit & Linking-Number Slope (`rLoop_classical_val_and_deriv`):**
At the classical point `q = qi = 1` (`δ = 2`), over every `[CommRing R]`:
1. `rLoopNum 1 1 = rLoopDen 1 1` (both equal `-8`, i.e., `r_loop(1) = 1`),
2. `rLoopNumDeriv 1 1 - rLoopDenDeriv 1 1 = 3 * rLoopDen 1 1` (i.e., `r_loop'(1) = 3 = L`). -/
theorem rLoop_classical_val_and_deriv :
    rLoopNum (1 : R) 1 = rLoopDen (1 : R) 1 ∧
    rLoopNum (1 : R) 1 = -8 ∧
    rLoopNumDeriv (1 : R) 1 - rLoopDenDeriv (1 : R) 1 = 3 * rLoopDen (1 : R) 1 := by
  unfold rLoopNum rLoopDen rLoopNumDeriv rLoopDenDeriv
  exact ⟨by ring, by ring, by ring⟩

end QOU.StandardModel.Option4WeakVertex
