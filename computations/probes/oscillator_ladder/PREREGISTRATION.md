# Preregistration: the ladder spacing d from the corpus's own oscillator shells (bean qou-o16c)

Written 2026-12-04 ~13:35Z before `oscillator_ladder_probe.py` computed anything against AME.
A scratch run (no AME, no residual) showed only ħω(A) and that a degenerate shell gives zero
curvature inside a shell; that is what motivates Q1–Q3.

**Spectrum.** Braid-derived oscillator shells, capacity (N+1)(N+2) per species
(`ClosedShellOscillatorIdentity.lean`, `derived_nuclear_magic_eq_canonical`), every level of a
shell at the same energy ħω(N + 3/2). **ħω** from the same radius law as the Pauli-ladder audit
(rms radius of the filled shells = rms radius of a uniform ball of radius λ̄_π A^{1/3}):
ħω = m_π²·S/(m_N·(3/5)·A^{5/3}), S = Σ_i (N_i + 3/2) at N = Z. ħc cancels. Inputs m_π (CAL-3)
and the model m_N only.

* **Q1 (smooth spacing).** The Fermi-surface pair spacing d_HO = 2ħω/((N_F+1)(N_F+2)), with
  N_F from N_τ = (N_F+1)(N_F+2)(N_F+3)/3, A·d_HO tends to a constant and agrees with the
  Fermi-gas A·d = 8ε_F/3 = 64.2 MeV within 25 % for A ≥ 40.
* **Q2 (isobar curvature).** Subtracting the shell filling energy ħω·(S_n(N) + S_p(Z)) from
  production removes 60–140 % of the missing 8.30 MeV overall, with large band-to-band scatter
  (staircase), so it is a worse fit to the curvature than the smooth ladder.
* **Q3 (odd-even, expected negative).** Degenerate shells give Δ3 = 0 at both parities except at
  shell closures, so the mean-field odd-even part (31.6 / 35.5 measured) is **not** reproduced:
  A·(Δ3_even − Δ3_odd) median within ±5 MeV of 0. The even-centre d/2 needs the levels inside a
  shell to be split, which is the open shell term (spin-orbit route negative, PR 11272).
* **Q4 (Q_β⁻, 1009 set).** Reported, no prediction.

No production change. Comparison values never fed back.
