# Conjecture audit, chunk M2 (mass theory), 2026-11-28

Part of the critical conjecture audit (brief: `/mnt/project-files/conjecture-audit-2026-11-28/brief.md`). Chunk M2 covers 47 blocks under `folio/quantum-observable-universe/mass-theory/`. Each block gets one verdict. Nothing is deleted: blocks judged unfit carry a `deprecated` authorNote dated 2026-11-28; the rest carry an audit `note`. No axiom, core definition or $q_0$ was changed.

## Summary

| verdict | blocks |
|---|---|
| NOT-A-CONJECTURE | 14 |
| FALSE | 9 |
| VACUOUS-LEAN | 5 |
| EMPIRICAL-IN-STATEMENT | 4 |
| KNOWN-THEOREM | 4 |
| INTENT-MISMATCH | 3 |
| ALREADY-RETIRED | 3 |
| KNOWN-CONJECTURE | 2 |
| UNFORMALIZED | 2 |
| OK | 1 |

Actions: 21 retired, 23 audit notes, 3 already retired.

## New Lean (all checked with `scripts/lean-verify.sh`: exit 0, sorry-free)

- `conj-rho-prefactor-structural.lean`: `qIntFive`, `five_le_qIntFive` ($[5]_q \ge 5$ for real $q \ne 0$), `rho_prefactor_refuted_deuteron` (the deuteron data $\rho=1$, $d_{\lambda^*}=5$ break the rule for every real $q \ne 0$).
- `conj-psd-trace-orthogonality.lean`: `emptyDecomp`, `psdTraceOrthogonalityHolds_vacuous` (the carrier is inhabited by empty families).
- `reeb-linking-cwf-normalization.lean`: `reebLinkingCWF_real` (inhabited over ℝ by $z/\sqrt{1+z^2}$), `not_nonempty_reebLinkingCWF_rat` (empty over ℚ).
- `tau-all-orders-bridge.lean`: `tauDistinctInvariants_of_finite_support`, `tau_all_orders_bridge_of_finite_support` (if $\alpha$ is eventually zero and $\kappa$ is not, hypothesis (2) holds).

Witnesses are `theorem` or `def`, never `instance`, so nothing downstream picks them up. Each of the four blocks gets a "Lean statement." paragraph in its .md.

## Cross-cutting findings

- **Stale CAL-2 relation.** Several blocks (im-q-physical-role, kashaev-volume-conjecture, reidemeister-mass-invariance, three-calibration-inputs, topological-mass-formula) still use $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_q^2$, which Carl ruled a stale leftover (2026-11-28). Flagged only: the $q_0$ pin migration belongs to the tau thread, and changes to $q_0$ need Carl.
- **Superseded lepton words.** lepton-tower-h-n-plus-1-branching and lepton-mass-tower-canonical use the old words; the ruling is e = Hopf, μ = T(2,4), τ = Whitehead.
- **Empirical values in statements.** CODATA, AME or semi-empirical mass formula numbers sit inside several statements; those are retired, per the rule that empirical values do not enter formal statements.
- **Vacuous carriers.** Many classes have free fields with no tie to the mathematics they name (see the VACUOUS-LEAN rows, and the note on stokes-dt-bps-bridge from another thread: it needs Borel resummation, bean qou-vr3q).
- **topological-mass-formula.ts** has two `authorNotes` keys (pre-existing); only the second takes effect, so the audit note went into that one. Merging the two is left for a cleanup.
- **wedderburn-bratteli-recursion** is a proved theorem demoted only by cascade. Carl tapped promotion (2026-12-04); it is now `prop:wedderburn-bratteli-recursion`.

## Table

| # | label | verdict | reason | action |
|---|---|---|---|---|
| 1 | `conj:im-q-physical-role` | NOT-A-CONJECTURE | A catalogue of three candidate roles for Im q, not one claim; the Lean is a free-observable class, and the md still quotes the stale CAL-2 ratio 206.77. | Audit note added |
| 2 | `conj:lepton-tower-h-n-plus-1-branching` | NOT-A-CONJECTURE | A fit of xi_m to CODATA lepton ratios (xi_3 is 0.79% off) on the 4_1 / 10_43 words, which the lepton-word ruling (e = Hopf, mu = T(2,4), tau = Whitehead) supersedes. | Retired (deprecated note, block kept) |
| 3 | `conj:psd-trace-orthogonality` | VACUOUS-LEAN | The carrier is met by two empty families (theorem psdTraceOrthogonalityHolds_vacuous); the md disjointness is immediate from row counts, and the growth claim rests on two points at q0 (A = 4, 6). | Audit note added; Lean vacuity witness added |
| 4 | `conj:rho-k-pair-gen-canonical-form` | EMPIRICAL-IN-STATEMENT | The statement carries the CODATA physical mass and is a sub-percent fit, not a derived identity. | Retired (deprecated note, block kept) |
| 5 | `conj:rho-prefactor-structural` | FALSE | Its own deuteron data refute it: rho = 1 but [5]_q >= 5 for every real q != 0 (theorem rho_prefactor_refuted_deuteron); the instances pass only through the placeholder q_int := fun _ => rho. | Retired (deprecated note, block kept); Lean refutation added |
| 6 | `conj:isospin-from-canonical-bowtie` | NOT-A-CONJECTURE | A 305 ppm fit; the class holds whenever ratio := formula, so it asserts nothing. | Retired (deprecated note, block kept) |
| 7 | `conj:jet-convergence-classical-limit` | VACUOUS-LEAN | a and a_infty are free fields and a_k is never defined; the md claims an O(1/sqrt k) rate stronger than what is proved at q = 1. | Audit note added |
| 8 | `conj:jet-filtered-knot-factor` | INTENT-MISMATCH | Its own md shows a(Z,N) is not a function for A >= 3 (4 and 30 distinct Jones values), so the statement is ill-posed; the Lean is vacuous. | Retired (deprecated note, block kept) |
| 9 | `conj:jet-prefix-gb-filtration` | ALREADY-RETIRED | A definition, already demoted and marked named-not-asserted. | None (already retired) |
| 10 | `conj:jet-tower-uniform-delta-max` | VACUOUS-LEAN | The class has a trivial instance with delta identically 0. | Audit note added |
| 11 | `conj:joint-galois-braid-action` | FALSE | The bar involution does not commute with the braid action: bar(T_1 . 1) = T_1^{-1} != T_1 . bar(1); the S_5 regular-representation clause on Q(zeta_5) is malformed; the Lean class has free types. | Retired (deprecated note, block kept) |
| 12 | `conj:joint-tower-sdp-confinement` | NOT-A-CONJECTURE | A design specification for an SDP optimisation; the Lean carries only data well-formedness. | Audit note added |
| 13 | `conj:kashaev-density-equals-sdp-multiplicity` | EMPIRICAL-IN-STATEMENT | Values are hand-assigned (manual historical volume match) on two points, and 4He gives 1.889, not an integer. | Retired (deprecated note, block kept) |
| 14 | `conj:kashaev-volume-conjecture` | KNOWN-CONJECTURE | Kashaev 1997 / Murakami-Murakami 2001; the Lean is vacuous beyond the proved 4_1 and Borromean anchors; the general form uses the simplicial volume v_3\|\|K\|\|, not 'RHS vanishes when not hyperbolic', and the docstring cites the stale CAL-2 relation. | Audit note added |
| 15 | `conj:knot-factor-frobenius-pairing` | KNOWN-THEOREM | The braid half is proved in-repo (markov_trace_eq_tau_mul_knotFactor); the binding half is a definition compared with AME, with E_0 fixed by neutron beta decay, an empirical value. | Audit note added |
| 16 | `conj:lepton-mass-tower-canonical` | NOT-A-CONJECTURE | An 'exists a formula' claim with a free class and a def ... : True; superseded by def:mass-identity and the lepton-word ruling. | Retired (deprecated note, block kept) |
| 17 | `conj:lifted-crossing-locality` | VACUOUS-LEAN | Trivial instance and 'lifted' is undefined; under the crossing-change reading it is false in H_2 (eta ratios 1/(hz+1) vs z/((h^2+1)z+h) differ unless h(hz+1-z^2) = 0). | Audit note added |
| 18 | `conj:mass-categorical-descent` | INTENT-MISMATCH | M and Phi are undefined, the statement names semi-empirical mass-formula terms, and the Lean is a tautological sum split. | Retired (deprecated note, block kept) |
| 19 | `conj:mass-formula-regime-switching` | NOT-A-CONJECTURE | A per-case dispatch fit; the Lean hardcodes AME values. | Retired (deprecated note, block kept) |
| 20 | `conj:mass-volume-factorization` | FALSE | For the electron Vol(Hopf) = 0 would give m_e = 0, but def:mass-identity gives m_e = [4]/q^3 != 0; per-isotope fit with two Lean axioms and a trivial instance using CODATA m_e; md already says superseded. | Retired (deprecated note, block kept) |
| 21 | `conj:nuclear-knot-classification` | ALREADY-RETIRED | Deprecated 2026-11-21; the recorded numbers check out. | None (already retired) |
| 22 | `conj:pachner-pentagon-borromean` | INTENT-MISMATCH | Pachner invariance makes the difference between decompositions 0, which contradicts the claimed -3/4; the Lean is vacuous. | Retired (deprecated note, block kept) |
| 23 | `conj:partition-sum-proton-residual` | FALSE | Against the live tower the residual is -12 m_e by construction, not +2.497 m_e; the 12 is a fit and invDimPartitionSum is a stub returning 0. | Retired (deprecated note, block kept) |
| 24 | `conj:phi-q-categorical-truncation` | FALSE | Split: the centre-projection part is proved (prop:cell-depth-truncation items 1-3); the second equality is false (item 5); the Lean is a tautological truncation. | Audit note added |
| 25 | `conj:phi-q-wkb-greens-function` | KNOWN-THEOREM | The hbar^0 term is the known +-1/2 log(1-x) of the q-Pochhammer asymptotics (Zagier; checked at x = 0.3), so the conjecture reduces to det D_nabla\|_x = (1-x)^{+-1}; the Lean placeholders are opaque. | Audit note added |
| 26 | `conj:poincare-lefschetz-borromean` | KNOWN-THEOREM | Poincare-Lefschetz duality plus the tautology int vol = Vol; the md wrongly calls H^3(M) the top cohomology of an open manifold. Relabel as a remark. | Audit note added |
| 27 | `conj:q-beta-radius-of-convergence-gate` | EMPIRICAL-IN-STATEMENT | c_k for k >= 4 are calibrated to CODATA, u_substrate is a decimal at the stale pin, and the Lean has two axioms. | Retired (deprecated note, block kept) |
| 28 | `conj:q-integer-mass-formula` | NOT-A-CONJECTURE | Coefficients fitted to the semi-empirical mass formula (the Lean docstring says they are not derived); the class is proved uninhabitable. | Retired (deprecated note, block kept) |
| 29 | `conj:qdifference-kernel-prolongation-symbol` | UNFORMALIZED | The prolongation operator is not constructed; the Lean has free kernel and symbol; several partial refutations already recorded. | Audit note added |
| 30 | `conj:quantum-dilogarithm-stratified` | FALSE | As a truncation consequence: with Phi_q(z) the scalar product, Phi_q(z) tr(T_w) != Phi_q^{[<=k*]}(z) tr(T_w) (same as prop:cell-depth-truncation item 5); the rest is definitional. | Audit note added |
| 31 | `conj:reeb-linking-cwf-normalization` | VACUOUS-LEAN | Inhabited over R by z/sqrt(1+z^2) and empty over Q (theorems reebLinkingCWF_real, not_nonempty_reebLinkingCWF_rat); the physical identification is unformalized and rests on a near-match. | Audit note added; Lean witnesses (ℝ inhabited, ℚ empty) added |
| 32 | `conj:reidemeister-mass-invariance` | NOT-A-CONJECTURE | A physical reading of Reidemeister invariance; exact R-II invariance of the unframed weight is false (Delta = (q - q^{-1}) eps != 0); the md uses the stale Vol(4_1)/hbar_q^2 relation and rho_q. | Audit note added |
| 33 | `conj:shared-denominator-cusp-holonomy` | FALSE | As stated the RHS does not depend on x, so x = 0 is a counterexample; root counts also mismatch cusps (m004: 2 roots, 1 cusp; L6a4: 8 roots, 3 cusps). | Audit note added |
| 34 | `conj:sigma-shell-from-beta-chain-derivation` | FALSE | Its own theorem makes the shell term identically 0 under convention D, against a benchmark of 0.0012; the Float-valued forall class is uninhabitable. | Retired (deprecated note, block kept) |
| 35 | `conj:six-term-mass-formula-complete` | NOT-A-CONJECTURE | A definition / index of the six terms; superseded by def:mass-identity. | Audit note added |
| 36 | `conj:six-term-per-derivation-weights` | EMPIRICAL-IN-STATEMENT | A definition whose E_{0,beta} is the CODATA Q_beta; the Lean file is import-only; binding errors are large (4He -69%). | Retired (deprecated note, block kept) |
| 37 | `conj:staircase-ew-residual` | FALSE | At k = 2 the word is the identity, so the ratio is 1, not q^{1/3}; at k = 4 it is 0.14% off at q0; the exponent is selected, and the Lean scale is a free parameter. | Retired (deprecated note, block kept) |
| 38 | `conj:stokes-dt-bps-bridge` | KNOWN-CONJECTURE | GGM Conjecture 3(d) plus a physics identification; the Lean class has three free integer fields (VACUOUS-LEAN, needs Borel resummation, bean qou-vr3q); the 'theorem for 4_1' note contradicts the md. | Audit note added |
| 39 | `conj:tau-all-orders-bridge` | OK | The dichotomy is decided by support: if alpha is eventually zero and kappa is not, hypothesis (2) holds (theorem tau_all_orders_bridge_of_finite_support); open only for the actual Borromean supports. | Audit note added; Lean theorem added |
| 40 | `conj:terms-2-6-higher-operations` | NOT-A-CONJECTURE | Defines Terms 2 and 6; Term 6 residues at roots of unity are ill-posed since \|q\| = 1 is a natural boundary; the Lean is vacuous. | Audit note added |
| 41 | `conj:three-calibration-inputs` | NOT-A-CONJECTURE | A meta-claim over an undefined set of observables; the Lean value is free; it cites the stale CAL-2 pin for q0 (flag only, q0 changes need Carl). | Audit note added |
| 42 | `conj:topological-mass-formula` | NOT-A-CONJECTURE | The rho_q = 1/hbar_q^2 ansatz with the stale Vol(4_1)/hbar_q^2 relation; Step 2 misattributes KMM; only Step 3 is proved. | Retired (deprecated note, block kept) |
| 43 | `conj:two-filtration-bridge-general` | NOT-A-CONJECTURE | Restates a definition; the Lean is a self-assuming projection. | Retired (deprecated note, block kept) |
| 44 | `conj:two-filtration-bridge` | UNFORMALIZED | The 'canonical lift' is undefined; the Lean has free dII and isChiralPair. | Audit note added |
| 45 | `conj:weak-symmetric-normalization` | ALREADY-RETIRED | Already deprecated; the identity is trivial algebra. | None (already retired) |
| 46 | `conj:wedderburn-bratteli-recursion` | KNOWN-THEOREM | Proved sorry-free in Lean and the normalisation checks at n = 3; demoted only by cascade. Promoted back to a proposition on Carl's tap (2026-12-04). | Promoted to `prop:wedderburn-bratteli-recursion`; dropped the citational edge to `conj:alpha-k-derivation-procedure` |
| 47 | `conj:z-eq-n-rho-correction` | NOT-A-CONJECTURE | An empirical regularity; the Lean bindingEnergy is a free field. | Retired (deprecated note, block kept) |
