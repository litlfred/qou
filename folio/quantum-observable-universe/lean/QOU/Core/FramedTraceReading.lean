import Mathlib.Tactic

/-!
# The framed trace reading (Conditional class, generic commutative ring)

Human statement. Let `R` be a commutative ring and `q` a unit of `R`; put `h = q − q⁻¹`.  A word
in the braid letters `σ_g` (positive) and `σ_g⁻¹` (negative) has an exponent sum `e`.  The framed
trace of a word is `tr^fr(w) = q^(−N·e(w)) · tr(w)`, where `tr` is a Markov trace with
stabilisation factors `z` (for a new positive letter) and `z − h` (for a new negative letter).

* `fibre_ratio`  : for `z·(q + q⁻¹) = q²` (the two-row fibre value `z₂ = q²/[2]`),
  `(z − h)·(q + q⁻¹) = q⁻⁴·(z·(q + q⁻¹))`, so with `q + q⁻¹` a unit `z − h = q⁻⁴·z`.
* `framed_stab_pos`, `framed_stab_neg` : appending a positive (negative) letter multiplies
  `tr^fr` by `q^(−N)·z` (by `q^N·(z−h)`).
* `framed_curl_blind` : if `z − h = q^(−2N)·z` the two factors are equal.  Adding a curl of either
  sign therefore multiplies the framed trace by the same scalar `q^(−N)·z`, which depends on the
  strand count only.  This is the content of the reading: framed traces see no writhe.

The reading itself (that the mass functional equals the framed trace) is the class
`FramedTraceReading`.  It has NO instance: it is a Conditional hypothesis, not a result.  The
class carries the stabilisation data of the Markov trace and the mass functional `mass`; the
conclusion `framed_curl_blind` is derived from it, not stored in it.

Assumption about letters (stated, not hidden).  A production letter `σ + d` is a Hecke element.
The framed reading lifts it to the group algebra as `a·σ + b·σ⁻¹` with `a + b = 1` and
`b = −d/h`, with no identity term; `lift_letter` shows this lift reproduces `σ + d` in the Hecke
algebra (`σ⁻¹ = σ − h`).

No numerical value of `q` enters; the base ring is a generic commutative ring (§7c); no order and
no division is used (denominators are cleared or carried as units).
-/

namespace QOU.Core.FramedTrace

variable {R : Type*} [CommRing R]

/-- Braid letters: a positive crossing `σ_g` or a negative crossing `σ_g⁻¹`. -/
inductive Letter
  | pos (g : ℕ)
  | neg (g : ℕ)

/-- Generator index of a letter. -/
def Letter.gen : Letter → ℕ
  | .pos g => g
  | .neg g => g

/-- Exponent of a single letter. -/
def Letter.sign : Letter → ℤ
  | .pos _ => 1
  | .neg _ => -1

/-- Exponent sum of a word. -/
def exps (w : List Letter) : ℤ := (w.map Letter.sign).sum

lemma exps_append (w v : List Letter) : exps (w ++ v) = exps w + exps v := by
  simp [exps, List.map_append, List.sum_append]

lemma exps_pos (w : List Letter) (g : ℕ) : exps (w ++ [.pos g]) = exps w + 1 := by
  simp [exps, Letter.sign]

lemma exps_neg (w : List Letter) (g : ℕ) : exps (w ++ [.neg g]) = exps w - 1 := by
  simp [exps, Letter.sign]; ring

/-- The framing scalar `q^(−N·e)`. -/
def frameFactor (q : Rˣ) (N : ℕ) (e : ℤ) : R := ((q ^ (-(N : ℤ) * e) : Rˣ) : R)

lemma frameFactor_add (q : Rˣ) (N : ℕ) (e f : ℤ) :
    frameFactor (R := R) q N (e + f) = frameFactor q N e * frameFactor q N f := by
  unfold frameFactor
  rw [show -(N : ℤ) * (e + f) = -(N : ℤ) * e + -(N : ℤ) * f by ring, zpow_add]
  simp

lemma frameFactor_one (q : Rˣ) (N : ℕ) :
    frameFactor (R := R) q N 1 = ((q ^ N)⁻¹ : Rˣ) := by
  unfold frameFactor
  simp [zpow_neg]

lemma frameFactor_neg_one (q : Rˣ) (N : ℕ) :
    frameFactor (R := R) q N (-1) = ((q ^ N : Rˣ) : R) := by
  unfold frameFactor
  simp

/-- Fibre ratio, denominators cleared: with `z·(q + qi) = q²` and `q·qi = 1`,
`(z − (q − qi))·(q + qi) = qi⁴ · (z·(q + qi))`. -/
theorem fibre_ratio (q qi z : R) (hq : q * qi = 1) (hz : z * (q + qi) = q ^ 2) :
    (z - (q - qi)) * (q + qi) = qi ^ 4 * (z * (q + qi)) := by
  have h1 : (z - (q - qi)) * (q + qi) = z * (q + qi) - (q - qi) * (q + qi) := by ring
  have h2 : (q - qi) * (q + qi) = q ^ 2 - qi ^ 2 := by ring
  rw [h1, h2, hz]
  have : qi ^ 4 * q ^ 2 = qi ^ 2 := by
    have : qi ^ 4 * q ^ 2 = (q * qi) ^ 2 * qi ^ 2 := by ring
    rw [this, hq]; ring
  rw [this]; ring

/-- Fibre ratio with `q + qi` a unit: `z − h = qi⁴ · z`. -/
theorem fibre_ratio_unit (q qi z : R) (hq : q * qi = 1) (hz : z * (q + qi) = q ^ 2)
    (hu : IsUnit (q + qi)) : z - (q - qi) = qi ^ 4 * z := by
  have := fibre_ratio q qi z hq hz
  have h3 : (z - (q - qi)) * (q + qi) = (qi ^ 4 * z) * (q + qi) := by rw [this]; ring
  exact hu.mul_right_cancel h3

/-- `σ⁻¹ = σ − h` from the Hecke relation `σ² = hσ + 1`: the lift of `σ + d` as `aσ + bσ⁻¹`
(with `a + b = 1`, `b·h = −d`) is `σ + d` again. -/
theorem lift_letter (σ σi h a b d : R) (hinv : σi = σ - h) (hab : a + b = 1) (hd : b * h = -d) :
    a * σ + b * σi = σ + d := by
  subst hinv
  have : a * σ + b * (σ - h) = (a + b) * σ - b * h := by ring
  rw [this, hab, hd]; ring

/-- The conditional reading: the mass functional `mass` is the framed trace of a Markov trace
`tr` whose stabilisation factors are `z` (positive) and `z − h` (negative).  Data of the trace
(`tr`, `z`, `stab_*`) is standard; the Conditional content is `mass_eq_framed`.  No instance is
supplied anywhere in the corpus. -/
class FramedTraceReading (R : Type*) [CommRing R] (q : Rˣ) (N : ℕ) where
  tr : List Letter → R
  mass : List Letter → R
  z : R
  /-- `h = q − q⁻¹`. -/
  h : R
  h_def : h = (q : R) - ((q⁻¹ : Rˣ) : R)
  /-- New positive letter above the support multiplies by `z`. -/
  stab_pos : ∀ (w : List Letter) (g : ℕ), (∀ l ∈ w, l.gen < g) → tr (w ++ [.pos g]) = z * tr w
  /-- New negative letter above the support multiplies by `z − h`. -/
  stab_neg : ∀ (w : List Letter) (g : ℕ), (∀ l ∈ w, l.gen < g) →
    tr (w ++ [.neg g]) = (z - h) * tr w
  /-- The reading: the mass functional is the framed trace. -/
  mass_eq_framed : ∀ w, mass w = frameFactor q N (exps w) * tr w

variable {q : Rˣ} {N : ℕ}

/-- Appending a positive letter multiplies the framed mass by `q^(−N)·z`. -/
theorem framed_stab_pos [inst : FramedTraceReading R q N] (w : List Letter) (g : ℕ)
    (hw : ∀ l ∈ w, l.gen < g) :
    inst.mass (w ++ [.pos g]) = (frameFactor q N 1 * inst.z) * inst.mass w := by
  rw [inst.mass_eq_framed, inst.mass_eq_framed, exps_pos, frameFactor_add, inst.stab_pos w g hw]
  ring

/-- Appending a negative letter multiplies the framed mass by `q^N·(z − h)`. -/
theorem framed_stab_neg [inst : FramedTraceReading R q N] (w : List Letter) (g : ℕ)
    (hw : ∀ l ∈ w, l.gen < g) :
    inst.mass (w ++ [.neg g]) = (frameFactor q N (-1) * (inst.z - inst.h)) * inst.mass w := by
  have : exps (w ++ [.neg g]) = exps w + (-1) := by rw [exps_neg]; ring
  rw [inst.mass_eq_framed, inst.mass_eq_framed, this, frameFactor_add, inst.stab_neg w g hw]
  ring

/-- Writhe-blindness: if `z − h = q^(−2N)·z`, a positive and a negative curl multiply the framed
mass by the same scalar `q^(−N)·z`. -/
theorem framed_curl_blind [inst : FramedTraceReading R q N]
    (hz : inst.z - inst.h = frameFactor q N 2 * inst.z) (w : List Letter) (g : ℕ)
    (hw : ∀ l ∈ w, l.gen < g) :
    inst.mass (w ++ [.neg g]) = inst.mass (w ++ [.pos g]) := by
  rw [framed_stab_pos w g hw, framed_stab_neg w g hw, hz]
  have h2 : frameFactor (R := R) q N (-1) * frameFactor q N 2 = frameFactor q N 1 := by
    rw [← frameFactor_add]; norm_num
  rw [← mul_assoc, h2]

end QOU.Core.FramedTrace
