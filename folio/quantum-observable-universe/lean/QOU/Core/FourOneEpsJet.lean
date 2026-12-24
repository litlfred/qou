/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.AllOrdersSaddleAndGenericKnotCuts
import Mathlib.Data.Rat.Defs
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.Factorial.DoubleFactorial

/-!
# The 4₁ ε-jet as an algebraic algorithm over `ℚ(√3)`, and the trivial-connection series

The Kashaev invariant `⟨4₁⟩_N = Σ_{k<N} ∏_{j≤k} 4 sin²(πj/N)` has the perturbative expansion
(Garoufalidis–Zagier; cf. `QOU.Core.AllOrdersSaddleAndGenericKnotCuts`)

  `⟨4₁⟩_N ≍ 3^{−1/4} N^{3/2} e^{N·Vol/2π} · Φ₁(h) + Φ₀(h)`,   `h = 2π/N`.

This file computes both series **by an algorithm**, by structural recursion over `ℚ × ℚ`
(`a + b√3`), with no `ℝ`, no limit and no AJ recursion (the AJ/WKB recursion degenerates at the
Kashaev point `x = q^N = 1`). The archimedean step (that the series describe `⟨4₁⟩_N`) is not
here; see `QOU.Transcendental.BraidKnotOctonion.KashaevEpsJetCut`.

**The algorithm for `Φ₁` (`epsJetList`).** Put `g(x) = 2 log(2 sin πx)` and `c = cot πx`.

1. Every derivative is `g^{(j)} = 2 π^j P_j(c)` with `P₁ = c`, `P_{j+1} = −(1 + c²) P_j′`
   (`cotPoly`). At the saddle `x₀ = 5/6`, `c = −√3` (`gSad`); at `x = 1/2`, `c = 0` (`gMid`).
2. Euler–Maclaurin writes `Σ_{j≤k} g(j/N) = C(N) + F(k/N)` with
   `F(x) = N∫₀ˣ g + g(x)/2 + Σ_m B_{2m}/(2m)! N^{1−2m} g^{(2m−1)}(x)`. The `k`-free constant is
   fixed by the reflection identity `S(k) + S(N−1−k) = 2 log N` at the midpoint:
   `C(N) = log N − F(1/2 − 1/2N)` (the `log 2` pieces cancel).
3. With `k = 5N/6 + w·√(N/π)`, the exponent minus its Gaussian part is a power series in
   `t = √(π/N)` with polynomial coefficients in `w` (`sCoeff`); `expSlices` exponentiates it by
   `n E_n = Σ k S_k E_{n−k}`; Gaussian moments of `e^{−√3 w²}` are `(2i−1)!!·(2√3)^{−i}`
   (`moment`). The `π`s cancel and `aₙ` is the coefficient of `hⁿ`.

**Results.**
* `epsJetList_six`: `a₀ … a₆`; `a₁ = 11√3/216 = 11/(72√3)`, `a₂ = 697/31104`, matching the
  published Garoufalidis–Zagier values through `a₄`.
* `omegaJetList_eq_table`: the log-jet `ω_k/π^k = 2^k [hᵏ] log Φ₁` equals the table
  `omega41Quad k` for `k = 1..8`. The table in `AllOrdersSaddleAndGenericKnotCuts` was entered by
  hand; this theorem derives it.
* `trivialSeriesList_five`: the trivial-connection series
  `Φ₀(h) = Σ_k ∏_{j≤k} (2 − 2 cos jh) = 1 + h² + 47/12 h⁴ + 12361/360 h⁶ + …` (the Habiro
  series of `4₁` expanded at `q = e^{ih}`; each term is `O(h^{2k})`, so the expansion is a
  well-defined formal power series over `ℚ`). Optimal truncation of `Φ₁` alone leaves an `O(1)`
  error; `Φ₀` is that error.

Large-order data (not used in any proof; probe `computations/probes/fourone_eps_jet/`):
`aₙ (2·Vol)ⁿ/Γ(n) → 3/(2π)`, i.e. Borel radius `2·Vol` and Stokes constant `3`, as in
Garoufalidis–Gu–Mariño (arXiv:2007.10190).

-- Ref: [garoufalidis-zagier2021] S. Garoufalidis, D. Zagier, Knots, perturbative series and quantum modularity, arXiv:2111.06645.
-- Ref: [garoufalidis-gu-marino2020] S. Garoufalidis, J. Gu, M. Mariño, The resurgent structure of quantum knot invariants, arXiv:2007.10190.
-- Ref: [dimofte-garoufalidis-2013] Dimofte & Garoufalidis, Geom. Topol. 17 (2013) 1253-1315.
-/

set_option autoImplicit false

namespace QOU.Core.FourOneEpsJet


/-- `a + b√3` as a pair. -/
abbrev Q3 := ℚ × ℚ

def q3mul (x y : Q3) : Q3 := (x.1 * y.1 + 3 * x.2 * y.2, x.1 * y.2 + x.2 * y.1)
def q3add (x y : Q3) : Q3 := (x.1 + y.1, x.2 + y.2)
def q3smul (c : ℚ) (x : Q3) : Q3 := (c * x.1, c * x.2)
def q3pow (x : Q3) : ℕ → Q3
  | 0 => (1, 0)
  | n + 1 => q3mul x (q3pow x n)

def derivList (p : List ℚ) : List ℚ :=
  ((List.range p.length).zipWith (fun (k : ℕ) (a : ℚ) => (k : ℚ) * a) p).drop 1

def polyStep (p : List ℚ) : List ℚ :=
  let d := derivList p
  List.zipWith (fun x y => -(x + y)) (d ++ [0, 0]) ([0, 0] ++ d)

/-- `P_j` with `g^{(j)}(x) = 2 π^j P_j(cot πx)` for `g = 2 log(2 sin πx)`, `j ≥ 1`. -/
def cotPoly : ℕ → List ℚ
  | 0 => []
  | n + 1 => Nat.rec [0, 1] (fun _ p => polyStep p) n

def evalSaddle (p : List ℚ) : Q3 :=
  p.foldr (fun a acc => q3add (a, 0) (q3mul (0, -1) acc)) (0, 0)

/-- `g^{(j)}(5/6)/π^j ∈ ℤ[√3]` (zero at `j = 0`: the saddle). -/
def gSad (j : ℕ) : Q3 := q3smul 2 (evalSaddle (cotPoly j))
/-- `g^{(j)}(1/2)/π^j ∈ ℤ` for `j ≥ 1`. -/
def gMid (j : ℕ) : ℚ := 2 * (cotPoly j).headD 0

/-- Bernoulli numbers by the standard recursion (structural). -/
def bernList : ℕ → List ℚ
  | 0 => [1]
  | n + 1 =>
    let L := bernList n
    let m := n + 1
    L ++ [-(1 / (m + 1 : ℚ)) * ((List.range m).zipWith
      (fun k b => (Nat.choose (m + 1) k : ℚ) * b) L).sum]
def bern (n : ℕ) : ℚ := (bernList n).getD n 0

def fac (n : ℕ) : ℚ := (Nat.factorial n : ℚ)

/-- Coefficient of `t^tp w^wp` in the non-Gaussian part of the exponent. -/
def sCoeff (tp wp : ℕ) : Q3 :=
  let A : Q3 := if wp = tp + 2 ∧ 1 ≤ tp then q3smul (1 / fac (tp + 2)) (gSad (tp + 1)) else (0, 0)
  let B : Q3 := if wp = tp ∧ 1 ≤ tp then q3smul (1 / (2 * fac tp)) (gSad tp) else (0, 0)
  let C : Q3 := ((List.range (tp + 1)).filter (fun m => 1 ≤ m ∧ 4 * m - 2 + wp = tp)).foldr
      (fun m acc => q3add acc (q3smul (bern (2 * m) / (fac (2 * m) * fac wp)) (gSad (2 * m - 1 + wp))))
      (0, 0)
  let D : ℚ := if wp = 0 ∧ tp % 2 = 0 then
      let j := tp / 2
      (if 1 ≤ j then -(gMid (j) * (-1 / 2 : ℚ) ^ (j + 1) / fac (j + 1)) else 0)
      + (if 1 ≤ j then -(gMid j * (-1 / 2 : ℚ) ^ j / (2 * fac j)) else 0)
      + ((List.range (tp + 1)).filter (fun m => 1 ≤ m ∧ 2 * (2 * m - 1) ≤ tp)).foldr
          (fun m acc => let i := (tp - 2 * (2 * m - 1)) / 2
            acc - gMid (2 * m - 1 + i) * bern (2 * m) / fac (2 * m) * (-1 / 2 : ℚ) ^ i / fac i) 0
    else 0
  q3add (q3add A B) (q3add C (D, 0))

/-- `t`-graded slice of the exponent as a polynomial in `w` (dense, length `tp + 3`). -/
def sSlice (tp : ℕ) : List Q3 := (List.range (tp + 3)).map (sCoeff tp)

def polyAdd : List Q3 → List Q3 → List Q3
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => q3add a b :: polyAdd p q

def polyMul (p q : List Q3) : List Q3 :=
  p.zipIdx.foldr (fun (a, i) acc =>
    polyAdd acc (List.replicate i (0, 0) ++ q.map (q3mul a))) []

/-- Slices `E_0, …, E_n` of `exp(S)`, by `n E_n = Σ_{k=1}^n k S_k E_{n−k}`. -/
def expSlices : ℕ → List (List Q3)
  | 0 => [[(1, 0)]]
  | n + 1 =>
    let Es := expSlices n
    let m := n + 1
    let acc := (List.range m).foldr (fun i acc =>
        -- k = m - i, E_i
        polyAdd acc ((Es.getD i []).map id |> polyMul ((sSlice (m - i)).map (q3smul ((m - i : ℕ) : ℚ))))) []
    Es ++ [acc.map (q3smul (1 / (m : ℚ)))]

/-- Gaussian moment `∫ w^{2i} e^{−√3 w²} / ∫ e^{−√3 w²} = (2i−1)!! (2√3)^{−i}`. -/
def moment (k : ℕ) : Q3 :=
  if k % 2 = 1 then (0, 0) else
    q3smul ((Nat.doubleFactorial (k - 1) : ℚ)) (q3pow (0, 1 / 6) (k / 2))

/-- The ε-jet coefficient `a_n` of `Φ₁(h) = Σ aₙ hⁿ`, `h = 2π/N`. -/
def epsJet (n : ℕ) : Q3 :=
  let E := (expSlices (2 * n)).getD (2 * n) []
  q3smul (1 / 2 ^ n) (E.zipIdx.foldr (fun (c, k) acc => q3add acc (q3mul c (moment k))) (0, 0))

/-- `a_0, …, a_n` from one table of exponential slices. -/
def epsJetList (n : ℕ) : List Q3 :=
  let E := expSlices (2 * n)
  (List.range (n + 1)).map fun j =>
    q3smul (1 / 2 ^ j) ((E.getD (2 * j) []).zipIdx.foldr
      (fun (c, k) acc => q3add acc (q3mul c (moment k))) (0, 0))

/-- Coefficients `L_1, …, L_n` of `log Φ₁`, by `n L_n = n a_n − Σ_{k=1}^{n−1} k L_k a_{n−k}`. -/
def logJetAux (a : List Q3) : ℕ → List Q3
  | 0 => [(0, 0)]
  | n + 1 =>
    let Ls := logJetAux a n
    let m := n + 1
    let s := (List.range m).foldr (fun (k : ℕ) acc =>
      if k = 0 then acc else
        q3add acc (q3smul (k : ℚ) (q3mul (Ls.getD k (0, 0)) (a.getD (m - k) (0, 0))))) (0, 0)
    Ls ++ [q3smul (1 / (m : ℚ)) (q3add (q3smul (m : ℚ) (a.getD m (0, 0))) (q3smul (-1) s))]

def logJetList (n : ℕ) : List Q3 := logJetAux (epsJetList n) n

/-- `ω_k/π^k = 2^k L_k` for `k ≤ n` (the `1/N` log-jet, since `h = 2π/N`). All of `ω_1/π, …, ω_n/π^n` at once. -/
def omegaJetList (n : ℕ) : List Q3 :=
  let L := logJetList n
  (List.range (n + 1)).map fun k => q3smul (2 ^ k) (L.getD k (0, 0))


/-! ## The trivial-connection series `Φ₀` -/

/-- `2 − 2 cos(j h) = Σ_{r≥1} 2(−1)^{r+1} j^{2r} u^r/(2r)!` in `u = h²`, truncated at `u^M`. -/
def twoSubTwoCos (M j : ℕ) : List ℚ :=
  (List.range (M + 1)).map fun r =>
    if r = 0 then 0 else 2 * (-1) ^ (r + 1) * ((j : ℚ) ^ (2 * r)) / fac (2 * r)

def truncMul (M : ℕ) (p q : List ℚ) : List ℚ :=
  (List.range (M + 1)).map fun n =>
    ((List.range (n + 1)).map fun i => p.getD i 0 * q.getD (n - i) 0).sum

/-- Products `∏_{j≤k} (2 − 2 cos jh)`, `k = 0..M`, truncated at `u^M`. -/
def trivialTerms (M : ℕ) : ℕ → List ℚ
  | 0 => (List.range (M + 1)).map fun n => if n = 0 then 1 else 0
  | k + 1 => truncMul M (trivialTerms M k) (twoSubTwoCos M (k + 1))

/-- Coefficients `b₀ … b_M` of `Φ₀(h) = Σ b_m h^{2m}`. Terms with `k > M` start at `u^{k}` and
do not contribute. -/
def trivialSeriesList (M : ℕ) : List ℚ :=
  (List.range (M + 1)).map fun n =>
    ((List.range (M + 1)).map fun k => (trivialTerms M k).getD n 0).sum

end QOU.Core.FourOneEpsJet

namespace QOU.Core.FourOneEpsJet

open QOU.Core.AllOrdersSaddleAndGenericKnotCuts

/-- **The saddle is exact.** At `x₀ = 5/6` the cotangent is `c = −√3`, and
`csc² = 1 + c² = 4`, so `4 sin²(πx₀) = 1`: the critical equation `g(x₀) = 2 log(2 sin πx₀) = 0`
holds in closed form (`(−√3)² = 3` in `ℚ(√3)`). The ε-jet is expanded at this exact point. -/
theorem saddle_cscSq_eq_four :
    q3add (1, 0) (q3mul ((0 : ℚ), (-1 : ℚ)) ((0 : ℚ), (-1 : ℚ))) = ((4 : ℚ), (0 : ℚ)) := by
  decide +kernel

/-- **The ε-jet, orders 0–6.** -/
theorem epsJetList_six :
    epsJetList 6 = [(1, 0), (0, 11 / 216), (697 / 31104, 0), (0, 724351 / 100776960),
      (278392949 / 29023764480, 0), (0, 244284791741 / 43883931893760),
      (1140363907117019 / 94789292890521600, 0)] := by
  decide +kernel

/-- **The hand-entered `ω₁ … ω₈` table is derived.** The log-jet of the algorithm equals
`omega41Quad k` for `k = 1..8`. -/
theorem omegaJetList_eq_table :
    omegaJetList 8 = (List.range 9).map fun k =>
      if k = 0 then ((0 : ℚ), (0 : ℚ)) else ((omega41Quad k).rat, (omega41Quad k).irrat) := by
  decide +kernel

/-- **The trivial-connection series, orders 0–5.** -/
theorem trivialSeriesList_five :
    trivialSeriesList 5 = [1, 1, 47 / 12, 12361 / 360, 10771487 / 20160,
      23554574521 / 1814400] := by
  decide +kernel

end QOU.Core.FourOneEpsJet
