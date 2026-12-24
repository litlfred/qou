import Mathlib.Tactic

/-!
# The 5₂ saddle offset as a finite formula in its towers (bean qou-sdx1)

The ι-odd offset `o(q) = c⁺(q) − c⁻(q)` of the 5₂ Stokes data (Garoufalidis–Gu–Mariño,
arXiv 2012.00062, eqs 89–95; corpus probe `qbeta_g3_5two_stokes_sandwich.py`) is built from
eighteen towers

    H⁺_{k,m}(q) = Σₙ q^{n(n+1+m)} / (q;q)ₙ³ · P_k(1 + 2n + m),
    H⁻_{k,m}(q) = Σₙ (−1)ⁿ q^{n(n+1)/2 + nm} / (q;q)ₙ³ · P_k(½ + n + m),

`k ∈ {0,1,2}`, `m ∈ {−1,0,1}`, with `P₀ = 1`, `P₁(b) = b − 3E₁⁽ⁿ⁾`,
`P₂(b) = P₁² − 3E₂⁽ⁿ⁾ − c^±`, `E_l⁽ⁿ⁾(q) = Σ_{s≥1} s^{l−1} q^{s(n+1)} / (1 − q^s)`, and the
c-slots `c⁺ = 1/6 − 4Ê₂`, `c⁻ = 1/12 − 2Ê₂`, `Ê₂ = E₂⁽⁰⁾`.

This file holds everything that is finite: the summands (`eTerm`, `termP`, `termM`), and
the sandwich entry `o` as a polynomial in the eighteen tower values (`offsetFormula`). The
row index `j = m + 1 ∈ {0,1,2}` replaces `m`. No limit is taken here.
-/

namespace QOU.Mass.FiveTwoOffset

variable {F : Type*} [Field F]

/-- The `q`-Pochhammer symbol `(q;q)ₙ = ∏_{i=1}^{n} (1 − qⁱ)`. -/
def poch (q : F) (n : ℕ) : F := ∏ i ∈ Finset.range n, (1 - q ^ (i + 1))

/-- The `s`-th summand (from `s = 0`) of `E_l⁽ⁿ⁾(q)`: `(s+1)^{l−1} q^{(s+1)(n+1)} / (1 − q^{s+1})`. -/
def eTerm (l n s : ℕ) (q : F) : F :=
  ((s : F) + 1) ^ (l - 1) * q ^ ((s + 1) * (n + 1)) / (1 - q ^ (s + 1))

/-- Exponent of the `H⁺` weight at row `j = m + 1`: `n (n + 1 + m) = n (n + j)`. -/
def expP (j n : ℕ) : ℕ := n * (n + j)

/-- Exponent of the `H⁻` weight at row `j = m + 1`: `n(n+1)/2 + n m = C(n,2) + j n`. -/
def expM (j n : ℕ) : ℕ := n.choose 2 + j * n

/-- The `P_k` polynomials, given the base `b`, `E₁⁽ⁿ⁾`, `E₂⁽ⁿ⁾` and the c-slot. -/
def pk : ℕ → F → F → F → F → F
  | 0, _, _, _, _ => 1
  | 1, b, e1, _, _ => b - 3 * e1
  | _, b, e1, e2, c => (b - 3 * e1) ^ 2 - 3 * e2 - c

/-- The c-slot of `H⁺`: `1/6 − 4Ê₂`. -/
def cPlus (e : F) : F := 1 / 6 - 4 * e

/-- The c-slot of `H⁻`: `1/12 − 2Ê₂`. -/
def cMinus (e : F) : F := 1 / 12 - 2 * e

/-- The `n`-th summand of `H⁺_{k, j−1}`, given the values `E l n` of the `E`-sums. -/
def termP (E : ℕ → ℕ → F) (q : F) (k j n : ℕ) : F :=
  q ^ expP j n / poch q n ^ 3 * pk k (2 * (n : F) + j) (E 1 n) (E 2 n) (cPlus (E 2 0))

/-- The `n`-th summand of `H⁻_{k, j−1}`. -/
def termM (E : ℕ → ℕ → F) (q : F) (k j n : ℕ) : F :=
  (-1) ^ n * q ^ expM j n / poch q n ^ 3 *
    pk k ((n : F) + j - 1 / 2) (E 1 n) (E 2 n) (cMinus (E 2 0))

/-- **The offset** `c⁺ − c⁻` from the tower values `hp k j = H⁺_{k,j−1}`,
`hm k j = H⁻_{k,j−1}`: the `(0,1)` entry of `½ L⁺ W(q⁻¹) J₂⁻ W(q)ᵀ R⁺` minus the `(0,2)` entry
of `½ L⁻ W(q) J₂⁻ W(q⁻¹)ᵀ R⁻`, written out. -/
def offsetFormula (hp hm : ℕ → ℕ → F) : F :=
  (hm 2 1 * (hp 0 1 + hp 0 2) + 2 * hm 1 1 * (hp 1 1 + hp 1 2) + hm 0 1 * (hp 2 1 + hp 2 2)) / 2
  - (3 * (hp 2 1 * hm 0 2 + 2 * hp 1 1 * hm 1 2 + hp 0 1 * hm 2 2)
      - (hp 2 2 * hm 0 2 + 2 * hp 1 2 * hm 1 2 + hp 0 2 * hm 2 2)) / 2

end QOU.Mass.FiveTwoOffset
