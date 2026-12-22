# Muon g − 2: the vacuum-ring vertex, and where the sign and factor 2 of the one-cup term come from

2026-12-18. Owner direction (verbatim): "work on vacuum ring.." (g − 2 thread); then, on the
card "Where should the positive sign of the muon anomaly come from?", the owner answered
"A B C" (21:12Z): derive the g readout, try a signed trace, and open this math PR.

Probes and reports: `computations/probes/muon_g2_2026_12_18/V1-vacuum-ring/`,
`computations/probes/muon_g2_2026_12_18/V2-sign-and-size/`.
Lean: `QOU/StandardModel/VacuumMagneticVertex.lean` (V1) and
`QOU/StandardModel/MagneticCupTraceWeight.lean` (V2). Both are ring-first, use no division,
and check with `lean -DautoImplicit=false` on the v4.24.0 toolchain (exit 0, no sorry).
No measured value enters any statement, nothing is fitted, and no reading is chosen by its miss.

## 1. Literature

- J. Schwinger, *On quantum-electrodynamics and the magnetic moment of the electron*,
  Phys. Rev. 73 (1948) 416: a = α/(2π), mass-independent at one loop.
- V. F. R. Jones, *Index for subfactors*, Invent. Math. 72 (1983) 1–25, and F. M. Goodman,
  P. de la Harpe, V. F. R. Jones, *Coxeter Graphs and Towers of Algebras*, MSRI Publ. 14
  (Springer, 1989): the Markov trace on Temperley–Lieb algebras, `tr(e) = tr(1)/d`.
- L. H. Kauffman, *State models and the Jones polynomial*, Topology 26 (1987) 395–407: loop
  value d = −A² − A⁻², the fermionic sign of the corpus convention d = −[2].
- J. J. Graham, G. I. Lehrer, *Cellular algebras*, Invent. Math. 123 (1996) 1–34: the cell
  modules of TL₃ (dimensions 1 and 2; in the 2-dimensional one each cup has rank 1 and
  eigenvalue d).
- Earlier qou work: `docs/audits/2026-12-18-muon-g2-six-step.md` (A1, A1′ no-gos).

I found no prior statement of the trace-weight identity below; it is elementary.

## 2. V1: the vacuum quotient (summary; full report in the probe folder)

- In Vac₃ = V^{⊗3}/(η), every exponent-balanced vertex acts as 1 on every additive trace
  (`vac_response_eq`), so g = 2 at tree level for every lepton and every representative of the
  photon's magnetic class. The statement is lepton-blind: Vac₃ cannot tell e from μ.
- Weighting each cup term by a first-order ε, the first-order response is lepton-universal
  (`cupWeighted_response_universal`), with coefficient −1 under the Markov trace
  (`cupCoeff_V`). With the cup weight read as αλ, λ = [2]/(8π), this is −α/(4π) at q = 1:
  the wrong sign and half the size.

## 3. V2: the sign and the factor 2

For V = σ₀σ₁⁻¹ and any additive, R-linear trace t with t(e₀) = t(e₁) = tₑ:

    C · t(1) = −d · tₑ                                   (`firstV_trace_eq`)

because the letter sum αβ′ + βα′ equals −d at every rank (`cup_sum_eq_neg_d`, braid relation
and σσ⁻¹ = 1 only). The whole coefficient is −d times the trace weight of one cup.

- **Markov trace** (d·tₑ = t(1)): C = −1 (`coeff_markov`), V1's value.
- **Spin-½ cell module** (2·tₑ = d·t(1)): C = −d²/2 = −[2]²/2, which is −2 at q = 1
  (`coeff_spin_half_block`, `coeff_spin_half_classical`). Reading the response in the
  lepton's own spin-½ block gives the Schwinger magnitude, for e, μ and τ alike
  (exact sympy check `spin_half_block_probe.py`). The Markov trace dilutes it with the
  spin-3/2 (vacuum) block, where cups vanish.
- **Sign no-go** (`coeff_nonpos_of_pair_weight_nonneg`): write tₑ = d·π, with π the trace of
  the pair projection e/d. Then C·t(1) = −d²·π. Any trace with π ≥ 0 (every non-negative
  combination of irreducible characters, the Markov trace at real q, any single block) gives
  C ≤ 0. No positive trace or normalisation produces the positive Schwinger sign.

The sign therefore has to come from (i) the readout from response to g (A1 defined g = 2ρ as
a convention), (ii) a signed trace that weights the pair channel negatively, or (iii) a
different first-order deformation (V1's ε-line is not braid-preserving away from ε = 0, 1).
Items (i) and (ii) are the next steps on the owner's card.

**Linking number.** The one-cup coefficient is lepton-universal, so the linking-number
obstruction (V lowers the muon's lk from 2 to 1) does not enter at this order. It enters at ε².

**q-dependence (comparison only).** At q₀ the spin-½ value is [2]²/2 ≈ 2.022, and with
λ = [2]/(8π) the one-loop term is ([2]³/8)·α/(2π) ≈ 1.016·α/(2π). A 1.6 % excess at one loop is
far outside electron g − 2 precision, so only the q = 1 reading of this coefficient is viable as
written. This is reported, not used to choose anything.

## 4. Status

| statement | status |
|---|---|
| C·t(1) = −d·tₑ for every trace | theorem (Lean) |
| C = −1 (Markov), −d²/2 (spin-½ block) | theorem (Lean) + exact sympy |
| no positive trace gives C > 0 | theorem (Lean) |
| "the spin-½ block is the right readout" | reading, motivated by the lepton's spin; owner call |
| "the one-cup term is the QED vertex correction" | not supported |

## 5. Owner card "A B C": the g readout and signed traces

Probe: `computations/probes/muon_g2_2026_12_18/V3-readout-and-signed-trace/two_block_trace_probe.py`
(exact sympy). Lean: `per_cup_corpus`, `coeff_two_block`, `coeff_two_block_classical_eq_two`.

**(A) The readout.** The corpus does not fix how a response becomes g:
`LeptonPhotonResponse.lean` says the identification "needs a choice of normalising channel,
which is open". The one derived anchor is the Pauli–Clifford Weitzenböck identity
(`pauli_clifford_weizenbock_g2`): (σ·Π)² = Π² − σ·eB fixes g₀ = 2, with its sign from ω² = −1.
It does not reach the cup term.

Two readouts of the one-cup term are available:
- **against the tree** (A1's g = 2ρ): C = t(first V)/t(1). This depends on the trace, and by §3 it is
  never positive for a positive trace;
- **per cup**: t(first V)/tₑ = −d for every trace (§3). This is trace-independent, so no trace has
  to be chosen. In the corpus loop convention d = −[2] it is +[2], which is +2 at q = 1. With
  λ = [2]/(8π) it gives a = [2]²α/(8π), which is α/(2π) at q = 1: both sign and size.
  - The sign is the sign of the loop value. With the fermionic (Kauffman) loop d < 0, which the
    corpus already uses, it is positive. With a bosonic loop d > 0 it would be negative.
  - The size is the quantum dimension of the spin-½ strand.
  - At q₀ it is 1.1 % above α/(2π). That is the same q-caveat as §3, reported and not used.

The per-cup readout is a definition. It measures the anomaly per exchanged cup rather than
against the tree charge, and adopting it is an owner call.

**(B) Signed traces.** These are two-block traces t = w₃χ_{3/2} + w₁χ_{1/2} on TL₃, for which
C·t(1) = −d²w₁ (`coeff_two_block`).

| weights (w₃, w₁) | C | q → 1 |
|---|---|---|
| Kauffman quantum dims (−[4], −[2]) = Markov | −1 | −1 |
| unsigned quantum dims ([4], [2]) | −1 | −1 |
| super, flip either block (±[4], ∓[2]) | [2]²/(q − q⁻¹)² > 0 | diverges |
| plain dims (1, 1) | −[2]²/3 | −4/3 |
| super plain (1, −1) | −[2]² | −4 |
| spin-½ block only (0, 1) | −[2]²/2 | −2 |

The quantum supertraces do give a positive sign. But the superdimension [4] − 2[2] vanishes at
q = 1, so C blows up there. As a diagnostic only, C = +2 at q = 1 needs w₃ = −4w₁
(`coeff_two_block_classical_eq_two`), and that matches no natural weighting. So (B) is negative.
