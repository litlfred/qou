# Half-power survey (2026-12-11)

**Ruling.** Owner, 2026-12-11, verbatim: *"add to comm ring R/divided poweere
strangulation milestone - where can restate w/o q^½ do so."* Half-powers of the
aether parameter q join milestone `qou-ifwe` (epic `qou-dk7p`). Ledger row:
[`docs/coordination/owner-rulings.md`](../coordination/owner-rulings.md). It
follows the same day's em-spectral-completeness ruling (Hecke normalisation over
ℤ[q^{±1}]; half-powers only in the Jones/Kauffman comparison remark).

**Ratchet.** [`scripts/half-power-audit.py`](../../scripts/half-power-audit.py)
(`--check`, `--shrink`, `--selftest`), baseline
[`half-power-baseline.json`](half-power-baseline.json), registered as a `strict`
row in `scripts/lean-qa.py` and so run by `scripts/strangler-ratchet-diff.py`.
Skill: [`strangler-guard`](../../skills/local/strangler-guard.md) (half-power).

**Scope of the count.** Lean (every module, `QOU/Transcendental/` included): `q ^ (1/2 : ℝ)`
and other odd-over-two real powers of q / q₀; `Real.sqrt q`, `√q`; variables named
`qHalf`, `q_half`, `qTildeHalf`, `qHalfInt`, `sqrt_q`, …; hypotheses `s ^ 2 = q`,
`s * s = q`, `q = s ^ 2`. Content `.md` (chapter folders, not `lean/` or `latex/`,
not the generated `*-index.md`): `q^{1/2}`, `q^{-1/2}`, `q^{\pm 1/2}`, `q^{3/2}`,
`q^{n+1/2}`, `q^{\frac12}`, `q^½`, `\sqrt{q}`, `√q`, and the same for `q_0`.
Comments and HTML comments are stripped.

## Totals

Baseline: **214 files, 1206 uses** (seeded from the working tree of
2026-12-11, raised per file to the HEAD count where an in-flight em-spectral edit
had already lowered it, so either state passes).

| Class | Files | Uses | Meaning |
|---|---:|---:|---|
| (a) parameter change | 113 | 397 | restate by q^{1/2} ↦ q (or name the smaller ring ℤ[q^{±1}]); no change to the mathematics |
| (b) clear a factor | 8 | 17 | multiply through by a power of q^{1/2}, or expand an even power |
| (c) genuinely needs q^{1/2} | 93 | 792 | Jones/Kauffman values, framing and ribbon twists, modular double, ramification, Weil bounds, library lemmas |
| of which (c) convention-C history | 41 | 109 | the excised z_aux = √q/(q+1); needs q^{1/2} as stated, but the paper keeps no history of its own construction, so the drain is retirement to fsh-guts, which needs the owner's consent |

Classes (a) and (b) are the drain backlog, bean `qou-ewqp` (child of epic `qou-dk7p`). Class (c) stays in the
baseline. The convention-C rows of (c) are listed for a separate owner decision
(retire to fsh-guts), not for restatement.

**Caveat for the drainer.** The parameter change relabels the anchor: a block
whose numbers are pinned at q₀ (the CODATA-2022 muon pin, `precision-goals`)
would read q₀^{1/2} in the new variable. Numeric tables and benchmark blocks in
class (a) therefore need the anchor convention checked before they change, and
every restatement is a math PR, offered to the owner on a decision card first
(`ask-owner-before-changing`).

**Spot checks of the matcher.** False positives removed: `qHalfEven` (a
division-free [2k]_q/[2]_q, integer powers), `Q12p` / `q12MassE` (not
half-powers), `sqrtQ` in `ThomaeJacksonCoulombAndAlphaTunneling.lean` (square
root of an α-decay Q-value), `q ^ ((1/2) * n ^ 2 / 2)` (a Gevrey exponent; the
whole exponent group is now tested), an application `omega … q = c ^ 2`, and
`q * q = q`, `q ^ 2 = q`, `a * b = q`. Known false negatives, accepted: `t^{1/2}`
(the Jones variable; 15 uses in content), exponents such as `q^{N/2}`,
`q^{(6-k)/2}`, `q^{H⊗H/2}`, powers of composite bases (`(δ + q⁻¹) ^ (1/2)`),
square-root hypotheses split across lines, and the `.ts` sidecars (40 files, 101
uses, mostly authorNotes prose; their statements live in the `.md`). Two
counted uses are mentions of absence ("no √q appears"); they are class (a)
rewordings.

## Literature: standard normalisations and when q^{1/2} is unavoidable

- **Jones (1985, 1987).** The Hecke algebra H_n(q) with g_i² = (q − 1)g_i + q
  is defined over ℤ[q^{±1}]; no square root enters the algebra or the Ocneanu
  trace. The square root enters the *link invariant*: V_L(t) is obtained from the
  trace by a rescaling with √t and a writhe factor, and V_L(t) lies in
  t^{(c−1)/2}ℤ[t^{±1}] for a link with c components. So t^{1/2} is unavoidable
  exactly for links with an even number of components, and only in the
  classical normalisation of V.
- **Kauffman (1987).** The bracket ⟨L⟩ ∈ ℤ[A^{±1}] with loop value
  δ = −A² − A^{−2} and V_L(t) = (−A³)^{−w(L)}⟨L⟩ at A = t^{−1/4}. Working in A is a
  parameter change of exactly the kind this milestone asks for: every power is
  integral, and the half (and quarter) powers appear only when the result is
  compared with V in t.
- **Kassel (Quantum Groups, GTM 155, 1995; with Turaev, Braid Groups, GTM 247,
  2008).** U_q(sl₂), the q-integers [n] = (q^n − q^{−n})/(q − q^{−1}) and the
  Hecke algebra are written in integer powers of q. Half-powers arise from the
  normalisation of the R-matrix on the fundamental representation and from the
  ribbon element: the twist on V_j is a power of q with exponent j(j+1)-type,
  which is a half-integer power for half-integer spin in the usual
  normalisation. Rescaling the R-matrix (the Hecke normalisation, eigenvalues
  q and −q^{−1}) removes the half-power from the braiding, but not from the twist.
- **When q^{1/2} cannot be removed.** (1) Classical Jones/Kauffman values of
  even-component links and the writhe/framing factor in V. (2) Ribbon twists
  and framings of half-integer-spin objects (the Reshetikhin–Turaev framing
  correction). (3) Faddeev's modular double, with q = e^{iπb²} and
  q̃ = e^{iπ/b²}: both b-parameters are needed. (4) Ramified q-difference
  equations, where a Newton slope with denominator 2 needs the base change
  q = p². (5) Weil bounds over finite fields (q a prime power). Everywhere else
  (Hecke and Temperley–Lieb algebras, Markov traces with z = q³/(q²+1),
  q-integers, transfer matrices, Habiro-type expansions) the statement can be
  written over ℤ[q^{±1}] by the parameter change q^{1/2} ↦ q or by clearing a
  factor, as the em-spectral-completeness ruling did.

References: V. F. R. Jones, *Hecke algebra representations of braid groups and
link polynomials*, Ann. of Math. 126 (1987) 335–388; L. H. Kauffman, *State
models and the Jones polynomial*, Topology 26 (1987) 395–407; C. Kassel,
*Quantum Groups*, GTM 155, Springer 1995; C. Kassel and V. Turaev, *Braid
Groups*, GTM 247, Springer 2008; L. D. Faddeev, *Modular double of a quantum
group*, Math. Phys. Stud. 21 (2000) 149–156.

## (a) Restatable by the parameter change

| File | Count | Class | Reason |
|---|---:|:---:|---|
| [`appendix-knot-periodic-table/knot-periodic-table.md`](../../folio/quantum-observable-universe/appendix-knot-periodic-table/knot-periodic-table.md) | 3 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`appendix-mass-binding-algorithms/tm-general-form.md`](../../folio/quantum-observable-universe/appendix-mass-binding-algorithms/tm-general-form.md) | 1 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`appendix-mass-binding-algorithms/tm-heavy-atom-examples.md`](../../folio/quantum-observable-universe/appendix-mass-binding-algorithms/tm-heavy-atom-examples.md) | 2 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`appendix-mass-binding-algorithms/tm-knot-pairs-intro.md`](../../folio/quantum-observable-universe/appendix-mass-binding-algorithms/tm-knot-pairs-intro.md) | 1 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`appendix-mass-binding-algorithms/tm-knot-pairs.md`](../../folio/quantum-observable-universe/appendix-mass-binding-algorithms/tm-knot-pairs.md) | 1 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`appendix-mass-binding-algorithms/tm-notation-table1-data.md`](../../folio/quantum-observable-universe/appendix-mass-binding-algorithms/tm-notation-table1-data.md) | 3 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`appendix-mass-binding-algorithms/tm-worked-examples.md`](../../folio/quantum-observable-universe/appendix-mass-binding-algorithms/tm-worked-examples.md) | 1 | a | only mentions q^{1/2} to say it is absent or as a contrast; reword with [2]_q / ℚ(q) |
| [`appendix-mass-binding-algorithms/witness-computation-method.md`](../../folio/quantum-observable-universe/appendix-mass-binding-algorithms/witness-computation-method.md) | 1 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`appendix-surreals/analytic-obstructions.md`](../../folio/quantum-observable-universe/appendix-surreals/analytic-obstructions.md) | 1 | a | Hoefsmit seminormal form named over ℚ(q^{1/2}); the seminormal (not orthogonal) form is defined over ℚ(q) |
| [`appendix-surreals/surreal-appendix-intro.md`](../../folio/quantum-observable-universe/appendix-surreals/surreal-appendix-intro.md) | 1 | a | Hoefsmit seminormal form named over ℚ(q^{1/2}); defined over ℚ(q) |
| [`braids-and-knots/bar-involution-c5-algebraic-identities.md`](../../folio/quantum-observable-universe/braids-and-knots/bar-involution-c5-algebraic-identities.md) | 7 | a | factors h = q − q^{-1} into half-step factors; under q^{1/2} ↦ q this is h(q²) = h(q)·[2]_q |
| [`braids-and-knots/feynman-eigenbasis.md`](../../folio/quantum-observable-universe/braids-and-knots/feynman-eigenbasis.md) | 2 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`braids-and-knots/markov-axioms-primitive.md`](../../folio/quantum-observable-universe/braids-and-knots/markov-axioms-primitive.md) | 1 | a | hypothesis 'a chosen square root q^{1/2}' that the rational Markov trace does not need; drop it (check use) |
| [`brings-surface/approach-to-exceptional-divisor.md`](../../folio/quantum-observable-universe/brings-surface/approach-to-exceptional-divisor.md) | 2 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`brings-surface/descartes-elliptic-curve-proof.md`](../../folio/quantum-observable-universe/brings-surface/descartes-elliptic-curve-proof.md) | 3 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`brings-surface/descartes-elliptic-curve.md`](../../folio/quantum-observable-universe/brings-surface/descartes-elliptic-curve.md) | 5 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`brings-surface/embeddability-closure-spectral-filter.md`](../../folio/quantum-observable-universe/brings-surface/embeddability-closure-spectral-filter.md) | 2 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`brings-surface/fivefold-sheets-golden-ratio.md`](../../folio/quantum-observable-universe/brings-surface/fivefold-sheets-golden-ratio.md) | 4 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`brings-surface/thurston-relaxation.md`](../../folio/quantum-observable-universe/brings-surface/thurston-relaxation.md) | 1 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`climax-volume-mass/q-angular-momentum-interpretation.md`](../../folio/quantum-observable-universe/climax-volume-mass/q-angular-momentum-interpretation.md) | 2 | a | TL loop value δ = −(q^{1/2}+q^{-1/2}); parameter change gives δ = −[2]_q |
| [`climax-volume-mass/skein-crossing-asymmetry-prop.md`](../../folio/quantum-observable-universe/climax-volume-mass/skein-crossing-asymmetry-prop.md) | 2 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`climax-volume-mass/skein-crossing-asymmetry.md`](../../folio/quantum-observable-universe/climax-volume-mass/skein-crossing-asymmetry.md) | 2 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`information-theory/g-q-closed-form.md`](../../folio/quantum-observable-universe/information-theory/g-q-closed-form.md) | 1 | a | algebraic Planck mass (q−1)²/q^{3/2}; parameter change (anchor re-pinned) |
| [`information-theory/golden-ratio-transport.md`](../../folio/quantum-observable-universe/information-theory/golden-ratio-transport.md) | 2 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`information-theory/skein-turing-machine.md`](../../folio/quantum-observable-universe/information-theory/skein-turing-machine.md) | 2 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`information-theory/substrate-computation.md`](../../folio/quantum-observable-universe/information-theory/substrate-computation.md) | 1 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`information-theory/swampland-emergent-coupling.md`](../../folio/quantum-observable-universe/information-theory/swampland-emergent-coupling.md) | 1 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`knots-particles-confinement/crossing-energy.md`](../../folio/quantum-observable-universe/knots-particles-confinement/crossing-energy.md) | 2 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`knots-particles-confinement/knot-particle-generation-consequences.md`](../../folio/quantum-observable-universe/knots-particles-confinement/knot-particle-generation-consequences.md) | 2 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`knots-particles-confinement/knot-particle-generation-interpretation.md`](../../folio/quantum-observable-universe/knots-particles-confinement/knot-particle-generation-interpretation.md) | 2 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`lean/BraidKnotOctonion/PhiQTowerAlgebraicStratification.lean`](../../folio/quantum-observable-universe/lean/BraidKnotOctonion/PhiQTowerAlgebraicStratification.lean) | 1 | a | class field v with v·v = q; take v as the parameter or drop it (check use) |
| [`lean/BraidKnotOctonion/ThreeCalibrationInputs.lean`](../../folio/quantum-observable-universe/lean/BraidKnotOctonion/ThreeCalibrationInputs.lean) | 1 | a | carrier over ℤ[q₀^{±1/2}] with sqrt_q0² = q0; parameter change |
| [`lean/CompactQuantumMetrics/OqSU2BudgetAllDirections.lean`](../../folio/quantum-observable-universe/lean/CompactQuantumMetrics/OqSU2BudgetAllDirections.lean) | 2 | a | twist hypothesis s² = q^{-1} on O_q(SU(2)); reparametrise q ↦ q² so the twist is q^{-1} |
| [`lean/CompactQuantumMetrics/OqSU2BudgetHaar.lean`](../../folio/quantum-observable-universe/lean/CompactQuantumMetrics/OqSU2BudgetHaar.lean) | 2 | a | twist hypothesis s² = q^{-1} on O_q(SU(2)); reparametrise q ↦ q² |
| [`lean/CompactQuantumMetrics/OqSU2BudgetSign.lean`](../../folio/quantum-observable-universe/lean/CompactQuantumMetrics/OqSU2BudgetSign.lean) | 2 | a | twist hypothesis s² = q^{-1} on O_q(SU(2)); reparametrise q ↦ q² |
| [`lean/QOU/BraidsAndKnots/volume_perturbation.lean`](../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/volume_perturbation.lean) | 1 | a | symbol t with t² = q in the strand amplitude; parameter change |
| [`lean/QOU/FluidDynamics/q_ns_block_viscous_dissipation.lean`](../../folio/quantum-observable-universe/lean/QOU/FluidDynamics/q_ns_block_viscous_dissipation.lean) | 2 | a | twist hypothesis s² = q^{-1} on O_q(SU(2)); reparametrise q ↦ q² |
| [`lean/QOU/FluidDynamics/q_ns_haar_budget_full.lean`](../../folio/quantum-observable-universe/lean/QOU/FluidDynamics/q_ns_haar_budget_full.lean) | 1 | a | twist hypothesis s² = q^{-1} on O_q(SU(2)); reparametrise q ↦ q² |
| [`lean/QOU/MassTheory/EmSpectralCompleteness.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/EmSpectralCompleteness.lean) | 20 | a | qHalf structure (eigenvalues qHalf, −qHalf^{-1}); restate in the Hecke normalisation per the 2026-12-11 em-spectral ruling |
| [`lean/QOU/Nuclear/TetrahedronEdgeQWeylBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/TetrahedronEdgeQWeylBridge.lean) | 145 | a | quantum tetrahedron z·z'·z'' = −q^{1/2} (Dimofte normalisation); q enters through qHalf, so rename qHalf ↦ q and q ↦ q² (check downstream) |
| [`lean/QOU/Transcendental/MassTheory/BalancedMomentConfluenceReal/ContinuousQint.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/BalancedMomentConfluenceReal/ContinuousQint.lean) | 1 | a | balanced q-integers at v = √q; take v as the parameter |
| [`lean/QOU/Transcendental/MassTheory/NuclearNormalForms.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/NuclearNormalForms.lean) | 5 | a | s_skein = q^(1/2) − q^(−1/2) over ℝ; Hecke skein h = q − q⁻¹ after the parameter change |
| [`mass-endomorphism/markov-trace-frobenius-selection-proof.md`](../../folio/quantum-observable-universe/mass-endomorphism/markov-trace-frobenius-selection-proof.md) | 1 | a | only mentions q^{1/2} to say it is absent or as a contrast; reword with [2]_q / ℚ(q) |
| [`mass-endomorphism/qbeta-per-block-chi-closed-forms-extensions.md`](../../folio/quantum-observable-universe/mass-endomorphism/qbeta-per-block-chi-closed-forms-extensions.md) | 2 | a | only mentions q^{1/2} to say it is absent or as a contrast; reword with [2]_q / ℚ(q) |
| [`mass-endomorphism/qou-motivic-galois-instance.md`](../../folio/quantum-observable-universe/mass-endomorphism/qou-motivic-galois-instance.md) | 1 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`mass-theory/algebraic-geometric-dilog-equivalence.md`](../../folio/quantum-observable-universe/mass-theory/algebraic-geometric-dilog-equivalence.md) | 2 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`mass-theory/alpha-basis-knot-delta-q-proof.md`](../../folio/quantum-observable-universe/mass-theory/alpha-basis-knot-delta-q-proof.md) | 1 | a | identity is proved in ℤ[q^{±1}] and then stated in the larger ℤ[q^{±1/2}, h^{-1}]; state it in ℤ[q^{±1}, h^{-1}] |
| [`mass-theory/alpha-basis-knot-delta-q.md`](../../folio/quantum-observable-universe/mass-theory/alpha-basis-knot-delta-q.md) | 1 | a | identity holds in ℤ[q^{±1}, h^{-1}]; the ring is named larger than needed |
| [`mass-theory/alpha-k-derivation-procedure-proof.md`](../../folio/quantum-observable-universe/mass-theory/alpha-k-derivation-procedure-proof.md) | 2 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`mass-theory/archimedean-functor-uniqueness-context.md`](../../folio/quantum-observable-universe/mass-theory/archimedean-functor-uniqueness-context.md) | 4 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`mass-theory/atom-knot-mass-derivation-proof.md`](../../folio/quantum-observable-universe/mass-theory/atom-knot-mass-derivation-proof.md) | 2 | a | Wedderburn over ℚ(q^{1/2}); the type-A Hecke algebra already splits over ℚ(q) |
| [`mass-theory/binding-scale-catalan.md`](../../folio/quantum-observable-universe/mass-theory/binding-scale-catalan.md) | 2 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`mass-theory/brane-tower-z-habiro.md`](../../folio/quantum-observable-universe/mass-theory/brane-tower-z-habiro.md) | 1 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`mass-theory/categorical-transfer-matrix-properties.md`](../../folio/quantum-observable-universe/mass-theory/categorical-transfer-matrix-properties.md) | 1 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`mass-theory/delta-max-uniform-bound.md`](../../folio/quantum-observable-universe/mass-theory/delta-max-uniform-bound.md) | 1 | a | operator norm |q^{1/2}| of σ₀ in the Jones normalisation; in the Hecke normalisation the eigenvalue is q |
| [`mass-theory/deuteron-fusion-frame-proof.md`](../../folio/quantum-observable-universe/mass-theory/deuteron-fusion-frame-proof.md) | 1 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`mass-theory/deuteron-fusion-frame.md`](../../folio/quantum-observable-universe/mass-theory/deuteron-fusion-frame.md) | 1 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`mass-theory/figure-8-archimedean-illustration.md`](../../folio/quantum-observable-universe/mass-theory/figure-8-archimedean-illustration.md) | 3 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`mass-theory/gb-residue-spectral-sum-proof.md`](../../folio/quantum-observable-universe/mass-theory/gb-residue-spectral-sum-proof.md) | 2 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`mass-theory/gb-residue-spectral-sum.md`](../../folio/quantum-observable-universe/mass-theory/gb-residue-spectral-sum.md) | 2 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`mass-theory/geom-yekutieli-alignment.md`](../../folio/quantum-observable-universe/mass-theory/geom-yekutieli-alignment.md) | 4 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`mass-theory/gs-archimedean-agreement-residue.md`](../../folio/quantum-observable-universe/mass-theory/gs-archimedean-agreement-residue.md) | 2 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`mass-theory/gs-archimedean-agreement-trace.md`](../../folio/quantum-observable-universe/mass-theory/gs-archimedean-agreement-trace.md) | 1 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`mass-theory/habiro-pochhammer-bridge.md`](../../folio/quantum-observable-universe/mass-theory/habiro-pochhammer-bridge.md) | 2 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`mass-theory/habiro-precision-ladder-equivalence.md`](../../folio/quantum-observable-universe/mass-theory/habiro-precision-ladder-equivalence.md) | 1 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`mass-theory/habiro-residue-sum-equivalence-proof.md`](../../folio/quantum-observable-universe/mass-theory/habiro-residue-sum-equivalence-proof.md) | 2 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`mass-theory/habiro-residue-sum-equivalence.md`](../../folio/quantum-observable-universe/mass-theory/habiro-residue-sum-equivalence.md) | 3 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`mass-theory/hoefsmit-scattering-pipeline.md`](../../folio/quantum-observable-universe/mass-theory/hoefsmit-scattering-pipeline.md) | 1 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`mass-theory/ks-multiplicativity-via-markov.md`](../../folio/quantum-observable-universe/mass-theory/ks-multiplicativity-via-markov.md) | 1 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`mass-theory/mass-spectrum-generating-function.md`](../../folio/quantum-observable-universe/mass-theory/mass-spectrum-generating-function.md) | 1 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`mass-theory/mass-table-z1-20.md`](../../folio/quantum-observable-universe/mass-theory/mass-table-z1-20.md) | 3 | a | ring ℤ[q^{±1/2}] for the volumes (restate over ℤ[q^{±1}]); one z_aux history mention to retire |
| [`mass-theory/operator-selection-lp-interpretation.md`](../../folio/quantum-observable-universe/mass-theory/operator-selection-lp-interpretation.md) | 1 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`mass-theory/pentagon-uv-commutation.md`](../../folio/quantum-observable-universe/mass-theory/pentagon-uv-commutation.md) | 1 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`mass-theory/phi-q-tower-algebraic-stratification.md`](../../folio/quantum-observable-universe/mass-theory/phi-q-tower-algebraic-stratification.md) | 3 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`mass-theory/pre-tau-vs-post-tau.md`](../../folio/quantum-observable-universe/mass-theory/pre-tau-vs-post-tau.md) | 1 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`mass-theory/quantum-dilogarithm-stratified-partial-argument.md`](../../folio/quantum-observable-universe/mass-theory/quantum-dilogarithm-stratified-partial-argument.md) | 2 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`mass-theory/three-calibration-inputs.md`](../../folio/quantum-observable-universe/mass-theory/three-calibration-inputs.md) | 1 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`mass-theory/transfer-matrix-operator.md`](../../folio/quantum-observable-universe/mass-theory/transfer-matrix-operator.md) | 4 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`mass-theory/vhat-pair-commutation-trace-proof.md`](../../folio/quantum-observable-universe/mass-theory/vhat-pair-commutation-trace-proof.md) | 3 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`mass-theory/vhat-pair-commutation-trace.md`](../../folio/quantum-observable-universe/mass-theory/vhat-pair-commutation-trace.md) | 3 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`mass-theory/y-lambda-cyclotomic-factorization.md`](../../folio/quantum-observable-universe/mass-theory/y-lambda-cyclotomic-factorization.md) | 1 | a | rewrites z = q³/(q²+1) in ǩ = q^{1/2}; state it in q |
| [`mass-theory/y-lambda-recipe-from-partition.md`](../../folio/quantum-observable-universe/mass-theory/y-lambda-recipe-from-partition.md) | 1 | a | only mentions q^{1/2} to say it is absent or as a contrast; reword with [2]_q / ℚ(q) |
| [`notation/notation-collisions.md`](../../folio/quantum-observable-universe/notation/notation-collisions.md) | 3 | a | register entry for ǩ = q^{1/2}; follows the drain of ǩ |
| [`nuclear-interactions/jucys-murphy-four-row-wigner-cusp-benchmark.md`](../../folio/quantum-observable-universe/nuclear-interactions/jucys-murphy-four-row-wigner-cusp-benchmark.md) | 2 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`nuclear-interactions/q-beta-cos-resummation.md`](../../folio/quantum-observable-universe/nuclear-interactions/q-beta-cos-resummation.md) | 2 | a | only mentions q^{1/2} to say it is absent or as a contrast; reword with [2]_q / ℚ(q) |
| [`observations/building-block-knots-table6-data.md`](../../folio/quantum-observable-universe/observations/building-block-knots-table6-data.md) | 2 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`observations/elliptic-stability-locus.md`](../../folio/quantum-observable-universe/observations/elliptic-stability-locus.md) | 1 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`observations/eos-borromean-cfl-proof.md`](../../folio/quantum-observable-universe/observations/eos-borromean-cfl-proof.md) | 2 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`observations/hadron-half-life-verification-table1-data.md`](../../folio/quantum-observable-universe/observations/hadron-half-life-verification-table1-data.md) | 2 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`observations/shell-threading-conjecture.md`](../../folio/quantum-observable-universe/observations/shell-threading-conjecture.md) | 4 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`observations/strangelet-double-beta.md`](../../folio/quantum-observable-universe/observations/strangelet-double-beta.md) | 2 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`observations/tritium-decay-knot-equation.md`](../../folio/quantum-observable-universe/observations/tritium-decay-knot-equation.md) | 2 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`predicted-spectra/alpha-em-categorical-trace-ratio.md`](../../folio/quantum-observable-universe/predicted-spectra/alpha-em-categorical-trace-ratio.md) | 1 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`predicted-spectra/bar-t-duality-substrate-proof.md`](../../folio/quantum-observable-universe/predicted-spectra/bar-t-duality-substrate-proof.md) | 3 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`predicted-spectra/beta-decay-skein-properties.md`](../../folio/quantum-observable-universe/predicted-spectra/beta-decay-skein-properties.md) | 15 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`predicted-spectra/chebyshev-torus-coefficients.md`](../../folio/quantum-observable-universe/predicted-spectra/chebyshev-torus-coefficients.md) | 2 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`predicted-spectra/e-hartree-categorical-derivation.md`](../../folio/quantum-observable-universe/predicted-spectra/e-hartree-categorical-derivation.md) | 2 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`predicted-spectra/em-completeness-interpretation.md`](../../folio/quantum-observable-universe/predicted-spectra/em-completeness-interpretation.md) | 2 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`predicted-spectra/em-coupling-projection-discussion.md`](../../folio/quantum-observable-universe/predicted-spectra/em-coupling-projection-discussion.md) | 1 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`predicted-spectra/em-coupling-projection-proof.md`](../../folio/quantum-observable-universe/predicted-spectra/em-coupling-projection-proof.md) | 5 | a | braiding c = q^{1/2}e₊ − q^{-1/2}e₋ in the half-power normalisation; restate with the Hecke eigenvalues q, −q^{-1} (em-spectral ruling) |
| [`predicted-spectra/em-coupling-projection.md`](../../folio/quantum-observable-universe/predicted-spectra/em-coupling-projection.md) | 2 | a | ring ℤ[q^{±1/2},(q−q^{-1})^{-1}] and eigenvalue −q^{-1/2}; restate in the Hecke normalisation |
| [`predicted-spectra/golden-ratio-degeneration.md`](../../folio/quantum-observable-universe/predicted-spectra/golden-ratio-degeneration.md) | 1 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`predicted-spectra/golden-skew-dual-node.md`](../../folio/quantum-observable-universe/predicted-spectra/golden-skew-dual-node.md) | 1 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`predicted-spectra/gram-determinant-plancherel-ratio.md`](../../folio/quantum-observable-universe/predicted-spectra/gram-determinant-plancherel-ratio.md) | 1 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`predicted-spectra/groebner-nf-computation.md`](../../folio/quantum-observable-universe/predicted-spectra/groebner-nf-computation.md) | 3 | a | names ℤ[q^{±1/2}] for traces / volumes that are Laurent in q (z = q³/(q²+1) is rational); state the ring as ℤ[q^{±1}] (check each element) |
| [`predicted-spectra/kummer-shell-closure.md`](../../folio/quantum-observable-universe/predicted-spectra/kummer-shell-closure.md) | 1 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`predicted-spectra/parity-violation-skein-proof.md`](../../folio/quantum-observable-universe/predicted-spectra/parity-violation-skein-proof.md) | 4 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`predicted-spectra/q-chromaticity.md`](../../folio/quantum-observable-universe/predicted-spectra/q-chromaticity.md) | 2 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`predicted-spectra/reidemeister-action-table.md`](../../folio/quantum-observable-universe/predicted-spectra/reidemeister-action-table.md) | 4 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`predicted-spectra/schrodinger-color-falsifiability.md`](../../folio/quantum-observable-universe/predicted-spectra/schrodinger-color-falsifiability.md) | 2 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |
| [`predicted-spectra/schwinger-measure-computational-time.md`](../../folio/quantum-observable-universe/predicted-spectra/schwinger-measure-computational-time.md) | 3 | a | works in a square-root variable (s, u, v, ǩ = q^{1/2}) throughout; take it as the parameter (q^{1/2} ↦ q) |
| [`predicted-spectra/skein-finiteness-bound-table1-data.md`](../../folio/quantum-observable-universe/predicted-spectra/skein-finiteness-bound-table1-data.md) | 2 | a | approximate mixed-pair eigenvalues ≈ q^{3/2}, −q^{-1/2} (geometric means); parameter change |
| [`stochastic-mechanics/bar-involution-table3-data.md`](../../folio/quantum-observable-universe/stochastic-mechanics/bar-involution-table3-data.md) | 2 | a | skein amplitude s = q^{1/2} − q^{-1/2} (Jones normalisation); parameter change gives the Hecke skein h = q − q^{-1} |

## (b) Restatable by clearing a factor

| File | Count | Class | Reason |
|---|---:|:---:|---|
| [`braids-and-knots/braid-group-su2.md`](../../folio/quantum-observable-universe/braids-and-knots/braid-group-su2.md) | 4 | b | q-symmetric basis vector q^{-1/2}e₁⊗e₂ + q^{1/2}e₂⊗e₁; multiply by q^{1/2} (same line: e₁⊗e₂ + q e₂⊗e₁) |
| [`braids-and-knots/q-casimir-exists-proof.md`](../../folio/quantum-observable-universe/braids-and-knots/q-casimir-exists-proof.md) | 1 | b | half-integral j read with q^{1/2}, but the product already lies in ℤ[q^{±1}, d]; clear the factor |
| [`fluid-dynamics/discrete-quantum-pressure.md`](../../folio/quantum-observable-universe/fluid-dynamics/discrete-quantum-pressure.md) | 2 | b | even power (q^{1/2} − q^{-1/2})² = q − 2 + q^{-1} (or |s|²); expand to clear the half-powers |
| [`fluid-dynamics/tower-quantum-pressure.md`](../../folio/quantum-observable-universe/fluid-dynamics/tower-quantum-pressure.md) | 2 | b | even power (q^{1/2} − q^{-1/2})² = q − 2 + q^{-1} (or |s|²); expand to clear the half-powers |
| [`observations/trace-ratio-interpretation.md`](../../folio/quantum-observable-universe/observations/trace-ratio-interpretation.md) | 2 | b | even power (q^{1/2} − q^{-1/2})² = q − 2 + q^{-1} (or |s|²); expand to clear the half-powers |
| [`predicted-spectra/hadron-half-life-proof.md`](../../folio/quantum-observable-universe/predicted-spectra/hadron-half-life-proof.md) | 2 | b | even power (q^{1/2} − q^{-1/2})² = q − 2 + q^{-1} (or |s|²); expand to clear the half-powers |
| [`predicted-spectra/quantum-dilogarithm-volume-consequences.md`](../../folio/quantum-observable-universe/predicted-spectra/quantum-dilogarithm-volume-consequences.md) | 2 | b | even power (q^{1/2} − q^{-1/2})² = q − 2 + q^{-1} (or |s|²); expand to clear the half-powers |
| [`predicted-spectra/trace-ratio-observable-proof.md`](../../folio/quantum-observable-universe/predicted-spectra/trace-ratio-observable-proof.md) | 2 | b | even power (q^{1/2} − q^{-1/2})² = q − 2 + q^{-1} (or |s|²); expand to clear the half-powers |

## (c) Genuinely needs q^{1/2} (as stated)

| File | Count | Class | Reason |
|---|---:|:---:|---|
| [`appendix-mass-binding-algorithms/tm-interactions.md`](../../folio/quantum-observable-universe/appendix-mass-binding-algorithms/tm-interactions.md) | 3 | c | quotes a retired Φ(q) with q^{3/2}; history, drain by retirement (owner consent) |
| [`appendix-mass-binding-algorithms/tm-notation-table2-data.md`](../../folio/quantum-observable-universe/appendix-mass-binding-algorithms/tm-notation-table2-data.md) | 2 | c | table of Jones values of links (Hopf link −q^{-5/2} − q^{-1/2}); classical values |
| [`appendix-standard-model/bring-a4-seesaw-pmns-comparison.md`](../../folio/quantum-observable-universe/appendix-standard-model/bring-a4-seesaw-pmns-comparison.md) | 2 | c | numeric q_0^{±1/2} framing factor inside a physics claim (half-ribbon / Dirac lock) |
| [`appendix-standard-model/complex-skew-cayley-full-ckm-jarlskog-comparison.md`](../../folio/quantum-observable-universe/appendix-standard-model/complex-skew-cayley-full-ckm-jarlskog-comparison.md) | 1 | c | numeric q_0^{±1/2} framing factor inside a physics claim (half-ribbon / Dirac lock) |
| [`appendix-surreals/categorical-sha-local-global.md`](../../folio/quantum-observable-universe/appendix-surreals/categorical-sha-local-global.md) | 2 | c | q is a finite-field size (Weil bound |α| = q^{1/2}), not the aether parameter |
| [`appendix-surreals/jones-birthday.md`](../../folio/quantum-observable-universe/appendix-surreals/jones-birthday.md) | 2 | c | classical Jones / Kauffman value or normalisation (even-component links, writhe framing, Jones skein); comparison with the literature |
| [`climax-volume-mass/commutative-crossing-energy.md`](../../folio/quantum-observable-universe/climax-volume-mass/commutative-crossing-energy.md) | 2 | c | ribbon twist / half-ribbon framing factor θ = q^{±1/2} is the content |
| [`eightfold-way/nonet-annular-singlet-and-borromean-discharge-comparison.md`](../../folio/quantum-observable-universe/eightfold-way/nonet-annular-singlet-and-borromean-discharge-comparison.md) | 6 | c | numeric q_0^{±1/2} framing factor inside a physics claim (half-ribbon / Dirac lock) |
| [`fluid-dynamics/half-twist-dihedral-framing-and-pion-sphere-ladder-benchmark.md`](../../folio/quantum-observable-universe/fluid-dynamics/half-twist-dihedral-framing-and-pion-sphere-ladder-benchmark.md) | 2 | c | numeric q_0^{±1/2} framing factor inside a physics claim (half-ribbon / Dirac lock) |
| [`fluid-dynamics/tfcg-half-twist-k2-pion-sphere-unification.md`](../../folio/quantum-observable-universe/fluid-dynamics/tfcg-half-twist-k2-pion-sphere-unification.md) | 2 | c | ribbon twist / half-ribbon framing factor θ = q^{±1/2} is the content |
| [`introduction/intro-sm-26-parameters.md`](../../folio/quantum-observable-universe/introduction/intro-sm-26-parameters.md) | 1 | c | numeric q_0^{±1/2} framing factor inside a physics claim (half-ribbon / Dirac lock) |
| [`introduction/intro-sm-completeness-synopsis.md`](../../folio/quantum-observable-universe/introduction/intro-sm-completeness-synopsis.md) | 1 | c | numeric q_0^{±1/2} framing factor inside a physics claim (half-ribbon / Dirac lock) |
| [`lean/BraidKnotOctonion/BraidGroupNStrand.lean`](../../folio/quantum-observable-universe/lean/BraidKnotOctonion/BraidGroupNStrand.lean) | 1 | c | legacy convention N (markovZN at u = √q); history |
| [`lean/QOU/BraidsAndKnots/QBetaPerBlockChiClosedForms.lean`](../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/QBetaPerBlockChiClosedForms.lean) | 1 | c | markov_parameter_root = s/(1+q), convention C; history |
| [`lean/QOU/BraidsAndKnots/QSubstrate.lean`](../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/QSubstrate.lean) | 1 | c | SubstrateRoot t² = q₀: the archimedean realisation of √q₀ for consumers; drains with them |
| [`lean/QOU/BringsSurface/ComplexifiedCartanModularDoubleHitchinBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/BringsSurface/ComplexifiedCartanModularDoubleHitchinBridge.lean) | 194 | c | modular double: qHalf and qTildeHalf are the two b-parameters |
| [`lean/QOU/Core/C1ConnectionAlgebraicIdentities.lean`](../../folio/quantum-observable-universe/lean/QOU/Core/C1ConnectionAlgebraicIdentities.lean) | 2 | c | ramified base change q = p² (Newton slope 1/2) is the mathematics |
| [`lean/QOU/Core/C1SeriesCoeffs.lean`](../../folio/quantum-observable-universe/lean/QOU/Core/C1SeriesCoeffs.lean) | 1 | c | ramified base change q = p² (Newton slope 1/2) is the mathematics |
| [`lean/QOU/Core/ExteriorQuotientNormalisation.lean`](../../folio/quantum-observable-universe/lean/QOU/Core/ExteriorQuotientNormalisation.lean) | 1 | c | no-go theorem: states the refuted half-twist normalisation s·s = q to refute it |
| [`lean/QOU/Core/NamedChoiceWave2Closures.lean`](../../folio/quantum-observable-universe/lean/QOU/Core/NamedChoiceWave2Closures.lean) | 55 | c | ribbon twist / half-ribbon framing factor θ = q^{±1/2} is the content |
| [`lean/QOU/EightfoldWay/FlavorSplitSubstrateMass.lean`](../../folio/quantum-observable-universe/lean/QOU/EightfoldWay/FlavorSplitSubstrateMass.lean) | 2 | c | ribbon twist / half-ribbon framing factor θ = q^{±1/2} is the content |
| [`lean/QOU/EightfoldWay/NonetAnnularSingletAndBorromeanDischarge.lean`](../../folio/quantum-observable-universe/lean/QOU/EightfoldWay/NonetAnnularSingletAndBorromeanDischarge.lean) | 53 | c | ribbon twist / half-ribbon framing factor θ = q^{±1/2} is the content |
| [`lean/QOU/Nuclear/BorromeanDiquarkQuadrupoleSplit.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/BorromeanDiquarkQuadrupoleSplit.lean) | 69 | c | ribbon twist / half-ribbon framing factor θ = q^{±1/2} is the content |
| [`lean/QOU/Nuclear/C1NewtonRamification.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/C1NewtonRamification.lean) | 4 | c | ramified base change q = p² (Newton slope 1/2) is the mathematics |
| [`lean/QOU/Nuclear/DFrameClosedFormExponents.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/DFrameClosedFormExponents.lean) | 1 | c | convention-C spelling zC with s² = q; history |
| [`lean/QOU/Nuclear/EdgeLinkArcFactor.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/EdgeLinkArcFactor.lean) | 2 | c | per-cell arc factor q^{-1/2} from link locality is a framing factor |
| [`lean/QOU/Nuclear/HalfTwistDihedralFramingAndPionSphereLadder.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/HalfTwistDihedralFramingAndPionSphereLadder.lean) | 136 | c | ribbon twist / half-ribbon framing factor θ = q^{±1/2} is the content |
| [`lean/QOU/Nuclear/InterfaceScalar.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/InterfaceScalar.lean) | 1 | c | convention-C root-defined items (x² = q); history |
| [`lean/QOU/Observations/RydbergContentLadder.lean`](../../folio/quantum-observable-universe/lean/QOU/Observations/RydbergContentLadder.lean) | 5 | c | no-go against the Kibler–Négadi ladder, whose half-integer j needs [k/2]_q; literature comparison |
| [`lean/QOU/StandardModel/PostLandingSmClassDischarges.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/PostLandingSmClassDischarges.lean) | 26 | c | ribbon twist / half-ribbon framing factor θ = q^{±1/2} is the content |
| [`lean/QOU/Transcendental/BraidKnotOctonion/MarkovZNLegacy.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/BraidKnotOctonion/MarkovZNLegacy.lean) | 3 | c | legacy convention N / C at √q; history |
| [`lean/QOU/Transcendental/BraidsAndKnots/QBetaCanonicalMarkovWeightsExplicitSpec.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/QBetaCanonicalMarkovWeightsExplicitSpec.lean) | 6 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`lean/QOU/Transcendental/BraidsAndKnots/QBetaPerBlockChiClosedFormsReal/MarkovParameterSymmetricForm.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/QBetaPerBlockChiClosedFormsReal/MarkovParameterSymmetricForm.lean) | 7 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`lean/QOU/Transcendental/BraidsAndKnots/QBetaQStarClosedFormExclusion.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/QBetaQStarClosedFormExclusion.lean) | 2 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`lean/QOU/Transcendental/BraidsAndKnots/QSubstrateSqrt.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/QSubstrateSqrt.lean) | 2 | c | produces the real root q₀^{1/2} for SubstrateRoot; drains with its consumers |
| [`lean/QOU/Transcendental/HeckeTemperleyLieb/MarkovAxiomsPrimitiveReal.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/HeckeTemperleyLieb/MarkovAxiomsPrimitiveReal.lean) | 2 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`lean/QOU/Transcendental/HeckeTemperleyLieb/MarkovConventionSeparation.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/HeckeTemperleyLieb/MarkovConventionSeparation.lean) | 3 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`lean/QOU/Transcendental/MassTheory/GroundStateOrderingRefutationReal/ZCLtSelf.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/GroundStateOrderingRefutationReal/ZCLtSelf.lean) | 1 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`lean/QOU/Transcendental/MassTheory/GroundStateOrderingRefutationReal/ZCSqEq.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/GroundStateOrderingRefutationReal/ZCSqEq.lean) | 1 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`lean/QOU/Transcendental/MathlibExt/RpowAlgebra.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/MathlibExt/RpowAlgebra.lean) | 8 | c | library lemma relating q^(1/2) to √q behind the archimedean cut; consumers drain, the lemma stays |
| [`lean/QOU/Transcendental/Nuclear/C1ConnectionAlgebraicIdentities.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/Nuclear/C1ConnectionAlgebraicIdentities.lean) | 3 | c | ramified base change q = p² (Newton slope 1/2) is the mathematics |
| [`lean/QOU/Transcendental/Nuclear/C1ConnectionAnalyticDischarge.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/Nuclear/C1ConnectionAnalyticDischarge.lean) | 2 | c | ramified base change q = p² (Newton slope 1/2) is the mathematics |
| [`lean/QOU/Transcendental/Nuclear/DecayLadderConventionDPositivityReal.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/Nuclear/DecayLadderConventionDPositivityReal.lean) | 4 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`lean/QOU/Transcendental/Nuclear/EigenphaseCarrierVacuity.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/Nuclear/EigenphaseCarrierVacuity.lean) | 2 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`lean/QOU/Transcendental/Nuclear/HalfTwistDihedralFramingReal.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/Nuclear/HalfTwistDihedralFramingReal.lean) | 10 | c | ribbon twist / half-ribbon framing factor θ = q^{±1/2} is the content |
| [`lean/QOU/Transcendental/Nuclear/InterfaceScalarReal.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/Nuclear/InterfaceScalarReal.lean) | 5 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`lean/QOU/Transcendental/RpowSqrtHelpers.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/RpowSqrtHelpers.lean) | 4 | c | library lemma relating q^(1/2) to √q behind the archimedean cut; consumers drain, the lemma stays |
| [`lean/QOU/Transcendental/Zeta/KowalskiWeylBeta.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/Zeta/KowalskiWeylBeta.lean) | 2 | c | q is a finite-field size (Weil bound |α| = q^{1/2}), not the aether parameter |
| [`mass-endomorphism/conj-qbeta-c-k-closed-forms-derivation.md`](../../folio/quantum-observable-universe/mass-endomorphism/conj-qbeta-c-k-closed-forms-derivation.md) | 4 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`mass-endomorphism/conj-qbeta-c-k-closed-forms.md`](../../folio/quantum-observable-universe/mass-endomorphism/conj-qbeta-c-k-closed-forms.md) | 2 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`mass-endomorphism/markov-z-reconciliation.md`](../../folio/quantum-observable-universe/mass-endomorphism/markov-z-reconciliation.md) | 9 | c | reconciles the Markov z with the Jones normalisation (z_J, [2]_{√q}); comparison with the literature |
| [`mass-endomorphism/mass-endomorphism-conjecture.md`](../../folio/quantum-observable-universe/mass-endomorphism/mass-endomorphism-conjecture.md) | 2 | c | identifies tr_M with the Jones polynomial (Laurent in q^{1/2}); the ring of Vol_q part is (a) |
| [`mass-endomorphism/qbeta-canonical-markov-weights-explicit-instance-comparison.md`](../../folio/quantum-observable-universe/mass-endomorphism/qbeta-canonical-markov-weights-explicit-instance-comparison.md) | 1 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`mass-endomorphism/qbeta-canonical-markov-weights-explicit-instance-proof.md`](../../folio/quantum-observable-universe/mass-endomorphism/qbeta-canonical-markov-weights-explicit-instance-proof.md) | 2 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`mass-endomorphism/qbeta-canonical-markov-weights-explicit-instance.md`](../../folio/quantum-observable-universe/mass-endomorphism/qbeta-canonical-markov-weights-explicit-instance.md) | 4 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`mass-theory/archimedean-image-table-table1-data.md`](../../folio/quantum-observable-universe/mass-theory/archimedean-image-table-table1-data.md) | 2 | c | classical Jones / Kauffman value or normalisation (even-component links, writhe framing, Jones skein); comparison with the literature |
| [`mass-theory/binding-genfun-qdifference.md`](../../folio/quantum-observable-universe/mass-theory/binding-genfun-qdifference.md) | 1 | c | ramified base change q = p² (Newton slope 1/2) is the mathematics |
| [`mass-theory/em-spectral-completeness.md`](../../folio/quantum-observable-universe/mass-theory/em-spectral-completeness.md) | 6 | c | after the 2026-12-11 Hecke restatement only the Jones/Kauffman comparison remark keeps q^{1/2} (owner ruling) |
| [`mass-theory/flavor-split-substrate-comparison.md`](../../folio/quantum-observable-universe/mass-theory/flavor-split-substrate-comparison.md) | 9 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`mass-theory/hoefsmit-V21-cos-symmetrization.md`](../../folio/quantum-observable-universe/mass-theory/hoefsmit-V21-cos-symmetrization.md) | 2 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`mass-theory/hook-weight-derivation-proof.md`](../../folio/quantum-observable-universe/mass-theory/hook-weight-derivation-proof.md) | 2 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`mass-theory/interface-knot-markov-z-numerical.md`](../../folio/quantum-observable-universe/mass-theory/interface-knot-markov-z-numerical.md) | 1 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`mass-theory/markov-pair-z2.md`](../../folio/quantum-observable-universe/mass-theory/markov-pair-z2.md) | 5 | c | compares the loop value [2]_q with the TL/Jones loop q^{1/2}+q^{-1/2} |
| [`mass-theory/markov-trace-ratio-exact-proof.md`](../../folio/quantum-observable-universe/mass-theory/markov-trace-ratio-exact-proof.md) | 8 | c | classical Jones / Kauffman value or normalisation (even-component links, writhe framing, Jones skein); comparison with the literature |
| [`mass-theory/markov-trace-ratio-exact.md`](../../folio/quantum-observable-universe/mass-theory/markov-trace-ratio-exact.md) | 4 | c | classical Jones / Kauffman value or normalisation (even-component links, writhe framing, Jones skein); comparison with the literature |
| [`mass-theory/q-beta-c3-hopf-three-fold-markov-context.md`](../../folio/quantum-observable-universe/mass-theory/q-beta-c3-hopf-three-fold-markov-context.md) | 1 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`mass-theory/q-beta-categorical-precision-ladder-context.md`](../../folio/quantum-observable-universe/mass-theory/q-beta-categorical-precision-ladder-context.md) | 2 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`mass-theory/q-beta-q-eq-one-shadow-gate-proof.md`](../../folio/quantum-observable-universe/mass-theory/q-beta-q-eq-one-shadow-gate-proof.md) | 6 | c | classical Jones / Kauffman value or normalisation (even-component links, writhe framing, Jones skein); comparison with the literature |
| [`mass-theory/q-beta-radius-of-convergence-gate.md`](../../folio/quantum-observable-universe/mass-theory/q-beta-radius-of-convergence-gate.md) | 1 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`mass-theory/qbeta-z-recursion-to-ck-recursion-bridge-proof.md`](../../folio/quantum-observable-universe/mass-theory/qbeta-z-recursion-to-ck-recursion-bridge-proof.md) | 1 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`mass-theory/rem-qstar-decay-sector-q0.md`](../../folio/quantum-observable-universe/mass-theory/rem-qstar-decay-sector-q0.md) | 8 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`mass-theory/square-series-multisummability-prior-art.md`](../../folio/quantum-observable-universe/mass-theory/square-series-multisummability-prior-art.md) | 1 | c | ramified base change q = p² (Newton slope 1/2) is the mathematics |
| [`models-of-qous/jones-polynomials.md`](../../folio/quantum-observable-universe/models-of-qous/jones-polynomials.md) | 1 | c | classical Jones / Kauffman value or normalisation (even-component links, writhe framing, Jones skein); comparison with the literature |
| [`notation/notation-register-table3-data.md`](../../folio/quantum-observable-universe/notation/notation-register-table3-data.md) | 4 | c | notation rule that names the forbidden form 1/(q^{1/2}+q^{-1/2}) |
| [`nuclear-interactions/audit/qbeta-trace-counit-convergence-probe.md`](../../folio/quantum-observable-universe/nuclear-interactions/audit/qbeta-trace-counit-convergence-probe.md) | 2 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`nuclear-interactions/b3-local-minimum.md`](../../folio/quantum-observable-universe/nuclear-interactions/b3-local-minimum.md) | 2 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`nuclear-interactions/borromean-diquark-quadrupole-split-comparison.md`](../../folio/quantum-observable-universe/nuclear-interactions/borromean-diquark-quadrupole-split-comparison.md) | 6 | c | numeric q_0^{±1/2} framing factor inside a physics claim (half-ribbon / Dirac lock) |
| [`nuclear-interactions/borromean-diquark-quadrupole-split.md`](../../folio/quantum-observable-universe/nuclear-interactions/borromean-diquark-quadrupole-split.md) | 1 | c | ribbon twist / half-ribbon framing factor θ = q^{±1/2} is the content |
| [`nuclear-interactions/cottingham-np-split-comparison.md`](../../folio/quantum-observable-universe/nuclear-interactions/cottingham-np-split-comparison.md) | 1 | c | numeric q_0^{±1/2} framing factor inside a physics claim (half-ribbon / Dirac lock) |
| [`nuclear-interactions/interface-band-between-isospin-weights.md`](../../folio/quantum-observable-universe/nuclear-interactions/interface-band-between-isospin-weights.md) | 2 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`observations/atom-mass-full-hecke.md`](../../folio/quantum-observable-universe/observations/atom-mass-full-hecke.md) | 2 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`observations/borromean-diquark-quadrupole-split-conjecture.md`](../../folio/quantum-observable-universe/observations/borromean-diquark-quadrupole-split-conjecture.md) | 4 | c | ribbon twist / half-ribbon framing factor θ = q^{±1/2} is the content |
| [`observations/building-block-knots-table3-data.md`](../../folio/quantum-observable-universe/observations/building-block-knots-table3-data.md) | 12 | c | table of Jones values of links; classical values |
| [`observations/building-block-knots.md`](../../folio/quantum-observable-universe/observations/building-block-knots.md) | 4 | c | classical Jones / Kauffman value or normalisation (even-component links, writhe framing, Jones skein); comparison with the literature |
| [`observations/feynman-qou-comparison.md`](../../folio/quantum-observable-universe/observations/feynman-qou-comparison.md) | 2 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`observations/mu-p-residual-two-readings.md`](../../folio/quantum-observable-universe/observations/mu-p-residual-two-readings.md) | 2 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`observations/qvalue-observation.md`](../../folio/quantum-observable-universe/observations/qvalue-observation.md) | 4 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`predicted-spectra/spectrahedral-phase-collapse-melt.md`](../../folio/quantum-observable-universe/predicted-spectra/spectrahedral-phase-collapse-melt.md) | 2 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`predicted-spectra/spectrahedral-phase-collapse-prior-art.md`](../../folio/quantum-observable-universe/predicted-spectra/spectrahedral-phase-collapse-prior-art.md) | 1 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`predicted-spectra/topology-geometry-boundary-table-data.md`](../../folio/quantum-observable-universe/predicted-spectra/topology-geometry-boundary-table-data.md) | 4 | c | convention-C history: z_aux = √q/(q+1) = 1/(q^{1/2}+q^{-1/2}) is needed as stated; the drain is retirement to fsh-guts (owner consent), not a restatement |
| [`quantum-observable-universes/braiding-conventions-intro.md`](../../folio/quantum-observable-universe/quantum-observable-universes/braiding-conventions-intro.md) | 1 | c | ribbon twist / half-ribbon framing factor θ = q^{±1/2} is the content |
| [`quantum-observable-universes/sign-as-spin-structure.md`](../../folio/quantum-observable-universe/quantum-observable-universes/sign-as-spin-structure.md) | 1 | c | ribbon twist / half-ribbon framing factor θ = q^{±1/2} is the content |
| [`quantum-observable-universes/sqrt-q-ribbon-structure.md`](../../folio/quantum-observable-universe/quantum-observable-universes/sqrt-q-ribbon-structure.md) | 2 | c | ribbon twist / half-ribbon framing factor θ = q^{±1/2} is the content |
