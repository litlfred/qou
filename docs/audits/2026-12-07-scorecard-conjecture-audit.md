# Audit: the scorecard conjectures against quantum dimensions and noncommutativity (2026-12-07)

Base: `litlfred/qou` main at `9910fc89c`. The two new Lean files (`lean/QOU/Nuclear/QuantumSpectralMeasure.lean`, `lean/QOU/Nuclear/QuantumPortPlacement.lean`) compile with `lean`-direct against the restored Mathlib (v4.24.0), sorry-free, axioms `propext, Classical.choice, Quot.sound` only. No measured value enters any statement.

## Summary

| Conjecture | Verdict | Main reason |
|---|---|---|
| `three-strand-port-cap` | **Narrowed; per-bond clause is classical; geometric-mean clause wrong (already proved by #12800)** | Premise P3 (S_d permutation invariance) is the q = 1 shadow. Under the Hecke/pivotal state the total share survives, the uniform per-bond share does not (new Lean). |
| `bond-share-is-contact-count` | **Inconsistent with the port cap's own premise P1 in the scored row** | Production edge share s = 1/2 at the FCC bulk degree 12 is a budget of 6 = the retired W6 reading. P1 (`bond_uses_one_pair`) gives budget 3, s = 1/4. The row lists both conjectures but not W6. |
| `linear-spectral-measure` | **Wrong as stated (shown by #12800 with unit m_e); and its pole is a classical count** | The cubic pole comes from the classical weight k². With quantum integers the base-x version is (1+x²)/((1−x)(1−x²)(1−x³)), 0.185 × the classical value at q₀; the symmetric version diverges at x = q⁻¹ (new Lean). |
| `strong-charge-symmetric` | **Narrowed: a theorem in the centre chart, false in the pivotal trace chart** | Anything that factors through the Casimir is mirror symmetric. A pivotal trace restricted to a weight space carries q^{2T₃}, which is not. The like-pair weight in production uses ordinary traces (see finding N2). |
| `folded-yukawa-shell-term` | **Not a mathematical statement; cannot be proved; keep as a model premise** | Inputs are physical (λ_π, ħ²/m, Fermi depth, Strutinsky width). Classical degeneracies; spin–orbit C = −(q−1) is a first-order expansion. |
| `decay-energy-scale` (C3) | **Wrong as stated after #12833** | "Scaled by E₀ and by no other factor" conflicts with the pivotal factor q⁻²([2]/2)³ that #12833 proved is dropped. Narrow C3 to E₀ times that factor, or name the factor in C3. Owned in part by "Reduce alpha and beta decay errors". |
| `muon-lepton-relation` | **Mixes a classical invariant with a q-deformed one; open** | Vol(4₁) is the q → 1 (large colour) limit of a quantum invariant (volume conjecture), while ħ_q is deformed. A q-consistent statement would use a quantum invariant of 4₁ at q₀. The 4₁ versus T(2,4) gap stays open. |

## Owner check 1: quantum dimensions, not classical counts

Classical counts found in the production binding and its conjectures:

1. **Port cap** `min(1, 3/d)`: the 3 and d are ranks (fine as counts of strands and bonds), but the uniform per-bond share comes from S_d invariance, which is classical. See N1.
2. **Spectral pole**: weight k² = (λ_k − λ₀)²/Δ² of a linear ladder. The merged Reeb Laplacian and content Casimir results give q-integer gaps, so the ladder is not linear. See N3.
3. **Like/unlike pair ratio** `w_like_over_pn`: computed with indicator weights (ordinary traces on isotypic blocks), not Markov weights [j+1]. See N2.
4. **Contact share** `d·s`: classical count by construction.
5. **Shell term**: oscillator degeneracies are classical; not a defect for occupation numbers, which must stay integers.

A rule worth stating: particle numbers, strand counts and degrees are ranks and stay integers. Weights, traces and shares are where quantum dimensions belong.

## Owner check 2: noncommutativity

1. **Production 6j and generator matrices are noncommutative and correct.** `sixj` is the q-Racah formula with q-factorials. Generator matrices in the path basis are symmetric, so reversing a word under the trace is harmless. No reordering of non-commuting generators is used to simplify.
2. **N4, word order matters and production uses two orders.** The pair scale `b1_k2_markov` evaluates nucleon₁ · nucleon₂ · bridge. The like/pn ratio evaluates nucleon₁ · bridge · nucleon₂. These do not commute (σ₃σ₄⁻¹ and σ₄σ₅⁻¹ share σ₄). At q₀: 0.0020554 versus 0.0020876, a 1.6 % difference. Production multiplies quantities from the two orderings, which silently assumes they are equal. Probe: `computations/probes/conjecture_audit_2026_12_07/word_order_probe.py`.
3. `tr_dw` = Σ M_rc² = tr(β · rev β). This is a choice of anti-involution (transpose = word reversal), not β β⁻¹. It is noncommutative and fine, but it should be named.

## Findings in detail

**N1. Port cap under the quantum (pivotal) placement.** Lean `QuantumPortPlacement.lean`. For a degree-d nucleon with one bond left out with weight t_j:
- `sum_occ`: shares sum to d − 1 for every weight. P1 and P2 alone fix the total, so `total_share_le_three` survives.
- `occ_eq_iff`: two bonds share equally exactly when their weights are equal.
- `pivotal_occ_strictAnti`: with t_j = q^{2j} and q > 1, shares strictly decrease along the bonds, so the uniform share (d−1)/d is false for every q > 1. `pivotal_one_occ` recovers the cap at q = 1.
- Narrowed statement: **the total share a nucleon hands out is min(3, d) (proved from P1 and P2); the per-bond value depends on the state, and the uniform value holds only at q = 1.**

**N2. Like/pn ratio uses ordinary traces.** `w_like_over_pn` = 0.7881 with the production indicator weights. With Markov weights [j+1]_q (the quantum trace) it is 0.9356. This is a 19 % change in every like-pair bond. Diagnostic only; nothing rescored.

**N3. Quantum spectral measure.** Lean `QuantumSpectralMeasure.lean`:
- `quantum_casimir_generating_series`: (1−x)(1−x²)(1−x³) Σ_{k=1}^{N} [k]_x² x^{k−1} = (1+x²) − tail_N, with an explicit tail. So ℳ₁^q(x) = (1+x²)/((1−x)(1−x²)(1−x³)). The pole (1−x)³ becomes the q-Pochhammer (x;x)₃.
- `quantumM1_mul`, `quantumM1_lt_classical`: ℳ₁^q = ℳ₁ · (1+x²)/((1+x)²(1+x+x²)), strictly smaller on 0 < x < 1, and 1/6 of it at x = 1. At x = q₀⁻¹ the ratio is 0.1848 (361.2 versus 1954.3).
- `one_le_symTerm`, `le_sum_symTerm`: with symmetric q-integers, every term at x = q⁻¹ is at least 1 for q ≥ 1, so the series diverges.
- Consequence: the 1/ħ_q³ prefactor in `pairWeight_eq` is a property of the classical ladder. Which q-integer the ladder carries has to be fixed before the measure is.

**N5. W6 hidden in the production row.** `strong_contact_budget_mev` uses s = 1/2. The route-A audit (`docs/audits/2026-12-05-binding-scale-u1-kinetic-term.md` §7) says this "uses W6's port count, so it is Conditional on both `BondUsesOneFundamentalPort` and the new class". The scorecard row lists the port cap (whose P1 excludes W6) and not W6. Lean: `bulk_share_of_three_pairs` (s·12 = 3 ⇒ s = 1/4). The edges assume budget 6 and the cells assume budget 3.

## Item from the coordinator: borromean-quark versus colour superconductivity

They do not contradict once the phase is named. `def:borromean-quark` (PR #13009) argues from the confined Borromean link (all pairwise linking numbers zero). The conjecture's own table says "Stable diquarks: No" in the Borromean phase and "Yes" only in the CFL phase above ρ_c. Fix: qualify the definition ("in the confined phase, no diquark is stable"). One small error in the same paragraph: in a Hopf chain of three unknots, removing the middle component frees the other two. Only removing an end component leaves a linked pair. The CFL claim that μ̄ jumps "because it is a concordance invariant" does not force a first-order transition, since a change of link type is not a concordance. That is a separate weakness of the conjecture.

## Literature

* Kirillov, A. N.; Reshetikhin, N. Yu., "Representations of the algebra U_q(sl(2)), q-orthogonal polynomials and invariants of links" (1989): q-6j symbols and their tetrahedral symmetry, used to check the production `sixj`.
* Turaev, V. G., *Quantum Invariants of Knots and 3-Manifolds* (de Gruyter, 1994): pivotal / quantum traces, quantum dimensions, Markov traces.
* Jones, V. F. R., "Hecke algebra representations of braid groups and link polynomials", Ann. Math. 126 (1987): the Markov trace weights [j+1]_q on isotypic blocks.
* Andrews, G. E., *The Theory of Partitions* (1976), ch. 3: generating functions with denominators (x;x)_k, the shape of the quantum multiplier.
* Kashaev, R. M. (1997); Murakami, H. and Murakami, J. (2001): the volume conjecture; for 4₁ proved (Ekholm; Andersen–Hansen 2006), the input for the muon remark.
* Kassel, C., *Quantum Groups* (Springer, 1995), §VI: K E K⁻¹ = q² E and the Weyl reflection, for the charge-symmetry dichotomy.

## Not covered

The other open conjectures in the corpus, beyond the seven scorecard ones and the five kind changes, are not audited here.

## Batch 2: five results proposed for a kind change (from #12946 and #13017)

| Block | Decision | Reason |
|---|---|---|
| `prop:bring-residue-resolvent` | **Conjecture**, with F_n(q) = 1/(1 − h_q q^n) stated as a definition | The residue / Schwarz integral on Bring's surface is defined nowhere, and the Lean is a tautology. Only the closed form is a well-formed object. |
| `prop:volume-tower-decomposition` | **Remark**. It becomes a conjecture only once Φ_n is defined, using the hyperbolic-knot narrowing in #13017 | Φ_n is undefined. Vol(K) does not depend on q, so "the tower collapses to Φ₀ = Vol as q → 1" only says that Σ_{n≥1} Φ_n vanishes, which has no content without Φ_n. |
| `prop:operator-valued-combiner-convergence` | **Conjecture**: there are weights w(A), depending only on the LR data and the A-operator, with cv(A+1) = w(A)·cv(A) | As stated it is empty: w(A) := cv(A+1)/cv(A) satisfies it whenever cv(A) ≠ 0. The content is only that w depends on the LR data. |
| `thm:averaging-resonance-rule` | **Definition** of k_res plus a **remark**. Drop "unique resonant rung" | "Resonant" is undefined. The Lean hard-codes wrap(9) = 1, which contradicts tritium, so the Lean must change with it. |
| `prop:chirality-from-frobenius-self-pairing` | **Remark**. Clause 1 (linear term w(K)·h) is false | Under reversal with the canonical trace, a_K = Σ β_w² lies in 1 + h²ℤ[h²], so it is even in h and has no linear term. For 4₁ the value is 1 + h² + 2h⁴ + h⁶, so c = −1, not +1. The definition's `.lean` (antipode) and its `lean.ref` (ribbon chiralityFactor) disagree and must be reconciled. |

Beans: qou-0pkv, qou-hj1p, qou-30to, qou-bceb, qou-2uhe.
