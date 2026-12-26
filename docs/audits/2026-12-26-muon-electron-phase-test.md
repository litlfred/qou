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
