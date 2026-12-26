# Test of the electron-phase lead for the mass unit s (2026-12-26)

Carl's tap, 2026-12-26: "Open the PR and test the lead". The lead is candidate S4 of `2026-12-26-muon-rule-for-the-unit.md`: a particle is one state
whose phase x is an eigenvalue of its own word under B₃ → SL₂(ℤ), and its mass is s·|Im x|. For the electron word this gives s = m_e.

## The test, written before the Lean proofs

The rule has no free number, so it says something about every word. It is applied as it stands to the ruled words:

- **neutrino:** σ₁^{±1}, the rung g = 0 of the lepton rule;
- **positron:** the mirror word σ₀⁻¹σ₁⁻¹σ₀⁻¹;
- **muon and tau:** σ₀⁴σ₁⁻¹, and both ruled forms of tau, σ₀⁶σ₁⁻¹ and σ₀⁵σ₁σ₀.

**Pass:** the positron has the mass of the electron, and every other particle gets a non-zero mass different from the electron's. **Fail:** some massive particle gets
mass zero, no value, or the electron's mass. The rule must also give one value for the two forms of the same particle, if the paper treats them as one.

The three gaps are then tested in the same way: use *one* reading for both the electron and the muon, and see whether the law m_μ = m_e·Vol(4₁)/ħ² comes out.

**How blind this is.** The traces take a line of arithmetic, and the masses of these particles are known, so this is not a blind test. Its value is that the rule was
fixed in the earlier audit, before these words were tried, and leaves nothing to adjust.

## Result: the lead fails

Lean: `QOU/MassTheory/ElectronPhaseTest.lean`, sorry-free. The trace t of a word fixes the mass by 4·(m/s)² = 4 − t².

| Particle | Word | Trace | Mass under the rule |
|---|---|---|---|
| electron | σ₀σ₁σ₀ | 0 | s |
| positron | σ₀⁻¹σ₁⁻¹σ₀⁻¹ | 0 | s |
| neutrino | σ₁^{±1} | 2 | 0 |
| muon | σ₀⁴σ₁⁻¹ | 6 | none, the eigenvalues are real |
| tau | σ₀⁶σ₁⁻¹ | 8 | none |
| tau, other form | σ₀⁵σ₁σ₀ | −4 | none |

- **Only the positron passes.** It is the mirror of the electron, so this is a weak success.
- **The rule knows only three masses for any word at all:** 0, (√3/2)·s and s (`allowed_values`). It cannot be a mass rule for a family of particles.
- **It depends on the word, not on the link.** The lepton rule allows a stabilisation by σ₁ or by σ₁⁻¹. For the electron, σ₀²σ₁ has trace 0 and σ₀²σ₁⁻¹ has trace 4
  (`trace_pos`, `trace_neg` with n = 2). Both close to the Hopf link. The first gives s and the second gives nothing. The mass in `def:mass-identity` is the same for all
  words of a link, so this rule is not of that kind.

## The three gaps

None of them can be closed by using one reading for both particles.

1. **One state or all states.** With all states for both, the electron at phase i gets Σ Im(iⁿ)/n², which is Catalan's constant G ≈ 0.916. The law becomes
   m_μ = m_e·Vol(4₁)/(G·ħ²). With one state for both, the two tetrahedra of shape e^{iπ/3} give √3 in place of Vol(4₁). Neither is the muon law.
2. **Word or connector.** From its own word, the muon has no phase. Its connector has trace 3, so it has none either.
3. **Eigenvalue or shape.** Reading eigenvalues gives the electron s and the muon nothing. Reading tetrahedron shapes gives the muon Vol(4₁), but the electron word has finite
   order in SL₂(ℤ), so its bundle is not hyperbolic and has volume 0. Each reading works for exactly one of the two particles.

So s = m_e comes out only if a different rule is chosen for each particle. That is the assumption s = m_e in another form.

**The lead is closed and should not be retried** in the form "one state, phase from the SL₂(ℤ) word". Not covered: phases from a larger representation of B₃,
where the electron and the muon might both have one. Nothing found here suggests one.

## What this leaves

The muon law still rests on the three assumptions in `2026-12-26-muon-law-summary.md`, and s = m_e is one of them. The 211 ppb gap is untouched.

## Literature

- Thurston, *Three-dimensional manifolds, Kleinian groups and hyperbolic geometry* (1982): a punctured-torus bundle is hyperbolic exactly when its monodromy is of Anosov type.
- Lewin, *Polylogarithms and associated functions* (1981): Im Li₂(i) is Catalan's constant.
- Corpus: `LeptonFareyWords.lean` (the electron word is periodic), `2026-12-01-mtower-f18e-sl2z-connector-test.md` (traces of the words and connectors),
  `2026-12-26-mu-p-three-lepton-rule` (no single rule covers the three charged leptons).
