# Cell-level bridge share from tetrahedral membership (issue 12300)

Date 2026-12-06. Follows `2026-12-06-bridge-contact-packing-and-hecke-collapse.md`. Preregistration `computations/probes/bridge_singlet_reduction/PREREGISTRATION_CELL.md` (committed before the run), probe `cell_probe.py`, output `cell_probe.out.txt`, witness `bridge-cell-share.witness.json`. mpmath, `set_compute_dps`, corpus `coulomb_energy_mev`, production shell term, proton pin. Scope (a). Nothing wired.

## Literature first (named from memory)
Markov trace and Ocneanu normalisation (lone edge z_D, PR 12185); facet capacitor (`2026-12-05-facet-capacitor-model.md`, clamped charge gives 1/t); edge-share audits `2026-12-05-edge-share-by-triangle-count.md`, `2026-12-05-lone-edge-share-stokes-walk.md`. Cell-level framing from the owner thread: at A = 8 to 28 no contact is a cut edge, so the intra- versus inter-alpha distinction has to be a cell property.

## Count that motivates a cell rule (no energies)
Edges in no tetrahedron, by A: 8: 7 of 18 (0.39); 12: 11/32; 16: 12/48; 20: 8/63; 28: 0/96; 40: 24/150 (0.16); 80: 24/330; 208: 43/961 (0.045). A bulk FCC edge lies in two tetrahedra, so any rule keyed on t_e = 0 fades with A, but it is a surface effect too (back to 0.16 at A = 40).

## Candidates (t_e = tetrahedra containing the edge)
- L: t_e = 0 gets the lone-edge trace share z_D = 0.6127; others 1/2 (z_D at q = 1).
- C: share = min(1, 1/t_e) (clamped charge; 1/2 at t_e = 2).
Both are corpus readings, not theorems.

## Result (D = B(n alpha) - n B(4He), MeV)
| | 8Be | 12C | 16O | 20Ne | weighted error, 2548 | 4He error |
|---|---|---|---|---|---|---|
| AME | -0.09 | 7.27 | 14.44 | 19.17 | | |
| S0 | 4.39 | 12.88 | 37.03 | 40.72 | 4.56 % | -28.7 % |
| L | 6.07 | 15.54 | 40.17 | 42.68 | 4.08 % | -28.7 % |
| C | 9.60 | 24.69 | 59.80 | 59.13 | 17.87 % | -6.3 % |

Predictions scored. Direction right for both: both raise 8Be. Magnitude wrong for L: I predicted +0.84 MeV and got +1.69 (a factor 2 low; my per-edge estimate used the wrong per-edge energy). I did not state a table prediction for L and it came out better than production (4.08 against 4.56); that was not predicted.
Bar: B3 fails for both (they raise, not lower, few-cluster shares); B4 fails the primary for both (8Be 6.2 and 9.7 MeV above AME; 12C, 16O, 20Ne far over). Verdict negative on the preregistered bar (scope a).

## What it means
1. A bridge treated as a lone contact binds MORE than a bulk edge by the trace-derived value, so the lone-edge picture contradicts the 8Be overbinding: the 8Be sign error cannot come from treating bridges as lone edges.
2. L lowers the 2548-nucleus weighted error 4.56 to 4.08 % while worsening every alpha multiple. That is a diagnostic, not a result: the gain comes from surface edges in medium and heavy nuclei being under-bound at 1/2, not from the alpha class, and one derived-but-unargued trial does not justify wiring (the share z_D at a lone edge is a corpus statement about an isolated pair; whether a surface edge is "lone" is the unproved step). It points the same way as the earlier finding that heavy-A share wants a value near z_D (`2026-12-05-edge-share-by-triangle-count.md`, post hoc uniform s* rising to z_D).
3. So there are two separate defects with opposite signs: alpha multiples want a LOWER bridge share, the table's surface edges want a HIGHER one. No single bridge share fixes both; the distinction must be a cell property that separates alpha-multiple bridges (two K4 clusters facing each other) from surface edges, which none of the tested counts does.

Verification: `python3 -I computations/probes/bridge_singlet_reduction/cell_probe.py` exit 0; `scripts/nonexact-compute-audit.py --check` see PR.
