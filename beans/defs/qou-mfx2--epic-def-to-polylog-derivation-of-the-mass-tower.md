---
# qou-mfx2
$schema: bean/1.0.0
title: 'EPIC: def → polylog derivation of the mass tower (links 1–4, sign, conjugation invariance)'
status: in-progress
type: epic
priority: critical
created_at: 2026-11-30T12:45:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-mfx1
targets:
    - 'def:mass-identity'
    - 'conj:topological-mass'
    - 'prop:koide-fibre-generation-weight'
---

Gap, recorded 2026-11-30 (owner: "Record the gap as open and keep production on S"): Li₂^q is NOT derived from def:mass-identity. The proof of prop:mass-endomorphism-tower inserts it through conj:topological-mass plus a chosen abelian flow integral. F1 proved −Li₂^q(−x) = h·ln∏_m(1 + xq^{−(2m+1)}) (Lean QDilogCoeffHasSum.lean): h × log of a q-exponential.

Links of the def → polylog map, with their owners (owner rulings 2026-11-30):
1. E_k / piece locality / Stokes as face gluing, in Lean: F3e session_01EucfRqeUQamJsRUYEnW6HJ (brief f3e_lean_links12.md on claude/mtower-f3c).
2. The route needs the Frobenius pairing, not the bare trace: F3c session_01EucfRmdPJPaA1LWfsZ3Gyd.
3. The log chart M = h·ln Z, derived from the pairing: F3c.
4. The polylog as a second, radial pexp inside each slot (the slot transport inside the trace): F3d session_01EucfRoxhD4Ty2guET2pSZW (brief f3d_slot_transport.md).
Also:
- The sign/orientation of Σf(R_k): under the current orientation B_der = −Σ_bonds g(R_bond) < 0 (F1). Exploring g(1/R): F3c.
- Conjugation invariance (full Markov): F6b session_01EucfRnpdm1iB57ReL7upht. The interim alternative is (c), F_c = Σ[D(R_k/[4]) − D(q³)].
- Pair term: owner "Record, wait F6". F2b session_01EucfRnegiSH2V7QWZnkPTc holds.
Production stays on S until the owner rules on a card.

## Working state, 2026-11-30 12:48Z
- WORKING ASSUMPTION (owner: "probably polylog.. make that working assumnotion"): the slot functional is Σ g(1/R_k), g = f − f(1), f = −Li₂^q(−·), with 1/R_k = cos²θ_k (pairing-orthogonal E_k; F3c). h·ln Z, Z = ∏1/R_k = |τx|²/τ(x†x), is a reference column.
- Bonds bind with no hand flip: per-bond 0.514 / 0.582 / 0.652 (pp/pn/nn), capped at E₀f(1) = 0.644 MeV. Diagnostic B: ²H 1.34, ⁴He 5.44, ⁷Li 16.2 (AME 2.22, 28.3, 39.2).
- Markov moves: F6 (c) F_c invariant (Lean core). Conjugation: open → F6b, character/spectral route.
- F3d: derive the radial pexp under the polylog assumption, or refute it.
- Production stays on S.
- F7 electrical-network write-up (owner: "1. A short section, recommended."): session_01EucfRn6ANqeegzX4wZKJNu
- F8 tower as electrical network (default candidates 4+1; owner asked 'conduicitivy ... on tower graph? candidates?'): session_01EucfRmpUoCbNt176pGuE5M
- F9 paper write-up (proved/conjectured): session_01EucfRoSktpBNjJEdXaNnYH
- F10 SU_q(2) Haar / pentagon / lattice modes (owner paste triage): session_01EucfRqdHx8qPSVGBwEEdwG; literature bean qou-mtlb
- F11 consistency audit (owner: 'look for inconsitatencies... derive and resolve'): session_01EucfRqFCR9mhUjMgcLjcYa

## State, 2026-11-30 17:45Z
- CLOSED (Lean): the polylog origin (F10: symmetric Jackson integral / Tr ln(1+xK)/Tr K on M(−ρ), conditional on the symmetric [n]_q); links 1–2 (F3e); the tower as a Kron network (F8 C1); colour branching (F3c); the ribbon bond lemma (F6b); TowerRatioSign (F1); f2_mass_tower_exact (F2).
- OPEN: see docs/audits/2026-11-30-mtower-open-questions.md (binding magnitude / the γγ bond ~0; conjugation via a Kron-only ratio (F8 test); carried form (F11); cut convention; colour tail; why M(−ρ)).
- Merge of #10489 to main requested (owner: "merge to main").
- F13 polylog/pexp/formal group: session_01EucfRmtpjjRPsRJyvZqsJR

Progress update (post-merge, 2026-12-01T20:04:20Z): Landed PR #10780 (5f87e0666085, Move RTL.Pairs lemmas from Injective to Diagrams) and PR #10799 (907be05c023b, Register N28 categorical gravity term = Palatini & record two routes to -1/2).

Progress update (post-merge, 2026-12-01T20:22:32Z): Formal polylog/pexp ColourFidelity bridge & MTower outside-boundary reduction (16 -> 1) landed in PR #10810 (51f588bb0b1b).


- **2026-12-01T21:06Z (`merge-steward`):** Landed **`PR #10814`** (`F8n+F8o`: `H4Blocks.lean` & `H4Octet.lean` — $H_4$ Jucys-Murphy block idempotents and `(3,1)` gluon octet, `d0f3db6a11ba` -> **`b73be63cd52cb1a51204fa1ca7f19ce56a46788f`**, `merge`, `merge:guard 10814` & `lean-kg-detangler` `PASS`).


- **2026-12-01T21:11Z (`merge-steward`):** Landed **`PR #10809`** (`meson` Hopf-link $\sigma_0^{\pm 2} \in B_2$ rewrite across monograph + `pion-mass-hyperbolic-threshold.md` $\beta$-decay skew anchor / 3-strand electron alignment, `d18e3b595b30` -> **`ce8e040145722a591c27f6b93aabca6e25b9584b`**, `merge`, `run-validate.ts`, `negative-voice-audience-audit.ts` & `merge:guard 10809` `PASS`).


- **2026-12-01T21:17Z (`merge-steward`):** Landed **`PR #10815`** (`KoideQVersion.lean` KMS Haar-purity & algebraic $n=2$ exclusion + `conj:` -> `prop:koide-fibre-generation-weight` promotion + `N14` retirement, `4fdbc0d03a94` -> **`21ca11278da8298b2a8238a6ea935dd88bb64f12`**, `rebase`, `run-validate.ts`, `gen-block-jsonld.sh --check` delta, `negative-voice-audience-audit.ts` & `merge:guard 10815` `PASS`).


- **2026-12-01T21:24Z (`merge-steward`):** Landed **`PR #10818`** (Rulings B & C `confined(P, q)` two-layer $q$-confinement + electron `chi_(2,1)=0` boundary + 3-scale strong/gluonic dictionary + 4 $B_3$ relabellings + `TLBlockCatalan.lean`, `a8146959c8e7` -> **`4aa905f13fadf805985afed505fbecf3c8d348f2`**, `rebase`, `run-validate.ts`, `gen-block-jsonld.sh --check` delta, `negative-voice-audience-audit.ts` & `merge:guard 10818` `PASS`).


- **2026-12-01T21:20Z (`merge-steward`):** Landed **`PR #10817`** (`QOU/Core/FunctorialQOUModelsAndNaturality.lean` + Ch. 0-2 `(C, A)` / `(C, A, tau)` functorial-semantics, frame-coaction `delta_X`, two-layer readout & rational emergent unitarity refactor + 12 references + skill updates, Closes `#10816`, `5ba67dc1dd27` -> **`8ddae588abc65b3dc8c4724c0c39380c0cf59f7a`**, `merge`, `run-validate.ts`, `gen-block-jsonld.sh --check` delta, `negative-voice-audience-audit.ts` & `merge:guard 10817` `PASS`).


- **2026-12-01T21:44Z (`merge-steward`):** Landed **`PR #10819`** (`MathlibExt/Electrical/CartanMaxwellContinuumLimit.lean` + Section 5 `sec:maxwell-emergence-cartan-hodge` of `quantum-networks-and-entanglement`: $Q_{\mathrm{EM}} = T_3 + Y/2$ Cartan projection & DEC Reeb Hodge-star discrete Maxwell / Poynting / continuum wave limit, Child F `qou-1ltn` completed, `ae72577094cf` -> **`45739b8663e72e4796a5b35c3cc88ac1db385355`**, `rebase`, `run-validate.ts`, `gen-block-jsonld.sh --check` delta, `negative-voice-audience-audit.ts` & `merge:guard 10819` `PASS`).


- **2026-12-01T22:28Z (`merge-steward`):** Completed 6-PR collision/networks/scorecard/confinement wave + `qou-private#6`:
  1. **`litlfred/qou-private#6`** (`dc17d28b05a1` -> **`37f1a6428ecc9fd4c9a37a66182d19381f0485f3`**): 8 full-PDF/eprint archive files.
  2. **`PR #10821`** (`7778a7907a52` -> **`3ca236a3c0882847f2f7d7d82db540ad5f11dbf4`**): Child A `qou-spgf` `completed` (`ElectricalCollisionSaddle` + `FusionResonance` + Networks §4 + 3D visualizer).
  3. **`PR #10822`** (`16b6735abccf` -> **`f5e98e9b0446f520ca8384fb6cfc4b33e40c3de9`**): Child B `qou-aspu` `completed` (`BovierKramersResistanceAndCanonicalPenalty` + 5 L1 KG packages).
  4. **`PR #10823`** (`d5ec38cf65c4` -> **`7a0f9abd6b793dbfa8ed7ab21d29db369b817555`**): `ACCURACY.md` Category 6 §3.7a-c + `m_tau/m_e` `Derived` promotion.
  5. **`PR #10804`** (`749e4fd25a50` -> **`18df0a5863fc68a115f8e8324888c0c24a0f55d9`**): Child D `qou-94jv` `completed` (`whole_nucleus_weight_state_probe` $K_3/K_4$ loop routing + `owner-rulings.md` rescue; follow-up Child G `qou-rmkn` minted).
  6. **`PR #10824`** (`17e4fbc0312e` -> **`eabac6f6f8347f6492b4df4f7f048b43bcbb1878`**): `/en/beans/` & `/en/accuracy/` link fixes.
  7. **`PR #10825`** (`1b18de02c6bd` -> **`b592952fd42fb7beef15ee3a6f8338ed088acd8b`**): Child E `qou-bb5h` `completed` (`GammaGammaEndpointSelection.lean` & Hopf meson $\sigma_0^{\pm 2}$; superseded draft `#10153` closed). All 6 initial child beans (`A..F`) of `qou-ijm3` are now `completed`!

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from epic `qou-mfx1` to nearest legal milestone ancestor `qou-10v9` (`epic` requires a `milestone` parent).
