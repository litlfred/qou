import QOU.Nuclear.QuartetCellTwoEnded
import QOU.Nuclear.QuartetSingletClosure

/-!
# The closed quartet has one braid-invariant readout, and whether a quartet closes is free

Bean `qou-h1e0`. Audit `docs/audits/2027-01-02-quartet-cell-two-ended.md`.

`QuartetCellTwoEnded` reads the bonds of a closed quartet with the trace on the four-strand vacuum
module and finds the share `1` for each bond. This file shows that the trace is the only possible
readout, and that the closing rule is independent of the other premises.

* `readout a b c e f` is the general linear functional of a linear map `f` on coefficient pairs.
* `two_mul_readout`: if braiding by `σ₁` and by `σ₂` does not change it and it is `1` on the identity,
  then twice the readout is the trace. This holds for every unit `q`.
* `CellReading`: a cell that is not read closed has the bulk share; only a cell of weight zero may be
  read closed; in a closed quartet a bond has the sum of its two end occupancies, each given by such a
  readout.
* `share_dichotomy`: then the share in a complete quartet is the bulk share or `1`.
* `open_model`, `closed_model`: both occur, for every bulk share. So the premises do not decide whether a
  complete quartet is read closed.
* `closed_quartet_readout`: all of this together.

Commutative rings only, `q * qi = 1`, no division and no measured value.
-/

set_option autoImplicit false

namespace QOU.Nuclear.QuartetClosedReadout

open QOU.Nuclear.QuartetBondSumHalf QOU.Nuclear.QuartetCellShareInvariant
open QOU.Nuclear.QuartetCellTwoEnded QOU.Nuclear.QuartetSingletClosure

variable {R : Type*} [CommRing R]

/-- The general linear functional of a linear map `f` on pairs, by its values on the four entries. -/
def readout (a b c e : R) (f : R × R → R × R) : R :=
  a * (f (1, 0)).1 + b * (f (1, 0)).2 + c * (f (0, 1)).1 + e * (f (0, 1)).2

/-- The linear map with the given four entries. -/
def lin (x y z t : R) (v : R × R) : R × R := (x * v.1 + z * v.2, y * v.1 + t * v.2)

/-- Braiding by `σ₁` or by `σ₂` does not change the readout (`σ₃` acts as `σ₁`). -/
structure BraidInvariant (q qi a b c e : R) : Prop where
  one : ∀ x y z t : R, readout a b c e
    (fun v => br q (e₁ q qi) (lin x y z t (bri qi (e₁ q qi) v))) = readout a b c e (lin x y z t)
  two : ∀ x y z t : R, readout a b c e
    (fun v => br q (e₂ q qi) (lin x y z t (bri qi (e₂ q qi) v))) = readout a b c e (lin x y z t)

/-- An invariant readout is a multiple of the trace. -/
theorem BraidInvariant.scalar {q qi a b c e : R} (hq : q * qi = 1)
    (h : BraidInvariant q qi a b c e) : b = 0 ∧ c = 0 ∧ a = e := by
  have h1 := h.one 0 0 0 1
  have h2 := h.two 1 0 0 0
  have h3 := h.one 0 1 0 0
  simp only [readout, lin, br, bri, e₁, e₂, d] at h1 h2 h3
  have hb : b = 0 := by linear_combination (-q) * h2 + (q * a - b) * hq
  have hc : c = 0 := by linear_combination (-q) * h1 + (q * e - c) * hq
  subst hb hc
  refine ⟨rfl, rfl, ?_⟩
  linear_combination qi * h3 + (e - a) * hq

/-- **One readout.** An invariant readout that is `1` on the identity is half of the trace. -/
theorem two_mul_readout {q qi a b c e : R} (hq : q * qi = 1) (h : BraidInvariant q qi a b c e)
    (h1 : a + e = 1) (f : R × R → R × R) : 2 * readout a b c e f = tau f := by
  obtain ⟨rfl, rfl, rfl⟩ := h.scalar hq
  simp only [readout, tau]
  linear_combination ((f (1, 0)).1 + (f (0, 1)).2) * h1

/-- Half of the trace is such a readout. -/
theorem braidInvariant_diag {q qi : R} (hq : q * qi = 1) (h : R) :
    BraidInvariant q qi h 0 0 h := by
  constructor <;> intro x y z t <;> simp only [readout, lin, br, bri, e₁, e₂, d]
  · linear_combination (h * x + h * t) * hq
  · linear_combination (h * x + h * t) * hq

/-- The premises without the closing rule. A cell `S` is a set of spin–isospin states; `closes S` says that
it is read closed, `share S` is the share of each of its bonds, `ub` the bulk share. -/
structure CellReading (q qi ub : R) (closes : Finset (Fin 4) → Prop)
    (share : Finset (Fin 4) → R) : Prop where
  open_share : ∀ S, ¬ closes S → share S = ub
  weight_zero : ∀ S, closes S → WeightZero S
  closed_share : closes Finset.univ → ∃ a b c e s : R, BraidInvariant q qi a b c e ∧ a + e = 1 ∧
    (∀ g ∈ bonds q qi, readout a b c e g = s * d q qi) ∧ share Finset.univ = s + s

/-- A bond of a complete quartet has the bulk share or the share `1`. -/
theorem share_dichotomy {q qi ub : R} {closes : Finset (Fin 4) → Prop} {share : Finset (Fin 4) → R}
    (hq : q * qi = 1) (hd : ∀ x : R, d q qi * x = 0 → x = 0) (h : CellReading q qi ub closes share) :
    share Finset.univ = ub ∨ share Finset.univ = 1 := by
  by_cases hc : closes Finset.univ
  · right
    obtain ⟨a, b, c, e, s, hi, h1, hs, hu⟩ := h.closed_share hc
    have hm : e₁ q qi ∈ bonds q qi := by simp [bonds]
    have h2 := two_mul_readout hq hi h1 (e₁ q qi)
    rw [hs _ hm, tau_bond12] at h2
    have := hd (s + s - 1) (by linear_combination h2)
    rw [hu]; linear_combination this
  · exact Or.inl (h.open_share _ hc)

/-- First model: no cell is read closed. -/
theorem open_model (q qi ub : R) : CellReading q qi ub (fun _ => False) fun _ => ub where
  open_share _ _ := rfl
  weight_zero _ h := h.elim
  closed_share h := h.elim

/-- Second model: exactly the complete quartet is read closed. `h` is one half. -/
theorem closed_model {q qi h : R} (hq : q * qi = 1) (hh : 2 * h = 1) (ub : R) :
    CellReading q qi ub (fun S => S = Finset.univ)
      fun S => if S = Finset.univ then 1 else ub where
  open_share _ hS := ite_eq_right hS
  weight_zero S hS := (subset_weight_zero_iff S).2 (Or.inr hS)
  closed_share _ := by
    have hi := braidInvariant_diag hq h
    have h1 : h + h = 1 := by linear_combination hh
    refine ⟨h, 0, 0, h, h, hi, h1, fun g hg => ?_, by rw [ite_eq_left rfl, h1]⟩
    have h2 := two_mul_readout hq hi h1 g
    rw [tau_bond q qi hq g hg] at h2
    linear_combination h * h2 - (readout h 0 0 h g) * hh

/-- **The value is forced, the closing is free.** -/
theorem closed_quartet_readout {q qi h : R} (hq : q * qi = 1) (hh : 2 * h = 1)
    (hd : ∀ x : R, d q qi * x = 0 → x = 0) (ub : R) :
    (∀ a b c e : R, BraidInvariant q qi a b c e → a + e = 1 → ∀ f, 2 * readout a b c e f = tau f) ∧
    (∀ closes share, CellReading q qi ub closes share →
      share Finset.univ = ub ∨ share Finset.univ = 1) ∧
    (∃ closes share, CellReading q qi ub closes share ∧ share Finset.univ = ub) ∧
    (∃ closes share, CellReading q qi ub closes share ∧ share Finset.univ = 1) :=
  ⟨fun _ _ _ _ hi h1 => two_mul_readout hq hi h1, fun _ _ => share_dichotomy hq hd,
    ⟨_, _, open_model q qi ub, rfl⟩, ⟨_, _, closed_model hq hh ub, ite_eq_left rfl⟩⟩

end QOU.Nuclear.QuartetClosedReadout
