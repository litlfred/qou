# Pauli ladder with one modular step per FCC oscillator layer (preregistration)

Date 2026-12-18. Owner tap 17:53Z, "Preregister and score it" (card: "Test the Pauli ladder with one modular step per FCC
shell?"). Committed before any number below is computed. Nothing is wired.

## Rule (every piece from the corpus; nothing fitted, nothing scanned)
- Levels. The corpus FCC oscillator layers about the tetrahedral hole (`build_fcc_shell_ordering(layers=True)`,
  taxicab shells |2x−1| + |2y−1| + |2z−1| = 3, 5, 7, …, cumulative 4, 16, 40, 80, 140, 224; Cook's FCC model). Layer
  index N = 0, 1, 2, … is the level. "Shell" on the card means this layer (the equally spaced oscillator shell), not
  production's Euclidean radial shell; disclosed here because the card did not say which.
- States per level and label. The four spin–isospin labels are the four FCC cosets (closable-cells convention:
  000 → p, s0; 110 → p, s1; 101 → n, s1; 011 → n, s0). A label's states in level N are its coset's sites in layer N.
- Filling. Protons split ⌈Z/2⌉, ⌊Z/2⌋ over the two proton labels, neutrons ⌈N/2⌉, ⌊N/2⌋ over the two neutron labels
  (no mirror relabelling: the ladder is isospin-symmetric by construction). Each label fills its lowest levels first.
  E_lab = step · Σ (level index of each occupied state) (`PauliLadderVacuumScalar`: the lowest exponent).
- Step. step = 2·ln q₀·Λ, Λ = `qbeta_e0.canonical` (U-1 class unit, tower-summed; 4.545 MeV), the modular step
  −ln t = −2 ln q (`ModularLevelWeight`) in the corpus binding unit (N21). ln is a transcendental label (compute only).
- Cost. C(Z, N) = Σ_labels E_lab(Z, N) − Σ_labels E_lab(balanced A), with the balanced reference putting A/4 in each
  label (remainders to labels in the order p s0, n s0, p s1, n s1). Row ML = QL-L2 − C.
- Known overlap, disclosed: production already carries a folded-Yukawa shell term (well profile). The ladder is a
  kinetic occupation cost relative to a balanced filling, not a well term, but both see the layers.

## Predictions (before the run)
1. Light A ≤ 20 with |N − Z| ≥ 5: signed median of ML within ±10 % (QL-L2: +20.86 %).
2. A > 150: signed median of ML within ±3 % (QL-L2: −0.41 %).
3. Mean |error| over all 2542 below QL-L2's 2.01 %.

## Interpretation (fixed now)
- 1–3 all hold: the symmetry cost is the corpus-unit modular ladder on the oscillator layers, with no new number.
- 1 holds, 2 or 3 fails: the ladder has the right light-band size but the wrong A-scaling or overlaps the shell term.
- 1 fails: one modular step per layer in the corpus unit is not the symmetry cost.
