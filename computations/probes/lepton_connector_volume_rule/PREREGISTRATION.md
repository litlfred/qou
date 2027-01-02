# Preregistration: one volume rule for every lepton connector (F33), and the factor 2 (F31)

Thread "Derive the proton/muon seam" (owner tap 2026-12-29, "Research thread, literature first"). Written before any volume is computed.

## Setup (corpus, not chosen here)
Electron e = σ₁σ₂σ₁ ∈ B₃. Lepton words σ₁^{2g}σ₂⁻¹ (muon g = 2, tau g = 3). Connector c_g = σ₁^{2g}σ₂⁻¹·e⁻¹.
Muon law: m_μ/m_e = Vol(4₁)/ħ_q². Proton law: m_p = 2 m_μ F_Bor − 12 m_e.

## Two volume rules, both stated without a mass
- **Rule T (Birman–Hilden).** Send c to SL₂(ℤ) by σ₁ ↦ [[1,1],[0,1]], σ₂ ↦ [[1,0],[−1,1]] (the action on the double branched
  cover, a once-punctured torus). Vol_T(c) = volume of the once-punctured-torus bundle with that monodromy (0 if not Anosov).
- **Rule M.** Vol_M(c) = volume of the mapping torus of the 3-punctured disc, i.e. the complement of closure(c) ∪ braid axis.

## Predictions
P1. Rule T gives 4₁ (volume 2v₃) for the muon connector, so it reproduces the muon law with no extra reading.
P2. Rule T extends to every g ≥ 2 (trace of φ(c_g) is 2g − 1 ≥ 3, Anosov), so "the rule does not extend to the tau" is false for Rule T.
P3. Every φ(c_g) is conjugate to R^{2g−3}L, a single syllable pair. By Guéritaud–Futer (Geom. Topol. 10 (2006), math/0406242)
    2v₃ ≤ Vol_T < 2v₈ for all g. So with one unit s and 1/ħ², m_x/m_μ < v₈/v₃ ≈ 3.61 for every lepton word: the law fails for the
    tau (measured ratio ≈ 16.8, used only afterwards) for every g, not only g = 3. Expected verdict: a rule exists, the law does not extend.
P4. Rule M: Vol_M(c_μ) = 2·Vol_T(c_μ) (m203 vs m004). Test whether Vol_M = 2·Vol_T holds for the other g. Expected: it does NOT hold in
    general, so the proton's "2 = cover ratio Vol(M_V)/Vol(4₁)" is a property of the word V, not a universal factor between the two rules.
    If it does hold for all g, record the 2 as a structural factor between Rules T and M (still a reading for F31, not a derivation).

## Hit rules
P1, P2: exact (trace and SnapPy identification). P3: literature bound plus SnapPy volumes for g = 2..8. P4: |Vol_M/Vol_T − 2| < 1e-9 counts as "holds".
No measured value enters any of P1–P4; the measured m_τ/m_μ is compared only in the result note.
