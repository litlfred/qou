/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.List.GetD
import Mathlib.Tactic.IntervalCases

/-!
# The colour-`k` coloured Jones polynomials of the nucleon 3-braid closures (`qou-faxu`, item 2)

`prop:mtower-nucleon-colour-recurrence-and-jtp` uses the extreme `q`-degree laws

* `δ_min(k) = -7k² - 11k` for both `J_k(p)` and `J_k(n)`,
* `δ_max(p; k) = 4k² + 4k`, `δ_max(n; k) = 6k² + 6k`,

of the colour-`k` coloured Jones polynomials of the eleven-letter lift words
`w = (σ₀σ₁⁻¹)³ u` and of the averages `J_k(p) = ¼(J_k(a) + J_k(b) + J_k(c) + J_k(d))`,
`J_k(n) = ¼(J_k(b) + 2 J_k(d) + J_k(f))`.  This file *defines* these polynomials and proves the
degree laws for the colours `k = 1, 2`.

## The definition

`J_k(w)` is the Reshetikhin–Turaev quantum trace of the closure of the 3-braid `w` with every
strand coloured by the `(k + 1)`-dimensional representation `V_k` of `U_q(sl₂)`, framing-corrected
by the inverse twist `θ_k^{-1} = q^{-k(k+2)/2}` per positive crossing.  In the weight basis
`v_0, …, v_k` (`v_i` of weight `k - 2i`, `E v_i = [k-i+1] v_{i-1}`, `F v_i = [i+1] v_{i+1}`) the
universal `R`-matrix `R = q^{H⊗H/2} Σ_n q^{n(n-1)/2} (q - q⁻¹)ⁿ/[n]! Eⁿ ⊗ Fⁿ` [kassel1995, §VII.7,
§XVII.4] gives the framing-corrected positive crossing `θ_k⁻¹ · flip ∘ R`
`v_i ⊗ v_j ↦ Σ_n c⁺_{k,i,j,n} v_{j+n} ⊗ v_{i-n}`, with

`c⁺_{k,i,j,n} = q^{-k(a+b+1) + 2ab + n(n-1)/2} · ∏_{m=1}^{n} (q^m - q^{-m}) · [k-i+n, n]_q · [j+n, n]_q`,

`a = i - n`, `b = j + n`, where `(q - q⁻¹)ⁿ [n]! = ∏ (q^m - q^{-m})` absorbs the divided power,
so every coefficient is a Laurent polynomial with integer coefficients (no fractions, no division,
balanced Gaussian binomials `[N, r]_q`).  The negative crossing is `θ_k · R⁻¹ ∘ flip` with
`R⁻¹ = Σ_n (-1)ⁿ q^{-n(n-1)/2} (q - q⁻¹)ⁿ/[n]! Eⁿ ⊗ Fⁿ · q^{-H⊗H/2}`.  The closure is the quantum
trace `Σ_s q^{wt(s)} ⟨s| ρ(w) |s⟩` over the `(k+1)³` basis states `s`.

The whole computation is carried out in `ZLaurent`, a finite coefficient list of an element of
`ℤ[q, q⁻¹]` (the universal ring of `q` and `q⁻¹`); `ZLaurent.eval` specialises it to any commutative
ring with `q · qi = 1`, and `ZLaurent.coeff` reads its coefficients.  No matrices are formed: each
letter acts on sparse vectors of basis states.

## What is proved

* `nucleon_extreme_degrees_k1`, `nucleon_extreme_degrees_k2`: for `k = 1, 2`, `4 J_k(p)` has lowest
  coefficient `2(-1)^k` in degree `-7k² - 11k` and leading coefficient `1` in degree `4k² + 4k`,
  and `4 J_k(n)` has lowest coefficient `(-1)^k` in degree `-7k² - 11k` and leading coefficient `1`
  in degree `6k² + 6k` (`IsLowestTerm`, `IsHighestTerm`: every coefficient beyond is zero).
* `colouredJones_one_cleared`: at colour one the five closures give the cleared colour-one
  polynomials `q^{18} J_1(w)` of the block (cross-checked against the Ocneanu trace in the sibling).

The laws for `k ≥ 3` are not proved here.  The same definition evaluated (outside the kernel) gives
the probe's polynomials for `k ≤ 3` (compiled `#eval`), but a kernel check of colour `3` needs more than 10 GB of
memory, beyond the build budget.  The all-`k` laws are not proved here.  For the alternating closures `b`, `c`, `d` (after the
Reidemeister II cancellation `σ₀σ₀⁻¹` in `c`, `d`) and the one-sided adequate closure `f` they are
instances of the extreme-degree formula for adequate diagrams; the closure of `a` is not adequate
in its given diagram.  Formalising that route needs the cabling / Jones–Wenzl expansion of the
coloured Jones polynomial and the adequate-state degree bound, neither of which is in Mathlib.

-- Ref: [kassel1995] Kassel, Quantum Groups (1995), §VII.7 (R-matrix of U_q(sl₂)), §XVII.4
-- Ref: [kalfagianni-tran2015] Kalfagianni & Tran, arXiv:1501.01574 (degree of the coloured Jones)
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.NucleonColouredJones

/-! ## Laurent polynomials over `ℤ` as coefficient lists -/

/-- An element `Σ_i cs[i] q^{off + i}` of `ℤ[q, q⁻¹]`, stored as its coefficient list. -/
structure ZLaurent where
  /-- exponent of the first listed coefficient -/
  off : ℤ
  /-- coefficients of `q^{off}, q^{off+1}, …` -/
  cs : List ℤ
deriving DecidableEq, Repr

namespace ZLaurent

/-- Coefficientwise sum of two lists aligned at their first entries. -/
def addL : List ℤ → List ℤ → List ℤ
  | [], ys => ys
  | x :: xs, ys => match ys with
    | [] => x :: xs
    | y :: ys' => (x + y) :: addL xs ys'

/-- Convolution product of two coefficient lists. -/
def mulL : List ℤ → List ℤ → List ℤ
  | [], _ => []
  | x :: xs, ys => addL (ys.map (x * ·)) (0 :: mulL xs ys)

/-- The zero Laurent polynomial. -/
def zero : ZLaurent := ⟨0, []⟩

/-- The monomial `c q^e`. -/
def mono (e c : ℤ) : ZLaurent := ⟨e, [c]⟩

/-- Sum of Laurent polynomials. -/
def add (p r : ZLaurent) : ZLaurent :=
  match p.cs, r.cs with
  | [], _ => r
  | _, [] => p
  | _, _ =>
    let o := min p.off r.off
    ⟨o, addL (List.replicate (p.off - o).toNat 0 ++ p.cs)
      (List.replicate (r.off - o).toNat 0 ++ r.cs)⟩

/-- Product of Laurent polynomials. -/
def mul (p r : ZLaurent) : ZLaurent := ⟨p.off + r.off, mulL p.cs r.cs⟩

/-- Multiplication by `q^e`. -/
def shift (e : ℤ) (p : ZLaurent) : ZLaurent := ⟨p.off + e, p.cs⟩

/-- Multiplication by an integer. -/
def smul (c : ℤ) (p : ZLaurent) : ZLaurent := ⟨p.off, p.cs.map (c * ·)⟩

/-- The coefficient of `q^e`. -/
def coeff (p : ZLaurent) (e : ℤ) : ℤ :=
  if e < p.off then 0 else p.cs.getD (e - p.off).toNat 0

/-- `q^e` in a commutative ring with `q · qi = 1` (`qi` plays `q⁻¹`). -/
def zp {R : Type*} [CommRing R] (q qi : R) (e : ℤ) : R :=
  if 0 ≤ e then q ^ e.toNat else qi ^ (-e).toNat

/-- Evaluation of a coefficient list starting at exponent `e`. -/
def evalAux {R : Type*} [CommRing R] (q qi : R) : ℤ → List ℤ → R
  | _, [] => 0
  | e, c :: cs => (c : R) * zp q qi e + evalAux q qi (e + 1) cs

/-- Specialisation `ℤ[q, q⁻¹] → R`, `q ↦ q`, `q⁻¹ ↦ qi`. -/
def eval {R : Type*} [CommRing R] (q qi : R) (p : ZLaurent) : R := evalAux q qi p.off p.cs

/-- Polynomial evaluation of a coefficient list starting at exponent `n ≥ 0`. -/
def clearAux {R : Type*} [CommRing R] (q : R) : ℕ → List ℤ → R
  | _, [] => 0
  | n, c :: cs => (c : R) * q ^ n + clearAux q (n + 1) cs

/-- `q^N p(q)` as a polynomial in `q` (meaningful when `off + N ≥ 0`). -/
def evalCleared {R : Type*} [CommRing R] (q : R) (N : ℕ) (p : ZLaurent) : R :=
  clearAux q (p.off + N).toNat p.cs

theorem zp_mul_pow {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (e : ℤ) (N : ℕ)
    (h : 0 ≤ e + N) : zp q qi e * q ^ N = q ^ (e + N).toNat := by
  unfold zp
  split_ifs with he
  · rw [← pow_add]
    congr 1
    omega
  · have hN : N = (-e).toNat + (e + N).toNat := by omega
    rw [hN, pow_add, ← mul_assoc, ← mul_pow, mul_comm qi q, hq, one_pow, one_mul]
    congr 1
    omega

theorem evalAux_mul_pow {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (N : ℕ) :
    ∀ (cs : List ℤ) (e : ℤ), 0 ≤ e + N →
      evalAux q qi e cs * q ^ N = clearAux q (e + N).toNat cs
  | [], _, _ => by simp [evalAux, clearAux]
  | c :: cs, e, h => by
    have ih := evalAux_mul_pow hq N cs (e + 1) (by omega)
    have h1 : (e + 1 + N).toNat = (e + N).toNat + 1 := by omega
    rw [h1] at ih
    simp only [evalAux, clearAux, add_mul, mul_assoc, zp_mul_pow hq e N h, ih]

/-- Clearing denominators: `q^N · p(q, qi) = q^N p(q)` as a polynomial, when `q qi = 1`. -/
theorem eval_mul_pow {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (N : ℕ)
    (p : ZLaurent) (h : 0 ≤ p.off + N) : p.eval q qi * q ^ N = p.evalCleared q N :=
  evalAux_mul_pow hq N p.cs p.off h

/-- `c q^d` is the lowest term of `p`: the coefficient of `q^d` is `c ≠ 0`, and every lower
coefficient vanishes. -/
def IsLowestTerm (p : ZLaurent) (d c : ℤ) : Prop :=
  p.coeff d = c ∧ c ≠ 0 ∧ ∀ e, e < d → p.coeff e = 0

/-- `c q^d` is the highest term of `p`: the coefficient of `q^d` is `c ≠ 0`, and every higher
coefficient vanishes. -/
def IsHighestTerm (p : ZLaurent) (d c : ℤ) : Prop :=
  p.coeff d = c ∧ c ≠ 0 ∧ ∀ e, d < e → p.coeff e = 0

/-- Finite check for `IsLowestTerm`. -/
def lowCheck (p : ZLaurent) (d c : ℤ) : Bool :=
  p.coeff d == c && c != 0 &&
    (List.range (d - p.off).toNat).all fun i => p.coeff (p.off + i) == 0

/-- Finite check for `IsHighestTerm`. -/
def highCheck (p : ZLaurent) (d c : ℤ) : Bool :=
  p.coeff d == c && c != 0 &&
    (List.range (p.off + p.cs.length - d).toNat).all fun i => p.coeff (d + 1 + i) == 0

theorem coeff_eq_zero_of_lt {p : ZLaurent} {e : ℤ} (h : e < p.off) : p.coeff e = 0 := by
  simp [coeff, h]

theorem coeff_eq_zero_of_ge {p : ZLaurent} {e : ℤ} (h : p.off + p.cs.length ≤ e) :
    p.coeff e = 0 := by
  unfold coeff
  split_ifs with h1
  · rfl
  · rw [List.getD_eq_default]
    omega

theorem isLowestTerm_of_check {p : ZLaurent} {d c : ℤ} (h : p.lowCheck d c = true) :
    p.IsLowestTerm d c := by
  simp only [lowCheck, Bool.and_eq_true, beq_iff_eq, bne_iff_ne, ne_eq, List.all_eq_true,
    List.mem_range] at h
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  refine ⟨h1, h2, fun e he => ?_⟩
  by_cases hoff : e < p.off
  · exact coeff_eq_zero_of_lt hoff
  · have := h3 (e - p.off).toNat (by omega)
    rwa [show p.off + ((e - p.off).toNat : ℤ) = e by omega] at this

theorem isHighestTerm_of_check {p : ZLaurent} {d c : ℤ} (h : p.highCheck d c = true) :
    p.IsHighestTerm d c := by
  simp only [highCheck, Bool.and_eq_true, beq_iff_eq, bne_iff_ne, ne_eq, List.all_eq_true,
    List.mem_range] at h
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  refine ⟨h1, h2, fun e he => ?_⟩
  by_cases hend : p.off + p.cs.length ≤ e
  · exact coeff_eq_zero_of_ge hend
  · have := h3 (e - d - 1).toNat (by omega)
    rwa [show d + 1 + ((e - d - 1).toNat : ℤ) = e by omega] at this

end ZLaurent

open ZLaurent

/-! ## The `R`-matrix of `U_q(sl₂)` on `V_k ⊗ V_k` -/

/-- `q^m - q^{-m}`. -/
def qDiff (m : ℕ) : ZLaurent :=
  ⟨-(m : ℤ), ((List.replicate (2 * m + 1) (0 : ℤ)).set 0 (-1)).set (2 * m) 1⟩

/-- `∏_{m=1}^{n} (q^m - q^{-m}) = (q - q⁻¹)ⁿ [n]!`. -/
def qDiffProd : ℕ → ZLaurent
  | 0 => mono 0 1
  | n + 1 => (qDiffProd n).mul (qDiff (n + 1))

/-- Row `N` of the balanced Gaussian binomials `[N, r]_q`, by the `q`-Pascal rule
`[N+1, r] = q^{-r} [N, r] + q^{N+1-r} [N, r-1]`. -/
def gaussRow : ℕ → List ZLaurent
  | 0 => [mono 0 1]
  | N + 1 =>
    let r := gaussRow N
    (List.range (N + 2)).map fun (i : ℕ) =>
      add (shift (-(i : ℤ)) (r.getD i zero))
        (if i = 0 then zero else shift (((N + 1 : ℕ) : ℤ) - (i : ℤ)) (r.getD (i - 1) zero))

/-- The balanced Gaussian binomial `[N, r]_q`. -/
def gauss (N r : ℕ) : ZLaurent := (gaussRow N).getD r zero

/-- Framing-corrected positive crossing `θ_k⁻¹ · flip ∘ R`: the coefficient of
`v_{j+n} ⊗ v_{i-n}` in the image of `v_i ⊗ v_j`. -/
def crossPos (k i j n : ℕ) : ZLaurent :=
  let a : ℤ := (i : ℤ) - n
  let b : ℤ := (j : ℤ) + n
  ((qDiffProd n).mul ((gauss (k - i + n) n).mul (gauss (j + n) n))).shift
    (-(k : ℤ) * (a + b + 1) + 2 * a * b + ((n * (n - 1) / 2 : ℕ) : ℤ))

/-- Framing-corrected negative crossing `θ_k · R⁻¹ ∘ flip`: the coefficient of
`v_{j-n} ⊗ v_{i+n}` in the image of `v_i ⊗ v_j`. -/
def crossNeg (k i j n : ℕ) : ZLaurent :=
  let p := ((qDiffProd n).mul ((gauss (k - j + n) n).mul (gauss (i + n) n))).shift
    ((k : ℤ) * (i + j + 1) - 2 * (i : ℤ) * j - ((n * (n - 1) / 2 : ℕ) : ℤ))
  if n % 2 = 0 then p else smul (-1) p

/-! ## Sparse vectors in `V_k^{⊗3}` and the quantum trace -/

/-- A basis state `v_{s₀} ⊗ v_{s₁} ⊗ v_{s₂}` of `V_k^{⊗3}`. -/
abbrev BasisState := ℕ × ℕ × ℕ

/-- A vector of `V_k^{⊗3}` over `ℤ[q, q⁻¹]`, as a sorted list of nonzero-coordinate states. -/
abbrev SparseVec := List (BasisState × ZLaurent)

/-- Lexicographic order on basis states. -/
def stLt (s t : BasisState) : Bool :=
  s.1 < t.1 || (s.1 = t.1 && (s.2.1 < t.2.1 || (s.2.1 = t.2.1 && s.2.2 < t.2.2)))

/-- Add `p · s` to a sparse vector. -/
def insertV (s : BasisState) (p : ZLaurent) : SparseVec → SparseVec
  | [] => [(s, p)]
  | (t, r) :: rest =>
    if s = t then (t, add p r) :: rest
    else if stLt s t then (s, p) :: (t, r) :: rest
    else (t, r) :: insertV s p rest

/-- Replace the two tensor factors at positions `pos, pos + 1` by `v_x ⊗ v_y`. -/
def setPair (s : BasisState) (pos x y : ℕ) : BasisState :=
  if pos = 0 then (x, y, s.2.2) else (s.1, x, y)

/-- The two tensor factors at positions `pos, pos + 1`. -/
def getPair (s : BasisState) (pos : ℕ) : ℕ × ℕ :=
  if pos = 0 then (s.1, s.2.1) else (s.2.1, s.2.2)

/-- The letter `σ_pos^{±1}` (`true` = positive) acting on a vector of `V_k^{⊗3}`. -/
def applyLetter (k pos : ℕ) (positive : Bool) (v : SparseVec) : SparseVec :=
  v.foldl (fun acc (s, p) =>
    let (i, j) := getPair s pos
    if positive then
      (List.range (min i (k - j) + 1)).foldl (fun acc n =>
        insertV (setPair s pos (j + n) (i - n))
          (if n = 0 then shift (crossPos k i j 0).off p else p.mul (crossPos k i j n)) acc) acc
    else
      (List.range (min j (k - i) + 1)).foldl (fun acc n =>
        insertV (setPair s pos (j - n) (i + n))
          (if n = 0 then shift (crossNeg k i j 0).off p else p.mul (crossNeg k i j n)) acc) acc)
    []

/-- The `(k + 1)³` basis states of `V_k^{⊗3}`. -/
def basisStates (k : ℕ) : List BasisState :=
  (List.range (k + 1)).flatMap fun a => (List.range (k + 1)).flatMap fun b =>
    (List.range (k + 1)).map fun c => (a, b, c)

/-- The coordinate of a sparse vector at a basis state. -/
def coordV (s : BasisState) : SparseVec → ZLaurent
  | [] => zero
  | (t, r) :: rest => if s = t then r else coordV s rest

/-- A 3-braid word: letters `(i, ε)` for `σ_i^{ε}`, `ε = true` positive. -/
abbrev BraidWord3 := List (ℕ × Bool)

/-- **The colour-`k` coloured Jones polynomial of the closure of a 3-braid**: the quantum trace
`Σ_s q^{wt(s)} ⟨s| ρ_k(w) |s⟩` of the framing-corrected `U_q(sl₂)` braid representation on
`V_k^{⊗3}`, where `wt(s) = 3k - 2(s₀ + s₁ + s₂)`. -/
def colouredJones3 (k : ℕ) (w : BraidWord3) : ZLaurent :=
  (basisStates k).foldl (fun acc s =>
    let v := w.foldl (fun v (pos, sg) => applyLetter k pos sg v) [(s, mono 0 1)]
    let wt : ℤ := ((3 * k : ℕ) : ℤ) - 2 * ((s.1 + s.2.1 + s.2.2 : ℕ) : ℤ)
    add acc (shift wt (coordV s v))) zero

/-! ## The nucleon words -/

/-- The Borromean core `(σ₀σ₁⁻¹)³`. -/
def borromeanCore : BraidWord3 :=
  [(0, true), (1, false), (0, true), (1, false), (0, true), (1, false)]

/-- `a = (σ₀σ₁⁻¹)³ σ₀²σ₁σ₀²`. -/
def liftWordA : BraidWord3 := borromeanCore ++ [(0, true), (0, true), (1, true), (0, true), (0, true)]
/-- `b = (σ₀σ₁⁻¹)³ σ₀²σ₁⁻¹σ₀²`. -/
def liftWordB : BraidWord3 :=
  borromeanCore ++ [(0, true), (0, true), (1, false), (0, true), (0, true)]
/-- `c = (σ₀σ₁⁻¹)³ σ₀σ₀⁻¹σ₁σ₀²`. -/
def liftWordC : BraidWord3 :=
  borromeanCore ++ [(0, true), (0, false), (1, true), (0, true), (0, true)]
/-- `d = (σ₀σ₁⁻¹)³ σ₀σ₀⁻¹σ₁⁻¹σ₀²`. -/
def liftWordD : BraidWord3 :=
  borromeanCore ++ [(0, true), (0, false), (1, false), (0, true), (0, true)]
/-- `f = (σ₀σ₁⁻¹)³ σ₀⁻²σ₁⁻¹σ₀²`. -/
def liftWordF : BraidWord3 :=
  borromeanCore ++ [(0, false), (0, false), (1, false), (0, true), (0, true)]

/-- `4 J_k(p) = J_k(a) + J_k(b) + J_k(c) + J_k(d)`. -/
def fourJonesProton (k : ℕ) : ZLaurent :=
  add (colouredJones3 k liftWordA) (add (colouredJones3 k liftWordB)
    (add (colouredJones3 k liftWordC) (colouredJones3 k liftWordD)))

/-- `4 J_k(n) = J_k(b) + 2 J_k(d) + J_k(f)`. -/
def fourJonesNeutron (k : ℕ) : ZLaurent :=
  add (colouredJones3 k liftWordB) (add (smul 2 (colouredJones3 k liftWordD))
    (colouredJones3 k liftWordF))

/-- The four extreme terms of the nucleon colour-`k` polynomials, as one finite check. -/
def nucleonExtremeCheck (k : ℕ) : Bool :=
  let kk : ℤ := k
  let sgn : ℤ := if k % 2 = 0 then 1 else -1
  let P := fourJonesProton k
  let N := fourJonesNeutron k
  P.lowCheck (-7 * kk ^ 2 - 11 * kk) (2 * sgn) && P.highCheck (4 * kk ^ 2 + 4 * kk) 1 &&
    N.lowCheck (-7 * kk ^ 2 - 11 * kk) sgn && N.highCheck (6 * kk ^ 2 + 6 * kk) 1

/-- The extreme-degree laws of the nucleon colour-`k` polynomials at colour `k`: `4 J_k(p)` has
lowest term `2(-1)^k q^{-7k²-11k}` and highest term `q^{4k²+4k}`, and `4 J_k(n)` has lowest term
`(-1)^k q^{-7k²-11k}` and highest term `q^{6k²+6k}`. -/
def NucleonExtremeDegreeLaws (k : ℕ) : Prop :=
  (fourJonesProton k).IsLowestTerm (-7 * (k : ℤ) ^ 2 - 11 * k) (2 * (-1) ^ k) ∧
    (fourJonesProton k).IsHighestTerm (4 * (k : ℤ) ^ 2 + 4 * k) 1 ∧
    (fourJonesNeutron k).IsLowestTerm (-7 * (k : ℤ) ^ 2 - 11 * k) ((-1) ^ k) ∧
    (fourJonesNeutron k).IsHighestTerm (6 * (k : ℤ) ^ 2 + 6 * k) 1

theorem nucleonExtremeDegreeLaws_of_check {k : ℕ} (h : nucleonExtremeCheck k = true) :
    NucleonExtremeDegreeLaws k := by
  have hs : (if k % 2 = 0 then (1 : ℤ) else -1) = (-1) ^ k := by
    rcases Nat.even_or_odd k with he | ho
    · rw [if_pos (Nat.even_iff.mp he), he.neg_one_pow]
    · rw [if_neg (by have := Nat.odd_iff.mp ho; omega), ho.neg_one_pow]
  simp only [nucleonExtremeCheck, hs, Bool.and_eq_true] at h
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
  exact ⟨isLowestTerm_of_check h1, isHighestTerm_of_check h2, isLowestTerm_of_check h3,
    isHighestTerm_of_check h4⟩

/-! ## The polynomials at colours `1, 2`

Each value below is checked by the kernel (`decide +kernel`, no `native_decide`): the
quantum-trace computation of `colouredJones3` reduces to the displayed coefficient list. -/

/-- The colour-1 coloured Jones polynomial of the closure of `a`. -/
theorem colouredJones3_k1_A : colouredJones3 1 liftWordA = ⟨-18,
      [-1, 0, 2, 0, -1, 0, 1, 0, 0, 0, 0, 0, 2, 0, -1, 0, 2]⟩ := by
  decide +kernel

/-- The colour-1 coloured Jones polynomial of the closure of `b`. -/
theorem colouredJones3_k1_B : colouredJones3 1 liftWordB = ⟨-18,
      [-1, 0, 3, 0, -4, 0, 5, 0, -4, 0, 3, 0, 1, 0, -2, 0, 5, 0, -4, 0, 4, 0, -3, 0, 1]⟩ := by
  decide +kernel

/-- The colour-1 coloured Jones polynomial of the closure of `c`. -/
theorem colouredJones3_k1_C : colouredJones3 1 liftWordC = ⟨-14,
      [-1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1]⟩ := by
  decide +kernel

/-- The colour-1 coloured Jones polynomial of the closure of `d`. -/
theorem colouredJones3_k1_D : colouredJones3 1 liftWordD = ⟨-12,
      [-1, 0, 2, 0, -2, 0, 3, 0, 0, 0, 1, 0, 2, 0, -2, 0, 2, 0, -2, 0, 1]⟩ := by
  decide +kernel

/-- The colour-1 coloured Jones polynomial of the closure of `f`. -/
theorem colouredJones3_k1_F : colouredJones3 1 liftWordF = ⟨-8,
      [-1, 0, 1, 0, 0, 0, 2, 0, 1, 0, 1, 0, 1, 0, -1, 0, 0, 0, -1, 0, 1]⟩ := by
  decide +kernel

/-- The colour-2 coloured Jones polynomial of the closure of `a`. -/
theorem colouredJones3_k2_A : colouredJones3 2 liftWordA = ⟨-52,
      [0, 0, 1, 0, -2, 0, -2, 0, 6, 0, -1, 0, -7, 0, 6, 0, 3, 0, -7, 0, 3, 0, 4, 0, -3, 0,
      -1, 0, 3, 0, 3, 0, -5, 0, 1, 0, 8, 0, -6, 0, -2, 0, 8, 0, -2, 0, -3, 0, 3, 0, 1, 0, 0,
      0, 0]⟩ := by
  decide +kernel

/-- The colour-2 coloured Jones polynomial of the closure of `b`. -/
theorem colouredJones3_k2_B : colouredJones3 2 liftWordB = ⟨-50,
      [1, 0, -3, 0, 1, 0, 7, 0, -13, 0, 4, 0, 17, 0, -29, 0, 11, 0, 33, 0, -46, 0, 2, 0, 49,
      0, -34, 0, -23, 0, 39, 0, 5, 0, -34, 0, 5, 0, 38, 0, -23, 0, -29, 0, 49, 0, -1, 0,
      -50, 0, 38, 0, 23, 0, -47, 0, 9, 0, 29, 0, -21, 0, -8, 0, 13, 0, -1, 0, -3, 0, 1]⟩ := by
  decide +kernel

/-- The colour-2 coloured Jones polynomial of the closure of `c`. -/
theorem colouredJones3_k2_C : colouredJones3 2 liftWordC = ⟨-42,
      [0, 0, 0, 0, 1, 0, -1, 0, -1, 0, 1, 0, -2, 0, 0, 0, 2, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0,
      0, 0, 2, 0, 1, 0, 0, 0, 2, 0, 1, 0, -1, 0, 1, 0, 1, 0, -1, 0, 0, 0, 1, 0, 0]⟩ := by
  decide +kernel

/-- The colour-2 coloured Jones polynomial of the closure of `d`. -/
theorem colouredJones3_k2_D : colouredJones3 2 liftWordD = ⟨-36,
      [0, 0, 1, 0, -2, 0, -1, 0, 5, 0, -6, 0, -3, 0, 14, 0, -7, 0, -10, 0, 17, 0, -1, 0, -11,
      0, 9, 0, 6, 0, -5, 0, -4, 0, 9, 0, 3, 0, -14, 0, 8, 0, 10, 0, -15, 0, 2, 0, 12, 0, -9,
      0, -4, 0, 7, 0, -1, 0, -2, 0, 1]⟩ := by
  decide +kernel

/-- The colour-2 coloured Jones polynomial of the closure of `f`. -/
theorem colouredJones3_k2_F : colouredJones3 2 liftWordF = ⟨-26,
      [0, 0, 0, 0, 1, 0, -1, 0, -2, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 3, 0, 2, 0, 0, 0, 1, 0,
      3, 0, 0, 0, -1, 0, 2, 0, 0, 0, -1, 0, 0, 0, 0, 0, -2, 0, -1, 0, 3, 0, 1, 0, -2, 0, 1,
      0, 2, 0, -2, 0, -1, 0, 1]⟩ := by
  decide +kernel

/-- **Extreme-degree laws at colour one.** -/
theorem nucleon_extreme_degrees_k1 : NucleonExtremeDegreeLaws 1 := by
  apply nucleonExtremeDegreeLaws_of_check
  simp only [nucleonExtremeCheck, fourJonesProton, fourJonesNeutron, colouredJones3_k1_A, colouredJones3_k1_B, colouredJones3_k1_C, colouredJones3_k1_D, colouredJones3_k1_F]
  decide +kernel

/-- **Extreme-degree laws at colour two.** -/
theorem nucleon_extreme_degrees_k2 : NucleonExtremeDegreeLaws 2 := by
  apply nucleonExtremeDegreeLaws_of_check
  simp only [nucleonExtremeCheck, fourJonesProton, fourJonesNeutron, colouredJones3_k2_A, colouredJones3_k2_B, colouredJones3_k2_C, colouredJones3_k2_D, colouredJones3_k2_F]
  decide +kernel

/-- **The extreme-degree laws for the colours `1 ≤ k ≤ 2`.** -/
theorem nucleon_extreme_degrees_le_two (k : ℕ) (h1 : 1 ≤ k) (h2 : k ≤ 2) :
    NucleonExtremeDegreeLaws k := by
  interval_cases k
  · exact nucleon_extreme_degrees_k1
  · exact nucleon_extreme_degrees_k2

end QOU.MassTheory.MTower.NucleonColouredJones
