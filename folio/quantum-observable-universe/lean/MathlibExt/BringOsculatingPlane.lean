import Mathlib.Tactic.LinearCombination

/-!
# The osculating plane at a Weierstrass point of Bring's curve

Bring's curve is `Σ xₖ = Σ xₖ² = Σ xₖ³ = 0` in `ℙ⁴`. Let `α, β, γ` be the roots of
`X³ + 2X² + 3X + 4`. The point `W₃₄₅ = [1 : 1 : α : β : γ]` is a Weierstrass point, and the plane
`Σ (pₖ - 1)² xₖ = 0` through it, with `p = (1, 1, α, β, γ)`, has contact of order 4 with the curve
there (`BringWeierstrassPoints.isHyperflex_doublePoint`). This file finds the other two points
where that plane meets the curve, and shows that there are no others.

* `onCurve_P345`: the points `P₃₄₅ = [δ' : δ : X : Y : 112]` and `P'₃₄₅ = [δ : δ' : X : Y : 112]`
  lie on the curve and on the plane, where `X`, `Y` are the polynomials in `α, β` below and `δ`,
  `δ'` are the roots of `t² - S t + m`.
* `cube_on_plane`: on the plane and the quadric `Σ xₖ² = 0`, the cubic `Σ xₖ³` is, up to a factor
  `112 (β - 1)⁶`, the product `κ (γ x₂ - α x₄)² (112 x₂ - X x₄)`. So in the coordinate `x₂ : x₄` of
  the plane the cubic vanishes twice at `W₃₄₅` and once at `P₃₄₅`. The quadric is a double cover of
  that line, branched at `W₃₄₅` (where `x₀ = x₁`). So the plane meets the curve in
  `4 W₃₄₅ + P₃₄₅ + P'₃₄₅`, the divisor of Proposition 3.6.

Every statement holds over any commutative ring in which `α` is a root of the cubic and `β` is a
second root (`β² + (α + 2) β + α² + 2α + 3 = 0`), with `γ = -2 - α - β`: they are polynomial
identities modulo these two relations, proved with explicit coefficients. The denominators of the
source (`112`, `28`, `14`, `6272`) are cleared by scaling the point by `112`.

## The source's third coordinate

The source prints the third coordinate of `P₃₄₅` as
`(-43α² - 113α - 92)β/112 - (13α² - 27α - 20)/28`. The point on the curve and the plane has
`(-43α² - 113α - 92)β/112 - (13α² + 27α + 20)/28` (`X / 112` below): the signs of `27α` and `20` are
reversed. The fourth coordinate and the quadratic for `δ, δ'` agree with the source after scaling.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Prop. 3.6.
-/

set_option autoImplicit false

namespace BringOsculatingPlane

variable {R : Type*} [CommRing R] {α β : R}

/-- The third coordinate of `P₃₄₅`, scaled by `112`. -/
def coordX (α β : R) : R := -(43 * α ^ 2 + 113 * α + 92) * β - 4 * (13 * α ^ 2 + 27 * α + 20)

/-- The fourth coordinate of `P₃₄₅`, scaled by `112`. -/
def coordY (α β : R) : R := (43 * α ^ 2 + 25 * α - 4) * β + 4 * (13 * α ^ 2 + 3 * α - 24)

/-- `δ + δ'`, scaled by `112`. -/
def sumδ (α β : R) : R := 8 * ((11 * α + 12) * β + 4 * (3 * α + 2))

/-- `δ δ'`, scaled by `112²`. -/
def prodδ (α β : R) : R := 2 * (23 * (155 * α + 388) * β + 92 * (97 * α + 172))

/-- **Proposition 3.6, the two other points.** If `δ + δ' = S` and `δ δ' = m`, the points
`P₃₄₅` and `P'₃₄₅` lie on Bring's curve and on the osculating plane at `W₃₄₅`.

Cited result: s40879-023-00706-0#proposition:3.6 (part; the holomorphic differential and the
meromorphic function are in `QOU/MathlibExt/RiemannHurwitz/BringOsculatingDivisor.lean`) -/
theorem onCurve_P345 (ha : α ^ 3 + 2 * α ^ 2 + 3 * α + 4 = 0)
    (hb : β ^ 2 + (α + 2) * β + (α ^ 2 + 2 * α + 3) = 0) {δ δ' : R}
    (hd : δ + δ' = sumδ α β) (hdd : δ * δ' = prodδ α β) :
    δ' + δ + coordX α β + coordY α β + 112 = 0 ∧
      δ' ^ 2 + δ ^ 2 + coordX α β ^ 2 + coordY α β ^ 2 + 112 ^ 2 = 0 ∧
      δ' ^ 3 + δ ^ 3 + coordX α β ^ 3 + coordY α β ^ 3 + 112 ^ 3 = 0 ∧
      (α - 1) ^ 2 * coordX α β + (β - 1) ^ 2 * coordY α β + (-2 - α - β - 1) ^ 2 * 112 = 0 := by
  have h1 : δ + δ' + coordX α β + coordY α β + 112 = 0 := by
    unfold sumδ at hd; unfold coordX coordY
    linear_combination hd
  have h2 : δ ^ 2 + δ' ^ 2 + coordX α β ^ 2 + coordY α β ^ 2 + 112 ^ 2 = 0 := by
    unfold sumδ at hd; unfold prodδ at hdd; unfold coordX coordY
    linear_combination (δ + δ' + 8 * ((11 * α + 12) * β + 4 * (3 * α + 2))) * hd - 2 * hdd + (3698*α^4 + 11868*α^3 + 28706*α^2 + 37488*α + 17696) * hb +
      (-3698*α^3 - 3698*α^2*β - 11868*α^2 - 2924*α*β - 23298*α - 10828*β - 21032) * ha
  have h3 : δ ^ 3 + δ' ^ 3 + coordX α β ^ 3 + coordY α β ^ 3 + 112 ^ 3 = 0 := by
    unfold sumδ at hd; unfold prodδ at hdd; unfold coordX coordY
    linear_combination ((δ + δ') ^ 2 + (δ + δ') * (8 * ((11 * α + 12) * β + 4 * (3 * α + 2))) + (8 * ((11 * α + 12) * β + 4 * (3 * α + 2))) ^ 2 - 3 * (2 * (23 * (155 * α + 388) * β + 92 * (97 * α + 172)))) * hd -
      3 * (δ + δ') * hdd + (488136*α^6 - 488136*α^5*β + 1362240*α^5 - 2099088*α^4*β + 422040*α^4 - 3453768*α^3*β - 1387728*α^3 - 2391264*α^2*β - 3417888*α^2 - 435072*α*β - 7777152*α + 105984*β - 5618688) * hb + (-488136*α^5 - 1362240*α^4 + 736848*α^3*β - 422040*α^3 + 2494344*α^2*β + 2561520*α^2 + 600384*α*β + 3294432*α - 579840*β + 2762496) * ha
  have h4 : (α - 1) ^ 2 * coordX α β + (β - 1) ^ 2 * coordY α β + (-2 - α - β - 1) ^ 2 * 112 = 0 := by
    unfold coordX coordY
    linear_combination (-43*α^3 + 43*α^2*β - 145*α^2 + 25*α*β - 84*α - 4*β + 32) * hb + (43*α^2 - 43*α*β + 93*α + 179*β + 184) * ha
  exact ⟨by linear_combination h1, by linear_combination h2, by linear_combination h3, h4⟩

/-- **Proposition 3.6, the contact.** On the osculating plane at `W₃₄₅` and the quadric
`Σ xₖ² = 0`, the cubic `Σ xₖ³` is `κ (γ x₂ - α x₄)² (112 x₂ - X x₄)` up to the factor
`112 (β - 1)⁶`. -/
theorem cube_on_plane (ha : α ^ 3 + 2 * α ^ 2 + 3 * α + 4 = 0)
    (hb : β ^ 2 + (α + 2) * β + (α ^ 2 + 2 * α + 3) = 0) {u v xx y z : R}
    (h1 : u + v + xx + y + z = 0) (h2 : u ^ 2 + v ^ 2 + xx ^ 2 + y ^ 2 + z ^ 2 = 0)
    (hp : (α - 1) ^ 2 * xx + (β - 1) ^ 2 * y + (-2 - α - β - 1) ^ 2 * z = 0) :
    112 * (β - 1) ^ 6 * (u ^ 3 + v ^ 3 + xx ^ 3 + y ^ 3 + z ^ 3) =
      (60 * α ^ 2 * β + 90 * α ^ 2 + 105 * α * β - 30 * α + 210 * β + 15) * ((-2 - α - β) * xx - α * z) ^ 2 * (112 * xx - coordX α β * z) := by
  unfold coordX
  obtain rfl : u = -(v + xx + y + z) := by linear_combination h1
  linear_combination (-168*β^6*xx - 168*β^6*y - 168*β^6*z + 1008*β^5*xx + 1008*β^5*y + 1008*β^5*z - 2520*β^4*xx - 2520*β^4*y - 2520*β^4*z + 3360*β^3*xx + 3360*β^3*y + 3360*β^3*z - 2520*β^2*xx - 2520*β^2*y - 2520*β^2*z + 1008*β*xx + 1008*β*y + 1008*β*z - 168*xx - 168*y - 168*z) * h2 + (336*α^4*xx^2 + 672*α^4*xx*z + 336*α^4*z^2 + 1344*α^3*β*xx*z + 1344*α^3*β*z^2 - 1344*α^3*xx^2 + 2688*α^3*xx*z + 4032*α^3*z^2 - 336*α^2*β^2*xx^2 - 336*α^2*β^2*xx*y - 336*α^2*β^2*y*z + 1680*α^2*β^2*z^2 + 672*α^2*β*xx^2 + 672*α^2*β*xx*y + 2688*α^2*β*xx*z + 672*α^2*β*y*z + 12768*α^2*β*z^2 + 1680*α^2*xx^2 - 336*α^2*xx*y - 2016*α^2*xx*z - 336*α^2*y*z + 17808*α^2*z^2 - 672*α*β^3*xx*z - 672*α*β^3*y*z + 672*α*β^3*z^2 + 672*α*β^2*xx^2 + 672*α*β^2*xx*y - 1344*α*β^2*xx*z - 672*α*β^2*y*z + 11424*α*β^2*z^2 - 1344*α*β*xx^2 - 1344*α*β*xx*y - 4704*α*β*xx*z + 3360*α*β*y*z + 39648*α*β*z^2 - 672*α*xx^2 + 672*α*xx*y - 9408*α*xx*z - 2016*α*y*z + 34272*α*z^2 + 336*β^4*xx^2 + 336*β^4*xx*y + 336*β^4*y^2 + 336*β^4*z^2 - 1344*β^3*xx^2 - 1344*β^3*xx*y - 2688*β^3*xx*z - 1344*β^3*y^2 - 2688*β^3*y*z + 1344*β^3*z^2 + 1680*β^2*xx^2 + 1680*β^2*xx*y + 3024*β^2*xx*z + 2016*β^2*y^2 + 2688*β^2*y*z + 20832*β^2*z^2 - 672*β*xx^2 - 672*β*xx*y + 7392*β*xx*z - 1344*β*y^2 + 2688*β*y*z + 38976*β*z^2 + 336*xx^2 + 3024*xx*z + 336*y^2 - 2688*y*z + 24528*z^2) * hp +
    (2580*α^6*xx^2*z - 2580*α^6*z^3 - 2580*α^5*β*xx^2*z - 5160*α^5*β*xx*z^2 + 9465*α^5*xx^2*z - 13980*α^5*xx*z^2 - 11295*α^5*z^3 - 2580*α^4*β^2*xx^2*z - 23445*α^4*β*xx^2*z - 22590*α^4*β*xx*z^2 + 15249*α^4*xx^2*z - 45000*α^4*xx*z^2 - 27087*α^4*z^3 - 11295*α^3*β^2*xx^2*z + 672*α^3*β*xx^3 - 68481*α^3*β*xx^2*z - 54846*α^3*β*xx*z^2 - 2016*α^3*β*z^3 - 14112*α^3*xx^3 + 17550*α^3*xx^2*z - 90054*α^3*xx*z^2 - 45486*α^3*z^3 - 336*α^2*β^2*xx^3 - 25743*α^2*β^2*xx^2*z + 336*α^2*β^2*xx*z^2 - 2016*α^2*β^2*z^3 - 4704*α^2*β*xx^3 - 117471*α^2*β*xx^2*z - 71484*α^2*β*xx*z^2 - 26880*α^2*β*z^3 - 42000*α^2*xx^3 + 21048*α^2*xx^2*z - 80862*α^2*xx*z^2 - 88536*α^2*z^3 - 336*α*β^3*xx^3 - 672*α*β^3*xx^2*z + 336*α*β^3*xx*z^2 - 1344*α*β^3*z^3 + 3360*α*β^2*xx^3 - 29358*α*β^2*xx^2*z + 10080*α*β^2*xx*z^2 - 12096*α*β^2*z^3 - 23856*α*β*xx^3 - 133251*α*β*xx^2*z - 45696*α*β*xx*z^2 - 108864*α*β*z^3 - 29568*α*xx^3 + 31140*α*xx^2*z + 3960*α*xx*z^2 - 157248*α*z^3 + 336*β^4*xx^3 + 336*β^4*xx*z^2 - 2688*β^3*xx^3 - 2688*β^3*xx^2*z - 5376*β^3*z^3 + 9072*β^2*xx^3 - 5544*β^2*xx^2*z + 16800*β^2*xx*z^2 - 16128*β^2*z^3 - 38976*β*xx^3 - 77652*β*xx^2*z - 43008*β*xx*z^2 - 134400*β*z^3 - 41664*xx^3 + 11328*xx^2*z - 54768*xx*z^2 - 123648*z^3) * hb + (-2580*α^5*xx^2*z + 2580*α^5*z^3 + 5160*α^4*β*xx*z^2 + 2580*α^4*β*z^3 - 9465*α^4*xx^2*z + 13980*α^4*xx*z^2 + 11295*α^4*z^3 + 6990*α^3*β*xx^2*z + 22590*α^3*β*xx*z^2 + 4305*α^3*β*z^3 - 336*α^3*xx^3 - 20937*α^3*xx^2*z + 34632*α^3*xx*z^2 + 22071*α^3*z^3 - 672*α^2*β*xx^3 + 14796*α^2*β*xx^2*z + 44814*α^2*β*xx*z^2 + 12507*α^2*β*z^3 + 16800*α^2*xx^3 - 24750*α^2*xx^2*z + 65670*α^2*xx*z^2 + 30990*α^2*z^3 + 11424*α*β*xx^3 + 33843*α*β*xx^2*z + 49212*α*β*xx*z^2 + 18816*α*β*z^3 + 22848*α*xx^3 - 17904*α*xx^2*z + 22374*α*xx*z^2 + 37632*α*z^3 + 24528*β*xx^3 + 31851*β*xx^2*z + 28224*β*xx*z^2 + 37632*β*z^3 + 29568*xx^3 - 11124*xx^2*z + 28224*xx*z^2 + 37632*z^3) * ha

end BringOsculatingPlane
