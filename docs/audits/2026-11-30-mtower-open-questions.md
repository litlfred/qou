# Mass tower: status and key open questions (2026-11-30, end of the swarm day)

Milestone qou-mfx1 "Fix the mass formula"; epics qou-mtwr (probes) and qou-mfx2 (def → polylog). PR #10489 carries every probe and Lean file below. Owner rulings are the 2026-11-30 rows of docs/coordination/owner-rulings.md. Production stays on S (paper prop:mass-endomorphism-tower unchanged) until the owner rules otherwise.

## Closed today

| Gap | Result | Status | Evidence |
|---|---|---|---|
| G1 q-base of the tower term | −Li₂^q(−x) = h·Σ_m ln(1+xq^{−(2m+1)}): step q⁻², offset q⁻¹, prefactor h | closed-Lean | QDilogCoeffHasSum.lean (F1); MTowerPrefactor.lean (F9) |
| Origin of the polylog (link 4) | f is the SYMMETRIC Jackson integral of ln(1+t)/t, equivalently Tr ln(1+xK)/Tr K on the Verma module M(−ρ); h = 1/qdim M(−1); offset = −ρ = shifted-Weyl fixed point | closed-Lean, conditional only on the symmetric [n]_q (corpus convention) | QOU/MassTheory/MTower/SuqHaar.lean (14 theorems) |
| Haar/Jackson reading from the owner's paste | the Haar measure is a DIFFERENT Jackson antiderivative (dζ vs dζ/ζ); the paste's two readings are refuted | exact | f10 probe |
| G4 the z² pair term | the grouped Markov 2-slot cumulant ≡ 0; z² is the disconnected moment; the derived pair coefficient is 1 (Möbius) | closed-Lean | f2_cumulant_h3_factor.lean, QOU/MassTheory/MTower/MassTowerExact.lean |
| Pentagon cross term (paste S12) | adjacent Hecke letters are not a q-Weyl pair; the real connected term is word order κ₄ = −τ(P₊) | refuted-(a), Lean core | QOU/MassTheory/MTower/SuqHaar.lean |
| Links 1–2: def → pairing → Z | E_k self-adjoint; 1/R_k = cos²θ_k; Z = ∏1/R_k = \|τx\|²/τ(x†x); piece locality; Stokes as face gluing | closed-Lean (some under named hypotheses) | f3e_lean_links12.lean |
| Tower as an electrical network | with Ocneanu-weight conductances, 1 − 1/R_k = (E_Kron + E_off)/‖y‖²; E_{k−1} = star-mesh harmonic extension; the bond ratio is a colour variance; the unknot DtN conductance is 1 − 1/q | exact; C1 closed-Lean | QOU/MassTheory/MTower/BratteliKron.lean, f3c_colour_branching.lean |
| Sign of binding | R_k ≥ 1 ⇒ B ≤ 0 for monotone g; the orientation (read E_k downward, Σg(1/R_k)) gives B > 0 | closed-Lean | TowerRatioSign.lean (F1) |
| Precision of the production path | float64 removed from the jones_wenzl M_tower path | done | mass_at_3A_proper.py (precision fix) |
| Electrical-network chapter | 5 Lean-backed blocks, new chapter "Quantum Networks and Entanglement" | merged to main | PR #10508 |

## Key open questions (ranked)

1. **Binding magnitude.** Every derived form under-binds by an order of magnitude (²H ≈ 0.5–1.3 vs 2.22 MeV; ⁴He ≈ 1–5 vs 28.3 MeV). The ruled γγ bond V(s)³ carries ~0 binding in every chart, because β_k ≈ [k+1] (F2c). Graph topology is not the lever (F8: K₄ ⁴He gives 1.73 MeV). Dense FCC anti-binds by Foster (F8; owner: keep the chain). → F2d is exploring bond-selection options (owner: explore, no adoption, no rule change).
2. **Conjugation (cut-point) invariance.** Only the linear τ is Markov- and conjugation-invariant on H_n (F6b, refuted-(b) for nonlinear functionals of the whole element). Σf(1/R_k) spreads 0.065 (p) and 0.106 (n) over the 11 cut points. The Kron-only ratio was tested by F8 and is REFUTED-(a): spread 0.243/0.341. Both E_Kron and E_off move with the GT flag, so the leakage does NOT carry all the dependence (F8 correction). Remaining routes: flag-independent central (character) data, i.e. the ribbon colour tower (conjugation-exact, F6b) or F3c characters.
3. **Which form is carried.** Several ruled or working forms coexist: Q1 Σg(1/R_k); the ribbon colour tower (orientation reopened); piece-by-piece; writhe-normalised; h·ln Z as reference. → F11 consistency audit (I2) makes a single comparison table, then an owner card.
4. **Cut-normalisation convention** (which side absorbs 1/[k+1]); it flips the sign for single-crossing bonds (F2c). → F11 I3 derives it from the cut lemma if possible.
5. **Colour-tower tail.** K = 5 vs 6 differ by about 1e-3, far from the 1 ppQ goal. Close it via the ladder fixed point / dominant transfer eigenvalue. → F11 I7; bean qou-mtrc (q-difference recurrence, q-Askey type).
6. **Why M(−ρ) / symmetric [n]_q from def:mass-identity.** The polylog derivation is conditional on that choice. Is it forced by the bar-involution / Markov structure? (open)
7. **Is the polylog an electrical log-determinant?** PARTLY ANSWERED (F10b, Lean). f = h·ln det(1 + xJ/q), with J the Jacobi ladder of the SU_q(2) Haar measure (little q-Jacobi a = b = 1). But the ladder has negative shunts in this gauge (not passive, refuted-(a)). The q-difference is NOT one Kron rung (Lean kron_rung_forces_point_mass, refuted-(b)): it is a spectral (Christoffel) step, equal to the one-site shift of the ASEP exclusion gas (Lean gas_site_shift). Open: a passive basis/gauge; route-B* conductances {q⁻¹, q} not matched.
8. **Paper consistency.** prop:mass-endomorphism-tower asserts a derivation that does not exist; production keeps z² and |∏V̂| (G2). → F9 write-up (proved / conjectured), F11 I10.
9. **Literature.** 22 uploaded PDFs are being ingested; claims go to the fronts. → F12 (bean qou-mtlb).
10. **Track B items not started:** B.2 (Wulff clusters; partly covered by F8 S5 as structural only), B.4 (state integral; overlaps the volume-conjecture route), B.5 (minimal-complexity selection; owner call).
