# Colour W as a Kuperberg A₂ spider in the aether category

Date 2026-12-07. Issue #12650. Audit row 4 of `docs/coordination/2026-12-07-open-questions-literature-leads.md` (PR #12636).
Beans `qou-ni4b`, `qou-mdod`; epics `qou-omyv` (Λ³W ≅ 1), `qou-dm8q` (N = 3); named choice N34.
Probe: `computations/probes/colour_w_a2_spider/` (preregistration a27c2a012). Lean: `QOU.StandardModel.ColourKazhdanWenzlTwist`.
Status: research record. No block, number, named choice or production row changes.

## 1. Literature

| Source | Held | Used for |
|---|---|---|
| G. Kuperberg, *Spiders for rank 2 Lie algebras*, Comm. Math. Phys. 180 (1996) 109–151, arXiv:q-alg/9712003 | `kuperberg1996spiders` | The A₂ web relations (circle [3], bigon −[2], square = two smoothings) and faithfulness of webs in Rep U_q(sl₃) at generic q. |
| S. Cautis, J. Kamnitzer, S. Morrison, *Webs and quantum skew Howe duality*, Math. Ann. 360 (2014) 351–390, arXiv:1210.6437 | `cautis-kamnitzer-morrison2014` (bib only) | The monoidal ladder presentation used by the probe (merges, splits, digons, square switch EF − FE = [a − b]); no pivotal structure needed to state it. To ingest. |
| D. Kazhdan, H. Wenzl, *Reconstructing monoidal categories*, Adv. Soviet Math. 16 (1993) 111–136 | `kazhdanwenzl1993` | A semisimple rigid monoidal category with SL(N) fusion rules is Rep U_q(sl_N)^ω, ω ∈ H³(ℤ/N, k^×) ≅ ℤ/N. Cross-checked against the restatement in arXiv:2202.00121 §3. |
| D. E. Evans, M. Pugh, *A₂-planar algebras I*, Quantum Topology 1 (2010) 321–377, arXiv:0906.4225 | `evans-pugh2010a2planar` (bib only, added 2026-12-07) | Planar-algebra form of the same relations; convention cross-check only. |
| Corpus: `computations/probes/qcd_colour_full_tower/RESULT.md` (T1, R1), `QOU/Braiding/ColourTwistMarkov.lean` | yes | U_q(gl₃) is the commutant of H_n on (ℂ³)^⊗n; convention D is the U_q(gl₂) quantum trace extended by zero (rank-2 twist), the U_q(gl₃)-invariant twist is rank 3 (z₃). |

The question "does the aether contain an A₂ spider?" was not answered in the literature for this
setting; it is a finite check once the candidate object is named. Classical shadows are
textbook: SO(3) ⊂ SL(3) (spin 1) and the Levi GL(2) → SL(3).

## 2. Findings

1. **Spin 1 is excluded at generic q (negative, exact).** With W = Sym²_q V every Hom space in the CKM relations is one-dimensional, and the relations force (t² − 1)² = (q² − 1)² = 0. The A₂ relations hold only classically. Recorded as a negative result; nothing is retired.
2. **The Levi object gives a faithful monoidal A₂ web subcategory.** W = V ⊕ 𝟙 (in Rep U_q(sl₂)) or W = V ⊕ det⁻¹ (in Rep U_q(gl₂)) satisfies associativity, all three digons, both square switches and the (2,2) commutation exactly, with t = q, and both zigzags equal 1. This is restriction along the Hopf subalgebra U_q(sl₂) ⊂ U_q(sl₃), so it is faithful.
3. **It is not pivotal under convention D.** The circle evaluates to [3]_q only with the pivotal diag(q², 1, q⁻²) on W, which is q^{U(1) charge} times the sl₂ pivotal: the rank-3 (z₃) twist. Convention D gives [2]_q (rank 2, the 𝟙 summand traced to zero); the untwisted sl₂ pivotal gives 1 ± [2]_q.
4. **It is not full.** Colour singlets are not unique: dim Hom(𝟙, W^⊗3) is 3 (graded) or 4 (ungraded), against 1 for A₂. Choosing Kuperberg's vertex inside that space is a selection.
5. **The Kazhdan–Wenzl class is invisible to a ℤ-graded aether.** The generator ω of H³(ℤ/3) pulls back to a coboundary on ℤ (Lean `kwExp_pullback_coboundary`), and in the graded Levi candidate W is homogeneous for the U(1) charge (1 and −2, both ≡ 1 mod 3). So all three twisted categories Sp(A₂)^{ω^k} embed the same way; the aether does not fix k. `ColourKazhdanWenzlTwist k` is stated as a Conditional class (no instance).

On the brief's "ℤ₃ part of the ℤ₆ global form": the global form (SU(2) × SU(3) × U(1))/ℤ₆ restricts which gradings occur (a subgroup of the centre's dual), while the Kazhdan–Wenzl class is a 3-cocycle on the triality grading. They live on the same ℤ/3 but are different data; this record does not identify them.

## 3. Consequence for N34

The A₂ datum can be realised from V and det inside the aether's linear category, but only by
choosing (i) the Levi object, (ii) Kuperberg's vertex among three or four singlets, and (iii) the
z₃ pivotal, which conflicts with convention D. So N34 is not discharged. It can be restated
as "W = V ⊕ det⁻¹ with the z₃ pivotal and the q-antisymmetriser vertex"; whether that is a
better named choice than the present one is an owner question.

## 4. Follow-ups (owner tap 2026-12-07 06:47Z, "Do all of these")

Probe `computations/probes/colour_w_a2_followups/` (preregistration 5e6e1e85e), exact.

- **Correction to finding 3.** The z₃ pivotal restricted to V is qλ·K, so on V^⊗n it differs from convention D only by (qλ)ⁿ. The normalised traces agree on all of H_n(q), n ≤ 4, and both Markov ratios are z_D = q³/(q² + 1). The earlier prediction "no" was wrong (revised in the preregistration before computing). **The trace is compatible with convention D.**
- **New obstruction: the braiding.** With any U(1) bicharacter x^{mn} and either sl₂ braiding, c_{W,W} has at most two eigenvalues only when q² = 1. So the aether's braiding never makes W^⊗n a Hecke module at generic q; H_n(q) reaches W^⊗n only through the gl₃ Jimbo braiding, which is not a braiding of the aether.
- **Weyl group (bean `qou-mdod`).** Every non-identity permutation of e₁, e₂, e₃ moves the A₂ vertex unless q² = 1. Lusztig's T₁, T₂ fix the vertex and satisfy the braid relation, but T_i² = diag(−q, −q, 1), so they generate B₃, not S₃. A Bring deck-group S₃ can act on the q-colour vertex only through B₃ → S₃, which is not a symmetry of the vertex. The Bring cover itself was not computed.
- **Literature.** CKM is in the bibliography (`cautis-kamnitzer-morrison2014`); Evans–Pugh was added (`evans-pugh2010a2planar`, publisher-verified). A full-text `library/` ingest of both is still open: `export.arxiv.org` was refused by this session's egress.
- **N34.** The Levi W carries the webs and a trace compatible with convention D; what it lacks is a Hecke braiding from the aether. A restatement of N34 as the Levi object must add the gl₃ braiding as part of the datum. Put to the owner on a card.
