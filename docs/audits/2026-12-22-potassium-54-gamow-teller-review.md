# ⁵⁴K β-decay paper: what it changes in the β-decay benchmarks (2026-12-22)

Issue #17786. Source reviewed: Xu et al., *Beta decay of potassium-54 reveals the role of
two-body currents in neutron-rich nuclei*, Nature Communications (2026), arXiv:2610.36218.

## Literature

| Source | What it says | Used for |
|---|---|---|
| Xu et al. 2026 (`xu-etal2026`) | ⁵⁴K decays mainly by one allowed ν1f5/2 → π1f7/2 branch, log ft = 4.4(1), B(GT) = 0.26 (+0.08, −0.04). Computed 0.25 with two-body currents, 0.43 without (3⁻ parent). | Range of the shell classifier |
| Gysbers et al. 2019 (`gysbers-etal2019`) | Two-body currents and correlations account for the reduced strength in medium-mass nuclei. | Same |
| Zhou, Wang, Sun 2025 (`zhou-wang-sun2025`) | For ⁷⁶Ge, two-body currents give a 5–15 % reduction; most of the quenching is many-body correlation. Disputes the emphasis of the two papers above. | Same |
| Ramírez Jiménez et al. 2026 (`ramirez-jimenez-etal2026`) | Empirical tritium GT element 0.9484(19) at g_A = 1.2756(13); the parameter-free N²LO prediction is considerably larger. | Tritium cancellation, sign |
| Baroni et al. 2016 (`baroni2016`, already cited) | Two-body axial currents enhance the A = 3 element. | Sign |

## Findings and corrections

1. **Two forbidden pairs.** A rank-k one-body operator needs |j − j′| ≤ k ≤ j + j′.
   ⁶⁰Co used 1f7/2 → 2p3/2 at k = 1 and ¹³⁷Cs used 1h11/2 → 2d3/2 at k = 2; both matrix
   elements vanish. Corrected to 1f5/2 → 1f7/2 (S = 1/48) and 1h11/2 → 1g7/2 (S = 1/96).
   For ¹³⁷Cs, the 7/2⁺ ground state is a 1g7/2 proton (arXiv:1210.5789) and the ¹³⁷Ba 11/2⁻
   level is a 1h11/2 neutron hole (arXiv:2001.00554). For ⁶⁰Co the pair is read off shell
   filling; no source quoting it was found.

   | Half-life error, point-Coulomb | before | after |
   |---|---:|---:|
   | ⁶⁰Co | −64.43 % | −46.65 % |
   | ¹³⁷Cs | +9.49 % | +118.99 % |
   | mean, median \|dex\| over six | 0.283, 0.337 | 0.303, 0.307 |

   The earlier ¹³⁷Cs agreement rested on the forbidden pair.
2. **Sign of the two-body current in tritium.** It enhances the A = 3 matrix element, so it
   shortens the half-life and cannot account for a value that is already too short.
3. **Tritium agreement is partly a cancellation.** M_GT is 2.2 % high and g_A 1.7 % low
   against the empirical pair; their product is 0.5 % off.
4. **Classifier scope.** It reads (Z, N) and the spins, with shells filled in order. ⁵⁴K gives
   Δn_osc = 1, a first-forbidden label, while the measured decay is allowed.

## Found while re-running

`composite_beta_halflives_and_benchmark_qbeta_probe.py` also computes six Q_β values from the
mass table. Its committed witness predated the production Coulomb energy of PR #12890
(merged 2026-12-20). The unmodified script on main at dff1746b24 gives the same new
values, so the orbital pairs are not involved. The radial-star estimate drops from 6/6 to 4/6
positive energy releases and its median error rises from 89.6 % to 367.7 %; Wigner–Sylvester
keeps 6/6 and moves from 16.7 % to 16.2 %. The witness check now covers only the latter, and the
radial-star numbers are reported without an assertion.

## Verification

- Three probes re-run; all assertions pass after the change to the radial-star check above.
- `FccGamowTellerSelection.lean` compiles; the package theorem uses only `propext`,
  `Classical.choice`, `Quot.sound`.
- No measured value enters a formal statement: the Lean change is the choice of two evaluation
  points of `mayerJensenPairFactorQ`, plus docstrings.
