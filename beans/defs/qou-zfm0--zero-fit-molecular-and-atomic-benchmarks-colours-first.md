---
# qou-zfm0
$schema: bean/1.0.0
title: Zero-fit molecular and atomic benchmarks (colours first)
status: todo
type: epic
priority: high
tags:
    - zero-fit-benchmarks
    - github-issue
created_at: 2026-12-11T19:20:00Z
updated_at: 2026-12-22T11:22:39Z
parent: qou-10v9
targets:
    - 'prop:rydberg-scale-balance'
    - 'prop:rydberg-content-ladder'
    - 'conj:organic-gb-confinement-toolbox-hypothesis'
    - 'prop:rydberg-qdim-ladder-not-rydberg'
---

Owner ask (Carl, 2026-12-11 18:49Z, thread "Plan zero-fit molecular benchmarks"): review an outside dataset survey and plan
zero-fit benchmarks; first question is whether the colours of H, H2O, O and C match; then everything else that can be predicted.

Epics, in order:
1. qou-zfe1 colour check: H Balmer, H2O overtones, O / O2 bands, C / C2 Swan bands.
2. qou-zfe2 NIST ASD atomic levels and lines.
3. qou-zfe3 HITRAN rovibrational lines.
4. qou-zfe4 CCCBDB geometry and thermochemistry.
5. qou-zfe5 Kovats retention indices (NIST WebBook).
6. qou-zfe6 METLIN SMRT reversed-phase retention.

Preregistration rule (all children): before the first run, commit a preregistration file naming the dimensionless observable, the QOU route and its status (Proved / Conditional / Selected), the dataset and version with record ids, and the pass test (tolerance or sign). Every route that was preregistered is reported; none is chosen by its miss. Measured values live only in comparison scripts and tables, never in Lean or narrative proofs. No fitted parameter beyond CAL-1/2/3.

Status on main (2026-12-11): only hydrogen's gross spectrum is predictable now (1/n^2 ladder from prop:rydberg-scale-balance +
prop:rydberg-content-ladder, scale from Form C alpha, Conditional). Molecular bond angles (Table 3.3b) and organic enthalpies
(conj:organic-gb-confinement-toolbox-hypothesis, Conditional) exist. No vibrational, multi-electron term-energy,
intermolecular or solvation derivation exists in the corpus. The outside survey's chapter numbers and some claims
(q-Laplacian fine structure [l]_q[l+1]_q, q-Bessel vibrational ladders, methylene Hopf link free energy) are not in the
corpus; prop:rydberg-qdim-ladder-not-rydberg already rules out the [n]_q-deformed hydrogen ladder.

Licences (checked 2026-12-11): NIST ASD, CCCBDB and WebBook are Standard Reference Data, copyright secured under
15 U.S.C. 290e (not public domain): cite, use values as comparison targets, no bulk mirror in the public repo.
HITRAN: free, HITRANonline registration and citation policy; I found no CC BY statement. METLIN SMRT (figshare 8038913):
free, use and redistribution require citing Domingo-Almenara et al. 2019 (Nat. Commun., CC BY 4.0 article); confirm the
dataset licence field on download.


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Milestone demoted to an epic under qou-10v9; children unchanged.



Also tracks GitHub issue https://github.com/litlfred/qou/issues/13849 (#13849: Molecular colours: electronic transition energies (polyene, carbonyl family, diatomic bands), preregistered), linked 2026-12-22 when the owner chose "File all of them".
