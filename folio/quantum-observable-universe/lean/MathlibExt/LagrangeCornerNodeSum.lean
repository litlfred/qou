import MathlibExt.LagrangeCoeffSum

/-!
# QOU.Mathlib.LagrangeCornerNodeSum — the corner node sum

A third member of the `LagrangeCoeffSum` family. Where `sum_prod_qratio` weights each node by `1`
and `sum_prod_qratio_weighted` weights it by the seminormal entry `Q·v_i/(Q·v_i − v_b)`, this one
weights it by `(Q − 1)·v_b/(Q·v_i − v_b)`, and the sum is `1`:

    ∑_{i ∈ s} (∏_{j ≠ i} (Q·v_i − v_j)/(v_i − v_j)) · (Q − 1)·v_b/(Q·v_i − v_b)  =  1

This is the node-coordinate form of the **Pieri corner identity** — the one identity the Macdonald
hook telescope's Pieri step `(P)` reduces to. In the intended instantiation `v_i = Q^{β_i}` for the
β-numbers of a partition padded with one empty row, so the padded row contributes the node
`v_b = Q^0 = 1`, and `i` ranges over the rows admitting a box.

## Why it holds

`Q·v_i/(Q·v_i − v_b) = 1 + v_b/(Q·v_i − v_b)`, so the corner sum is `Q − 1` times the difference of
the two earlier sums, `Q^n/(Q − 1)` and `[n]_Q = (Q^n − 1)/(Q − 1)`. That difference is
`1/(Q − 1)`, which is why the right-hand side is `1` for every `Q`.

## The numerator needs the node `v_b`

With numerator `Q − 1` alone the sum is `1/v_b`, so the constant-numerator form is right exactly
when `v_b = 1`. The node at `1` is the addable corner in the new bottom row, so the identity is
about shapes that may grow a row: dropping that corner from the sum breaks it.

## Base ring (§7c)

Any commutative ring in which the node differences, the nodes, `Q`, `Q − 1` and `Q·v_i − v_b`
(`i ≠ b`) are units. No ordering, no `ℝ`, nothing archimedean.
-/

namespace LagrangeCornerNodeSum
open _root_.LagrangeCoeffSum

open Finset

variable {R : Type*} [CommRing R] {ι : Type*} [DecidableEq ι]

/-- **The corner node sum**, for a distinguished node `b`:

`∑_{i ∈ s} (∏_{j≠i} (Q·v_i − v_j)/(v_i − v_j)) · (Q − 1)·v_b/(Q·v_i − v_b) = 1`.

**`hne` is not decoration**, exactly as in `sum_prod_qratio_weighted_ring`: without it a term is
`0/0`, since `Q·v_i = v_b` kills the ratio's `j = b` numerator factor and the weight's denominator
at once. In the instantiation `v_i = Q^{β_i}` it is discharged by addability — `β_b = β_i + 1` is
precisely what it means for row `i` *not* to admit a box. -/
theorem sum_prod_qratio_corner {s : Finset ι} {v : ι → R}
    (hv : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → IsUnit (v i - v j)) (hv0 : ∀ i ∈ s, IsUnit (v i))
    {Q : R} (hQ : IsUnit Q) (hQ1 : IsUnit (Q - 1)) {b : ι} (hb : b ∈ s)
    (hne : ∀ i ∈ s, i ≠ b → IsUnit (Q * v i - v b)) :
    (∑ i ∈ s, (∏ j ∈ s.erase i, (Q * v i - v j)) * Ring.inverse (∏ j ∈ s.erase i, (v i - v j))
        * ((Q - 1) * v b * Ring.inverse (Q * v i - v b))) = 1 := by
  have hu : ∀ i ∈ s, (Q * v i - v b) * Ring.inverse (Q * v i - v b) = 1 := by
    intro i hi
    refine Ring.mul_inverse_cancel _ ?_
    rcases eq_or_ne i b with rfl | hib
    · rw [show Q * v i - v i = (Q - 1) * v i by ring]
      exact hQ1.mul (hv0 i hi)
    · exact hne i hi hib
  have hsplit : ∀ i ∈ s,
      (∏ j ∈ s.erase i, (Q * v i - v j)) * Ring.inverse (∏ j ∈ s.erase i, (v i - v j))
          * ((Q - 1) * v b * Ring.inverse (Q * v i - v b))
        = (Q - 1) * ((∏ j ∈ s.erase i, (Q * v i - v j))
              * Ring.inverse (∏ j ∈ s.erase i, (v i - v j))
              * (Q * v i * Ring.inverse (Q * v i - v b)))
          - (Q - 1) * ((∏ j ∈ s.erase i, (Q * v i - v j))
              * Ring.inverse (∏ j ∈ s.erase i, (v i - v j))) := fun i hi => by
    linear_combination (-(Q - 1) * ((∏ j ∈ s.erase i, (Q * v i - v j))
      * Ring.inverse (∏ j ∈ s.erase i, (v i - v j)))) * hu i hi
  rw [Finset.sum_congr rfl hsplit, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum,
    sum_prod_qratio_weighted_ring hv hv0 hQ hQ1 hb hne, sum_prod_qratio_ring hv hv0 hQ hQ1,
    sub_one_mul_geom_sum_ring]
  linear_combination Q ^ s.card * Ring.mul_inverse_cancel _ hQ1

/-- **The corner identity, for any weight family whose box-addition ratio is the corner
`q`-ratio.**

If `w i` — the weight attached to the corner in row `i` — is the corner `q`-ratio at node `i`,
then `∑_i w i = 1`. This is the form in which `sum_prod_qratio_corner` delivers the Pieri step,
and it is the exact analogue of `sum_eq_bracket_mul_of_qratio_scaling` for the branching sum.

`hw` is a genuine sub-hypothesis and not a restatement of the conclusion: it says that adding a
box in row `i` multiplies the weight by the node ratio, which is the `q`-analogue of the
Frame–Robinson–Thrall hook identity in node coordinates and is **not** proved here. Establishing
it is what still stands between this and the general Pieri step (P); the same input is what
`sum_eq_bracket_mul_of_qratio_scaling` names as its own remaining gap. Measured — over 13 shapes
at three padding lengths, `computations/pieri_corner_node_identity_probe.py` fact 2 — the
identity it needs is

    ∏_{c ∈ λ} (1 − q^{h(c)})  =  ∏_i (q;q)_{β_i} / ∏_{j<l} (1 − q^{β_j − β_l}),

whose classical shadow `prodHooks_mul_betaProdGap` is already proved on the list layer. -/
theorem sum_eq_one_of_corner_ratio_scaling {s : Finset ι} {v : ι → R}
    (hv : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → IsUnit (v i - v j)) (hv0 : ∀ i ∈ s, IsUnit (v i))
    {Q : R} (hQ : IsUnit Q) (hQ1 : IsUnit (Q - 1)) {b : ι} (hb : b ∈ s)
    (hne : ∀ i ∈ s, i ≠ b → IsUnit (Q * v i - v b)) (w : ι → R)
    (hw : ∀ i ∈ s, w i = (∏ j ∈ s.erase i, (Q * v i - v j))
        * Ring.inverse (∏ j ∈ s.erase i, (v i - v j))
        * ((Q - 1) * v b * Ring.inverse (Q * v i - v b))) :
    ∑ i ∈ s, w i = 1 := by
  rw [Finset.sum_congr rfl hw]
  exact sum_prod_qratio_corner hv hv0 hQ hQ1 hb hne

end LagrangeCornerNodeSum
