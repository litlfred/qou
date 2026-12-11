/-
He-4 operator-selection LP active set, stated symbolically.

LaTeX label:  rem:he4-channel-active-set
Measured comparison (outside this file):
              rem:he4-channel-active-set-measured-comparison

The ⁴He operator-selection LP (G = I₃, three channels D⊕D, T⊕p, ³He⊕n):

  primal:  minimise  tDD·xDD + tTp·xTp + tHe3n·xHe3n
           subject to  x ≥ 0 componentwise,  xDD + xTp + xHe3n ≥ n,
  dual:    maximise  n·y0
           subject to  y0 ≥ 0, y ≥ 0,  t_i = y0 + y_i for each channel.

Owner ruling 2026-12-11 ("Symbolic + remark"): no measured number enters
this file. The residuals `t_i` and the target `n` are variables over any
linearly ordered commutative ring `R`; the only hypotheses are the sign and
ordering conditions `0 < n`, `0 < tTp < tHe3n < tDD`. Under them the LP is
solved in closed form:

  * the unique primal optimum is x* = (0, n, 0)  (T⊕p saturates);
  * the unique dual optimum is y0* = tTp, y* = (tDD − tTp, 0, tHe3n − tTp);
  * the duality gap is zero (both objectives equal n·tTp);
  * the active set (positive shadow price) is {D⊕D, ³He⊕n};
  * the shadow prices are ordered y*_DD > y*_He3n > y*_Tp = 0.

Whether the measured channel residuals satisfy the ordering hypothesis, and
the resulting numbers, are recorded in the measured-comparison remark.

The former witness-encoded class `HasHe4ChannelActiveSet` (an instance with
the measured MeV values closed by `norm_num`) is retired by this rewrite;
its text is in git history and goes to the fsh-guts Recycle Bin.

Ring-first (qou-lean-rules §7c): no division, no ℝ.
-/

import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace QOU.BraidKnot.He4ChannelActiveSet

/-- Discrete index of the three primary ⁴He compositional channels. -/
inductive Channel : Type
  | DD       -- D ⊕ D
  | Tp       -- T ⊕ p
  | He3n     -- ³He ⊕ n
deriving DecidableEq, Repr

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

namespace Channel

/-- A channel is in the active set iff its dual shadow price is
    strictly positive. -/
def InActiveSet (c : Channel) (yDD yTp yHe3n : R) : Prop :=
  match c with
  | DD   => 0 < yDD
  | Tp   => 0 < yTp
  | He3n => 0 < yHe3n

end Channel

/-- Primal objective `t · x`. -/
def cost (tDD tTp tHe3n xDD xTp xHe3n : R) : R :=
  tDD * xDD + tTp * xTp + tHe3n * xHe3n

/-- Primal feasibility with `G = I₃`: `x ≥ 0` and `Σ x ≥ n`. -/
def PrimalFeasible (n xDD xTp xHe3n : R) : Prop :=
  0 ≤ xDD ∧ 0 ≤ xTp ∧ 0 ≤ xHe3n ∧ n ≤ xDD + xTp + xHe3n

/-- Dual feasibility: nonnegative multipliers, and each channel's cost
    splits as the common price `y0` plus that channel's shadow price. -/
def DualFeasible (tDD tTp tHe3n y0 yDD yTp yHe3n : R) : Prop :=
  0 ≤ y0 ∧ 0 ≤ yDD ∧ 0 ≤ yTp ∧ 0 ≤ yHe3n ∧
    tDD = y0 + yDD ∧ tTp = y0 + yTp ∧ tHe3n = y0 + yHe3n

/-- **Weak duality.** Every dual-feasible value bounds every primal cost
    from below. -/
theorem weak_duality {tDD tTp tHe3n n xDD xTp xHe3n y0 yDD yTp yHe3n : R}
    (hx : PrimalFeasible n xDD xTp xHe3n)
    (hy : DualFeasible tDD tTp tHe3n y0 yDD yTp yHe3n) :
    n * y0 ≤ cost tDD tTp tHe3n xDD xTp xHe3n := by
  obtain ⟨h1, h2, h3, hn⟩ := hx
  obtain ⟨g0, g1, g2, g3, e1, e2, e3⟩ := hy
  unfold cost
  subst e1 e2 e3
  have a : 0 ≤ y0 * (xDD + xTp + xHe3n - n) := mul_nonneg g0 (by linarith)
  have b := mul_nonneg g1 h1
  have c := mul_nonneg g2 h2
  have d := mul_nonneg g3 h3
  nlinarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The cost of a feasible point exceeds `n · tTp` by a sum of three
    nonnegative terms (the identity behind optimality and uniqueness). -/
theorem cost_sub_eq (tDD tTp tHe3n n xDD xTp xHe3n : R) :
    cost tDD tTp tHe3n xDD xTp xHe3n - n * tTp =
      tTp * (xDD + xTp + xHe3n - n) + (tDD - tTp) * xDD
        + (tHe3n - tTp) * xHe3n := by
  unfold cost; ring

/-- **Primal optimality of T⊕p.** If `0 ≤ tTp ≤ tDD, tHe3n`, then
    `(0, n, 0)` is feasible (for `0 ≤ n`) with cost `n · tTp`, and no
    feasible point costs less. -/
theorem tp_primal_optimal {tDD tTp tHe3n n : R}
    (hn : 0 ≤ n) (hTp : 0 ≤ tTp) (hD : tTp ≤ tDD) (hH : tTp ≤ tHe3n) :
    PrimalFeasible n 0 n 0 ∧ cost tDD tTp tHe3n 0 n 0 = n * tTp ∧
      ∀ xDD xTp xHe3n : R, PrimalFeasible n xDD xTp xHe3n →
        n * tTp ≤ cost tDD tTp tHe3n xDD xTp xHe3n := by
  refine ⟨⟨le_refl 0, hn, le_refl 0, by simp⟩, by unfold cost; ring, ?_⟩
  intro xDD xTp xHe3n ⟨h1, _h2, h3, hs⟩
  have e := cost_sub_eq tDD tTp tHe3n n xDD xTp xHe3n
  have a : 0 ≤ tTp * (xDD + xTp + xHe3n - n) := mul_nonneg hTp (by linarith)
  have b : 0 ≤ (tDD - tTp) * xDD := mul_nonneg (by linarith) h1
  have c : 0 ≤ (tHe3n - tTp) * xHe3n := mul_nonneg (by linarith) h3
  linarith

/-- In a strictly ordered ring, `a > 0`, `b ≥ 0` and `a * b = 0` force
    `b = 0`. -/
private lemma eq_zero_of_pos_mul {a b : R} (ha : 0 < a) (hb : 0 ≤ b)
    (h : a * b = 0) : b = 0 := by
  rcases hb.lt_or_eq with hb' | hb'
  · exact absurd h (ne_of_gt (mul_pos ha hb'))
  · exact hb'.symm

/-- **Uniqueness of the primal optimum.** If `0 < tTp < tDD` and
    `tTp < tHe3n`, every feasible point of cost `n · tTp` is `(0, n, 0)`. -/
theorem tp_primal_unique {tDD tTp tHe3n n xDD xTp xHe3n : R}
    (hTp : 0 < tTp) (hD : tTp < tDD) (hH : tTp < tHe3n)
    (hx : PrimalFeasible n xDD xTp xHe3n)
    (hopt : cost tDD tTp tHe3n xDD xTp xHe3n = n * tTp) :
    xDD = 0 ∧ xTp = n ∧ xHe3n = 0 := by
  obtain ⟨h1, _h2, h3, hs⟩ := hx
  have e := cost_sub_eq tDD tTp tHe3n n xDD xTp xHe3n
  rw [hopt, sub_self] at e
  have a : 0 ≤ tTp * (xDD + xTp + xHe3n - n) := mul_nonneg hTp.le (by linarith)
  have b : 0 ≤ (tDD - tTp) * xDD := mul_nonneg (by linarith) h1
  have c : 0 ≤ (tHe3n - tTp) * xHe3n := mul_nonneg (by linarith) h3
  have a0 : tTp * (xDD + xTp + xHe3n - n) = 0 := by linarith
  have b0 : (tDD - tTp) * xDD = 0 := by linarith
  have c0 : (tHe3n - tTp) * xHe3n = 0 := by linarith
  have hDD : xDD = 0 := eq_zero_of_pos_mul (by linarith) h1 b0
  have hHe : xHe3n = 0 := eq_zero_of_pos_mul (by linarith) h3 c0
  have hsum : xDD + xTp + xHe3n - n = 0 :=
    eq_zero_of_pos_mul hTp (by linarith) a0
  refine ⟨hDD, ?_, hHe⟩
  rw [hDD, hHe] at hsum
  linarith

/-- **Dual feasibility bounds the common price.** Any dual-feasible `y0`
    is at most `tTp` (because `yTp ≥ 0`). -/
theorem dual_y0_le {tDD tTp tHe3n y0 yDD yTp yHe3n : R}
    (hy : DualFeasible tDD tTp tHe3n y0 yDD yTp yHe3n) : y0 ≤ tTp := by
  obtain ⟨_, _, g2, _, _, e2, _⟩ := hy
  linarith

/-- **The canonical dual certificate** `y0 = tTp`,
    `y = (tDD − tTp, 0, tHe3n − tTp)` is dual feasible when
    `0 ≤ tTp ≤ tDD, tHe3n`. -/
theorem canonical_dual_feasible {tDD tTp tHe3n : R}
    (hTp : 0 ≤ tTp) (hD : tTp ≤ tDD) (hH : tTp ≤ tHe3n) :
    DualFeasible tDD tTp tHe3n tTp (tDD - tTp) 0 (tHe3n - tTp) := by
  refine ⟨hTp, by linarith, le_refl 0, by linarith, by ring, by ring, by ring⟩

/-- **Uniqueness of the dual optimum.** For `0 < n`, a dual-feasible point
    whose value reaches `n · tTp` is the canonical certificate. -/
theorem dual_unique {tDD tTp tHe3n n y0 yDD yTp yHe3n : R}
    (hn : 0 < n) (hy : DualFeasible tDD tTp tHe3n y0 yDD yTp yHe3n)
    (hopt : n * tTp ≤ n * y0) :
    y0 = tTp ∧ yDD = tDD - tTp ∧ yTp = 0 ∧ yHe3n = tHe3n - tTp := by
  have hle := dual_y0_le hy
  have hge : tTp ≤ y0 := le_of_mul_le_mul_left hopt hn
  have h0 : y0 = tTp := le_antisymm hle hge
  obtain ⟨_, _, _, _, e1, e2, e3⟩ := hy
  refine ⟨h0, ?_, ?_, ?_⟩ <;> [linarith; linarith; linarith]

/-- **Theorem (⁴He channel active set, symbolic).** For any channel
    residuals with `0 < tTp < tHe3n < tDD` and any target `0 < n`:

    1. `(0, n, 0)` is primal feasible and optimal, and it is the only
       optimal point (T⊕p saturates);
    2. the canonical certificate `y0 = tTp`,
       `y = (tDD − tTp, 0, tHe3n − tTp)` is dual feasible, the duality gap
       is zero, and every dual optimum equals it;
    3. the active set is `{D⊕D, ³He⊕n}`: D⊕D and ³He⊕n have positive
       shadow price, T⊕p has shadow price `0`;
    4. the shadow prices are strictly ordered
       `y_Tp = 0 < y_He3n < y_DD`. -/
theorem he4_channel_active_set {tDD tTp tHe3n n : R}
    (hn : 0 < n) (hTp : 0 < tTp) (h1 : tTp < tHe3n) (h2 : tHe3n < tDD) :
    -- (1) primal: feasible, optimal, unique
    (PrimalFeasible n 0 n 0 ∧
      (∀ xDD xTp xHe3n : R, PrimalFeasible n xDD xTp xHe3n →
        cost tDD tTp tHe3n 0 n 0 ≤ cost tDD tTp tHe3n xDD xTp xHe3n) ∧
      (∀ xDD xTp xHe3n : R, PrimalFeasible n xDD xTp xHe3n →
        cost tDD tTp tHe3n xDD xTp xHe3n = cost tDD tTp tHe3n 0 n 0 →
        xDD = 0 ∧ xTp = n ∧ xHe3n = 0)) ∧
    -- (2) dual: feasible, zero gap, unique
    (DualFeasible tDD tTp tHe3n tTp (tDD - tTp) 0 (tHe3n - tTp) ∧
      cost tDD tTp tHe3n 0 n 0 = n * tTp ∧
      (∀ y0 yDD yTp yHe3n : R, DualFeasible tDD tTp tHe3n y0 yDD yTp yHe3n →
        n * tTp ≤ n * y0 →
        y0 = tTp ∧ yDD = tDD - tTp ∧ yTp = 0 ∧ yHe3n = tHe3n - tTp)) ∧
    -- (3) active set {D⊕D, ³He⊕n}
    (Channel.InActiveSet Channel.DD (tDD - tTp) (0 : R) (tHe3n - tTp) ∧
      ¬ Channel.InActiveSet Channel.Tp (tDD - tTp) (0 : R) (tHe3n - tTp) ∧
      Channel.InActiveSet Channel.He3n (tDD - tTp) (0 : R) (tHe3n - tTp)) ∧
    -- (4) dual ordering
    ((0 : R) < tHe3n - tTp ∧ tHe3n - tTp < tDD - tTp) := by
  have hD : tTp < tDD := lt_trans h1 h2
  obtain ⟨hfeas, hcost, hopt⟩ := tp_primal_optimal hn.le hTp.le hD.le h1.le
  refine ⟨⟨hfeas, ?_, ?_⟩, ⟨canonical_dual_feasible hTp.le hD.le h1.le, hcost, ?_⟩,
    ⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro xDD xTp xHe3n hx; rw [hcost]; exact hopt xDD xTp xHe3n hx
  · intro xDD xTp xHe3n hx he
    exact tp_primal_unique hTp hD h1 hx (he.trans hcost)
  · intro y0 yDD yTp yHe3n hy hle; exact dual_unique hn hy hle
  · show (0 : R) < tDD - tTp; linarith
  · show ¬ ((0 : R) < 0); exact lt_irrefl 0
  · show (0 : R) < tHe3n - tTp; linarith
  · linarith
  · linarith

end QOU.BraidKnot.He4ChannelActiveSet
