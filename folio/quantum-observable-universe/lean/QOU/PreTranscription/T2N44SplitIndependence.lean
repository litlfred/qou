import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.PreTranscription.T2N44CellGluingLayers
import QOU.Nuclear.EdgeLinkArcFactor
import MathlibExt.UnitGtOneDichotomy

set_option autoImplicit false

/-!
# N44: the tetrahedron/octahedron split is free (independence from N18 and the endpoints)

Lead 3 of the 2026-12-19 derivation-gap ranking. Audit
`docs/audits/2026-12-19-n44-split-independence.md`.

N44 chooses one number: how the closed/open ratio `q⁻²` of a bond edge share is split between
the two tetrahedral and the two octahedral cells around the edge. `T2N44CellGluingLayers` shows
what cell gluing (N18 read per cell, `MultCellValuation`) fixes with the corpus endpoints (open
`z_D`, `[2]_q z_D = q²`; closed mirror `g`, `[2]_q g = 1`): the balanced share `s₁₁ = q g` and
the `n³`, `n²` coefficients of the closed-layer energy. This file shows that is all they fix.

* `GluedEndpointRule` collects every hypothesis the split could be derived from: a multiplicative
  cell valuation (N18), both endpoints, positivity, and strict lowering by each cell type.
* With `q = r⁶` (`1 < r`, `r · r⁻¹ = 1`) three explicit rules satisfy it at the same `q`, `[2]_q`,
  `g`: factors `(r⁻³, r⁻³)` (equal split, link-local), `(r⁻², r⁻⁴)` and `(r⁻⁴, r⁻²)`
  (`modelA_rule`, `modelB_rule`, `modelC_rule`). Their one-tetrahedron shares are strictly
  ordered (`tet_shares_strictly_ordered`), so the split is not fixed.
* The split is a property of the rule, not of its presentation: every multiplicative valuation
  of model B has unequal factors (`modelB_factors_unequal`).
* It is observable on the closed layers `L_n`: models B and C give different layer energies for
  every `n` (`layer_energy_B_sub_C`, `layer_energy_B_ne_C`); the difference sits in the `n¹` and
  `n⁰` coefficients, exactly the ones gluing leaves open.
* In arc form (the four link arcs, tetrahedra at `0, 2`, octahedra at `1, 3`), the corpus class
  `EdgeLinkLocal` holds for an additive arc rule iff the two factors agree
  (`edgeLinkLocal_arc_iff`). With integer exponents of `r⁻¹` the models are the arc rules `(3,3)`
  and `(2,4)`, both with closed total `12` (`q² = r¹²`); the first is an instance, the second is
  not (`exponentA_linkLocal`, `exponentB_not_linkLocal`).

So `EdgeLinkLocal` (no instance in the corpus) cannot be derived from N18 cell gluing, the two
corpus endpoints and strict lowering, and it is consistent with them: N44 is provably free.
Scope (b) independence; the invariant is the explicit models. No axiom or compute is changed.

Ring-first (`CommRing`; ordered ring only where a sign is used), division-free in every ring
statement; `ℚ` appears only in the closing non-vacuity witness. No measured value.
-/

namespace QOU.PreTranscription.T2N44SplitIndependence

open Finset
open QOU.PreTranscription.T2N44CellGluingLayers (layerEdgeEnergy MultCellValuation
  open_eq_sq_mul_mirror)
open QOU.Nuclear.EdgeLinkArcFactor (EdgeLinkLocal arcs_equal)

/-! ## §1 Glued share rules over a commutative ring -/

section Generic

variable {R : Type*} [CommRing R]

/-- The multiplicative glued share with open value `c`, tetrahedral factor `u`, octahedral
factor `v`: `s t o = c · uᵗ · vᵒ`. -/
def glued (c u v : R) (t o : ℕ) : R := c * u ^ t * v ^ o

theorem glued_mult (c u v : R) : MultCellValuation (glued c u v) c u v := ⟨fun _ _ => rfl⟩

theorem glued_open (c u v : R) : glued c u v 0 0 = c := by simp [glued]

theorem glued_one_zero (c u v : R) : glued c u v 1 0 = c * u := by simp [glued]

theorem glued_zero_one (c u v : R) : glued c u v 0 1 = c * v := by simp [glued]

/-- Closing the link: if `u v q = 1` the closed share is the mirror endpoint `g`, whatever the
split. -/
theorem glued_closed {q two_q c g u v : R} (hz : two_q * c = q ^ 2) (hg : two_q * g = 1)
    (huv : u * v * q = 1) : glued c u v 2 2 = g := by
  have hopen := open_eq_sq_mul_mirror hz hg
  unfold glued
  linear_combination u ^ 2 * v ^ 2 * hopen + g * (u * v * q + 1) * huv

/-- The balanced share `c · q⁻¹`, whatever the split. -/
theorem glued_balanced {q qi c u v : R} (hq : q * qi = 1) (huv : u * v * q = 1) :
    glued c u v 1 1 = c * qi := by
  unfold glued
  linear_combination (-(c * u * v)) * hq + c * qi * huv

theorem glued_closed_qi {q qi c u v : R} (hq : q * qi = 1) (huv : u * v * q = 1) :
    glued c u v 2 2 = c * qi ^ 2 := by
  unfold glued
  linear_combination c * (u * v + qi) * ((-(u * v)) * hq + qi * huv)

theorem sixth_root_prod {r ri : R} {a b : ℕ} (hab : a + b = 6) (hri : r * ri = 1) :
    ri ^ a * ri ^ b * r ^ 6 = 1 := by
  calc ri ^ a * ri ^ b * r ^ 6 = (r * ri) ^ 6 := by rw [← pow_add, hab]; ring
    _ = 1 := by rw [hri, one_pow]

/-- **Two splits differ on the closed layers only in the `n¹` and `n⁰` coefficients.** -/
theorem layer_energy_sub {q qi c u v u' v' n : R} (hq : q * qi = 1) (huv : u * v * q = 1)
    (huv' : u' * v' * q = 1) :
    layerEdgeEnergy (glued c u v 1 0) (glued c u v 0 1) (glued c u v 1 1) (glued c u v 2 2) n -
        layerEdgeEnergy (glued c u' v' 1 0) (glued c u' v' 0 1) (glued c u' v' 1 1)
          (glued c u' v' 2 2) n =
      6 * c * (u - u') + 12 * (n - 1) * c * (v - v') := by
  rw [glued_balanced hq huv, glued_balanced hq huv', glued_closed_qi hq huv,
    glued_closed_qi hq huv', glued_one_zero, glued_one_zero, glued_zero_one, glued_zero_one]
  unfold layerEdgeEnergy
  ring

/-! ### Arc form of the link -/

/-- Additive (log) factor of arc `i` of the 4-cycle link: tetrahedra at `0, 2`, octahedra at
`1, 3` (alternating). -/
def arcW (x y : R) : Fin 4 → R := ![x, y, x, y]

/-- Additive arc rule: open value `a` plus one factor per present arc. -/
def arcLog (a x y : R) (S : Finset (Fin 4)) : R := a + ∑ i ∈ S, arcW x y i

theorem arcLog_empty (a x y : R) : arcLog a x y ∅ = a := by simp [arcLog]

theorem arcLog_tet (a x y : R) : arcLog a x y {0} = a + x := by simp [arcLog, arcW]

theorem arcLog_oct (a x y : R) : arcLog a x y {1} = a + y := by simp [arcLog, arcW]

theorem arcLog_univ (a x y : R) : arcLog a x y univ = a + (2 * x + 2 * y) := by
  simp [arcLog, arcW, Fin.sum_univ_four]; ring

/-- **The corpus `EdgeLinkLocal` holds for an arc rule iff its two factors agree.** -/
theorem edgeLinkLocal_arc_iff (a x y : R) :
    EdgeLinkLocal (arcLog a x y) a (arcW x y) ↔ x = y := by
  constructor
  · intro h
    simpa [arcW] using arcs_equal h 0 1
  · rintro rfl
    have hc : ∀ i, arcW x x i = x := by intro i; fin_cases i <;> simp [arcW]
    exact
      { additive := fun _ => rfl
        rotation_invariant := fun S => by simp only [arcLog, hc, sum_const, card_map] }

end Generic

/-! ## §2 Everything the split could be derived from -/

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The hypotheses available to N44: N18 cell gluing (a multiplicative cell valuation), the open
endpoint `[2]_q s₀₀ = q²`, the closed mirror endpoint `s₂₂ = g`, positivity, and strict lowering
by each tetrahedron and each octahedron. -/
structure GluedEndpointRule (q two_q g : R) (s : ℕ → ℕ → R) : Prop where
  gluing : ∃ c u v : R, MultCellValuation s c u v
  open_end : two_q * s 0 0 = q ^ 2
  closed_end : s 2 2 = g
  pos : ∀ t o, 0 < s t o
  tet_lowers : ∀ t o, s (t + 1) o < s t o
  oct_lowers : ∀ t o, s t (o + 1) < s t o

theorem glued_pos {c u v : R} (hc : 0 < c) (hu : 0 < u) (hv : 0 < v) (t o : ℕ) :
    0 < glued c u v t o :=
  mul_pos (mul_pos hc (pow_pos hu t)) (pow_pos hv o)

theorem glued_tet_lowers {c u v : R} (hc : 0 < c) (hu : 0 < u) (hu1 : u < 1) (hv : 0 < v)
    (t o : ℕ) : glued c u v (t + 1) o < glued c u v t o := by
  have hp := glued_pos hc hu hv t o
  calc glued c u v (t + 1) o = glued c u v t o * u := by unfold glued; ring
    _ < glued c u v t o * 1 := mul_lt_mul_of_pos_left hu1 hp
    _ = glued c u v t o := mul_one _

theorem glued_oct_lowers {c u v : R} (hc : 0 < c) (hu : 0 < u) (hv : 0 < v) (hv1 : v < 1)
    (t o : ℕ) : glued c u v t (o + 1) < glued c u v t o := by
  have hp := glued_pos hc hu hv t o
  calc glued c u v t (o + 1) = glued c u v t o * v := by unfold glued; ring
    _ < glued c u v t o * 1 := mul_lt_mul_of_pos_left hv1 hp
    _ = glued c u v t o := mul_one _

/-- **Any strictly lowering split with `u v q = 1` is a `GluedEndpointRule`.** -/
theorem glued_rule {q two_q c g u v : R} (hc : 0 < c) (hz : two_q * c = q ^ 2)
    (hg : two_q * g = 1) (huv : u * v * q = 1) (hu : 0 < u) (hu1 : u < 1) (hv : 0 < v)
    (hv1 : v < 1) : GluedEndpointRule q two_q g (glued c u v) where
  gluing := ⟨c, u, v, glued_mult c u v⟩
  open_end := by rw [glued_open]; exact hz
  closed_end := glued_closed hz hg huv
  pos := glued_pos hc hu hv
  tet_lowers := glued_tet_lowers hc hu hu1 hv
  oct_lowers := glued_oct_lowers hc hu hv hv1

/-! ## §3 Three explicit rules at the same `q = r⁶` -/

variable {r ri c g : R}

theorem ri3_lt_ri2 (hr : 1 < r) (hri : r * ri = 1) : ri ^ 3 < ri ^ 2 := by
  have h2 : 0 < ri ^ 2 := pow_pos (UnitGtOneDichotomy.pos_of_one_lt hri hr) 2
  calc ri ^ 3 = ri ^ 2 * ri := by ring
    _ < ri ^ 2 * 1 := mul_lt_mul_of_pos_left (UnitGtOneDichotomy.lt_one_of_one_lt hri hr) h2
    _ = ri ^ 2 := mul_one _

theorem ri4_lt_ri3 (hr : 1 < r) (hri : r * ri = 1) : ri ^ 4 < ri ^ 3 := by
  have h3 : 0 < ri ^ 3 := pow_pos (UnitGtOneDichotomy.pos_of_one_lt hri hr) 3
  calc ri ^ 4 = ri ^ 3 * ri := by ring
    _ < ri ^ 3 * 1 := mul_lt_mul_of_pos_left (UnitGtOneDichotomy.lt_one_of_one_lt hri hr) h3
    _ = ri ^ 3 := mul_one _

theorem ri4_lt_ri2 (hr : 1 < r) (hri : r * ri = 1) : ri ^ 4 < ri ^ 2 :=
  (ri4_lt_ri3 hr hri).trans (ri3_lt_ri2 hr hri)

theorem ri_pow_pos (hr : 1 < r) (hri : r * ri = 1) (k : ℕ) : 0 < ri ^ k :=
  pow_pos (UnitGtOneDichotomy.pos_of_one_lt hri hr) k

theorem ri_pow_lt_one (hr : 1 < r) (hri : r * ri = 1) {k : ℕ} (hk : k ≠ 0) : ri ^ k < 1 :=
  pow_lt_one₀ (UnitGtOneDichotomy.pos_of_one_lt hri hr).le
    (UnitGtOneDichotomy.lt_one_of_one_lt hri hr) hk

theorem c_pos (hc : (r ^ 6 + ri ^ 6) * c = (r ^ 6) ^ 2) (hr : 1 < r) (hri : r * ri = 1) :
    0 < c := by
  have h1 : 0 < r ^ 6 + ri ^ 6 := by
    have := ri_pow_pos hr hri 6
    have : 0 < r ^ 6 := pow_pos (by linarith) 6
    linarith
  have h2 : 0 < (r ^ 6) ^ 2 := pow_pos (pow_pos (by linarith) 6) 2
  by_contra h
  push_neg at h
  nlinarith

/-- Model A: equal factors `r⁻³` (the link-local split). -/
def modelA (c ri : R) : ℕ → ℕ → R := glued c (ri ^ 3) (ri ^ 3)

/-- Model B: tetrahedral factor `r⁻²`, octahedral factor `r⁻⁴`. -/
def modelB (c ri : R) : ℕ → ℕ → R := glued c (ri ^ 2) (ri ^ 4)

/-- Model C: tetrahedral factor `r⁻⁴`, octahedral factor `r⁻²`. -/
def modelC (c ri : R) : ℕ → ℕ → R := glued c (ri ^ 4) (ri ^ 2)

section Models

variable (hr : 1 < r) (hri : r * ri = 1) (hc : (r ^ 6 + ri ^ 6) * c = (r ^ 6) ^ 2)
  (hg : (r ^ 6 + ri ^ 6) * g = 1)
include hr hri hc hg

theorem modelA_rule : GluedEndpointRule (r ^ 6) (r ^ 6 + ri ^ 6) g (modelA c ri) :=
  glued_rule (c_pos hc hr hri) hc hg (sixth_root_prod (by norm_num) hri) (ri_pow_pos hr hri 3)
    (ri_pow_lt_one hr hri (by norm_num)) (ri_pow_pos hr hri 3)
    (ri_pow_lt_one hr hri (by norm_num))

theorem modelB_rule : GluedEndpointRule (r ^ 6) (r ^ 6 + ri ^ 6) g (modelB c ri) :=
  glued_rule (c_pos hc hr hri) hc hg (sixth_root_prod (by norm_num) hri) (ri_pow_pos hr hri 2)
    (ri_pow_lt_one hr hri (by norm_num)) (ri_pow_pos hr hri 4)
    (ri_pow_lt_one hr hri (by norm_num))

theorem modelC_rule : GluedEndpointRule (r ^ 6) (r ^ 6 + ri ^ 6) g (modelC c ri) :=
  glued_rule (c_pos hc hr hri) hc hg (sixth_root_prod (by norm_num) hri) (ri_pow_pos hr hri 4)
    (ri_pow_lt_one hr hri (by norm_num)) (ri_pow_pos hr hri 2)
    (ri_pow_lt_one hr hri (by norm_num))

omit hg in
/-- **The split is not fixed.** The one-tetrahedron shares of the three rules are strictly
ordered, C < A < B (and the one-octahedron shares the other way round). -/
theorem tet_shares_strictly_ordered :
    modelC c ri 1 0 < modelA c ri 1 0 ∧ modelA c ri 1 0 < modelB c ri 1 0 := by
  have h0 := c_pos hc hr hri
  unfold modelA modelB modelC
  rw [glued_one_zero, glued_one_zero, glued_one_zero]
  constructor
  · have := ri4_lt_ri3 hr hri
    exact mul_lt_mul_of_pos_left this h0
  · have := ri3_lt_ri2 hr hri
    exact mul_lt_mul_of_pos_left this h0

omit hg in
theorem oct_shares_strictly_ordered :
    modelB c ri 0 1 < modelA c ri 0 1 ∧ modelA c ri 0 1 < modelC c ri 0 1 := by
  have h0 := c_pos hc hr hri
  unfold modelA modelB modelC
  rw [glued_zero_one, glued_zero_one, glued_zero_one]
  constructor
  · have := ri4_lt_ri3 hr hri
    exact mul_lt_mul_of_pos_left this h0
  · have := ri3_lt_ri2 hr hri
    exact mul_lt_mul_of_pos_left this h0

omit hg in
/-- **The split is a property of the rule.** Every multiplicative cell valuation of model B has
unequal tetrahedral and octahedral factors. -/
theorem modelB_factors_unequal {c' u' v' : R} (h : MultCellValuation (modelB c ri) c' u' v') :
    u' ≠ v' := by
  intro huv
  have h0 := c_pos hc hr hri
  have hp := UnitGtOneDichotomy.pos_of_one_lt hri hr
  have h1 := UnitGtOneDichotomy.lt_one_of_one_lt hri hr
  have h2 : 0 < ri ^ 2 := pow_pos hp 2
  have e00 := h.eq 0 0
  have e10 := h.eq 1 0
  have e01 := h.eq 0 1
  simp only [modelB, glued, pow_zero, pow_one, mul_one] at e00 e10 e01
  -- e00 : c = c', e10 : c * ri ^ 2 = c' * u', e01 : c * ri ^ 4 = c' * v'
  have hsame : c * ri ^ 2 = c * ri ^ 4 := by rw [e10, e01, huv]
  have hlt := ri4_lt_ri2 hr hri
  have : c * ri ^ 4 < c * ri ^ 2 := mul_lt_mul_of_pos_left hlt h0
  linarith

omit hr hc hg [LinearOrder R] [IsStrictOrderedRing R] in
/-- **The split is observable on the closed layers.** Models B and C differ in layer energy by
`6 c (r⁻² − r⁻⁴)(3 − 2n)`. -/
theorem layer_energy_B_sub_C (n : R) :
    layerEdgeEnergy (modelB c ri 1 0) (modelB c ri 0 1) (modelB c ri 1 1) (modelB c ri 2 2) n -
        layerEdgeEnergy (modelC c ri 1 0) (modelC c ri 0 1) (modelC c ri 1 1)
          (modelC c ri 2 2) n =
      6 * c * (ri ^ 2 - ri ^ 4) * (3 - 2 * n) := by
  have hq : r ^ 6 * ri ^ 6 = 1 := by rw [← mul_pow, hri, one_pow]
  unfold modelB modelC
  rw [layer_energy_sub hq (sixth_root_prod (by norm_num) hri)
    (sixth_root_prod (by norm_num) hri)]
  ring

omit hg in
theorem layer_energy_B_ne_C (n : ℕ) :
    layerEdgeEnergy (modelB c ri 1 0) (modelB c ri 0 1) (modelB c ri 1 1) (modelB c ri 2 2)
        (n : R) ≠
      layerEdgeEnergy (modelC c ri 1 0) (modelC c ri 0 1) (modelC c ri 1 1)
        (modelC c ri 2 2) (n : R) := by
  intro h
  have hsub := layer_energy_B_sub_C hri (c := c) (n : R)
  rw [h, sub_self] at hsub
  have h0 := c_pos hc hr hri
  have hp := UnitGtOneDichotomy.pos_of_one_lt hri hr
  have h1 := UnitGtOneDichotomy.lt_one_of_one_lt hri hr
  have h2 : 0 < ri ^ 2 := pow_pos hp 2
  have hd : 0 < ri ^ 2 - ri ^ 4 := sub_pos.mpr (ri4_lt_ri2 hr hri)
  have hn : (3 : R) - 2 * (n : R) ≠ 0 := by
    have hz : ((3 : ℤ) - 2 * (n : ℤ)) ≠ 0 := by omega
    have hcast : ((((3 : ℤ) - 2 * (n : ℤ)) : ℤ) : R) = (3 : R) - 2 * (n : R) := by push_cast; ring
    rw [← hcast]
    exact_mod_cast hz
  have : 6 * c * (ri ^ 2 - ri ^ 4) * (3 - 2 * (n : R)) ≠ 0 :=
    mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) h0.ne') hd.ne') hn
  exact this hsub.symm

end Models

end Ordered

/-! ## §4 Arc form: link-locality holds for model A and fails for model B

Shares of the three models are `c · r^(−e)` with `e` the sum of the exponents of the present
arcs. On exponents (an additive arc rule over `ℤ`), model A is `(3, 3)` and model B is `(2, 4)`;
both close to `12` (`q² = r¹²`). -/

theorem exponentA_closed : arcLog (0 : ℤ) 3 3 univ = 12 := by rw [arcLog_univ]; norm_num

theorem exponentB_closed : arcLog (0 : ℤ) 2 4 univ = 12 := by rw [arcLog_univ]; norm_num

theorem exponentA_linkLocal : EdgeLinkLocal (arcLog (0 : ℤ) 3 3) 0 (arcW 3 3) :=
  (edgeLinkLocal_arc_iff (0 : ℤ) 3 3).mpr rfl

theorem exponentB_not_linkLocal : ¬ EdgeLinkLocal (arcLog (0 : ℤ) 2 4) 0 (arcW 2 4) := by
  rw [edgeLinkLocal_arc_iff]; norm_num

/-! ## §5 Non-vacuity: the hypotheses hold at `r = 2` over `ℚ` -/

theorem hypotheses_satisfiable :
    ∃ r ri c g : ℚ, 1 < r ∧ r * ri = 1 ∧ (r ^ 6 + ri ^ 6) * c = (r ^ 6) ^ 2 ∧
      (r ^ 6 + ri ^ 6) * g = 1 :=
  ⟨2, 1 / 2, 4096 / (64 + 1 / 64), 1 / (64 + 1 / 64), by norm_num, by norm_num, by norm_num,
    by norm_num⟩

end QOU.PreTranscription.T2N44SplitIndependence

#print axioms QOU.PreTranscription.T2N44SplitIndependence.glued_closed
#print axioms QOU.PreTranscription.T2N44SplitIndependence.layer_energy_sub
#print axioms QOU.PreTranscription.T2N44SplitIndependence.edgeLinkLocal_arc_iff
#print axioms QOU.PreTranscription.T2N44SplitIndependence.modelA_rule
#print axioms QOU.PreTranscription.T2N44SplitIndependence.modelB_rule
#print axioms QOU.PreTranscription.T2N44SplitIndependence.modelC_rule
#print axioms QOU.PreTranscription.T2N44SplitIndependence.tet_shares_strictly_ordered
#print axioms QOU.PreTranscription.T2N44SplitIndependence.oct_shares_strictly_ordered
#print axioms QOU.PreTranscription.T2N44SplitIndependence.modelB_factors_unequal
#print axioms QOU.PreTranscription.T2N44SplitIndependence.layer_energy_B_ne_C
#print axioms QOU.PreTranscription.T2N44SplitIndependence.exponentA_linkLocal
#print axioms QOU.PreTranscription.T2N44SplitIndependence.exponentB_not_linkLocal
#print axioms QOU.PreTranscription.T2N44SplitIndependence.hypotheses_satisfiable
