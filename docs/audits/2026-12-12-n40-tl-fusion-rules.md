# N40 kaon selection and the Temperley-Lieb fusion rules (2026-12-12)

Bean `qou-mk34` (stays open). Preregistered before running:
[`PREREGISTRATION.md`](../../computations/eightfold_way/kaon_tl_fusion/PREREGISTRATION.md); probe and output beside it
(exact sympy, `python3 -I`). Follows PR 13920 (Conditional `TLRigid`, Pieri step) and PR 13918 (`e² = [2]e`).
`def:mass-identity` unchanged, nothing wired. Target `[3][4]` used only as the final comparison.

## Result: Negative (a), and the selection hazard is unchanged

With `V₁ ⊗ V_k = V_{k+1} ⊕ V_{k−1}`, `dim_q V_k = [k+1]`:

- **T1.** No single irrep has `dim_q = [3][4]` (none for `k < 40`). Consistent with the earlier `[12] ≠ [3][4]` result.
- **T2.** `V₂ ⊗ V₃ = V₁ ⊕ V₃ ⊕ V₅` has total `dim_q [3][4]` (so `[3][4] = [2] + [4] + [6]`), and it is the only
  product among `V_a ⊗ V_b`, `a,b ≤ 6` (36 pairs, two orderings) that does. The pair `(2,3)` is chosen, which is the same
  selection as before, now written as a fusion. Fusion and dimension agree on all 36 products.
- **T3.** Multiplicities in `V₁^{⊗n}` (ballot numbers, `n ≤ 12`): 12 never occurs (for example `n = 7`: 14, 14, 6, 1).
  The TL rank is Catalan (1, 2, 5, 14, 42, ...), also without 12 (T6).
- **T4, T5 (backup).** Ratios of products of two or three factors (1296 and 4096 ordered pairs) give `[3][4]` in 0 cases
  when both sides are nontrivial; the ratio needs a unit denominator, i.e. the pion channel is the unit and the kaon
  is the chosen product `V₂ ⊗ V₃`. No rule in the fusion rings picks that.

Reading: fusion explains the pair `V₂ ⊗ V₃` as the `U_q(sl₂)` content of one coloured twelve-dimensional channel
(already in the twelve-dim channels audit), and says nothing about why the kaon is that product or the pion is the unit.
The row stays **Selected**; GMOR remains the named import. Scope (a): the TL fusion ring excludes a fusion-only derivation,
not an `sl₃`-side one.
