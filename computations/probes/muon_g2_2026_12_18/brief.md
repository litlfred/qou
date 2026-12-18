# Muon anomaly a_μ = (g − 2)/2: six-step brief (2026-12-18)

Thread "Derive the muon mass ratio and g−2". Carl 19:07Z: "there is also the muon anonomly...".

## 1. Physics statement

a_μ = (g_μ − 2)/2. Experiment (Fermilab E989 final, June 2025, with BNL E821):
a_μ(exp) = 116 592 071.5(14.5) × 10⁻¹¹ (127 ppb). Standard Model (Muon g−2 Theory
Initiative WP25, 2025, HVP from lattice QCD): a_μ(SM) = 116 592 033(62) × 10⁻¹¹.
Difference 38(63) × 10⁻¹¹: no significant anomaly any more. The live tension has moved
inside the theory: the leading hadronic vacuum polarisation (HVP) from lattice QCD versus
the dispersive e⁺e⁻ → hadrons data (CMD-3 versus KLOE/BaBar/earlier CMD-2/SND).
(Numbers to re-check against the primary papers before they enter any doc.)

Budget (×10⁻¹¹): QED 116 584 718.8 (99.993 %), EW 154.4, HVP LO ≈ 7132 (lattice),
HVP NLO/NNLO ≈ −99, HLbL ≈ 112. Error is all hadronic.

## 2. Math statements (≥ 2)

(a) **Linear response of a lepton trace.** g is the coefficient of the linear response of
the lepton's state (the trace of its braid word, the muon T(2,4) / σ₀³L) to the magnetic
component of the photon class 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹ (the 2026-12-15 photon ruling),
normalised by charge/mass. a = g/2 − 1 is the defect of that response from the Dirac value.
First test: does the one-photon exchange give the Schwinger term α/(2π) with no input?

(b) **Periods.** In QED, a_ℓ = Σ_n A_n(m_ℓ/m_ℓ') (α/π)ⁿ. A₁ = 1/2; A₂ = 197/144 + π²/12
− (π²/2) ln 2 + (3/4) ζ(3); A₃ (Laporta–Remiddi) is a combination of ζ(3), ζ(5),
π² ln 2, Li₄(1/2), ln⁴2; A₄ (Laporta 2017) adds elliptic constants. These are periods,
the same objects as qou's polylog/period strangler (KZ, Li₂(ζ₆), Bloch–Wigner). Problem:
derive A₁, A₂ as values of a qou period map, for example as Drinfeld/KZ associator
coefficients or as Habiro-ring evaluations.

(c) **Dispersive positivity.** a_μ^HVP = (α²/3π²) ∫ K(s) R(s) ds / s with a positive
kernel K. HVP is a moment problem for the positive spectral measure R(s). With qou's
hadron spectrum (meson words), it is a positive linear functional on the cone of
spectral data; bounds follow from LP duality (sci lp-sdp-duals).

## 3. Catalogue: what qou has, what has been tried

- No definition of lepton g or g − 2 anywhere in qou: no block, no Lean, no ACCURACY
  row. Found by the 2026-12-03 magnetic-moment probe
  (computations/probes/magnetic_moment_definition/FINDINGS.md).
- precision-tests-intro.md item 3 promises "the electron-muon anomalous magnetic moment
  at q₀"; no block delivers it.
- Nucleon μ_p/μ_n and g_A through one shared G is a scope-(a) negative: the two rows
  need G values 5.22 % apart.
- a_e moves by +0.365 ppb with α Form B and by +0.024 ppb with Form C, but CODATA α is
  extracted from a_e, so this is circular.

**Sensitivity of a_μ to qou's own inputs (exact arithmetic, this thread):**
- The 211 ppb excess in m_μ/m_e moves the 2-loop QED term by (α/π)²·(1/3)·2.1e-7
  = 3.8e-13. The 3-loop term moves by about 1e-14.
- α Form B moves a_μ by 4.3e-13.
- Experimental σ is 1.45e-10. So qou's mass-ratio and α tensions are about 400× too
  small to show in a_μ. The muon mass question and the g−2 question are decoupled at
  current precision. Everything that matters in a_μ is hadronic (HVP, HLbL).

## 4. Attack options

- A1 Definition (statement a) + Schwinger test. Tractable as a math question.
  Preregister: the response coefficient at one photon must equal 1/2 in units of α/π,
  with no fitted normalisation.
- A2 Periods (statement b): match A₂ to the qou period basis, and find which
  KZ/associator coefficients or Habiro evaluations produce ζ(3), π² ln 2. Lean side:
  the period identities are already in the strangler.
- A3 HVP as an LP over qou's meson spectrum (statement c). Gives bounds only. Needs a
  qou ρ/ω/φ spectrum with widths, which is weak today.
- A4 m_μ/m_e input: done above. It has no effect, which is a negative worth recording.
- A5 HLbL: π⁰ pole via the anomaly (Wess–Zumino–Witten); needs a qou F_{π⁰γγ}. Long.

## 5. Literature (to search and ingest)

Theory Initiative WP20 (Aoyama et al., Phys. Rept. 887 (2020) 1) and WP25
(arXiv:2505.21476); E989 final (arXiv:2506.03069); Laporta–Remiddi 3-loop (Phys. Lett.
B379 (1996) 283); Laporta 4-loop (Phys. Lett. B772 (2017) 232); Aoyama–Kinoshita–Nio
5-loop; BMW lattice HVP (Nature 593 (2021) 51); CMD-3 (Phys. Rev. D109 (2024) 112002);
Broadhurst–Kreimer, knots and numbers in QFT (periods ↔ knots, Int. J. Mod. Phys. C6
(1995) 519); Schnetz, graphical functions; Brown, periods of Feynman amplitudes.
Prior art to track: Broadhurst–Kreimer's link between knots and Feynman periods is the
closest prior art for statement (b).
