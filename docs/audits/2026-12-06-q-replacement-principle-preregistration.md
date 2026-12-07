# Preregistration: which classical counts may be replaced by quantum dimensions? (written before any replacement is run)

Date 2026-12-06. Scope (a). Status: **PREREGISTRATION ONLY. No replacement below has been run, computed or compared with any measured value.** Companion to `computations/probes/fgl/H_PREREGISTRATION.md` and the block `conj:hilbert-series-vertex-weight` (`folio/quantum-observable-universe/quantum-observable-universes/hilbert-series-vertex-weight.md`; Lean `hilbert-series-vertex-weight.lean`, sorry-free). Owner-approved follow-up 2026-12-06. Nothing here is Derived; every outcome is at most Conditional. The N-table and PR 12419 are not edited by this document.

## 0. Selection disclosure (read first)

I (the agent writing the H_q candidate, `computations/probes/fgl/H_PREREGISTRATION.md`) **had seen the neutron probe's target F_req = 0.824947 before H_q was derived.** H_q was derived from the Hilbert series of Sym(V_2), not from F_req, and `H_probe.py` compares nothing with F_req (its only numeric line is marked REPORT ONLY). But the candidate was proposed by someone who knew the target, so relative to the neutron thread's own scan H_q is a **post-hoc candidate**. The three replacements below (Pauli cap, n-p unit, shell degeneracy) were chosen because they are the three places the corpus already carries a classical integer next to a quantum object (section 4 lists the files); they were chosen **before** looking at any residual they might change, but I have seen the residual tables of the gap audits (`docs/audits/2026-12-06-binding-gaps-status.md`), so no selection here is claimed blind.

## 1. Literature first

- Molien series of Sym(V) for a group acting on V: 1/det(1 - t g) averaged; for SL_2 acting on V_2 the Hilbert series of Sym(V_2) is sum (n+1) t^n = (1-t)^-2 because Sym^n(V_2) = V_n, dim n+1. Standard (Kassel, *Quantum Groups*, key `kassel1995`, in `folio/references/`; Jantzen, `jantzen2003`; Chari-Pressley, `chari1994guide`). The quantum dimension of the (type 1) irreducible V_n of U_q(sl_2) is [n+1]_q (same sources). I did not re-open these books this session; the statements are the standard ones and the Lean in the block proves the generating-function content independently of them.
- Library grep (`library/INDEX.md` for "Kassel", "Molien", "Hilbert series", "quantum groups"): no hit. Not a statement that the topic is absent from the 576 directories: the `ocr/` tier and section text were not searched this session.
- Corpus prior art found for the Dirac-side form of the shell candidate: `docs/audits/2026-12-04-bring-su2-weyl-deformation-duality.md` lines 231-233 record that the q-integer candidate d_j = 2[2j+1]/(q + q^-1) gives unbounded commutators [D, pi(a)] (scope (a), on the spectral-triple side). This is a negative for one spectral-triple embedding of R3, not for R3 as a counting replacement.

## 2. The principle, stated once

**Q-replacement principle (candidate, Conditional).** A classical integer c appearing in a formula may be replaced by a quantum object c_q only if c is the dimension of a specified irreducible representation, or the n-th coefficient of the graded Hilbert series of a specified algebra, in which case c_q is the quantum dimension of the same object. A classical integer that is a count (a port count, a vertex degree, a group order) stays a count.

This is a rule about the **type of the integer**, decided from structure. It does not look at any measured value.

## 3. The structural test (identical for every candidate; exact, no data)

For a candidate (c -> c_q) with named object O (an irrep V_n of U_q(sl_2), or a graded piece of Sym(V_2)):

- **S1 identification.** c = dim O, as an exact integer, and O is named before the test. Fail if O cannot be named.
- **S2 quantum dimension.** c_q = qdim O, computed exactly: qdim V_n = [n+1]_q, equivalently the n-th coefficient of the generating series that satisfies series x (1 - [2] t + t^2) = 1 (proved: `hilbertSeries_mul`). Fail if c_q differs from this as a Laurent polynomial in q.
- **S3 classical limit.** c_q at q = 1 equals c. (Proved for [n]: `qnum_one`.)
- **S4 bar parity.** c_q is invariant under q -> 1/q. (A dimension is bar-even.)
- **S5 role.** The place where c occurs is a place where a dimension is used as a dimension (a multiplicity, a trace of the identity, a count of states of a representation). If c occurs as a ratio to an integer that is a graph degree, the candidate is recorded **PARTIAL**: S1-S4 apply to the numerator only.

Outcomes: **PASS** (S1-S5 hold), **FAIL** (any of S1-S4 fails), **UNDETERMINED** (S1 or S5 cannot be decided from the corpus's own definitions). UNDETERMINED is a legal and expected outcome; it is not upgraded to PASS by a good-looking number.

All of S1-S4 are decidable by exact rational-function algebra (sympy `cancel`, or the Lean `qnum` recursion). **No measured value is an input to any of S1-S5.**

## 4. The candidates

For each: classical object and where it lives; quantum replacement; structural reason; decoy that must FAIL; the pass/fail reading.

### R0. H_q, the one-sided vertex weight

- *Classical object.* (1 + o)^-2, the Hilbert series of Sym(V_2) at t = -o (coefficient n+1 = dim of spin n/2). Lives in: `docs/audits/2026-12-06-quantum-hyperbolic-functions-and-formal-group-laws.md` (sections 1 and 4, vertex factors (1 +- o)^a), `computations/probes/fgl/H_PREREGISTRATION.md`, `computations/probes/fgl/T123_PREREGISTRATION.md`, Lean `QOU/Confinement/WeakVertexLeftProjector.lean` and `ConventionDLineWeights.lean` (`OneSidedWeakVertex`).
- *Replacement.* H_q(o) = sum (-1)^n [n+1]_q o^n = 1/((1 + qo)(1 + o/q)) = 1/(1 + h + o^2).
- *Structural reason.* Coefficient n+1 is dim Sym^n(V_2) = dim V_n; its quantum dimension is [n+1]_q.
- *Decoy (must FAIL S2).* The classical coefficients n+1 kept at q != 1; and the series with coefficients (-1)^n [n+1]_{q^2}. Neither satisfies series x (1 + [2]_q o + o^2) = 1.
- *Pass/fail.* PASS iff S1-S4 hold for every n up to a stated bound and the closed form follows. Already established by the Lean block for the identity (S2, S3, S4 for the series); S1 (that the vertex weight IS this series) is the conjecture and is **not** decided here.

### R1. Pauli cap 3 in min(1, 3/deg)

- *Classical object.* The three-strand per-vertex port budget cap(v) = min(1, 3/deg(v)). Lives in: `computations/tetrahedral_3d_simplicial_binding.py` lines 38-40 (`CAP_PORTS = 3`) and its docstring line 23; `computations/mass_table_comprehensive.py` lines 673 and 1080; `docs/audits/2026-12-05-port-cap-is-the-valence-budget.md` line 11; the row "port cap min(1, 3/deg)" of `docs/audits/2026-12-05-q-deformation-audit-of-binding-coefficients.md` (recorded there as "no q-version defined; a count of ports"); `docs/audits/2026-12-06-hyperbolic-braid-invariants-for-gaps.md` section 4 row "Pauli cap" (the algebra gives a two-row cap on shapes, y_(1^3) = 0, not a strand count per site).
- *Replacement.* 3 -> [3]_q = q^2 + 1 + q^-2, giving min(1, [3]_q/deg).
- *Structural reason (the only one available).* 3 = dim Sym^2(V_2) = dim V_2 (spin 1).
- *Decoy (must FAIL S2).* [2]_q + 1 = q + 1 + q^-1 (bar-even, equals 3 at q = 1, but is not qdim of any irrep); also q^3 (fails S4).
- *Pass/fail.* S1: is the 3 the dimension of an irrep? In the corpus it is a count of strands (a valence budget), so S1 is **UNDETERMINED at best**, and S5 gives **PARTIAL** because deg is an integer graph degree. The prediction of the principle, stated now: **R1 will not PASS** (the corpus's own classification of 3 is a count). If it were nevertheless run, the denominator deg stays an integer.

### R2. The n-p strong-unit factor 2

- *Classical object.* The constant 2 in the n-p strong unit (the "N table" row). Lives in: `docs/audits/2026-12-06-hyperbolic-braid-invariants-for-gaps.md` section 4 row "n-p strong unit x2" (a constant 2 can come from 2, [2] or 1/z_D); `docs/audits/2026-12-06-order-12-ideals-and-duals.md` section 8 item 3 (claim: the 2 is dim V_2 or |Z_2| of <#>); `docs/audits/2026-12-05-mass-accuracy-gap-status.md` row Delta_pn ("n-p size, unit U(q0)"). Not edited here.
- *Replacement.* 2 -> [2]_q = q + q^-1.
- *Structural reason.* 2 = dim V_2 (the isospin doublet, or the fundamental of U_q(sl_2)).
- *Decoys (must FAIL).* 1/z_D with z_D = q^3/(q^2+1): equals 2 at q = 1 but fails S4 (neither bar parity, `hyperbolic-braid-invariants-for-gaps.md` section 4) and S2; and [2]^2 - 2 = (q^4+1)/q^2: bar-even, but equals 2 at q = 1 only as a value of a different object (it is a weight ratio, `order-12-ideals-and-duals.md` section 8 item 3), fails S2.
- *Pass/fail.* [2]_q passes S2-S4 by definition. S1 is the open point: "dim V_2" and "|Z_2|" are both named in the corpus as sources of the 2, and the algebra is recorded there as silent between them. If the 2 is a group order it stays a count; if it is a dimension it becomes [2]_q. **Expected outcome: UNDETERMINED** unless the corpus defines the object O before the test.

### R3. Shell degeneracy 2j + 1

- *Classical object.* The number of magnetic substates of a j-shell, 2j + 1 (equivalently 2(2l+1) for an orbital shell with spin). Lives in: `computations/nuclear_shell_term.py` line 106 (`ds.extend([2 * (2 * l + 1)] * len(ev))`); `docs/audits/2026-12-05-n12-dirac-sector-grading.md` lines 11-13 (spinor multiplicities (2j+1)(2j+2), 2j(2j+1)); `docs/audits/2026-12-04-bring-su2-weyl-deformation-duality.md` lines 231-233 (the q-integer candidate d_j = 2[2j+1]/(q+q^-1), unbounded commutators, prior negative on the spectral-triple side); `docs/audits/2026-12-04-coulomb-alpha-one-radius-and-quasispin-preformation.md` lines 48-50 (Mayer-Jensen 1/(2j+1)); the row "shell term (A >= 16)" of `docs/audits/2026-12-05-q-deformation-audit-of-binding-coefficients.md` (classical).
- *Replacement.* 2j + 1 -> [2j+1]_q.
- *Structural reason.* 2j + 1 = dim V_{2j}, the spin-j irrep of SU(2); its quantum dimension is [2j+1]_q.
- *Decoys (must FAIL S2).* [2j]_q + 1 (bar-even, classical limit 2j + 1, not a qdim); and 2[2j+1]_q/[2]_q (the corpus's earlier Dirac candidate: limit 2j + 1 at q = 1, but it is a normalised ratio and is not qdim V_{2j}).
- *Pass/fail.* S1 holds as a statement about SU(2) representation theory. It is **UNDETERMINED** whether the nuclear j-shell carries a U_q(sl_2) action rather than the SU(2) action; that is the physical content and is not decided by algebra. S5 requires the degeneracy to be used as a count of states of a representation: yes for a filling count, but it would then change the filling capacity, which is an integer in a Pauli statement; recorded as a **conflict with the integer filling rule**, so predicted **FAIL or UNDETERMINED** at S5.

### Summary table of predictions fixed now

| id | object | S1 | expected | decoys (must FAIL) |
|---|---|---|---|---|
| R0 | (1+o)^-2 -> H_q | conjecture, not decided | S2-S4 PASS (proved) | n+1 kept; [n+1]_{q^2} |
| R1 | 3 in min(1, 3/deg) | count, UNDETERMINED | not PASS (PARTIAL) | [2]+1; q^3 |
| R2 | 2 in n-p unit | dim V_2 vs |Z_2|, UNDETERMINED | UNDETERMINED | 1/z_D; [2]^2 - 2 |
| R3 | 2j+1 shell | SU(2) vs U_q undecided | FAIL or UNDETERMINED at S5 | [2j]+1; 2[2j+1]/[2] |

A decoy that PASSES any of S1-S4 invalidates the test, not the candidate: the test is then reported as unable to discriminate and no replacement is credited.

## 5. Null-set protocol for any later comparison with measured values

A later comparison of a replacement with measured values (AME, CODATA, PDG, or the neutron thread's F_req) is permitted **only** under these rules:

1. **Count all candidates.** The null set contains **all** candidates in this document: R0, R1, R2, R3 and **every decoy** (two for R0, two for R1, two for R2, two for R3, total 8 decoys), plus every replacement any thread has already scanned for the same observable. **The number of candidates N is stated before the comparison is looked at**, in the commit that adds the comparison, and equals at least 4 candidates + 8 decoys = 12 for this document alone.
2. **Look-elsewhere accounting.** Any agreement is reported with the probability that at least one of N candidates matches within the same tolerance by chance (a Sidak correction over the N candidates, 1 - (1 - p)^N, with p the single-candidate chance of falling in the tolerance window under a stated null). No agreement is reported as a prediction without this.
3. **No selector.** The measured value is never used to choose which candidate to keep, which irrep O to name, or which bound n to truncate at. Truncation order and the named object are fixed by the principle (section 2) and recorded before the run.
4. **Conditional column only.** Any result enters the scoreboard as a **Conditional** column, never Derived, never wired into production, and never a change to a dashboard row. A candidate that fails S1-S5 is excluded **before** the comparison and does not enter the comparison table at all (but still counts in N, because it was a candidate).
5. **F_req is not a target for R0-R3.** H_q is a post-hoc candidate relative to the neutron thread (section 0); the neutron thread must count H_q, its decoys and R1-R3 in its own null set if it uses them.
6. **Report negatives.** A FAIL or UNDETERMINED outcome is reported with the same prominence as a PASS.

### 5.1 Fixed count for the neutron Q comparison (neutron thread, 2026-12-06 16:26Z)

For the neutron Q comparison the null set is fixed at **N = 12 neutron-thread candidates**: the 9 in `computations/probes/neutron_vertex_factor`, plus the composed-rapidity reading 1/(1+o(+)o), the post-hoc geometric mean sqrt(1+o^2)/(1+o)^2 (selected after seeing the bracket), and H_q (written after the needed factor was seen). Candidates and decoys from this document (R0-R3 and their 8 decoys, 12 in all) are **added** to that set if they are scanned for the same observable, so the total is stated in the commit that adds the comparison, before looking, and is at least 12 (neutron set) and 24 if all of this document's entries are scanned too. The post-hoc entries (geometric mean, H_q) are flagged as selected after the target was seen.

## 6. What was not done

No replacement was run. No numbers were computed from any candidate beyond the exact algebra proved in `hilbert-series-vertex-weight.lean`. The files cited for R1-R3 were located by grep of `docs/audits`, `computations` and `folio` this session; the rows quoted from them were read, but the underlying scripts were not re-run. I did not verify the reference books beyond the corpus keys. The beans mount was not consulted (bean state unknown); no bean was created.
