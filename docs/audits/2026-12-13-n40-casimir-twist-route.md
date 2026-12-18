# N40 kaon selection and the sl₃ Casimir/twist route (2026-12-13)

Bean `qou-mk34` (stays open). Preregistered: `computations/eightfold_way/kaon_casimir/PREREGISTRATION.md`; probe and output beside it
(exact `Fraction`, `python3 -I`). Backup after PRs 13898 and 13935. `def:mass-identity` unchanged, nothing wired; `[3][4]` (12 at `q = 1`) was only the final comparison.
Literature: Gell-Mann–Okubo mass formulas are Casimir differences within one octet (Okubo 1962, cited from memory).

## Result: Negative (a), selection hazard 96 of 28900

- **C1 (ratios of 3C):** over sl₃ irreps with `b₁+b₂ ≤ 4` (14 irreps), no ratio of Casimirs equals 12 (0 of 196).
- **C1 (ratios of Casimir differences, Gell-Mann–Okubo style):** 96 of 28900 ordered difference pairs equal 12. They are chosen quadruples of irreps with no link to a kaon and a pion, so this is a selection by search, not a derivation.
- **C2:** the twist `q^{C(X)−C(Y)}` is a `q`-monomial, never `[3][4]` (three or more terms), so the quantum twist cannot carry the ratio.
- **C3 (combined sl₂×sl₃ Casimir, cost ≤ 3):** no ratio of 12 (0 of 256).
Row stays **Selected**; GMOR remains the named import. Scope (a): this excludes Casimir ratios and the twist, not other `sl₃`-side data.
