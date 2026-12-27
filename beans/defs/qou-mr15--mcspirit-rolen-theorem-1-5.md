---
# qou-mr15
$schema: bean/1.0.0
title: 'McSpirit–Rolen, Theorem 1.5: modular obstructions are Borel–Laplace sums (six types)'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-27T09:35:00Z
updated_at: 2026-12-27T11:58:00Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`arxiv-2505.00799v2#theorem:1.5`, cited by `mass-habiro-plancherel/c1-ggm-bar-parity-faces.md`.
Builds on the saved proof of Corollary 1.6 (qou-ub28, branch claude/cited-results-mcspirit-rolen-1-6-bc, not merged).

## Done when

- [x] Types 1, 2 (cusp forms): zero asymptotic series, zero obstruction
- [x] Type 3 (Eichler integral, integral weight): the obstruction is a polynomial, the Borel–Laplace sum of a finite series
- [x] Type 4 (Eichler integral, half-integral weight): obstruction = Borel–Laplace sum, continued to C_γ
- [x] Type 5 (Maass waveforms, s = 1/2): empty class
- [x] Type 6 (E_{1/2}): obstruction = Borel–Laplace sum plus the singular part
- [x] No sorry, standard axioms only, ratchets clean, merged

## 2026-12-27, proved (not merged)

`mcSpirit_rolen_theorem_1_5` in `QOU/Transcendental/MassTheory/McSpiritRolenModularResurgence/Theorem15.lean`,
commit cbfbbab819 on the Corollary 1.6 branch (base 636d864766), saved as a patch in the project files;
waits for the owner's card. `#print axioms`: propext, Classical.choice, Quot.sound. 314 modules recompiled;
`KG-UPDATE: PASS`; `RESULT clean vs 636d864766 16 ratchets`; `paper-preflight: pass`; audit rung of theorem:1.5 "proved".
New erratum (h): for Type 6 the obstruction is the Borel–Laplace sum plus the singular part minus 1/(cz + d).
Type 4 is for d > 0 (erratum (e)) and forms that vanish at all cusps (erratum (g)); type 5 is an empty class (erratum (b)).
General lemmas that others can use: Watson's lemma for `IsBorelLaplaceSum` (`watson`), a function holomorphic near a Borel disc
is the Borel–Laplace sum of its Taylor series (`isBorelLaplaceSum_taylor`), weight-one slash in the Borel plane
(`IsBorelLaplaceSum.moebius`).
- 2026-12-27. Owner card tap 10:57Z "Open it, merge when checks pass". PR 20566 opened, head 2fca5ef184b9d0331248f289d2d5216380fbc979 (DR-3386).
- 2026-12-27: PR #20566 merged (5721bdcfb9); head 2fca5ef184 is an ancestor of main. The cited-result audit on main 3c12f9a249 (with the next local proof on top) lists `arxiv-2505.00799v2#theorem:1.5` as proved. Closed.
