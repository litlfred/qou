import MathlibExt.BlochSuslinAndGoncharovB3
import MathlibExt.Polylog.DepthTwo
import QOU.Transcendental.QCalculus.LiOneOne.DerivFirst

/-!
# Weight-2 depth reduction of `Li_{1,1}`

Convention (Goncharov): `Li_{1,1}(x, y) = Σ_{0 < m < n} x^m y^n / (m n)`, the first argument
on the smaller summation index. In this convention

  `Li_{1,1}(x, y) = Li₂(y(x-1)/(1-y)) - Li₂(y/(y-1)) - Li₂(xy)`   (|x|, |y| < 1).

`li11_depth_reduction_full` states it for complex arguments (`hasSum_liOneOne`, also for `|x| ≥ 1` as
long as `|xy| < 1`) and as formal power series in `y` over any commutative `ℚ`-algebra
(`LiOneOne_eq`), with the partial derivatives from which the symbol is read off.

The rest of this file proves the image of that identity under the Dehn–Suslin map
`[u] ↦ u ∧ (1 - u)` into `Rˣ ∧_ℤ Rˣ`, over any commutative ring in which
`x, y, 1-x, 1-y, 1-xy` are units. The left side is the alternating symbol of `Li_{1,1}`,

  `(1-y)∧(1-x) + (1-xy)∧x - (1-xy)∧(1-x) + (1-xy)∧(1-y)`,

read off from the total differential
`dLi_{1,1} = log(1-y) dlog(1-x) + log(1-xy)(dlog x - dlog(1-x)) + log(1-xy) dlog(1-y)`.
Over `ℤ` the identity holds up to the 2-torsion term `(-1) ∧ (1-xy)`, which comes from the
signs in `y(x-1)/(1-y)` and `y/(y-1)`; after `⊗ ℚ` it vanishes.

The symbol part is unit arithmetic: no `Field`, no fractions, no analysis.

-- Ref: [gangl2016-weight4] §3.1 (Li_{1,1} via Li_2), §1.1
-- Ref: [goncharov1995]
-/

namespace QOU.Li11DepthReduction

open MathlibExt.BlochSuslinAndGoncharovB3

variable {R : Type*} [CommRing R]

/-- The data: units `x, y` with `1 - x`, `1 - y`, `1 - xy` also units. -/
structure Li11Data (R : Type*) [CommRing R] where
  x : Rˣ
  y : Rˣ
  oneSubX : Rˣ
  oneSubY : Rˣ
  oneSubXY : Rˣ
  val_oneSubX : (oneSubX : R) = 1 - (x : R)
  val_oneSubY : (oneSubY : R) = 1 - (y : R)
  val_oneSubXY : (oneSubXY : R) = 1 - (x : R) * (y : R)

namespace Li11Data

variable (d : Li11Data R)

/-- First argument `f₁ = y(x-1)/(1-y) = -y(1-x)(1-y)⁻¹`, with `1 - f₁ = (1-xy)(1-y)⁻¹`. -/
def arg₁ : AdmissibleUnit R where
  u := -1 * d.y * d.oneSubX * d.oneSubY⁻¹
  oneSub := d.oneSubXY * d.oneSubY⁻¹
  val_oneSub := by
    have h : (d.oneSubY : R) * ((d.oneSubY⁻¹ : Rˣ) : R) = 1 := by
      rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
    simp only [Units.val_mul, Units.val_neg, Units.val_one]
    linear_combination h + ((d.oneSubY⁻¹ : Rˣ) : R) * d.val_oneSubXY -
      ((d.oneSubY⁻¹ : Rˣ) : R) * (d.y : R) * d.val_oneSubX -
      ((d.oneSubY⁻¹ : Rˣ) : R) * d.val_oneSubY

/-- Second argument `f₂ = y/(y-1) = -y(1-y)⁻¹`, with `1 - f₂ = (1-y)⁻¹`. -/
def arg₂ : AdmissibleUnit R where
  u := -1 * d.y * d.oneSubY⁻¹
  oneSub := d.oneSubY⁻¹
  val_oneSub := by
    have h : (d.oneSubY : R) * ((d.oneSubY⁻¹ : Rˣ) : R) = 1 := by
      rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
    simp only [Units.val_mul, Units.val_neg, Units.val_one]
    linear_combination h - ((d.oneSubY⁻¹ : Rˣ) : R) * d.val_oneSubY

/-- Third argument `f₃ = xy`, with `1 - f₃ = 1 - xy`. -/
def arg₃ : AdmissibleUnit R where
  u := d.x * d.y
  oneSub := d.oneSubXY
  val_oneSub := by simp only [Units.val_mul]; exact d.val_oneSubXY

/-- The alternating symbol of `Li_{1,1}(x, y)` (Goncharov convention). -/
def li11Symbol : ExteriorSquareZ Rˣ :=
  wedgeZ (Additive.ofMul d.oneSubY) (Additive.ofMul d.oneSubX) +
    wedgeZ (Additive.ofMul d.oneSubXY) (Additive.ofMul d.x) -
    wedgeZ (Additive.ofMul d.oneSubXY) (Additive.ofMul d.oneSubX) +
    wedgeZ (Additive.ofMul d.oneSubXY) (Additive.ofMul d.oneSubY)

/-- **Weight-2 depth reduction of `Li_{1,1}`, symbol level.** Under `[u] ↦ u ∧ (1-u)`,

  `δ([y(x-1)/(1-y)] - [y/(y-1)] - [xy]) = Alt S(Li_{1,1}(x,y)) + (-1) ∧ (1-xy)`

in `Rˣ ∧_ℤ Rˣ`. The last term is 2-torsion, so the identity is exact after `⊗ ℚ`. -/
theorem dehnSuslin₂_li11_reduction :
    dehnSuslin₂ R (gen₂ d.arg₁ - gen₂ d.arg₂ - gen₂ d.arg₃) =
      d.li11Symbol + wedgeZ (Additive.ofMul (-1 : Rˣ)) (Additive.ofMul d.oneSubXY) := by
  have sw : ∀ a b : Additive Rˣ, wedgeZ b a = -wedgeZ a b := fun a b => wedgeZ_swap a b
  simp only [dehnSuslin₂, map_sub, suslinSymbol_gen₂, arg₁, arg₂, arg₃, li11Symbol,
    ofMul_mul, ofMul_inv, map_add, map_neg, AddMonoidHom.add_apply, AddMonoidHom.neg_apply,
    wedgeZ_self, neg_zero, add_zero]
  rw [sw (Additive.ofMul d.oneSubY) (Additive.ofMul (-1 : Rˣ)),
    sw (Additive.ofMul d.oneSubY) (Additive.ofMul d.y),
    sw (Additive.ofMul d.oneSubY) (Additive.ofMul d.oneSubX),
    sw (Additive.ofMul d.oneSubXY) (Additive.ofMul d.x),
    sw (Additive.ofMul d.oneSubXY) (Additive.ofMul d.oneSubX),
    sw (Additive.ofMul d.oneSubXY) (Additive.ofMul d.oneSubY)]
  abel

/-- The 2-torsion correction: `2 · ((-1) ∧ (1-xy)) = 0`, so the reduction is exact after `⊗ ℚ`. -/
theorem two_smul_neg_one_wedge_eq_zero :
    (2 : ℤ) • wedgeZ (Additive.ofMul (-1 : Rˣ)) (Additive.ofMul d.oneSubXY) = 0 := by
  have h : (-1 : Rˣ) * (-1 : Rˣ) = 1 := by ext; simp
  rw [two_zsmul, ← AddMonoidHom.add_apply, ← map_add, ← ofMul_mul, h, ofMul_one, map_zero,
    AddMonoidHom.zero_apply]

end Li11Data

open PowerSeries MathlibExt.Polylog MathlibExt.Polylog.Formal QOU.MathlibExt in
/-- **Weight-2 depth reduction of `Li_{1,1}`.** The identity
`Li_{1,1}(x, y) = Li₂(y(x-1)/(1-y)) - Li₂(y/(y-1)) - Li₂(xy)` for complex `x`, `y` with `|y| < 1`,
`|xy| < 1`; the two partial derivatives of `Li_{1,1}`; the identity as formal power series over a
commutative `ℚ`-algebra `A`; and its symbol over a commutative ring `R`. -/
theorem li11_depth_reduction_full (R : Type*) [CommRing R] (A : Type*) [CommRing A] [Algebra ℚ A] :
    (∀ x y : ℂ, ‖y‖ < 1 → ‖x * y‖ < 1 →
      HasSum (fun n => liOneOneCoeff x n * y ^ n) (cLiTwoExt (y * (x - 1) / (1 - y))
          - cLiTwoExt (y / (y - 1)) - cLiTwoExt (x * y)) ∧
        HasDerivAt (fun y => ∑' n, liOneOneCoeff x n * y ^ n)
          (-Complex.log (1 - x * y) / (1 - y)) y ∧
        (x ≠ 0 → x ≠ 1 → HasDerivAt (fun x => ∑' n, liOneOneCoeff x n * y ^ n)
          (Complex.log (1 - x * y) * (1 / x + 1 / (1 - x)) - Complex.log (1 - y) / (1 - x)) x)) ∧
    (∀ x : A, LiOneOne x = (Li A 2).subst (C (x - 1) * X * PowerSeries.mk 1)
        - (Li A 2).subst (C (-1) * X * PowerSeries.mk 1) - (Li A 2).subst (C x * X)) ∧
    ∀ d : Li11Data R,
      dehnSuslin₂ R (gen₂ d.arg₁ - gen₂ d.arg₂ - gen₂ d.arg₃) =
          d.li11Symbol + wedgeZ (Additive.ofMul (-1 : Rˣ)) (Additive.ofMul d.oneSubXY) ∧
        (2 : ℤ) • wedgeZ (Additive.ofMul (-1 : Rˣ)) (Additive.ofMul d.oneSubXY) = 0 :=
  ⟨fun _ _ hy hxy => ⟨hasSum_liOneOne hy hxy, (hasDerivAt_liOneOne hy hxy).2,
      hasDerivAt_liOneOne_fst hy hxy⟩, LiOneOne_eq,
    fun d => ⟨d.dehnSuslin₂_li11_reduction, d.two_smul_neg_one_wedge_eq_zero⟩⟩

end QOU.Li11DepthReduction
