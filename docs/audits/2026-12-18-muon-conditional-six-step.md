# The muon Conditional (conj:muon-lepton-relation) under the owner's six-step brief: two rounds, no derived correction (2026-12-18)

Owner brief 2026-12-18 14:08Z (state the problem in physics and ≥ 2 math terms, catalogue attempts and attacks, launch agents on the tractable ones, deep literature search, ingest, re-prioritise, attack all; 14:09Z "lit review should make sure to track prior art we need to add"). Owner card 2026-12-18 15:23Z: "Yes, one PR".
Beans `qou-hebw`, `qou-6gf9`, `qou-2002`. Scope (a) throughout, with one theorem-level check (Park's formula for 4₁). Nothing is wired, no pin or scored row moves, and no measured value enters a proof. Every attack was preregistered before evaluation at q₀; the preregistrations and full reports are in [`computations/probes/muon_conditional_2026_12_18/reports/`](../../computations/probes/muon_conditional_2026_12_18/reports/).

Lean (sorry-free, any commutative ring, no ℝ, no division; `scripts/lean-verify.sh` exit 0 on each):
[`QOU/MassTheory/MuonConditional/`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MuonConditional/): `ParkFig8`, `TorsionChart`, `ReadoutRealQ`, `GoldenConeCount`, `FaddeevWickPairing`.

## 1. The problem

**Physics.** The proton pin puts m_μ/m_e = Vol(4₁)/ħ_q² 211 ppb (9.5σ) above CODATA 2022. The pins of the two identities sit 11.6 ppb apart. The relation is the derived leading term, and the next term is not derived.

**Math, four framings.**
- **Braids:** the connector μe⁻¹ is conjugate to σ₀σ₁⁻¹, which maps to the cat map RL, whose bundle is the 4₁ complement (`ConnectorVol41Chain.g_conj_V`).
- **Bloch group:** ħ_q²μ = m_e·ι(2[ζ₆]) (#14627). The archimedean readout of 2[ζ₆] would need a derived correction of relative size −2.112e-7.
- **Lattice cone / ILP:** 1/ħ_q² = Σ_{ℕ²} p^{|γ|} (#14384).
- **Dynamics:** twisted torsion growth of the 4₁ complement.

The catalogue of 12 earlier attempts is in `reports/brief.md` §3.

## 2. Literature (prior art to add)

Only twisted-torsion growth gives an N² (↔ 1/ħ²) scaling with Vol: Müller 2012, Menal-Ferrer–Porti 2014, Park 2016/2019, Pfaff, Bénard–Dubois–Heusener–Porti (arXiv 1912.12946). Every volume-conjecture statement has Vol/ħ to the first power. No physics paper supports a lepton-mass/volume relation. The full table (35 sources), the prior-art list and the upload list are in `reports/literature.md` and `reports/library-summaries/INGEST.md`. The proxy blocks every PDF host, so the 17 summaries come from text copies and are each marked "check against PDF".

Prior art the paper should cite where it states these results: Park arXiv 1712.08270 and 1612.06480; Menal-Ferrer–Porti; Müller; Pfaff; Bénard–Dubois–Heusener–Porti; Andersen–Kashaev 2014; Garoufalidis–Kashaev 1304.2705; Murakami–Tran 2109.04664; Faddeev–Kashaev 1994; Riley and Humbert (4₁ group of index 12 in PSL₂(ℤ[ω])); Hirzebruch–Zagier (golden cone).

## 3. Results

| Attack | Verdict | Ratio to the needed −2.112e-7 |
|---|---|---|
| A, twisted torsion (exact over ℚ(ω), N ≤ 60) under 4 preregistered N ↔ ħ charts | constant term gives O(ħ²) | 10⁴–10⁶ |
| A′, Park's formula for 4₁ (round 2) | **confirmed in closed form** (below); muon charts still fail | 10⁴–10⁶; tail 2.8·10³ or 1.8·10⁻¹¹ |
| B, real-q readouts: Faddeev Φ_b, Andersen–Kashaev, cone sum, cyclic dilog | first corrections O(ħ), O(ħ²) | ≥ 1,650 |
| C, the cone: golden cone, mod RL, quadratic grading, Markov partition | RL is hyperbolic, so no invariant positive grading; corrections are powers of ħ. Mod RL gives ζ_{ℚ(√5)} with leading 1/t | negative |
| D, real/unitary (Wick) pairing of the Faddeev readout (round 2) | no relation of Φ_b maps real q to unitary q. Real q is interior in τ = b², unitary q is on the boundary, and every symmetry checked preserves both. In the chart the pairing forces, the sign is wrong (−0.14×, −0.50×) | refuted |

**The Faddeev ħ⁴ near-miss, recorded so it is not re-found.** In the ħ_q chart, the ħ⁴ term −7√3ħ⁴/(2880V) of B1 alone is 0.946× the target, and a geometric Wick pair gives 1.23×. Both depend on choosing that chart, and no relation forces it. A look-elsewhere count finds 1 of 18 genuine pairing forms within 1σ. Like #14323 (13 of 432) and #14375 (hits only at S = 0), it is a coincidence of scale, not a derivation.

**Park's formula for the figure-eight (theorem-level check).** For even N and the two spin lifts ±,
log|T_N^±| = Vol·(N² − 1)/(4π) + c± + log|G_{N/2}|, with
c₊ = Vol/(6π) + 2 log 𝔣₂(2√−3) = −1.01296353389585…, c₋ = Vol/(6π) + 2 log 𝔣(2√−3) = +1.01462588790427…
Here 𝔣, 𝔣₂ are Weber functions at the cusp shape 2√−3. Their sum is c₊ + c₋ = Vol/(3π) + (1/6) log 2 − (1/4) log(2 + √3). G is Park's product over closed geodesics, which decays like e^{−ℓ₀(N+1)/2} with ℓ₀ = 1.08707. Checked against exact Fox-calculus torsions: the constants agree to 10⁻¹⁴, and the tail, built from 229 SnapPy geodesics, agrees to relative 10⁻¹³–10⁻¹⁵ for N ≥ 20.
- The analytic statement is Park's theorem, cited. The Lean file `ParkFig8` holds only its algebraic shadows: the exponent split, the Weber minimal polynomial and the unit (2 + √3)(2 − √3) = 1.
- The assignment of theta functions to lifts was fixed by modular consistency before the precision check.
- Odd N is not computed.

## 4. Verdict

No framing tried (braids, Bloch, cone, torsion, Faddeev, pairing) produces a derived correction of size 2e-7. Every power correction is about ħ ≈ 0.1 in size. Only an exponentially small term could reach the target, and the one structure that has such terms (Park's geodesic tail) misses under every fixed N ↔ ħ chart. The muon relation stays the derived leading term, with its 9.5σ residual reported as is. The Conditional row is unchanged.

## 5. Open

- An N ↔ ħ identification derived from the corpus rather than chosen: the only way Park's exp-small tail could enter.
- Odd N in Park's formula (prediction c = Vol/(6π) + 2 log|η(2√−3)|).
- Uploads of the blocked PDFs (INGEST.md §1), to check the summaries against the source.
