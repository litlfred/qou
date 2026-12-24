# Why a graded character sum over n? The H_q gap, and the Hecke-only series H_sigma

Date 2026-12-06. Scope (a)/(b) as marked. **Conditional, never Derived.** No measured value is read, compared or wired. PR 12419, the N-table and the scorecards are not touched.
Preregistered first (before any run): `computations/probes/hq_gap/PREREGISTRATION.md`. Probe: `computations/probes/hq_gap/probe.py` (exact sympy, 27/27 pass, `probe_out.txt`). Lean: `folio/quantum-observable-universe/lean/QOU/QuantumObservableUniverses/HqGapAndHeckeSeries.lean` (`lean -DautoImplicit=false -s 65536`, exit 0, no `sorry`, axioms propext / Classical.choice / Quot.sound). Follows `docs/audits/2026-12-06-hq-derivation-attempt.md`, whose results are used, not repeated.

## 0. Literature first
- **Held in the library (sections tier, grep this session).** `arxiv-1909.06797` (Quantum Mechanics of Plancherel Growth) and `arxiv-2105.09342` (unitary matrix model for q-deformed Plancherel growth) treat the sum over the number of boxes n as a *grand canonical ensemble* with a fugacity z; this is the standard precedent for "a graded sum over n with a fugacity" in exactly the Schur-Weyl/Young-diagram setting. `arxiv-2106.07444` (Hecke category to the unipotent locus): its Proposition `molien` says the Hecke-trace weights should be *bivariate Molien series*. `arxiv-0911.4494` (geometry of Markov traces, sec. 6): Molien series with the exterior factor. Virial/cluster papers (`arxiv-1508.07379`, `s10955-022-02992-6`, `arxiv-nucl-th-0507033`) are the grand-canonical-versus-canonical background for the convergence question. None of them says "a vertex weight is a Hilbert series"; they give the *form* (fugacity-graded sum), not the vertex-weight identification.
- **Corpus.** Gibbs reading and its tested/untested list: `docs/audits/2026-12-06-weak-vertex-factor-on-neutron-q.md` (R-matrix eigenvalue tilt (q, -1/q) was listed *not tested*; tested here). Hilbert series and Molien identity: `computations/probes/fgl/H_PREREGISTRATION.md`, `MolienFakeDegree.lean` (fixed n, not graded). Prior derivation attempt: `2026-12-06-hq-derivation-attempt.md` (Pieri forces [n+1]; Hecke alone gives H_sigma). Beans: nothing found by name (`vertex.count`, `exponent 2`); no bean state consulted.
- Classical sources (standard statements, not re-opened): Sym(V) as the bosonic Fock space and the Molien series 1/det(1 - tg) (any invariant-theory text); Kassel, Chari-Pressley for V_n and [n+1]_q (`kassel1995`, `chari1994guide`).

## 1. Task 1: why would a vertex weight be a graded character sum over n?

### 1.1 The reading that makes it natural: a grand-canonical (Fock) partition function
All exact (probe P1.1-P1.3):
- sum_n t^n [n+1]_q = 1/((1 - tq)(1 - t/q)) = Tr_{Sym V}(t^N K), K = diag(q, 1/q). It is the **grand partition function of a free bosonic Fock space on V** at fugacity t (N = particle number, K the quantum-trace weight). The Plancherel-growth precedent (section 0) is the same device.
- The fusion recursion is the **K-transfer matrix**: M = [[ [2], -1 ], [1, 0]] has characteristic polynomial x^2 - [2]x + 1, eigenvalues q, 1/q; the first row of (1 - tM)^-1 applied to e_1 is 1/(1 - [2]t + t^2). So transfer-matrix, Pieri and Fock readings are one statement, not three arguments.
- Koszul dual: the fermionic Fock sum Z_F(t) = 1 + [2]t + t^2 satisfies Z_F(-t) Z_B(t) = 1.
- At t = -o: the sum converges iff q o < 1 iff q^3 - q^2 - q - 1 < 0 (exact, `1 - q o = -(q^3-q^2-q-1)/(q^2+1)`), i.e. for 1 < q < the real root of x^3 - x^2 - x - 1 (a root exists in (1,2) by the sign change f(1) < 0 < f(2)). Outside that, H_q is only the analytic continuation.

### 1.2 The exact extra premises (what would be needed)
Stated, not proved; each is independent of the Hecke relation and Wedderburn decomposition:
1. **Grand-canonical vertex.** The weak vertex couples to a variable number of quanta of V, summed with a fugacity (not a fixed n).
2. **Bosonic statistics.** Sym, not Lambda (Lambda gives the Koszul dual 1 + [2]t + t^2, a different weight; its t = -o value 1 - h + o^2 is decoy D4).
3. **K-weights, not sigma-eigenvalues.** The Fock weights are the Cartan K-eigenvalues (q, 1/q) of V, not the Hecke eigenvalues (q, -1/q) (otherwise Task 2's H_sigma).
4. **Fugacity t = -o.** Sign and coordinate: the fugacity is the hyperbolic coordinate o = tanh(ln q), with a *negative* sign. A formal variable has no reason to be this; this is the single least motivated premise.
5. **Modes, not vertices, give the exponent.** See 1.3.
6. **Convergence region** q^3 - q^2 - q - 1 < 0.

### 1.3 Key negative: the Gibbs vertex-count argument is NOT the Fock reading of H_q
The Gibbs audit shows the per-vertex factor is (uniform weight 1/2)/(Gibbs weight p), so (1/2)/p_+ = 1/(1+o) (up mode) and (1/2)/p_- = 1/(1-o) (down mode); Lean `gibbs_up`, `gibbs_down`.
- The Fock mode factor 1/(1 - t w) equals the Gibbs factor of the up mode iff t = -o/q, of the down mode iff t = o q (`fock_up`, `fock_down`). Their difference is exactly **-h**: t_+ - t_- = -(q - 1/q) (`fugacity_gap`).
- **No single fugacity reproduces both Gibbs mode factors unless q^2 = 1** (`no_common_fugacity`, generic field, `q^2+1 != 0`).
- Hence H_q (one fugacity t = -o, factors 1 + q o and 1 + o/q; Lean `hEval_factor`) is not the product of Gibbs factors. The Gibbs per-vertex factor 1/(1+o) is the up-mode Fock factor at t = -o/q, a *different fugacity*. The Gibbs two-vertex weight (1+o)^-2 is up-mode-twice; H_q is up-mode-and-down-mode at a common fugacity -o. They agree at q = 1 and through lambda^2 in ln (probe P1.6: ln H_q = -2 lambda + lambda^2 - lambda^3 + ..., ln (1+o)^-2 = -2 lambda + lambda^2 + 0 lambda^3 ...), and differ at lambda^3 (already known).
- So the exponent 2 means two different things: **dim V = 2 modes, one vertex** (Fock, H_q) or **two vertices, up mode each** (Gibbs, (1+o)^-2). The coincidence of 2 and 2 at dim V = 2 is exactly what the "exponent not derived" flag in the neutron audit records; it cannot be settled by this note. If the premise is "vertex count", H_q is the wrong object; if it is "mode count", the Gibbs uniform/Gibbs replacement is the wrong rule.

### 1.4 Verdict on Task 1
The graded sum over n has a clean natural home (grand-canonical Fock partition function, equivalently the K-transfer matrix) and a literature precedent for the *form* (Plancherel growth). What is missing is premise 1 (why the vertex is grand-canonical at all), premise 4 (fugacity -o), and the modes-versus-vertices choice. None is supplied by the axioms. Scope (b) for the negative in 1.3 (exact, general field); everything else is a statement of premises. **Conditional.**

## 2. Task 2: H_sigma = 1/(1 - h t - t^2), at t = -o: 1/(1 + h o - o^2)

H_sigma is the Molien series of the sigma-eigenvalue pair (q, -1/q) (complete symmetric functions of the Hecke eigenvalues; `hecke_series_mul` in the previous Lean file). Structural tests (preregistered; Lean and probe):

| test | H_sigma | H_q | (1+o)^-2 | result |
|---|---|---|---|---|
| value at o = 0 (q = 1) | 1 | 1 | 1 | all pass |
| bar parity at evaluation (q -> 1/q) | **even**: `hsEval_bar` | not even (bar image = left twin `hEval (-q)`, `hEval_bar_eq_neg`) | not even | H_sigma pass as symmetry, **but see below** |
| function of o alone | no (`hsEval_not_function_of_o`: changes by -2 h o under q -> -q) | no (previous audit N2) | yes | H_sigma = H_q on this |
| lambda-coefficient of ln (vertex-count tie k = 2) | **0** (D_sigma - 1 = h^2([2]-1)/[2]^2, `hsEval_sub_one`) | -2 | -2 | **H_sigma fails the tie** |
| q = 1 formal series | 1/(1 - t^2) | 1/(1 - t)^2 | 1/(1 - t)^2 | H_sigma differs |
| common Gibbs fugacity for its eigenvalue pair | needs o h = 0 (probe S2.6) | needs h = 0 (Lean) | n/a | no common fugacity for either |

Exact ln series (probe, lambda = ln q): ln H_q = -2 lambda + lambda^2 - lambda^3 + (11/6) lambda^4; ln H_sigma = -lambda^2 + lambda^4/6; ln (1+o)^-2 = -2 lambda + lambda^2 + 0 lambda^3 - (1/6) lambda^4 (series truncated at lambda^4).

Findings:
- **H_sigma fits the Gibbs vertex-count argument least.** It fails the first-order tie (no linear term: it is even in lambda, because it is bar-even), and the Gibbs matching of mode factors fails for its eigenvalue pair too (mismatch o h instead of h). Its q = 1 limit is the Molien series of the pair (1, -1), not 1/(1-t)^2.
- **Bar-evenness is a disqualifier here, not a merit.** The one-sided weak vertex is *handed*: W_R = (1+o)/2-type weight with left twin (1-o)-type, exchanged by the bar involution. A bar-even weight equals its own left twin, so it cannot encode chirality. This is the structural reason the Hecke eigenvalue series cannot be the one-sided vertex weight; it is the symmetric (left-right averaged) kind of object. (This is a structural reading, scope (a); not a proof that no handed Hecke weight exists.)
- Factorisation: H_sigma = 1/((1 + q o)(1 - o/q)) (`hsEval_factor`), versus H_q = 1/((1 + q o)(1 + o/q)); they share the up-mode factor and differ in the sign of the down mode.
- Exact rational values at q = 2 (o = 3/5, h = 3/2): H_q = 50/143, H_sigma = 50/77, (1+o)^-2 = 25/64, 1/(1-o^2) = 25/16; all pairwise distinct (Lean `hsEval_ne_hEval`, `hsEval_ne_one_add_oo_sq`, `hEval_ne_gibbs_two_mode`, `hEval_ne_one_add_oo_sq`).
- A single-term observation (probe, truncated at lambda^4 only): ln H_sigma equals -ln [1/(1-o^2)] through lambda^4, i.e. H_sigma agrees with (1 - o^2) at that order. Not tested further; do not extrapolate.

Ranking under the premises (structural only, no data): (1+o)^-2 fits the Gibbs vertex-count argument by construction (it *is* that argument with the replacement step assumed); H_q fits the Fock/grand-canonical reading and agrees with the former through lambda^2, but is a different object (1.3); H_sigma fits neither.

## 3. Candidate count and what is Conditional
Preregistered new candidates/decoys: H_sigma (C3) and decoys D1 (multiplicity-weighted Hecke), D2 (1/(1-o^2)), D3 (Fock at Gibbs-up fugacity), D4 (fermionic 1 - h + o^2), D5 (Sym in q^2): **6 new**, all pairwise distinct from H_q and (1+o)^-2 at q = 2 (exact). The neutron thread's fixed set is **N = 12** and already contains H_q and (1+o)^-2; **nothing here is scanned against any observable, so N stays 12**. If any of the 6 were scanned alongside, the total would be 12 + 6 = 18 and each must be counted before looking.

## 4. Negatives and open
Negatives held: (N-a) no single fugacity makes both Gibbs mode factors a Fock product at q != 1 (exact); (N-b) H_sigma fails the first-order vertex-count tie; (N-c) H_sigma is bar-even, hence cannot be handed; (N-d) H_sigma is not a function of o. Nothing preregistered was false. Open (premises, not derived): grand-canonical vertex; fugacity -o and its sign; modes-versus-vertices; the "replace Gibbs by uniform" step. Status: **Conditional**; no instance of `HilbertSeriesVertexWeight` is provided; nothing wired.

## 5. Not done
No measured data. Books not re-opened. The new Lean file is a library file, not registered in a manifest, verified lean-direct only (no sweep). Beans not consulted or created. The ln series were truncated at lambda^4.
