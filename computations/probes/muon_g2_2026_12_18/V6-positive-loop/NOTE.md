# V6: the one-cup sign under Carl's convention δ = q + q⁻¹ (tap 23:21Z Dec 18, card cmsg_01CLiYvjTLE97k3bqmy2GDQMYYFwCFxy5F6XQAvLppCdJa)

- **Per-cup candidate refuted.** Its sign is the sign of −δ, so under δ > 0 it gives −[2].
- **Every readout tested is negative.** The braid relation forces b = −1 or b = −q² (with a = q),
  and the letter sum of V is −δ in both cases (`cup_sum_eq_neg_d`, which holds for any convention).
  Exact sympy (`positive_loop_scan.py`):

  | readout | magnetic | magnetic − electric |
  |---|---|---|
  | Markov | −1 | −1/2 |
  | spin-½ block | −2 | −1 |
  | per cup | −2 | −1 |

  The q → 1 values are the same for both b.
- **General statement.** With δ > 0, any readout functional r has first-order coefficient
  −δ·r(e)/r(tree). So the sign is −sign(r(e)/r(tree)). Every positive trace, and the per-cup
  coefficient, has r(e) ≥ 0, so all of them give a negative value.
- **What would fix the sign** (a condition, not a choice): a readout that counts a cup with weight
  −1 relative to the tree, that is, a graded readout in which a cup carries a fermion sign. Under
  δ > 0 the loop is bosonic, so that sign would need its own stated rule. No such rule is derived.
  Electric subtraction (a Ward-type normalisation) does not flip it. Measured values were not used
  to choose anything.
