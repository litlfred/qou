/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.UnitGtOneDichotomy
import Mathlib.Algebra.Ring.Prod
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Data.Fintype.Basic

/-!
# The two open sign bits reduce to conventions and one relative bit

Bean `qou-pm7s` (ledger "Two bits, record both, adopt none", owner ruling 2026-12-04) and the
chirality / hypercharge sign bits (bean `qou-h0zz`, register row N37). Owner tap 2026-12-18 21:11Z:
the ledger records one bit.

## Part A. The complex bit `C` is the N37 convention up to an inner automorphism

The ledger (`docs/audits/2026-12-04-one-ordering-sign-bits.md`) says `C` flips the sign of the
hypercharge `Y` *relative to the `T₃` order* (`minus_copy_c_flips`), and flips the chirality grading
`γ` (`gamma_conj`). Register row N37 (a convention, not counted) is complementation `S ↦ Sᶜ` on
`Λ(𝟓)`: it negates every charge and exchanges the two helicity halves.

On a state label `(T₃, Y, γ)`:
* `cBit`  : `(t, y, g) ↦ (t, −y, −g)`;
* `n37`   : `(t, y, g) ↦ (−t, −y, −g)`;
* `weyl`  : `(t, y, g) ↦ (−t, y, g)`, the Weyl reflection of the weak `SU(2)`.

`cBit_eq_n37_comp_weyl`: `C = N37 ∘ w`. `weyl_is_inner`: `w` is conjugation by
`[[0, −1], [1, 0]]`, which has determinant `1`: an `SU(2)_L` gauge element. It moves the vev to the
other slot together with the charge formula (`2Q = −2T₃ + Y`) and the `H`/`H̃` assignment, so it
changes no physical quantity. (At a frozen formula `2Q = 2T₃ + Y` it would be the `u ↔ d`
relabelling, which is not a convention.)
`charge_n37`: N37 negates `2Q = 2T₃ + Y`, so it is the electric-charge sign convention.

Reading: the value of `C` carries nothing beyond two conventions, N37 and the Cartan orientation.
Every `C`-odd row of the ledger (Bring orientation, Stokes `±i`, sign of `Y`, chirality, CKM phase
sign) is therefore fixed *relative to N37* by its derived relative sign.

## Part B. The time bit `χ` is a naming convention times one relative bit

`χ` is the bar involution: `q ↦ q⁻¹` together with `σ ↦ σ⁻¹`. The corpus proves
`𝔪(β̄)(q) = 𝔪(β)(q⁻¹)` (`antiparticle-mass-readout`). Abstractly: a set of words `Wd` with an
involution `mir`, and a mass `m : Wd → Rˣ → R` with `m (mir w) u = m w u⁻¹`.
A *reading* is a root `u` and an orientation `o ∈ {id, mir}`; it reads `w ↦ m (o w) u`.

* `read_bar`: the reading `(u⁻¹, mir)` equals the reading `(u, id)`, and `(u⁻¹, id)` equals
  `(u, mir)`. So the four readings fall into two classes, and the full bar involution maps each
  class to itself: its value is a naming of the root, not a choice.
* `unique_root_gt_one`: over an ordered field, for `u > 0`, `u ≠ 1`, exactly one of `u`, `u⁻¹` is
  `> 1`. So the naming "`q₀ > 1`" picks one representative in each class, and what is left is one
  bit: the word orientation relative to the root `> 1`. That is N5's positive-versus-mirror bit,
  which the owner tied to `β⁻` decay (ruling 2026-12-11). It is the deck bit `q ↦ q⁻¹` that N32
  states once (`MathlibExt/DeckInvolution.lean`).

Commutative-ring and ordered-ring algebra only. No empirical value enters. No sign is adopted here.
-/

namespace QOU.StandardModel.SignBitsAreConventions

/-! ## Part A -/

section PartA

variable {R : Type*} [CommRing R]

/-- The complex bit on a state label `(T₃, Y, γ)`: flips `Y` relative to the `T₃` order and
flips the chirality grading. -/
def cBit (x : R × R × R) : R × R × R := (x.1, -x.2.1, -x.2.2)

/-- Register row N37 (complementation): negates every charge and swaps the helicity half. -/
def n37 (x : R × R × R) : R × R × R := (-x.1, -x.2.1, -x.2.2)

/-- Weyl reflection of the weak `SU(2)`: `T₃ ↦ −T₃`, hypercharge and chirality untouched. -/
def weyl (x : R × R × R) : R × R × R := (-x.1, x.2.1, x.2.2)

/-- **`C = N37 ∘ w`.** -/
theorem cBit_eq_n37_comp_weyl (x : R × R × R) : cBit x = n37 (weyl x) := by
  simp [cBit, n37, weyl]

/-- Equally `C = w ∘ N37`: the two commute. -/
theorem cBit_eq_weyl_comp_n37 (x : R × R × R) : cBit x = weyl (n37 x) := by
  simp [cBit, n37, weyl]

/-- All three are involutions. -/
theorem involutions (x : R × R × R) :
    cBit (cBit x) = x ∧ n37 (n37 x) = x ∧ weyl (weyl x) = x := by
  simp [cBit, n37, weyl]

/-- Twice the electric charge, `2Q = 2T₃ + Y`. -/
def twoQ (x : R × R × R) : R := 2 * x.1 + x.2.1

/-- N37 negates the electric charge: it is the charge-sign convention. -/
theorem charge_n37 (x : R × R × R) : twoQ (n37 x) = -twoQ x := by
  simp [twoQ, n37]; ring

/-- A `2 × 2` array over `R`, as a function `Fin 2 → Fin 2 → R`. -/
abbrev Sq2 (R : Type*) := Fin 2 → Fin 2 → R

/-- Product of `2 × 2` arrays. -/
def mul2 (A B : Sq2 R) : Sq2 R := fun i k => A i 0 * B 0 k + A i 1 * B 1 k

/-- Determinant of a `2 × 2` array. -/
def det2 (A : Sq2 R) : R := A 0 0 * A 1 1 - A 0 1 * A 1 0

/-- The identity array. -/
def one2 : Sq2 R := fun i k => if i = k then 1 else 0

/-- The Weyl element `[[0, −1], [1, 0]]`. -/
def wMat : Sq2 R := fun i k => if i = 0 ∧ k = 1 then -1 else if i = 1 ∧ k = 0 then 1 else 0

/-- Its inverse `[[0, 1], [−1, 0]]`. -/
def wMatInv : Sq2 R := fun i k => if i = 0 ∧ k = 1 then 1 else if i = 1 ∧ k = 0 then -1 else 0

/-- The Cartan generator `2T₃ = diag(1, −1)` on the doublet. -/
def h2 : Sq2 R := fun i k => if i = k then (if i = 0 then 1 else -1) else 0

/-- **The Weyl reflection is an `SU(2)_L` element.** `det w = 1`, `w w⁻¹ = 1`, and
conjugation by `w` sends `2T₃` to `−2T₃`. -/
theorem weyl_is_inner :
    det2 (wMat : Sq2 R) = 1 ∧ mul2 wMat wMatInv = (one2 : Sq2 R) ∧
      mul2 (mul2 wMat h2) wMatInv = fun i k => -(h2 : Sq2 R) i k := by
  refine ⟨?_, ?_, ?_⟩
  · simp [det2, wMat]
  · funext i k; fin_cases i <;> fin_cases k <;> simp [mul2, wMat, wMatInv, one2]
  · funext i k; fin_cases i <;> fin_cases k <;> simp [mul2, wMat, wMatInv, h2]

/-- Hence a sign that is flipped by `C` and blind to the Cartan orientation (`weyl`) is flipped by
N37: a `C`-odd quantity is N37-odd, so its value is fixed once N37 is. -/
theorem c_odd_iff_n37_odd (s : R × R × R → R) (hw : ∀ x, s (weyl x) = s x) (x : R × R × R) :
    s (cBit x) = s (n37 x) := by
  rw [cBit_eq_n37_comp_weyl, ← hw (n37 (weyl x))]
  simp [n37, weyl]

/-- The neutral left-handed lepton, `(2T₃, Y, γ) = (1, −1, −1)` over `ℤ`, moves under `C` as
under `N37 ∘ w`. -/
example : cBit ((1 : ℤ), -1, -1) = n37 (weyl ((1 : ℤ), -1, -1)) :=
  cBit_eq_n37_comp_weyl _

end PartA

/-! ## Part B -/

section PartB

variable {R Wd : Type*} [CommRing R]

/-- A reading: a root `u` and an orientation of the words (`false` = as written, `true` = mirror). -/
def read (m : Wd → Rˣ → R) (mir : Wd → Wd) (u : Rˣ) (o : Bool) (w : Wd) : R :=
  m (if o then mir w else w) u

/-- **The bar involution maps each reading class to itself.** With `m (mir w) u = m w u⁻¹`,
reading at `u⁻¹` with the opposite orientation is the same reading. -/
theorem read_bar (m : Wd → Rˣ → R) (mir : Wd → Wd)
    (hm : ∀ w u, m (mir w) u = m w u⁻¹) (u : Rˣ) (o : Bool) :
    read m mir u⁻¹ (!o) = read m mir u o := by
  funext w
  cases o
  · simp [read, hm]
  · simp [read, hm]

/-- The relative bit: changing the orientation at a fixed root is the same as changing the root. -/
theorem read_flip_eq_root_flip (m : Wd → Rˣ → R) (mir : Wd → Wd)
    (hm : ∀ w u, m (mir w) u = m w u⁻¹) (u : Rˣ) :
    read m mir u true = read m mir u⁻¹ false := by
  funext w; simp [read, hm]

end PartB

section RootNaming

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **The naming convention picks one representative.** For a positive unit `u ≠ 1` with inverse
`ui`, exactly one of `u` and `ui` exceeds `1` (ring-first; `MathlibExt.UnitGtOneDichotomy`). -/
theorem unique_root_gt_one {u ui : K} (h : u * ui = 1) (hu : 0 < u) (h1 : u ≠ 1) :
    (1 < u ∧ ¬ 1 < ui) ∨ (1 < ui ∧ ¬ 1 < u) :=
  UnitGtOneDichotomy.exactly_one_gt_one h hu h1

end RootNaming

end QOU.StandardModel.SignBitsAreConventions
