---
# qou-u81q
$schema: bean/1.0.0
title: 'OPEN: Maass (Laplace) harmonics on Bring''s surface by S5 type (Transcendental)'
status: todo
type: task
priority: normal
created_at: 2026-11-27T21:59:36Z
updated_at: 2026-12-20T12:41:22Z
parent: b9cj
---

Owner picked 'Also Maass harmonics' (card, 2026-11-27). Done: exact discrete model (computations/probes/bring_discrete_harmonics_probe.py): vertex Laplacian 0,2,4,5,6,7 with S5 types; harmonic 1-cochains = 2 x std(x)sgn. Open: the true Maass spectrum by S5 type; reduces by Frobenius reciprocity to Maass forms on the triangle orbifolds B/H. Belongs in QOU/Transcendental/. No numerical eigenvalue may enter a proof.

## 2026-11-28 — PR #9855 (algebraic half done; analytic values stay open)
Lean, sorry-free: QOU/BringsSurface/BringHarmonicTypes.lean + QOU/Transcendental/BringsSurface/BringMaassTypes.lean.
- 7 types exhaustive (column orthogonality + unique class-function expansion).
- 19x7 table dim rho^H; std(x)sgn column = genus; spheres miss it.
- Typed spectrum = integer combination of untyped spectra of B/S3, B/(S3xS2), B/A4 (torus), B/F20, B/S4, B/A5, B/S5 (unimodular).
- Every type seen by genus-2 B/<(01)(23)> and B/C3; no Sunada pair in S5 (rows distinct).
- H^1(Bring map) = 2 x std(x)sgn by Hopf trace (cellular, no RH).
Open: the eigenvalues; reflection parity under S5 x C2; orbifold signatures of the 7 recovery quotients.

## 2026-11-28 — PR #9874: reflection parity under S5 x C2
T = (2 4) is the unique map reflection; c = xT is free (no real points), so B/c is non-orientable with chi = -3. The triangle sides are (T, ST, AT); triv+/- = Neumann/Dirichlet, and sgn+/- are mixed. H^1 = [2,1,1,1]+ + [2,1,1,1]-. 14 types are exhaustive; recovery uses 7 orientable + 7 non-orientable quotients.
Open: the eigenvalues only.

## 2026-11-28 — PR #9874 merged; PR #9877: typed spectral sunset
The triple selection table N for S5 types: 143/343 allowed, and the holomorphic cubic is forbidden. With parity, 572/2744 are allowed. The sunset on an energy-bounded cut over opaque labels equals the sum of partial sunsets over allowed typed triples (Transcendental/). The selection rule itself (invariance + Schur) is cited.

## 2026-11-28 — PR #9877 merged; PR #9885: S5 character table derived in Lean
The 7 characters are built from fix1, fix2, Λ² and sign. They are proved orthonormal over all 120 perms, with sum dim^2 = 120 and the class sizes counted. derived_eq_table_everywhere: the cited table equals the derived one. The exhaustiveness now cites only standard theorems.


## 2026-11-28 PR #9924
Discrete sunset on the Bring vertex graph: spec {0,2^11,4^5,5^4,6^5,7^4}; selection rule exact; std+ std+ [3,2]+ allowed but zero; sum G^3 = 18364201/22680000. Orbifold signatures of the 38 quotients B/H, B/(H x c). Open: hyperbolic eigenvalues only.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-07 — length side of the spectrum is exact (PR #12823, https://claude.ai/code/session_01Qmmkt8v14tHunwjYgFuv7Y)

Bring's group = O^1(√5) in the maximal order of (−1, φ / Q(√5)) (Takeuchi; Clark–Voight). Every closed geodesic has length 2 arccosh(t/2), t ∈ Z[φ], t ≡ ±2 mod 5, t ≢ 1 mod 2, |t'| < 2 (Lean `QOU.BringsSurface.BringLengthSpectrum`). Systole 2 arccosh((9+5√5)/4) ≈ 4.6032, 20 geodesics; next 30, 10, 60 (exact conjugacy count, `classes_exact.py`). Selberg Euler factors are q-Pochhammers at q = N(γ)^-1 (`BringSelbergZetaFormal`, divided-power log); the T2 step is `QOU.Transcendental.BringsSurface.BringSelbergEulerLimit`. Eigenvalues stay open; λ1 ≥ 975/4096 cited (Jacquet–Langlands + Blomer–Brumley).

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: structural carriers and constructions (card G2).



2026-12-20 triage (drum/spectral lane): left todo. The algebraic half is on main (#9855); the analytic Maass values need transcendental numerics that may not enter a proof. Nothing tractable without a new exact route.
