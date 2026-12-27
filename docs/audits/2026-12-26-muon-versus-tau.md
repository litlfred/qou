# Why does the muon follow the volume law and the tau not? Candidates (2026-12-26)

Carl's tap, 2026-12-26: "Open it, then muon versus tau". The law m_x = s·Vol(connector)/ħ² with one s for both gives m_τ/m_μ ≤ 2
(`tau_le_two_mu`), and 1.473 with the census volumes. The question is which assumption separates the two particles, and whether that also changes the muon.

## Candidates, written before any Lean proof

- **D1. The dressing differs.** The muon is dressed freely and the tau has relations, or the other way round.
- **D2. The unit differs.** The tau has its own s.
- **D3. The connector differs in kind.** The words are σ₀^{2g}σ₁⁻¹ with g = 2 for the muon and g = 3 for the tau. Is there a property of the connector with the
  electron that only g = 2 has, and that a volume law could need?
- **D4. The vacuum differs.** The tau is dressed by a vacuum ring with more letters.
- **D5. The connector is a sum.** σ₀³σ₁⁻¹ = V + (q − q⁻¹)σ₀²σ₁⁻¹ for the tau, and the single vertex V for the muon.

**A reason counts only if** it is stated without a mass, holds for the muon and not for the tau, and is needed by one of the assumptions of the law. D3 is looked for with the
answer in mind, so a property that merely separates the two words is not evidence.

D4 and D5 were already tried on 2026-12-15 (`2026-12-15-tau-connector-bound.md`), and those results are cited, not repeated.

## Result

**One clean difference exists: the connector of the muon is a single photon vertex, conjugate to its own inverse, and among the lepton words σ₀^{2g}σ₁⁻¹ this holds
only for g = 2. But no assumption of the law needs that property, so it does not explain why the law fails for the tau, and it gives no correction for the muon.**
Lean: `QOU/MassTheory/MuonVersusTau.lean`, sorry-free.

### D1: the dressing is not the reason

A dressing of a singlet has at most k + 1 states in degree k, so its count is at most 1/ħ² (`dressing_le`). The law already uses that maximum for the muon.
Relations in the dressing of the tau therefore only make it lighter (`heavier_not_from_dressing`), and the tau is measured to be heavier. The other direction, a muon with strong
relations, would break the muon law itself. So the assumption "a letter can always be added" does not separate the two.

### D2: a unit for each particle empties the law

With its own s, every particle fits. The law then says nothing.

### D3: a real difference, but not a reason

- The connector of σ₀^{2g}σ₁⁻¹ has exponent sum 2g − 4 (`expSum_connector`).
- It is conjugate to the vertex V = σ₀σ₁⁻¹ exactly for g = 2 (`connector_conj_vertex_iff`).
- It is conjugate to its own inverse exactly for g = 2 (`connector_conj_inv_iff`). The half twist turns V into V⁻¹.

In words: the step from the electron to the muon is one photon vertex, and it can be run backwards by a change of frame. The step to the tau has two extra crossings of the same sign and
cannot.

What this does not do:

1. The volume of σ₀³σ₁⁻¹ exists and is as good an input as that of V. Neither additivity nor monotonicity in the volume refers to inverses. So limiting the law to such connectors is an
   extra assumption.
2. The electron's own connector is trivial. It is also conjugate to its inverse, and has volume 0, so the limited law would still have to exclude it by hand.
3. Limited to V, the volume assumption concerns one number and has no content (`2026-12-26-muon-sum-over-tetrahedra.md`).
4. For the muon the exponent sum is 0, so a factor q^{exponent sum} is 1. There is no correction. For the tau this factor was already tried and fails (PR 19755).

The property would be tested by another particle whose connector with the electron is conjugate to its inverse, such as one with connector V². None of the ruled words is known to have this:
the exponent sum of its word would have to be 3, like the electron's.

### D4 and D5: cited

Three letters give m_τ/m_e = Vol_τ/ħ³, which is 11.6% too low. By the same argument as D1, relations can only lower it further, so three letters are excluded with this volume and unit.
Four letters give a value 9 times too high. A relation at a suitable degree could lower it, but choosing the degree would be a fit. The two-channel sum fails in all six forms.

## What follows

| Assumption of the law | Can it separate muon and tau? |
|---|---|
| a letter can always be added | no, with a two-letter vacuum: it would make the tau lighter (D1) |
| s = m_e for every particle | only by giving up the common unit (D2) |
| mass additive over geometric pieces and growing with the volume | **this one has to fail for the tau**, unless the vacuum or the tau word is different |

So, keeping the two-letter vacuum, the ruled tau word and one unit, **the volume assumption is the one that fails**. It is also the assumption behind the factor Vol(4₁) in the muon
law. Its only support is then the numerical success of the muon law itself, which is not a derivation.

**For the 211 ppb:** no correction follows. The result lowers the standing of the law. If its volume assumption fails for the next lepton, there is no reason to expect it to be exact for
the muon.

## Literature

- Guéritaud and Futer (2006), and the SnapPy census: the volumes 2.029883 (R L) and 2.989120 (R³ L), as recorded on 2026-12-15.
- Birman and Menasco, *Studying links via closed braids III: classifying links which are closed 3-braids* (1993): conjugacy classes of three-braids and their inverses.
- Corpus: `TauConnectorMonodromy.lean` (the conjugation used here), `2026-11-22-coulomb-all-q-and-nucleon-writhe.md` (Δ V Δ⁻¹ = V⁻¹), PR 19836 (no single rule for the three leptons).
