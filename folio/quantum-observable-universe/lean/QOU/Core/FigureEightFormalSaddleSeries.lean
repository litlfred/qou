/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.Order.Field.Rat

/-!
# The `4₁` saddle series for every order, defined from rational data

Owner, 2026-12-07: "Can you lean proof?" This file turns the table `z₁ … z₉`
(`GaroufalidisZagierTorsionDenominators.z41`, entered by hand) into a **definition for every
`k`**, built only from

* the tan series, from `T′ = 1 + T²` (rational coefficients);
* arithmetic in `ℚ(√3)`, carried as pairs `a + b√3`;
* Bernoulli numbers over factorials `B_n/n!`, as the Todd series `x/(e^x − 1)`;
* the Gaussian moments `⟨y^{2n}⟩ = (2n − 1)!! / (2√3)^n`.

No `π`, no limit, no measured value. The specification and the exact cross-check to
`k = 24` are `computations/probes/formal_41_series/blueprint.py`.

## The construction

Write `x = 5/6 + v/π` for the position in the Kashaev sum, `λ = N/π`, `v = y ε`, `λ = ε⁻²`.
Then `G(v) = 2 log(2 cos(v + π/3))` has `G′ = −2(√3 + T)/(1 − √3 T)`, `T = tan v`, and the
log of the summand, after Euler–Maclaurin and with the Gaussian part `−√3 y²` removed, is
`Σ_{m ≥ 1} p_m(y) ε^m` with

    p_m(y) = Σ_j [ G_{j−1}/j · y^j  (j = m + 2, j ≥ 3)
                 + ½ G_j y^j          (j = m)
                 + Σ_r b_{2r} (G^{(2r−1)})_j y^j  (j = m − 4r + 2) ],   b_n = B_n/n!.

`e = exp(Σ p_m ε^m)` by `e_n = (1/n) Σ_{m=1}^{n} m p_m e_{n−m}`; then `Z_k = ⟨e_{2k}⟩` and
`D_k = Z_k (√3/2)^k` (`unloggedAt`).

## Results

* `unloggedAt_one` … `unloggedAt_six`: the definition gives `D_1 … D_6` of the repo table
  (`11/72`, `697/10368`, …, `1140363907117019/3510714551500800`), with zero `√3` part,
  checked by the kernel (`decide +kernel`; `k = 6` takes about 1.5 minutes). These are the
  coefficients whose OEIS form `A301732/A301733` is proved in
  `GaroufalidisZagierTorsionDenominators`.

What this file does not do: `k ≥ 7` by kernel computation (`#eval` and the script agree through `k = 9`, and the script reaches `k = 24`), and
anything about the large-order law, which is archimedean.
-/

set_option autoImplicit false

namespace QOU.Core.FigureEightFormalSaddleSeries

/-- `a + b√3` with `a b : ℚ`. -/
structure Q3 where
  a : ℚ
  b : ℚ
deriving DecidableEq, Repr

namespace Q3
def zero : Q3 := ⟨0, 0⟩
def one : Q3 := ⟨1, 0⟩
def ofRat (r : ℚ) : Q3 := ⟨r, 0⟩
def add (x y : Q3) : Q3 := ⟨x.a + y.a, x.b + y.b⟩
def neg (x : Q3) : Q3 := ⟨-x.a, -x.b⟩
def mul (x y : Q3) : Q3 := ⟨x.a * y.a + 3 * (x.b * y.b), x.a * y.b + x.b * y.a⟩
def smul (r : ℚ) (x : Q3) : Q3 := ⟨r * x.a, r * x.b⟩
/-- Inverse of `a + b√3`: `(a − b√3)/(a² − 3b²)`. -/
def inv (x : Q3) : Q3 := ⟨x.a / (x.a * x.a - 3 * (x.b * x.b)), -x.b / (x.a * x.a - 3 * (x.b * x.b))⟩
end Q3

open Q3

/-- Coefficient `i` of a list, `0` past its end. -/
def at' (l : List Q3) (i : ℕ) : Q3 := l.getD i zero

/-- Sum of a list. -/
def lsum (l : List Q3) : Q3 := l.foldr add zero

/-- Truncated product of two series, first `n` coefficients. -/
def smulSeries (n : ℕ) (f g : List Q3) : List Q3 :=
  (List.range n).map fun k => lsum ((List.range (k + 1)).map fun i => mul (at' f i) (at' g (k - i)))

/-- Polynomial product (full length). -/
def pmul (f g : List Q3) : List Q3 :=
  if f.length = 0 ∨ g.length = 0 then [] else smulSeries (f.length + g.length - 1) f g

/-- Polynomial sum. -/
def padd (f g : List Q3) : List Q3 :=
  (List.range (max f.length g.length)).map fun i => add (at' f i) (at' g i)

/-- Tan coefficients `T_0 … T_{n−1}` from `T′ = 1 + T²`. -/
def tanCoeffs : ℕ → List Q3
  | 0 => []
  | n + 1 =>
    let T := tanCoeffs n
    let sq := smulSeries n T T
    T ++ [if n = 0 then zero else smul (1 / (n : ℚ)) (add (if n = 1 then one else zero) (at' sq (n - 1)))]

/-- Series inverse of `f` (first `n` coefficients), `f₀` invertible. -/
def sinv (n : ℕ) (f : List Q3) : List Q3 :=
  (List.range n).foldl (fun g k =>
    if k = 0 then [inv (at' f 0)]
    else g ++ [neg (mul (at' g 0) (lsum ((List.range k).map fun i => mul (at' f (i + 1)) (at' g (k - 1 - i)))))]) []

/-- `G′ = −2(√3 + T)/(1 − √3 T)`, first `n` coefficients. -/
def gPrime (n : ℕ) : List Q3 :=
  let T := tanCoeffs n
  let num := (List.range n).map fun i => smul (-2) (add (if i = 0 then ⟨0, 1⟩ else zero) (at' T i))
  let den := (List.range n).map fun i => add (if i = 0 then one else zero) (neg (mul ⟨0, 1⟩ (at' T i)))
  smulSeries n num (sinv n den)

/-- `G`, first `n` coefficients, `G(0) = 0`. -/
def gCoeffs (n : ℕ) : List Q3 :=
  let Gp := gPrime n
  (List.range n).map fun (j : ℕ) => if j = 0 then zero else smul (1 / ((j : ℕ) : ℚ)) (at' Gp (j - 1))

/-- `r`-th derivative of a series. -/
def derivN : ℕ → List Q3 → List Q3
  | 0, f => f
  | r + 1, f => derivN r ((List.range (f.length - 1)).map fun i => smul ((i + 1 : ℕ) : ℚ) (at' f (i + 1)))

/-- Coefficients of `(e^x − 1)/x = Σ x^n/(n + 1)!`, built by `c_n = c_{n−1}/(n + 1)`. -/
def expShiftCoeffs : ℕ → List Q3
  | 0 => []
  | n + 1 =>
    let c := expShiftCoeffs n
    c ++ [if n = 0 then one else smul (1 / ((n + 1 : ℕ) : ℚ)) (at' c (n - 1))]

/-- The Todd series `x/(e^x − 1) = Σ b_n x^n`, so `b_n = B_n/n!` (`B_1 = −1/2`), as the
series inverse of `(e^x − 1)/x`; first `n` coefficients. -/
def toddCoeffs (n : ℕ) : List Q3 := sinv n (expShiftCoeffs n)

/-- `p_m(y)` as a coefficient list in `y`, for `1 ≤ m ≤ 2K`. -/
def pTerm (K m : ℕ) : List Q3 :=
  let M := 2 * K + 4
  let G := gCoeffs M
  let B := toddCoeffs (2 * K + 2)
  let cubic : List Q3 := (List.range (m + 3)).map fun (j : ℕ) =>
    if j = m + 2 ∧ 3 ≤ j then smul (1 / ((j : ℕ) : ℚ)) (at' G (j - 1)) else zero
  let half : List Q3 := (List.range (m + 1)).map fun (j : ℕ) => if j = m then smul (1 / 2) (at' G j) else zero
  let bern : List Q3 := (List.range (m + 1)).map fun (j : ℕ) =>
    lsum ((List.range (K + 1)).map fun r =>
      if 1 ≤ r ∧ 4 * r ≤ m + 2 ∧ j + 4 * r = m + 2 then
        mul (at' B (2 * r)) (at' (derivN (2 * r - 1) G) j)
      else zero)
  padd cubic (padd half bern)

/-- `e_0 … e_n` with `e = exp(Σ p_m ε^m)`: `e_n = (1/n) Σ_{m=1}^{n} m p_m e_{n−m}`. -/
def expCoeffs (K : ℕ) : ℕ → List (List Q3)
  | 0 => [[one]]
  | n + 1 =>
    let E := expCoeffs K n
    let next := (List.range (n + 1)).foldl (fun acc i =>
      let m := i + 1
      padd acc ((pmul (pTerm K m) (E.getD (n + 1 - m) [])).map (smul ((m : ℚ) / ((n + 1 : ℕ) : ℚ))))) []
    E ++ [next]

/-- Gaussian moment `⟨y^d⟩ = (d − 1)!!/(2√3)^{d/2}` for even `d`, `0` for odd `d`. -/
def gaussMoment (d : ℕ) : Q3 :=
  if d % 2 = 1 then zero else
    let n := d / 2
    let df : ℚ := (List.range n).foldl (fun acc i => acc * ((2 * i + 1 : ℕ) : ℚ)) 1
    (List.range n).foldl (fun acc _ => mul acc (inv ⟨0, 2⟩)) (ofRat df)

/-- `Z_k = ⟨e_{2k}⟩`. -/
def zAt (k : ℕ) : Q3 :=
  let e := (expCoeffs k (2 * k)).getD (2 * k) []
  lsum ((List.range e.length).map fun d => mul (at' e d) (gaussMoment d))

/-- `D_k = Z_k (√3/2)^k`, the coefficient of `x^k`, `x = 2π/(√3 N)`. -/
def unloggedAt (k : ℕ) : Q3 :=
  (List.range k).foldl (fun acc _ => mul acc ⟨0, 1 / 2⟩) (zAt k)

/-- `D_1` from the definition, checked by the kernel. -/
theorem unloggedAt_one : unloggedAt 1 = ⟨11/72, 0⟩ := by decide +kernel

/-- `D_2` from the definition, checked by the kernel. -/
theorem unloggedAt_two : unloggedAt 2 = ⟨697/10368, 0⟩ := by decide +kernel

/-- `D_3` from the definition, checked by the kernel. -/
theorem unloggedAt_three : unloggedAt 3 = ⟨724351/11197440, 0⟩ := by decide +kernel

/-- `D_4` from the definition, checked by the kernel. -/
theorem unloggedAt_four : unloggedAt 4 = ⟨278392949/3224862720, 0⟩ := by decide +kernel

/-- `D_5` from the definition, checked by the kernel. -/
theorem unloggedAt_five : unloggedAt 5 = ⟨244284791741/1625330810880, 0⟩ := by decide +kernel

/-- `D_6` from the definition, checked by the kernel. -/
theorem unloggedAt_six : unloggedAt 6 = ⟨1140363907117019/3510714551500800, 0⟩ := by decide +kernel

end QOU.Core.FigureEightFormalSaddleSeries
