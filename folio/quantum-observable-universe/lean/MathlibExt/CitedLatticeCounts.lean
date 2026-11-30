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
| `beck-robins2015#theorem:3.8` | Ehrhart: `#(tP ∩ ℤᵈ)` is a polynomial of degree `d` | general `d`: named hypothesis `EhrhartTheorem` (Mathlib has no Ehrhart theory); **cuboctahedron instance proved** (`cuboctahedronEhrhart_holds`) |
| `beck-robins2015#theorem:4.1` | Ehrhart–Macdonald reciprocity | named hypothesis `EhrhartMacdonaldReciprocity` |
| `conway-sloane1997#display:p2374-fcc` | FCC: `3G(n) = (2n+1)(5n²+5n+3)`, `S(n) = 10n²+2`, `G(−n) = −G(n−1)` | proved (`fcc_shell`, `fcc_reciprocity`) |
| `conway-sloane1997#theorem:2.4` | crystal-ball counts are Ehrhart polynomials with `g(−n) = (−1)ᵈ i(n)` | FCC instance proved (`fcc_reciprocity`); general form is BR 4.1 |
| `conway-sloane1997#equation:3.7` | `A_d` coordinator polynomial `Σ C(d,k)² xᵏ` | `d = 3` proved (`a3_coordinator`) |
| `arxiv-0809.5123v1#theorem:13` (Ardila et al.) | the same coordinator polynomial, from a unimodular triangulation | linkage: same statement as CS (3.7) |
| `arxiv-1004.1435v1#display:p4-watson` (Guttmann; Watson) | FCC Watson integral `P(0;1) = 9Γ(1/3)⁶/(2^{14/3}π⁴)` (corrected; v1 misprints it) | named hypothesis `WatsonFCC` |
| `arxiv-1004.1435v1#equation:22` | `P_fcc(z)` is a squared Heun function | not stated: Mathlib has no Heun functions |

## The cuboctahedron count for every `R`

`cub R` lists the FCC points of the cuboctahedron `{x ∈ ℤ³ : Σxᵢ even, |xᵢ| ≤ R, Σ|xᵢ| ≤ 2R}`
(the definition of F8's `f8_fcc_counts.lean`, branch `claude/mtower-f8-tower-network`).
`cub_count_all_unconditional` proves `3 · #cub R = (2R+1)(5R²+5R+3)` for **every** `R` directly
(fold by `|·|`, then closed forms for the three nested sums), and `cuboctahedronEhrhart_holds`
discharges the Ehrhart statement `CuboctahedronEhrhart` for this polytope. The older route,
`cub_count_all` (Ehrhart hypothesis plus four kernel values), is kept.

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

/-! ## A direct proof of the cuboctahedron count (Ehrhart's theorem for this polytope)

Mathlib has no Ehrhart theory, so the Ehrhart statement for the cuboctahedron is proved here
directly, instantiating Beck–Robins Thm. 3.8 (Cited result: beck-robins2015#theorem:3.8).

Folding each coordinate `a ↦ |a − R|` (weight `1` at `0`, `2` elsewhere, `fold_abs`), the count is

  `#cub(R) = Σ_{i,j,k ≤ R} w(i)w(j)w(k) · [i+j+k even ∧ i+j+k ≤ 2R]`   (`cub_length_eq_foldSum`).

The innermost sum is the number of `x₃ ∈ [−m, m]` of a given parity, `m = min(R, 2R − i − j)`
(`inner_eq`); the middle sum has the closed form `R(2(R−i)+1) + (R−i+1) + i(2R+1−i)`
(`middle_eq`); the outer sum is `Σ_{t<R}(A − 4t − 2t²)` (`poly_sum`). -/

/-! ### Step 1: the list count as a triple sum -/

theorem list_sum_map_range (n : ℕ) (f : ℕ → ℕ) :
    ((List.range n).map f).sum = ∑ i ∈ range n, f i := by
  induction n with
  | zero => simp
  | succ n ih => rw [List.range_succ, List.map_append, List.sum_append, ih, sum_range_succ]; simp

theorem countP_eq_sum {α : Type*} (l : List α) (p : α → Bool) :
    l.countP p = (l.map fun x => if p x then 1 else 0).sum := by
  induction l with
  | nil => simp
  | cons x l ih => by_cases h : p x <;> simp [h, ih, add_comm]

/-- The indicator, in the original coordinates. -/
def cubInd (R a b c : ℕ) : ℕ :=
  if (a + b + c + R) % 2 = 0 ∧ ad a R + ad b R + ad c R ≤ 2 * R then 1 else 0

theorem cub_length_eq_sum (R : ℕ) :
    (cub R).length = ∑ a ∈ range (2 * R + 1), ∑ b ∈ range (2 * R + 1),
      ∑ c ∈ range (2 * R + 1), cubInd R a b c := by
  rw [cub, ← List.countP_eq_length_filter, List.countP_flatMap, list_sum_map_range]
  refine sum_congr rfl fun a _ => ?_
  simp only [Function.comp_apply]
  rw [List.countP_flatMap, list_sum_map_range]
  refine sum_congr rfl fun b _ => ?_
  simp only [Function.comp_apply]
  rw [List.countP_map, countP_eq_sum, list_sum_map_range]
  refine sum_congr rfl fun c _ => ?_
  simp [cubInd, Function.comp_apply]

/-! ### Step 2: fold_abs `a ↦ |a − R|` -/

/-- Weights: `sgnW 0 = 1`, `sgnW (t+1) = 2` (the two signs of a nonzero coordinate). -/
def sgnW : ℕ → ℕ
  | 0 => 1
  | _ + 1 => 2

theorem fold_abs (R : ℕ) (g : ℕ → ℕ) :
    ∑ a ∈ range (2 * R + 1), g (ad a R) = ∑ i ∈ range (R + 1), sgnW i * g i := by
  rw [show 2 * R + 1 = R + (R + 1) by ring, sum_range_add]
  have h1 : ∑ a ∈ range R, g (ad a R) = ∑ t ∈ range R, g (t + 1) := by
    rw [← sum_range_reflect (fun t => g (t + 1)) R]
    refine sum_congr rfl fun a ha => ?_
    have := mem_range.mp ha
    congr 1; unfold ad; omega
  have h2 : ∑ x ∈ range (R + 1), g (ad (R + x) R) = ∑ x ∈ range (R + 1), g x :=
    sum_congr rfl fun x _ => by congr 1; unfold ad; omega
  rw [h1, h2, sum_range_succ', sum_range_succ' (fun i => sgnW i * g i)]
  simp only [sgnW, one_mul, two_mul, sum_add_distrib]
  ring

/-- The indicator in folded coordinates `i, j, k ≤ R`. -/
def foldInd (R i j k : ℕ) : ℕ := if (i + j + k) % 2 = 0 ∧ i + j + k ≤ 2 * R then 1 else 0

theorem cubInd_eq (R a b c : ℕ) : cubInd R a b c = foldInd R (ad a R) (ad b R) (ad c R) := by
  unfold cubInd foldInd
  have : ((a + b + c + R) % 2 = 0 ↔ (ad a R + ad b R + ad c R) % 2 = 0) := by unfold ad; omega
  simp only [this]

/-- The folded weighted sum. -/
def foldSum (R : ℕ) : ℕ :=
  ∑ i ∈ range (R + 1), sgnW i * ∑ j ∈ range (R + 1), sgnW j * ∑ k ∈ range (R + 1), sgnW k * foldInd R i j k

theorem cub_length_eq_foldSum (R : ℕ) : (cub R).length = foldSum R := by
  rw [cub_length_eq_sum, foldSum]
  simp only [cubInd_eq]
  rw [← fold_abs R (fun i => ∑ j ∈ range (R + 1), sgnW j * ∑ k ∈ range (R + 1), sgnW k * foldInd R i j k)]
  refine sum_congr rfl fun a _ => ?_
  rw [← fold_abs R (fun j => ∑ k ∈ range (R + 1), sgnW k * foldInd R (ad a R) j k)]
  refine sum_congr rfl fun b _ => ?_
  rw [← fold_abs R (fun k => foldInd R (ad a R) (ad b R) k)]

/-! ### Step 3: the innermost sum -/

/-- Number of `x ∈ [−m, m]` with `x ≡ p (mod 2)`. -/
def parCount (m p : ℕ) : ℕ := if m % 2 = p then m + 1 else m

theorem wsum_parity (p : ℕ) (hp : p < 2) : ∀ m : ℕ,
    ∑ k ∈ range (m + 1), sgnW k * (if k % 2 = p then 1 else 0) = parCount m p
  | 0 => by interval_cases p <;> simp [sgnW, parCount]
  | m + 1 => by
    rw [sum_range_succ, wsum_parity p hp m, show sgnW (m + 1) = 2 from rfl]
    unfold parCount
    split_ifs <;> omega

theorem sum_trunc (R m : ℕ) (hm : m ≤ R) (h : ℕ → ℕ) :
    ∑ k ∈ range (R + 1), (if k ≤ m then h k else 0) = ∑ k ∈ range (m + 1), h k := by
  rw [show R + 1 = (m + 1) + (R - m) by omega, sum_range_add]
  rw [sum_congr rfl fun k hk => if_pos (by have := mem_range.mp hk; omega)]
  rw [sum_eq_zero fun x _ => if_neg (by omega), add_zero]

theorem inner_eq (R s : ℕ) (hs : s ≤ 2 * R) :
    ∑ k ∈ range (R + 1), sgnW k * (if (s + k) % 2 = 0 ∧ s + k ≤ 2 * R then 1 else 0)
      = parCount (min R (2 * R - s)) (s % 2) := by
  rw [← wsum_parity (s % 2) (Nat.mod_lt _ (by norm_num)) (min R (2 * R - s)),
    ← sum_trunc R (min R (2 * R - s)) (min_le_left _ _)]
  refine sum_congr rfl fun k hk => ?_
  have := mem_range.mp hk
  split_ifs <;> first | rfl | omega

/-! ### Step 4: the middle sum -/

theorem sgnW_sum (n : ℕ) : ∑ j ∈ range (n + 1), sgnW j = 2 * n + 1 := by
  induction n with
  | zero => simp [sgnW]
  | succ n ih => rw [sum_range_succ, ih]; simp [sgnW]; ring

theorem tail_sum (R : ℕ) : ∀ i, i ≤ R → (∑ x ∈ range i, 2 * (R - x)) + i * i = i * (2 * R + 1)
  | 0, _ => by simp
  | i + 1, h => by
    rw [sum_range_succ]
    have := tail_sum R i (by omega)
    zify [show i ≤ R by omega] at this ⊢
    linear_combination this

/-- The middle closed form `midSum(i) = R(2(R−i)+1) + (R−i+1) + i(2R+1−i)`. -/
def midSum (R i : ℕ) : ℕ := R * (2 * (R - i) + 1) + (R - i + 1) + i * (2 * R + 1 - i)

theorem middle_eq (R i : ℕ) (hi : i ≤ R) :
    ∑ j ∈ range (R + 1), sgnW j * parCount (min R (2 * R - (i + j))) ((i + j) % 2) = midSum R i := by
  rw [show R + 1 = (R - i + 1) + i by omega, sum_range_add]
  -- part A: `j ≤ R − i`
  have hA : ∑ j ∈ range (R - i + 1), sgnW j * parCount (min R (2 * R - (i + j))) ((i + j) % 2)
      = R * (2 * (R - i) + 1) + (R - i + 1) := by
    have hpt : ∀ j ∈ range (R - i + 1), sgnW j * parCount (min R (2 * R - (i + j))) ((i + j) % 2)
        = R * sgnW j + sgnW j * (if j % 2 = (R - i) % 2 then 1 else 0) := by
      intro j hj
      have := mem_range.mp hj
      rw [show min R (2 * R - (i + j)) = R by omega]
      unfold parCount
      have hiff : (R % 2 = (i + j) % 2 ↔ j % 2 = (R - i) % 2) := by omega
      by_cases hc : R % 2 = (i + j) % 2
      · rw [if_pos hc, if_pos (hiff.mp hc)]; ring
      · rw [if_neg hc, if_neg (fun h => hc (hiff.mpr h))]; ring
    rw [sum_congr rfl hpt, sum_add_distrib, ← mul_sum, sgnW_sum,
      wsum_parity _ (Nat.mod_lt _ (by norm_num)), parCount, if_pos rfl]
  -- part B: `j = R − i + 1 + x`, `x < i`
  have hB : ∑ x ∈ range i, sgnW (R - i + 1 + x) * parCount (min R (2 * R - (i + (R - i + 1 + x))))
      ((i + (R - i + 1 + x)) % 2) = ∑ x ∈ range i, 2 * (R - x) := by
    refine sum_congr rfl fun x hx => ?_
    have := mem_range.mp hx
    rw [show R - i + 1 + x = (R - i + x) + 1 by omega]
    simp only [sgnW]
    rw [show min R (2 * R - (i + (R - i + x + 1))) = R - 1 - x by omega]
    unfold parCount
    rw [if_pos (by omega)]
    congr 1; omega
  rw [hA, hB]
  have ht := tail_sum R i hi
  unfold midSum
  zify [hi, show i ≤ 2 * R + 1 by omega] at ht ⊢
  linear_combination ht

/-! ### Step 5: the outer sum -/

theorem foldSum_eq_sum_midSum (R : ℕ) : foldSum R = ∑ i ∈ range (R + 1), sgnW i * midSum R i := by
  unfold foldSum
  refine sum_congr rfl fun i hi => ?_
  have hiR := Nat.lt_succ_iff.mp (mem_range.mp hi)
  congr 1
  rw [← middle_eq R i hiR]
  refine sum_congr rfl fun j hj => ?_
  have hjR := Nat.lt_succ_iff.mp (mem_range.mp hj)
  congr 1
  rw [← inner_eq R (i + j) (by omega)]
  refine sum_congr rfl fun k _ => ?_
  simp only [foldInd, add_assoc]

theorem poly_sum (A : ℤ) (n : ℕ) :
    3 * ∑ t ∈ range n, (A - 4 * (t : ℤ) - 2 * (t : ℤ) ^ 2)
      = 3 * n * A - 6 * n * (n - 1) - n * (n - 1) * (2 * n - 1) := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_range_succ, mul_add, ih]; push_cast; ring

theorem midSum_succ (R t : ℕ) (ht : t < R) :
    ((sgnW (t + 1) * midSum R (t + 1) : ℕ) : ℤ) = 2 * (2 * R ^ 2 + 2 * R) - 4 * t - 2 * t ^ 2 := by
  obtain ⟨r, rfl⟩ : ∃ r, R = t + 1 + r := ⟨R - (t + 1), by omega⟩
  simp only [sgnW, midSum]
  rw [show t + 1 + r - (t + 1) = r by omega, show 2 * (t + 1 + r) + 1 - (t + 1) = t + 2 * r + 2 by omega]
  push_cast
  ring

theorem three_foldSum (R : ℕ) : (3 * foldSum R : ℤ) = (2 * R + 1) * (5 * R ^ 2 + 5 * R + 3) := by
  have hT : (foldSum R : ℤ) = (midSum R 0 : ℤ)
      + ∑ t ∈ range R, ((2 * (2 * R ^ 2 + 2 * R) : ℤ) - 4 * t - 2 * t ^ 2) := by
    rw [foldSum_eq_sum_midSum, sum_range_succ', Nat.cast_add, add_comm]
    simp only [sgnW, one_mul]
    push_cast
    congr 1
    exact sum_congr rfl fun t ht => by
      have := midSum_succ R t (mem_range.mp ht); push_cast [sgnW] at this; exact this
  have h0 : (midSum R 0 : ℤ) = 2 * R ^ 2 + 2 * R + 1 := by
    simp only [midSum, Nat.sub_zero, zero_mul, add_zero]; push_cast; ring
  rw [hT, mul_add, poly_sum, h0]
  ring

/-- **The FCC crystal-ball (cuboctahedron) count for every `R`, unconditionally:**
`3 · #cub R = (2R+1)(5R²+5R+3)`. Cited result: conway-sloane1997#display:p2374-fcc -/
theorem cub_count_all_unconditional (R : ℕ) :
    3 * (cub R).length = (2 * R + 1) * (5 * R ^ 2 + 5 * R + 3) := by
  have h := three_foldSum R
  rw [← cub_length_eq_foldSum] at h
  exact_mod_cast h

/-- **Ehrhart's theorem for the cuboctahedron, proved** (no hypothesis): the count is the cubic
`(2R+1)(5R²+5R+3)/3`. This discharges `CuboctahedronEhrhart`.
Cited result: beck-robins2015#theorem:3.8 (instantiated); conway-sloane1997#display:p2374-fcc -/
theorem cuboctahedronEhrhart_holds : CuboctahedronEhrhart := by
  refine ⟨Polynomial.C (1 / 3 : ℚ) *
    ((2 * Polynomial.X + 1) * (5 * Polynomial.X ^ 2 + 5 * Polynomial.X + 3)), ?_, fun R => ?_⟩
  · refine (Polynomial.natDegree_C_mul_le _ _).trans ?_
    refine (Polynomial.natDegree_mul_le).trans ?_
    have h1 : (2 * Polynomial.X + 1 : Polynomial ℚ).natDegree ≤ 1 := by compute_degree
    have h2 : (5 * Polynomial.X ^ 2 + 5 * Polynomial.X + 3 : Polynomial ℚ).natDegree ≤ 2 := by
      compute_degree
    omega
  · have h := cub_count_all_unconditional R
    have hq : ((3 * (cub R).length : ℕ) : ℚ) = (((2 * R + 1) * (5 * R ^ 2 + 5 * R + 3) : ℕ) : ℚ) := by
      rw [h]
    push_cast at hq
    simp only [Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_add, Polynomial.eval_pow,
      Polynomial.eval_X, Polynomial.eval_ofNat, Polynomial.eval_one]
    linear_combination hq / 3


/-! ## The FCC simplex site count, for every `R` -/

/-- Simplex sites `a(1,1,0) + b(1,0,1) + c(0,1,1)`, `a + b + c ≤ R` (F8's `tet`). -/
def tet (R : ℕ) : List (ℕ × ℕ × ℕ) :=
  (List.range (R + 1)).flatMap fun a => (List.range (R + 1 - a)).flatMap fun b =>
    (List.range (R + 1 - a - b)).map fun c => (a + b, a + c, b + c)

theorem tri_sum : ∀ m : ℕ, 2 * ∑ b ∈ range m, (m - b) = m * (m + 1)
  | 0 => by simp
  | m + 1 => by
    rw [sum_range_succ']
    have := tri_sum m
    simp only [Nat.sub_zero, show ∀ b, m + 1 - (b + 1) = m - b from fun b => by omega]
    rw [mul_add, this]; ring

/-- The nested count `Σ_{a<n} Σ_{b<n−a} (n−a−b)` is the tetrahedral number. -/
theorem tet_sum : ∀ n : ℕ,
    6 * ∑ a ∈ range n, ∑ b ∈ range (n - a), (n - a - b) = n * (n + 1) * (n + 2)
  | 0 => by simp
  | n + 1 => by
    rw [sum_range_succ']
    have ih := tet_sum n
    have ht := tri_sum (n + 1)
    simp only [Nat.sub_zero, show ∀ a, n + 1 - (a + 1) = n - a from fun a => by omega] at ht ⊢
    rw [mul_add, ih]
    linear_combination 3 * ht

/-- **FCC simplex sites for every `R`:** `#tet R = C(R+3, 3)`, i.e. `6 · #tet R = (R+1)(R+2)(R+3)`.
(F8 had this for `R ≤ 3` by kernel enumeration.) -/
theorem tet_count_all (R : ℕ) : 6 * (tet R).length = (R + 1) * (R + 2) * (R + 3) := by
  have h := tet_sum (R + 1)
  have hlen : (tet R).length = ∑ a ∈ range (R + 1), ∑ b ∈ range (R + 1 - a), (R + 1 - a - b) := by
    simp only [tet, List.length_flatMap, List.length_map, List.length_range, list_sum_map_range]
  rw [hlen, h]

theorem tet_count_choose (R : ℕ) : (tet R).length = Nat.choose (R + 3) 3 := by
  have h := tet_count_all R
  have hc : 6 * Nat.choose (R + 3) 3 = (R + 1) * (R + 2) * (R + 3) := by
    have := Nat.choose_mul_factorial_mul_factorial (show 3 ≤ R + 3 by omega)
    rw [show R + 3 - 3 = R by omega, show Nat.factorial 3 = 6 from rfl] at this
    have hf : Nat.factorial (R + 3) = (R + 3) * (R + 2) * (R + 1) * Nat.factorial R := by
      simp [Nat.factorial_succ]; ring
    rw [hf] at this
    have hpos := Nat.factorial_pos R
    nlinarith [this]
  omega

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
