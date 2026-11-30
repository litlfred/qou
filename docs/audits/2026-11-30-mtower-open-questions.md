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

## Key open questions, consolidated (18:35Z, after the owner's scale-down)

The owner asked (~18:30Z): *"consoldate open q?s ... can scale down # active siblings"*. Each question has at most one active owner. "Parked" means no session is on it and the bean or audit row keeps it.

| # | Question | Status now | Active owner | Next step |
|---|---|---|---|---|
| Q1 | **Binding magnitude.** Every derived form under-binds by about 10× (²H ≈ 0.5–1.3 vs 2.22 MeV; ⁴He ≈ 1–5 vs 28.3 MeV). The γγ bond V³ is Borromean (β_k ≈ [k+1]), so it gives ~0 binding. Topology is not the lever (F8); dense FCC anti-binds (Foster). | open | F2d (closing) | 408-word table with descriptors and eigenphases; owner: explore, no rule change |
| Q2 | **The tower orientation, f(r̃) vs f(1/r̃).** Premise P cannot select (Lean inversion_commutes_bar); orientation = particle/hole choice, and the ln² term is the half-line anomaly (Lean gas_particle_hole); no per-factor bound; the series disc is a convention. | **OPEN (owner "1y")** | F10 (F10e) | probe the paired word x†x (owner); a forced result returns to the owner first |
| Q3 | **Is the polylog a circuit log-determinant?** UPDATE 18:34Z (F3c @ ddc22c25d): no node order gives pivots 1 + xq^{−(2m+1)} (P1, refuted); every det-preserving symmetric diagonal gauge is a sign gauge, so J's negative shunts are gauge-invariant (P2, Lean); but the congruence S = diag(J⁻¹1) > 0 makes SJS passive with det(1 + xJ/q) = det(S² + xSJS/q)/det S², so f = h ln(rooted spanning-forest ratio of a passive network) on every truncation (P3; the infinite-ladder limit is open); pivot ≠ spectral log-det (R3, Lean); −Li₂(−x) and Kenyon's term are the real and imaginary parts of one dilogarithm (K4). Earlier: f = h ln det(1 + xJ/q) (F10b; J has negative shunts); Σf(1/r_k) = h ln det(1 + D⁻¹⊗K) = h ln(tree count) (F3c R2/K3, a reformulation); the spectrum cannot replace the pivots (R3, refuted); Kenyon's mechanism matches (K1/K2). | partly answered; the derivation is open | F3c | isoradial embedding with angles forced by q: knot-operator eigenphases (L1) and the q-tetrahedron / Faddeev–Volkov star-triangle (L2), with F12's CitedStarTriangle.lean |
| Q4 | **Spectra over the categorical reals.** UPDATE 18:33Z: CLOSED except the root (F8, PR #10519, f8_lawvere_spectra.lean, no Coev): the wrap spectra lie in K itself; unit modulus ⟺ q² ≤ q+1 ∧ 1 ≤ q²+q (no √5), inherited by V² and V³; certified at q₀ ∈ [11/10, 111/100] by cut probes. OPEN: Kenyon's c = tan θ as an element needs a square root (real-closed K or [Coev E]). Earlier: The tower's conditional-expectation operators have real spectra; braid-word operators have unit-modulus eigenvalues (the isoradial angles). Proved over ℚ(q) with ℝ (#10488 qou-pdix); the owner wants it redone with Lawvere/Dedekind cuts, no sorry. | open | F8 | cut-valued discriminant sign facts via TarskiSign / the corpus cut type |
| Q5 | **Premise P and the Verma log-det form** (conj:mtower-verma-origin). Given P, the radial factor is proved (bar_selects_rho, stabilisation_forces_framing); "the radial factor is a K-normalised Verma log-det at all" is assumed. | conjecture | parked | bean under qou-mfx2 |
| Q6 | **Which form is carried; the colour measure** UPDATE 18:32Z (F11 @ 3aaf0eee9): finite masses FORCE a finite measure (Lean), excluding uniform and [k+1]; the Markov-trace weight τ(P_k) = [k+1]/[2]^k is finite (Σ = [2]², Lean), bar-invariant, from the def's own trace and equal to F8's Ocneanu weights: the only tested candidate meeting every derived constraint, not forced (uniform level combination). Under the owner's 18:40Z rule this is a review candidate for the uniform-sum / growth-division rulings. Earlier: (uniform Σ_k is ruled, not derived). Q1 Σg(1/R_k) was REVOKED by the owner ("NO I DO NOT WANT"). | open | F11 (closing) | F11 closing list → owner card |
| Q7 | **Conjugation (cut-point) invariance.** Only the linear τ is Markov- and conjugation-invariant (F6b); the Kron-only ratio is refuted (F8). Route left: central (character) data, i.e. the colour tower. | open | parked | follows Q6 |
| Q8 | **Colour-tower tail.** K = 5 vs 6 differ by ~1e-3, far from 1 ppQ. Needs K ≈ 29 and a q-6j engine. | open | parked | bean qou-mtrc; the q-6j engine overlaps Q3 L2 |
| Q9 | **What f's formal group is.** f is not the log of a q-deformed Ĝm (H3′ refuted: the xy coefficient is 1/[2]); f = h ln E with E the braided divided-power exponential (H1–H3, Lean). | open | F13 | closed-form F_f(x,y); braided-additive reading. F13 also owns the float64 witness fix (separate PR). |
| Q10 | **Ehrhart.** UPDATE 18:36Z: DONE for our polytopes (F12, #10514): cub_count_all_unconditional and cuboctahedronEhrhart_holds (the hypothesis is discharged), tet_count_choose (#tet = C(R+3,3)); no sorry, standard axioms. General Ehrhart is scoped out (Mathlib has none). Bond counts remain kernel-checked for small R only. Earlier: cub_count_all is proved conditional on the named hypothesis CuboctahedronEhrhart; the owner asked for a Lean proof. | open | F12 | direct induction proof for the cuboctahedron and simplex counts; general Ehrhart only if Mathlib has scaffolding |
| Q11 | **Paper honesty.** Conjectures now: mass-endomorphism-tower, descended-level-zero, pentagon-uv-commutation, per-braid-mass-tower; lepton-bring-surface-h3-3channel in progress. Every claim is marked proved / conditional / conjecture. | in progress | F9 | one combined head → #10489 → coordinator (grant to ~21:15Z) |
| Q12 | **Literature.** 22 uploaded PDFs plus Kenyon (math-ph/0202018); arXiv is now fetched via export.arxiv.org (PR #10518). | in progress | F12 | #10514, then \cite{fock-goncharov2009} in #10489 |
| Q13 | **Track B leftovers**: B.2 Wulff clusters, B.4 state integral, B.5 minimal-complexity selection (owner call). | not started | parked | — |

**Closed and no longer open:** the cut-normalisation convention (F11b: in the unframed link chart J̃ = J/[k+1] is multiplicative under connected sum, so the convention disappears); why M(−ρ) (F10c, given P).

## Sibling roster (scale-down, 18:35Z)

Swarm sizing rule (cat-harness `docs/guides/swarm-management.md`): start at 3, above 6 only for disjoint slices.

| Session | Front | State |
|---|---|---|
| F1, F4, F5 | q-base / closures / stabilisation audit | archived; branches merged into #10489; F1's orientation question is superseded by Q2 |
| F6 | ASEP reading (#10498, open) | idle; keep until #10498 merges |
| F7 | electrical write-up (merged) + KronSchur.lean | finishing KronSchur, then archive |
| F2d, F11 | Q1, Q6 | closing reports, then archive |
| F3c, F8, F9, F10, F12, F13 | Q3, Q4, Q11, Q2, Q10/Q12, Q9 | active: six disjoint slices |
