import QOU.BraidsAndKnots.HeckeWordTransferSecondOrder
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Data.Fintype.Perm
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# `QOU.BraidsAndKnots.HeckeSecondOrderThreeStrands`

**Degree 2 of the `h`-adic filtration on three strands, for every word length.**

Three-strand braid words act on the Hecke algebra of `S₃` (`T² = 1 + hT`) through the transfer
step of `HeckeWordTransferAllLengths` with the right-descent weights. For a word `w`, with
arrangement `π = arr w`, keep four integer counters, updated one letter at a time:

* `a`, `b`, `c`: the signed number of crossings in which strand `0` passes over strand `1`,
  strand `0` over strand `2`, strand `1` over strand `2`;
* `m`: the three-term Gauss count. A new crossing with sign `ε` adds `ε` times the signed number
  of earlier crossings `1 over 0` if it is `2 over 1`, of earlier crossings `1 over 2` if it is
  `2 over 0`, and of earlier crossings `2 over 0` if it is `1 over 0`. (The count `v over u` for
  `u < v` is the count `u over v` minus the indicator that the two strands are exchanged.)

Then, by induction on letters (`two_mul_secondOrder`), for **every** word and every basis
element `g`, `2 · secondOrder w g` is a quadratic polynomial in `(a, b, c, m)` whose
coefficients depend only on `π` and `g` (the table `tbl2`).

For a **pure** word (`π = 1`), `a`, `b`, `c` are the linking numbers and
(`two_mul_secondOrder_pure`)

`secondOrder w = [C(a,2) + C(b,2) + C(c,2)] · 1 + (m - b) · T₀T₁ + (ab + ac + bc - m) · T₁T₀`

(stated with both sides doubled, so that no division occurs). With
`HeckeWordTransferSecondOrder.eval_filtration_two` this is the image of every pure
three-strand braid word modulo `h³`.

The only finite checks are the two one-letter identities `step_one` and `step_two`, equalities
of coefficient vectors over the 6 arrangements, 4 letters and 6 basis elements (`decide`).
The tables were found by an exact fit on all words of length `≤ 6`
(`computations/probes/filtration_story_degree2`, test D5); the proof does not use the fit.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.HeckeSecondOrderThreeStrands

open QOU.BraidsAndKnots.HeckeWordTransferAllLengths
open QOU.BraidsAndKnots.HeckeWordTransferSecondOrder

/-- Arrangements of three labelled strands, `π pos = label at that position`. -/
abbrev S3 := Equiv.Perm (Fin 3)

/-- Generator `i ∈ {0, 1}` exchanges positions `i` and `i + 1`. -/
def gen (i : Fin 2) : S3 := Equiv.swap i.castSucc i.succ

/-- Right-descent indicator. -/
def descent (i : Fin 2) (g : S3) : ℤ := if g i.succ < g i.castSucc then 1 else 0

/-- Sign of a letter. -/
def sgn (positive : Bool) : ℤ := if positive then 1 else -1

/-- Descent weight of the letter `T_i` (`pos = true`) or `T_i⁻¹ = T_i - h` (`pos = false`). -/
def weight (i : Fin 2) (pos : Bool) (g : S3) : ℤ := descent i g - (if pos then 0 else 1)

/-- The Hecke letter. -/
def heckeLetter (x : Fin 2 × Bool) : Letter S3 ℤ := ⟨gen x.1, weight x.1 x.2⟩

/-- A braid word (last-applied letter first) as a list of Hecke letters. -/
def toLetters (w : List (Fin 2 × Bool)) : List (Letter S3 ℤ) := w.map heckeLetter

/-- The arrangement after a word. -/
def arr (w : List (Fin 2 × Bool)) : S3 := perm (toLetters w)

/-- The strands labelled `u < v` are exchanged in the arrangement `π`. -/
def inv (π : S3) (u v : Fin 3) : ℤ := if π.symm v < π.symm u then 1 else 0

/-- Indicator of `g = p`. -/
def ind (g p : S3) : ℤ := if g = p then 1 else 0

/-- A polynomial of degree `≤ 2` in `(a, b, c)` and degree `≤ 1` in `m`, by its coefficients of
`1, a, b, c, a², b², c², ab, ac, bc, m`. -/
structure Q2 where
  k0 : ℤ
  ka : ℤ
  kb : ℤ
  kc : ℤ
  kaa : ℤ
  kbb : ℤ
  kcc : ℤ
  kab : ℤ
  kac : ℤ
  kbc : ℤ
  km : ℤ
  deriving DecidableEq

/-- The four counters. -/
structure St where
  a : ℤ
  b : ℤ
  c : ℤ
  m : ℤ

/-- Value of a polynomial at a counter state. -/
def evalQ (q : Q2) (s : St) : ℤ :=
  q.k0 + q.ka * s.a + q.kb * s.b + q.kc * s.c + q.kaa * s.a ^ 2 + q.kbb * s.b ^ 2 +
    q.kcc * s.c ^ 2 + q.kab * (s.a * s.b) + q.kac * (s.a * s.c) + q.kbc * (s.b * s.c) +
    q.km * s.m

/-- Sum of two polynomials. -/
def Q2.add (p q : Q2) : Q2 :=
  ⟨p.k0 + q.k0, p.ka + q.ka, p.kb + q.kb, p.kc + q.kc, p.kaa + q.kaa, p.kbb + q.kbb,
    p.kcc + q.kcc, p.kab + q.kab, p.kac + q.kac, p.kbc + q.kbc, p.km + q.km⟩

/-- Integer multiple of a polynomial. -/
def Q2.smul (z : ℤ) (q : Q2) : Q2 :=
  ⟨z * q.k0, z * q.ka, z * q.kb, z * q.kc, z * q.kaa, z * q.kbb, z * q.kcc, z * q.kab,
    z * q.kac, z * q.kbc, z * q.km⟩

/-- Constant polynomial. -/
def Q2.const (z : ℤ) : Q2 := ⟨z, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩

/-- The change of the counters under one letter: increments of `a, b, c`, and the increment
`l0 + la·a + lb·b + lc·c` of `m`. -/
structure Shift where
  da : ℤ
  db : ℤ
  dc : ℤ
  l0 : ℤ
  la : ℤ
  lb : ℤ
  lc : ℤ

/-- Apply a shift to a counter state. -/
def Shift.apply (d : Shift) (s : St) : St :=
  ⟨s.a + d.da, s.b + d.db, s.c + d.dc, s.m + d.l0 + d.la * s.a + d.lb * s.b + d.lc * s.c⟩

/-- Pull a polynomial back along a shift. -/
def Shift.pull (d : Shift) (q : Q2) : Q2 :=
  ⟨q.k0 + q.ka * d.da + q.kb * d.db + q.kc * d.dc + q.kaa * d.da ^ 2 + q.kbb * d.db ^ 2 +
      q.kcc * d.dc ^ 2 + q.kab * (d.da * d.db) + q.kac * (d.da * d.dc) +
      q.kbc * (d.db * d.dc) + q.km * d.l0,
    q.ka + 2 * q.kaa * d.da + q.kab * d.db + q.kac * d.dc + q.km * d.la,
    q.kb + 2 * q.kbb * d.db + q.kab * d.da + q.kbc * d.dc + q.km * d.lb,
    q.kc + 2 * q.kcc * d.dc + q.kac * d.da + q.kbc * d.db + q.km * d.lc,
    q.kaa, q.kbb, q.kcc, q.kab, q.kac, q.kbc, q.km⟩

theorem evalQ_pull (d : Shift) (q : Q2) (s : St) :
    evalQ q (d.apply s) = evalQ (d.pull q) s := by
  simp only [evalQ, Shift.apply, Shift.pull]; ring

theorem evalQ_add (p q : Q2) (s : St) : evalQ (p.add q) s = evalQ p s + evalQ q s := by
  simp only [evalQ, Q2.add]; ring

theorem evalQ_smul (z : ℤ) (q : Q2) (s : St) : evalQ (Q2.smul z q) s = z * evalQ q s := by
  simp only [evalQ, Q2.smul]; ring

theorem evalQ_const (z : ℤ) (s : St) : evalQ (Q2.const z) s = z := by
  simp only [evalQ, Q2.const]; ring

/-- The strand passing over and the strand passing under at the letter `(i, pos)` in the
arrangement `π`. -/
def overUnder (π : S3) (i : Fin 2) (pos : Bool) : Fin 3 × Fin 3 :=
  if pos then (π i.castSucc, π i.succ) else (π i.succ, π i.castSucc)

/-- The shift of the counters at the letter `(i, pos)` in the arrangement `π`. -/
def shiftAt (π : S3) (i : Fin 2) (pos : Bool) : Shift :=
  let ou := overUnder π i pos
  let e := sgn pos
  { da := if ou = (0, 1) then e else 0
    db := if ou = (0, 2) then e else 0
    dc := if ou = (1, 2) then e else 0
    l0 := if ou = (2, 1) then -e * inv π 0 1 else if ou = (1, 0) then -e * inv π 0 2 else 0
    la := if ou = (2, 1) then e else 0
    lb := if ou = (1, 0) then e else 0
    lc := if ou = (2, 0) then e else 0 }

/-- The counters of a word. -/
def counters : List (Fin 2 × Bool) → St
  | [] => ⟨0, 0, 0, 0⟩
  | x :: w => (shiftAt (arr w) x.1 x.2).apply (counters w)

/-- Table of `2 · firstOrder`, keyed by `(π 0, π 1, g 0, g 1)`. -/
def tbl1 : Fin 3 → Fin 3 → Fin 3 → Fin 3 → Q2
  | 0, 1, 1, 0 => ⟨0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩
  | 0, 1, 2, 1 => ⟨0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0⟩
  | 0, 1, 0, 2 => ⟨0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0⟩
  | 0, 2, 1, 2 => ⟨0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩
  | 0, 2, 2, 0 => ⟨0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0⟩
  | 0, 2, 0, 1 => ⟨-2, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0⟩
  | 1, 0, 0, 1 => ⟨-2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩
  | 1, 0, 1, 2 => ⟨0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0⟩
  | 1, 0, 2, 0 => ⟨0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0⟩
  | 1, 2, 0, 2 => ⟨-2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩
  | 1, 2, 1, 0 => ⟨-2, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0⟩
  | 1, 2, 2, 1 => ⟨0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0⟩
  | 2, 0, 2, 1 => ⟨0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩
  | 2, 0, 0, 2 => ⟨-2, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0⟩
  | 2, 0, 1, 0 => ⟨-2, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0⟩
  | 2, 1, 2, 0 => ⟨-2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩
  | 2, 1, 0, 1 => ⟨-2, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0⟩
  | 2, 1, 1, 2 => ⟨-2, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0⟩
  | _, _, _, _ => ⟨0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩

/-- Table of `2 · secondOrder`, keyed by `(π 0, π 1, g 0, g 1)`. -/
def tbl2 : Fin 3 → Fin 3 → Fin 3 → Fin 3 → Q2
  | 0, 1, 0, 1 => ⟨0, -1, -1, -1, 1, 1, 1, 0, 0, 0, 0⟩
  | 0, 1, 1, 2 => ⟨0, 0, -2, 0, 0, 0, 0, 0, 0, 0, 2⟩
  | 0, 1, 2, 0 => ⟨0, 0, 0, 0, 0, 0, 0, 2, 2, 2, -2⟩
  | 0, 2, 0, 2 => ⟨0, -1, -1, -1, 1, 1, 1, 0, 0, 0, 0⟩
  | 0, 2, 1, 0 => ⟨0, 0, -2, 0, 0, 0, 0, 0, 0, 0, 2⟩
  | 0, 2, 2, 1 => ⟨0, -2, 0, 0, 0, 0, 0, 2, 2, 2, -2⟩
  | 1, 0, 0, 2 => ⟨0, 0, -2, -2, 0, 0, 0, 2, 2, 2, -2⟩
  | 1, 0, 1, 0 => ⟨0, -1, -1, -1, 1, 1, 1, 0, 0, 0, 0⟩
  | 1, 0, 2, 1 => ⟨0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2⟩
  | 1, 2, 0, 1 => ⟨2, -2, -2, -4, 0, 0, 0, 2, 2, 2, -2⟩
  | 1, 2, 1, 2 => ⟨0, -1, -1, -1, 1, 1, 1, 0, 0, 0, 0⟩
  | 1, 2, 2, 0 => ⟨0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2⟩
  | 2, 0, 0, 1 => ⟨2, 0, -2, 0, 0, 0, 0, 0, 0, 0, 2⟩
  | 2, 0, 1, 2 => ⟨0, -4, 0, -2, 0, 0, 0, 2, 2, 2, -2⟩
  | 2, 0, 2, 0 => ⟨0, -1, -1, -1, 1, 1, 1, 0, 0, 0, 0⟩
  | 2, 1, 0, 2 => ⟨0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2⟩
  | 2, 1, 1, 0 => ⟨4, -4, -2, -4, 0, 0, 0, 2, 2, 2, -2⟩
  | 2, 1, 2, 1 => ⟨0, -1, -1, -1, 1, 1, 1, 0, 0, 0, 0⟩
  | _, _, _, _ => ⟨0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩

/-- `2 · firstOrder` at arrangement `π` and basis element `g`. -/
def model1 (π g : S3) : Q2 := tbl1 (π 0) (π 1) (g 0) (g 1)

/-- `2 · secondOrder` at arrangement `π` and basis element `g`. -/
def model2 (π g : S3) : Q2 := tbl2 (π 0) (π 1) (g 0) (g 1)

/-- **One-letter identity, degree 1** (finite check). -/
theorem step_one : ∀ (π : S3) (i : Fin 2) (pos : Bool) (g : S3),
    (shiftAt π i pos).pull (model1 (π * (gen i)⁻¹) g) =
      (model1 π (g * gen i)).add (Q2.const (2 * (weight i pos g * ind g π))) := by
  decide

/-- **One-letter identity, degree 2** (finite check). -/
theorem step_two : ∀ (π : S3) (i : Fin 2) (pos : Bool) (g : S3),
    (shiftAt π i pos).pull (model2 (π * (gen i)⁻¹) g) =
      (model2 π (g * gen i)).add (Q2.smul (weight i pos g) (model1 π g)) := by
  decide

/-- **Degree 1, every word length**: `2 · firstOrder w g = model1 (arr w) g (counters w)`. -/
theorem two_mul_firstOrder (w : List (Fin 2 × Bool)) (g : S3) :
    2 * firstOrder (toLetters w) g = evalQ (model1 (arr w) g) (counters w) := by
  induction w generalizing g with
  | nil =>
    have h : ∀ g : S3, evalQ (model1 1 g) ⟨0, 0, 0, 0⟩ = 0 := by decide
    simp only [toLetters, List.map_nil, firstOrder, arr, perm, counters, h]
    simp
  | cons x w ih =>
    obtain ⟨i, pos⟩ := x
    have hK := congrArg (fun q => evalQ q (counters w)) (step_one (arr w) i pos g)
    simp only [evalQ_add, evalQ_const] at hK
    have hIH := ih (g * gen i)
    have hb : basis (arr w) g = (ind g (arr w) : ℤ) := rfl
    have hgoal : 2 * firstOrder (toLetters ((i, pos) :: w)) g =
        2 * firstOrder (toLetters w) (g * gen i) + 2 * (weight i pos g * basis (arr w) g) := by
      simp only [toLetters, List.map_cons, firstOrder, heckeLetter, arr]; ring
    have hc : counters ((i, pos) :: w) = (shiftAt (arr w) i pos).apply (counters w) := rfl
    have ha : arr ((i, pos) :: w) = arr w * (gen i)⁻¹ := rfl
    rw [hgoal, hc, ha, evalQ_pull, hK, hIH, hb]

/-- **Degree 2, every word length**: `2 · secondOrder w g = model2 (arr w) g (counters w)`. -/
theorem two_mul_secondOrder (w : List (Fin 2 × Bool)) (g : S3) :
    2 * secondOrder (toLetters w) g = evalQ (model2 (arr w) g) (counters w) := by
  induction w generalizing g with
  | nil =>
    have h : ∀ g : S3, evalQ (model2 1 g) ⟨0, 0, 0, 0⟩ = 0 := by decide
    simp only [toLetters, List.map_nil, secondOrder, arr, perm, counters, h]
    simp
  | cons x w ih =>
    obtain ⟨i, pos⟩ := x
    have hK := congrArg (fun q => evalQ q (counters w)) (step_two (arr w) i pos g)
    simp only [evalQ_add, evalQ_smul] at hK
    have hIH := ih (g * gen i)
    have h1 := two_mul_firstOrder w g
    have hgoal : 2 * secondOrder (toLetters ((i, pos) :: w)) g =
        2 * secondOrder (toLetters w) (g * gen i) +
          weight i pos g * (2 * firstOrder (toLetters w) g) := by
      simp only [toLetters, List.map_cons, secondOrder, heckeLetter]; ring
    have hc : counters ((i, pos) :: w) = (shiftAt (arr w) i pos).apply (counters w) := rfl
    have ha : arr ((i, pos) :: w) = arr w * (gen i)⁻¹ := rfl
    rw [hgoal, hc, ha, evalQ_pull, hK, hIH, h1]

/-- **Pure words, degree 1**: `firstOrder w = a · t₀₁ + b · t₀₂ + c · t₁₂`. -/
theorem firstOrder_pure (w : List (Fin 2 × Bool)) (hw : arr w = 1) (g : S3) :
    firstOrder (toLetters w) g =
      (counters w).a * ind g (Equiv.swap 0 1) + (counters w).b * ind g (Equiv.swap 0 2) +
        (counters w).c * ind g (Equiv.swap 1 2) := by
  have h := two_mul_firstOrder w g
  rw [hw] at h
  have hm : ∀ g : S3, model1 1 g =
      ((Q2.smul (ind g (Equiv.swap 0 1)) ⟨0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩).add
        (Q2.smul (ind g (Equiv.swap 0 2)) ⟨0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0⟩)).add
        (Q2.smul (ind g (Equiv.swap 1 2)) ⟨0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0⟩) := by decide
  have e1 : evalQ ⟨0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩ (counters w) = 2 * (counters w).a := by
    simp [evalQ]
  have e2 : evalQ ⟨0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0⟩ (counters w) = 2 * (counters w).b := by
    simp [evalQ]
  have e3 : evalQ ⟨0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0⟩ (counters w) = 2 * (counters w).c := by
    simp [evalQ]
  rw [hm g] at h
  simp only [evalQ_add, evalQ_smul, e1, e2, e3] at h
  have h2 : (2 : ℤ) ≠ 0 := by decide
  apply mul_left_cancel₀ h2
  rw [h]; ring

/-- **Pure words, degree 2 (doubled, division-free).** For a word returning every strand to its
place, with `a, b, c` the three linking counters and `m` the Gauss count,
`2 · secondOrder w = (a² - a + b² - b + c² - c) · 1 + 2 (m - b) · T₀T₁
  + 2 (ab + ac + bc - m) · T₁T₀`. -/
theorem two_mul_secondOrder_pure (w : List (Fin 2 × Bool)) (hw : arr w = 1) (g : S3) :
    2 * secondOrder (toLetters w) g =
      ((counters w).a ^ 2 - (counters w).a + (counters w).b ^ 2 - (counters w).b +
          (counters w).c ^ 2 - (counters w).c) * ind g 1 +
        2 * ((counters w).m - (counters w).b) * ind g (gen 0 * gen 1) +
        2 * ((counters w).a * (counters w).b + (counters w).a * (counters w).c +
            (counters w).b * (counters w).c - (counters w).m) * ind g (gen 1 * gen 0) := by
  have h := two_mul_secondOrder w g
  rw [hw] at h
  have hm : ∀ g : S3, model2 1 g =
      ((Q2.smul (ind g 1) ⟨0, -1, -1, -1, 1, 1, 1, 0, 0, 0, 0⟩).add
        (Q2.smul (ind g (gen 0 * gen 1)) ⟨0, 0, -2, 0, 0, 0, 0, 0, 0, 0, 2⟩)).add
        (Q2.smul (ind g (gen 1 * gen 0)) ⟨0, 0, 0, 0, 0, 0, 0, 2, 2, 2, -2⟩) := by decide
  have e1 : evalQ ⟨0, -1, -1, -1, 1, 1, 1, 0, 0, 0, 0⟩ (counters w) =
      (counters w).a ^ 2 - (counters w).a + (counters w).b ^ 2 - (counters w).b +
        (counters w).c ^ 2 - (counters w).c := by
    simp only [evalQ]; ring
  have e2 : evalQ ⟨0, 0, -2, 0, 0, 0, 0, 0, 0, 0, 2⟩ (counters w) =
      2 * ((counters w).m - (counters w).b) := by
    simp only [evalQ]; ring
  have e3 : evalQ ⟨0, 0, 0, 0, 0, 0, 0, 2, 2, 2, -2⟩ (counters w) =
      2 * ((counters w).a * (counters w).b + (counters w).a * (counters w).c +
        (counters w).b * (counters w).c - (counters w).m) := by
    simp only [evalQ]; ring
  rw [h, hm g]
  simp only [evalQ_add, evalQ_smul, e1, e2, e3]
  ring

/-- **The image of a pure three-strand word modulo `h³`, every word length.** -/
theorem eval_pure_mod_cube (h : ℤ) (w : List (Fin 2 × Bool)) (hw : arr w = 1) :
    ∃ r : S3 → ℤ, ∀ g,
      eval h (toLetters w) g =
        basis 1 g + h * firstOrder (toLetters w) g + h ^ 2 * secondOrder (toLetters w) g +
          h ^ 3 * r g := by
  obtain ⟨r, hr⟩ := eval_filtration_two h (toLetters w)
  exact ⟨r, fun g => by rw [hr g]; rw [show perm (toLetters w) = 1 from hw]⟩

end QOU.BraidsAndKnots.HeckeSecondOrderThreeStrands
