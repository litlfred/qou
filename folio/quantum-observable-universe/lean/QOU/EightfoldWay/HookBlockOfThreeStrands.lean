import QOU.EightfoldWay.GammaGammaQuarkHookAndColemanGlashow
import QOU.EightfoldWay.HyperbolicMesonClaspAndDiquarkSplit

/-!
# The `(2,1)` block of the Hecke algebra on three strands

`H3NF R` is the Hecke algebra `H₃` in normal form, `e = hookIdemp21 h` with `e² = [3] e`, and
`op21Sigma0`, `op21Sigma1` are the matrices of the generators on `S^{(2,1)}`. Everything is over a commutative
ring in which `q` has the inverse `qi`.

* `rho_mul`, `rho_one` : `rho` is the representation of `H₃` by these matrices.
* `hook_mul_eq` : `e x` depends only on `rho x`, by an explicit formula `blockElt`.
* `rho_blockElt` : `rho (blockElt M) = [3] M`.
* `hook_block` : if `[3]` is a unit, every `2 × 2` matrix is `rho x` for exactly one `x` in the block
  `e x = [3] x`. So the block is the full matrix algebra, of rank four.
* `triangular_diagonal_equivalent` : when `[2]` is a unit, a change of basis with determinant `-[2]` makes
  `σ₁` diagonal, whether or not `[3]` is a unit.
* `trace_image_diag` : the traces in the model with diagonal `σ₁` and upper right entry `1` in `σ₂` are those
  of `rho`, whether or not `[3]` is a unit.
* `triangular_diagonal_intertwiner` : the triangular matrices are carried to that model
  by a matrix of determinant `-[2]² [3]`; `models_equivalent_iff` : when `[2]` is a unit, the two
  models are equivalent exactly when `[3]` is a unit.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.HookBlock

open QOU.EightfoldWay.GammaGammaQuarkHookAndColemanGlashow
open QOU.Eightfold.USpinColemanGlashowLambdaSigma (Op2)
open QOU.Eightfold.HyperbolicMesonClaspAndDiquarkSplit (op21Sigma0 op21Sigma1 qBracket3)

variable {R : Type*} [CommRing R]

/-- The image of a normal form when the generators go to `s` and `t`. -/
def image (s t : Op2 R) (x : H3NF R) : Op2 R :=
  Op2.smul x.c0 1 + Op2.smul x.cs0 s + Op2.smul x.cs1 t + Op2.smul x.c01 (s * t)
    + Op2.smul x.c10 (t * s) + Op2.smul x.c010 (s * t * s)

/-- The representation of `H₃` on `S^{(2,1)}`. -/
def rho (q qi : R) : H3NF R → Op2 R := image (op21Sigma0 q qi) (op21Sigma1 q qi)

/-- The element of `H₃` with coefficients `tr (M ρ(T_{w⁻¹}))`. -/
def blockElt (q qi : R) (M : Op2 R) : H3NF R :=
  ⟨M.a00 + M.a11, -(qi * M.a00) - M.a10 + q * M.a11, q * M.a00 - M.a01 - qi * M.a11,
    -M.a00 + qi * M.a01 - q * M.a10, -(q * M.a01) + qi * M.a10 - M.a11, M.a01 + M.a10⟩

/-- The entries of `rho x`. -/
theorem rho_eq {q qi : R} (hq : q * qi = 1) (x : H3NF R) : rho q qi x =
    ⟨x.c0 - qi * x.cs0 + q * x.cs1 - x.c10, -x.cs0 + qi * x.c01 - q * x.c10 + x.c010,
      -x.cs1 - q * x.c01 + qi * x.c10 + x.c010, x.c0 + q * x.cs0 - qi * x.cs1 - x.c01⟩ := by
  ext
  · change x.c0 * 1 + x.cs0 * -qi + x.cs1 * q + x.c01 * (-qi * q + -1 * -1) + x.c10 * (q * -qi + 0 * 0)
      + x.c010 * ((-qi * q + -1 * -1) * -qi + (-qi * 0 + -1 * -qi) * 0) = _
    linear_combination (-x.c01 - x.c10 + x.c010 * qi) * hq
  · change x.c0 * 0 + x.cs0 * -1 + x.cs1 * 0 + x.c01 * (-qi * 0 + -1 * -qi) + x.c10 * (q * -1 + 0 * q)
      + x.c010 * ((-qi * q + -1 * -1) * -1 + (-qi * 0 + -1 * -qi) * q) = _
    linear_combination 2 * x.c010 * hq
  · change x.c0 * 0 + x.cs0 * 0 + x.cs1 * -1 + x.c01 * (0 * q + q * -1) + x.c10 * (-1 * -qi + -qi * 0)
      + x.c010 * ((0 * q + q * -1) * -qi + (0 * 0 + q * -qi) * 0) = _
    linear_combination x.c010 * hq
  · change x.c0 * 1 + x.cs0 * q + x.cs1 * -qi + x.c01 * (0 * 0 + q * -qi) + x.c10 * (-1 * -1 + -qi * q)
      + x.c010 * ((0 * q + q * -1) * -1 + (0 * 0 + q * -qi) * q) = _
    linear_combination (-x.c01 - x.c10 - x.c010 * q) * hq

theorem rho_one {q qi : R} (hq : q * qi = 1) : rho q qi H3NF.one = 1 := by
  rw [rho_eq hq]
  ext <;> (change _ = _; simp [H3NF.one])

theorem rho_smul {q qi : R} (hq : q * qi = 1) (r : R) (x : H3NF R) :
    rho q qi (H3NF.smul r x) = Op2.smul r (rho q qi x) := by
  rw [rho_eq hq, rho_eq hq]
  ext <;> (simp only [H3NF.smul, Op2.smul]; ring)

/-- `rho` takes products to products. -/
theorem rho_mul {q qi : R} (hq : q * qi = 1) (x y : H3NF R) :
    rho q qi (H3NF.mul (q - qi) x y) = rho q qi x * rho q qi y := by
  rw [rho_eq hq, rho_eq hq, rho_eq hq]
  ext
  · change _ = (_ : R) * _ + _ * _
    simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul]
    linear_combination (x.c01*y.c01 - x.c01*y.c10
      - x.c10*y.c01 + x.c10*y.c10 - x.cs0*y.cs0 + x.cs0*y.cs1
      + x.cs1*y.cs0 - x.cs1*y.cs1) * hq
  · change _ = (_ : R) * _ + _ * _
    simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul]
    linear_combination (-x.c01*y.cs0 + x.c01*y.cs1
      + x.c10*y.cs0 - x.c10*y.cs1 + x.cs0*y.c01 - x.cs0*y.c10
      - x.cs1*y.c01 + x.cs1*y.c10) * hq
  · change _ = (_ : R) * _ + _ * _
    simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul]
    linear_combination (-x.c01*y.cs0 + x.c01*y.cs1
      + x.c10*y.cs0 - x.c10*y.cs1 + x.cs0*y.c01 - x.cs0*y.c10
      - x.cs1*y.c01 + x.cs1*y.c10) * hq
  · change _ = (_ : R) * _ + _ * _
    simp only [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul]
    linear_combination (x.c01*y.c01 - x.c01*y.c10
      - x.c10*y.c01 + x.c10*y.c10 - x.cs0*y.cs0 + x.cs0*y.cs1
      + x.cs1*y.cs0 - x.cs1*y.cs1) * hq

/-- **The product `e x` depends only on `rho x`.** -/
theorem hook_mul_eq {q qi : R} (hq : q * qi = 1) (x : H3NF R) :
    H3NF.mul (q - qi) (hookIdemp21 (q - qi)) x = blockElt q qi (rho q qi x) := by
  rw [rho_eq hq]
  ext
  · simp only [blockElt, hookIdemp21, H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul]
    linear_combination (0) * hq
  · simp only [blockElt, hookIdemp21, H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul]
    linear_combination (-2*x.cs0 + 2*x.cs1) * hq
  · simp only [blockElt, hookIdemp21, H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul]
    linear_combination (2*x.cs0 - 2*x.cs1) * hq
  · simp only [blockElt, hookIdemp21, H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul]
    linear_combination (-2*x.c01 + 2*x.c10) * hq
  · simp only [blockElt, hookIdemp21, H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul]
    linear_combination (2*x.c01 - 2*x.c10) * hq
  · simp only [blockElt, hookIdemp21, H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul]
    linear_combination (0) * hq

/-- `rho` undoes `blockElt` up to the factor `[3]`. -/
theorem rho_blockElt {q qi : R} (hq : q * qi = 1) (M : Op2 R) :
    rho q qi (blockElt q qi M) = Op2.smul (qBracket3 q qi) M := by
  rw [rho_eq hq]
  ext
  · simp only [blockElt, Op2.smul, qBracket3]
    linear_combination (-2 * M.a11) * hq
  · simp only [blockElt, Op2.smul, qBracket3]
    linear_combination (-2 * M.a10) * hq
  · simp only [blockElt, Op2.smul, qBracket3]
    linear_combination (-2 * M.a01) * hq
  · simp only [blockElt, Op2.smul, qBracket3]
    linear_combination (-2 * M.a00) * hq

/-- **The `(2,1)` block is the algebra of all `2 × 2` matrices.** If `[3]` is a unit, then every matrix is
`rho x` for exactly one `x` in the block, that is, with `e x = [3] x`. -/
theorem hook_block {q qi u : R} (hq : q * qi = 1) (hu : u * qBracket3 q qi = 1) (M : Op2 R) :
    ∃! x : H3NF R, H3NF.mul (q - qi) (hookIdemp21 (q - qi)) x = H3NF.smul (qBracket3 q qi) x ∧
      rho q qi x = M := by
  have hM : rho q qi (H3NF.smul u (blockElt q qi M)) = M := by
    rw [rho_smul hq, rho_blockElt hq]
    ext <;> (simp only [Op2.smul]; rw [← mul_assoc, hu, one_mul])
  have hs : ∀ x : H3NF R, H3NF.smul u (H3NF.smul (qBracket3 q qi) x) = x := fun x => by
    ext <;> (simp only [H3NF.smul]; rw [← mul_assoc, hu, one_mul])
  have hs' : ∀ x : H3NF R, H3NF.smul (qBracket3 q qi) (H3NF.smul u x) = x := fun x => by
    ext <;> (simp only [H3NF.smul]; rw [← mul_assoc, mul_comm _ u, hu, one_mul])
  refine ⟨H3NF.smul u (blockElt q qi M), ⟨?_, hM⟩, ?_⟩
  · change H3NF.mul _ _ (H3NF.smul u (blockElt q qi M)) = _
    rw [hook_mul_eq hq, hM, hs']
  · rintro x ⟨hx, rfl⟩
    rw [hook_mul_eq hq] at hx
    rw [hx, hs]

/-! ### The two matrix models of `S^{(2,1)}` -/

/-- The model in which `σ₁` is diagonal. -/
def diagS1 (q qi : R) : Op2 R := ⟨-qi, 0, 0, q⟩

/-- `σ₂` in the basis `(1, 0)`, `(1, -[2])` of eigenvectors of `σ₁`; `u` is the inverse of `[2]`. -/
def eigenS2 (q qi u : R) : Op2 R := ⟨q ^ 2 * u, qBracket3 q qi * u, u, -(qi ^ 2 * u)⟩

/-- The matrix with columns `(1, 0)` and `(1, -[2])`. -/
def eigenBasis (q qi : R) : Op2 R := ⟨1, 1, 0, -(q + qi)⟩

/-- **When `[2]` is a unit, `rho` is equivalent to a model with diagonal `σ₁`.** Nothing is assumed about `[3]`. -/
theorem triangular_diagonal_equivalent {q qi u : R} (hq : q * qi = 1) (hu : u * (q + qi) = 1) :
    (∃ S' : Op2 R, eigenBasis q qi * S' = 1 ∧ S' * eigenBasis q qi = 1) ∧
    op21Sigma0 q qi * eigenBasis q qi = eigenBasis q qi * diagS1 q qi ∧
    op21Sigma1 q qi * eigenBasis q qi = eigenBasis q qi * eigenS2 q qi u := by
  refine ⟨⟨⟨1, u, 0, -u⟩, ?_, ?_⟩, ?_, ?_⟩
  · ext
    · change (1 : R) * 1 + 1 * 0 = 1
      ring
    · change (1 : R) * u + 1 * -u = 0
      ring
    · change (0 : R) * 1 + -(q + qi) * 0 = 0
      ring
    · change 0 * u + -(q + qi) * -u = 1
      linear_combination hu
  · ext
    · change (1 : R) * 1 + u * 0 = 1
      ring
    · change 1 * 1 + u * -(q + qi) = 0
      linear_combination -hu
    · change (0 : R) * 1 + -u * 0 = 0
      ring
    · change 0 * 1 + -u * -(q + qi) = 1
      linear_combination hu
  · ext <;> (change (_ : R) * _ + _ * _ = _ * _ + _ * _
             simp only [eigenBasis, op21Sigma0, diagS1]
             ring)
  · ext <;> (change (_ : R) * _ + _ * _ = _ * _ + _ * _
             simp only [eigenBasis, op21Sigma1, eigenS2, qBracket3])
    · linear_combination -q * hu + u * hq
    · linear_combination -q * hu + u * hq
    · linear_combination hu
    · linear_combination -qi ^ 2 * hu + hq

/-- `σ₂` in the model in which `σ₁` is diagonal and the upper right entry of `σ₂` is `1`; `u` is the inverse
of `[2]`. -/
def diagS2 (q qi u : R) : Op2 R := ⟨q ^ 2 * u, 1, qBracket3 q qi * u ^ 2, -(qi ^ 2 * u)⟩

/-- **The traces agree** in the two models, for every element of `H₃` and with no condition on `[3]`. -/
theorem trace_image_diag {q qi u : R} (hq : q * qi = 1) (hu : u * (q + qi) = 1) (x : H3NF R) :
    (image (diagS1 q qi) (diagS2 q qi u) x).trace = (rho q qi x).trace := by
  rw [rho_eq hq]
  change x.c0 * 1 + x.cs0 * -qi + x.cs1 * (q ^ 2 * u) + x.c01 * (-qi * (q ^ 2 * u) + 0 * (qBracket3 q qi * u ^ 2))
      + x.c10 * (q ^ 2 * u * -qi + 1 * 0)
      + x.c010 * ((-qi * (q ^ 2 * u) + 0 * (qBracket3 q qi * u ^ 2)) * -qi + (-qi * 1 + 0 * -(qi ^ 2 * u)) * 0)
    + (x.c0 * 1 + x.cs0 * q + x.cs1 * -(qi ^ 2 * u) + x.c01 * (0 * 1 + q * -(qi ^ 2 * u))
      + x.c10 * (qBracket3 q qi * u ^ 2 * 0 + -(qi ^ 2 * u) * q)
      + x.c010 * ((0 * (q ^ 2 * u) + q * (qBracket3 q qi * u ^ 2)) * 0 + (0 * 1 + q * -(qi ^ 2 * u)) * q))
    = _ + _
  linear_combination (x.cs1 * (q - qi) - (x.c01 + x.c10) * q * qi) * hu + (-(x.c01 + x.c10)) * hq

/-- The intertwiner from the triangular to the diagonal model. -/
def toDiag (q qi : R) : Op2 R := ⟨-(q + qi) ^ 2, -(q + qi), 0, qBracket3 q qi⟩

/-- `toDiag` carries the triangular matrices to the diagonal model. Its determinant is `-[2]² [3]`. -/
theorem triangular_diagonal_intertwiner {q qi u : R} (hq : q * qi = 1) (hu : u * (q + qi) = 1) :
    toDiag q qi * op21Sigma0 q qi = diagS1 q qi * toDiag q qi ∧
    toDiag q qi * op21Sigma1 q qi = diagS2 q qi u * toDiag q qi ∧
    (toDiag q qi).det = -((q + qi) ^ 2 * qBracket3 q qi) := by
  refine ⟨?_, ?_, ?_⟩
  · ext <;> (change (_ : R) * _ + _ * _ = _ * _ + _ * _
             simp only [toDiag, op21Sigma0, diagS1, qBracket3]
             ring)
  · ext
    · change (_ : R) * _ + _ * _ = _ * _ + _ * _
      simp only [toDiag, op21Sigma1, diagS2, qBracket3]
      linear_combination (q ^ 3 + q ^ 2 * qi) * hu - (q + qi) * hq
    · change (_ : R) * _ + _ * _ = _ * _ + _ * _
      simp only [toDiag, op21Sigma1, diagS2, qBracket3]
      linear_combination q ^ 2 * hu + hq
    · change (_ : R) * _ + _ * _ = _ * _ + _ * _
      simp only [toDiag, op21Sigma1, diagS2, qBracket3]
      linear_combination (q ^ 2 + 1 + qi ^ 2) * (u * (q + qi) + 1) * hu
    · change (_ : R) * _ + _ * _ = _ * _ + _ * _
      simp only [toDiag, op21Sigma1, diagS2, qBracket3]
      linear_combination (q ^ 2 + 1 + qi ^ 2) * ((u + qi) * hu - u * hq)
  · change -(q + qi) ^ 2 * qBracket3 q qi - -(q + qi) * 0 = _
    ring

/-- **The two models are equivalent exactly when `[3]` is a unit.** The diagonal model needs `[2]` to be a
unit, which is the hypothesis `hu`. -/
theorem models_equivalent_iff {q qi u : R} (hq : q * qi = 1) (hu : u * (q + qi) = 1) :
    (∃ P P' : Op2 R, P * P' = 1 ∧ P' * P = 1 ∧ P * op21Sigma0 q qi = diagS1 q qi * P ∧
      P * op21Sigma1 q qi = diagS2 q qi u * P) ↔ IsUnit (qBracket3 q qi) := by
  constructor
  · rintro ⟨P, P', h, -, h1, h2⟩
    have e1 : P.a10 * -qi + P.a11 * 0 = 0 * P.a00 + q * P.a10 := congrArg Op2.a10 h1
    have e2 : P.a00 * 0 + P.a01 * -qi = q ^ 2 * u * P.a01 + 1 * P.a11 := congrArg Op2.a01 h2
    have e3 : P.a10 * P'.a01 + P.a11 * P'.a11 = 1 := congrArg Op2.a11 h
    have hc : P.a10 = 0 := by linear_combination -u * e1 - P.a10 * hu
    refine isUnit_iff_exists_inv.2 ⟨-(u * P.a01 * P'.a11), ?_⟩
    rw [hc] at e3
    simp only [qBracket3]
    linear_combination e3 + P'.a11 * e2 + P.a01 * P'.a11 * (u * hq - qi * hu)
  intro h3
  obtain ⟨v, hv⟩ := h3.exists_left_inv
  obtain ⟨h1, h2, -⟩ := triangular_diagonal_intertwiner hq hu
  refine ⟨toDiag q qi, ⟨-u ^ 2, -(u * v), 0, v⟩, ?_, ?_, h1, h2⟩
  · ext
    · change -(q + qi) ^ 2 * -u ^ 2 + -(q + qi) * 0 = 1
      linear_combination (u * (q + qi) + 1) * hu
    · change -(q + qi) ^ 2 * -(u * v) + -(q + qi) * v = 0
      linear_combination (q + qi) * v * hu
    · change 0 * -u ^ 2 + qBracket3 q qi * 0 = 0
      ring
    · change 0 * -(u * v) + qBracket3 q qi * v = 1
      linear_combination hv
  · ext
    · change -u ^ 2 * -(q + qi) ^ 2 + -(u * v) * 0 = 1
      linear_combination (u * (q + qi) + 1) * hu
    · change -u ^ 2 * -(q + qi) + -(u * v) * qBracket3 q qi = 0
      linear_combination u * hu - u * hv
    · change 0 * -(q + qi) ^ 2 + v * 0 = 0
      ring
    · change 0 * -(q + qi) + v * qBracket3 q qi = 1
      linear_combination hv

/-- **The block of three strands with the two-dimensional module.** `ρ` is a representation; the
product with `e` factors through `ρ`; when `[3]_q` is a unit the block of `e` is the algebra of all
`2 × 2` arrays; and the comparison with the two diagonal models when `[2]_q` is a unit. -/
theorem hook_block_of_three_strands {q qi : R} (hq : q * qi = 1) :
    (rho q qi H3NF.s0 = ⟨-qi, -1, 0, q⟩ ∧ rho q qi H3NF.s1 = ⟨q, 0, -1, -qi⟩ ∧
      rho q qi H3NF.one = 1 ∧
      (∀ x y, rho q qi (H3NF.add x y) = rho q qi x + rho q qi y) ∧
      (∀ r x, rho q qi (H3NF.smul r x) = Op2.smul r (rho q qi x)) ∧
      ∀ x y, rho q qi (H3NF.mul (q - qi) x y) = rho q qi x * rho q qi y) ∧
    ((∀ M N, blockElt q qi (M + N) = H3NF.add (blockElt q qi M) (blockElt q qi N)) ∧
      (∀ r M, blockElt q qi (Op2.smul r M) = H3NF.smul r (blockElt q qi M)) ∧
      (∀ x, H3NF.mul (q - qi) (hookIdemp21 (q - qi)) x = blockElt q qi (rho q qi x)) ∧
      (∀ M, rho q qi (blockElt q qi M) = Op2.smul (qBracket3 q qi) M) ∧
      rho q qi (hookIdemp21 (q - qi)) = Op2.smul (qBracket3 q qi) 1) ∧
    (IsUnit (qBracket3 q qi) →
      (∀ x : H3NF R, (∃ y, x = H3NF.mul (q - qi) (hookIdemp21 (q - qi)) y) ↔
        H3NF.mul (q - qi) (hookIdemp21 (q - qi)) x = H3NF.smul (qBracket3 q qi) x) ∧
      ∀ M : Op2 R, ∃! x : H3NF R,
        H3NF.mul (q - qi) (hookIdemp21 (q - qi)) x = H3NF.smul (qBracket3 q qi) x ∧
          rho q qi x = M) ∧
    ∀ u : R, u * (q + qi) = 1 →
      ((∃ S' : Op2 R, (⟨1, 1, 0, -(q + qi)⟩ : Op2 R) * S' = 1 ∧ S' * ⟨1, 1, 0, -(q + qi)⟩ = 1) ∧
        rho q qi H3NF.s0 * ⟨1, 1, 0, -(q + qi)⟩ = ⟨1, 1, 0, -(q + qi)⟩ * ⟨-qi, 0, 0, q⟩ ∧
        rho q qi H3NF.s1 * ⟨1, 1, 0, -(q + qi)⟩ = ⟨1, 1, 0, -(q + qi)⟩ *
          ⟨q ^ 2 * u, qBracket3 q qi * u, u, -(qi ^ 2 * u)⟩) ∧
      (∀ x, (image ⟨-qi, 0, 0, q⟩ ⟨q ^ 2 * u, 1, qBracket3 q qi * u ^ 2, -(qi ^ 2 * u)⟩ x).trace =
        (rho q qi x).trace) ∧
      ((∃ P P' : Op2 R, P * P' = 1 ∧ P' * P = 1 ∧
          P * rho q qi H3NF.s0 = ⟨-qi, 0, 0, q⟩ * P ∧ P * rho q qi H3NF.s1 =
            ⟨q ^ 2 * u, 1, qBracket3 q qi * u ^ 2, -(qi ^ 2 * u)⟩ * P) ↔
        IsUnit (qBracket3 q qi)) := by
  have h0 : rho q qi H3NF.s0 = ⟨-qi, -1, 0, q⟩ := by
    rw [rho_eq hq]; ext <;> simp [H3NF.s0]
  have h1 : rho q qi H3NF.s1 = ⟨q, 0, -1, -qi⟩ := by
    rw [rho_eq hq]; ext <;> simp [H3NF.s1]
  refine ⟨⟨h0, h1, rho_one hq, fun x y => ?_, rho_smul hq, rho_mul hq⟩,
    ⟨fun M N => ?_, fun r M => ?_, hook_mul_eq hq, rho_blockElt hq, ?_⟩, ?_, fun u hu => ?_⟩
  · simp only [rho_eq hq, H3NF.add]
    ext <;> change _ = _ + _ <;> ring
  · ext <;> simp only [blockElt, H3NF.add] <;>
      simp only [show ∀ M N : Op2 R, (M + N).a00 = M.a00 + N.a00 from fun _ _ => rfl,
        show ∀ M N : Op2 R, (M + N).a01 = M.a01 + N.a01 from fun _ _ => rfl,
        show ∀ M N : Op2 R, (M + N).a10 = M.a10 + N.a10 from fun _ _ => rfl,
        show ∀ M N : Op2 R, (M + N).a11 = M.a11 + N.a11 from fun _ _ => rfl] <;> ring
  · ext <;> simp only [blockElt, H3NF.smul, Op2.smul] <;> ring
  · rw [rho_eq hq]
    ext
    · change _ = qBracket3 q qi * 1
      simp only [hookIdemp21, qBracket3]; linear_combination (-2 : R) * hq
    · change _ = qBracket3 q qi * 0
      simp only [hookIdemp21]; ring
    · change _ = qBracket3 q qi * 0
      simp only [hookIdemp21]; ring
    · change _ = qBracket3 q qi * 1
      simp only [hookIdemp21, qBracket3]; linear_combination (-2 : R) * hq
  · rintro ⟨w, hw⟩
    have hs : ∀ (r : R) (M : Op2 R),
        blockElt q qi (Op2.smul r M) = H3NF.smul r (blockElt q qi M) := fun r M => by
      ext <;> simp only [blockElt, H3NF.smul, Op2.smul] <;> ring
    refine ⟨fun x => ⟨?_, fun hx => ⟨H3NF.smul ((w⁻¹ : Rˣ) : R) x, ?_⟩⟩, fun M => ?_⟩
    · rintro ⟨y, rfl⟩
      rw [hook_mul_eq hq, hook_mul_eq hq, rho_blockElt hq, hs]
    · rw [hook_mul_eq hq, rho_smul hq, hs, ← hook_mul_eq hq, hx, ← hw]
      ext <;> simp only [H3NF.smul, ← mul_assoc, Units.inv_mul, one_mul]
    exact hook_block hq (u := ((w⁻¹ : Rˣ) : R)) (by rw [← hw]; exact w.inv_mul) M
  · rw [h0, h1]
    exact ⟨triangular_diagonal_equivalent hq hu, trace_image_diag hq hu,
      models_equivalent_iff hq hu⟩

end QOU.EightfoldWay.HookBlock
