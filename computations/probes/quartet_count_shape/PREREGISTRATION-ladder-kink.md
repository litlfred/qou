# Blind kink test of the FCC Pauli ladder along isobars (preregistration)

Date 2026-12-18. Owner tap 18:10Z, "Blind kink test of the ladder". Committed before the quantities below are computed.
Earlier looks (DIAGNOSTIC-ladder-vs-quartet-wigner.md) used only one linear slope per isobar, never a split by ladder
segment; this test uses the split. Nothing is wired; nothing is fitted or scanned.

## Rule
- Base row: QL-L2 (already contains the quartet term). Residual r = B_pred − B_AME (MeV; + = overbinds).
- Ladder level cost L(Z, N) as in `layer_quantum_ladder.py` (FCC taxicab layers, four cosets, same filling and
  balanced reference), in level units; `LadderTransferLinear` proves it piecewise linear.
- Per isobar A with at least 6 nuclides: flat set F = nuclides with L = min over the isobar; sloped set S = the rest.
  Keep the isobar if |F| ≥ 3 and |S| ≥ 3 and F has at least two distinct |N − Z|.
- s_F, s_S = least-squares slopes of r against |N − Z| within F and within S. Δs = s_S − s_F.
- Ladder's own Δs: ħω(A)/2 per unit |N − Z| (zero cost slope on F, one level per transferred nucleon on S), with ħω(A)
  the corpus shell-term value.

## Predictions (before the run)
1. Median Δs over kept isobars > 0 (the residual bends up where the ladder starts to cost).
2. Δs > 0 in at least 60 % of kept isobars.
3. Median of Δs / (ħω(A)/2) between 0.5 and 2.

## Interpretation (fixed now)
- 1–3 hold: the residual's bend sits where the lattice ladder puts it, at the ladder's size; the ladder is a real term
  of the binding, and its heavy miss is the D-independent shortfall.
- 1, 2 hold, 3 fails: the bend is at the ladder's place but not its size (step ħω(A) is not the right quantum).
- 1 or 2 fails: the isobar slopes do not follow the lattice layers; the earlier slope match was not the ladder.
