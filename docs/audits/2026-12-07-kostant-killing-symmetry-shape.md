# Kostant pair su(Ω+4) ⊃ s(u(Ω)×u(4)) and the symmetry-energy shape (2026-12-07)

Bean qou-8d6i, lead 4. Scope (a), diagnostic. Nothing wired; no measured value in any derived statement. Preregistration,
scripts and outcome: `computations/probes/symmetry_kostant_killing/`.

## Literature
Kostant, math/0208048 (held; Thm 5.1 and (A.1) verified 2026-12-05 in `2026-12-05-dirac-induced-characters.md`); Kostant,
Duke Math. J. 100 (1999) (not held); Howe duality for Λ(C^Ω⊗C^4); Wigner 1937; Killing form of sl(N) is 2N·tr (Humphreys §6,
Bourbaki Lie VIII). Corpus: `NucleonSU4Characters.lean`, `SShellDiracCasimirShell.lean`, `2026-12-05-nucleon-su4-characters-proved.md`.

## Derived (exact rationals, `kostant_check.py`)
For g = su(Ω+4), h = s(u(Ω)⊕u(4)) and V trivial, the spinor of g/h is the nucleon Fock space Λ(C^Ω⊗C^4) and every h-type
(Howe pair [f]⊗[f~]) has h-Casimir **Ω(Ω+4)** in the trace form, Ω/2 in the Killing form (Ω = 1..6, dimensions sum to 2^{4Ω}).
So the Kostant identity is the Howe/Wigner content identity again: it fixes a shell, not an energy. The s-shell case (Ω = 1) is
the corpus's `SShellDiracCasimirShell`.

## The one new ingredient
D needs an invariant form on g; the scale-free one is the Killing form B = 2(Ω+4)·tr. If the energy unit ε is attached to B
(choice K, Conditional, not derived), the isospin part of the su(4) Casimir on the most symmetric shape is ε·T(T+4)/(2(Ω+4)).
With Ω = A/4 this is 2εT(T+4)/(A+16); with Ω = A it is εT(T+4)/(2(A+4)). ε is not derived. Ω is a reading, not derived.

## Score (preregistered, 1009 beta- rows, mpmath 80 dps)
| residual, sample | K16 R² | W0 = T(T+4)/A | C2 classical | ladder column | rank of c = 16 in T(T+4)/(A+c), c = 0..100 |
|---|---|---|---|---|---|
| r0 = need − model, all | 0.403 | 0.236 | 0.373 | 0.450 | 6 |
| r0, A ≤ 40 | 0.669 | 0.333 | 0.637 | 0.750 | 18 (1 without intercept) |
| r1 = r0 − ladder, all | 0.018 | 0.027 | 0.007 | — | 17 |
| r1, A ≤ 40 | 0.003 | 0.007 | 0.000 | — | 87 |
Required ε (K16, r0, all, intercept) = 36.7 MeV; not adopted.

## Verdict
Before the Pauli ladder, the Killing softening 1/(A+16) is the better 1/A shape (it beats the bare Wigner Casimir by 0.17 in R²,
and without an intercept c = 16 is the best softening at A ≤ 40). After the ladder it adds nothing: the ladder already carries
this counting, and the preregistered success criterion fails. Kostant does not supply the energy scale; every route with the right
T²/A shape is still stopped by the same underived scale. This agrees with the sibling sector-share test (same day), whose 1/n
terms are also absorbed by the ladder.

## Lead followed: is the required ε a new scale? (no)
The Pauli ladder's cost is d(N−Z)²/8 with d = 8ε_F/(3A), i.e. (4/3)ε_F·T²/A; the Killing term's T² part is 2ε·T²/(A+16).
To leading order in 1/A they are the same counting with ε = (2/3)ε_F = 23.35 MeV (ε_F = 35.02 MeV,
`pauli-ladder-conditional.witness.json`). The r0 fits ask for 0.69–1.17 × the ladder (ladder-column scale without/with
intercept), i.e. ε ≈ 16–27 MeV, and the free K16 fits give 15.5–36.7 MeV: the same range. So the Killing reading supplies no
scale of its own; the scale it needs is the ladder's ε_F again, and the two differ only by the A → A+16 softening and the 4T
Wigner linear term, which the beta rows do not resolve after the ladder.
