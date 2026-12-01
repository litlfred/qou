import QOU.StandardModel.KoideQVersion

/-!
# Koide's Q depends only on the dimension assigned to V₁ (F3e, fibre-functor test)

Front F3e (epic `qou-mfx2`). Lead task from the owner's "push the states viewpoint up and downstream,
categorically": is the Koide generation weight the dimension state of the paper's fibre functor
`τ : C → Vect_k` (`ex:terminal-morphism-brings`), and does that give Q = 2/3?

A dimension state `d` that is multiplicative on `Rep U_q(sl₂)` gives the Schur–Weyl sectors of
`V₁^⊗3 = V_{3/2} ⊕ 2·V_{1/2}` the weights `w_s = d(V_{3/2}) = d³ − 2d` and `w_m = 2·d(V_{1/2}) = 2d`
(`d³ = d(V_{3/2}) + 2d` from the fusion rule). Then (`koide_from_dimension`)

    Q = d² / (3 (d² − 2)),

and `Q = 2/3 ⇔ d² = 4` (`koide_two_thirds_iff`). The three states:
* the fibre functor `τ` with `dim τ(V_{1/2}) = 2` (`prop:spin-labels`): `Q = 2/3` (`koide_fibre_two`);
* the pivotal (quantum) dimension `d = [2]_q`: the cleared weights are `q³(d³ − 2d) = (q² + 1)(q⁴ + 1)` and
  `q³ · 2d = 2q²(q² + 1)`, the corpus `K₈(q)` weights (`pivotal_weights_from_dimension`), i.e. the q-Koide of
  `KoideQVersion.koide_pivotal`;
* a fibre functor with `dim τ(V_{1/2}) = n` (Bichon / Etingof–Ostrik; exists for every `n ≥ 2`):
  `Q = n²/(3(n² − 2))`, equal to `2/3` only for `n = 2`.

No `sorry`, no axiom.
-/

namespace QOU.StandardModel.KoideFibreDimension

open QOU.StandardModel.KoideIdempotentRankProtectionAndWhiteheadBridge
open QOU.StandardModel.KoideQVersion

variable {K : Type*} [Field K]

/-- **Koide from the dimension of `V₁`.** Weights `(d³ − 2d, 2d)` give `Q = d²/(3(d² − 2))`. -/
theorem koide_from_dimension {u : Fin 3 → K} (d : K) (hd : d ≠ 0) (hd2 : d ^ 2 - 2 ≠ 0)
    (hS : u 0 + u 1 + u 2 ≠ 0) (h3 : (3 : K) ≠ 0)
    (h : normSq3 (threeDoubletVec u) * (d ^ 3 - 2 * d) = normSq3 (threeSingletVec u) * (2 * d)) :
    normSq3 u / (u 0 + u 1 + u 2) ^ 2 = d ^ 2 / (3 * (d ^ 2 - 2)) := by
  have hws : d ^ 3 - 2 * d ≠ 0 := by
    have : d ^ 3 - 2 * d = d * (d ^ 2 - 2) := by ring
    rw [this]; exact mul_ne_zero hd hd2
  rw [koide_Q hws hS h3 h, div_eq_div_iff (mul_ne_zero h3 hws) (mul_ne_zero h3 hd2)]
  ring

/-- **2/3 exactly when `d² = 4`.** -/
theorem koide_two_thirds_iff (d : K) (hd2 : d ^ 2 - 2 ≠ 0) (h3 : (3 : K) ≠ 0) :
    d ^ 2 / (3 * (d ^ 2 - 2)) = 2 / 3 ↔ d ^ 2 = 4 := by
  rw [div_eq_div_iff (mul_ne_zero h3 hd2) h3]
  constructor
  · intro h
    have : (3 : K) * (d ^ 2 - 4) = 0 := by linear_combination -h
    rcases mul_eq_zero.mp this with h0 | h0
    · exact absurd h0 h3
    · linear_combination h0
  · intro h; linear_combination -3 * h

/-- **The paper's fibre functor (`dim τ(V_{1/2}) = 2`) gives `Q = 2/3`.** -/
theorem koide_fibre_two {u : Fin 3 → K} (hS : u 0 + u 1 + u 2 ≠ 0) (h3 : (3 : K) ≠ 0)
    (h2 : (2 : K) ≠ 0)
    (h : normSq3 (threeDoubletVec u) * ((2 : K) ^ 3 - 2 * 2) =
      normSq3 (threeSingletVec u) * (2 * 2)) :
    normSq3 u / (u 0 + u 1 + u 2) ^ 2 = 2 / 3 := by
  have hd2 : (2 : K) ^ 2 - 2 ≠ 0 := by
    have : (2 : K) ^ 2 - 2 = 2 := by ring
    rw [this]; exact h2
  rw [koide_from_dimension 2 h2 hd2 hS h3 h]
  exact (koide_two_thirds_iff 2 hd2 h3).mpr (by ring)

/-- **The pivotal dimension `d = [2]_q` reproduces the corpus `K₈(q)` weights** (cleared by `q³`). -/
theorem pivotal_weights_from_dimension (q : K) (hq : q ≠ 0) :
    q ^ 3 * ((q + q⁻¹) ^ 3 - 2 * (q + q⁻¹)) = q ^ 6 + q ^ 4 + q ^ 2 + 1 ∧
      q ^ 3 * (2 * (q + q⁻¹)) = 2 * q ^ 2 * (q ^ 2 + 1) := by
  constructor <;> field_simp <;> ring_nf

end QOU.StandardModel.KoideFibreDimension
