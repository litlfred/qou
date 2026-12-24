# Preregistration: why the edge-share model binds odd-odd N = Z nuclides too much

Written before any statistic below is computed. Issue #12717. Scope (a): exact integers and `fractions.Fraction` for the
representation theory, mpmath (30 dps) for the model rows; nothing wired, nothing enters a proof; AME2020 is the comparison
side only. Follows PR 12670 (P4 failed: arm E gives mean Δ = +3.95 MeV on the 13 odd-odd N = Z points, AME −1.85) and
PR 12707 (no edge rule fixes the sign).

## Literature first
Wigner, Phys. Rev. 51 (1937) 106: SU(4) spin-isospin supermultiplets (P, P', P''), energy ∝ Casimir
C = P(P+4) + P'(P'+2) + P''² when the space-exchange force is attractive. Ground-state labels (standard, e.g.
Van Isacker, Warner, Brenner, PRL 74 (1995) 4607): even-even (T,0,0), odd-A (T,½,±½), odd-odd N ≠ Z (T,1,0), and
odd-odd N = Z (1,0,0), not (0,0,0): the 6 of SU(4) holds both (S=0,T=1) and (S=1,T=0), so the T = 0 odd-odd ground
state is degenerate in SU(4) with its T = 1 analogue. Van Isacker et al. use this to explain the large double binding
difference δV_np at N = Z. Satuła, Dean, Gary, Mizutori, Nazarewicz, PLB 407 (1997) 103 (Wigner energy). Corpus:
`NucleonSU4Characters.lean` (`casimir4x`, `casimir4x_eq_content`; `pairClass_even_in_t`: a like/unlike pair-class sum
cannot carry the linear Wigner term), `2026-12-07-kostant-killing-symmetry-shape.md` (T(T+4) scale ↔ ladder ε_F).

## Hypotheses
H1 (placement). The production strong cell counts are not mirror symmetric: `binding_error_budget_probe.py` labels the
first Z sites of `p_pref` as protons, so (Z+1, N−1) and its mirror get different face/tet/hinge counts (¹⁰C tet 0 vs
¹⁰Be 3.44 MeV). The strong force is charge symmetric, so this asymmetry is an artefact; it lowers the proton-rich side
neighbour and inflates Δ at N = Z.
H2 (channel). Any isospin term that is a function of the ground-state T = |N−Z|/2 alone gives the odd-odd N = Z centre
(T = 0) a bonus over its two T = 1 side neighbours, i.e. the wrong sign of Δ, for every positive coupling. The SU(4)
label P (= 1 at odd-odd N = Z) puts the centre with its T = 1 neighbours and gives the right sign.

## Ground-state shape (computed, not assumed)
For (Z, N), the spin-isospin Young diagram f′ (≤ 4 rows, A boxes) is the shape of least `casimir4x` that contains the
weight m = (⌈Z/2⌉, ⌊Z/2⌋, ⌈N/2⌉, ⌊N/2⌋) (Kostka positivity ⇔ sorted m ⊴ f′). This is Wigner's ordering, a Reading for
the dynamics (the corpus `WignerContentOrdering` proves the ordering, not that ground states realise it). The script
checks the resulting C = casimir4x/4 against the literature table above for every point used.

## Arms
- E: arm E of PR 12670 unchanged. E_m: E with the strong part (edge, face, tet, hinge, shell) of a proton-rich
  nuclide replaced by that of its mirror (Coulomb kept).
- LE, LE_m: the same with the Pauli ladder (`pauli_ladder_conditional.ladder_shift`). LE_mP: LE_m with the ladder's
  asymmetry argument N − Z replaced by 2P (P the first SU(4) label), i.e. the ladder counts the odd-odd N = Z centre as
  T = 1. Only N = Z odd-odd rows move; no new scale.
- E_m + W_P: E_m plus −κ·C(f′)/A with κ = (4/3)ε_F, the scale at which κ T²/A equals the ladder's d(N−Z)²/8
  (Kostant audit; a Reading, not derived). W_T: the same with C replaced by T(T+4).

## Statistic and sets
Δ(Z, N) = B(Z, N) − ¼[B(Z−1, N−1) + B(Z+1, N+1) + B(Z−1, N+1) + B(Z+1, N−1)] on odd-odd centres with all four
neighbours present (as PR 12670). S3 = N = Z (13 points), S2 = all odd-odd, S1 = A ≤ 40. M = mean |Δ_arm − Δ_AME|.

## Predictions (stated now)
- P1 (exact): at every S3 centre, Δ[W_T] = +(5/2)κ/A and Δ[W_P] = −(5/2)κ/A.
- P2: mean Δ(E_m, S3) < mean Δ(E, S3).
- P3: mean Δ(LE_mP, S3) < mean Δ(LE_m, S3) and M(LE_mP, S3) < M(LE, S3).
- P4: mean Δ(E_m + W_P, S3) < 0.
- P5: M(LE_mP, S2) ≤ M(LE, S2).

## Verdict rule (fixed now)
- **Structural source identified** iff P1 holds and (P2 or P3) holds.
- **Sign fixed at the ladder scale** iff additionally P4 holds.
- Otherwise reported as failed. Trial count: 5 predictions, 6 arms, 3 sets. Nothing is scored on the production row.
