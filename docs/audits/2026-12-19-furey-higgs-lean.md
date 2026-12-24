# Furey, on-shell Higgs and vacuum pull-back: Lean, 2026-12-19

Owner card tap 2026-12-19 01:53Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMSHSHufbyi4y2ue5f4sN3k4), verbatim "Lean PR, skip heavy Roadmap certs", on "Put the Furey, on-shell Higgs and pull-back Lean into a PR?". Asks behind it (Carl, 2026-12-19): "lean prove all assertions" on the papers uploaded to qou-private commit 2ee7131b, and "can we pull back Furey work to vacuum?". No named choice changes; count unchanged (14).

All files ring-first (no `Matrix`), no `sorry`, `#print axioms` = propext, Classical.choice, Quot.sound. `QOU.StandardModel.OnShellHiggsMechanism` (physics, with denominators cleared over a CommRing) and the superalgebra files (`AddMonoid.End`) sit outside the pre-transcription zone.

## Papers and Lean

| paper | Lean | proved | not formalised |
|---|---|---|---|
| Furey–Hughes 2022, arXiv:2210.10126 | `T2FureyMonomialOperators`, `T2FureyDivisionAlgebras`, `T2FureyDivisionAlgebraBreaking` | Spin(10)→PS→LR→SM→EM commutant cascade 45→21→15→13→10; so(10) relations; Y, Q spectra (one generation with ν_R); tri(ℍ) Higgs bidoublet | — |
| Furey–Hughes 2024, arXiv:2409.17948 | `T2FureyHiggsTriality`, `T2FureyTrioOfTrialities`, `T2FureyTrioCharges` | triality scalar; 14 derivations of 𝕆; su(3) = stabiliser of e₇; triality principle; S₃; SM in tri(ℍ)⊕tri(𝕆); V, P, M spectra (1,2,±½), (3,2,1/6), (3,2,−5/6) | Cartan factorisation diagrams (eqs. 37–39, Figs. 2–6) |
| Furey 2026, arXiv:2607.18450 | `T2FureyNestedEmbeddings` | End 𝕆 = Cl(0,6); centraliser chains 64→32→20, 16→8→4; conditions (I), (II); Y, Q = Σ(1/n)𝕀; Lie–Jordan | isomorphism-type claims (End V ≅ Cl(0,8), M_n(ℂ) types) |
| Furey 2024, Roadmap I–III, arXiv:2312.12377/12799/14207 | `T2FureyRoadmapCore`, `T2FureyRoadmapElectroweak` | core operators; the quaternionic reflection kills exactly W± in SM→UBZ (`sm_H_ubz`) | the 10 network edges and Cl(10) relations are proved in 12 certificate files kept in project files (build ≈ 7.5 GB, left out by the tap); Part II maximality, eq. (11) |
| Furey 2025, arXiv:2505.07923 | `T2FureySuperalgebraPeirce`; `QOU.StandardModel.FureySuperalgebraQ`, `…Trace`, `FureySuperalgebra` (endomorphisms as `AddMonoid.End`) | five orthogonal idempotents summing to 1; ranks (4,12,8,4,4); ℤ₂ⁿ grading respected by associative, Jordan and Lie products; degree 0 = commutant | full Jordan isomorphism (independence step); su3⊕su2⊕u1⊕u1⁴ beyond dimension count |
| Bachu 2023, arXiv:2305.02502 | `QOU.StandardModel.OnShellHiggsMechanism` | matching relations (4.37)–(4.56); H ⊆ G; m_W+ = m_W−; SM θ_W/e/m_Z pattern with ρ = 1; spinor identities | — |
| Abu-Ajamieh–Chang–Chen–Luty, JHEP 07 (2021) 056 | `QOU.StandardModel.OnShellHiggsMechanism` | SMEFT tables (2.15), (3.11), (3.15), (4.8), (5.4), (5.9); W_L W_L growth (1−a²)s/v² cancels iff g_hWW² = (g m_W)² | numerical bounds (measured input) |
| Landau–Yang | `T2LandauYang` | no J = 1 → γγ amplitude is both rotation-invariant about the axis and Bose-symmetric (any comm ring without 2-, 3-torsion) | spin 0 / CP-even of h (rests on measurement; J = 2, 0⁻ not excluded by γγ) |

## Errata (false as printed)

- Bachu eq. (3.13): Jacobi sign typo; correct form f_ade f_ebc − f_bde f_eac + f_abe f_ecd = 0 (equivalent to adjoint closure).
- Furey 2505.07923 eq. (2) (and (14)): −I is hermitian but not Σψψ† (`not_sum_outer_neg_one`).
- Furey–Hughes 2210.10126 eq. (26): missing factor 4; eq. (27) holds only for the real part under complex conjugation.
- R_{e1}⋯R_{e6} = −R_{e7} (the paper says it holds as for L).
- d₉–d₁₄ move e₇ by ±4e_j; su(3) normalisation is ρ/2 in 2409 but ρ/4 in 2607.

## Pull-back to the vacuum strata (`T2FureyCayleyDicksonAether`)

- ℂ is the aether k_q at δ = 0 (q = i); the deck map is complex conjugation (V2).
- Cayley–Dickson doubling is iterated aether extension (V2); norms and N(xy) = N(x)N(y) need only δ (V1). The K ⊕ Kℓ form with ℓ = q − q⁻¹, ℓ² = δ² − 4 matches only when 2 is a unit.
- ℍ ≅ End(K²) exactly when δ² − 4 is a unit (split form); quaternion conjugation = adjugate = the N12 bidoublet conjugation −ε (`T2N12BidoubletConjugation`). Hamilton's ℍ is the non-split form.
- 𝕆 is alternative with the eight-square identity over any ring, but its associator is a ±1 cocycle on ℤ/2³, not a Drinfeld associator: 𝕆 stays outside V0–A2.
- At real q ≠ ±1 the aether has zero divisors, so every stage is the split form.

## N12

No reduction. The bidoublet conjugation −ε is bar-fixed, so "H = singlet channel" and "H = bar-even" are different decompositions (settles the "not reconciled" remark in `g-action-on-substrate.md`, negatively). The quaternionic reflection separates charged from neutral (W from {Z, h}), not Z from h.

Sibling READMEs: /mnt/project-files/ntable-attacks-2026-12-18/furey-uploads/ and /mnt/project-files/ntable-attacks-2026-12-18/n12-bidoublet/.
