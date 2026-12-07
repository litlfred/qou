# Review of the external "structural gaps, 3-pass adversarial proof program" document

**Date:** 2026-12-02 · **Issue:** #10854 · **Branch:** `claude/project-thread-d3yryg`
**Owner, verbatim:** *"reivew attached critical.. add whats slavagble"*.

The document reviewed was uploaded to the project chat. It is not in the repository. It lists seven
"structural gaps" and takes each through three proof iterations with adversarial reviews in between.
This audit sorts its claims into **holds**, **wrong or drifting**, **already in the corpus**, and
**salvageable**. Every salvageable item below is a **proposal or conjecture**. Nothing here changes a
content block, a Lean file or a scored cell.

Exact checks: [`computations/probes/adversarial_gaps_review/adversarial_gaps_review_checks.py`](../../computations/probes/adversarial_gaps_review/adversarial_gaps_review_checks.py)
(SymPy over `Q(q)`, Hecke relation `(σ − q)(σ + q⁻¹) = 0`, balanced `[k]_q`; decimal constants as
Rationals; no float arithmetic; 11/11 PASS). The check labels `G1`…`G7` below refer to that script.

## 1. Hard errors

| gap | the document says | what is true | check |
|---|---|---|---|
| 6 (μ–p) | the μ–p tension is a proton shift of **+0.229 MeV** (+244.5 ppb), to be compared with the proton EM self-energy ≈ 0.63 MeV | 244.5 ppb of `m_p` is **2.29·10⁻⁴ MeV = 0.229 keV**. The same number in the repo's form: the integer would need to be 11.9995523222, and `(12 − 11.9995523222)·m_e = 0.229 keV`. Every MeV-scale comparison in Gap 6 (Hypothesis A, the "overshoot by 1500 ppb", Source 6B as written) is off by 10³. | G6 |
| 2 (light binding) | the γγ deuteron gives only 6.36 keV because the bridge `σ₂σ₃⁻¹` enters linearly; cubing it to `(σ₂σ₃⁻¹)³` lifts the suppression ~350× | The merged probe [`gg_deuteron_bond/results.md`](../../computations/probes/gg_deuteron_bond/results.md) shows the reverse. The ≈6.3 keV **is** the cubed bond `V³`, the only bond that passes reading 3. The single and squared bridges give ≈5.2–5.9 MeV and fail reading 3. The proposed fix is the cause of the miss. | — |

## 2. Wrong as stated, or not supported

* **Gap 1, "Theorem 1.1" (mixed-sector cyclicity).** The claim is that the trace weighted by `K_q ⊗ I_ℓ`
  is cyclic on the neutral weak exchange. It is not: for `X = E⊗F`, `Y = F⊗E`, `W = K⊗I`,
  `tr(WXY) − tr(WYX) = q − q⁻¹` (G1). The weight `K⊗K` is cyclic, and that is the uniform weighting that
  moves the release to +654 %. This agrees with the merged
  [9-strand audit](2026-12-02-nine-strand-qbeta-amplitude.md): rule R1 does not conserve K-charge, and
  that is the stated cost of R1. The document does not derive C9-F.
* **Gap 1, C9-Λ.** The `ħ_q⁰` "one-loop saddle" argument sets the prefactor to `Vol(𝓑₃)·m_e` by power
  counting. In the Kashaev expansion the `ħ⁰` term is the log of a torsion, not the volume, so this
  does not derive `Λ = 8G·m_e`. C9-Λ stays a selection, as the 9-strand audit records.
* **Gap 1, C9-H.** The cluster-cumulant definition makes the subtraction of `m_e` true by choice of
  observable. That is C9-H restated, not derived.
* **Gap 4 (strong n–p split).** On the hook representation `S^(2,1)`, `tr V = −(1 + h²)` (G4a), so the
  document's `2cos θ = h² − 1` has the wrong sign on `h²`. `tr(V³ − I) = −48(q−1)⁴ + …` (G4b): it is
  `O(h⁴)`, not `O(h³)`. The document's own Critique 2.1 says this, and Iteration 3 never settles it. The
  figure "`O(h³)·m_p/3 ≈ 2.86 MeV`" has an unexplained `1/3`, and the pole operator `D₁ = ⟨d₀|Ř²|d₀⟩` is a
  matrix element, not an element of `H₄(q)`. The pass criterion uses a lattice-QCD value (2.52 MeV) as
  target, which is fine only as a comparison.
* **Gap 3 (Coulomb).** `α·m_π/√2 = 0.7202 MeV` is arithmetically right (G3). The `√2` comes from choosing
  a cubic grid step of `λ̄_π` so that the FCC nearest-neighbour distance is `√2·λ̄_π`; with the
  nearest-neighbour distance set to `λ̄_π` the same formula gives 1.0185 MeV. The choice was made after
  the −94 % miss was known, so it is a selection. The corpus already records the cell radius as the one
  open number ([cell-radius audit](2026-11-28-coulomb-cell-radius.md): `c = 1` Selected, `c³ = 3/2`
  post-hoc). `√2` would be a third arm with the same disclosure. The split of 0.7638 MeV into 0.693
  (Coulomb) + 0.070 (charge-symmetry breaking) is an external model, usable only as comparison.
  The meridian-loop hopping series "= `12·G_FCC`" is asserted, not derived from Temperley–Lieb moves.
* **Gap 5 (port cap).** The "orthogonal Hodge grades" step does not answer the pigeonhole critique: it
  restates that edges, faces and cells are different cochains, which says nothing about which edges a
  binding count may use.
* **Gap 6, numerology scan.** The document lists `α ħ_q/(6π)`, `(α/π)ħ_q⁴`, `α²/√2` against the residual,
  then correctly forbids such matches in Iteration 3. Only the forbidding is kept.
* **Gap 7, the `2/(3π)` term.** Three unrelated routes are offered (two lepton loops, `C_F(SU(3))/2π`, a
  dipole integral). The corpus already has one: `2/(3π) = b₁(M_Bring)/Area(M_Bring) = 8/(12π)` by
  Gauss–Bonnet ([fine-structure-observation](../../folio/quantum-observable-universe/observations/fine-structure-observation.md)).
  Three post-hoc routes to one number count against each of them. Proving `∫₀^π ½ sin³θ dθ = 2/3` in Lean
  would discharge nothing.
* **Governance section.** Stale: #10848 and #10850 were merged on 2026-12-02.
* **Calibration wording.** The document names CAL-2 as `m_p/m_e`. That matches
  [`ACCURACY.md`](../../ACCURACY.md) (the proton pin) but not the canonical triple, where CAL-2 is `𝔇_β`
  and the proton ratio is the physical-layer pin. Not an error in substance; worth keeping straight.

## 3. Holds, and already in the corpus

| claim | where it already lives |
|---|---|
| Uniform K-weighting cancels the quark `q²` (+654 %) | 9-strand audit, `uniform_release` |
| `F_Bor = (m_p/m_e + 12)/(2 m_μ/m_e)` and "12 would need to be 11.99955" | [light-hadron error budget](2026-12-01-light-hadron-error-budget.md) §2, ACCURACY.md muon row |
| `Q(C_a) = T₃ + ½` per nucleon cable; `Σ_{i<j} Q_iQ_j` = 0 (p), −1/3 (n) | charge-pair work recorded in bean `qou-99qc` |
| Pion Compton length as the Coulomb unit | `coulomb_energy.nuclear_radius_fm`, cell-radius audit |
| Tait 3-edge-colouring of `K₄` | `QOU.Optimization.FusionResonance` (ACCURACY.md, fusion section) |
| Kuratowski: `K_A` planar iff `A ≤ 4` | the document cites Prop. 13.35.3 |
| A cable full twist as the non-pairwise coupler | failed decisively, PR #10560 |
| No choice of sign or unit fits ⁴He and ²H under cluster decomposition | PR #10573 |
| The `[9][10]` tree term as the genus-4 pair `{T_{2,9}, T_{3,5}}` | α_EM Form C, fine-structure-observation |

## 4. Salvageable (proposals; nothing here is adopted)

**P1. A Lean no-go: `[9]_q[10]_q` is not a Specht q-dimension.** Exact (G7b): no `λ ⊢ 9` or `λ ⊢ 10` has
`d_q(λ) = [9]_q[10]_q`. The only partitions with `f^λ = 90` are `(6,4)` and `(2⁴,1²)`, and
`d_q(6,4)/([9][10]) = (q⁸+1)/(q³(q²+1)) = (q⁴+q⁻⁴)/(q+q⁻¹) ≠ 1` for `q ≠ 1`. With the trivial identity
`[2]_q·[10 choose 2]_q = [9]_q[10]_q` (G7a), this records that the tree term reads as
`dim_q V_{1/2} · dim_q Λ²_q(V₁₀)`, not as one Specht module. *Proposal:* a small generic-ring Lean file.
The reading as `V_{1/2} ⊗ Λ²_q(V₁₀)` is an **interpretation**, not a derivation of the tree term.

**P2. Lean counting lemmas for the FCC up-tetrahedra.** For `t₊(v) = conv{v, v+(1,1,0), v+(1,0,1), v+(0,1,1)}`
on the FCC lattice: every lattice point lies in exactly four up-tetrahedra (`t₊(w)` for
`w = v, v−(1,1,0), v−(1,0,1), v−(0,1,1)`), and two distinct up-tetrahedra share no edge: an edge of
direction `±(1,1,0)` occurs in `t₊(w)` only as `w → w+(1,1,0)`, and likewise for the other five
directions, so each edge lies in exactly one up-tetrahedron. By double counting, for a finite site set `X`,
`T(K₊(X)) ≤ |X|` and `F(K₊(X)) = 4·T(K₊(X))`. With at most 6 strand ports per nucleon, handshaking gives
`E ≤ 3A`. *Proposal:* prove these three statements in Lean. They narrow the **Conditional** premise of the
heavy-binding table (the 3-strand port cap). They do **not** discharge it: why each nucleon has 6 usable
ports, and why only up-tetrahedra count, are still assumptions.

**P3. A candidate reading of the spectral multiplier.** `q·M₁(q⁻¹) = Σ_{k≥1} k² q^{2−k} = (1+q)/ħ_q³` is
exact for `q > 1` (G5), and `k² = (2j+1)²` is the dimension of the spin-`j` block of `L²(SU(2))`
(Peter–Weyl). *Conjecture (labelled):* the multiplier is the Peter–Weyl shell sum on `S³ ≅ SU(2)` with
weight `q^{2−k}`. The weight is the open part; no derivation of `q^{2−k}` is on record.

**P4. A Brunnian three-body letter is the one escape from `b₃ < 0`.** The Mayer/Ursell theorem
(`UrsellPartitionFunctionB3`, `b3corpus_neg`) covers assemblies that are products of **bond** factors.
A letter that is Brunnian on three nucleon cables (for example `[A₁₂, A₂₃]` on cables) is trivial on
every pair, so it is not a bond product, and the theorem does not reach it. *Proposal:* a pre-registered
probe of the three-body cumulant of such a letter on `H₉(q₀)`, under the γγ rule (ruling 2026-11-15) and
reading 3. Two cautions: the cable commutator is not itself a γγ word, so its γγ admissibility must be
checked first; and Brunnian topology does not imply a nonzero trace cumulant. The pass criterion must be
the sign of `c₃`, not a match to `B(³H)/B(²H)`.

**P5. A unit-free tritium/neutron Q_β ratio.** `Q_β(³H)/Q_β(n)` cancels `Λ` and so tests the 9-strand
reading without C9-Λ. *Proposal, deferred:* it is not decisive until the ³H–³He binding difference is
derived (Gap 3 is at −94 %), because `Q_β(³H) = 18.59 keV` is dominated by that difference.

**P6. Shell-capacity consistency.** `Λ^{3A}_q(ℂ¹²) = 0` for `A ≥ 5` and `K_A` is planar only for `A ≤ 4`.
Both restate standard 1s-shell counting (4 nucleons). *Proposal:* cite as a consistency check where the
corpus uses `K_A` for `A ≤ 4`. The document's fitted cumulants `(e₂, f₃, t₄)` are three numbers from three
binding energies, so they are a fit and are not kept.

## 5. Not kept

The `Λ_Bor` WKB argument, the "Theorem 1.1" cyclicity, the `√2` Coulomb arm as a result, the `O(h³)`
n–p estimate, the MeV-scale μ–p comparisons, the three `2/(3π)` routes, the `(σ₂σ₃⁻¹)³` deuteron fix,
the fitted simplicial cumulants, and the governance verdicts.
