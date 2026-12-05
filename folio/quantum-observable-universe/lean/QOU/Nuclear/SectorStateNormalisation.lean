import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Per-state sector normalisation of the β-decay functional (owner ruling 2026-12-05)

Owner card answer (01:43:48Z, card `cmsg_01CLiYvjTLE97k3bqmy2GDQME7M5jDmrTtdWQQQr6e6fNF`):
*"Per-state expectation (÷ dim W)"*. The share of a sector in the mass is
`Tr_s(K^{⊗3}β)/[2]³` (Markov normalisation: the shares sum to the mass). The per-state sector
mass is `Tr_s(K^{⊗3}β)/dim W_s`. For the nucleon sectors `dim W = 3`.

Stated over a commutative ring with denominators cleared (§7c):

* `perState_eq_share`: `3·ε̂ = [2]³·ε_share`, i.e. `ε̂ = ([2]³/3)·ε_share`.
* `perState_classical`: at `q = 1` (`w_n = w_p = 1` to first order, traces `3`), the first-order
  coefficient of the per-state difference in `q − 1` is `2`, the K-jump; for the share it is
  `6/8 = 3/4` (`share_classical`). This is the `8/3`.
* `cell_shape`: with `V³ ↦ 1` (trace `3` on each nucleon sector) the per-state difference is
  exactly the K-jump `w_n − w_p`. The production flavour cell `2U ln q` is this with `w_n − w_p`
  read in the log chart, `q − q⁻¹ ↦ 2 ln q`. So the β reading and the cell are one object.

Not the zero split: `perState_ne_zero` (contrast `normalised_split_V3_eq_zero`, which drops
`K^{⊗3}`). No measured value enters; nothing here is scored.
-/

namespace QOU.Nuclear.SectorStateNormalisation

variable {R : Type*} [CommRing R]

/-- Cleared per-state difference: `3·ε̂ = w_n·t_n − w_p·t_p`. -/
def perStateCleared (wn wp tn tp : R) : R := wn * tn - wp * tp

/-- Cleared share difference: `d³·ε_share = w_n·t_n − w_p·t_p`, `d = [2]`. -/
def shareCleared (wn wp tn tp : R) : R := wn * tn - wp * tp

/-- **Per-state vs share.** If `3·ε̂ = X` and `d³·ε_share = X` for the same `X`, then
`3·ε̂ = d³·ε_share`. -/
theorem perState_eq_share {d e eShare wn wp tn tp : R}
    (h1 : 3 * e = perStateCleared wn wp tn tp) (h2 : d ^ 3 * eShare = shareCleared wn wp tn tp) :
    3 * e = d ^ 3 * eShare := by
  rw [h1, h2]; rfl

/-- **The cell shape.** With trace `3` on each nucleon sector (`V³ ↦ 1`), the per-state
difference is the K-jump `w_n − w_p`. -/
theorem cell_shape {e wn wp : R} (h : 3 * e = perStateCleared wn wp 3 3) :
    3 * e = 3 * (wn - wp) := by
  rw [h]; unfold perStateCleared; ring

/-- **Classical coefficient, per state.** With `w_n − w_p = 2x` (the K-jump `q − q⁻¹ = 2x + O(x²)`,
`x = q − 1`) and traces `3`: `3·ε̂ = 3·2x`, coefficient `2`. -/
theorem perState_classical {e x : R} (wn wp : R) (hj : wn - wp = 2 * x)
    (h : 3 * e = perStateCleared wn wp 3 3) : 3 * e = 3 * (2 * x) := by
  rw [cell_shape h, hj]

/-- **Classical coefficient, share.** Same jump and traces, `[2]³|₁ = 8`: `8·ε_share = 6x`,
coefficient `3/4`. The ratio per-state/share is `8/3`. -/
theorem share_classical {e x : R} (wn wp : R) (hj : wn - wp = 2 * x)
    (h : 8 * e = shareCleared wn wp 3 3) : 8 * e = 6 * x := by
  rw [h]; unfold shareCleared
  linear_combination 3 * hj

/-! ### Not the zero split

`FlavourWeightSplit.normalised_split_V3_eq_zero` divides each nucleon weight space's *plain*
trace by its dimension: `t_n/3 − t_p/3 = 0`, because the plain traces agree. The per-state
functional here keeps the pivotal weight `K^{⊗3}` (`w_n`, `w_p`) inside the trace before
dividing by `dim W = 3`. It is not the zero split and not the split by the `q`-dimension
`3q^{±1}` (which is again the plain split). -/

/-- The plain per-dimension split (cleared by `3`) of equal traces is zero. -/
theorem plainSplit_zero (t : R) : t - t = 0 := sub_self t

/-- With equal traces `t`, the cleared per-state difference is `(w_n − w_p)·t`. -/
theorem perState_equal_traces (wn wp t : R) : perStateCleared wn wp t t = (wn - wp) * t := by
  unfold perStateCleared; ring

/-- **The ruled functional is not the zero split.** Over a domain, with equal traces
`t ≠ 0` and distinct pivotal weights, the per-state difference is non-zero. -/
theorem perState_ne_zero [IsDomain R] {wn wp t : R} (hw : wn ≠ wp) (ht : t ≠ 0) :
    perStateCleared wn wp t t ≠ 0 := by
  rw [perState_equal_traces]
  exact mul_ne_zero (sub_ne_zero.mpr hw) ht

end QOU.Nuclear.SectorStateNormalisation
