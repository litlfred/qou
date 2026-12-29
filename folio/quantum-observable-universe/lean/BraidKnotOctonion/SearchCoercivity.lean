import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The `e_inf` search is over a finite set

`EdgeDecoupling` says the `REV_n` excess *decomposes* into three pieces that stop interacting.
This file is about the maximisation that decomposition leaves behind,

    e_inf  =  max over (a, b) of  [ f a + h (a + b) + g b ] ,

where `f` and `g` are the two edge energies as functions of their block sums and `h` is the run.
The maximisation ranges over all pairs of naturals, so on its face it is an infinite search.  It
is not, and the reason is elementary: `f` and `g` are bounded above while `h` falls without
bound, so a pair whose sum is large enough cannot compete with any incumbent.

Two results, of different kinds, matching the two halves of the argument.

`sub_le_mul_of_antitone_step` and `sub_le_neg_mul_of_antitone_step` are the **linearisation**.
A sequence whose downward steps `δ` are antitone — `e` "convex decreasing", in the discrete
sense — satisfies

    e a - e (a + D)  ≤  D · δ a          and          e a - e (a - D)  ≤  - (D · δ a) ,

i.e. one inequality with `D` carrying its own sign.  Both are inductions on `D` over an
`Antitone` hypothesis: no derivative, no integral, no `Real.log`.  This is what turns each pair
term of the block energy into something linear in the displacement, which is the step that makes
the whole pair sum telescope.

`join_lt_of_lt_sum` and `le_of_le_join` are the **reduction**.  If `f, g ≤ B` everywhere and
`h ℓ < V - 2B` past `L`, then no pair with `a + b > L` reaches `V` — so a pair that matches an
incumbent `V` must lie in the finite window `a + b ≤ L`.  Pure order arithmetic; it holds for
whatever `f`, `g`, `h` happen to be.

## Why the `REV_n` arc wanted this

`rev_e_infinity_search_reduction_probe.py` instantiates both.  For the linearisation it takes
`e = ε` with `ε(m) = -log(1 - q₀^{-2m})` and `δ(m) = ε(m) - ε(m+1)`, checks the inequality on a
grid of 2130 `(d, D)` pairs with both signs of `D`, and then uses it to bound every block
uniformly in its length *and* its entries — the bound `B_rig` that makes `L` exist.  For the
reduction it takes `V` to be the incumbent `e_inf` and reports the resulting window: `a + b ≤
345` from the rigorous constants, `≤ 23` from the measured ones.

Both signs of `D` are load-bearing and the probe says so.  Keeping only `D⁺` — dropping the
negative pair terms — makes the bound diverge, because nothing then stops a long alternating
profile from collecting `δ(1)` per step at merely linear cost.

What none of this does is close the search.  It makes the search *finite*; which finite set is
enough, and whether the enumerated maximum is the true one, are separate questions the probe
records as open.

| | |
|---|---|
| `sub_le_mul_of_antitone_step` | antitone steps ⇒ `e a - e (a + D) ≤ D · δ a` |
| `sub_le_neg_mul_of_antitone_step` | the same inequality below `a`, with `D` negative |
| `one_body_sub_le_mul_of_antitone` | antitone `e` ⇒ one-body gain `fi (b + D) - fi b ≤ D · e (b + 1)` |
| `ghatBot` | per-row bottom-frame slope: one-body + rows below (`<`) − rows above (`>`) |
| `ghatBot_frame_bound` | finite-sum assembly of the per-row bound over `[Fintype ι]` |
| `sum_ghatBot_frame_bound` | multi-row sum of single-row `ghatBot` bounds over a profile `u` |
| `pair_sub_le_signed_mul_of_antitone_step` | signed two-row relative step bound under simultaneous moves |
| `simultaneous_ghatBot_frame_bound` | true simultaneous multi-row pairwise `Ghat_bot` assembly (`qou-zx9y`) |
| `tailConst` | geometric remainder multiplier `r / (1 - r)` (`_TAIL_C` in `cap_sum`) |
| `cap_sum_geom_tail_bound` | rigorous finite-prefix + geometric-tail upper bound on `cap_sum` |
| `truncated_cap_sum_strict_lt` | refutation: dropping the positive tail understates the sum |
| `join_lt_of_lt_sum` | a pair past the window cannot reach `V` |
| `le_of_le_join` | so a pair that reaches `V` lies in the window |

-- Ref: [leitner2026] `computations/deltalambda/rev_e_infinity_search_reduction_probe.py`
-- Ref: [leitner2026] `computations/deltalambda/rev_e_infinity_xbot_coercivity_probe.py`
-- Ref: [leitner2026] `computations/deltalambda/rev_e_infinity_xbot_relaxation_probe.py`
-/

namespace QOU.BraidKnot.SearchCoercivity

open Finset

variable {e δ : ℕ → ℝ}

/-- **Linearisation, upward.** If the downward steps `δ` of `e` are antitone, then dropping `D`
places costs at most `D` copies of the *first* step.

`δ` antitone is the discrete form of "`e` is convex decreasing": later steps are no larger than
earlier ones, so the first one dominates the average. -/
theorem sub_le_mul_of_antitone_step
    (hstep : ∀ m, e m - e (m + 1) = δ m) (hδ : Antitone δ) (a D : ℕ) :
    e a - e (a + D) ≤ (D : ℝ) * δ a := by
  induction D with
  | zero => simp
  | succ n ih =>
      have hrw : a + (n + 1) = (a + n) + 1 := by omega
      have hs : e (a + n) - e ((a + n) + 1) = δ (a + n) := hstep (a + n)
      have hmono : δ (a + n) ≤ δ a := hδ (Nat.le_add_right a n)
      have hexp : ((n : ℝ) + 1) * δ a = (n : ℝ) * δ a + δ a := by ring
      rw [hrw]
      push_cast
      linarith

/-- **Linearisation, downward.** The same inequality on the other side of `a`: climbing `D`
places *gains* at least `D` copies of the first step, so the signed statement is uniform.

This is the half an agent drops, and dropping it is what makes the bound in the `REV_n` arc
diverge — the negative pair terms are exactly what stops a long alternating displacement from
collecting the largest step over and over at linear cost. -/
theorem sub_le_neg_mul_of_antitone_step
    (hstep : ∀ m, e m - e (m + 1) = δ m) (hδ : Antitone δ) (a D : ℕ) (hDa : D ≤ a) :
    e a - e (a - D) ≤ -((D : ℝ) * δ a) := by
  induction D with
  | zero => simp
  | succ n ih =>
      have hn : n ≤ a := by omega
      have ih' := ih hn
      have hrw : a - (n + 1) + 1 = a - n := by omega
      have hs : e (a - (n + 1)) - e (a - (n + 1) + 1) = δ (a - (n + 1)) := hstep _
      have hmono : δ a ≤ δ (a - (n + 1)) := hδ (by omega)
      have hexp : ((n : ℝ) + 1) * δ a = (n : ℝ) * δ a + δ a := by ring
      rw [hrw] at hs
      push_cast
      linarith

/-- **One-body linearisation.** If the upward steps of the one-body potential `fi` are `e (m + 1)`
and `e` is antitone, then displacing a row from `b` to `b + D` gains at most `D * e (b + 1)`. -/
theorem one_body_sub_le_mul_of_antitone {fi : ℕ → ℝ}
    (hfi : ∀ m, fi (m + 1) - fi m = e (m + 1)) (he : Antitone e) (b D : ℕ) :
    fi (b + D) - fi b ≤ (D : ℝ) * e (b + 1) := by
  induction D with
  | zero => simp
  | succ n ih =>
      have hrw : b + (n + 1) = (b + n) + 1 := by omega
      have hs : fi ((b + n) + 1) - fi (b + n) = e ((b + n) + 1) := hfi (b + n)
      have hmono : e ((b + n) + 1) ≤ e (b + 1) := he (by omega)
      have hexp : ((n : ℝ) + 1) * e (b + 1) = (n : ℝ) * e (b + 1) + e (b + 1) := by ring
      rw [hrw]
      push_cast
      linarith

/-- **Per-row bottom-frame slope `Ghat_bot`.**
At frame row `a` with undisplaced positions `b0 : ι → ℕ`, `ghatBot` combines:
1. the one-body slope `e (b0 a + 1)`,
2. the gain from rows strictly below `a` (`b0 j < b0 a`), where the gap `b0 a - b0 j` widens, and
3. the loss from rows strictly above `a` (`b0 a < b0 j`), where the gap `b0 j - b0 a` narrows.

It is a signed difference, not a sum (`qou-zx9y`). -/
def ghatBot {ι : Type*} [Fintype ι] (e δ : ℕ → ℝ) (b0 : ι → ℕ) (a : ι) : ℝ :=
  e (b0 a + 1)
    + (∑ j ∈ Finset.univ.filter (fun j => b0 j < b0 a), δ (b0 a - b0 j))
    - (∑ j ∈ Finset.univ.filter (fun j => b0 a < b0 j), δ (b0 j - b0 a))

/-- **Finite-sum `Ghat_bot` frame assembly (`qou-zx9y`).**
For any finite frame `b0 : ι → ℕ`, displacing row `a` by `D` (within the gaps `b0 j - b0 a` of rows
above `a`) changes the sum of its one-body potential and its pairwise interactions with the rest of
the frame by at most `(D : ℝ) * ghatBot e δ b0 a`. -/
theorem ghatBot_frame_bound {ι : Type*} [Fintype ι]
    {fi : ℕ → ℝ}
    (hfi : ∀ m, fi (m + 1) - fi m = e (m + 1))
    (he : Antitone e)
    (hstep : ∀ m, e m - e (m + 1) = δ m)
    (hδ : Antitone δ)
    (b0 : ι → ℕ) (a : ι) (D : ℕ)
    (hD : ∀ j, b0 a < b0 j → D ≤ b0 j - b0 a) :
    (fi (b0 a + D) - fi (b0 a))
      + (∑ j ∈ Finset.univ.filter (fun j => b0 j < b0 a),
          (e (b0 a - b0 j) - e (b0 a - b0 j + D)))
      + (∑ j ∈ Finset.univ.filter (fun j => b0 a < b0 j),
          (e (b0 j - b0 a) - e (b0 j - b0 a - D)))
      ≤ (D : ℝ) * ghatBot e δ b0 a := by
  have hob : fi (b0 a + D) - fi (b0 a) ≤ (D : ℝ) * e (b0 a + 1) :=
    one_body_sub_le_mul_of_antitone hfi he (b0 a) D
  have hbelow :
      (∑ j ∈ Finset.univ.filter (fun j => b0 j < b0 a),
        (e (b0 a - b0 j) - e (b0 a - b0 j + D)))
        ≤ (D : ℝ) * ∑ j ∈ Finset.univ.filter (fun j => b0 j < b0 a), δ (b0 a - b0 j) := by
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun j _ => ?_
    exact sub_le_mul_of_antitone_step hstep hδ (b0 a - b0 j) D
  have habove :
      (∑ j ∈ Finset.univ.filter (fun j => b0 a < b0 j),
        (e (b0 j - b0 a) - e (b0 j - b0 a - D)))
        ≤ -((D : ℝ) * ∑ j ∈ Finset.univ.filter (fun j => b0 a < b0 j), δ (b0 j - b0 a)) := by
    rw [Finset.mul_sum, ← Finset.sum_neg_distrib]
    refine Finset.sum_le_sum fun j hj => ?_
    have hlt : b0 a < b0 j := (Finset.mem_filter.mp hj).2
    exact sub_le_neg_mul_of_antitone_step hstep hδ (b0 j - b0 a) D (hD j hlt)
  unfold ghatBot
  linarith

/-- **Multi-row `Ghat_bot` frame bound.**
Summing `ghatBot_frame_bound` across a displacement profile `u : ι → ℕ` bounds the total
frame-linearised excess by `∑ a, (u a : ℝ) * ghatBot e δ b0 a`. -/
theorem sum_ghatBot_frame_bound {ι : Type*} [Fintype ι]
    {fi : ℕ → ℝ}
    (hfi : ∀ m, fi (m + 1) - fi m = e (m + 1))
    (he : Antitone e)
    (hstep : ∀ m, e m - e (m + 1) = δ m)
    (hδ : Antitone δ)
    (b0 u : ι → ℕ)
    (hu : ∀ a j, b0 a < b0 j → u a ≤ b0 j - b0 a) :
    (∑ a : ι,
      ((fi (b0 a + u a) - fi (b0 a))
        + (∑ j ∈ Finset.univ.filter (fun j => b0 j < b0 a),
            (e (b0 a - b0 j) - e (b0 a - b0 j + u a)))
        + (∑ j ∈ Finset.univ.filter (fun j => b0 a < b0 j),
            (e (b0 j - b0 a) - e (b0 j - b0 a - u a)))))
      ≤ ∑ a : ι, (u a : ℝ) * ghatBot e δ b0 a := by
  refine Finset.sum_le_sum fun a _ => ?_
  exact ghatBot_frame_bound hfi he hstep hδ b0 a (u a) (hu a)

/-- **Signed two-row relative step bound under simultaneous moves (`qou-zx9y`).**
When two frame rows `j` and `a` with `b0 j < b0 a` move simultaneously to `b0 j + u j` and
`b0 a + u a` without crossing (`b0 j + u j ≤ b0 a + u a`), the exact pairwise gap change is
bounded above by the signed relative displacement `((u a : ℝ) - (u j : ℝ)) * δ (b0 a - b0 j)`
in both regimes (`u j ≤ u a`, where the gap widens, and `u a < u j`, where the gap narrows). -/
theorem pair_sub_le_signed_mul_of_antitone_step
    (hstep : ∀ m, e m - e (m + 1) = δ m)
    (hδ : Antitone δ)
    (b0 u : ℕ → ℕ) {j a : ℕ}
    (hlt : b0 j < b0 a)
    (hord : b0 j + u j ≤ b0 a + u a) :
    e (b0 a - b0 j) - e ((b0 a + u a) - (b0 j + u j))
      ≤ ((u a : ℝ) - (u j : ℝ)) * δ (b0 a - b0 j) := by
  by_cases huj : u j ≤ u a
  · have hgap : (b0 a + u a) - (b0 j + u j) = (b0 a - b0 j) + (u a - u j) := by omega
    have hup := sub_le_mul_of_antitone_step hstep hδ (b0 a - b0 j) (u a - u j)
    have hcast : ((u a - u j : ℕ) : ℝ) = (u a : ℝ) - (u j : ℝ) := Nat.cast_sub huj
    rw [hgap]
    rw [hcast] at hup
    exact hup
  · have hju : u a ≤ u j := by omega
    have hDle : u j - u a ≤ b0 a - b0 j := by omega
    have hgap : (b0 a + u a) - (b0 j + u j) = (b0 a - b0 j) - (u j - u a) := by omega
    have hdn := sub_le_neg_mul_of_antitone_step hstep hδ (b0 a - b0 j) (u j - u a) hDle
    have hcast : ((u j - u a : ℕ) : ℝ) = (u j : ℝ) - (u a : ℝ) := Nat.cast_sub hju
    rw [hgap]
    rw [hcast] at hdn
    linarith

/-- Ordered frame index pairs `(j, a)` with `b0 j < b0 a`, counting each distinct-height
unordered pair of rows once. -/
def orderedFramePairs {ι : Type*} [Fintype ι] (b0 : ι → ℕ) : Finset (ι × ι) :=
  (Finset.univ ×ˢ Finset.univ).filter (fun p => b0 p.1 < b0 p.2)

/-- **True simultaneous multi-row `Ghat_bot` frame assembly (`qou-zx9y`).**
Unlike `sum_ghatBot_frame_bound` (which sums single-row moves holding partner rows at `b0`),
this theorem bounds the **simultaneous** multi-row objective where every row `i` moves to
`b0 i + u i` at once (`b0 j + u j ≤ b0 a + u a` for `b0 j < b0 a`) and each unordered pair with
`b0 j < b0 a` is counted once: the signed relative slopes `(u a - u j) * δ (b0 a - b0 j)`
re-index over the product set into `∑ a, u a * ghatBot e δ b0 a`, preserving both the gain from
rows below and the negative loss from rows above. -/
theorem simultaneous_ghatBot_frame_bound {ι : Type*} [Fintype ι]
    {fi : ℕ → ℝ}
    (hfi : ∀ m, fi (m + 1) - fi m = e (m + 1))
    (he : Antitone e)
    (hstep : ∀ m, e m - e (m + 1) = δ m)
    (hδ : Antitone δ)
    (b0 u : ι → ℕ)
    (hord : ∀ j a, b0 j < b0 a → b0 j + u j ≤ b0 a + u a) :
    (∑ a : ι, (fi (b0 a + u a) - fi (b0 a)))
      + (∑ p ∈ orderedFramePairs b0,
          (e (b0 p.2 - b0 p.1) - e ((b0 p.2 + u p.2) - (b0 p.1 + u p.1))))
      ≤ ∑ a : ι, (u a : ℝ) * ghatBot e δ b0 a := by
  have hob :
      (∑ a : ι, (fi (b0 a + u a) - fi (b0 a)))
        ≤ ∑ a : ι, (u a : ℝ) * e (b0 a + 1) := by
    refine Finset.sum_le_sum fun a _ => ?_
    exact one_body_sub_le_mul_of_antitone hfi he (b0 a) (u a)
  have hpair :
      (∑ p ∈ orderedFramePairs b0,
        (e (b0 p.2 - b0 p.1) - e ((b0 p.2 + u p.2) - (b0 p.1 + u p.1))))
        ≤ ∑ p ∈ orderedFramePairs b0,
            ((u p.2 : ℝ) - (u p.1 : ℝ)) * δ (b0 p.2 - b0 p.1) := by
    refine Finset.sum_le_sum fun p hp => ?_
    have hlt : b0 p.1 < b0 p.2 := (Finset.mem_filter.mp hp).2
    have hord' := hord p.1 p.2 hlt
    by_cases huj : u p.1 ≤ u p.2
    · have hgap : (b0 p.2 + u p.2) - (b0 p.1 + u p.1) = (b0 p.2 - b0 p.1) + (u p.2 - u p.1) := by
        omega
      have hup := sub_le_mul_of_antitone_step hstep hδ (b0 p.2 - b0 p.1) (u p.2 - u p.1)
      have hcast : ((u p.2 - u p.1 : ℕ) : ℝ) = (u p.2 : ℝ) - (u p.1 : ℝ) := Nat.cast_sub huj
      rw [hgap]
      rw [hcast] at hup
      exact hup
    · have hju : u p.2 ≤ u p.1 := by omega
      have hDle : u p.1 - u p.2 ≤ b0 p.2 - b0 p.1 := by omega
      have hgap : (b0 p.2 + u p.2) - (b0 p.1 + u p.1) = (b0 p.2 - b0 p.1) - (u p.1 - u p.2) := by
        omega
      have hdn := sub_le_neg_mul_of_antitone_step hstep hδ (b0 p.2 - b0 p.1) (u p.1 - u p.2) hDle
      have hcast : ((u p.1 - u p.2 : ℕ) : ℝ) = (u p.1 : ℝ) - (u p.2 : ℝ) := Nat.cast_sub hju
      rw [hgap]
      rw [hcast] at hdn
      linarith
  have hreindex :
      (∑ p ∈ orderedFramePairs b0,
        ((u p.2 : ℝ) - (u p.1 : ℝ)) * δ (b0 p.2 - b0 p.1))
        = (∑ a : ι, (u a : ℝ) * ∑ j ∈ Finset.univ.filter (fun j => b0 j < b0 a), δ (b0 a - b0 j))
          - (∑ a : ι, (u a : ℝ) * ∑ j ∈ Finset.univ.filter (fun j => b0 a < b0 j), δ (b0 j - b0 a)) := by
    have hsplit :
        (∑ p ∈ orderedFramePairs b0, ((u p.2 : ℝ) - (u p.1 : ℝ)) * δ (b0 p.2 - b0 p.1))
          = (∑ p ∈ orderedFramePairs b0, (u p.2 : ℝ) * δ (b0 p.2 - b0 p.1))
            - (∑ p ∈ orderedFramePairs b0, (u p.1 : ℝ) * δ (b0 p.2 - b0 p.1)) := by
      rw [← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun p _ => ?_
      ring
    have h1 :
        (∑ p ∈ orderedFramePairs b0, (u p.2 : ℝ) * δ (b0 p.2 - b0 p.1))
          = ∑ a : ι, (u a : ℝ) * ∑ j ∈ Finset.univ.filter (fun j => b0 j < b0 a), δ (b0 a - b0 j) := by
      unfold orderedFramePairs
      rw [Finset.sum_filter, Finset.sum_product, Finset.sum_comm]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [Finset.mul_sum, Finset.sum_filter]
    have h2 :
        (∑ p ∈ orderedFramePairs b0, (u p.1 : ℝ) * δ (b0 p.2 - b0 p.1))
          = ∑ a : ι, (u a : ℝ) * ∑ j ∈ Finset.univ.filter (fun j => b0 a < b0 j), δ (b0 j - b0 a) := by
      unfold orderedFramePairs
      rw [Finset.sum_filter, Finset.sum_product]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [Finset.mul_sum, Finset.sum_filter]
    rw [hsplit, h1, h2]
  have hgoal :
      (∑ a : ι, (u a : ℝ) * e (b0 a + 1))
        + ((∑ a : ι, (u a : ℝ) * ∑ j ∈ Finset.univ.filter (fun j => b0 j < b0 a), δ (b0 a - b0 j))
          - (∑ a : ι, (u a : ℝ) * ∑ j ∈ Finset.univ.filter (fun j => b0 a < b0 j), δ (b0 j - b0 a)))
        = ∑ a : ι, (u a : ℝ) * ghatBot e δ b0 a := by
    rw [← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun a _ => ?_
    unfold ghatBot
    ring
  linarith

/-! ## Geometric tail bound on `cap_sum` (`_TAIL_C`, `qou-zx9y`)

In `rev_e_infinity_xbot_relaxation_probe.py`, every bottom-frame tangent slope `Γ_j` is strictly
positive (the odd gaps `∑_{i odd} gx(2j + i)` never reach zero), so `row_cap` never hits `0` and
must be summed to a cutoff `J` and bounded above by `tot + c J * _TAIL_C`, where
`_TAIL_C = r / (1 - r)` (`r = T2^{-4} ∈ [0, 1)`).  The lemmas below prove this finite-prefix plus
geometric-tail bound over arbitrary finite horizons `M : ℕ` without analytic `tsum` machinery, and
prove that dropping the tail understates the sum whenever the next cap is positive. -/

/-- Geometric remainder factor `_TAIL_C = r / (1 - r)` (`∑_{k ≥ 1} r^k` for `0 ≤ r < 1`). -/
noncomputable def tailConst (r : ℝ) : ℝ := r / (1 - r)

/-- Exact telescopic identity `(1 - r) * ∑_{k < M} r^(k + 1) = r * (1 - r^M)`. -/
theorem one_sub_mul_geom_tail_range (r : ℝ) (M : ℕ) :
    (1 - r) * (∑ k ∈ Finset.range M, r ^ (k + 1)) = r * (1 - r ^ M) := by
  induction M with
  | zero => simp
  | succ m ih =>
      rw [Finset.sum_range_succ, mul_add, ih]
      ring

/-- Iterated ratio bound: if `c (j + 1) ≤ r * c j` for all `j ≥ J` with `0 ≤ r`, then
`c (J + k) ≤ c J * r ^ k` for all `k : ℕ`. -/
theorem cap_decay_pow_le {c : ℕ → ℝ} {r : ℝ} {J : ℕ}
    (hr0 : 0 ≤ r)
    (hdecay : ∀ j, J ≤ j → c (j + 1) ≤ r * c j) :
    ∀ k : ℕ, c (J + k) ≤ c J * r ^ k := by
  intro k
  induction k with
  | zero => simp
  | succ m ih =>
      have hstep : c (J + m + 1) ≤ r * c (J + m) := hdecay (J + m) (Nat.le_add_right J m)
      have hmul : r * c (J + m) ≤ r * (c J * r ^ m) :=
        mul_le_mul_of_nonneg_left ih hr0
      have hrw : J + (m + 1) = J + m + 1 := by omega
      have hpow : r * (c J * r ^ m) = c J * r ^ (m + 1) := by ring
      rw [hrw]
      linarith

/-- Any finite geometric tail `∑_{k < M} c (J + 1 + k)` with ratio `r ∈ [0, 1)` past `J` is bounded
above uniformly in `M` by `c J * tailConst r`. -/
theorem geom_tail_sum_le {c : ℕ → ℝ} {r : ℝ} {J : ℕ}
    (hcJ : 0 ≤ c J) (hr0 : 0 ≤ r) (hr1 : r < 1)
    (hdecay : ∀ j, J ≤ j → c (j + 1) ≤ r * c j) (M : ℕ) :
    (∑ k ∈ Finset.range M, c (J + 1 + k)) ≤ c J * tailConst r := by
  have h1mr : 0 < 1 - r := sub_pos.mpr hr1
  have hterm :
      (∑ k ∈ Finset.range M, c (J + 1 + k))
        ≤ ∑ k ∈ Finset.range M, c J * r ^ (k + 1) := by
    refine Finset.sum_le_sum fun k _ => ?_
    have hk := cap_decay_pow_le hr0 hdecay (k + 1)
    have hrw : J + 1 + k = J + (k + 1) := by omega
    rwa [hrw]
  rw [← Finset.mul_sum] at hterm
  have hpow0 : 0 ≤ r ^ M := pow_nonneg hr0 M
  have htel := one_sub_mul_geom_tail_range r M
  have hgeom : (1 - r) * (∑ k ∈ Finset.range M, r ^ (k + 1)) ≤ r := by
    nlinarith
  have hscaled :
      (1 - r) * (c J * ∑ k ∈ Finset.range M, r ^ (k + 1)) ≤ c J * r := by
    have heq :
        (1 - r) * (c J * ∑ k ∈ Finset.range M, r ^ (k + 1))
          = c J * ((1 - r) * ∑ k ∈ Finset.range M, r ^ (k + 1)) := by ring
    rw [heq]
    exact mul_le_mul_of_nonneg_left hgeom hcJ
  have hdiv : c J * (∑ k ∈ Finset.range M, r ^ (k + 1)) ≤ c J * tailConst r := by
    unfold tailConst
    rw [← mul_div_assoc, le_div_iff₀ h1mr]
    linarith
  exact le_trans hterm hdiv

/-- **`cap_sum` geometric tail bound (`qou-zx9y`).**
For any non-negative anchor `c J` and geometric ratio `r ∈ [0, 1)` past `J`, the partial sum over
`range (J + 1 + M)` is bounded uniformly in `M` by the computed prefix `∑_{j ≤ J} c j` plus the
geometric remainder `c J * tailConst r` (`tot + c * _TAIL_C` in `cap_sum`). -/
theorem cap_sum_geom_tail_bound {c : ℕ → ℝ} {r : ℝ} {J : ℕ}
    (hcJ : 0 ≤ c J) (hr0 : 0 ≤ r) (hr1 : r < 1)
    (hdecay : ∀ j, J ≤ j → c (j + 1) ≤ r * c j) (M : ℕ) :
    (∑ j ∈ Finset.range (J + 1 + M), c j)
      ≤ (∑ j ∈ Finset.range (J + 1), c j) + c J * tailConst r := by
  rw [Finset.sum_range_add]
  exact add_le_add_right (geom_tail_sum_le hcJ hr0 hr1 hdecay M) _

/-- **Truncation is not an upper bound.**
Whenever the next row cap `c (J + 1)` is strictly positive (as holds for every bottom-frame row in
`cap_sum`), the bare truncated sum `∑_{j ≤ J} c j` is strictly below `∑_{j ≤ J + 1} c j`. -/
theorem truncated_cap_sum_strict_lt {c : ℕ → ℝ} {J : ℕ} (hpos : 0 < c (J + 1)) :
    (∑ j ∈ Finset.range (J + 1), c j) < ∑ j ∈ Finset.range (J + 2), c j := by
  have hrw : J + 2 = (J + 1) + 1 := by omega
  rw [hrw, Finset.sum_range_succ c (J + 1)]
  linarith

/-- **The reduction.** With `f` and `g` bounded above by `B` and `h` below `V - 2B` past `L`,
a pair whose sum exceeds `L` cannot reach `V`.

Nothing here knows what `f`, `g` or `h` are: it is the observation that a bounded-plus-bounded
sum cannot rescue a term that has fallen far enough. -/
theorem join_lt_of_lt_sum {f g h : ℕ → ℝ} {B V : ℝ} {L : ℕ}
    (hf : ∀ a, f a ≤ B) (hg : ∀ b, g b ≤ B)
    (hh : ∀ l, L < l → h l < V - 2 * B)
    {a b : ℕ} (hab : L < a + b) :
    f a + h (a + b) + g b < V := by
  have h1 := hf a
  have h2 := hg b
  have h3 := hh (a + b) hab
  linarith

/-- **The finite window.** Contrapositive of `join_lt_of_lt_sum`: a pair that matches the
incumbent `V` lies in `a + b ≤ L`, so the maximisation is over a finite set. -/
theorem le_of_le_join {f g h : ℕ → ℝ} {B V : ℝ} {L : ℕ}
    (hf : ∀ a, f a ≤ B) (hg : ∀ b, g b ≤ B)
    (hh : ∀ l, L < l → h l < V - 2 * B)
    {a b : ℕ} (hV : V ≤ f a + h (a + b) + g b) :
    a + b ≤ L := by
  by_contra hcon
  exact absurd hV (not_le.mpr (join_lt_of_lt_sum hf hg hh (Nat.lt_of_not_le hcon)))

/-- Positive margin between the incumbent threshold `V` and the joined evaluation past `L`. -/
theorem sub_join_pos_of_lt_sum {f g h : ℕ → ℝ} {B V : ℝ} {L : ℕ}
    (hf : ∀ a, f a ≤ B) (hg : ∀ b, g b ≤ B)
    (hh : ∀ l, L < l → h l < V - 2 * B)
    {a b : ℕ} (hab : L < a + b) :
    0 < V - (f a + h (a + b) + g b) :=
  sub_pos.mpr (join_lt_of_lt_sum hf hg hh hab)

end QOU.BraidKnot.SearchCoercivity
