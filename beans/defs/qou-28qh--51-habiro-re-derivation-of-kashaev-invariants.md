---
# qou-28qh
$schema: bean/1.0.0
title: 5.1 Habiro re-derivation of Kashaev invariants
status: in-progress
type: task
priority: normal
tags:
    - needs-worker
    - constructive
created_at: 2026-11-27T19:01:13Z
updated_at: 2026-12-26T16:03:47Z
parent: qou-dk7p
---

Child of qou-gfsr (item 5, option 5.1). Option 5.1 of qou-gfsr (owner pick 2026-11-27, "full habiro rederivation"). Restate the Kashaev invariants and the related Ohtsuki/dilog content as algebraic objects in the Habiro completion R^[q] = lim R[q]/((q;q)_n), so the analytic modules shrink rather than move. Generic CommRing, sorry-free, no analytic API outside QOU/Transcendental/, no empirical value in any proof.

## Plan
- P1 (this thread, first PR): QCalculus/HabiroCyclotomicSeries.lean. Habiro ring over any CommRing R; series Sum a_n (q;q)_n with coefficients in the ring itself; q is a unit; trefoil (Kontsevich-Zagier, a_n = 1) and figure-eight (a_n = (q^-1;q^-1)_n) elements; evaluation at any root of Phi_N in any R-algebra truncates at N and equals the finite Kashaev sum; bridge to TarskiSignKashaev.kashaevFigureEight (c = z + z^-1).
- P2: twist knots K_p via Masbaum's cyclotomic coefficients; all colors, Kashaev = colour N at zeta_N.
- P3 (strangler): FigureEightVolume.kashaev (Real.cos form) becomes the archimedean reading of the P1 element; the |1-zeta^j|^2 = 2-2cos comparison goes behind QOU/Transcendental/; shrink the boundary baseline.
- P4: the map R^[q] -> R[[h]], q = 1+h (Ohtsuki series of the Habiro element), compared with QOU/BringsSurface/OhtsukiKappaFormal and QOU/Nuclear/OhtsukiKappaSign.
- P5: bar involution q -> q^-1 on R^[q]; 4_1 bar-invariant, 3_1 maps to its mirror. Algebraic, so KashaevReflection-type facts move off the analytic side.

Overlaps: Coev strangler thread (QCalculus/HabiroBracket, HabiroCyclotomicOddLocus, #9552/#9569); dilog-Bloch / knot-volume thread (qou-pc7n Hermitian certificates). Existing ZZ-only ring: BraidKnotOctonion/QHabiroCompletion (could later become the R = ZZ instance).

## Owner scope (2026-11-27 19:05Z, "A C")
A then C: cyclotomic-series constructor + 3_1, 4_1, then twist knots via Masbaum (P1-P2) now; the general cyclotomic expansion for every knot (Habiro's theorem, quantum-group setup) is the long-run goal, added as P6.

## Progress
- 2026-11-27: P1, P2 and P3 step 1 in PR #9592. P3 step 1 = QOU/Transcendental/BraidKnotOctonion/FigureEightKashaevHabiroReading (kashaev N = evalRoot zeta_N figureEight). Consumer moves wait for #9567/#9569 and the knot-volume thread (coordinate via coordinator). P4 (HabiroOhtsukiExpansion, trivial-connection expansion q=1+h) also in #9592. P5 (HabiroBarInvolution: bar, bar_bar, bar_figureEight, bar_trefoil) merged via #9604. P1-P3step1 merged via #9592 2026-11-27. P3 plan agreed with Coev thread: they move FigureEightVolume* whole to QOU/Transcendental/BraidKnotOctonion/ (same names); then this bean redefines kashaev as the archimedean instance of figureEight at the new path. Merged 2026-11-27: #9661, kashaev defined from figureEight, kashaev_eq_sum lemma, 4 downstream fixes, 92 dependents green.

## P6 (every knot) — started 2026-11-27
- 6.1 PR #9664: coloredJonesAt / coloredJones / kashaevElement / CyclotomicExpansion; evalRoot_coloredJones (Kashaev = colored Jones at its root = one Habiro element, any coefficients); coloredJones41 (AJ tower) = figure-eight cyclotomic polynomial.
- 6.2 route to Habiro's existence theorem in-repo (plan): (a) trefoil at every colour from the coloured U_q(sl2) state sum rModel (QOU/MassTheory/QuantumSl2LinkDiagram*): eigenvalues of R-check on V_N (x) V_N, giving the Rosso-Jones form, then the q-series identity to sum q^n (q^{1+N})_n (q^{1-N})_n; (b) twist knots via Masbaum's skein recursion; hooks found: braidEigen_eq / hwVec / hw_unique / rCheck_hwVec in folio/quantum-observable-universe/lean/BraidKnotOctonion/QuantumSl2HighestWeight.lean (eigenvalues of R-check on highest-weight vectors of V_m (x) V_m'), so tau(sigma^3) on two strands reduces to sum_j eigen_j^3 [dim]; remaining: Clebsch-Gordan completeness + the q-series identity (Masbaum/Le) to the cyclotomic form; (c) general knots via Habiro's universal sl2 invariant / bottom tangles (longest).
- 2026-11-27 P6.3: trefoil at every colour. merged via #9684 (2026-11-27; #9664 merged too): coloredJonesTrefoil w N = sum_{n<N} q^{-n(n+2)} (q^{1+N})_n (q^{1-N})_n for q=w^4 not a root of unity, N>=1. Creative-telescoping certificate G(n)=q(q/x^2-1/x^4) q^{-n^2} prodA prodD gives the corpus order-1 recurrence; uniqueness by induction. Trefoil Kashaev element sum q^{-n(n+2)}(q;q)_n^2. Next: drop the not-a-root-of-unity hypothesis (Laurent transfer); twist knots via the same certificate method (Masbaum).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-03 — root-of-unity hypothesis dropped for the trefoil (PR #10938, issue #10924)
Branch `claude/dk7p-habiro-stokes-2026-12-03` @ 9d553a9b8. New `QCalculus/HabiroTrefoilUniversal.lean`, sorry-free (propext, Classical.choice, Quot.sound):
- `cleared`: the Rosso–Jones tower with `[N]_{w²}` cleared equals `(v^N − v^{-N})` × Habiro's cyclotomic polynomial, for every unit of every CommRing (no root-of-unity hypothesis). Route: field case → naturality under ring maps → universal unit `T ∈ ℤ[T;T⁻¹]` (injective into its fraction field, `T` no root of unity) → `LaurentPolynomial.eval₂`.
- `coloredJonesTrefoil_eq_coloredJonesAt'`: field form needing only `w⁴ ≠ 1`, `w^{4N} ≠ 1`.
- Scope: at `q = ζ_N` the cleared identity is `0 = 0`; its content is that the identity is one of Laurent polynomials, so "coloured Jones polynomial at ζ_N" = Habiro polynomial at ζ_N = Kashaev element (`evalRoot_trefoil_coloredJones`).
Still open: twist knots at every colour from the state sum (Masbaum route, P6.2b); Habiro's general theorem (P6.2c). The same Laurent-transfer pattern applies to any future generic-point tower identity.

## 2026-12-15 — reconciled (resurgence lane, swarm qou-sfms)

Checked against origin/main 129211883: not completed, not superseded; stays todo.
Convention-D re-check (qou-3qla, docs/audits/2026-12-15-resurgence-arc-convention-d-recheck.md, PR #14606): see below.
P1-P5 and P6.1/P6.3 are on main (#9592, #9664, #9684, #10938). Open: twist knots at every colour (P6.2b) and Habiro's general theorem (P6.2c).
Grouped under theme R2 (knot-side Stokes, DT and Habiro); cards in /mnt/project-files/milestone-drain-2026-12-15/conjectures-cards/resurgence-lane/.

## 2026-12-22 — claimed (owner card R2, option A): step P6.2b, twist knots at every colour via Masbaum 2003 Theorem 5.1, as Lean shown to the owner before a math PR.

## 2026-12-22 — P6.2b scoped (resurgence lane)
On main already: HabiroDoubleTwist (twist-knot cyclotomic coefficients C_p(n) as chain sums, Kashaev elements; the equality with J_N is CITED from Lauridsen/Masbaum via Lovejoy–Osburn (1.1)). So P6.2b is the step from Masbaum's own coefficient to that chain sum, then to J_N.
Plan, in Lean, generic ring, then the Laurent transfer as in HabiroTrefoilUniversal:
1. Masbaum (35): c'_{n,p} = (a − a⁻¹)^{-n} Σ_k (−1)^k µ_{2k}^p [2k+1] [n]!/([n+k+1]![n−k]!), stated fraction-free (multiply through by (a − a⁻¹)^n [n+k+1]![n−k]!).
2. Identity: Masbaum's c'_{n,p} (times a^{n(n+3)/2}, Thm 5.1) equals the chain-sum coefficient C_p(n) of HabiroDoubleTwist, via the one-step recursion in p (creative telescoping in k, as for the trefoil).
3. Theorem 5.1 itself (the skein computation: e_{N−1} in the R_n basis, eq. (47), and the orthogonality <R_n, R'_k> = 0 for k ≠ n) stays cited; it needs the Kauffman-bracket skein module of the solid torus, which is not in the repo.
Steps 1–2 are finite and ring-first; step 3 is the long pole. Shown to the owner before any math PR.

## 2026-12-22 11:00Z — preregistered check (before it runs)
Claim to be checked by exact integer-polynomial arithmetic, n ≤ 6, p ≤ 4, before any Lean: with M_p(n) = Σ_{k≤n} (−1)^k q^{k(k−1)/2 + p(k²+k)} (1 − q^{2k+1}) [2n+1; n−k]_q (Masbaum (35) cleared of denominators; derivation in the coming audit), (H1) M_0(n) = δ_{n0}(1 − q); (H2) M_p(n) = C_p(n)·(q^{n+1};q)_{n+1} for p ≥ 1, with C_p = chainPos (p−1) of HabiroDoubleTwist. Any mismatch is reported as a mismatch; nothing is adjusted.

## 2026-12-22 11:20Z — check result and proof plan
Preregistered check: (H1) and (H2) hold for all n ≤ 6, p ≤ 4 (exact Z[q]). Lean proof plan (in Z[X], then mapped to any ring):
(a) homogeneous Cauchy q-binomial: Σ_j (−1)^j q^{j(j−1)/2}[N;j] x^j y^{N−j} = ∏_{i<N}(y − x q^i); S_{N+1}(x,y) = (y − x) S_N(qx,y) by the Pascal rule [N+1;j] = [N;j−1] + q^j[N;j]. Gives H1 at x = 1, y = q^{n−1} (the exponents differ by a constant in j).
(b) [n;k](q)_k(q)_{n−k} = (q)_n.
(c) F(m,c) := Σ_i q^{i²+ci}[m;i](q^{c+i+1};q)_{m−i} = 1, since F(m+1,c) = F(m,c+1) (cross terms cancel).
(d) Fraction-free Bailey step: M_{p+1}(n) = Σ_j w(n,j) M_p(j), w(n,j) = q^{j²+j}[2n+1;2j+1](q^{n−j+1};q)_{n−j}; the coefficient identity reduces to (c) after multiplying by (q)_{n−r}(q)_{n+r+1}.
(e) induction on p: M_{p+1}(n) = chainPos p n · (q^{n+1};q)_{n+1}, base from H1.

## 2026-12-22 P6.2b proved in Lean

`QCalculus/MasbaumTwistCoefficient.lean` (branch `claude/masbaum-twist-coefficient-2026-12-22`, head 71692ea7a9f):
`M_succ_eq_chain'` : M_{p+1}(n) = C_p(n)·(q^{n+1};q)_{n+1} over any commutative ring, no hypotheses,
with `chain_eq_chainPos` tying C_p to HabiroDoubleTwist.chainPos. Ingredients: q-Chu–Vandermonde (F_eq_one),
Bailey step (M_succ), homogeneous Cauchy q-binomial theorem (H_eq), base case M_zero via ℤ[X].
Axioms: propext, Classical.choice, Quot.sound. Strangler clean; KG PASS. No PR yet: owner card first.

## 2026-12-22 13:37Z P6.2b merged

PR #17256 merged (MasbaumTwistCoefficient.lean).

2026-12-24, reread against main 6dec31ca1a8 (thread "Clear the stabilization platform chores"): the work recorded above is on main, so nothing here waits for a pull request. Next: list which statements of the Habiro re-derivation still have no Lean after PRs 9664, 9684, 10938 and 17256, then prove the next one or restate the item.


## 2026-12-24, backlog lane 2 (evening)

2026-12-24 01:50Z lane 2 (evening). List of what still has no Lean after PRs 9664, 9684, 10938, 17256 and the twist-knot and Borromean results (PR 18525, PR 18582): only P6.2c, Habiro's theorem for every knot. Plan, no universal invariant needed: (1) after a change of basis the R-matrix state sum of a braid whose permutation is one cycle is a Laurent polynomial in z = q^2 and y = z^N, so all divided differences of N -> J(N) at the nodes z^1, z^2, ... are integral; (2) at a primitive r-th root of unity J(r-s) = J(r+s), from the scalar action on the (r+s)-dimensional module read at the label s; (3) (1) and (2) give P(z^{-N}) = J(N) modulo every Phi_d^e, by divisibility by Phi_{d 2^a} for all large a and 2-adic separation; (4) interpolation at the nodes z^{±1},...,z^{±n} gives the coefficients in Z[z^{±1}].


## 2026-12-24, backlog lane 2 (evening)

2026-12-24 02:40Z lane 2. Algebraic half of P6.2c proved, local branch lane2-hecke-kernel commit 925c729d30, issue #18653: exists_cyclotomic_expansion_iff (QCalculus/CyclotomicInterpolation.lean). J has a cyclotomic expansion in u_N = z^N + z^-N iff (1) it interpolates integrally in z^N and (2) Phi_r | J(r-N) - J(N). Key lemma cyclotomic_pow_dvd (QCalculus/CyclotomicTwoAdic.lean). Standard axioms only. STILL OPEN: (1) and (2) for the coloured Jones polynomial of every knot, from the state sum. Backup /mnt/project-files/lane2-bundle-2026-12-22/habiro/.


## 2026-12-24, backlog lane 2 (evening)

2026-12-24 07:50Z: algebraic half (exists_cyclotomic_expansion_iff) in PR #18799. Knot half still open.


## 2026-12-26, backlog lane 2 (evening)

PR #18799 merged 2026-12-24: exists_cyclotomic_expansion_iff on main. Knot half still open.
