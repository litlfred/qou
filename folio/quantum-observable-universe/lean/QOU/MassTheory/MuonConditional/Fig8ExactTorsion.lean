/-
Copyright (c) 2026 litlfred. All rights reserved.
Audit: docs/audits/2026-12-18-muon-conditional-six-step.md (§4c)
-/
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.FinCases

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

## What Lean checks and what is supplied as data

*Checked in Lean (no data trusted):*
* the knot-group relation `w x = y w` for the 2×2 holonomy, over any `R` with `ω² + ω + 1 = 0`
  (`knot_relation`), and that the inverse matrices are inverses;
* the Fox fundamental formula `∂w/∂x·(Φx − 1) + ∂w/∂z·(Φz − 1) = Φ(w) − 1` for every word
  and every representation into any ring (`fox_fundamental`), by induction on the word;
* `Sym^{N−1}` is computed in Lean from the 2×2 matrices (`symMat`: coefficients of
  `(pX + rY)^{d−i}(qX + sY)^i`), and the Fox derivative `∂r₂/∂x` is computed in Lean from the
  word (`foxD`);
* that these computed matrices equal the printed literals, that `Φ(r₂) = 1` (the relator holds
  for `Sym^{N−1}`), the determinants, and the quotients, all by `decide +kernel` over the
  computable ring `Eis = ℤ[ω]` defined here (kernel evaluation; no `native_decide`);
* transport to an arbitrary `R` along the ring map `ℤ[ω] → R`, `ω ↦ ω` (`Eis.toRing`).

*Supplied as data:* the matrix literals `SX…`, `AP…`, `AM…` and the integers `T_N` were printed
by an exact-arithmetic script (`lean-gen/gen_fig8.py` in the muon-conditional working folder).
Lean does not trust them: each literal is proved equal to the Lean-computed object.

*Not checked here:* that `Sym^{N−1}` is multiplicative in general, that the Wada quotient is
the Reidemeister torsion (Wada 1994, Kitano 1996), and the spin-structure bookkeeping that
identifies `±` with Park's acyclic spin structures (arXiv 1712.08270, §5). `N = 8`
(`T₈⁺ = 9604`, `T₈⁻ = 72900`) is computed by the same script but not checked here: the same
`decide +kernel` pipeline at N = 8 ran out of memory (11 GB cap) on 2026-12-18.
-/

namespace QOU.MassTheory.MuonConditional.Fig8ExactTorsion

/-! ## The 2×2 holonomy over any commutative ring -/

section Holonomy

variable {R : Type*} [CommRing R]

/-- The meridian holonomy `X = [[1, 1], [0, 1]]`. -/
def holX : Matrix (Fin 2) (Fin 2) R := !![1, 1; 0, 1]

/-- Its inverse `X⁻¹ = [[1, −1], [0, 1]]`, written out (no division). -/
def holXinv : Matrix (Fin 2) (Fin 2) R := !![1, -1; 0, 1]

/-- The second meridian `Y = [[1, 0], [u, 1]]` with `u = −ω`. -/
def holY (ω : R) : Matrix (Fin 2) (Fin 2) R := !![1, 0; -ω, 1]

/-- Its inverse `Y⁻¹ = [[1, 0], [ω, 1]]`. -/
def holYinv (ω : R) : Matrix (Fin 2) (Fin 2) R := !![1, 0; ω, 1]

/-- The loxodromic generator `Z = X·Y`. -/
def holZ (ω : R) : Matrix (Fin 2) (Fin 2) R := holX * holY ω

/-- `Z⁻¹ = Y⁻¹·X⁻¹`. -/
def holZinv (ω : R) : Matrix (Fin 2) (Fin 2) R := holYinv ω * holXinv

/-- `w = X⁻¹ Y X Y⁻¹`. -/
def holW (ω : R) : Matrix (Fin 2) (Fin 2) R := holXinv * holY ω * holX * holYinv ω

/-- `X · X⁻¹ = 1`. -/
theorem holX_mul_holXinv : (holX : Matrix (Fin 2) (Fin 2) R) * holXinv = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [holX, holXinv, Matrix.mul_apply, Fin.sum_univ_two]

/-- `X⁻¹ · X = 1`. -/
theorem holXinv_mul_holX : (holXinv : Matrix (Fin 2) (Fin 2) R) * holX = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [holX, holXinv, Matrix.mul_apply, Fin.sum_univ_two]

/-- `Y · Y⁻¹ = 1`, for every `ω`. -/
theorem holY_mul_holYinv (ω : R) : holY ω * holYinv ω = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [holY, holYinv, Matrix.mul_apply, Fin.sum_univ_two]

/-- `Y⁻¹ · Y = 1`, for every `ω`. -/
theorem holYinv_mul_holY (ω : R) : holYinv ω * holY ω = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [holY, holYinv, Matrix.mul_apply, Fin.sum_univ_two]

/-- **The figure-eight relation holds for the holonomy.** If `ω² + ω + 1 = 0`, then with
`w = X⁻¹ Y X Y⁻¹` one has `w X = Y w`. (The defect `w X − Y w` has entries `ω² + ω + 1` and
`ω(ω² + ω + 1)`, so it vanishes exactly on the root.) -/
theorem knot_relation (ω : R) (hω : ω ^ 2 + ω + 1 = 0) : holW ω * holX = holY ω * holW ω := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [holW, holX, holXinv, holY, holYinv, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first
      | linear_combination (0 : R) * hω
      | linear_combination hω
      | linear_combination (-1 : R) * hω
      | linear_combination ω * hω

end Holonomy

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
  nsmul_zero a := by ext <;> simp
  nsmul_succ n a := by ext <;> simp <;> ring
  zsmul n a := ⟨n * a.re, n * a.im⟩
  zsmul_zero' a := by ext <;> simp
  zsmul_succ' n a := by ext <;> simp <;> ring
  zsmul_neg' n a := by ext <;> simp [Int.negSucc_eq] <;> ring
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

/-! ## Symmetric powers, determinants and Fox calculus -/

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

/-- `Sym^d` of a 2×2 matrix `g = [[p, q], [r, s]]` in the basis `X^{d−i} Y^i`: column `i` holds
the coefficients of `(pX + rY)^{d−i} (qX + sY)^i`. -/
def symMat (d : ℕ) (g : Matrix (Fin 2) (Fin 2) R) : Matrix (Fin (d + 1)) (Fin (d + 1)) R :=
  Matrix.of fun j i =>
    (polyMul (polyPow [g 0 0, g 1 0] (d - i)) (polyPow [g 0 1, g 1 1] i)).getD j 0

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
theorem symMat_map (f : R →+* S) (d : ℕ) (g : Matrix (Fin 2) (Fin 2) R) :
    symMat d (g.map f) = (symMat d g).map f := by
  ext j i
  simp only [symMat, Matrix.of_apply, Matrix.map_apply]
  rw [← getD_map_hom, polyMul_map, polyPow_map, polyPow_map]
  rfl

/-- Laplace expansion along the first row, as a computable recursion. -/
def detL : (n : ℕ) → Matrix (Fin n) (Fin n) R → R
  | 0, _ => 1
  | n + 1, M => ∑ j : Fin (n + 1),
      (-1) ^ (j : ℕ) * M 0 j * detL n (M.submatrix Fin.succ j.succAbove)

/-- `detL` is the determinant (Mathlib's `Matrix.det_succ_row_zero`, by induction). -/
theorem detL_eq_det : ∀ (n : ℕ) (M : Matrix (Fin n) (Fin n) R), detL n M = M.det
  | 0, M => by simp [detL]
  | n + 1, M => by
    rw [detL, Matrix.det_succ_row_zero]
    simp [detL_eq_det n]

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
def rhoPlus (ω : R) (d : ℕ) : Rep (Matrix (Fin (d + 1)) (Fin (d + 1)) R) :=
  ⟨symMat d holX, symMat d holXinv, symMat d (holZ ω), symMat d (holZinv ω)⟩

/-- `ρ_N⁻`: the other spin lift, meridian `x ↦ −Sym^{d}(X)`; `z = x y` is unchanged. -/
def rhoMinus (ω : R) (d : ℕ) : Rep (Matrix (Fin (d + 1)) (Fin (d + 1)) R) :=
  ⟨-symMat d holX, -symMat d holXinv, symMat d (holZ ω), symMat d (holZinv ω)⟩

section Transport

variable (ω : R) (hω : ω ^ 2 + ω + 1 = 0)

/-- `X` over `R` is the image of `X` over `ℤ[ω]`. -/
theorem holX_map : (holX : Matrix (Fin 2) (Fin 2) Eis).map (Eis.toRing ω hω) = holX := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [holX]

/-- `X⁻¹` over `R` is the image of `X⁻¹` over `ℤ[ω]`. -/
theorem holXinv_map :
    (holXinv : Matrix (Fin 2) (Fin 2) Eis).map (Eis.toRing ω hω) = holXinv := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [holXinv]

/-- `Y` over `R` is the image of `Y` over `ℤ[ω]`. -/
theorem holY_map : (holY Eis.ω).map (Eis.toRing ω hω) = holY ω := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [holY]

/-- `Y⁻¹` over `R` is the image of `Y⁻¹` over `ℤ[ω]`. -/
theorem holYinv_map : (holYinv Eis.ω).map (Eis.toRing ω hω) = holYinv ω := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [holYinv]

/-- `Z` over `R` is the image of `Z` over `ℤ[ω]`. -/
theorem holZ_map : (holZ Eis.ω).map (Eis.toRing ω hω) = holZ ω := by
  rw [holZ, Matrix.map_mul, holX_map, holY_map, holZ]

/-- `Z⁻¹` over `R` is the image of `Z⁻¹` over `ℤ[ω]`. -/
theorem holZinv_map : (holZinv Eis.ω).map (Eis.toRing ω hω) = holZinv ω := by
  rw [holZinv, Matrix.map_mul, holXinv_map, holYinv_map, holZinv]

/-- `ρ_N⁺` over `R` is the image of `ρ_N⁺` over `ℤ[ω]`. -/
theorem rhoPlus_eq_map (d : ℕ) :
    rhoPlus ω d = (rhoPlus Eis.ω d).map (Eis.toRing ω hω).mapMatrix := by
  simp only [rhoPlus, Rep.map, RingHom.mapMatrix_apply, ← symMat_map, holX_map, holXinv_map,
    holZ_map, holZinv_map]

/-- `ρ_N⁻` over `R` is the image of `ρ_N⁻` over `ℤ[ω]`. -/
theorem rhoMinus_eq_map (d : ℕ) :
    rhoMinus ω d = (rhoMinus Eis.ω d).map (Eis.toRing ω hω).mapMatrix := by
  simp only [rhoMinus, Rep.map, map_neg, RingHom.mapMatrix_apply, ← symMat_map, holX_map,
    holXinv_map, holZ_map, holZinv_map]

/-- `Sym^d(Z) − 1` over `R` is the image of the same matrix over `ℤ[ω]`. -/
theorem symZ_sub_one_eq_map (d : ℕ) :
    symMat d (holZ ω) - 1 = (Eis.toRing ω hω).mapMatrix (symMat d (holZ Eis.ω) - 1) := by
  rw [map_sub, map_one, RingHom.mapMatrix_apply, ← symMat_map, holZ_map]

end Transport

end Reps

/-! ## Data: the literal matrices (printed by `gen_fig8.py`, each checked below) -/

section Data

open Eis

/-! ### N = 2 -/

/-- Literal (checked below). -/
def SX2 : Matrix (Fin 2) (Fin 2) Eis :=
  !![⟨1, 0⟩, ⟨1, 0⟩;
    ⟨0, 0⟩, ⟨1, 0⟩]
/-- Literal (checked below). -/
def SXi2 : Matrix (Fin 2) (Fin 2) Eis :=
  !![⟨1, 0⟩, ⟨-1, 0⟩;
    ⟨0, 0⟩, ⟨1, 0⟩]
/-- Literal (checked below). -/
def SZ2 : Matrix (Fin 2) (Fin 2) Eis :=
  !![⟨1, -1⟩, ⟨1, 0⟩;
    ⟨0, -1⟩, ⟨1, 0⟩]
/-- Literal (checked below). -/
def SZi2 : Matrix (Fin 2) (Fin 2) Eis :=
  !![⟨1, 0⟩, ⟨-1, 0⟩;
    ⟨0, 1⟩, ⟨1, -1⟩]
/-- Literal (checked below). -/
def AP2 : Matrix (Fin 2) (Fin 2) Eis :=
  !![⟨1, 0⟩, ⟨-1, 1⟩;
    ⟨0, -1⟩, ⟨1, 0⟩]
/-- Literal (checked below). -/
def AM2 : Matrix (Fin 2) (Fin 2) Eis :=
  !![⟨1, 2⟩, ⟨1, -1⟩;
    ⟨0, -3⟩, ⟨1, 2⟩]

/-- `Sym^1(X)` computed in Lean equals the literal `SX2`. -/
theorem symX_two : symMat 1 (holX : Matrix (Fin 2) (Fin 2) Eis) = SX2 := by decide +kernel
/-- `Sym^1(X⁻¹)` computed in Lean equals the literal `SXi2`. -/
theorem symXinv_two : symMat 1 (holXinv : Matrix (Fin 2) (Fin 2) Eis) = SXi2 := by
  decide +kernel
/-- `Sym^1(Z)` computed in Lean equals the literal `SZ2`. -/
theorem symZ_two : symMat 1 (holZ Eis.ω) = SZ2 := by decide +kernel
/-- `Sym^1(Z⁻¹)` computed in Lean equals the literal `SZi2`. -/
theorem symZinv_two : symMat 1 (holZinv Eis.ω) = SZi2 := by decide +kernel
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
theorem det_AP2 : (AP2).det = ⟨0, -2⟩ := by rw [← detL_eq_det]; decide +kernel
/-- `det AM2 = ⟨0, 6⟩` in `ℤ[ω]`. -/
theorem det_AM2 : (AM2).det = ⟨0, 6⟩ := by rw [← detL_eq_det]; decide +kernel
/-- `det(Sym^1(Z) − 1) = ⟨0, 1⟩` in `ℤ[ω]`. -/
theorem det_SZ2_sub_one : (SZ2 - 1).det = ⟨0, 1⟩ := by rw [← detL_eq_det]; decide +kernel
/-- `det(Sym^1(Z) − 1) ≠ 0` in `ℤ[ω]`, so the Wada quotient is defined. -/
theorem det_symZ_sub_one_ne_zero_two : (symMat 1 (holZ Eis.ω) - 1).det ≠ 0 := by
  rw [symZ_two, det_SZ2_sub_one]; decide +kernel
/-- Over `ℤ[ω]`: `det Φ(∂r₂/∂x) = (-2)·det(Φ(z) − 1)` for `ρ_2⁺`. -/
theorem torsion_plus_two_eis :
    (foxD (rhoPlus Eis.ω 1) .x r2).det =
      ((-2 : ℤ) : Eis) * (symMat 1 (holZ Eis.ω) - 1).det := by
  rw [fox_plus_two, symZ_two, det_AP2, det_SZ2_sub_one]; decide +kernel
/-- Over `ℤ[ω]`: `det Φ(∂r₂/∂x) = (6)·det(Φ(z) − 1)` for `ρ_2⁻`. -/
theorem torsion_minus_two_eis :
    (foxD (rhoMinus Eis.ω 1) .x r2).det =
      ((6 : ℤ) : Eis) * (symMat 1 (holZ Eis.ω) - 1).det := by
  rw [fox_minus_two, symZ_two, det_AM2, det_SZ2_sub_one]; decide +kernel
/-! ### N = 4 -/

/-- Literal (checked below). -/
def SX4 : Matrix (Fin 4) (Fin 4) Eis :=
  !![⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩;
    ⟨0, 0⟩, ⟨1, 0⟩, ⟨2, 0⟩, ⟨3, 0⟩;
    ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨3, 0⟩;
    ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩]
/-- Literal (checked below). -/
def SXi4 : Matrix (Fin 4) (Fin 4) Eis :=
  !![⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩, ⟨-1, 0⟩;
    ⟨0, 0⟩, ⟨1, 0⟩, ⟨-2, 0⟩, ⟨3, 0⟩;
    ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨-3, 0⟩;
    ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩]
/-- Literal (checked below). -/
def SZ4 : Matrix (Fin 4) (Fin 4) Eis :=
  !![⟨-3, -6⟩, ⟨0, -3⟩, ⟨1, -1⟩, ⟨1, 0⟩;
    ⟨-9, -9⟩, ⟨-2, -7⟩, ⟨2, -3⟩, ⟨3, 0⟩;
    ⟨-6, -3⟩, ⟨-3, -5⟩, ⟨1, -3⟩, ⟨3, 0⟩;
    ⟨-1, 0⟩, ⟨-1, -1⟩, ⟨0, -1⟩, ⟨1, 0⟩]
/-- Literal (checked below). -/
def SZi4 : Matrix (Fin 4) (Fin 4) Eis :=
  !![⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩, ⟨-1, 0⟩;
    ⟨0, 3⟩, ⟨1, -3⟩, ⟨-2, 3⟩, ⟨3, -3⟩;
    ⟨-3, -3⟩, ⟨3, 5⟩, ⟨-2, -7⟩, ⟨0, 9⟩;
    ⟨1, 0⟩, ⟨-2, -1⟩, ⟨3, 3⟩, ⟨-3, -6⟩]
/-- Literal (checked below). -/
def AP4 : Matrix (Fin 4) (Fin 4) Eis :=
  !![⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩;
    ⟨0, -9⟩, ⟨4, 12⟩, ⟨-5, -16⟩, ⟨-3, 24⟩;
    ⟨-15, -9⟩, ⟨9, -2⟩, ⟨-8, 6⟩, ⟨33, 0⟩;
    ⟨-1, 6⟩, ⟨-1, -1⟩, ⟨0, -3⟩, ⟨-11, -6⟩]
/-- Literal (checked below). -/
def AM4 : Matrix (Fin 4) (Fin 4) Eis :=
  !![⟨-3, 0⟩, ⟨3, -2⟩, ⟨-5, 2⟩, ⟨12, 0⟩;
    ⟨6, 9⟩, ⟨-8, -4⟩, ⟨5, 4⟩, ⟨-9, -18⟩;
    ⟨9, -3⟩, ⟨3, 6⟩, ⟨4, 2⟩, ⟨-27, -6⟩;
    ⟨-3, -6⟩, ⟨-1, -3⟩, ⟨2, 3⟩, ⟨9, 6⟩]

/-- `Sym^3(X)` computed in Lean equals the literal `SX4`. -/
theorem symX_four : symMat 3 (holX : Matrix (Fin 2) (Fin 2) Eis) = SX4 := by decide +kernel
/-- `Sym^3(X⁻¹)` computed in Lean equals the literal `SXi4`. -/
theorem symXinv_four : symMat 3 (holXinv : Matrix (Fin 2) (Fin 2) Eis) = SXi4 := by
  decide +kernel
/-- `Sym^3(Z)` computed in Lean equals the literal `SZ4`. -/
theorem symZ_four : symMat 3 (holZ Eis.ω) = SZ4 := by decide +kernel
/-- `Sym^3(Z⁻¹)` computed in Lean equals the literal `SZi4`. -/
theorem symZinv_four : symMat 3 (holZinv Eis.ω) = SZi4 := by decide +kernel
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
theorem det_AP4 : (AP4).det = ⟨-60, -32⟩ := by rw [← detL_eq_det]; decide +kernel
/-- `det AM4 = ⟨-540, -288⟩` in `ℤ[ω]`. -/
theorem det_AM4 : (AM4).det = ⟨-540, -288⟩ := by rw [← detL_eq_det]; decide +kernel
/-- `det(Sym^3(Z) − 1) = ⟨-15, -8⟩` in `ℤ[ω]`. -/
theorem det_SZ4_sub_one : (SZ4 - 1).det = ⟨-15, -8⟩ := by rw [← detL_eq_det]; decide +kernel
/-- `det(Sym^3(Z) − 1) ≠ 0` in `ℤ[ω]`, so the Wada quotient is defined. -/
theorem det_symZ_sub_one_ne_zero_four : (symMat 3 (holZ Eis.ω) - 1).det ≠ 0 := by
  rw [symZ_four, det_SZ4_sub_one]; decide +kernel
/-- Over `ℤ[ω]`: `det Φ(∂r₂/∂x) = (4)·det(Φ(z) − 1)` for `ρ_4⁺`. -/
theorem torsion_plus_four_eis :
    (foxD (rhoPlus Eis.ω 3) .x r2).det =
      ((4 : ℤ) : Eis) * (symMat 3 (holZ Eis.ω) - 1).det := by
  rw [fox_plus_four, symZ_four, det_AP4, det_SZ4_sub_one]; decide +kernel
/-- Over `ℤ[ω]`: `det Φ(∂r₂/∂x) = (36)·det(Φ(z) − 1)` for `ρ_4⁻`. -/
theorem torsion_minus_four_eis :
    (foxD (rhoMinus Eis.ω 3) .x r2).det =
      ((36 : ℤ) : Eis) * (symMat 3 (holZ Eis.ω) - 1).det := by
  rw [fox_minus_four, symZ_four, det_AM4, det_SZ4_sub_one]; decide +kernel
/-! ### N = 6 -/

/-- Literal (checked below). -/
def SX6 : Matrix (Fin 6) (Fin 6) Eis :=
  !![⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩;
    ⟨0, 0⟩, ⟨1, 0⟩, ⟨2, 0⟩, ⟨3, 0⟩, ⟨4, 0⟩, ⟨5, 0⟩;
    ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨3, 0⟩, ⟨6, 0⟩, ⟨10, 0⟩;
    ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨4, 0⟩, ⟨10, 0⟩;
    ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨5, 0⟩;
    ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩]
/-- Literal (checked below). -/
def SXi6 : Matrix (Fin 6) (Fin 6) Eis :=
  !![⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩, ⟨-1, 0⟩;
    ⟨0, 0⟩, ⟨1, 0⟩, ⟨-2, 0⟩, ⟨3, 0⟩, ⟨-4, 0⟩, ⟨5, 0⟩;
    ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨-3, 0⟩, ⟨6, 0⟩, ⟨-10, 0⟩;
    ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨-4, 0⟩, ⟨10, 0⟩;
    ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨-5, 0⟩;
    ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩]
/-- Literal (checked below). -/
def SZ6 : Matrix (Fin 6) (Fin 6) Eis :=
  !![⟨-18, -9⟩, ⟨-9, -9⟩, ⟨-3, -6⟩, ⟨0, -3⟩, ⟨1, -1⟩, ⟨1, 0⟩;
    ⟨-45, 0⟩, ⟨-33, -21⟩, ⟨-15, -21⟩, ⟨-2, -13⟩, ⟨4, -5⟩, ⟨5, 0⟩;
    ⟨-30, 30⟩, ⟨-42, -12⟩, ⟨-27, -27⟩, ⟨-7, -22⟩, ⟨6, -10⟩, ⟨10, 0⟩;
    ⟨0, 30⟩, ⟨-22, 4⟩, ⟨-22, -15⟩, ⟨-9, -18⟩, ⟨4, -10⟩, ⟨10, 0⟩;
    ⟨5, 10⟩, ⟨-4, 5⟩, ⟨-8, -3⟩, ⟨-5, -7⟩, ⟨1, -5⟩, ⟨5, 0⟩;
    ⟨1, 1⟩, ⟨0, 1⟩, ⟨-1, 0⟩, ⟨-1, -1⟩, ⟨0, -1⟩, ⟨1, 0⟩]
/-- Literal (checked below). -/
def SZi6 : Matrix (Fin 6) (Fin 6) Eis :=
  !![⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩, ⟨-1, 0⟩;
    ⟨0, 5⟩, ⟨1, -5⟩, ⟨-2, 5⟩, ⟨3, -5⟩, ⟨-4, 5⟩, ⟨5, -5⟩;
    ⟨-10, -10⟩, ⟨10, 14⟩, ⟨-9, -18⟩, ⟨7, 22⟩, ⟨-4, -26⟩, ⟨0, 30⟩;
    ⟨10, 0⟩, ⟨-16, -6⟩, ⟨22, 15⟩, ⟨-27, -27⟩, ⟨30, 42⟩, ⟨-30, -60⟩;
    ⟨0, 5⟩, ⟨4, -5⟩, ⟨-11, 2⟩, ⟨21, 6⟩, ⟨-33, -21⟩, ⟨45, 45⟩;
    ⟨-1, -1⟩, ⟨1, 2⟩, ⟨0, -3⟩, ⟨-3, 3⟩, ⟨9, 0⟩, ⟨-18, -9⟩]
/-- Literal (checked below). -/
def AP6 : Matrix (Fin 6) (Fin 6) Eis :=
  !![⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩, ⟨-1, 0⟩, ⟨1, 0⟩, ⟨-2, -1⟩;
    ⟨5, -5⟩, ⟨-4, 15⟩, ⟨-2, -30⟩, ⟨8, 50⟩, ⟨-10, -85⟩, ⟨15, 170⟩;
    ⟨-10, -40⟩, ⟨50, 48⟩, ⟨-71, -28⟩, ⟨85, 11⟩, ⟨-136, -12⟩, ⟨270, -40⟩;
    ⟨-80, -40⟩, ⟨40, -38⟩, ⟨16, 67⟩, ⟨-23, -64⟩, ⟨4, 100⟩, ⟨-70, -160⟩;
    ⟨-5, 55⟩, ⟨-44, -41⟩, ⟨22, -3⟩, ⟨-15, 4⟩, ⟨84, 29⟩, ⟨-165, -80⟩;
    ⟨21, 11⟩, ⟨-5, 9⟩, ⟨0, 0⟩, ⟨-3, -8⟩, ⟨-15, -9⟩, ⟨41, 50⟩]
/-- Literal (checked below). -/
def AM6 : Matrix (Fin 6) (Fin 6) Eis :=
  !![⟨-1, -2⟩, ⟨5, 2⟩, ⟨-9, 0⟩, ⟨15, -2⟩, ⟨-29, 2⟩, ⟨62, 1⟩;
    ⟨-15, -5⟩, ⟨2, -15⟩, ⟨16, 26⟩, ⟨-30, -34⟩, ⟨58, 65⟩, ⟨-155, -160⟩;
    ⟨10, 40⟩, ⟨-42, -28⟩, ⟨37, 6⟩, ⟨-45, -19⟩, ⟨92, 44⟩, ⟨-130, 20⟩;
    ⟨60, 20⟩, ⟨-12, 34⟩, ⟨-8, -31⟩, ⟨-11, 42⟩, ⟨24, -108⟩, ⟨-10, 160⟩;
    ⟨-5, -45⟩, ⟨28, 21⟩, ⟨-8, 1⟩, ⟨19, 6⟩, ⟨-86, -29⟩, ⟨185, 90⟩;
    ⟨-17, -7⟩, ⟨3, -7⟩, ⟨-2, -2⟩, ⟨3, 8⟩, ⟨13, 7⟩, ⟨-41, -52⟩]

/-- `Sym^5(X)` computed in Lean equals the literal `SX6`. -/
theorem symX_six : symMat 5 (holX : Matrix (Fin 2) (Fin 2) Eis) = SX6 := by decide +kernel
/-- `Sym^5(X⁻¹)` computed in Lean equals the literal `SXi6`. -/
theorem symXinv_six : symMat 5 (holXinv : Matrix (Fin 2) (Fin 2) Eis) = SXi6 := by
  decide +kernel
/-- `Sym^5(Z)` computed in Lean equals the literal `SZ6`. -/
theorem symZ_six : symMat 5 (holZ Eis.ω) = SZ6 := by decide +kernel
/-- `Sym^5(Z⁻¹)` computed in Lean equals the literal `SZi6`. -/
theorem symZinv_six : symMat 5 (holZinv Eis.ω) = SZi6 := by decide +kernel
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
theorem det_AP6 : (AP6).det = ⟨73304, 109760⟩ := by rw [← detL_eq_det]; decide +kernel
/-- `det AM6 = ⟨-543048, -813120⟩` in `ℤ[ω]`. -/
theorem det_AM6 : (AM6).det = ⟨-543048, -813120⟩ := by rw [← detL_eq_det]; decide +kernel
/-- `det(Sym^5(Z) − 1) = ⟨-748, -1120⟩` in `ℤ[ω]`. -/
theorem det_SZ6_sub_one : (SZ6 - 1).det = ⟨-748, -1120⟩ := by rw [← detL_eq_det]; decide +kernel
/-- `det(Sym^5(Z) − 1) ≠ 0` in `ℤ[ω]`, so the Wada quotient is defined. -/
theorem det_symZ_sub_one_ne_zero_six : (symMat 5 (holZ Eis.ω) - 1).det ≠ 0 := by
  rw [symZ_six, det_SZ6_sub_one]; decide +kernel
/-- Over `ℤ[ω]`: `det Φ(∂r₂/∂x) = (-98)·det(Φ(z) − 1)` for `ρ_6⁺`. -/
theorem torsion_plus_six_eis :
    (foxD (rhoPlus Eis.ω 5) .x r2).det =
      ((-98 : ℤ) : Eis) * (symMat 5 (holZ Eis.ω) - 1).det := by
  rw [fox_plus_six, symZ_six, det_AP6, det_SZ6_sub_one]; decide +kernel
/-- Over `ℤ[ω]`: `det Φ(∂r₂/∂x) = (726)·det(Φ(z) − 1)` for `ρ_6⁻`. -/
theorem torsion_minus_six_eis :
    (foxD (rhoMinus Eis.ω 5) .x r2).det =
      ((726 : ℤ) : Eis) * (symMat 5 (holZ Eis.ω) - 1).det := by
  rw [fox_minus_six, symZ_six, det_AM6, det_SZ6_sub_one]; decide +kernel

end Data

/-! ## The exact torsions over any commutative ring with a primitive cube root of unity -/

section Main

variable {R : Type*} [CommRing R]

/-- **Exact torsion of the figure-eight exterior, N = 2, lift ⁺.** Over any commutative ring
`R` with `ω² + ω + 1 = 0`, for `ρ = Sym^1` of the holonomy (lift ⁺):
`det Φ(∂r₂/∂x) = (-2) · det(Φ(z) − 1)`, i.e. `T_2⁺ = -2`. -/
theorem torsion_plus_two (ω : R) (hω : ω ^ 2 + ω + 1 = 0) :
    (foxD (rhoPlus ω 1) .x r2).det = (-2 : R) * (symMat 1 (holZ ω) - 1).det := by
  rw [rhoPlus_eq_map ω hω, foxD_map, ← RingHom.map_det, symZ_sub_one_eq_map ω hω,
    ← RingHom.map_det, torsion_plus_two_eis, map_mul, map_intCast]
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
    (foxD (rhoMinus ω 1) .x r2).det = (6 : R) * (symMat 1 (holZ ω) - 1).det := by
  rw [rhoMinus_eq_map ω hω, foxD_map, ← RingHom.map_det, symZ_sub_one_eq_map ω hω,
    ← RingHom.map_det, torsion_minus_two_eis, map_mul, map_intCast]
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
    (foxD (rhoPlus ω 3) .x r2).det = (4 : R) * (symMat 3 (holZ ω) - 1).det := by
  rw [rhoPlus_eq_map ω hω, foxD_map, ← RingHom.map_det, symZ_sub_one_eq_map ω hω,
    ← RingHom.map_det, torsion_plus_four_eis, map_mul, map_intCast]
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
    (foxD (rhoMinus ω 3) .x r2).det = (36 : R) * (symMat 3 (holZ ω) - 1).det := by
  rw [rhoMinus_eq_map ω hω, foxD_map, ← RingHom.map_det, symZ_sub_one_eq_map ω hω,
    ← RingHom.map_det, torsion_minus_four_eis, map_mul, map_intCast]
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
    (foxD (rhoPlus ω 5) .x r2).det = (-98 : R) * (symMat 5 (holZ ω) - 1).det := by
  rw [rhoPlus_eq_map ω hω, foxD_map, ← RingHom.map_det, symZ_sub_one_eq_map ω hω,
    ← RingHom.map_det, torsion_plus_six_eis, map_mul, map_intCast]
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
    (foxD (rhoMinus ω 5) .x r2).det = (726 : R) * (symMat 5 (holZ ω) - 1).det := by
  rw [rhoMinus_eq_map ω hω, foxD_map, ← RingHom.map_det, symZ_sub_one_eq_map ω hω,
    ← RingHom.map_det, torsion_minus_six_eis, map_mul, map_intCast]
  push_cast
  rfl

/-- **The relator holds for `ρ_6⁻` over any `R`:** `Φ(r₂) = 1`, hence (by
`fox_fundamental`) `Φ(∂r₂/∂x)(Φx − 1) + Φ(∂r₂/∂z)(Φz − 1) = 0`. -/
theorem relator_minus_six (ω : R) (hω : ω ^ 2 + ω + 1 = 0) : evalW (rhoMinus ω 5) r2 = 1 := by
  rw [rhoMinus_eq_map ω hω, evalW_map, relator_minus_six_eis, map_one]

end Main

end QOU.MassTheory.MuonConditional.Fig8ExactTorsion
