/-
Copyright (c) 2026 litlfred. All rights reserved.
Audit: docs/audits/2026-12-18-muon-conditional-six-step.md (§4c)
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.FinCases

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Exact twisted torsions of the figure-eight knot exterior, N = 2, 4, 6

The figure-eight knot group is `⟨x, y | w x = y w⟩` with `w = x⁻¹ y x y⁻¹`. In the
generators `x, z = x y` its relator is the word (read left to right)

  `r₂ = x⁻¹ x⁻¹ z x z⁻¹ x z x⁻¹ z⁻¹ x x z⁻¹ x`.

The complete hyperbolic holonomy is `x ↦ X = [[1,1],[0,1]]`, `y ↦ Y = [[1,0],[−ω,1]]` with
`ω² + ω + 1 = 0`. For `ρ_N = Sym^{N−1}` of it (one of the two spin lifts, `±`: the lift `−`
sends the meridian `x` to `−Sym^{N−1}(X)` and keeps `z`), the twisted Reidemeister torsion
of the exterior is the Wada quotient

  `T_N = det Φ(∂r₂/∂x) / det(Φ(z) − 1)`.

Because a commutative ring has no division, the statements here are the cleared form

  `det Φ(∂r₂/∂x) = T_N · det(Φ(z) − 1)`,

over **any** commutative ring `R` containing a root `ω` of `ω² + ω + 1`, with

| N | `T_N⁺` | `T_N⁻` |
|---|---|---|
| 2 | −2 | 6 |
| 4 | 4 | 36 |
| 6 | −98 | 726 |

and, over the Eisenstein integers, `det(Φ(z) − 1) ≠ 0` (so `T_N` is the torsion itself).

## How operators are represented

The structural part (Fox calculus, the fundamental formula, naturality under ring maps) is
stated for an arbitrary ring `M` of operators and an arbitrary ring map; nothing in it uses
coordinates. The concrete operators are kernels `Kern n R = Fin n → Fin n → R` (the
coefficients of an operator on `Fin n → R`), with composition
`(A * B) i j = ∑ k, A i k * B k j` and unit `δ`, made into a ring here (`Kern.instRing`), and
the determinant `Kern.det` is defined here as the cofactor expansion along the first row
(Laplace), computed recursively over `R` with no division (fraction-free). The file proves
that this expansion is the Leibniz determinant (`Kern.det_eq_leibniz`). Every determinant in
the theorems below is this `Kern.det`.

## What Lean checks and what is supplied as data

*Checked in Lean (no data trusted):*
* the knot-group relation `w x = y w` for the 2×2 holonomy, over any `R` with `ω² + ω + 1 = 0`
  (`knot_relation`), and that the inverse kernels are inverses;
* the Fox fundamental formula `∂w/∂x·(Φx − 1) + ∂w/∂z·(Φz − 1) = Φ(w) − 1` for every word
  and every representation into any ring (`fox_fundamental`), by induction on the word;
* `Sym^{N−1}` is computed in Lean from the 2×2 kernels (`symPow`: coefficients of
  `(pX + rY)^{d−i}(qX + sY)^i`), and the Fox derivative `∂r₂/∂x` is computed in Lean from the
  word (`foxD`);
* that these computed kernels equal the printed literals, that `Φ(r₂) = 1` (the relator holds
  for `Sym^{N−1}`), the determinants, and the quotients, all by `decide +kernel` over the
  computable ring `Eis = ℤ[ω]` defined here (kernel evaluation; no `native_decide`);
* transport to an arbitrary `R` along the ring map `ℤ[ω] → R`, `ω ↦ ω` (`Eis.toRing`), using
  that `Kern.map`, `symPow`, `foxD`, `evalW` and `Kern.det` commute with ring maps.

*Supplied as data:* the literal kernels `SX…`, `AP…`, `AM…` and the integers `T_N` were printed
by an exact-arithmetic script (`lean-gen/gen_fig8.py` in the muon-conditional working folder).
Lean does not trust them: each literal is proved equal to the Lean-computed object.

*Also checked here:* `Kern.det` (the cofactor recursion) equals the Leibniz sum
`∑_σ sign σ ∏ᵢ M i (σ i)` over any commutative ring (`Kern.det_eq_leibniz`), so every
determinant below is the usual one; and the spin-lift bookkeeping on the ring side: the
longitude `y⁻¹ x y x⁻¹ x⁻¹ y x y⁻¹` goes to `[[−1, 4ω + 2], [0, −1]]` in both lifts (trace `−2`,
commuting with the meridian), while the meridian has trace `+2` in `ρ⁺` and `−2` in `ρ⁻`
(`holLong_eq`, `tr_holLong`, `tr_holLongMinus`, `tr_meridian_plus`, `tr_meridian_minus`).

*Cited, not proved here:*
* that the Wada quotient `det Φ(∂r/∂x) / det(Φ(z) − 1)` is the Reidemeister torsion of the
  exterior (its algebraic half, that the quotient is the reciprocal of the torsion of the
  presentation complex, is proved in `Fig8WadaKitano`): M. Wada, *Twisted Alexander polynomial for finitely presentable groups*,
  Topology 33 (1994) 241–256, doi:10.1016/0040-9383(94)90013-2; T. Kitano, *Twisted Alexander
  polynomial and Reidemeister torsion*, Pacific J. Math. 174 (1996) 431–442,
  doi:10.2140/pjm.1996.174.431;
* which of Park's spin structures (J. Park, *Reidemeister torsion, complex volume and Zograf
  infinite product for hyperbolic 3-manifolds*, Geom. Topol. 23 (2019) 3687–3734,
  arXiv:1712.08270, §5) carries the label `±`: Lean fixes the lifts by their meridian and
  longitude signs above; reading those signs as Park's `(ε_m, ε_ℓ)` is the citation.

`Sym^{N−1}` being multiplicative in general is not needed (each `Φ(r₂) = 1` is checked
directly). `N = 8` (`T₈⁺ = 9604`, `T₈⁻ = 72900`) is computed by the same script but not
checked here: the same `decide +kernel` pipeline at N = 8 ran out of memory (11 GB cap) on
2026-12-18.
-/

namespace QOU.MassTheory.MuonConditional.Fig8ExactTorsion

open scoped BigOperators

/-! ## Square kernels `Fin n → Fin n → R` as a ring -/

/-- A square kernel of size `n` over `R`: the coefficients `A i j` of an operator on
`Fin n → R` in the standard coordinates. Composition is `Kern.instMul`. -/
def Kern (n : ℕ) (R : Type*) : Type _ := Fin n → Fin n → R

namespace Kern

variable {n : ℕ} {R S : Type*}

/-- Two kernels are equal when all their entries are. -/
@[ext] theorem ext {A B : Kern n R} (h : ∀ i j, A i j = B i j) : A = B :=
  funext fun i => funext (h i)

instance [DecidableEq R] : DecidableEq (Kern n R) :=
  inferInstanceAs (DecidableEq (Fin n → Fin n → R))

/-- Kernels add entrywise. -/
instance [AddCommGroup R] : AddCommGroup (Kern n R) :=
  inferInstanceAs (AddCommGroup (Fin n → Fin n → R))

/-- A kernel from a list of rows (missing entries read as `0`). -/
def ofRows [Zero R] (l : List (List R)) : Kern n R := fun i j => (l.getD i []).getD j 0

section Ring

variable [Ring R]

/-- Composition of kernels: `(A * B) i j = ∑ k, A i k * B k j`. -/
instance instMul : Mul (Kern n R) := ⟨fun A B i j => ∑ k, A i k * B k j⟩

/-- The unit kernel `δ`. -/
instance instOne : One (Kern n R) := ⟨fun i j => if i = j then 1 else 0⟩

@[simp] theorem zero_apply (i j : Fin n) : (0 : Kern n R) i j = 0 := rfl
@[simp] theorem add_apply (A B : Kern n R) (i j : Fin n) : (A + B) i j = A i j + B i j := rfl
@[simp] theorem neg_apply (A : Kern n R) (i j : Fin n) : (-A) i j = -A i j := rfl
@[simp] theorem sub_apply (A B : Kern n R) (i j : Fin n) : (A - B) i j = A i j - B i j := rfl
theorem mul_apply (A B : Kern n R) (i j : Fin n) : (A * B) i j = ∑ k, A i k * B k j := rfl
theorem one_apply (i j : Fin n) : (1 : Kern n R) i j = if i = j then 1 else 0 := rfl

/-- `m` as the kernel `m·δ`. -/
instance instNatCast : NatCast (Kern n R) := ⟨fun m i j => if i = j then (m : R) else 0⟩

/-- `m` as the kernel `m·δ`. -/
instance instIntCast : IntCast (Kern n R) := ⟨fun m i j => if i = j then (m : R) else 0⟩

theorem natCast_apply (m : ℕ) (i j : Fin n) :
    (m : Kern n R) i j = if i = j then (m : R) else 0 := rfl
theorem intCast_apply (m : ℤ) (i j : Fin n) :
    (m : Kern n R) i j = if i = j then (m : R) else 0 := rfl

/-- Kernels over a ring form a ring under composition. Associativity is the exchange of two
finite sums; the unit laws are `∑ k, δ i k · A k j = A i j`. -/
instance instRing : Ring (Kern n R) :=
  { (inferInstance : AddCommGroup (Kern n R)) with
    mul := (· * ·)
    one := 1
    mul_assoc := fun A B C => by
      ext i j
      simp only [mul_apply, Finset.sum_mul, Finset.mul_sum, mul_assoc]
      exact Finset.sum_comm
    one_mul := fun A => by ext i j; simp [mul_apply, one_apply]
    mul_one := fun A => by ext i j; simp [mul_apply, one_apply]
    zero_mul := fun A => by ext i j; simp [mul_apply]
    mul_zero := fun A => by ext i j; simp [mul_apply]
    left_distrib := fun A B C => by
      ext i j; simp [mul_apply, mul_add, Finset.sum_add_distrib]
    right_distrib := fun A B C => by
      ext i j; simp [mul_apply, add_mul, Finset.sum_add_distrib]
    natCast_zero := by ext i j; simp [natCast_apply]
    natCast_succ := fun m => by
      ext i j; by_cases h : i = j <;> simp [h, natCast_apply, one_apply]
    intCast_ofNat := fun m => by
      ext i j; by_cases h : i = j <;> simp [h, natCast_apply, intCast_apply]
    intCast_negSucc := fun m => by
      ext i j; by_cases h : i = j <;> simp [h, natCast_apply, intCast_apply, Int.negSucc_eq]
    npow := npowRec
    zsmul := fun m A i j => m • A i j
    zsmul_zero' := fun A => by ext i j; simp
    zsmul_succ' := fun m A => by ext i j; simp [add_smul]
    zsmul_neg' := fun m A => by ext i j; simp [Int.negSucc_eq, add_smul]
    nsmul := fun m A i j => m • A i j
    nsmul_zero := fun A => by ext i j; simp
    nsmul_succ := fun m A => by ext i j; simp [add_smul] }

/-- Entrywise image of a kernel under a ring map; it is a ring map of kernels. -/
def map [Ring S] (f : R →+* S) : Kern n R →+* Kern n S where
  toFun A := fun i j => f (A i j)
  map_one' := by ext i j; by_cases h : i = j <;> simp [one_apply, h]
  map_mul' A B := by ext i j; simp [mul_apply, map_sum]
  map_zero' := by ext i j; simp
  map_add' A B := by ext i j; simp

@[simp] theorem map_apply [Ring S] (f : R →+* S) (A : Kern n R) (i j : Fin n) :
    map f A i j = f (A i j) := rfl

/-- The first-row minor: delete row `0` and column `j`. -/
def minor (M : Kern (n + 1) R) (j : Fin (n + 1)) : Kern n R := fun a b => M a.succ (j.succAbove b)

/-- Cofactor (Laplace) expansion along the first row, as a computable recursion with no
division: `det M = ∑ j, (−1)^j · M 0 j · det (minor M j)`, and `det = 1` in size `0`. -/
def detL : (n : ℕ) → Kern n R → R
  | 0, _ => 1
  | n + 1, M => ∑ j : Fin (n + 1), (-1) ^ (j : ℕ) * M 0 j * detL n (minor M j)

/-- The determinant of a kernel (first-row cofactor expansion, `detL`). -/
def det (M : Kern n R) : R := detL n M

/-- **The determinant is natural in the ring:** `det (map f M) = f (det M)`. -/
theorem det_map [Ring S] (f : R →+* S) (M : Kern n R) : (map f M).det = f M.det := by
  unfold det
  induction n with
  | zero => simp [detL]
  | succ n ih =>
    simp only [detL, map_sum, map_mul, map_pow, map_neg, map_one]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [← ih]
    rfl

end Ring

/-! ### The cofactor expansion is the Leibniz determinant -/

section Leibniz

open Equiv

variable [CommRing R]

/-- The Leibniz sum `∑_σ sign σ · ∏ᵢ M i (σ i)` over permutations of `Fin n`. -/
def leibniz (M : Kern n R) : R :=
  ∑ σ : Perm (Fin n), ((Perm.sign σ : ℤ) : R) * ∏ i, M i (σ i)

/-- The permutation of `Fin (n + 1)` that sends `0 ↦ p` and `k.succ ↦ p.succAbove (σ k)`:
first `σ` on the rows below the top, then the cycle that moves `0` to position `p`. -/
def liftPerm (p : Fin (n + 1)) (σ : Perm (Fin n)) : Perm (Fin (n + 1)) :=
  p.cycleRange.symm * Perm.decomposeFin.symm (0, σ)

theorem liftPerm_zero (p : Fin (n + 1)) (σ : Perm (Fin n)) : liftPerm p σ 0 = p := by
  simp only [liftPerm, Perm.mul_apply, Perm.decomposeFin_symm_apply_zero]
  exact (Equiv.symm_apply_eq _).mpr (Fin.cycleRange_self p).symm

theorem liftPerm_succ (p : Fin (n + 1)) (σ : Perm (Fin n)) (k : Fin n) :
    liftPerm p σ k.succ = p.succAbove (σ k) := by
  simp only [liftPerm, Perm.mul_apply, Perm.decomposeFin_symm_apply_succ, Equiv.swap_self,
    Equiv.refl_apply]
  exact (Equiv.symm_apply_eq _).mpr (Fin.cycleRange_succAbove p (σ k)).symm

/-- The sign of the inserted permutation is `(−1)^p · sign σ` (the cycle moving `0` to `p`
has length `p + 1`). -/
theorem sign_liftPerm (p : Fin (n + 1)) (σ : Perm (Fin n)) :
    Perm.sign (liftPerm p σ) = (-1) ^ (p : ℕ) * Perm.sign σ := by
  simp [liftPerm, Perm.sign_mul, Perm.sign_symm, Fin.sign_cycleRange, Perm.decomposeFin.symm_sign]

/-- Every permutation of `Fin (n + 1)` is `liftPerm p σ` for exactly one pair: `p` is where
it sends `0`, and `σ` is what it does on the remaining rows and columns. -/
theorem liftPerm_bijective :
    Function.Bijective (fun x : Fin (n + 1) × Perm (Fin n) => liftPerm x.1 x.2) := by
  constructor
  · rintro ⟨p, σ⟩ ⟨p', σ'⟩ h
    simp only at h
    have hp : p = p' := by rw [← liftPerm_zero p σ, ← liftPerm_zero p' σ', h]
    subst hp
    refine Prod.ext rfl (Equiv.ext fun k => Fin.succAbove_right_injective (p := p) ?_)
    rw [← liftPerm_succ, ← liftPerm_succ, h]
  · intro τ
    set ρ : Perm (Fin (n + 1)) := (τ 0).cycleRange * τ with hρ
    have hρ0 : (Perm.decomposeFin ρ).1 = 0 := by
      have h1 := Perm.decomposeFin_symm_apply_zero (Perm.decomposeFin ρ).1 (Perm.decomposeFin ρ).2
      rw [Prod.mk.eta, Equiv.symm_apply_apply] at h1
      rw [← h1, hρ, Perm.mul_apply, Fin.cycleRange_self]
    refine ⟨(τ 0, (Perm.decomposeFin ρ).2), ?_⟩
    simp only [liftPerm]
    have : Perm.decomposeFin.symm (0, (Perm.decomposeFin ρ).2) = ρ := by
      rw [← hρ0, Prod.mk.eta, Equiv.symm_apply_apply]
    rw [this, hρ, ← mul_assoc]
    simp only [← Equiv.Perm.inv_def, inv_mul_cancel, one_mul]

/-- **The first-row cofactor expansion is the Leibniz determinant.** By induction on the
size: split each permutation by where it sends row `0` (`liftPerm_bijective`); the factor
`M 0 p` comes out, the sign splits as `(−1)^p · sign σ`, and what is left is the Leibniz sum
of the minor, which is its cofactor expansion by induction. -/
theorem detL_eq_leibniz : ∀ (n : ℕ) (M : Kern n R), detL n M = leibniz M
  | 0, M => by simp [detL, leibniz]
  | n + 1, M => by
    rw [leibniz, ← Fintype.sum_bijective _ liftPerm_bijective
      (fun x : Fin (n + 1) × Perm (Fin n) =>
        ((Perm.sign (liftPerm x.1 x.2) : ℤ) : R) * ∏ i, M i (liftPerm x.1 x.2 i)) _ (fun _ => rfl),
      Fintype.sum_prod_type, detL]
    refine Finset.sum_congr rfl fun p _ => ?_
    rw [detL_eq_leibniz n, leibniz, Finset.mul_sum]
    refine Finset.sum_congr rfl fun σ _ => ?_
    rw [sign_liftPerm, Fin.prod_univ_succ, liftPerm_zero]
    simp only [liftPerm_succ, minor]
    push_cast
    ring

/-- `Kern.det` is the Leibniz determinant. -/
theorem det_eq_leibniz (M : Kern n R) : M.det = leibniz M := detL_eq_leibniz n M

end Leibniz

end Kern

/-- A 2×2 kernel `[[a, b], [c, d]]`. -/
def k2 {R : Type*} (a b c d : R) : Kern 2 R :=
  fun i j => if i = 0 then (if j = 0 then a else b) else (if j = 0 then c else d)

/-! ## The 2×2 holonomy over any commutative ring -/

section Holonomy

variable {R : Type*} [CommRing R]

/-- The meridian holonomy `X = [[1, 1], [0, 1]]`. -/
def holX : Kern 2 R := k2 1 1 0 1

/-- Its inverse `X⁻¹ = [[1, −1], [0, 1]]`, written out (no division). -/
def holXinv : Kern 2 R := k2 1 (-1) 0 1

/-- The second meridian `Y = [[1, 0], [u, 1]]` with `u = −ω`. -/
def holY (ω : R) : Kern 2 R := k2 1 0 (-ω) 1

/-- Its inverse `Y⁻¹ = [[1, 0], [ω, 1]]`. -/
def holYinv (ω : R) : Kern 2 R := k2 1 0 ω 1

/-- The loxodromic generator `Z = X·Y`. -/
def holZ (ω : R) : Kern 2 R := holX * holY ω

/-- `Z⁻¹ = Y⁻¹·X⁻¹`. -/
def holZinv (ω : R) : Kern 2 R := holYinv ω * holXinv

/-- `w = X⁻¹ Y X Y⁻¹`. -/
def holW (ω : R) : Kern 2 R := holXinv * holY ω * holX * holYinv ω

/-- `X · X⁻¹ = 1`. -/
theorem holX_mul_holXinv : (holX : Kern 2 R) * holXinv = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [holX, holXinv, k2, Kern.mul_apply, Kern.one_apply, Fin.sum_univ_two]

/-- `X⁻¹ · X = 1`. -/
theorem holXinv_mul_holX : (holXinv : Kern 2 R) * holX = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [holX, holXinv, k2, Kern.mul_apply, Kern.one_apply, Fin.sum_univ_two]

/-- `Y · Y⁻¹ = 1`, for every `ω`. -/
theorem holY_mul_holYinv (ω : R) : holY ω * holYinv ω = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [holY, holYinv, k2, Kern.mul_apply, Kern.one_apply, Fin.sum_univ_two]

/-- `Y⁻¹ · Y = 1`, for every `ω`. -/
theorem holYinv_mul_holY (ω : R) : holYinv ω * holY ω = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [holY, holYinv, k2, Kern.mul_apply, Kern.one_apply, Fin.sum_univ_two]

/-- **The figure-eight relation holds for the holonomy.** If `ω² + ω + 1 = 0`, then with
`w = X⁻¹ Y X Y⁻¹` one has `w X = Y w`. (The defect `w X − Y w` has entries `ω² + ω + 1` and
`ω(ω² + ω + 1)`, so it vanishes exactly on the root.) -/
theorem knot_relation (ω : R) (hω : ω ^ 2 + ω + 1 = 0) : holW ω * holX = holY ω * holW ω := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [holW, holX, holXinv, holY, holYinv, k2, Kern.mul_apply, Fin.sum_univ_two] <;>
    first
      | linear_combination (0 : R) * hω
      | linear_combination hω
      | linear_combination (-1 : R) * hω
      | linear_combination ω * hω

end Holonomy

/-! ## Which spin lifts: meridian and longitude traces

A lift of the hyperbolic holonomy to `SL₂` is fixed by the sign of the meridian. With the
Wirtinger longitude `ℓ = w̃ w = y⁻¹ x y x⁻¹ · x⁻¹ y x y⁻¹` (`w̃` is `w` read backwards), the
holonomy sends `ℓ` to `−1 + (4ω + 2)·e₁₂`: it commutes with the meridian, its trace is `−2`,
and its off-diagonal entry `4ω + 2` (a square root of `−12`) is the cusp shape. The word `ℓ`
has eight letters in `x, y`, so flipping the sign of the meridian (which flips `y = x⁻¹z`
too) leaves `ℓ` unchanged. Hence `ρ⁺` and `ρ⁻` are the two lifts with longitude sign
`ε_ℓ = −1`, separated by the meridian sign `ε_m = tr/2 = +1, −1`. -/

section SpinLift

variable {R : Type*} [CommRing R]

/-- The trace of a 2×2 kernel. -/
def tr2 (A : Kern 2 R) : R := A 0 0 + A 1 1

/-- The holonomy of the longitude `y⁻¹ x y x⁻¹ x⁻¹ y x y⁻¹`. -/
def holLong (ω : R) : Kern 2 R :=
  holYinv ω * holX * holY ω * holXinv * holXinv * holY ω * holX * holYinv ω

/-- The longitude in the lift `x ↦ −X` (so `y ↦ −Y`). -/
def holLongMinus (ω : R) : Kern 2 R :=
  (-holYinv ω) * (-holX) * (-holY ω) * (-holXinv) * (-holXinv) * (-holY ω) * (-holX) *
    (-holYinv ω)

/-- Eight sign flips cancel: both lifts send the longitude to the same kernel. -/
theorem holLongMinus_eq (ω : R) : holLongMinus ω = holLong ω := by
  simp only [holLongMinus, holLong, neg_mul, mul_neg, neg_neg]

/-- **The longitude holonomy** is `[[−1, 4ω + 2], [0, −1]]` when `ω² + ω + 1 = 0`. -/
theorem holLong_eq (ω : R) (hω : ω ^ 2 + ω + 1 = 0) :
    holLong ω = k2 (-1) (4 * ω + 2) 0 (-1) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [holLong, holX, holXinv, holY, holYinv, k2, Kern.mul_apply, Fin.sum_univ_two] <;>
    first
      | linear_combination (2 - 2 * ω) * hω
      | linear_combination (-2 : R) * hω
      | linear_combination (-2 * ω ^ 2) * hω

/-- The longitude commutes with the meridian (it is a peripheral element). -/
theorem holLong_comm (ω : R) (hω : ω ^ 2 + ω + 1 = 0) : holLong ω * holX = holX * holLong ω := by
  rw [holLong_eq ω hω]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [holX, k2, Kern.mul_apply, Fin.sum_univ_two]
  all_goals ring

/-- **Longitude sign `−1`**: the longitude has trace `−2` (in both lifts). -/
theorem tr_holLong (ω : R) (hω : ω ^ 2 + ω + 1 = 0) : tr2 (holLong ω) = -2 := by
  rw [holLong_eq ω hω]; simp [tr2, k2]; ring

theorem tr_holLongMinus (ω : R) (hω : ω ^ 2 + ω + 1 = 0) : tr2 (holLongMinus ω) = -2 := by
  rw [holLongMinus_eq, tr_holLong ω hω]

/-- **Meridian sign `+1`** in `ρ⁺`: `tr X = 2`. -/
theorem tr_meridian_plus : tr2 (holX : Kern 2 R) = 2 := by
  simp [tr2, holX, k2]; ring

/-- **Meridian sign `−1`** in `ρ⁻`: `tr (−X) = −2`. -/
theorem tr_meridian_minus : tr2 (-holX : Kern 2 R) = -2 := by
  simp [tr2, holX, k2]; ring

end SpinLift
/-! ## The Eisenstein integers `ℤ[ω]` as a computable ring -/

/-- An Eisenstein integer `re + im·ω` with `ω² = −1 − ω`, stored as a pair of integers so
that the kernel can evaluate arithmetic on it. -/
@[ext] structure Eis where
  /-- The coefficient of `1`. -/
  re : ℤ
  /-- The coefficient of `ω`. -/
  im : ℤ
deriving DecidableEq

namespace Eis

instance : Zero Eis := ⟨⟨0, 0⟩⟩
instance : One Eis := ⟨⟨1, 0⟩⟩
instance : Add Eis := ⟨fun a b => ⟨a.re + b.re, a.im + b.im⟩⟩
instance : Neg Eis := ⟨fun a => ⟨-a.re, -a.im⟩⟩
instance : Sub Eis := ⟨fun a b => ⟨a.re - b.re, a.im - b.im⟩⟩
/-- `(a + bω)(c + dω) = (ac − bd) + (ad + bc − bd)ω`, using `ω² = −1 − ω`. -/
instance : Mul Eis :=
  ⟨fun a b => ⟨a.re * b.re - a.im * b.im, a.re * b.im + a.im * b.re - a.im * b.im⟩⟩

@[simp] lemma zero_re : (0 : Eis).re = 0 := rfl
@[simp] lemma zero_im : (0 : Eis).im = 0 := rfl
@[simp] lemma one_re : (1 : Eis).re = 1 := rfl
@[simp] lemma one_im : (1 : Eis).im = 0 := rfl
@[simp] lemma add_re (a b : Eis) : (a + b).re = a.re + b.re := rfl
@[simp] lemma add_im (a b : Eis) : (a + b).im = a.im + b.im := rfl
@[simp] lemma neg_re (a : Eis) : (-a).re = -a.re := rfl
@[simp] lemma neg_im (a : Eis) : (-a).im = -a.im := rfl
@[simp] lemma sub_re (a b : Eis) : (a - b).re = a.re - b.re := rfl
@[simp] lemma sub_im (a b : Eis) : (a - b).im = a.im - b.im := rfl
@[simp] lemma mul_re (a b : Eis) : (a * b).re = a.re * b.re - a.im * b.im := rfl
@[simp] lemma mul_im (a b : Eis) :
    (a * b).im = a.re * b.im + a.im * b.re - a.im * b.im := rfl

/-- `ℤ[ω]` is a commutative ring; every axiom is a polynomial identity in the two coordinates. -/
instance : CommRing Eis where
  add_assoc a b c := by ext <;> simp <;> ring
  zero_add a := by ext <;> simp
  add_zero a := by ext <;> simp
  nsmul n a := ⟨n * a.re, n * a.im⟩
  nsmul_zero a := by ext <;> (change ((0 : ℕ) : ℤ) * _ = _; simp)
  nsmul_succ n a := by
    ext <;> (change ((n + 1 : ℕ) : ℤ) * _ = ((n : ℕ) : ℤ) * _ + _; push_cast; ring)
  zsmul n a := ⟨n * a.re, n * a.im⟩
  zsmul_zero' a := by ext <;> (change (0 : ℤ) * _ = _; simp)
  zsmul_succ' n a := by
    ext <;> (change ((n.succ : ℕ) : ℤ) * _ = ((n : ℕ) : ℤ) * _ + _; push_cast; ring)
  zsmul_neg' n a := by
    ext <;> (change (Int.negSucc n) * _ = -(((n.succ : ℕ) : ℤ) * _); simp [Int.negSucc_eq]; ring)
  add_comm a b := by ext <;> simp <;> ring
  mul_assoc a b c := by ext <;> simp <;> ring
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  zero_mul a := by ext <;> simp
  mul_zero a := by ext <;> simp
  left_distrib a b c := by ext <;> simp <;> ring
  right_distrib a b c := by ext <;> simp <;> ring
  neg_add_cancel a := by ext <;> simp
  sub_eq_add_neg a b := by ext <;> simp <;> ring
  natCast n := ⟨n, 0⟩
  natCast_zero := by ext <;> rfl
  natCast_succ n := by ext <;> simp
  intCast n := ⟨n, 0⟩
  intCast_ofNat n := by ext <;> rfl
  intCast_negSucc n := by
    ext
    · show Int.negSucc n = -((n + 1 : ℕ) : ℤ)
      rfl
    · show (0 : ℤ) = -0
      rfl
  npow n a := npowRec n a
  mul_comm a b := by ext <;> simp <;> ring

/-- The generator `ω = 0 + 1·ω`. -/
def ω : Eis := ⟨0, 1⟩

/-- `ω² + ω + 1 = 0` in `ℤ[ω]`. -/
theorem ω_sq_add : ω ^ 2 + ω + 1 = 0 := by decide +kernel

/-- **Evaluation at a root.** For `ω' : R` with `ω'² + ω' + 1 = 0`, the map
`a + bω ↦ a + b·ω'` is a ring homomorphism `ℤ[ω] → R`. Multiplicativity is the identity
`(a + bω')(c + dω') = (ac − bd) + (ad + bc − bd)ω' + bd·(ω'² + ω' + 1)`. -/
def toRing {R : Type*} [CommRing R] (ω' : R) (h : ω' ^ 2 + ω' + 1 = 0) : Eis →+* R where
  toFun a := a.re + a.im * ω'
  map_one' := by simp
  map_mul' a b := by
    simp only [mul_re, mul_im]; push_cast
    linear_combination (-(↑a.im * ↑b.im) : R) * h
  map_zero' := by simp
  map_add' a b := by simp only [add_re, add_im]; push_cast; ring

/-- `toRing` sends `ω` to the chosen root. -/
@[simp] theorem toRing_ω {R : Type*} [CommRing R] (ω' : R) (h : ω' ^ 2 + ω' + 1 = 0) :
    toRing ω' h ω = ω' := by
  simp [toRing, ω]

end Eis

/-! ## Symmetric powers -/

section Sym

variable {R S : Type*} [CommRing R] [CommRing S]

/-- Coefficientwise sum of two coefficient lists. -/
def addL : List R → List R → List R
  | [], q => q
  | a :: p, [] => a :: p
  | a :: p, b :: q => (a + b) :: addL p q

/-- Product of two polynomials given by coefficient lists (index = power of `Y`). -/
def polyMul : List R → List R → List R
  | [], _ => []
  | a :: p, q => addL (q.map (a * ·)) (0 :: polyMul p q)

/-- `p ^ n` for a coefficient list `p`. -/
def polyPow (p : List R) : ℕ → List R
  | 0 => [1]
  | n + 1 => polyMul (polyPow p n) p

/-- `Sym^d` of a 2×2 kernel `g = [[p, q], [r, s]]` in the basis `X^{d−i} Y^i`: column `i` holds
the coefficients of `(pX + rY)^{d−i} (qX + sY)^i`. -/
def symPow (d : ℕ) (g : Kern 2 R) : Kern (d + 1) R :=
  fun j i => (polyMul (polyPow [g 0 0, g 1 0] (d - i)) (polyPow [g 0 1, g 1 1] i)).getD j 0

/-- Ring maps commute with coefficientwise addition. -/
theorem addL_map (f : R →+* S) (p q : List R) :
    (addL p q).map f = addL (p.map f) (q.map f) := by
  induction p generalizing q with
  | nil => simp [addL]
  | cons a p ih => cases q with
    | nil => simp [addL]
    | cons b q => simp [addL, ih]

/-- Ring maps commute with the list product of polynomials. -/
theorem polyMul_map (f : R →+* S) (p q : List R) :
    (polyMul p q).map f = polyMul (p.map f) (q.map f) := by
  induction p with
  | nil => simp [polyMul]
  | cons a p ih =>
    simp only [polyMul, addL_map, List.map_cons, map_zero, ih, List.map_map]
    congr 2
    funext x
    simp

/-- Ring maps commute with powers of list polynomials. -/
theorem polyPow_map (f : R →+* S) (p : List R) (n : ℕ) :
    (polyPow p n).map f = polyPow (p.map f) n := by
  induction n with
  | zero => simp [polyPow]
  | succ n ih => simp [polyPow, polyMul_map, ih]

/-- Reading a coefficient (default `0`) commutes with ring maps. -/
theorem getD_map_hom (f : R →+* S) (l : List R) (n : ℕ) : (l.map f).getD n 0 = f (l.getD n 0) := by
  rw [List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD, List.getElem?_map]
  cases l[n]? <;> simp

/-- **`Sym^d` is natural in the ring:** for a ring map `f`, `Sym^d(f g) = f (Sym^d g)`. -/
theorem symPow_map (f : R →+* S) (d : ℕ) (g : Kern 2 R) :
    symPow d (Kern.map f g) = Kern.map f (symPow d g) := by
  ext j i
  simp only [symPow, Kern.map_apply]
  rw [← getD_map_hom, polyMul_map, polyPow_map, polyPow_map]
  rfl

end Sym

/-- The two generators `x` (meridian) and `z = x y` of the figure-eight group. -/
inductive Gen
  | x
  | z
deriving DecidableEq

/-- A letter `g^{±1}`: `(g, true)` is `g`, `(g, false)` is `g⁻¹`. -/
abbrev Letter := Gen × Bool

/-- Images of `x, x⁻¹, z, z⁻¹` in a monoid. -/
structure Rep (M : Type*) where
  /-- image of `x` -/
  x : M
  /-- image of `x⁻¹` -/
  xi : M
  /-- image of `z` -/
  z : M
  /-- image of `z⁻¹` -/
  zi : M

namespace Rep

variable {M N : Type*}

/-- The image of a generator. -/
def gen (ρ : Rep M) : Gen → M
  | .x => ρ.x
  | .z => ρ.z

/-- The image of a letter. -/
def letter (ρ : Rep M) : Letter → M
  | (.x, true) => ρ.x
  | (.x, false) => ρ.xi
  | (.z, true) => ρ.z
  | (.z, false) => ρ.zi

/-- Push a representation along a ring map. -/
def map [Ring M] [Ring N] (f : M →+* N) (ρ : Rep M) : Rep N := ⟨f ρ.x, f ρ.xi, f ρ.z, f ρ.zi⟩

/-- Letters commute with ring maps. -/
theorem letter_map [Ring M] [Ring N] (f : M →+* N) (ρ : Rep M) (l : Letter) :
    (ρ.map f).letter l = f (ρ.letter l) := by
  rcases l with ⟨_ | _, _ | _⟩ <;> rfl

end Rep

/-- The image `Φ(w)` of a word, left to right. -/
def evalW {M : Type*} [Monoid M] (ρ : Rep M) : List Letter → M
  | [] => 1
  | l :: w => ρ.letter l * evalW ρ w

/-- The Fox derivative `Φ(∂w/∂g)` of a word, by the Fox rule
`∂(l w)/∂g = ∂l/∂g + l · ∂w/∂g`, with `∂g/∂g = 1` and `∂g⁻¹/∂g = −g⁻¹`. -/
def foxD {M : Type*} [Ring M] (ρ : Rep M) (g : Gen) : List Letter → M
  | [] => 0
  | l :: w =>
      (if l.1 = g then (if l.2 then 1 else -ρ.letter l) else 0) + ρ.letter l * foxD ρ g w

/-- The figure-eight relator in the generators `x, z = x y`:
`x⁻¹ x⁻¹ z x z⁻¹ x z x⁻¹ z⁻¹ x x z⁻¹ x` (the word `w x w⁻¹ y⁻¹` with `y = x⁻¹ z`, freely
reduced). -/
def r2 : List Letter :=
  [(.x, false), (.x, false), (.z, true), (.x, true), (.z, false), (.x, true), (.z, true),
    (.x, false), (.z, false), (.x, true), (.x, true), (.z, false), (.x, true)]

/-- **Fox's fundamental formula.** For any ring `M`, any images with `x⁻¹·x = 1` and
`z⁻¹·z = 1`, and any word `w`: `Φ(∂w/∂x)·(Φx − 1) + Φ(∂w/∂z)·(Φz − 1) = Φ(w) − 1`. -/
theorem fox_fundamental {M : Type*} [Ring M] (ρ : Rep M) (hx : ρ.xi * ρ.x = 1)
    (hz : ρ.zi * ρ.z = 1) (w : List Letter) :
    foxD ρ .x w * (ρ.x - 1) + foxD ρ .z w * (ρ.z - 1) = evalW ρ w - 1 := by
  induction w with
  | nil => simp [foxD, evalW]
  | cons l w ih =>
    rcases l with ⟨_ | _, _ | _⟩ <;> simp only [foxD, evalW, Rep.letter] <;> simp
    · calc (-ρ.xi + ρ.xi * foxD ρ .x w) * (ρ.x - 1) + ρ.xi * foxD ρ .z w * (ρ.z - 1)
          = (ρ.xi - ρ.xi * ρ.x) + ρ.xi * (foxD ρ .x w * (ρ.x - 1) + foxD ρ .z w * (ρ.z - 1)) := by
            noncomm_ring
        _ = ρ.xi * evalW ρ w - 1 := by rw [hx, ih]; noncomm_ring
    · calc (1 + ρ.x * foxD ρ .x w) * (ρ.x - 1) + ρ.x * foxD ρ .z w * (ρ.z - 1)
          = (ρ.x - 1) + ρ.x * (foxD ρ .x w * (ρ.x - 1) + foxD ρ .z w * (ρ.z - 1)) := by
            noncomm_ring
        _ = ρ.x * evalW ρ w - 1 := by rw [ih]; noncomm_ring
    · calc ρ.zi * foxD ρ .x w * (ρ.x - 1) + (-ρ.zi + ρ.zi * foxD ρ .z w) * (ρ.z - 1)
          = (ρ.zi - ρ.zi * ρ.z) + ρ.zi * (foxD ρ .x w * (ρ.x - 1) + foxD ρ .z w * (ρ.z - 1)) := by
            noncomm_ring
        _ = ρ.zi * evalW ρ w - 1 := by rw [hz, ih]; noncomm_ring
    · calc ρ.z * foxD ρ .x w * (ρ.x - 1) + (1 + ρ.z * foxD ρ .z w) * (ρ.z - 1)
          = (ρ.z - 1) + ρ.z * (foxD ρ .x w * (ρ.x - 1) + foxD ρ .z w * (ρ.z - 1)) := by
            noncomm_ring
        _ = ρ.z * evalW ρ w - 1 := by rw [ih]; noncomm_ring

/-- Fox derivatives commute with ring maps. -/
theorem foxD_map {M N : Type*} [Ring M] [Ring N] (f : M →+* N) (ρ : Rep M) (g : Gen)
    (w : List Letter) : foxD (ρ.map f) g w = f (foxD ρ g w) := by
  induction w with
  | nil => simp [foxD]
  | cons l w ih =>
    simp only [foxD, Rep.letter_map, ih, map_add, map_mul]
    split_ifs <;> simp

/-- Word evaluation commutes with ring maps. -/
theorem evalW_map {M N : Type*} [Ring M] [Ring N] (f : M →+* N) (ρ : Rep M) (w : List Letter) :
    evalW (ρ.map f) w = f (evalW ρ w) := by
  induction w with
  | nil => simp [evalW]
  | cons l w ih => simp [evalW, Rep.letter_map, ih]

/-! ## The representations `Sym^{N−1}` of the holonomy, both spin lifts -/

section Reps

variable {R : Type*} [CommRing R]

/-- `ρ_N⁺ = Sym^{d}` of the holonomy (`d = N − 1`). -/
def rhoPlus (ω : R) (d : ℕ) : Rep (Kern (d + 1) R) :=
  ⟨symPow d holX, symPow d holXinv, symPow d (holZ ω), symPow d (holZinv ω)⟩

/-- `ρ_N⁻`: the other spin lift, meridian `x ↦ −Sym^{d}(X)`; `z = x y` is unchanged. -/
def rhoMinus (ω : R) (d : ℕ) : Rep (Kern (d + 1) R) :=
  ⟨-symPow d holX, -symPow d holXinv, symPow d (holZ ω), symPow d (holZinv ω)⟩

section Transport

variable (ω : R) (hω : ω ^ 2 + ω + 1 = 0)

/-- `X` over `R` is the image of `X` over `ℤ[ω]`. -/
theorem holX_map : Kern.map (Eis.toRing ω hω) (holX : Kern 2 Eis) = holX := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [holX, k2]

/-- `X⁻¹` over `R` is the image of `X⁻¹` over `ℤ[ω]`. -/
theorem holXinv_map : Kern.map (Eis.toRing ω hω) (holXinv : Kern 2 Eis) = holXinv := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [holXinv, k2]

/-- `Y` over `R` is the image of `Y` over `ℤ[ω]`. -/
theorem holY_map : Kern.map (Eis.toRing ω hω) (holY Eis.ω) = holY ω := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [holY, k2]

/-- `Y⁻¹` over `R` is the image of `Y⁻¹` over `ℤ[ω]`. -/
theorem holYinv_map : Kern.map (Eis.toRing ω hω) (holYinv Eis.ω) = holYinv ω := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [holYinv, k2]

/-- `Z` over `R` is the image of `Z` over `ℤ[ω]`. -/
theorem holZ_map : Kern.map (Eis.toRing ω hω) (holZ Eis.ω) = holZ ω := by
  rw [holZ, map_mul, holX_map, holY_map, holZ]

/-- `Z⁻¹` over `R` is the image of `Z⁻¹` over `ℤ[ω]`. -/
theorem holZinv_map : Kern.map (Eis.toRing ω hω) (holZinv Eis.ω) = holZinv ω := by
  rw [holZinv, map_mul, holXinv_map, holYinv_map, holZinv]

/-- `ρ_N⁺` over `R` is the image of `ρ_N⁺` over `ℤ[ω]`. -/
theorem rhoPlus_eq_map (d : ℕ) :
    rhoPlus ω d = (rhoPlus Eis.ω d).map (Kern.map (Eis.toRing ω hω)) := by
  simp only [rhoPlus, Rep.map, ← symPow_map, holX_map, holXinv_map, holZ_map, holZinv_map]

/-- `ρ_N⁻` over `R` is the image of `ρ_N⁻` over `ℤ[ω]`. -/
theorem rhoMinus_eq_map (d : ℕ) :
    rhoMinus ω d = (rhoMinus Eis.ω d).map (Kern.map (Eis.toRing ω hω)) := by
  simp only [rhoMinus, Rep.map, map_neg, ← symPow_map, holX_map, holXinv_map, holZ_map,
    holZinv_map]

/-- `Sym^d(Z) − 1` over `R` is the image of the same kernel over `ℤ[ω]`. -/
theorem symZ_sub_one_eq_map (d : ℕ) :
    symPow d (holZ ω) - 1 = Kern.map (Eis.toRing ω hω) (symPow d (holZ Eis.ω) - 1) := by
  rw [map_sub, map_one, ← symPow_map, holZ_map]

end Transport

end Reps

/-! ## Data: the literal kernels (printed by `gen_fig8.py`, each checked below) -/

section Data

open Eis Kern

/-! ### N = 2 -/

/-- Literal (checked below). -/
def SX2 : Kern 2 Eis :=
  ofRows
    [[⟨1, 0⟩, ⟨1, 0⟩],
     [⟨0, 0⟩, ⟨1, 0⟩]]
/-- Literal (checked below). -/
def SXi2 : Kern 2 Eis :=
  ofRows
    [[⟨1, 0⟩, ⟨-1, 0⟩],
     [⟨0, 0⟩, ⟨1, 0⟩]]
/-- Literal (checked below). -/
def SZ2 : Kern 2 Eis :=
  ofRows
    [[⟨1, -1⟩, ⟨1, 0⟩],
     [⟨0, -1⟩, ⟨1, 0⟩]]
/-- Literal (checked below). -/
def SZi2 : Kern 2 Eis :=
  ofRows
    [[⟨1, 0⟩, ⟨-1, 0⟩],
     [⟨0, 1⟩, ⟨1, -1⟩]]
/-- Literal (checked below). -/
def AP2 : Kern 2 Eis :=
  ofRows
    [[⟨1, 0⟩, ⟨-1, 1⟩],
     [⟨0, -1⟩, ⟨1, 0⟩]]
/-- Literal (checked below). -/
def AM2 : Kern 2 Eis :=
  ofRows
    [[⟨1, 2⟩, ⟨1, -1⟩],
     [⟨0, -3⟩, ⟨1, 2⟩]]

/-- `Sym^1(X)` computed in Lean equals the literal `SX2`. -/
theorem symX_two : symPow 1 (holX : Kern 2 Eis) = SX2 := by decide +kernel
/-- `Sym^1(X⁻¹)` computed in Lean equals the literal `SXi2`. -/
theorem symXinv_two : symPow 1 (holXinv : Kern 2 Eis) = SXi2 := by
  decide +kernel
/-- `Sym^1(Z)` computed in Lean equals the literal `SZ2`. -/
theorem symZ_two : symPow 1 (holZ Eis.ω) = SZ2 := by decide +kernel
/-- `Sym^1(Z⁻¹)` computed in Lean equals the literal `SZi2`. -/
theorem symZinv_two : symPow 1 (holZinv Eis.ω) = SZi2 := by decide +kernel
/-- The literal inverses are inverses: `Sym^1(X⁻¹)·Sym^1(X) = 1`. -/
theorem symXinv_mul_symX_two : SXi2 * SX2 = 1 := by decide +kernel
/-- The literal inverses are inverses: `Sym^1(Z⁻¹)·Sym^1(Z) = 1`. -/
theorem symZinv_mul_symZ_two : SZi2 * SZ2 = 1 := by decide +kernel
/-- **The relator holds for `ρ_2⁺` over `ℤ[ω]`:** `Φ(r₂) = 1`. -/
theorem relator_plus_two_eis : evalW (rhoPlus Eis.ω 1) r2 = 1 := by
  rw [rhoPlus, symX_two, symXinv_two, symZ_two, symZinv_two]; decide +kernel
/-- **The relator holds for `ρ_2⁻` over `ℤ[ω]`:** `Φ(r₂) = 1`. -/
theorem relator_minus_two_eis : evalW (rhoMinus Eis.ω 1) r2 = 1 := by
  rw [rhoMinus, symX_two, symXinv_two, symZ_two, symZinv_two]; decide +kernel
/-- The Fox derivative `Φ(∂r₂/∂x)` for `ρ_2⁺`, computed in Lean from the word, is `AP2`. -/
theorem fox_plus_two : foxD (rhoPlus Eis.ω 1) .x r2 = AP2 := by
  rw [rhoPlus, symX_two, symXinv_two, symZ_two, symZinv_two]; decide +kernel
/-- The Fox derivative `Φ(∂r₂/∂x)` for `ρ_2⁻`, computed in Lean from the word, is `AM2`. -/
theorem fox_minus_two : foxD (rhoMinus Eis.ω 1) .x r2 = AM2 := by
  rw [rhoMinus, symX_two, symXinv_two, symZ_two, symZinv_two]; decide +kernel
/-- `det AP2 = ⟨0, -2⟩` in `ℤ[ω]`. -/
theorem det_AP2 : (AP2).det = ⟨0, -2⟩ := by decide +kernel
/-- `det AM2 = ⟨0, 6⟩` in `ℤ[ω]`. -/
theorem det_AM2 : (AM2).det = ⟨0, 6⟩ := by decide +kernel
/-- `det(Sym^1(Z) − 1) = ⟨0, 1⟩` in `ℤ[ω]`. -/
theorem det_SZ2_sub_one : (SZ2 - 1).det = ⟨0, 1⟩ := by decide +kernel
/-- `det(Sym^1(Z) − 1) ≠ 0` in `ℤ[ω]`, so the Wada quotient is defined. -/
theorem det_symZ_sub_one_ne_zero_two : (symPow 1 (holZ Eis.ω) - 1).det ≠ 0 := by
  rw [symZ_two, det_SZ2_sub_one]; decide +kernel
/-- Over `ℤ[ω]`: `det Φ(∂r₂/∂x) = (-2)·det(Φ(z) − 1)` for `ρ_2⁺`. -/
theorem torsion_plus_two_eis :
    (foxD (rhoPlus Eis.ω 1) .x r2).det =
      ((-2 : ℤ) : Eis) * (symPow 1 (holZ Eis.ω) - 1).det := by
  rw [fox_plus_two, symZ_two, det_AP2, det_SZ2_sub_one]; decide +kernel
/-- Over `ℤ[ω]`: `det Φ(∂r₂/∂x) = (6)·det(Φ(z) − 1)` for `ρ_2⁻`. -/
theorem torsion_minus_two_eis :
    (foxD (rhoMinus Eis.ω 1) .x r2).det =
      ((6 : ℤ) : Eis) * (symPow 1 (holZ Eis.ω) - 1).det := by
  rw [fox_minus_two, symZ_two, det_AM2, det_SZ2_sub_one]; decide +kernel
/-! ### N = 4 -/

/-- Literal (checked below). -/
def SX4 : Kern 4 Eis :=
  ofRows
    [[⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩],
     [⟨0, 0⟩, ⟨1, 0⟩, ⟨2, 0⟩, ⟨3, 0⟩],
     [⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨3, 0⟩],
     [⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩]]
/-- Literal (checked below). -/
def SXi4 : Kern 4 Eis :=
  ofRows
    [[⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩, ⟨-1, 0⟩],
     [⟨0, 0⟩, ⟨1, 0⟩, ⟨-2, 0⟩, ⟨3, 0⟩],
     [⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨-3, 0⟩],
     [⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩]]
/-- Literal (checked below). -/
def SZ4 : Kern 4 Eis :=
  ofRows
    [[⟨-3, -6⟩, ⟨0, -3⟩, ⟨1, -1⟩, ⟨1, 0⟩],
     [⟨-9, -9⟩, ⟨-2, -7⟩, ⟨2, -3⟩, ⟨3, 0⟩],
     [⟨-6, -3⟩, ⟨-3, -5⟩, ⟨1, -3⟩, ⟨3, 0⟩],
     [⟨-1, 0⟩, ⟨-1, -1⟩, ⟨0, -1⟩, ⟨1, 0⟩]]
/-- Literal (checked below). -/
def SZi4 : Kern 4 Eis :=
  ofRows
    [[⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩, ⟨-1, 0⟩],
     [⟨0, 3⟩, ⟨1, -3⟩, ⟨-2, 3⟩, ⟨3, -3⟩],
     [⟨-3, -3⟩, ⟨3, 5⟩, ⟨-2, -7⟩, ⟨0, 9⟩],
     [⟨1, 0⟩, ⟨-2, -1⟩, ⟨3, 3⟩, ⟨-3, -6⟩]]
/-- Literal (checked below). -/
def AP4 : Kern 4 Eis :=
  ofRows
    [[⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩],
     [⟨0, -9⟩, ⟨4, 12⟩, ⟨-5, -16⟩, ⟨-3, 24⟩],
     [⟨-15, -9⟩, ⟨9, -2⟩, ⟨-8, 6⟩, ⟨33, 0⟩],
     [⟨-1, 6⟩, ⟨-1, -1⟩, ⟨0, -3⟩, ⟨-11, -6⟩]]
/-- Literal (checked below). -/
def AM4 : Kern 4 Eis :=
  ofRows
    [[⟨-3, 0⟩, ⟨3, -2⟩, ⟨-5, 2⟩, ⟨12, 0⟩],
     [⟨6, 9⟩, ⟨-8, -4⟩, ⟨5, 4⟩, ⟨-9, -18⟩],
     [⟨9, -3⟩, ⟨3, 6⟩, ⟨4, 2⟩, ⟨-27, -6⟩],
     [⟨-3, -6⟩, ⟨-1, -3⟩, ⟨2, 3⟩, ⟨9, 6⟩]]

/-- `Sym^3(X)` computed in Lean equals the literal `SX4`. -/
theorem symX_four : symPow 3 (holX : Kern 2 Eis) = SX4 := by decide +kernel
/-- `Sym^3(X⁻¹)` computed in Lean equals the literal `SXi4`. -/
theorem symXinv_four : symPow 3 (holXinv : Kern 2 Eis) = SXi4 := by
  decide +kernel
/-- `Sym^3(Z)` computed in Lean equals the literal `SZ4`. -/
theorem symZ_four : symPow 3 (holZ Eis.ω) = SZ4 := by decide +kernel
/-- `Sym^3(Z⁻¹)` computed in Lean equals the literal `SZi4`. -/
theorem symZinv_four : symPow 3 (holZinv Eis.ω) = SZi4 := by decide +kernel
/-- The literal inverses are inverses: `Sym^3(X⁻¹)·Sym^3(X) = 1`. -/
theorem symXinv_mul_symX_four : SXi4 * SX4 = 1 := by decide +kernel
/-- The literal inverses are inverses: `Sym^3(Z⁻¹)·Sym^3(Z) = 1`. -/
theorem symZinv_mul_symZ_four : SZi4 * SZ4 = 1 := by decide +kernel
/-- **The relator holds for `ρ_4⁺` over `ℤ[ω]`:** `Φ(r₂) = 1`. -/
theorem relator_plus_four_eis : evalW (rhoPlus Eis.ω 3) r2 = 1 := by
  rw [rhoPlus, symX_four, symXinv_four, symZ_four, symZinv_four]; decide +kernel
/-- **The relator holds for `ρ_4⁻` over `ℤ[ω]`:** `Φ(r₂) = 1`. -/
theorem relator_minus_four_eis : evalW (rhoMinus Eis.ω 3) r2 = 1 := by
  rw [rhoMinus, symX_four, symXinv_four, symZ_four, symZinv_four]; decide +kernel
/-- The Fox derivative `Φ(∂r₂/∂x)` for `ρ_4⁺`, computed in Lean from the word, is `AP4`. -/
theorem fox_plus_four : foxD (rhoPlus Eis.ω 3) .x r2 = AP4 := by
  rw [rhoPlus, symX_four, symXinv_four, symZ_four, symZinv_four]; decide +kernel
/-- The Fox derivative `Φ(∂r₂/∂x)` for `ρ_4⁻`, computed in Lean from the word, is `AM4`. -/
theorem fox_minus_four : foxD (rhoMinus Eis.ω 3) .x r2 = AM4 := by
  rw [rhoMinus, symX_four, symXinv_four, symZ_four, symZinv_four]; decide +kernel
/-- `det AP4 = ⟨-60, -32⟩` in `ℤ[ω]`. -/
theorem det_AP4 : (AP4).det = ⟨-60, -32⟩ := by decide +kernel
/-- `det AM4 = ⟨-540, -288⟩` in `ℤ[ω]`. -/
theorem det_AM4 : (AM4).det = ⟨-540, -288⟩ := by decide +kernel
/-- `det(Sym^3(Z) − 1) = ⟨-15, -8⟩` in `ℤ[ω]`. -/
theorem det_SZ4_sub_one : (SZ4 - 1).det = ⟨-15, -8⟩ := by decide +kernel
/-- `det(Sym^3(Z) − 1) ≠ 0` in `ℤ[ω]`, so the Wada quotient is defined. -/
theorem det_symZ_sub_one_ne_zero_four : (symPow 3 (holZ Eis.ω) - 1).det ≠ 0 := by
  rw [symZ_four, det_SZ4_sub_one]; decide +kernel
/-- Over `ℤ[ω]`: `det Φ(∂r₂/∂x) = (4)·det(Φ(z) − 1)` for `ρ_4⁺`. -/
theorem torsion_plus_four_eis :
    (foxD (rhoPlus Eis.ω 3) .x r2).det =
      ((4 : ℤ) : Eis) * (symPow 3 (holZ Eis.ω) - 1).det := by
  rw [fox_plus_four, symZ_four, det_AP4, det_SZ4_sub_one]; decide +kernel
/-- Over `ℤ[ω]`: `det Φ(∂r₂/∂x) = (36)·det(Φ(z) − 1)` for `ρ_4⁻`. -/
theorem torsion_minus_four_eis :
    (foxD (rhoMinus Eis.ω 3) .x r2).det =
      ((36 : ℤ) : Eis) * (symPow 3 (holZ Eis.ω) - 1).det := by
  rw [fox_minus_four, symZ_four, det_AM4, det_SZ4_sub_one]; decide +kernel
/-! ### N = 6 -/

/-- Literal (checked below). -/
def SX6 : Kern 6 Eis :=
  ofRows
    [[⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩],
     [⟨0, 0⟩, ⟨1, 0⟩, ⟨2, 0⟩, ⟨3, 0⟩, ⟨4, 0⟩, ⟨5, 0⟩],
     [⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨3, 0⟩, ⟨6, 0⟩, ⟨10, 0⟩],
     [⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨4, 0⟩, ⟨10, 0⟩],
     [⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨5, 0⟩],
     [⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩]]
/-- Literal (checked below). -/
def SXi6 : Kern 6 Eis :=
  ofRows
    [[⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩, ⟨-1, 0⟩],
     [⟨0, 0⟩, ⟨1, 0⟩, ⟨-2, 0⟩, ⟨3, 0⟩, ⟨-4, 0⟩, ⟨5, 0⟩],
     [⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨-3, 0⟩, ⟨6, 0⟩, ⟨-10, 0⟩],
     [⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨-4, 0⟩, ⟨10, 0⟩],
     [⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨-5, 0⟩],
     [⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩]]
/-- Literal (checked below). -/
def SZ6 : Kern 6 Eis :=
  ofRows
    [[⟨-18, -9⟩, ⟨-9, -9⟩, ⟨-3, -6⟩, ⟨0, -3⟩, ⟨1, -1⟩, ⟨1, 0⟩],
     [⟨-45, 0⟩, ⟨-33, -21⟩, ⟨-15, -21⟩, ⟨-2, -13⟩, ⟨4, -5⟩, ⟨5, 0⟩],
     [⟨-30, 30⟩, ⟨-42, -12⟩, ⟨-27, -27⟩, ⟨-7, -22⟩, ⟨6, -10⟩, ⟨10, 0⟩],
     [⟨0, 30⟩, ⟨-22, 4⟩, ⟨-22, -15⟩, ⟨-9, -18⟩, ⟨4, -10⟩, ⟨10, 0⟩],
     [⟨5, 10⟩, ⟨-4, 5⟩, ⟨-8, -3⟩, ⟨-5, -7⟩, ⟨1, -5⟩, ⟨5, 0⟩],
     [⟨1, 1⟩, ⟨0, 1⟩, ⟨-1, 0⟩, ⟨-1, -1⟩, ⟨0, -1⟩, ⟨1, 0⟩]]
/-- Literal (checked below). -/
def SZi6 : Kern 6 Eis :=
  ofRows
    [[⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩, ⟨-1, 0⟩],
     [⟨0, 5⟩, ⟨1, -5⟩, ⟨-2, 5⟩, ⟨3, -5⟩, ⟨-4, 5⟩, ⟨5, -5⟩],
     [⟨-10, -10⟩, ⟨10, 14⟩, ⟨-9, -18⟩, ⟨7, 22⟩, ⟨-4, -26⟩, ⟨0, 30⟩],
     [⟨10, 0⟩, ⟨-16, -6⟩, ⟨22, 15⟩, ⟨-27, -27⟩, ⟨30, 42⟩, ⟨-30, -60⟩],
     [⟨0, 5⟩, ⟨4, -5⟩, ⟨-11, 2⟩, ⟨21, 6⟩, ⟨-33, -21⟩, ⟨45, 45⟩],
     [⟨-1, -1⟩, ⟨1, 2⟩, ⟨0, -3⟩, ⟨-3, 3⟩, ⟨9, 0⟩, ⟨-18, -9⟩]]
/-- Literal (checked below). -/
def AP6 : Kern 6 Eis :=
  ofRows
    [[⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩, ⟨-2, -1⟩],
     [⟨5, -5⟩, ⟨-4, 15⟩, ⟨-2, -30⟩, ⟨8, 50⟩, ⟨-10, -85⟩, ⟨15, 170⟩],
     [⟨-10, -40⟩, ⟨50, 48⟩, ⟨-71, -28⟩, ⟨85, 11⟩, ⟨-136, -12⟩, ⟨270, -40⟩],
     [⟨-80, -40⟩, ⟨40, -38⟩, ⟨16, 67⟩, ⟨-23, -64⟩, ⟨4, 100⟩, ⟨-70, -160⟩],
     [⟨-5, 55⟩, ⟨-44, -41⟩, ⟨22, -3⟩, ⟨-15, 4⟩, ⟨84, 29⟩, ⟨-165, -80⟩],
     [⟨21, 11⟩, ⟨-5, 9⟩, ⟨0, 0⟩, ⟨-3, -8⟩, ⟨-15, -9⟩, ⟨41, 50⟩]]
/-- Literal (checked below). -/
def AM6 : Kern 6 Eis :=
  ofRows
    [[⟨-1, -2⟩, ⟨5, 2⟩, ⟨-9, 0⟩, ⟨15, -2⟩, ⟨-29, 2⟩, ⟨62, 1⟩],
     [⟨-15, -5⟩, ⟨2, -15⟩, ⟨16, 26⟩, ⟨-30, -34⟩, ⟨58, 65⟩, ⟨-155, -160⟩],
     [⟨10, 40⟩, ⟨-42, -28⟩, ⟨37, 6⟩, ⟨-45, -19⟩, ⟨92, 44⟩, ⟨-130, 20⟩],
     [⟨60, 20⟩, ⟨-12, 34⟩, ⟨-8, -31⟩, ⟨-11, 42⟩, ⟨24, -108⟩, ⟨-10, 160⟩],
     [⟨-5, -45⟩, ⟨28, 21⟩, ⟨-8, 1⟩, ⟨19, 6⟩, ⟨-86, -29⟩, ⟨185, 90⟩],
     [⟨-17, -7⟩, ⟨3, -7⟩, ⟨-2, -2⟩, ⟨3, 8⟩, ⟨13, 7⟩, ⟨-41, -52⟩]]

/-- `Sym^5(X)` computed in Lean equals the literal `SX6`. -/
theorem symX_six : symPow 5 (holX : Kern 2 Eis) = SX6 := by decide +kernel
/-- `Sym^5(X⁻¹)` computed in Lean equals the literal `SXi6`. -/
theorem symXinv_six : symPow 5 (holXinv : Kern 2 Eis) = SXi6 := by
  decide +kernel
/-- `Sym^5(Z)` computed in Lean equals the literal `SZ6`. -/
theorem symZ_six : symPow 5 (holZ Eis.ω) = SZ6 := by decide +kernel
/-- `Sym^5(Z⁻¹)` computed in Lean equals the literal `SZi6`. -/
theorem symZinv_six : symPow 5 (holZinv Eis.ω) = SZi6 := by decide +kernel
/-- The literal inverses are inverses: `Sym^5(X⁻¹)·Sym^5(X) = 1`. -/
theorem symXinv_mul_symX_six : SXi6 * SX6 = 1 := by decide +kernel
/-- The literal inverses are inverses: `Sym^5(Z⁻¹)·Sym^5(Z) = 1`. -/
theorem symZinv_mul_symZ_six : SZi6 * SZ6 = 1 := by decide +kernel
/-- **The relator holds for `ρ_6⁺` over `ℤ[ω]`:** `Φ(r₂) = 1`. -/
theorem relator_plus_six_eis : evalW (rhoPlus Eis.ω 5) r2 = 1 := by
  rw [rhoPlus, symX_six, symXinv_six, symZ_six, symZinv_six]; decide +kernel
/-- **The relator holds for `ρ_6⁻` over `ℤ[ω]`:** `Φ(r₂) = 1`. -/
theorem relator_minus_six_eis : evalW (rhoMinus Eis.ω 5) r2 = 1 := by
  rw [rhoMinus, symX_six, symXinv_six, symZ_six, symZinv_six]; decide +kernel
/-- The Fox derivative `Φ(∂r₂/∂x)` for `ρ_6⁺`, computed in Lean from the word, is `AP6`. -/
theorem fox_plus_six : foxD (rhoPlus Eis.ω 5) .x r2 = AP6 := by
  rw [rhoPlus, symX_six, symXinv_six, symZ_six, symZinv_six]; decide +kernel
/-- The Fox derivative `Φ(∂r₂/∂x)` for `ρ_6⁻`, computed in Lean from the word, is `AM6`. -/
theorem fox_minus_six : foxD (rhoMinus Eis.ω 5) .x r2 = AM6 := by
  rw [rhoMinus, symX_six, symXinv_six, symZ_six, symZinv_six]; decide +kernel
/-- `det AP6 = ⟨73304, 109760⟩` in `ℤ[ω]`. -/
theorem det_AP6 : (AP6).det = ⟨73304, 109760⟩ := by decide +kernel
/-- `det AM6 = ⟨-543048, -813120⟩` in `ℤ[ω]`. -/
theorem det_AM6 : (AM6).det = ⟨-543048, -813120⟩ := by decide +kernel
/-- `det(Sym^5(Z) − 1) = ⟨-748, -1120⟩` in `ℤ[ω]`. -/
theorem det_SZ6_sub_one : (SZ6 - 1).det = ⟨-748, -1120⟩ := by decide +kernel
/-- `det(Sym^5(Z) − 1) ≠ 0` in `ℤ[ω]`, so the Wada quotient is defined. -/
theorem det_symZ_sub_one_ne_zero_six : (symPow 5 (holZ Eis.ω) - 1).det ≠ 0 := by
  rw [symZ_six, det_SZ6_sub_one]; decide +kernel
/-- Over `ℤ[ω]`: `det Φ(∂r₂/∂x) = (-98)·det(Φ(z) − 1)` for `ρ_6⁺`. -/
theorem torsion_plus_six_eis :
    (foxD (rhoPlus Eis.ω 5) .x r2).det =
      ((-98 : ℤ) : Eis) * (symPow 5 (holZ Eis.ω) - 1).det := by
  rw [fox_plus_six, symZ_six, det_AP6, det_SZ6_sub_one]; decide +kernel
/-- Over `ℤ[ω]`: `det Φ(∂r₂/∂x) = (726)·det(Φ(z) − 1)` for `ρ_6⁻`. -/
theorem torsion_minus_six_eis :
    (foxD (rhoMinus Eis.ω 5) .x r2).det =
      ((726 : ℤ) : Eis) * (symPow 5 (holZ Eis.ω) - 1).det := by
  rw [fox_minus_six, symZ_six, det_AM6, det_SZ6_sub_one]; decide +kernel

end Data

/-! ## The exact torsions over any commutative ring with a primitive cube root of unity -/

section Main

variable {R : Type*} [CommRing R]

/-- **Exact torsion of the figure-eight exterior, N = 2, lift ⁺.** Over any commutative ring
`R` with `ω² + ω + 1 = 0`, for `ρ = Sym^1` of the holonomy (lift ⁺):
`det Φ(∂r₂/∂x) = (-2) · det(Φ(z) − 1)`, i.e. `T_2⁺ = -2`. -/
theorem torsion_plus_two (ω : R) (hω : ω ^ 2 + ω + 1 = 0) :
    (foxD (rhoPlus ω 1) .x r2).det = (-2 : R) * (symPow 1 (holZ ω) - 1).det := by
  rw [rhoPlus_eq_map ω hω, foxD_map, Kern.det_map, symZ_sub_one_eq_map ω hω,
    Kern.det_map, torsion_plus_two_eis, map_mul, map_intCast]
  push_cast
  rfl

/-- **The relator holds for `ρ_2⁺` over any `R`:** `Φ(r₂) = 1`, hence (by
`fox_fundamental`) `Φ(∂r₂/∂x)(Φx − 1) + Φ(∂r₂/∂z)(Φz − 1) = 0`. -/
theorem relator_plus_two (ω : R) (hω : ω ^ 2 + ω + 1 = 0) : evalW (rhoPlus ω 1) r2 = 1 := by
  rw [rhoPlus_eq_map ω hω, evalW_map, relator_plus_two_eis, map_one]

/-- **Exact torsion of the figure-eight exterior, N = 2, lift ⁻.** Over any commutative ring
`R` with `ω² + ω + 1 = 0`, for `ρ = Sym^1` of the holonomy (lift ⁻):
`det Φ(∂r₂/∂x) = (6) · det(Φ(z) − 1)`, i.e. `T_2⁻ = 6`. -/
theorem torsion_minus_two (ω : R) (hω : ω ^ 2 + ω + 1 = 0) :
    (foxD (rhoMinus ω 1) .x r2).det = (6 : R) * (symPow 1 (holZ ω) - 1).det := by
  rw [rhoMinus_eq_map ω hω, foxD_map, Kern.det_map, symZ_sub_one_eq_map ω hω,
    Kern.det_map, torsion_minus_two_eis, map_mul, map_intCast]
  push_cast
  rfl

/-- **The relator holds for `ρ_2⁻` over any `R`:** `Φ(r₂) = 1`, hence (by
`fox_fundamental`) `Φ(∂r₂/∂x)(Φx − 1) + Φ(∂r₂/∂z)(Φz − 1) = 0`. -/
theorem relator_minus_two (ω : R) (hω : ω ^ 2 + ω + 1 = 0) : evalW (rhoMinus ω 1) r2 = 1 := by
  rw [rhoMinus_eq_map ω hω, evalW_map, relator_minus_two_eis, map_one]

/-- **Exact torsion of the figure-eight exterior, N = 4, lift ⁺.** Over any commutative ring
`R` with `ω² + ω + 1 = 0`, for `ρ = Sym^3` of the holonomy (lift ⁺):
`det Φ(∂r₂/∂x) = (4) · det(Φ(z) − 1)`, i.e. `T_4⁺ = 4`. -/
theorem torsion_plus_four (ω : R) (hω : ω ^ 2 + ω + 1 = 0) :
    (foxD (rhoPlus ω 3) .x r2).det = (4 : R) * (symPow 3 (holZ ω) - 1).det := by
  rw [rhoPlus_eq_map ω hω, foxD_map, Kern.det_map, symZ_sub_one_eq_map ω hω,
    Kern.det_map, torsion_plus_four_eis, map_mul, map_intCast]
  push_cast
  rfl

/-- **The relator holds for `ρ_4⁺` over any `R`:** `Φ(r₂) = 1`, hence (by
`fox_fundamental`) `Φ(∂r₂/∂x)(Φx − 1) + Φ(∂r₂/∂z)(Φz − 1) = 0`. -/
theorem relator_plus_four (ω : R) (hω : ω ^ 2 + ω + 1 = 0) : evalW (rhoPlus ω 3) r2 = 1 := by
  rw [rhoPlus_eq_map ω hω, evalW_map, relator_plus_four_eis, map_one]

/-- **Exact torsion of the figure-eight exterior, N = 4, lift ⁻.** Over any commutative ring
`R` with `ω² + ω + 1 = 0`, for `ρ = Sym^3` of the holonomy (lift ⁻):
`det Φ(∂r₂/∂x) = (36) · det(Φ(z) − 1)`, i.e. `T_4⁻ = 36`. -/
theorem torsion_minus_four (ω : R) (hω : ω ^ 2 + ω + 1 = 0) :
    (foxD (rhoMinus ω 3) .x r2).det = (36 : R) * (symPow 3 (holZ ω) - 1).det := by
  rw [rhoMinus_eq_map ω hω, foxD_map, Kern.det_map, symZ_sub_one_eq_map ω hω,
    Kern.det_map, torsion_minus_four_eis, map_mul, map_intCast]
  push_cast
  rfl

/-- **The relator holds for `ρ_4⁻` over any `R`:** `Φ(r₂) = 1`, hence (by
`fox_fundamental`) `Φ(∂r₂/∂x)(Φx − 1) + Φ(∂r₂/∂z)(Φz − 1) = 0`. -/
theorem relator_minus_four (ω : R) (hω : ω ^ 2 + ω + 1 = 0) : evalW (rhoMinus ω 3) r2 = 1 := by
  rw [rhoMinus_eq_map ω hω, evalW_map, relator_minus_four_eis, map_one]

/-- **Exact torsion of the figure-eight exterior, N = 6, lift ⁺.** Over any commutative ring
`R` with `ω² + ω + 1 = 0`, for `ρ = Sym^5` of the holonomy (lift ⁺):
`det Φ(∂r₂/∂x) = (-98) · det(Φ(z) − 1)`, i.e. `T_6⁺ = -98`. -/
theorem torsion_plus_six (ω : R) (hω : ω ^ 2 + ω + 1 = 0) :
    (foxD (rhoPlus ω 5) .x r2).det = (-98 : R) * (symPow 5 (holZ ω) - 1).det := by
  rw [rhoPlus_eq_map ω hω, foxD_map, Kern.det_map, symZ_sub_one_eq_map ω hω,
    Kern.det_map, torsion_plus_six_eis, map_mul, map_intCast]
  push_cast
  rfl

/-- **The relator holds for `ρ_6⁺` over any `R`:** `Φ(r₂) = 1`, hence (by
`fox_fundamental`) `Φ(∂r₂/∂x)(Φx − 1) + Φ(∂r₂/∂z)(Φz − 1) = 0`. -/
theorem relator_plus_six (ω : R) (hω : ω ^ 2 + ω + 1 = 0) : evalW (rhoPlus ω 5) r2 = 1 := by
  rw [rhoPlus_eq_map ω hω, evalW_map, relator_plus_six_eis, map_one]

/-- **Exact torsion of the figure-eight exterior, N = 6, lift ⁻.** Over any commutative ring
`R` with `ω² + ω + 1 = 0`, for `ρ = Sym^5` of the holonomy (lift ⁻):
`det Φ(∂r₂/∂x) = (726) · det(Φ(z) − 1)`, i.e. `T_6⁻ = 726`. -/
theorem torsion_minus_six (ω : R) (hω : ω ^ 2 + ω + 1 = 0) :
    (foxD (rhoMinus ω 5) .x r2).det = (726 : R) * (symPow 5 (holZ ω) - 1).det := by
  rw [rhoMinus_eq_map ω hω, foxD_map, Kern.det_map, symZ_sub_one_eq_map ω hω,
    Kern.det_map, torsion_minus_six_eis, map_mul, map_intCast]
  push_cast
  rfl

/-- **The relator holds for `ρ_6⁻` over any `R`:** `Φ(r₂) = 1`, hence (by
`fox_fundamental`) `Φ(∂r₂/∂x)(Φx − 1) + Φ(∂r₂/∂z)(Φz − 1) = 0`. -/
theorem relator_minus_six (ω : R) (hω : ω ^ 2 + ω + 1 = 0) : evalW (rhoMinus ω 5) r2 = 1 := by
  rw [rhoMinus_eq_map ω hω, evalW_map, relator_minus_six_eis, map_one]

end Main

end QOU.MassTheory.MuonConditional.Fig8ExactTorsion
