# The neutrino inputs: what was measured, what is the paper's own, and what it rests on (2026-12-26)

Owner, 2026-12-26 12:45Z: *"Derive those values that were taken from observation"*. This note covers the neutrino inputs read
through `computations/standard_model/neutrino-msw-and-majorana-bridge.witness.json`. Beans: qou-mrsc, qou-m9km.

## Result

1. **One number was measured, not four.** The mixing angles in the witness are the paper's own (the seven F10 arms), and
   Δm²₂₁ is the paper's own ratio (F3) times the scale. Only Δm²₃₁ = 2.513·10⁻³ eV² came from NuFIT 6.0. The worklist and
   the labels written earlier the same day named the angles as NuFIT; that was wrong.
2. **The measured number can be dropped.** The witness already carries a second arm on the paper's own scale,
   Δm²₃₁ = 2.5535·10⁻³ eV². The published neutrino rows now read that arm.
3. **The paper's own scale is Selected, not derived.** So are the splitting ratio's normalisation and the mixing arm.
4. **A new attempt to derive the mixing angles fails.** Bring's curve does fix a mixing matrix with no free parameter, and it
   is the wrong one.

## What each value rests on

| Value | Rests on | Status |
|---|---|---|
| Δm²₃₁ | seesaw scale M_R = M_Z (q₀²−1)⁻¹⁴. The exponent 14 was picked against sin²θ_W from a menu (owner ruling 2026-12-15). It is now also the largest even rung without a pole, but that this rung is the physical one is a premise | Selected (F2) |
| | a √q₀ framing factor on m_τ | Selected (F2) |
| | no running of the Weinberg operator | omission, see below |
| Δm²₂₁/Δm²₃₁ | (16h²/[2]²)² = 0.029907, given the state normalisation τ_Φ(1) = 1 | Selected (F3) |
| three angles | the tribimaximal frame and four real parameters of the charged-lepton rotation; the arm was matched to the reactor angle | Selected (F10) |

**The size of the omission.** Other arms of `weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json`, against NuFIT's Δm²₃₁:

| Arm at exponent 14 | shift |
|---|---|
| framing, tree level (the one used) | +1.6 % |
| no framing, tree level | −17.5 % |
| framing, two-way running | −41.8 % |
| no framing, two-way running | −52.7 % |

The agreement at 1.6 % therefore holds only for the unrun arm. This is not evidence for the exponent.

**What needs no scale.** Σm_ν/√Δm²₃₁ = 1.1729 (normal ordering, massless lightest state) depends on F3 alone, and
⟨m_ββ⟩/√Δm²₃₁ on F3 and F10.

## Attempt: the mixing matrix at Bring's own modulus

Models with modular A₅ symmetry leave a modulus τ free and fit it. Bring's curve supplies one: a period point τ₀, unique up to
Γ₀(5). The probe `computations/probes/pmns_modular_a5_bring_point/` puts τ = τ₀. Its preregistration was committed first.

- **It is well posed.** Γ₀(5) maps onto the normaliser of the Z/5 that keeps the charged leptons diagonal, so the squared moduli do not
  depend on the representative of τ₀.
- **Nothing is left to choose.** At weight 2 only the quintet couples, and the space of equivariant symmetric matrices has
  dimension 1 (computed for both triplets). The masses and mixing follow up to one overall scale.
- **The matrix is real.** The Rogers–Ramanujan value satisfies r⁵ = −φ at τ₀ and r⁵ = 2 at the Fricke partner. There is no
  Dirac CP violation in any arm.

| Triplet, point | ordering | third column of the squared mixing matrix (three rows) | Δm²₂₁/Δm²₃₁ |
|---|---|---|---|
| 3, τ₀ | normal | 0.634, 0.263, 0.103 | 0.334 |
| 3, Fricke | inverted | 0.375, 0.411, 0.214 | 0.158 |
| 3′, τ₀ | normal | 0.799, 0.173, 0.028 | 0.407 |
| 3′, Fricke | normal | 0.008, 0.179, 0.813 | 0.086 |

The rule fixed in advance rejects an arm when no row has sin²θ₁₃ in the 3σ range 0.0201–0.0240. **All four are rejected.** This
was expected: the published scan over every τ has its best point at sin²θ₁₃ = 0.1655. The probe reproduces that
published point (masses and sin²θ₁₃), which checks the implementation.

**Scope.** Weight 2, Weinberg operator, lepton doublet in 3 or 3′. Higher weights have free couplings and could only be fitted,
so they were not tried.

**Changes after the first run.** The first version used numerical linear algebra, and two errors in it were fixed: sample points
were not normalised, and the matrix of S had the wrong sign for the action on r. The numbers of its first two runs were invalid and
are not used. The committed version replaces it by a finite average over the 120 elements of the binary icosahedral group in ball
arithmetic, with Bring's point entered through its exact values. The two methods agree on all four arms. The arms, the points and the
rule did not change, and every run rejected all four arms.

## Rows changed

| Row | before | after |
|---|---|---|
| solar MSW: ⁷Be, ⁸B | −0.10σ, −0.31σ | −0.09σ, −0.26σ |
| DUNE ordering asymmetry | +0.826 | +0.850 |
| ⟨m_ββ⟩ normal (meV) | [1.40, 3.67] | [1.41, 3.70] |
| ⟨m_ββ⟩ inverted (meV) | [19.17, 48.48] | [19.32, 48.87] |
| ⁷¹Ga capture (SNU) | 65.41 (−0.59σ) | 65.45 (−0.58σ) |
| ³⁷Cl capture (SNU) | [2.46, 2.96] | [2.47, 2.97] |

These four rows go from Conditional to **Selected** and name F2, F3 and F10. The long-baseline row was missing from the worklist.
The coherent-scattering row publishes no neutrino number and keeps its status. The relic-neutrino and closure rows already used
the paper's own scale, and now say that it is Selected. The arm was changed because it uses no oscillation data. The small moves
towards the data played no part in the choice.

## Literature

- Novichkov, Penedo, Petcov, Titov, JHEP 04 (2019) 174, arXiv:1812.02158: modular A₅ models; the weight-2 scan.
- Braden, Disney-Hogg, arXiv:2208.13692: Bring's curve, its period point and j-invariants.
- Ding, King, Liu, arXiv:1903.12588: modular A₅ with weights 2 to 6.
- C. S. Lam, Phys. Rev. Lett. 101 (2008) 121602: tribimaximal mixing needs S₄.
- Esteban et al., NuFIT 6.0, arXiv:2410.05380: comparison values.
- Not found: a paper that sets τ to Bring's point.

## Still open

Deriving the exponent 14, the √q₀ framing, the F3 normalisation, or the F10 arm. Earlier no-gos for the scale are in
`2026-12-18-sm-conditional-pmns.md` §8–9 and `2026-12-19-majorana-scale-second-root.md`; for the angles in
`2026-12-25-f10-z5-charge-rule-freedom.md`.
