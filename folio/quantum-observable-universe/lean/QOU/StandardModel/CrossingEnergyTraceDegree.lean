import Mathlib.Data.Int.Basic
import Mathlib.Data.List.Basic

/-!
# The sinh channel of the crossing energy from the Ocneanu trace

`CrossingEnergyWordDependence.lean` proves that the crossing energy
`𝔈 = (p − m) cosh λ + (p + m) sinh λ` changes by `h = q − q⁻¹` under every cancelling pair, so
its `p + m` channel depends on the written word. The owner adopted (2026-12-13) the replacement

  `d(β) = max deg_z P(β̂) + n − 1`,

where `P` is the HOMFLY polynomial of the closure, i.e. the normalised Ocneanu trace on the Hecke
algebra `T² = zT + 1`, `T = aσ`, with `z` in the role of `h = 2 sinh λ`. By Morton–Franks–Williams
`d ≤ p + m` for every word (`morton1986`, `franks1987`), with equality on homogeneous words.

This file computes `P` exactly for words on two and three strands and checks, by finite exact
computation in `ℤ[a^±, z^±]`:

* `d = p + m` on every particle word of N26/N5: the meson and lepton ladder `σ₀^{2g}`
  (`g = 1, 2, 3`), the electron words `σ₀²` and `σ₀σ₁σ₀`, and the Borromean core `(σ₀σ₁⁻¹)³`;
* `d` is unchanged by inserting a cancelling pair and by conjugation, while `p + m` grows;
* `d < p + m` on two non-homogeneous words.

The arithmetic is a plain list model of Laurent polynomials, so every statement is decided by the
kernel (`decide`). The general homogeneous equality is the cited theorem; it is not proved here.

## Conventions
* A Laurent monomial `c · a^i z^j` is the triple `(i, j, c)`; a polynomial is a list of them, and
  equal monomials are summed only when the coefficient of a key is read (`coeffAt`).
* `δ = (a − a⁻¹)/z`, `F(1_n) = δ^{n−1}`, `F(x T_{n−1} y) = a F(x y)`.
* A letter is `(i, true)` for `σ_i` and `(i, false)` for `σ_i⁻¹`, with `T_i⁻¹ = T_i − z`.
-/

namespace QOU.StandardModel.CrossingEnergyTraceDegree

set_option maxRecDepth 100000

/-- A Laurent polynomial in `a, z` over `ℤ`, as an unnormalised list of `(aExp, zExp, coeff)`. -/
abbrev LP := List (Int × Int × Int)

def LP.add (p r : LP) : LP := p ++ r

/-- Multiply by the monomial `c · a^i z^j`. -/
def LP.monMul (i j c : Int) (p : LP) : LP := p.map fun t => (t.1 + i, t.2.1 + j, t.2.2 * c)

def LP.mul (p r : LP) : LP := p.flatMap fun t => LP.monMul t.1 t.2.1 t.2.2 r

/-- The coefficient of `a^i z^j`, summing repeated keys. -/
def coeffAt (p : LP) (i j : Int) : Int :=
  (p.map fun t => if t.1 = i ∧ t.2.1 = j then t.2.2 else 0).sum

/-- The largest `z`-exponent whose total coefficient (at some `a`-exponent) is nonzero. -/
def zdeg (p : LP) : Option Int :=
  (p.filter fun t => coeffAt p t.1 t.2.1 ≠ 0).foldl
    (fun acc t => match acc with
      | none => some t.2.1
      | some m => some (max m t.2.1)) none

/-- `δ = a z⁻¹ − a⁻¹ z⁻¹`. -/
def delta : LP := [(1, -1, 1), (-1, -1, -1)]

/-! ### Two strands: basis `1, T₀` -/

/-- An element `c₀ · 1 + c₁ · T₀` of `H₂`. -/
structure H2 where
  e : LP
  s : LP

def H2.mulT (x : H2) : H2 := ⟨x.s, x.e ++ LP.monMul 0 1 1 x.s⟩

def H2.mulTinv (x : H2) : H2 :=
  let y := x.mulT
  ⟨y.e ++ LP.monMul 0 1 (-1) x.e, y.s ++ LP.monMul 0 1 (-1) x.s⟩

def H2.ofWord : List Bool → H2
  | [] => ⟨[(0, 0, 1)], []⟩
  | b :: w => let x := H2.ofWord w
              if b then x.mulT else x.mulTinv

/-- The Ocneanu trace on `H₂`: `F(1) = δ`, `F(T₀) = a`. -/
def H2.trace (x : H2) : LP := LP.mul x.e delta ++ LP.monMul 1 0 1 x.s

/-! ### Three strands: basis `1, T₀, T₁, T₀T₁, T₁T₀, T₀T₁T₀` -/

structure H3 where
  e : LP
  s0 : LP
  s1 : LP
  s01 : LP
  s10 : LP
  s010 : LP

/-- Right multiplication by `T₀`. -/
def H3.mulT0 (x : H3) : H3 :=
  { e := x.s0
    s0 := x.e ++ LP.monMul 0 1 1 x.s0
    s1 := x.s10
    s01 := x.s010
    s10 := x.s1 ++ LP.monMul 0 1 1 x.s10
    s010 := x.s01 ++ LP.monMul 0 1 1 x.s010 }

/-- Right multiplication by `T₁` (using `T₀T₁T₀ = T₁T₀T₁`). -/
def H3.mulT1 (x : H3) : H3 :=
  { e := x.s1
    s0 := x.s01
    s1 := x.e ++ LP.monMul 0 1 1 x.s1
    s01 := x.s0 ++ LP.monMul 0 1 1 x.s01
    s10 := x.s010
    s010 := x.s10 ++ LP.monMul 0 1 1 x.s010 }

def H3.subZ (y x : H3) : H3 :=
  { e := y.e ++ LP.monMul 0 1 (-1) x.e
    s0 := y.s0 ++ LP.monMul 0 1 (-1) x.s0
    s1 := y.s1 ++ LP.monMul 0 1 (-1) x.s1
    s01 := y.s01 ++ LP.monMul 0 1 (-1) x.s01
    s10 := y.s10 ++ LP.monMul 0 1 (-1) x.s10
    s010 := y.s010 ++ LP.monMul 0 1 (-1) x.s010 }

def H3.mulLetter (x : H3) : Nat × Bool → H3
  | (0, true) => x.mulT0
  | (0, false) => H3.subZ x.mulT0 x
  | (_, true) => x.mulT1
  | (_, false) => H3.subZ x.mulT1 x

/-- The word `w₁ ⋯ w_k`, multiplied left to right. -/
def H3.ofWord (w : List (Nat × Bool)) : H3 :=
  w.foldl H3.mulLetter ⟨[(0, 0, 1)], [], [], [], [], []⟩

/-- Ocneanu trace on `H₃`: `F(1) = δ²`, `F(T₀) = F(T₁) = aδ`, `F(T₀T₁) = F(T₁T₀) = a²`,
`F(T₀T₁T₀) = a F₂(T₀²) = a(z · a + δ)`, with `F₂` the trace on `H₂`. -/
def H3.trace (x : H3) : LP :=
  let d2 := LP.mul delta delta
  let ad := LP.monMul 1 0 1 delta
  let t010 := [(2, 1, 1)] ++ ad
  LP.mul x.e d2 ++ LP.mul x.s0 ad ++ LP.mul x.s1 ad ++ LP.monMul 2 0 1 x.s01
    ++ LP.monMul 2 0 1 x.s10 ++ LP.mul x.s010 t010

/-- Writhe `p − m` of a word. -/
def writhe (w : List (Nat × Bool)) : Int :=
  (w.map fun l => if l.2 then (1 : Int) else -1).sum

/-- HOMFLY polynomial `a^{−w} F` of the closure of a three-strand word. -/
def homfly3 (w : List (Nat × Bool)) : LP := LP.monMul (-writhe w) 0 1 (H3.ofWord w).trace

/-- HOMFLY polynomial of the closure of a two-strand word (signs only). -/
def homfly2 (w : List Bool) : LP :=
  LP.monMul (-(w.map fun b => if b then (1 : Int) else -1).sum) 0 1 (H2.ofWord w).trace

/-- The trace degree `d = max deg_z P + n − 1`. -/
def d3 (w : List (Nat × Bool)) : Option Int := (zdeg (homfly3 w)).map (· + 2)
def d2 (w : List Bool) : Option Int := (zdeg (homfly2 w)).map (· + 1)

def S0 : Nat × Bool := (0, true)
def S0i : Nat × Bool := (0, false)
def S1 : Nat × Bool := (1, true)
def S1i : Nat × Bool := (1, false)

/-! ### Normalisation checks -/

/-- Hopf link: `P = a⁻¹z + a⁻¹z⁻¹ − a⁻³z⁻¹`, z-degree 1. -/
theorem hopf_zdeg : zdeg (homfly2 [true, true]) = some 1 := by decide

theorem hopf_coeffs :
    coeffAt (homfly2 [true, true]) (-1) 1 = 1 ∧ coeffAt (homfly2 [true, true]) (-1) (-1) = 1 ∧
    coeffAt (homfly2 [true, true]) (-3) (-1) = -1 := by decide

/-! ### Particle words: `d = p + m` -/

theorem meson_lepton_ladder :
    d2 [true, true] = some 2 ∧ d2 [true, true, true, true] = some 4 ∧
    d2 [true, true, true, true, true, true] = some 6 := by decide

theorem antimeson : d2 [false, false] = some 2 := by decide

theorem electron_three_strand : d3 [S0, S1, S0] = some 3 := by decide

theorem borromean : d3 [S0, S1i, S0, S1i, S0, S1i] = some 6 := by decide

/-! ### Invariance where the word length moves -/

/-- Inserting `σ₁σ₁⁻¹` into `σ₀²`: `p + m` goes 2 → 4, `d` stays 2. -/
theorem cancel_pair : d3 [S0, S1, S1i, S0] = some 2 ∧ d3 [S0, S0] = some 2 := by decide

/-- Conjugating the electron word by `σ₁`: `p + m` goes 3 → 5, `d` stays 3. -/
theorem conj_electron : d3 [S1, S0, S1, S0, S1i] = some 3 := by decide

/-- Conjugating `V³` by `σ₁`: `p + m` goes 6 → 8, `d` stays 6. -/
theorem conj_borromean : d3 [S1i, S0, S1i, S0, S1i, S0, S1i, S1] = some 6 := by decide

/-! ### Non-homogeneous words: `d < p + m` -/

theorem nonhomogeneous :
    d3 [S0, S0, S1, S0i, S1] = some 3 ∧ d3 [S0, S1, S0i, S1i] = some 2 := by decide

end QOU.StandardModel.CrossingEnergyTraceDegree
