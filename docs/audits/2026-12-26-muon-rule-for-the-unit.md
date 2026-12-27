# Is there a rule that fixes the mass unit s? Candidates (2026-12-26)

Carl, 2026-12-26: "Look for rule". The derivation gives m_μ = s · Vol(4₁)/ħ², and the muon law is s = m_e
(`2026-12-26-muon-law-summary.md`). A rule must give s/m_e without using a measured muon mass.

## Candidates, written before any Lean proof

- **S1. One common unit.** Every mass is its ring value times one unit. Already known to contradict the muon law: ring values make the
  muon no heavier than the electron (thread on Newton's constant).
- **S2. A rule in the paper's own ring.** Some linear relation between the bare volume mass s·V and m_e whose coefficients are built from q and
  whole numbers, as every relation from braid words, traces and dimensions is.
- **S3. Arithmetic normalisation.** The natural whole unit of volume, the regular ideal tetrahedron (the generator of the Bloch group in play),
  weighs one electron.
- **S4. One readout for both particles.** The quantum dilogarithm of a tetrahedron counts the states of a gas. The electron is a *single* state,
  read by the same readout (residue at q = 1, imaginary part). Its phase is an eigenvalue of its own word under the map B₃ → SL₂(ℤ) that the paper
  uses for the connector.

**Disclosure.** S4 was found by asking what the law s = m_e would need. That it returns s = m_e is therefore not evidence for it. What can be judged is
whether its ingredients are forced and whether it is consistent.

To decide by proof only. No measured value is used.

## Answer

**The paper contains no rule that fixes s, and no rule of its usual kind can give the muon law. One candidate, S4, would give s = m_e, but it rests on
choices that nothing forces, and it reads the two particles differently.** Lean: `QOU/MassTheory/MuonUnitRule.lean`.

### S1 is excluded

Known before. Ring values give m_μ ≤ m_e for q ≥ 1 (`ringRatio_le_one`).

### S2: no linear rule with ring coefficients can give s = m_e

Let a·(s·V) + b·m_e = 0 be a rule with a and b polynomials in q and q⁻¹ with whole coefficients. If it held for s = m_e, then a·V + b = 0. When V satisfies
no such relation, both a and b are zero (`ring_rule_trivial`), so the rule says nothing. With q a free variable, the condition on V is that Vol(4₁) is irrational,
which is expected but not known.

This covers every linear relation built from braid words, traces, quantum dimensions and state counts. **So a rule that fixes s at m_e has to compare s itself
with m_e, not the mass s·V.** In words, it has to say what a *unit of volume* weighs. The proton law is no exception: it relates m_p to s·V and m_e, and gives
a condition on s only if m_p is known from elsewhere.

### S3 gives a different law

If the regular ideal tetrahedron weighs one electron, then s·v₃ = m_e with v₃ = Vol(4₁)/2, and m_μ = 2 m_e/ħ². This is a rule, and it has a natural
reason: the tetrahedron generates the classes in play. But it contradicts the muon law, since v₃ ≠ 1. The same happens for
the other usual normalisations of the volume, such as Vol/2π in the volume conjecture and Vol/6π in L²-torsion. The law s = m_e picks the volume measured with
curvature −1, and none of these reasons singles that out.

### S4: a lead with three gaps

The readout of the muon takes the residue at q = 1 of −log(x; p)_∞ = Σ xⁿ/(n(1 − pⁿ)) at each tetrahedron shape x, and then the imaginary part. The first
term, x/(1 − p), is a single state. Its residue is x. Its mass is therefore s·Im x.

For a phase x with x + x⁻¹ = t, the imaginary part satisfies 4·(Im x)² = 4 − t² (`phase_sq`). The paper's map B₃ → SL₂(ℤ) sends the electron word σ₀σ₁σ₀ to
the matrix (0 1; −1 0) (`img_delta` in `LeptonFareyWords.lean`). It has trace 0 and eigenvalues ±i. So the electron has mass s, up to sign
(`single_state_unit`), and **s = m_e**.

What is not forced:

1. **One state against all states.** The muon is read from the whole sum over n and the electron from the term n = 1. The whole sum at x = i gives
   Catalan's constant, not 1. A reason would be that the electron is cut off after one quantum while the muon is not. The dichotomy (`free_or_cutoff`)
   allows both but does not assign them.
2. **Word against connector.** The electron is read from its own word and the muon from its connector with the electron. The muon's own word has trace
   6, so its eigenvalues are real and the same rule gives it no mass. This is the more serious gap: it is not one rule for two particles.
3. **Shape against eigenvalue.** For the muon, x is the shape of a tetrahedron. For the electron, x is an eigenvalue. No map between the two is known here.

The readout itself is also constrained. It changes sign under conjugation of x, so it vanishes on every state with a real phase
(`odd_readout_eq_zero`). An electron read as a plain count of one would have mass 0. The phase i is therefore essential, not decoration.

**Status of S4: a lead, not adopted, and not evidence for the law.** It was found by working back from s = m_e. A fair test needs a statement made in advance
about a third particle, or a derivation of points 1 to 3.

## What this means for the gap

Nothing here changes s by a small amount. S4, if it could be completed, would give s = m_e exactly and leave the 211 ppb unexplained on the muon side.

## Literature

- Faddeev and Kashaev, *Quantum dilogarithm* (1994): the sum over n and its expansion at q = 1.
- Neumann, *Extended Bloch group and the Cheeger–Chern–Simons class* (2004): the regular ideal tetrahedron in the Bloch group.
- Lück and Schick, arXiv:math/9805070: L²-torsion as −Vol/6π for hyperbolic three-manifolds.
- Guéritaud and Futer, *On canonical triangulations of once-punctured torus bundles and two-bridge link complements* (2006): the punctured-torus bundle
  behind the connector.
- Corpus: `2026-12-04-electron-mass-origin.md` (m_e is an input), the thread on Newton's constant (S1), `2026-12-01-mtower-f18e-sl2z-connector-test.md`
  (traces of the words).
- Not found: a source that ties the unit of hyperbolic volume to the mass of a particle.

**Later the same day:** S4 was tested and fails. See `2026-12-26-muon-electron-phase-test.md`.
