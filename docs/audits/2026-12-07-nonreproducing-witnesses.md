# Probe witnesses that no longer reproduced on main (2026-12-07)

Stability milestone `qou-5vkl`, bean `qou-37kk`, issue #12961. Nothing is wired, no production code changes, no content
block changes. For each witness the producer was re-run twice: on main (9c4af644b5) and on the tree of the commit that
last wrote the witness (`git archive <commit> computations tools/qou-substrate tools/pyhecke`). The second run tells a
producer defect (does not reproduce at its own commit) from an upstream change (reproduces at its own commit, moves on main).

## Summary

| witness | at its own commit | on main | cause | done |
|---|---|---|---|---|
| `probes/edge_share_triangle_count/capped-share` | byte-identical (470aaaa75c) | U column moves | mirror labelling, see §1 | regenerated |
| `probes/vertex_variants_impact/variants_impact` | byte-identical (58146c6a99) | `m_symbolic` columns move | mass table regenerated 2026-12-07 (8c523c6ef2, 5e017024a3) | regenerated, `.out.txt` too |
| `probes/inter_alpha_dirac_split/singlet-handedness` | identical with argument `12` | a plain run stops at m = 4 | written with `MAXM = 12`, default was 8 | default set to 12; plain run byte-identical |
| `probes/isospin_bond_classes/isospin-bond-classes` | NOT identical at 8cbe1db68b; identical at its first commit 42e5863686 | Pauli rows and `need` move | the 91a7000ebc float64 regeneration ran on a stale base; then the Pauli ladder (e039af1c) and corpus Coulomb inputs moved | regenerated, see §2 |
| `probes/one_density_three_radii/one-density-three-radii` | byte-identical (1090111831) | variants silently stale | `parts/*.json` cache is not keyed on its inputs, see §3 | parts keyed on inputs; regenerated; all 7 verdicts unchanged |
| `probes/odd_odd_nz_wire/score` | byte-identical on the pre-wiring tree 2a7eb6415f | F1 / W2 flip | baseline is the mass table #12717 itself rewired, see §4 | guard added; `score.json` kept |
| `deltalambda/carrier-saturation-mechanism` (`qou-37kk`) | — | reproduces; 10/10 assertions pass | settled by the 80-dps proton-pin upgrade 4d79fe902e, which re-anchored the probe and its assertions | bean completed |
| `dilog-archimedean-partB` (named in `qou-37kk`) | — | reproduces; 7/7 pass | only the printed digit count differs with the mpmath version | nothing |
| `probes/pairing_strand_scale/bcs` | — | no live producer | `bcs_probe.py` retired to fsh-guts (owner card 2026-12-07 01:30Z: no numeric root solver) | witness retired beside its producer to `fsh-guts/retired-probes/pairing_strand_scale/` with `scripts/retire-to-fsh-guts.sh` (the q0-anchor refill ratchet exempts only fsh-guts and `_deprecated` paths) |

## 1. capped-share: `strong_contact_budget_mev` and `evaluate()` now label proton-rich nuclei differently

#12717 (8c523c6ef2, kept by 5e017024a3) made `TetrahedralSimplicialEvaluator.strong_contact_budget_mev` place
min(Z, N) protons on the `p_pref` sites (mirror rule, Conditional on `StrongChargeSymmetric`). `evaluate()` still places
Z. The production mass table reads `strong_contact_budget_mev` (`mass_table_comprehensive.py`). The capped probe's U
column reads `strong_contact_budget_mev(Z, N, bond_share=0)` and its K column reads `evaluate()["b_strong_MeV"]` minus
the probe's own Z-labelled edge caps. At 470aaaa75c U = K on every row (that identity is the probe's "the miss is the
share, not the decomposition"). On main U differs from K on exactly 88 of 281 rows, all with Z > N; N >= Z rows are
unchanged. The decomposition result still holds for N >= Z; for proton-rich rows the two paths now disagree by design
of the mirror rule. The docstring of `strong_contact_budget_mev` ("same placement ... as `evaluate`") is now false for
Z > N. Recorded, not changed: changing either path is a production change.

## 2. isospin-bond-classes

Unchanged on main: the four bond-class fits (production a = 1.59, exchangeable a = 4.14, pn edges only, and the local
search). Moved: every row that adds the Pauli ladder (production + Pauli a 9.2 -> 12.75; exchangeable + Pauli 11.74 ->
15.3; Pauli only 7.61 -> 11.16), the `need` column (a 14.08 -> 13.92) and the beta-minus Q scores. The bond-class
conclusion of `docs/audits/2026-12-05-isospin-bond-classes.md` (production step Wigner-like, exchangeable a_bond about
4.1 MeV) stands; its Pauli-row numbers are those of the 2026-12-05 ladder.

## 3. one-density-three-radii: stale cached parts

`one_density_probe.py` with no argument reads any `parts/<variant>.json` that exists and computes only the rest. The
parts are not keyed on their inputs (mass table, binding table, shell term), so after the 2026-12-07 mass-table change a
plain run mixed stale variants with a fresh diagnostic. Each part now carries `_inputs_key`, a hash of the three input
witnesses' payloads (provenance stamps excluded) and of the code it runs (shell term, Coulomb, Pauli ladder, the
producer), and a plain run recomputes any part whose key does not match.

All six variants were recomputed on main. Every preregistered prediction keeps its verdict (P1, P2 true; P3 to P7
false). The binding means fall by about 0.26 points with the 2026-12-07 mass table (V0 6.107 -> 5.843 %, V4 16.84 ->
16.58 %, V5 16.16 -> 15.92 %); the mirror medians do not move. The conclusion of the 1090111831 audit (one density fits
the mirror pairs, the binding mean gets much worse) stands.

## 4. odd_odd_nz_wire/score: a decision record that cannot be re-run after its own wiring

`score_probe.py` scores F1 with "before" = the committed mass table and "after" = proton-rich rows relabelled by
min(Z, N). #12717 wired F1 in the same commit. On any later tree "before" is already wired and the evaluator labels by
min(Z, N) for both arguments, so before = after and W2 (a strict inequality) reads false. On the pre-wiring tree
2a7eb6415f the probe reproduces `score.json` byte for byte (F1 wired: W1 and W2 true). `score.json` is kept as that
record; the producer now says where it reproduces and exits without writing when F1 is already wired.

## How to reproduce

    export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1   # numpy eigvalsh in the shell term oversubscribes otherwise
    export PYTHONPATH=computations:computations/substrate:tools/qou-substrate/python:tools/pyhecke/python
    git archive <commit> computations tools/qou-substrate tools/pyhecke | tar -x -C /tmp/old/<commit>

With `OMP_NUM_THREADS` unset, several producers that call the shell term in parallel ran over 30 times slower
(`score_probe.py`: 65 min unfinished against 5 min with one thread).
