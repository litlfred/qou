# The asymmetry from a q-Haar average of the edge weight (2026-12-13)

Attack 3 of `docs/audits/2026-12-13-recent-results-vs-accuracy-gaps.md` (#14125). Issue #14127, bean `qou-o16c`.
Preregistration `computations/probes/qhaar_edge_asymmetry/PREREGISTRATION.md` (commit `0860ee2569`, before any run).
Probe, `out.txt`, `result.json` beside it (exact: q₀ read as a rational, exact rationals and certified Arb balls, every test decided on separated cuts, no float64).
Lean `QOU/Nuclear/QHaarChannelSplit.lean` (ring-first, 0 `sorry`, standard axioms only, lean-direct exit 0).

**Verdict: negative.** The q-Haar average does not supply the missing asymmetry. Its size is wrong
(smaller, not larger) and an edge-level average cannot give the A-law at all. Nothing is wired.

## Literature first
The invariant state of a compact quantum group on a representation is the quantum trace, not the
normalised trace: Woronowicz 1987 (F-matrix in the Schur orthogonality of the Haar state);
Klimyk–Schmüdgen 1997 §11.3. The quantum dimension is the sum of K-weights (`OqSU2QuantumDimension.lean`, #14010).
So on two spin-½ nucleons the triplet counts `[3]_q` and the singlet `1`, instead of 3 and 1.

## Results against the predictions

| | prediction | outcome |
|---|---|---|
| P1 | two-nucleon level: κ_W changes by `3([3]+1)/(4[3]) = 1 − λ²/3 + O(λ⁴)`, about −0.36 % | **held**: 0.99641 (−0.359 %), even in λ = ln q₀ (as #13901's even-jet result says) |
| P2 | any per-edge reweighting is a constant independent of A, so the A-law spread of #13724 stays 2.65 | **held** (structural): spread 2.64 > 1.3 bar. Fails by construction |
| P3 | braid-level sector weights move κ_W by less than a factor 2; pass bar ×5 upward | **bar failed, and the "< ×2" sub-prediction was wrong**: κ_W falls by ×3.3 |

Braid-level detail (E2): the like and pn weights come from the 6-strand path model
(`_k2_slot1_balls`), where each total-spin sector enters with weight 1 per path.

| sector weight | ρ = w_like/w_pn | κ_W (classical split), MeV | κ_W (q-Haar split), MeV |
|---|---:|---:|---:|
| 1 per path (current, reproduced) | 0.78810 | 3.8622 | 3.8483 |
| j+1 (classical magnetic count) | 0.93573 | 1.1713 | 1.1671 |
| [j+1]_{q₀} (q-Haar invariant state) | 0.93558 | 1.1741 | 1.1699 |

## Reading
1. The quantum correction proper (q-Haar against classical, at the same counting) is order λ², about
   0.3 %. It is the right size for a correction and the wrong size for the gap (the arms of #13413 needed about ×12).
2. Counting magnetic states at all (classical or quantum) pushes like and pn edges together (ρ 0.79 → 0.94)
   and cuts κ_W by 3.3. So the literal "unpolarised over all states" reading at the braid level makes the
   asymmetry smaller. This is a scope-(a) negative for the size.
3. Scope (b) for the A-law, invariant cited: an edge-level average changes only per-edge constants, and
   a constant c leaves max(g/c)/min(g/c) unchanged. So **no** edge-level average, classical or quantum,
   can supply g(A). The nucleus-level q-variants were already negative (q-Casimir [T][T+1], spread 11.2;
   dim_q(0,T,0), spread 1962; #13724 addenda 3 and 4). The SU(4) Haar values of #14023 would enter only at
   the nucleus level, where those two negatives already sit; they cannot rescue the edge route.
4. The production row is untouched: arm_4 uses the Pauli kinetic coefficient, not κ_W.

## Not claimed
That the asymmetry is underivable, or that the per-path weighting is wrong. Which sector weighting the
2026-12-11 reading means at the braid level was never stated; this run shows the two readings differ by ×3.3
in κ_W, which is worth knowing whichever is meant. Recommendation (judgement): close attack 3; keep `qou-o16c`
open (the gap is still open), and point the asymmetry work at an A-dependent object, not an edge weight.

## Follow-up: nucleus-level quantum averages (preregistration 2, commit `ab13dc0f97`)
`computations/probes/qhaar_nucleus_asymmetry/` (PREREGISTRATION.md, jm_probe.py, out.txt, result.json; exact rationals and certified Arb balls).

* **Structural (stated before running).** The q-Haar invariant state averages a central operator to its
  eigenvalue on each irrep, so averaging over the isobaric multiplet adds nothing; the only freedom at nucleus
  level is which central element stands for the isospin energy.
* **C1, the Hecke Jucys–Murphy sum** Σ_boxes q^c[c]_q on the two-row isospin shape (A/2+T, A/2−T), the
  corpus-algebra q-analogue of Dirac's pair sum (check: its q → 1 difference is T(T+1) to 4e-49).
  Coupling factor f = 15.6, 785, 3.1e5, 3.0e9 at A = 28, 65, 120, 200. Spread of g_needed/f is 5.1e8 against
  the 1.3 bar. **Negative, as predicted (P1 held)**: the factor grows like q^{A/2}.

So the two families of quantum average bracket the demand from both sides: edge-level averages change by
order (ln q₀)² and are A-independent; nucleus-level ones grow exponentially in A (this run; also the q-Casimir,
spread 11.2, and dim_q, spread 1962). The demand moves by only a factor 2.6 between A = 28 and A = 200, which
neither family can produce without a fractional power of q chosen to fit, which would be selection.
