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
updated_at: 2027-01-01T05:18:00Z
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

## Pass-2 Deferred / Future Benchmarks (2027-01-01, Owner Option B)

Active zero-fit benchmark epics remain **`qou-zfe1`** (colours of H, H2O, O/O2, C), **`qou-zfe2`** (NIST ASD atomic levels), and **`qou-zfe3`** (HITRAN rovibrational lines). The following three speculative chemistry/chromatography epics were merged here and deprecated (`scrapped`) until dispersion/solvation is derived:

| Deprecated Epic | Children Archived | Dataset & Deferred Scope / Blocker |
|---|---|---|
| `qou-zfe4` | `qou-zf4b` | NIST CCCBDB (SRD 101) AXnEm geometries & organic-toolbox enthalpies (conditional on `conj:organic-gb-confinement-toolbox-hypothesis`; H2S sp3/pure-p switch selected, bond lengths unpredicted). |
| `qou-zfe5` | `qou-zf5a`, `qou-zf5b` | NIST WebBook Kovats alkane retention indices (`I_x - I_y` on squalane; C6 isomer elution-order sign test). Blocked on deriving intermolecular London dispersion (`C_6` / polarizability ratios) and finite-$T$ solvation free energy (`qou-zf5a`). |
| `qou-zfe6` | `qou-zf6a` | METLIN SMRT (~80k reversed-phase C18 pairwise elution order, Domingo-Almenara 2019). Blocked behind `qou-zfe5` plus aqueous solvation and the hydrophobic effect. |


## 2027-01-01 18:2xZ claimed (thread "Mine new main merges and restart siblings")
Sorting conj:organic-gb-confinement-toolbox-hypothesis under the owner's 2027-01-01 rule (choice or programme -> definition; reading -> remark; proved fact plus reading -> proposition plus remark; real open question stays). Content change goes to the owner on a card before any PR.
