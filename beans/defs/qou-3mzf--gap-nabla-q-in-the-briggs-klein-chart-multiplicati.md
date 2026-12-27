---
# qou-3mzf
$schema: bean/1.0.0
title: 'GAP: nabla_q in the Briggs-Klein chart: multiplicative integral over E_i equals int ln_q(1+t)/t dt'
status: in-progress
type: task
priority: normal
created_at: 2026-11-21T19:47:08Z
updated_at: 2026-12-22T23:28:00Z
parent: qou-gwte
targets:
    - 'conj:topological-mass-dilogarithm'
    - 'def:quantum-dilogarithm-disambiguation'
    - 'lem:mi-sw-abelianisation-cartan'
    - 'def:quaternionic-spectral-resolvents'
    - 'prop:color-elliptic'
    - 'rem:color-bundles'
    - 'prop:sw-classical-jet-exactness'
    - 'prop:sw-period-residue-sum'
    - 'conj:qdifference-kernel-prolongation-symbol'
---

Open input of conj:topological-mass-dilogarithm (folio/quantum-observable-universe/mass-endomorphism/topological-mass-dilogarithm.md; Lean QOU/LiftingDescent/tm_dilogarithm_evaluation.lean, class TmDivisorChartInputs.chart_eval).

Goal: write the categorical q-connection nabla_q = q^-1 nabla + (1 - q^-1)(iota_xi nabla) Theta_A (def in quantum-observable-universes/categorical-q-connection, Lean CategoricalQConnection.nabla_q) explicitly in the Briggs-Klein chart at each exceptional divisor E_i, and show its Yekutieli multiplicative integral norm over E_i equals int_0^{z_i} ln_q(1+t)/t dt = -Li2^q(-z_i) (symmetric [n]_q).

State (2026-11-21, PR #8932):
- The integral is -Li2^q(-z), NOT the Faddeev product Phi_q (def:quantum-dilogarithm-disambiguation; 40-digit check at proton q0: z=0.3 integral 0.280164, Phi_q 19.125). So qou-zbcj's partBHolonomy (partial product of Phi_q) is the wrong function for this step.
- Corpus has: discrete Yekutieli layer (QOU/MathlibExt/YekutieliIntegration.lean, sorry-free), continuum Stokes only as class NonAbelianStokes (QOU/Mathlib/NonAbelianStokes.lean), abstract nabla_q (only theorem: nabla_q = nabla at q=1). No explicit connection on E_i; the tower proof (mass-theory/mass-endomorphism-tower-proof.md) assumes the integrand ln_q(1+t)/t.
- Checked open PRs #8804, #8143, #8171, #8201, #8774, #8904: none has a connection on E_i.

Next honest step: choose coordinates on E_i ~ P^1 in the Briggs-Klein chart, compute nabla_q's connection 1-form there, and check whether its radial transport has the ln_q series (coefficients 1/[n]_q). If it does not, record the negative and the conjecture's integrand needs a different source.


## 2026-11-21 check (thread N2 Lean foundations): cannot be run from the corpus, scope (a)

- The conjecture's integrand is (nabla_A q, L wedge F+), the mass-identity pair, not nabla_q. nabla_q (categorical-q-connection) is abstract; its only theorem is the q=1 case. No component form of either connection on E_i exists in the corpus (main, checked 2026-11-21).
- The corpus's other evaluation of the same MI over the exceptional divisor is prop:mi-sw-abelianisation: |MI| = |a_D^(n)| = |contour integral of lambda_SW^(n)|, via lem:mi-sw-abelianisation-cartan (A^0 = X dz = lambda_SW). Its Lean is a self-assuming projection (status note qou-slpd/qou-kyst). So the two conjectures together would imply |a_D| = -Li2^q(-z_i); nothing derives that.
- The only ln_q(1+r) in the Brings chart setting is def:quaternionic-spectral-resolvents, where it is put in by definition with r = -ln|q| (not the chart radius r = |w_1|^2).
- Choosing a radial 1-form ln_q(1+t)/t dt so the transport matches would be selection against the target. Not done.
- What would unblock it: an explicit Higgs eigenvalue X(z) on S_c (the spectral curve restricted to the divisor), then compute the period and compare with -Li2^q(-z_i).
Bean stays open (open conjecture).


## 2026-11-21 spectral-curve search (thread N2 Lean foundations)
- The spectral curve exists in the corpus: the colour cubic X^3+(z+1)X^2+(z^2+z+1)X+(z^3+z^2+z+1)=0 (prop:color-elliptic, rem:color-bundles), with lambda_SW = X dz (lem:mi-sw-abelianisation-cartan) and 6 branch points (squarefree discriminant).
- Under the classical-jet rule the periods on the exceptional divisor vanish for every n >= 1 (prop:sw-classical-jet-exactness; prop:sw-period-residue-sum: every residue is zero). So prop:mi-sw-abelianisation (MI = |a_D|) with classical jets gives MI = 0, while -Li2^q(-z_i) > 0 for z_i > 0. The two statements are compatible only through a non-classical (q-difference) prolongation, i.e. the open keystone conj:qdifference-kernel-prolongation-symbol.
- Observation (exact, termwise): with the symmetric q-difference operator D_q t^n = [n]_q t^(n-1), D_q ln_q(1+t) = 1/(1+t). So -Li2^q(-z) = int_0^z (1/t) * (D_q-primitive of ds/(1+s))(t) dt: one Jackson primitive and one classical primitive of a form with a simple pole of residue 1 at s = -1. That is the shape a q-difference prolongation would need. Nothing yet identifies ds/(1+s) with X dz on the colour cubic near a branch point; this is an observation, not a derivation.
- z_i is defined only in the older proof (z_i = |V_i(q)|, algebraic volume); the Lean keeps z opaque.
- Possible next step: local expansion of X dz at a branch point (X - X_c ~ c sqrt(z - z_c)) and test whether any q-difference prolongation of it has the D_q ln_q(1+t) shape. Research, not started.


2026-11-21 (N2 thread), branch-point / residue check of lambda = X dz on the colour cubic F = X^3+(z+1)X^2+(z^2+z+1)X+(z^3+z^2+z+1) (sympy, exact):
- disc_X F = -(16z^6+24z^5+35z^4+50z^3+35z^2+24z+16), six simple branch points (z ~ -0.975+-0.223i, 0.106+-0.937i, 0.119+-1.054i). No branching over infinity (three sheets X ~ -z, +iz, -iz), so Riemann-Hurwitz gives genus 1, matching prop:color-elliptic.
- At a branch point (z - z_b = s^2) X dz = (X_b + ...)·2s ds is holomorphic: residue 0.
- z = -1 is NOT special: F(X,-1) = X(X^2+1), three distinct finite roots, so X dz has no pole there on any sheet. The pole that D_q ln_q(1+t) = 1/(1+t) needs (residue 1 at t = -1) is absent in the z coordinate.
- The only poles are over z = infinity, with residues 0, +5i/16, -5i/16 (sheets X ~ -z, -iz, +iz; sum 0). Purely imaginary, not 1. Rescaling by 16/(5i) to get residue 1 would be a chosen normalisation, i.e. a fit, and is not done.
- Weight: a primitive of X dz gives elliptic periods plus logs (weight <= 1). -Li_2^q(-z) is an iterated integral (Jackson primitive of the classical primitive of ds/(1+s)), weight 2. One prolongation step of X dz cannot supply both the missing pole at -1 and the second integration unless the q-prolongation itself raises weight, which conj:qdifference-kernel-prolongation-symbol does not specify.
Scope (a): this construction, with the classical form X dz on the colour cubic, does not give the D_q ln_q(1+t) shape. Not a structural exclusion; the prolongation is still undefined. Bean stays open.


2026-11-21 (N2 thread), second form with a pole over z = -1:
- F(0,z) = (z+1)(z^2+1), so X has a simple zero on one sheet over z = -1: X = -2(z+1) + 5(z+1)^3 + ... (sympy). Hence dlog X has residue exactly 1 there, with no normalisation chosen: the curve supplies the ds/(1+s) pole intrinsically. The trace of dlog X over the three sheets is dlog((z+1)(z^2+1)), so the same form also has poles over z = +-i.
- Weight-2 test (classical, not q): I(z) = int_0^z log(-X(t))/t dt on the real sheet (X(0) = -1, X(-1) = 0). It is NOT -Li2(-z): z=0.5: 0.244628 vs 0.448414; z=1: 0.493480 vs 0.822467; z=2: 0.982559 vs 1.436746 (mpmath, 40 dps).
- Striking: I(1) = pi^2/20 to 50 digits (-Li2(-1) = pi^2/12; ratio 3/5). Not explained. F(X,z)(1-z)(X-1)(X-z) = (1-z)X^5 - (1-z^5)X + z(1-z^4), a quintic, so a fifth-root-of-unity structure is plausible but unproved.
- PSLQ at z = 2, 1/2, 1/4 (60 dps, coeffs <= 500) on {I, pi^2, log^2 z, log z log(1+z), Li2(-z), Li2(-z^5), log z log X(z), Li2(-X), Li2(-X^5), log^2 X} found no relation. Absence of evidence in that basis only.
Scope (a): the curve provides the right pole (residue 1 over z=-1) but the classical iterated integral built from it is a different function from -Li2(-z). Bean stays open.


2026-11-21 (N2 thread), explaining I(1) = pi^2/20:
- Structure found: the colour cubic is F(X,t) = (s(X) - s(t))/(X - t) with s(u) = u + u^2 + u^3 + u^4 (sympy, exact). So the curve is [5]_X = [5]_t, i.e. (X^5-1)/(X-1) = (t^5-1)/(t-1), minus the diagonal, and it is symmetric under X <-> t. The real branch through (0,-1) and (-1,0) is swapped with itself, with fixed point at s'(t) = 0, t ~ -0.606.
- pi^2/20 is still NOT explained. PSLQ at z = 2 and 1/2 (60 dps, coeffs <= 1000) on a non-redundant 11-term basis including Li2 of fifth powers of z and X(z) found no relation.
- q-version test, answered by continuity: any q-deformation of I(z) that tends to I(z) as q -> 1 cannot equal -Li2^q(-z), because -Li2^q(-z) tends to -Li2(-z) and I(z) != -Li2(-z) (e.g. z = 1: pi^2/20 vs pi^2/12). So this route can match only through a deformation that is discontinuous at q = 1, or a different inner form. Scope (a).

2026-11-21: pi^2/20 is the n=5 case of a family. On the curve [n]_X = [n]_t (n odd), the real branch X(t) on t in [0,1] gives I_n(1) = int_0^1 log(-X)/t dt = pi^2/(4n): measured n=3 (1/12, exact: I=-Li2(-1)), 5 (1/20, 40 digits), 7 (1/28), 9 (1/36), 11 (1/44), mpmath quad 20-30 digits + identify. Even n: no negative real branch. For n=5 the two complex branches give Re = 3pi^2/80 each; all three sum to pi^2/8 = int log([4]_t) dlog t. Symbol reduction: t[4]_t = X[4]_X gives X^t = -X^[4]_t mod Steinberg; the quotient by X<->t is rational, v=Xt=(u+1)(u^2+1)/(2u+1), u=X+t. So the 5 in pi^2/20 comes from n, not from a fifth-root dilog value. Open: prove I_n(1)=pi^2/(4n); not proved, numeric only.

2026-11-21 proof attempt for I_n(1)=pi^2/(4n), not closed. Useful reductions: (a) on the real branch X=-y, the curve is (1+y^n)/(1+y) = (1-t^n)/(1-t), with the factor y+t (the X=t component) split off; (b) in K2 mod Steinberg, X^t == [n-1]_X ^ [n-1]_t, from X[n-1]_X = t[n-1]_t = S. A numeric check of the Rogers-dilog boundary split did NOT reproduce pi^2/(4n) (n=3 gave -1/4 pi^2 vs +1/12), so my sign or branch handling of L at negative arguments is wrong; do not reuse those numbers. Still numeric only.

2026-11-21 retry: clean equivalent form found (numerically confirmed n=3,5,7 to 15 digits). Put y=-X=1/s on the real branch; the curve reads log[n]_t + phi(s) + (n-1)log s = 0 with phi(u)=log((1+u)/(1+u^n)). Then I_n(1) = pi^2/(4n) is EQUIVALENT to J := int_0^1 phi(s(t)) dt/t = int_0^1 phi(u) du/u = (n-1)pi^2/(12n), because int_0^1 log[n]_t dt/t = (n-1)pi^2/(6n) is elementary. So the open content is a substitution-type identity for phi along the curve. Not proved. The earlier Rogers-dilog boundary numbers remain wrong; do not reuse.



2026-11-21 (session 01Qmmkt6): φ identity still NOT proved. Two restatements recorded, neither closes it.
(1) Area form: I_n(1) = μ(R), where μ = dlog t dlog w and R = {(t,w): 0<t<1, w>1, (1+w^n)(1-t) < (1-t^n)(1+w)}. This assumes A(w)=(1+w^n)/(1+w) is increasing on w>1, which was not checked. So the claim is that this region has log-area π²/(4n).
(2) All-branch sum, proved by hand: P(X)-P(t) = (X-t)R(X), with R monic of degree n-2 and R(0) = [n-1]_t. For odd n the residual roots multiply to -[n-1]_t, so Σ_branches log|X_i| = log[n-1]_t. Integrating over all residual branches gives (n-2)π²/(6(n-1)), which generalises the n=5 check (π²/8). The real-branch claim is therefore equivalent to: the complex branches carry (n-2)π²/(6(n-1)) - π²/(4n).
A Steinberg/Rogers route on complex factors (1-ζ^k X) does not integrate directly, because the arg·d arg terms survive. Parametrising X = r·t gives Σ_{k=1}^{n-1} t^{k-1}[k]_r = 0 and X∧t = r∧t. For n=3 this is t = -1/(1+r), which gives the Li2 proof. For n≥5 the relation is a cubic or higher in t. Still numeric only.



2026-11-22: second attempt, still not proved. Tried the symmetric quotient u=X+t, v=Xt (rational for n=5: (2u+1)v=(u+1)(u^2+1)) with r=X/t. Norm identities N(1+r)=u^2/v and N(1-r)=-D/v (D=u^2-4v) give r∧v ≡ 2 r∧u ≡ r∧D mod Steinberg, but these hold on ANY curve, so they carry no information about this one. A proof along this route needs an explicit Steinberg decomposition of r∧(u-α) over a cyclotomic field. Not done, even for n=5. For n≥7 the residual polynomial has v^2 terms, so the quotient is not visibly rational; its genus was not checked. Numeric only.

2026-11-22 n=5 computer algebra (scripts: /mnt/project-files/epic-n2/pi20-n5/). The residual curve sum_{i+j<=3} X^i t^j = 0 is an ELLIPTIC curve E (genus 1), not rational. (1) Regulator: eta(X,t) integrates to 0 (to 1e-20) on loops around branch-point pairs and on |t|=r lifts, so {X,t} is plausibly 0 in K2(E) tensor Q. (2) Exact result: with S = 15 points of E over Q(i) (coordinates in {0,+-1,+-i,inf}; 34 lines meet E only in S; 273 pencil relations, rank 72), X wedge t lies in the Q-span of the Steinberg elements f wedge (1-f) MODULO CONSTANTS. Exact rational solution found, 71 terms, denominators up to 1820. Not sparse. (3) What this does NOT give: I(1) then equals a Li2 combination at the fiber point (r,1), r^3+2r^2+3r+4=0, which is not in S. So pi^2/20 reduces to a dilogarithm identity over Q(i,r), i.e. the fiber element must be torsion in the Bloch group. Not shown. Constant wedge terms also not yet tracked. Status: still numeric only.

2026-11-22 (b): Numerically I_n(1)=pi^2/(4n) holds for n=3,5,7,9 to 18 digits (gn.py). For even n the branch construction does not apply. Equivalent forms: (i) since pi^2/(4n) = int_0^1 log((1+u^n)/(1-u^n)) du/u, the claim is int_0^1 [log y(t) - log((1+t^n)/(1-t^n))] dt/t = 0. (ii) Separable area: in a=-log t, b=log y, I = area{(a,b)>0 : A1(b) < A2(a)}, where A1(b)=log((1+e^{nb})/(1+e^b)) and A2(a)=log((1-e^{-na})/(1-e^{-a})). The target is (1/n) area{a < -log tanh(b/2)}. Since the result holds for every odd n, the per-n K2/Bloch route (n=5: an elliptic curve plus a cubic-field identity) is probably the wrong level. A uniform argument on form (ii) is the better bet.

2026-11-22 (c): KEY. In the separable-area form, I(n) = area{A1(b)<A2(a)} = pi^2/(4n) holds for ALL REAL n>1, not just odd integers. Checked n=2, 2.5, 3, 4, 5, 6.3 to ~1e-9 (rn.py). n=2 is a rational curve, t = y(y-1)/(y+1), and gives pi^2/8 to 30 digits. Suggested proof: show d/dn [n*area(n)] = 0 uniformly (Euler-operator / boundary-variation argument), with n=2 or n->1+ as the base case. Partial: n*area'(n) = -2*area + int_Gamma (E Phi)/|grad F| ds, where Phi(a,b) = log((1-e^{-a})/(1+e^b)), E = a d_a + b d_b, F = Phi(n p) - Phi(p). So the claim is equivalent to int_Gamma (E Phi)/|grad F| ds = area(n).

2026-11-22 (d) uniform route, no proof yet. (1) Log-scale form: with f(x)=x/(e^x-1) (Bose) and g(x)=x/(1+e^{-x}), the claim n*area(n) = pi^2/4 is the statement area{(a,b)>0 : (g*k_w)(b) < (f*k_w)(a)} = pi^2/4 for every w = log n >= 0. Here k_w is the symmetric box kernel of width w in log scale (Mellin convolution). (2) The w->0 case is a single transcendental identity, still unproved: area{a/(e^a-1) > b/(1+e^{-b})} = pi^2/4 (numerically 2.46740 incl. tail). (3) A Gaussian log-kernel in place of the box BREAKS invariance (sigma=0.3: 0.9984; sigma=0.7: 0.950 x pi^2/4; ker.py), so the box/geometric-sum structure is essential, not a generic smoothing invariance. (4) The off-diagonal family (1+y^m)/(1+y) = (1-t^n)/(1-t) is not pi^2-rational in general: (3,2)=pi^2/15, (2,3)=0.15520 pi^2, (5,2)=0.034697 pi^2 (mn.py).

2026-11-22 (e) 'try both', no proof. d/dn route: with chi(a)=-log(1-e^{-a}), phi(b)=log(1+e^b), EH = a chi'(a) + b phi'(b), and the curve parametrised by lambda = A2(a) = A1(b) in (0, log n), the claim d/dn[n*area(n)] = 0 is EXACTLY equivalent to Int_0^{log n} [EH(a,b) + EH(na,nb)] a'(lambda) b'(lambda) dlambda = 0. Numerically 1e-11 at n=5 (d2.py). The integrand is not antisymmetric under lambda -> log n - lambda. Writing u = U/A2', v = V/A1', it is the line integral of u(a) db + v(b) da along the curve; no simple potential found (u, v are not affine). Base case at n -> 1 also not proved. Library: arxiv-2506.10206 (beta-integral dilog identities, Legendre chi_2) is the nearest held source; pi^2/4 = 2 chi_2(1) is the target constant. Not applied yet. NOTE: n=2 and n=3 are rational curves and are proved classically (pi^2/8, pi^2/12), so the d/dn route only needs the derivative identity, not the n->1 base.

## 2026-11-22 tracker hygiene (qou-w3yy, owner-approved)

Parent set to `qou-gwte`: no parent (fell into roadmap Miscellaneous). No change to this bean's scope or status.

_2026-12-22T20:00:13Z_ — Claimed by claude/project-thread-b1d7sm — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PROOF FOUND of I_n(1) = pi^2/(4n), for every real n > 1 (numerics agree to 22 digits at n = 2.5, 5); Lean in progress.
Curve: (1-t^n)/(1-t) = (1+y^n)/(1+y), 0<t<1, y>1; a = -log t, b = log y, J = area under b(a).
Put kappa = (1-t)/(1+y) = (1-t^n)/(1+y^n) and theta = (a + kappa b) dkappa/(kappa(1-kappa)). Since dkappa/(kappa(1-kappa)) = dlog((1-t)/(t+y)) and dkappa/(1-kappa) = -dlog((t+y)/(1+y)),
theta = a dlog(1-t) + b dlog(1+y) - (a+b) dlog(t+y) = dG + b da, where G(a,b) = P(a) - E(b) + E(a+b) - ab, P' = a/(e^a - 1), E' = c/(e^c + 1).
kappa is the same at (a,b) and (na,nb), and theta is linear in (a,b), so theta(na,nb) = n theta(a,b). Integrating along the curve: Delta G(na,nb) + n^2 J = n (Delta G(a,b) + J).
At a=0 (b finite) G = 0; at a -> infinity, b -> 0, G -> P(inf) + E(inf) = pi^2/6 + pi^2/12 = pi^2/4, for both points. Hence (n^2 - n) J = (n-1) pi^2/4.
This settles the side identity only. The bean's main goal (the connection on E_i) stays open.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

LEAN DONE for the side identity: QOU/Transcendental/MathlibExt/TwoPowerCurveArea.lean (TwoPowerCurve.integral_log_div_eq, every real n > 1; exists_isPowerCurve, IsPowerCurve.integrableOn), standard axioms, 14 ratchets clean. Patch: /mnt/project-files/open-conjectures-lane/two-power-curve-area.patch (on top of six-one-recursion.patch). Awaits the owner's card, issue #17575. The bean's main goal, the connection on E_i, stays open; released to todo.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Correction: the curve-area theorem has its own issue, #17606 (not #17575). Owner approved one PR for it, 2026-12-22 20:29Z.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PR #17699 opened for the curve area (n = 5 is this bean's integral). The main question stays open.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

The pi^2/(4n) curve area theorem is on main (PR #17699, merged 2026-12-22 23:25 UTC, issue #17606, DR-1915). The bean stays open for its other items.
