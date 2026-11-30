import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Analysis.Convex.Hull
import Mathlib.Data.Nat.Choose.Cast
import Mathlib.LinearAlgebra.Lagrange
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.Tactic

/-!
# Cited lattice-point counts: Ehrhart, and the FCC (A₃) crystal ball

Results ingested for the M_tower front F8 (F12, PR #10514), stated and, where finite or algebraic,
proved.

## Cited results and their status here

| claim node | statement | status |
|---|---|---|
| `beck-robins2015#theorem:3.8` | Ehrhart: `#(tP ∩ ℤᵈ)` is a polynomial of degree `d` | named hypothesis `EhrhartTheorem` |
| `beck-robins2015#theorem:4.1` | Ehrhart–Macdonald reciprocity | named hypothesis `EhrhartMacdonaldReciprocity` |
| `conway-sloane1997#display:p2374-fcc` | FCC: `3G(n) = (2n+1)(5n²+5n+3)`, `S(n) = 10n²+2`, `G(−n) = −G(n−1)` | proved (`fcc_shell`, `fcc_reciprocity`) |
| `conway-sloane1997#theorem:2.4` | crystal-ball counts are Ehrhart polynomials with `g(−n) = (−1)ᵈ i(n)` | FCC instance proved (`fcc_reciprocity`); general form is BR 4.1 |
| `conway-sloane1997#equation:3.7` | `A_d` coordinator polynomial `Σ C(d,k)² xᵏ` | `d = 3` proved (`a3_coordinator`) |
| `arxiv-0809.5123v1#theorem:13` (Ardila et al.) | the same coordinator polynomial, from a unimodular triangulation | linkage: same statement as CS (3.7) |
| `arxiv-1004.1435v1#display:p4-watson` (Guttmann; Watson) | FCC Watson integral `P(0;1) = 9Γ(1/3)⁶/(2^{14/3}π⁴)` (corrected; v1 misprints it) | named hypothesis `WatsonFCC` |
| `arxiv-1004.1435v1#equation:22` | `P_fcc(z)` is a squared Heun function | not stated: Mathlib has no Heun functions |

## The cuboctahedron count for every `R`

`cub R` lists the FCC points of the cuboctahedron `{x ∈ ℤ³ : Σxᵢ even, |xᵢ| ≤ R, Σ|xᵢ| ≤ 2R}`
(the definition of F8's `f8_fcc_counts.lean`, branch `claude/mtower-f8-tower-network`). The kernel
counts `R = 0, 1, 2, 3` (`cub_length_small`). The cuboctahedron is a lattice polytope for the FCC
lattice, so by Ehrhart's theorem its count is a polynomial of degree `≤ 3` in `R`; four values fix a
cubic, so `3 · #cub R = (2R+1)(5R²+5R+3)` for **every** `R` (`cub_count_all`). The one cited input
is the Ehrhart statement for this polytope, taken as the hypothesis `CuboctahedronEhrhart`.

## References

* M. Beck, S. Robins, *Computing the Continuous Discretely*, 2nd ed., Springer 2015, Thm. 3.8,
  Cor. 3.15, Thm. 4.1. [beck-robins2015]
* J. H. Conway, N. J. A. Sloane, *Low-dimensional lattices. VII. Coordination sequences*,
  Proc. R. Soc. Lond. A 453 (1997) 2369–2389, Thm. 2.4, p. 2374, eq. (3.7). [conway-sloane1997]
* F. Ardila, M. Beck, S. Hoşten, J. Pfeifle, K. Seashore, *Root polytopes and growth series of
  root lattices*, SIAM J. Discrete Math. 25 (2011) 360–378, Thm. 13.
  [ardila-beck-hosten-pfeifle-seashore2011]
-/

namespace MathlibExt.CitedLattice

open Finset
open scoped Pointwise

/-! ## Ehrhart's theorem and reciprocity (Beck–Robins), as named hypotheses -/

/-- Lattice points of the dilate `t • P` of the convex hull of a finite set `S ⊆ ℤᵈ`. -/
def latticePointsDilate {d : ℕ} (S : Finset (Fin d → ℤ)) (t : ℕ) : Set (Fin d → ℤ) :=
  {z | (fun i => (z i : ℝ)) ∈ (t : ℝ) • convexHull ℝ ((fun v : Fin d → ℤ => fun i => (v i : ℝ)) '' S)}

/-- Lattice points of the interior of the dilate. -/
def interiorLatticePointsDilate {d : ℕ} (S : Finset (Fin d → ℤ)) (t : ℕ) : Set (Fin d → ℤ) :=
  {z | (fun i => (z i : ℝ)) ∈
    interior ((t : ℝ) • convexHull ℝ ((fun v : Fin d → ℤ => fun i => (v i : ℝ)) '' S))}

/-- **Ehrhart's theorem** (Beck–Robins Thm. 3.8, p. 84 of the posted text): for an integral convex
polytope `P = conv S` of full dimension `d`, `t ↦ #(tP ∩ ℤᵈ)` is a polynomial of degree `d` on
`t ≥ 1`. Full dimension is expressed as nonempty interior.
Ref: [beck-robins2015] Theorem 3.8. Cited result: beck-robins2015#theorem:3.8 -/
def EhrhartTheorem (d : ℕ) : Prop :=
  ∀ S : Finset (Fin d → ℤ),
    (interior (convexHull ℝ ((fun v : Fin d → ℤ => fun i => (v i : ℝ)) '' S))).Nonempty →
    ∃ p : Polynomial ℚ, p.natDegree = d ∧
      ∀ t : ℕ, 1 ≤ t → ((latticePointsDilate S t).ncard : ℚ) = p.eval (t : ℚ)

/-- **Ehrhart–Macdonald reciprocity** (Beck–Robins Thm. 4.1, p. 106), integral full-dimensional
case: the Ehrhart polynomial `p` of `P` satisfies `p(−t) = (−1)ᵈ #(int(tP) ∩ ℤᵈ)` for `t ≥ 1`.
Ref: [beck-robins2015] Theorem 4.1. Cited result: beck-robins2015#theorem:4.1 -/
def EhrhartMacdonaldReciprocity (d : ℕ) : Prop :=
  ∀ (S : Finset (Fin d → ℤ)) (p : Polynomial ℚ),
    (interior (convexHull ℝ ((fun v : Fin d → ℤ => fun i => (v i : ℝ)) '' S))).Nonempty →
    (∀ t : ℕ, 1 ≤ t → ((latticePointsDilate S t).ncard : ℚ) = p.eval (t : ℚ)) →
    ∀ t : ℕ, 1 ≤ t →
      p.eval (-(t : ℚ)) = (-1) ^ d * ((interiorLatticePointsDilate S t).ncard : ℚ)

/-! ## The FCC crystal ball (Conway–Sloane 1997, p. 2374) -/

/-- Three times the FCC crystal-ball number: `3·G(n) = (2n+1)(5n²+5n+3)`.
Ref: [conway-sloane1997] p. 2374. Cited result: conway-sloane1997#display:p2374-fcc -/
def fcc3G (n : ℤ) : ℤ := (2 * n + 1) * (5 * n ^ 2 + 5 * n + 3)

/-- **FCC shell (coordination sequence) `S(n) = G(n) − G(n−1) = 10n² + 2`.**
Cited result: conway-sloane1997#display:p2374-fcc -/
theorem fcc_shell (n : ℤ) : fcc3G n - fcc3G (n - 1) = 3 * (10 * n ^ 2 + 2) := by
  unfold fcc3G; ring

/-- **FCC reciprocity `G(−n) = −G(n−1)`** (Conway–Sloane Thm. 2.4 for `d = 3`, with `i(n) = G(n−1)`
because the FCC lattice is well-coordinated, Thm. 2.6). Cited result: conway-sloane1997#theorem:2.4 -/
theorem fcc_reciprocity (n : ℤ) : fcc3G (-n) = -fcc3G (n - 1) := by
  unfold fcc3G; ring

/-- **Conway–Sloane (3.7)/(3.8) for `A₃`:** `S(n) = Σₖ C(3,k)² C(n−k+2, 2) = 10n² + 2` for `n ≥ 1`.
The coefficients `1, 9, 9, 1` are the coordinator polynomial `Σ C(3,k)² xᵏ`, which is also
Ardila–Beck–Hoşten–Pfeifle–Seashore Thm. 13 for `n = 3`.
Cited result: conway-sloane1997#equation:3.7; arxiv-0809.5123v1#theorem:13 -/
theorem a3_coordinator (n : ℕ) (hn : 1 ≤ n) :
    ∑ k ∈ range 4, (Nat.choose 3 k) ^ 2 * Nat.choose (n + 2 - k) 2 = 10 * n ^ 2 + 2 := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  simp only [sum_range_succ, sum_range_zero, show Nat.choose 3 0 = 1 from rfl,
    show Nat.choose 3 1 = 3 from rfl, show Nat.choose 3 2 = 3 from rfl,
    show Nat.choose 3 3 = 1 from rfl, zero_add]
  have e0 : m + 1 + 2 - 0 = m + 3 := by omega
  have e1 : m + 1 + 2 - 1 = m + 2 := by omega
  have e2 : m + 1 + 2 - 2 = m + 1 := by omega
  have e3 : m + 1 + 2 - 3 = m := by omega
  rw [e0, e1, e2, e3]
  have key : ∀ k : ℕ, ((k.choose 2 : ℕ) : ℚ) = k * (k - 1) / 2 := fun k => Nat.cast_choose_two ℚ k
  have : ((1 ^ 2 * (m + 3).choose 2 + 3 ^ 2 * (m + 2).choose 2 + 3 ^ 2 * (m + 1).choose 2
      + 1 ^ 2 * m.choose 2 : ℕ) : ℚ) = ((10 * (m + 1) ^ 2 + 2 : ℕ) : ℚ) := by
    push_cast [key]; ring
  exact_mod_cast this

/-! ## The cuboctahedron count, for every `R` -/

/-- `|a − b|` on `ℕ`. -/
def ad (a b : ℕ) : ℕ := (a - b) + (b - a)

/-- Cuboctahedron sites `{x ∈ ℤ³ : Σxᵢ even, |xᵢ| ≤ R, Σ|xᵢ| ≤ 2R}`, as `aᵢ = xᵢ + R ∈ [0, 2R]`.
The definition of F8's `f8_fcc_counts.lean` (`QOU.MTower.F8.FCC.cub`). -/
def cub (R : ℕ) : List (ℕ × ℕ × ℕ) :=
  ((List.range (2 * R + 1)).flatMap fun a => (List.range (2 * R + 1)).flatMap fun b =>
    (List.range (2 * R + 1)).map fun c => (a, b, c)).filter
    fun p => (p.1 + p.2.1 + p.2.2 + R) % 2 == 0 && ad p.1 R + ad p.2.1 R + ad p.2.2 R ≤ 2 * R

set_option maxRecDepth 8000 in
/-- Kernel count at `R = 0, 1, 2, 3`: `1, 13, 55, 147`. -/
theorem cub_length_small :
    (cub 0).length = 1 ∧ (cub 1).length = 13 ∧ (cub 2).length = 55 ∧ (cub 3).length = 147 := by
  decide

/-- **The cuboctahedron's Ehrhart statement** (Beck–Robins Thm. 3.8 with Cor. 3.15 for `t = 0`,
applied to the cuboctahedron, a lattice polytope of the FCC lattice whose `R`-th dilate's lattice
points are `cub R`; Conway–Sloane p. 2374 identify it as the FCC crystal ball): the count is a
polynomial of degree at most `3` in `R`, for all `R ≥ 0`.
Cited result: beck-robins2015#theorem:3.8; conway-sloane1997#display:p2374-fcc -/
def CuboctahedronEhrhart : Prop :=
  ∃ p : Polynomial ℚ, p.natDegree ≤ 3 ∧ ∀ R : ℕ, ((cub R).length : ℚ) = p.eval (R : ℚ)

/-- **The FCC crystal-ball count for every `R`, from Ehrhart plus four kernel values:**
`3 · #cub R = (2R+1)(5R²+5R+3)`. -/
theorem cub_count_all (hE : CuboctahedronEhrhart) (R : ℕ) :
    3 * (cub R).length = (2 * R + 1) * (5 * R ^ 2 + 5 * R + 3) := by
  obtain ⟨p, hdeg, hp⟩ := hE
  -- the cubic `G(X) = (2X+1)(5X²+5X+3)/3`
  set G : Polynomial ℚ := Polynomial.C (1 / 3 : ℚ) *
    ((2 * Polynomial.X + 1) * (5 * Polynomial.X ^ 2 + 5 * Polynomial.X + 3)) with hG
  have hGdeg : G.natDegree ≤ 3 := by
    rw [hG]
    refine (Polynomial.natDegree_C_mul_le _ _).trans ?_
    refine (Polynomial.natDegree_mul_le).trans ?_
    have h1 : (2 * Polynomial.X + 1 : Polynomial ℚ).natDegree ≤ 1 := by
      compute_degree
    have h2 : (5 * Polynomial.X ^ 2 + 5 * Polynomial.X + 3 : Polynomial ℚ).natDegree ≤ 2 := by
      compute_degree
    omega
  -- `p` and `G` agree at `0, 1, 2, 3`
  have hsmall := cub_length_small
  have hagree : ∀ x ∈ ({0, 1, 2, 3} : Finset ℚ), p.eval x = G.eval x := by
    intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl
    · have := hp 0; simp only [hsmall.1] at this; push_cast at this; rw [← this]; norm_num [hG]
    · have := hp 1; simp only [hsmall.2.1] at this; push_cast at this; rw [← this]; norm_num [hG]
    · have := hp 2; simp only [hsmall.2.2.1] at this; push_cast at this; rw [← this]; norm_num [hG]
    · have := hp 3; simp only [hsmall.2.2.2] at this; push_cast at this; rw [← this]; norm_num [hG]
  have hpG : p = G := by
    apply Polynomial.eq_of_degree_sub_lt_of_eval_finset_eq ({0, 1, 2, 3} : Finset ℚ)
    · calc (p - G).degree ≤ 3 := by
            refine (Polynomial.degree_sub_le _ _).trans (max_le ?_ ?_) <;>
              exact Polynomial.degree_le_of_natDegree_le (by assumption)
        _ < ({0, 1, 2, 3} : Finset ℚ).card := by norm_num
    · exact hagree
  have h := hp R
  rw [hpG, hG] at h
  simp only [Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_add, Polynomial.eval_pow,
    Polynomial.eval_X, Polynomial.eval_ofNat, Polynomial.eval_one] at h
  have h3 : ((3 * (cub R).length : ℕ) : ℚ) = (((2 * R + 1) * (5 * R ^ 2 + 5 * R + 3) : ℕ) : ℚ) := by
    push_cast; rw [h]; ring
  exact_mod_cast h3

/-! ## The FCC lattice Green function at `z = 1` (Watson; Guttmann §1.1) -/

/-- FCC structure function `λ(k) = (cos k₁ cos k₂ + cos k₂ cos k₃ + cos k₁ cos k₃)/3`. -/
noncomputable def fccLambda (k : Fin 3 → ℝ) : ℝ :=
  (Real.cos (k 0) * Real.cos (k 1) + Real.cos (k 1) * Real.cos (k 2)
    + Real.cos (k 0) * Real.cos (k 2)) / 3

/-- **Watson's FCC integral**, in the corrected form:
`(2π)⁻³ ∫_{[−π,π]³} dk / (1 − λ(k)) = 9 Γ(1/3)⁶ / (2^{14/3} π⁴) ≈ 1.344661`.
Guttmann (arXiv v1, p. 4) prints the prefactor `9/(4π³)`, which is wrong (it evaluates to 26.82);
see `guttmann2010.errata[]`.
Ref: [guttmann2010] §1.1, p. 4 (corrected). Cited result: arxiv-1004.1435v1#display:p4-watson -/
def WatsonFCC : Prop :=
  (2 * Real.pi)⁻¹ ^ 3 * ∫ k in Set.pi Set.univ (fun _ : Fin 3 => Set.Icc (-Real.pi) Real.pi),
      1 / (1 - fccLambda k)
    = 9 * Real.Gamma (1 / 3) ^ 6 / ((2 : ℝ) ^ ((14 : ℝ) / 3) * Real.pi ^ 4)

end MathlibExt.CitedLattice
