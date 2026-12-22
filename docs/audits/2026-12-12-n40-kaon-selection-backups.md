# N40 kaon selection: the backup routes (2026-12-12)

Bean `qou-mk34` (stays open). Preregistered before running:
[`computations/eightfold_way/kaon_backups/PREREGISTRATION.md`](../../computations/eightfold_way/kaon_backups/PREREGISTRATION.md).
Probe and output: `computations/eightfold_way/kaon_backups/kaon_selection_backups_probe.py` and `.out.txt`
(exact sympy, no floats, `python3 -I`). The question is why `m_K²/m_π² = [3]_q[4]_q` (12 at `q = 1`).
`def:mass-identity` is unchanged, nothing is wired, and the target `[3][4]` was only the final comparison.
Owner rule (2026-12-06): after the chosen option, run the other options and report each.

## Literature

`m_K²/m_π² = (1 + m_s/m̂)/2` is leading-order chiral perturbation theory (Gell-Mann, Oakes, Renner 1968;
Weinberg 1977; Okubo 1962), so deriving the ratio from braid data would also remove that import.
Cited from memory, not re-read here. In the corpus: `gavrilik2001` (no kaon-to-pion ratio) and the earlier
audits [round 2](2026-12-05-mk-mpi-strand-words-round-2.md), [fusion and GMOR](2026-12-05-mk-mpi-fusion-and-gmor-routes.md),
[twelve-dim channels](2026-11-27-mk-mpi-twelve-dim-channels.md).

## Option 1, a mass functional beyond the trace: Negative (a), scope-limited

New functional on the clasp family `β(n₁,n₂) = σ₁^{n₁}σ₂^{−n₂}σ₁σ₂⁻¹`: the energy `U = −q d/dq log T_D`
at `q = 1`, with `T_D = [4]χ_(3) + [2]χ_(2,1)` on the convention-D trace of `H₃(q)` (the 2-dimensional
irrep is the Burau form, braid and Hecke relations checked exactly in the probe).

- `T_D(1) = 2` for both owner words, `U(3,3) = 0`, `U(3,5) = 4`. The pion energy is zero, so the ratio is
  undefined and no form of it (square, inverse) is 12. Test A fails.
- Over all 49 family words (2401 ordered pairs) exactly 8 pairs give a ratio of 12, for example
  `((1,7),(2,7))`. Nothing in the corpus singles out any of them, so this is a selection of a word pair
  that reproduces 12, which the no-fitting ruling counts as a fit.
- Scope: this excludes the energy functional on the owner's pair; it does not exclude all non-trace
  functionals.

## Option 2, rank-3 generation factor (Conditional candidate): Negative (a), does not select

Search space: 56 irreps of `U_q(sl₂)×U_q(sl₃)_col×U_q(sl₃)_gen` with cost `a+b₁+b₂+c₁+c₂ ≤ 3`
(3136 ordered pairs).

- **Test C.** The generation-tag rule (kaon channel = pion channel ⊗ G) gives `dim_q G = [3]`, not `[3][4]`.
  Fails. The factor `[4]` is not supplied by G.
- **Test D.** Exactly 8 of 3136 ordered pairs have `dim_q X / dim_q Y = [3][4]` identically, for example
  `(3̄_col ⊗ 8_gen) / V₂` and `V₂ ⊗ Sym²(3_gen) / 𝟙`. They are not related to a kaon and a pion by any rule
  in the corpus, so adding G enlarges the family and the pair is again chosen.
- **Test E.** The factor `[4]` does occur in the search space, in octet-type isotypes (`dim_q 8 = [2][4]`),
  13 irreps in all. The preregistration's remark that `[4]` needs sl₂ spin 3/2 was wrong and is corrected
  here. It does not change Tests C and D.
- Verdict: the datum would feed CKM and PMNS and adds an axiom datum, and it does not select the
  kaon ratio. Not adopted, not wired.

## Option 3, keep Selected

This is the standing status after Options 1 and 2. The N40 row stays **Selected**; GMOR is a named import
(chiral perturbation theory); `[3]_q[4]_q` is one point of the family `m² = a + bY + c(I(I+1) − Y²/4)` fixed
by the spurion ratio, equivalent to `m_s/m̂ = 2[3][4] − 1`. Spend effort on colour (E1) and generations (E5).

## Summary

| Option | Result | Label |
|---|---|---|
| 1 non-trace (energy functional) | pion value 0, 8 of 2401 word pairs give 12 | Negative (a) |
| 2 rank-3 generation factor | tag rule gives `[3]`; 8 of 3136 pairs give `[3][4]` | Negative (a), no selection |
| 3 keep Selected | row unchanged, GMOR flagged | Reading |

Open: derive the multiplicity 12 (or `[3][4]` directly), or `m_s/m̂`, from a definition of K and π.
