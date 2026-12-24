/-
Route 2 of the charm/strange gap (2026-12-18). Ring arithmetic only; no measured value.
-/
import Mathlib.Tactic

/-!
# Separate up-type words: when the flavour array has a non-vanishing minor

Flavour mass array `M (k, +) = mU k * wp`, `M (k, −) = mD k * wm` for generations `k`, where `mU`, `mD`
are the word parts of the up- and down-type words and `wp`, `wm` the Cartan weight parts.

**Human statements.**

* `minor_eq_zero_of_shared_words` (converse direction of the charm lemma): if up and down words have equal
  word parts, every 2×2 minor `M(k,+) M(j,−) − M(j,+) M(k,−)` vanishes.
* `minor_eq_zero_of_generation_blind_factor`: the same if the up word part is a generation-independent multiple
  `c · mD k` of the down word part (e.g. any up/down distinction that does not see the generation).
* `minor_stabilised`: if each word is a common core `A k` times a stabilisation factor (`su k` for up, `sd k`
  for down), the minor is `A j A k wp wm (su k sd j − su j sd k)`: the cores drop out.
* `minor_23_eq_zero_of_equal_signs`: so if generations 2 and 3 carry the same stabilisation factors
  (muon and tau are both negative stabilisations in the corpus), the (2,3) minor vanishes: t/b = c/s.
* `markov_square_difference`: with the Markov parameters `zp (q²+1) = q³` and `zm q (q²+1) = 1`
  (the traces of `σ` and `σ⁻¹`), `q² (q²+1)² (zp² − zm²) = q⁸ − 1`. So the complementary-stabilisation
  (1,2) minor is nonzero exactly when `q⁸ ≠ 1` (in a domain with `q`, `q²+1`, the cores and weights nonzero).
-/

namespace QOU.StandardModel.UpWordHolonomy

variable {R : Type*} [CommRing R]

/-- The 2×2 minor of the flavour array on generations `j`, `k`. -/
def minor {n : ℕ} (mU mD : Fin n → R) (wp wm : R) (j k : Fin n) : R :=
  (mU k * wp) * (mD j * wm) - (mU j * wp) * (mD k * wm)

/-- **Shared words collapse.** If up and down words have equal word parts, every 2×2 minor
`M(k,+) M(j,−) − M(j,+) M(k,−)` vanishes (converse direction of the charm lemma). -/
theorem minor_eq_zero_of_shared_words {n : ℕ} (m : Fin n → R) (wp wm : R) (j k : Fin n) :
    minor m m wp wm j k = 0 := by
  unfold minor; ring

/-- **Generation-blind up/down distinction collapses.** If the up word part is a
generation-independent multiple `c · mD k` of the down word part, every minor vanishes. -/
theorem minor_eq_zero_of_generation_blind_factor {n : ℕ} (mD : Fin n → R) (c wp wm : R)
    (j k : Fin n) : minor (fun i => c * mD i) mD wp wm j k = 0 := by
  unfold minor; ring

/-- **Cores drop out.** If each word is a common core `A k` times a stabilisation factor
(`su k` for up, `sd k` for down), the minor is `A j A k wp wm (su k sd j − su j sd k)`. -/
theorem minor_stabilised {n : ℕ} (A su sd : Fin n → R) (wp wm : R) (j k : Fin n) :
    minor (fun i => A i * su i) (fun i => A i * sd i) wp wm j k
      = A j * A k * wp * wm * (su k * sd j - su j * sd k) := by
  unfold minor; ring

/-- **Equal stabilisations on generations 2 and 3 tie top to charm.** If generations 2 and 3
(indices 1, 2) carry the same stabilisation factors, their minor vanishes: `t/b = c/s`. -/
theorem minor_23_eq_zero_of_equal_signs (A su sd : Fin 3 → R) (wp wm : R)
    (hu : su 1 = su 2) (hd : sd 1 = sd 2) :
    minor (fun i => A i * su i) (fun i => A i * sd i) wp wm 1 2 = 0 := by
  rw [minor_stabilised, hu, hd]; ring

/-- Complementary stabilisation (candidate C2): up factors `(zm, zp, zp)`, down factors `(zp, zm, zm)`.
The (1,2) minor (generations 0 and 1 here) is `A₀ A₁ wp wm (zp² − zm²)`. -/
theorem minor_12_complementary (A : Fin 3 → R) (zp zm wp wm : R) :
    minor (fun i => A i * (![zm, zp, zp] : Fin 3 → R) i) (fun i => A i * (![zp, zm, zm] : Fin 3 → R) i)
      wp wm 0 1 = A 0 * A 1 * wp * wm * (zp ^ 2 - zm ^ 2) := by
  have u0 : (![zm, zp, zp] : Fin 3 → R) 0 = zm := rfl
  have u1 : (![zm, zp, zp] : Fin 3 → R) 1 = zp := rfl
  have d0 : (![zp, zm, zm] : Fin 3 → R) 0 = zp := rfl
  have d1 : (![zp, zm, zm] : Fin 3 → R) 1 = zm := rfl
  simp only [minor, u0, u1, d0, d1]
  ring

/-- **Markov square difference.** With the Markov parameters `zp (q²+1) = q³` and
`zm q (q²+1) = 1` (traces of `σ` and `σ⁻¹`), `q² (q²+1)² (zp² − zm²) = q⁸ − 1`. -/
theorem markov_square_difference (q zp zm : R) (hp : zp * (q ^ 2 + 1) = q ^ 3)
    (hm : zm * q * (q ^ 2 + 1) = 1) :
    q ^ 2 * (q ^ 2 + 1) ^ 2 * (zp ^ 2 - zm ^ 2) = q ^ 8 - 1 := by
  linear_combination (q ^ 2 * (zp * (q ^ 2 + 1) + q ^ 3)) * hp - (zm * q * (q ^ 2 + 1) + 1) * hm

/-- The two Markov parameters differ by the Hecke step: `zp − zm = q − q⁻¹`, written cleared:
`q (zp − zm) = q² − 1`. -/
theorem markov_hecke_step (q zp zm : R) (hp : zp * (q ^ 2 + 1) = q ^ 3)
    (hm : zm * q * (q ^ 2 + 1) = 1) (hu : IsUnit (q ^ 2 + 1)) :
    q * (zp - zm) = q ^ 2 - 1 := by
  apply hu.mul_left_cancel
  linear_combination q * hp - hm

end QOU.StandardModel.UpWordHolonomy
