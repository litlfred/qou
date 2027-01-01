# The proton/muon seam (F31, F33): two volume rules and a covering ratio (2026-12-29)

Thread "Derive the proton/muon seam" (owner tap 2026-12-29, "Research thread, literature first"), after the Dec 29 referee
critique. Research only: no paper text, no ACCURACY row, no q₀ and no Lean change. Probe and preregistration:
`computations/probes/lepton_connector_volume_rule/`.

## Verdict

Neither integer of F31 is derived, and F33 gets a rule but no law. What is new:

1. **The factor 2 is a theorem about two volume rules, not a reading of V.** For every pseudo-Anosov 3-braid c, the complement of
   closure(c) ∪ axis (the 4-punctured-sphere bundle, "Rule M") has exactly twice the volume of the once-punctured-torus bundle of
   the Birman–Hilden image of c ("Rule T"). This is the covering argument of Futer–Kalfagianni–Purcell (arXiv:0808.2716, §2.3):
   both bundles are covered by the 4-punctured-torus bundle, with degrees 4 and 2. Checked for the lepton connectors g = 2..8
   and 12 random 3-braids, to 63 digits at g = 2..6. The corpus had Vol(M_V) = 2·Vol(4₁) only for the letter V
   (`MappingTorusLetterVolume`), as "the cover ratio a = 2".
   **Consequence for F31.** The 2 in m_p = 2 m_μ F_Bor − 12 m_e is exactly the statement that the proton's volume is read on the
   4-punctured-sphere bundle of its letter and the muon's on the punctured-torus bundle:
   m_p/m_e = Vol_M(V)·F_Bor/ħ_q² − 12, m_μ/m_e = Vol_T(V)/ħ_q². If both particles used the same rule, the 2 would disappear.
   So F31's 2 reduces to one mass-free premise: **hadrons read Rule M (the braid axis is part of the object), leptons read Rule T.**
   That premise is not derived. It agrees with reading R2 of `2026-12-18-proton-twelve-history-and-arithmetic-readings.md`, the only
   reading of the 12 that separates hadron from lepton by the braid axis.
2. **The 12 is the number of tetrahedra of a canonical triangulation.** The layered triangulation of the 4-punctured-sphere bundle
   has two tetrahedra per letter of the monodromy word and is geometrically canonical (dual to the equivariant Ford domain;
   Guéritaud with appendix by Futer, Geom. Topol. 10 (2006), and FKP §2.3). V³ has monodromy (RL)³, so M_{V³} has 12 tetrahedra in
   that triangulation, all regular (Vol = 12 v₃). So the count in R2 does not depend on a choice of triangulation.
   With both, the proton law reads, per canonical tetrahedron of M_{V³},
   m_p/m_e = Σ over the 12 tetrahedra of (v₃·F_Bor/(3ħ_q²) − 1).
   What stays assumed: one electron mass per canonical tetrahedron of a hadron's Rule-M bundle, and the share 1/3 per letter of F_Bor.
   The muon's Rule-T bundle 4₁ also has two canonical tetrahedra, so the subtraction must belong to Rule M only, or the muon would
   get −2 m_e. This is a reduction, not a derivation. The corpus still has no second hadron word to test it
   (`proton_twelve_reading_discriminator/RESULT.md`), so the 12 stays Selected.
3. **F33: the rule extends, the law does not.** Rule T is stated without a mass, gives 4₁ for the muon connector, and gives a
   hyperbolic volume for every lepton connector σ₁^{2g}σ₂⁻¹e⁻¹ (monodromy R^{2g−3}L, trace 2g − 1). So the F33 text "the same rule does
   not extend to the tau" is too strong: the rule extends (tau: R³L = m023, 2.98912, already in `2026-12-15-tau-connector-bound.md`),
   and it is the law with one unit and 1/ħ² that fails. New here: the failure holds for every g, not only g = 3. Guéritaud–Futer give
   Vol_T < 2v₈ for one syllable pair, so m_x/m_μ < v₈/v₃ ≈ 3.61 for all g. Numerically the volumes increase towards v₈ = 3.66386
   (g = 200: 3.66338), so m_x/m_μ < 1.805 for every g computed. Measured m_τ/m_μ = 16.82 (comparison only). The muon connector is the
   minimum of the family: Vol(4₁) = 2v₃ attains the Guéritaud–Futer lower bound, and is the least volume of any orientable cusped
   hyperbolic 3-manifold (Cao–Meyerhoff 2001).

## What this changes, if the owner agrees (nothing applied)

- F31 row: the 2 could be restated as the Rule M / Rule T covering ratio, with the premise "hadrons read Rule M" named.
- F33 row: "the same rule does not extend to the tau" could read "Rule T extends to every lepton word; the law with one unit fails
  for every generation (m_x/m_μ < 3.61)".
Both are owner decisions; nothing here is wired.

## Literature read
- D. Futer, E. Kalfagianni, J. Purcell, *Cusp areas of Farey manifolds and applications to knot theory*, IMRN 2010, arXiv:0808.2716
  (§2.3 common cover; Thm 5.2 braid-axis complement is a 4-punctured-sphere bundle; bounds 4v₃s ≤ vol(M_w) < 4v₈s). Read in full text.
- F. Guéritaud, with an appendix by D. Futer, *On canonical triangulations of once-punctured torus bundles and two-bridge link
  complements*, Geom. Topol. 10 (2006) 1239–1284, arXiv:math/0406242 (canonical layered triangulation, Cor. B.2 volume bounds). Cited via FKP.
- C. Cao, G. R. Meyerhoff, *The orientable cusped hyperbolic 3-manifolds of minimum volume*, Invent. Math. 146 (2001) 451–478.
- G. Kuperberg, *Spiders for rank 2 Lie algebras* (1996): already used for the colour-theta reading; that reading is in Lean as
  `KuperbergA2FrobeniusProtonTwelveBridge` with the zero-instance premise `KuperbergA2ZeroVolumeCountertermPremise`. So the referee's
  "Kuperberg A₂ bridge for −12 as a conditional theorem" already exists; its two open obligations are why θ(1) multiplies m_e and why a = 2.
  Item 1 above answers the second as a covering ratio, given the hadron/lepton rule premise.
- Corpus read first: the audits of 2026-11-21, 12-06, 12-15, 12-18, 12-25, 12-26 on the 12 and the muon law.

## Numerics
SnapPy 3.3.2 (no Sage, so no verified interval volumes). Ratios at double precision for g = 2..8 and the random braids, and at
SnapPy high precision (≈ 63 digits) for g = 2..6. The exact ratio 2 rests on the covering argument, not on the numerics.
No measured value enters any computation.
