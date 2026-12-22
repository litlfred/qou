# Muon Conditional: synthesis after round 1 (2026-12-18)

Files: brief.md (steps 1–3), literature.md, attackA-torsion.md, attackB-readout.md, attackC-cone.md, each with its preregistration.

## Results (all scope (a) unless stated)

| Attack | Result | Ratio to the needed −2.112e-7 |
|---|---|---|
| A, twisted torsion of 4₁ (Sym^{N−1}, exact over ℚ(ω), N ≤ 60) | log\|T_N\| = Vol(N²−1)/4π + c± + exp-small; the constant gives O(ħ²) under every preregistered N ↔ ħ | 10⁴–10⁶ |
| B, real-q readouts of 2[ζ₆] (Faddeev, Andersen–Kashaev, cone sum, cyclic dilog) | first corrections O(ħ) or O(ħ²) | ≥ 1,650 |
| C, cone choice (golden cone, mod RL, Markov partition) | no invariant grading; corrections are powers of ħ; mod-RL is ζ_{ℚ(√5)}, leading 1/t not 1/ħ² | negative |
| Literature | only torsion growth gives the ħ² scaling; Park's exact formula has exp-small tails; no physics prior art supports the relation | — |

## The one lead: the ħ⁴ term of the Faddeev readout

B1's expansion is δ = (√3/V)(ħ²/24 − 7ħ⁴/2880 + …). Its ħ⁴ term alone at ħ_q is −1.999e-7 (0.946 of the target). #14375 found the same thing in another way: hits only where the ħ² piece vanishes (Simpson rule, S = 0).

The Wick pairing ħ ↦ iħ of PR 13446 removes even-order ħ² terms by symmetry, which is a candidate reason. Two caveats, stated plainly:
- The pairing was fixed on Dec 11 as a geometric mean, S² = f(ħ)f(iħ). Applied to B1 that gives −2.608e-7 = **1.23×** the target, outside the ±10 % σ (about 2.3σ). This is a near-miss, not a pass.
- The arithmetic mean gives 0.946×. Picking it after seeing both numbers would be selection by the miss, so it is not adopted.

So the lead is real but unproven. It needs a derived reason, written down before any further evaluation, for why the mass readout averages over the real/unitary pair, and in which form.

## Re-ranked options

1. Derive (or refute) the real/unitary pairing of the Faddeev readout from the corpus: Φ_b(x)Φ_{b}(−x) = (unitarity / inversion relation), b ↔ ib duality (b → b⁻¹ and b² ↦ −b²). Preregister the form first.
2. Park's exact torsion formula specialised to 4₁ (N1 in literature.md): constants c± in closed form; this structurally fixes what an exp-small correction would be.
3. Ingest the 15 PDFs listed in literature.md (arXiv is blocked here; Carl's upload needed for some).
4. Prior art to add to the paper: Park 2019, Menal-Ferrer–Porti 2014, Müller 2012, Bénard–Dubois–Heusener–Porti, Andersen–Kashaev 2014, Garoufalidis–Kashaev, Murakami–Tran 2021, Riley/Humbert (index 12 in PSL₂(ℤ[ω])), Hirzebruch–Zagier.

## Lean drafts (scratch, not in the repo; a math PR needs Carl's tap)
- attackA/TorsionChart.lean, attackB/MuonReadoutRealQ.lean, attackC/GoldenConeCount.lean: each sorry-free per the agents.

## Round 2 (2026-12-18, standing pick: all three)

- **Faddeev pairing: refuted (scope (a)).** No relation of Φ_b maps the real-q line to the unitary line: real q is interior in τ = b², unitary is on the boundary, and every relation checked preserves both. The round-1 figures 1.23× and 0.946× depended on choosing the ħ_q chart. In the chart the Dec-11 map z ↦ iz actually forces (2 sinh(log q/2)), the paired corrections are −0.14× and −0.50×, the wrong sign. Look-elsewhere: 1 of 18 genuine real/unitary pairing forms lands in 1σ. Files: round2-faddeev.md, round2/faddeev/.
- **Park's torsion formula for 4₁: confirmed, closed form (new theorem-level check).** log|T_N^±| = Vol(N²−1)/(4π) + c± + log|G_{N/2}|, with c± = Vol/(6π) + 2 log 𝔣₂(2√−3) or 2 log 𝔣(2√−3) (Weber functions at the cusp shape). These agree with the exact torsions to 10⁻¹⁴. The tail is Park's geodesic product, decaying like e^{−ℓ₀(N+1)/2} with ℓ₀ = 1.08707. Muon: every preregistered N ↔ ħ identification still fails. Files: round2-park.md, round2/ParkFig8.lean.
- **Ingest: blocked.** The proxy refuses every PDF host (403). There are 17 fair-use summaries from text copies, all flagged "check against PDF". library/INGEST.md lists the uploads needed in priority order. Corrections: Bénard–Dubois–Heusener–Porti is 1912.12946.

**State of the Conditional.** No derived correction of size 2e-7 exists in any framing tried: braids, Bloch, cone, torsion, Faddeev, pairing. The relation stays the derived leading term, with its 9.5σ residual reported as is.
