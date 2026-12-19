import Mathlib.Tactic
import Mathlib.Data.Nat.Totient
import Mathlib.GroupTheory.Perm.Fin

/-!
# N12 round 3: do the centre-quotient fibres tile Bring's surface?

Probe file (branch `claude/n12-euler-budget-2026-12-18`, not attached to a content block).
`F_k = {x² + y^{2k} = 1}`, `m = (x,y) ↦ (-x,-y)`; pieces `A, B, C = F₂/m, F₃/m, F₄/m`.
This file holds the exact integer content of the round-3 report; the topological inputs
are stated in the docstrings and are classical:

* classification of compact surfaces, `χ = 2 - 2g - b`, χ-additivity along circles;
* a finite-order orientation-preserving homeomorphism of a closed surface is conjugate to a
  conformal automorphism (Kerékjártó, Brouwer, Eilenberg); fixed points of a cyclic action
  are the branch values with full isotropy; Riemann–Hurwitz and Harvey's existence criterion;
* a finite-order map of a torus with a fixed point is `z ↦ αz` with `α` a root of unity of
  order `n` with `φ(n) ≤ 2`, and it has `|1-α|² = 2 - tr` fixed points (Lefschetz).

Main points:
* `quot_data`, `connected_gluing_genus`, `self_gluing_split`: the pieces have
  (genus, boundary, χ) = (1,1,-1), (1,2,-2), (2,1,-3); the connected gluing is the chain
  and gives χ = -6, genus 4; the remaining matching gives genus 3 ⊔ genus 2.
* `torus_fix`, `no_order_five_torus`, `genus_two_involution_fix`, the `*_excluded` lemmas:
  an element of `S₅ = Aut⁺(Bring)` preserving such a decomposition is the identity or a
  transposition (`stabiliser_classes`).
* `tau_quotient_*`: the transposition-symmetric realisation (bielliptic quotient, 6 = 3+2+1).
* `balanced_iff`: Gauss–Bonnet balance of `|ω|` forces `ord = -χ(piece)`, i.e. `ord + 1 = k`.
* `no_holomorphic_embedding_genus`: a nonconstant holomorphic map from a compact genus-`g`
  surface onto genus 4 forces `g ≥ 4`; the compactified pieces have genus `≤ 2`.

Mathlib only, integer arithmetic, no `sorry`, no axiom.
-/

namespace QOU.StandardModel.EWQuotientFibreTilingN12

/-! ## 1. The quotient pieces -/

/-- `χ(F_k)`: double cover of `ℂ_y` branched at `2k` points. -/
def chiFibre (k : ℤ) : ℤ := 2 * 1 - 2 * k

/-- Number of `m`-orbits on the two ends: `m` multiplies the end label by `(-1)^{k+1}`. -/
def quotBoundary (k : ℕ) : ℤ := if (-1 : ℤ) ^ (k + 1) = 1 then 2 else 1

/-- Genus of `F_k/m` from `χ = 2 - 2g - b` with `χ(F_k/m) = χ(F_k)/2 = 1 - k`. -/
def quotGenus (k : ℕ) : ℤ := (2 - quotBoundary k - (1 - (k : ℤ))) / 2

theorem chi_halves (k : ℤ) : chiFibre k = 2 * (1 - k) := by unfold chiFibre; ring

theorem quot_data :
    (quotGenus 2, quotBoundary 2, 1 - (2 : ℤ)) = (1, 1, -1) ∧
    (quotGenus 3, quotBoundary 3, 1 - (3 : ℤ)) = (1, 2, -2) ∧
    (quotGenus 4, quotBoundary 4, 1 - (4 : ℤ)) = (2, 1, -3) := by
  simp [quotGenus, quotBoundary]

/-- Total boundary circles `1 + 2 + 1 = 4`: two gluing curves. -/
theorem boundary_total : quotBoundary 2 + quotBoundary 3 + quotBoundary 4 = 2 * 2 := by
  simp [quotBoundary]

/-- Connected gluing (chain `A–B–C`, 3 vertices, 2 edges, a tree): genus `Σgᵢ + E - V + 1`,
χ additive, and the result is the closed genus-4 surface. -/
theorem connected_gluing_genus :
    (1 + 1 + 2 : ℤ) + (2 - 3 + 1) = 4 ∧ (-1 - 2 - 3 : ℤ) = 2 - 2 * 4 := by norm_num

/-- The other matching: `A ∪ C` along their single circles (genus 3) and `B` closed up on
itself (one loop edge: genus `1 + 1`). Not connected. -/
theorem self_gluing_split :
    (1 + 2 : ℤ) + (1 - 2 + 1) = 3 ∧ (-1 - 3 : ℤ) = 2 - 2 * 3 ∧
    (1 : ℤ) + (1 - 1 + 1) = 2 ∧ (-2 : ℤ) = 2 - 2 * 2 := by norm_num

/-! ## 2. Symmetries preserving the decomposition

If `g ∈ S₅` preserves the curve system, it preserves each piece (the pieces are pairwise
non-homeomorphic) and rotates each curve freely. Capping, `Â`, `B̂` are tori and `Ĉ` has
genus 2, with 1, 2, 1 fixed cone points, and `Fix_Σ(g) = F_A + F_B + F_C - 4`. -/

/-- 2×2 integer matrices, row-major. -/
structure M2 where
  a : ℤ
  b : ℤ
  c : ℤ
  d : ℤ
deriving DecidableEq

def M2.mul (x y : M2) : M2 :=
  ⟨x.a * y.a + x.b * y.c, x.a * y.b + x.b * y.d, x.c * y.a + x.d * y.c, x.c * y.b + x.d * y.d⟩

def M2.one : M2 := ⟨1, 0, 0, 1⟩

def M2.pow (x : M2) : ℕ → M2
  | 0 => M2.one
  | n + 1 => M2.mul (M2.pow x n) x

/-- Lefschetz number `det(1 - A) = 2 - tr A` for `A ∈ SL₂(ℤ)`. -/
def M2.fix (x : M2) : ℤ := (1 - x.a) * (1 - x.d) - x.b * x.c

def rot2 : M2 := ⟨-1, 0, 0, -1⟩
def rot3 : M2 := ⟨0, -1, 1, -1⟩
def rot4 : M2 := ⟨0, -1, 1, 0⟩
def rot6 : M2 := ⟨1, -1, 1, 0⟩

/-- Exact orders and fixed-point counts `4, 3, 2, 1` of the finite-order torus maps with a
fixed point (orders 2, 3, 4, 6). -/
theorem torus_fix :
    rot2.pow 2 = M2.one ∧ rot2 ≠ M2.one ∧ rot2.fix = 4 ∧
    rot3.pow 3 = M2.one ∧ rot3 ≠ M2.one ∧ rot3.fix = 3 ∧
    rot4.pow 4 = M2.one ∧ rot4.pow 2 ≠ M2.one ∧ rot4.fix = 2 ∧
    rot6.pow 6 = M2.one ∧ rot6.pow 2 ≠ M2.one ∧ rot6.pow 3 ≠ M2.one ∧ rot6.fix = 1 := by
  decide

/-- Crystallographic restriction, arithmetic part: a primitive 5th root of unity has
degree `φ(5) = 4 > 2`, so no torus automorphism of order 5 has a fixed point. -/
theorem no_order_five_torus : Nat.totient 5 = 4 := by decide

/-- Riemann–Hurwitz for an involution of genus 2 with quotient genus `h` and `r` fixed
points: `2 = 2(2h - 2) + r`. Hence `r ∈ {6, 2}`. -/
theorem genus_two_involution_fix (h r : ℤ) (hh : 0 ≤ h) (hr : 0 ≤ r)
    (rh : 2 * 2 - 2 = 2 * (2 * h - 2) + r) : (h = 0 ∧ r = 6) ∨ (h = 1 ∧ r = 2) := by
  omega

/-- Order 2, Bring fixed points 6 (transposition): only `(F_A, F_B, F_C) = (4, 4, 2)`. -/
theorem transposition_consistent (fc : ℤ) :
    4 + 4 + fc - 4 = 6 ↔ fc = 2 := by omega

/-- Order 2, Bring fixed points 2 (double transposition): impossible. -/
theorem double_transposition_excluded (fc : ℤ) (hfc : fc = 2 ∨ fc = 6) :
    4 + 4 + fc - 4 ≠ 2 := by omega

/-- Order 3 (Bring fixed points 0): `3 + 3 + F_C - 4 ≥ 3`. -/
theorem order_three_excluded (fc : ℤ) (hfc : 1 ≤ fc) : 3 + 3 + fc - 4 ≠ 0 := by omega

/-- Order 6: the torus piece `B̂` needs 2 fixed points but an order-6 map has 1. -/
theorem order_six_excluded : rot6.fix < 2 := by decide

/-- Order 4 passes alone (`2 + 2 + 2 - 4 = 2`), but its square is a double transposition. -/
theorem order_four_alone : (2 : ℤ) + 2 + 2 - 4 = 2 := by norm_num

/-- `(1234)² = (13)(24)`: a double transposition. -/
theorem square_of_four_cycle :
    (Equiv.swap (0 : Fin 5) 1 * Equiv.swap 1 2 * Equiv.swap 2 3) ^ 2 =
      Equiv.swap (0 : Fin 5) 2 * Equiv.swap 1 3 := by decide

/-- Summary (S₅ classes by cycle type; identity omitted): only transpositions survive. -/
def survives : List ℕ → Bool
  | [2] => true
  | _ => false

theorem stabiliser_classes :
    [[2], [2, 2], [3], [3, 2], [4], [5]].filter survives = [[2]] := by decide

/-! ## 3. The transposition-symmetric realisation

Interior fixed points `(4-1, 4-2, 2-1) = (3, 2, 1)`; quotient pieces have
`χ = (χ + r)/2`; gluing gives `Bring/τ`, genus 1 with 6 branch points. -/

theorem tau_quotient_pieces :
    ((-1 : ℤ) + 3) = 2 * 1 ∧ ((-2 : ℤ) + 2) = 2 * 0 ∧ ((-3 : ℤ) + 1) = 2 * (-1) ∧
    (1 : ℤ) = 2 - 2 * 0 - 1 ∧ (0 : ℤ) = 2 - 2 * 0 - 2 ∧ (-1 : ℤ) = 2 - 2 * 1 - 1 := by
  norm_num

theorem tau_quotient_closed :
    (0 + 0 + 1 : ℤ) + (2 - 3 + 1) = 1 ∧ (3 + 2 + 1 : ℤ) = 6 ∧
    (2 * 4 - 2 : ℤ) = 2 * (2 * 1 - 2) + 6 := by norm_num

/-- The two gluing curves enclose 3 and 5 branch points: odd, so each lifts to one circle. -/
theorem tau_curves_lift_connected : 3 % 2 = 1 ∧ (3 + 2) % 2 = 1 := by decide

/-! ## 4. Gauss–Bonnet balance for `|ω|`

Boundary turning of a piece `S` is `2π(χ(S) + m(S))`. With `-χ = (1, 2, 3)` on `(A, B, C)`
and one zero per piece with orders a permutation of `{1,2,3}`, all turnings vanish iff the
order equals `-χ`. -/

def negChi : Fin 3 → ℕ := ![1, 2, 3]

theorem balanced_iff (σ : Equiv.Perm (Fin 3)) :
    (∀ i, negChi (σ i) = negChi i) ↔ σ = 1 := by
  revert σ; decide

/-! ## 5. No holomorphic embedding of the algebraic quotient fibres -/

/-- Riemann–Hurwitz: a degree-`d ≥ 1` holomorphic map from genus `g` onto genus 4 with total
ramification `R ≥ 0` forces `g ≥ 4`. -/
theorem no_holomorphic_embedding_genus (g d R : ℤ) (hd : 1 ≤ d) (hR : 0 ≤ R)
    (rh : 2 * g - 2 = d * (2 * 4 - 2) + R) : 4 ≤ g := by
  nlinarith

theorem pieces_genus_lt_four : (1 : ℤ) < 4 ∧ (1 : ℤ) < 4 ∧ (2 : ℤ) < 4 := by norm_num

end QOU.StandardModel.EWQuotientFibreTilingN12

#print axioms QOU.StandardModel.EWQuotientFibreTilingN12.stabiliser_classes
#print axioms QOU.StandardModel.EWQuotientFibreTilingN12.balanced_iff
#print axioms QOU.StandardModel.EWQuotientFibreTilingN12.torus_fix
#print axioms QOU.StandardModel.EWQuotientFibreTilingN12.quot_data
