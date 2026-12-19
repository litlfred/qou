# Muon g−2: synthesis (2026-12-18)

## Status of the anomaly (literature.md, checked against WP25 and E989)
- Experiment: world average 116 592 071.5(14.5) × 10⁻¹¹ (124 ppb). The FNAL-only value is 070.5(14.8), 127 ppb.
- SM, WP25 (lattice HVP): 116 592 033(62). Δ = 38(63), so there is no significant anomaly.
- The open tension is within the theory: lattice HVP versus e⁺e⁻ data. CMD-3 and KLOE differ by about 5σ in the ρ window. BMW/DMZ give 715.1, Mainz gives 724.5.

## What qou can say today
1. **Decoupled from the mass-ratio tension.** qou's two input tensions are tiny in a_μ:
   - the +211 ppb in m_μ/m_e moves a_μ by 3.8e-13;
   - α Form B moves it by 4.3e-13;
   - the experimental σ is 1.45e-10, so both are about 400× smaller.

   The mass-ratio problem and g−2 are independent at current precision. Every term of a_μ that matters is hadronic.
2. **A1 (definition from the photon class).** Response ρ(ℓ) = m(ℓV)/m(ℓ), with V the φ₀₁ direction.
   - Electron: ρ(e) = 1 for every q and every trace, from the braid relation alone. Lean `LeptonGFactorTree.lean` is sorry-free and passes lean-verify.
   - Muon: ρ(μ) − 1 = (q⁶−1)(q¹⁰+1)/(q²(q²+1)(q⁸+q⁴−q²+1)) ≈ 0.338 at q₀, which gives g_μ ≈ 2.68. That is a defect of the definition.
   - No Schwinger term at one-photon order: c(ℓ) is in ℚ(q) and is 0 at q = 1.
   - The response also depends on the representative inside the photon's B₃ class.
   - Verdict: negative for this definition. A working definition must be a class function and must give ρ = 1 for every charged lepton at tree level.
3. **A2 (periods).** A₂ and A₃ are ℚ-combinations of level-2 MZVs: ln 2 and ζ(3̄,1̄) need the cyclotomic N = 2 associator, not Φ_KZ. A₄ needs levels 4 and 6 plus elliptic constants.
   - Le–Murakami: the Kontsevich integrals of closed braids are rational, so a lepton trace cannot output ζ(3) or ln 2.
   - Nothing qou-native selects the coefficients 197/144, 1/12, …
   - Verdict: a re-expression only.

## Re-prioritised attacks
- **A1′:** define g as a class function. Candidates: a GDH-type sum rule (positive functional, reproduces Schwinger; hep-ph/0407313), or a response averaged over the B₃ class. Preregister ρ(μ) = ρ(τ) = 1 at tree level as the first test.
- **A3:** HVP as an SDP over a qou ρ/ω/φ spectral measure. The bootstrap prior art (arXiv:2605.20509) exists, but qou's meson widths are too weak today. Bounds from moments alone span about 130e-10, against a gap of about 20e-10.
- **A2:** park it. Track Schnetz's coaction on g−2 (1711.05118) and Broadhurst–Kreimer as prior art.

## Prior art to add to qou's bibliography
Schnetz 1711.05118; Broadhurst–Delbourgo–Kreimer hep-ph/9509296; Broadhurst–Kreimer hep-ph/9504352 and hep-th/9609128; Laporta–Remiddi (Phys. Lett. B379 (1996) 283); Laporta 2017; WP25 (arXiv:2505.21476); E989 final (arXiv:2506.03069).
