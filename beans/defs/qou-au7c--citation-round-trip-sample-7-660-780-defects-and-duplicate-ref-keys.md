---
# qou-au7c
$schema: bean/1.0.0
title: 'Citation round-trip Sample 7 ([660:780]): fix atomic-mass-gb-nf muon-pin overclaim, 4_1 simple-vs-double-pole prose, duplicate garoufalidis2013 key, Roberts TF constant cite, and 5 ref cleanups'
status: completed
type: bug
priority: normal
tags:
    - citations
    - stabilization
created_at: 2026-12-30T04:33:00Z
updated_at: 2027-01-01T03:02:56Z
parent: qou-5vkl
---

Cold round-trip citation verification Sample 7 (`[660:780]` of `4,706` external `\cite` occurrences across `folio/meqou-*` and `folio/speculative-open-problems/` on `origin/main` @ `1416b836a58edb38e00fac849ad1028ba4913e71`, audited under `qou-au9r` Item 1 with canonical `folio/meqou-<vol>/<rest> -> folio/quantum-observable-universe/<rest>` hash-key normalization preserving bit-for-bit continuity with Samples 1–6: `[540] = 1e33be898b44b886`, `[659] = 241d3ee0fb5710fa`, `0` overlap) verified **`116 / 120` (`96.7%`)** occurrences as supported and uncovered **4** citation-scope / prose-currency / duplicate-key defects (`3` new + `1` companion to `qou-au2c` Item 3) plus **5** `folio/references/*.json` / raw-parenthetical cleanups:

## 1. `[703]` `codata2022` (`folio/meqou-standard-model/mass-archimedean-realisation/atomic-mass-gb-nf-interpretation.md:10`, plus lines `9, 69, 103-107, 116, 123-124`) — Retired Muon-Pin Presented as Active "Exact Canonical Derivation Matching CODATA" (`narrow / calibration-and-overclaim-defect`)

- **Current text (`atomic-mass-gb-nf-interpretation.md:9-10, 103-107, 123-124`):**
  > `| **(constituent)** ... | $m_e$, $\mathcal{B}_K$, $q_0$, $m_\mu$ | $0.18\%$ mean error, $Z\!=\!1\!\dots\!20$, utilizing the exact muon-anchored Hecke energy |`
  > `| **(muon-anchored)** $m_{\mathfrak{p}} = 2(m_\mu F_{\mathrm{Bor}} - 6m_e)$ | $m_e$, $q_0$, $m_\mu$ | Exact canonical derivation matching CODATA \cite{codata2022} ([unified mass formula](#conj:knot-mass-formula-unified)) |`
  > *"The definitive resolution is the **muon-anchored Hecke energy** identity: $m_{\mathfrak{p}} = 2(m_\mu \cdot F_{\mathrm{Bor}} - 6 m_e)$, which fixes the nucleon-mass ratio $m_{\mathfrak{p}}/m_e$ natively (through the muon ratio $m_\mu/m_e$) without empirical proton calibration fits."*
- **Concrete defects:**
  1. Under active `CAL-1/2/3` (`qou_substrate.q_parameter`), $q_0$ is pinned by the proton Borromean assembly (`m_p/m_e`), $m_\mu$ is a *derived* conditional observable (`conj:muon-lepton-relation`), and the muon-anchored calibration is retired / on hold (`m_\mu` is not a calibration input).
  2. Even as a conditional relation, $m_{\mathfrak{p}} = 2(m_\mu F_{\mathrm{Bor}} - 6 m_e)$ is **not** an *"Exact canonical derivation matching CODATA \cite{codata2022}"*: it is conditional on `conj:knot-mass-formula-unified` / `conj:muon-lepton-relation` and has a nonzero residual ($\sim 25\;\mathrm{ppb}$ on $m_\mu$ at proton $q_0$).
  3. Line `69` also writes raw unlinked `\[Wenzl 1988]` instead of `\cite{wenzl1988}`.

## 2. `[746]` `garoufalidis-kashaev2017` (`folio/meqou-standard-model/mass-archimedean-realisation/state-integral-residue-holomorphic-blocks.md:3`, companion `[723]` `beem-dimofte-pasquetti2014`) — Simple-Pole vs Double-Pole State-Integral Conflation on $4_1$ (`narrow / pole-order-precision`)

- **Current text (`state-integral-residue-holomorphic-blocks.md:3`):**
  > *"On Thurston's ideal triangulation of the figure-eight complement $S^3 \setminus 4_1$ into [two regular ideal tetrahedra](#meqou-geometry-and-mass:thm:figure-eight-complement), the dihedral angle structure examined in [the ideal-tetrahedron law of sines](#meqou-geometry-and-mass:thm:ideal-tetrahedron-law-of-sines) acquires a quantum counterpart in the Andersen–Kashaev state integral \cite{andersen-kashaev2014}. Closing the integration contour in the upper half-plane replaces Faddeev's quantum dilogarithm by a sum of **simple-pole residues** at $X = q^{-m}$ ($m \ge 0$), factoring the partition function into a bilinear pairing of holomorphic blocks \cite{beem-dimofte-pasquetti2014,garoufalidis-kashaev2017}."*
- **Primary-source evidence (`library/arxiv-1304.2705v1/sections/sec-002-13-the-case-of-the-41-knot.md` Cor. 1.2 & `sec-005-21-a-residue-computation.md` eqs. `(eq.III)`–`(eq.FABmn)`):**
  - While a *single* ideal-tetrahedron factor $\Phi_b(x)$ ($B = 1$, whose truncated $(X;q)_{M+1}$ puncture at $X = q^{-m}$ is proved algebraically in Item 1 of the block) has simple poles, the **Andersen–Kashaev figure-eight state integral** $\mathcal{I}_{4_1} = \mathcal{I}_{1,2}$ contains $\Phi_b(x)^2$ ($B = 2$) and therefore has **double poles** `(1 - e^{b^{-1}w})^{-2}` on the two-index lattice $x_{m,n} = c_b + i b m + i b^{-1} n$ ($m, n \ge 0$) — which is why taking $\operatorname{Res}_{w=0} F_{1,2,m,n}(w)$ extracts a derivative in $w$ and produces the second series $G(q)$ (carrying $1 + 2m - 4 E_1^{(m)}(q)$) alongside $g(q)$ in $\mathcal{I}_{4_1}(b) \propto b\,G(q)g(\tilde q) - b^{-1}G(\tilde q)g(q)$ (as `garoufalidis-kashaev2017.json`'s own `note` records).
- **Fix:** Clarify in `state-integral-residue-holomorphic-blocks.md:3` that a single $\Phi_b$ factor has simple poles (giving the single-tetrahedron residue factor of Item 1), whereas the two-tetrahedron $4_1$ integrand $\Phi_b^2$ has double poles on $c_b + i b \mathbb{N} + i b^{-1}\mathbb{N}$ whose residues produce the $(g, G)$ bilinear block pair of `garoufalidis-kashaev2017`.

## 3. `[774]` `garoufalidis2013` (`folio/meqou-standard-model/mass-archimedean-realisation/stokes-dt-bps-bridge.md:15`) vs `[746]` `garoufalidis-kashaev2017` — Duplicate Bibliography Record for `arXiv:1304.2705` (`duplicate-reference-key`)

- `folio/references/garoufalidis2013.json` (`"FROM STATE INTEGRALS TO q-SERIES"`, `issued: 2013`, `URL: https://arxiv.org/abs/1304.2705`, ALL-CAPS title, no journal/volume/pages/DOI) and `folio/references/garoufalidis-kashaev2017.json` (`"From State Integrals to q-Series"`, *Mathematical Research Letters* 24(3), 781–801, 2017, DOI `10.4310/MRL.2017.v24.n3.a8`, `URL: https://arxiv.org/abs/1304.2705`) are duplicate bibliography entries for the exact same Garoufalidis–Kashaev paper (`docId: arxiv-1304.2705v1`).
- **Blast radius (2 blocks):** `folio/meqou-standard-model/mass-archimedean-realisation/stokes-dt-bps-bridge.{md,ts}` and `folio/speculative-open-problems/q-geometric-langlands/modular-s-transform-q-q-tilde.{md,ts}`. Repoint both to `garoufalidis-kashaev2017` and retire `folio/references/garoufalidis2013.json` via `scripts/retire-to-fsh-guts.sh`.

## 4. `[706]` / `[739]` (`isobaric-perturbation-wigner-and-atomic-rearrangement-comparison.md:3`, `isobaric-qbeta-wigner-tfs-conjecture.md:3`, plus `lipkin-nogami-shared-core-qbeta-qalpha-conjecture.md:4`) — Variational Constant $c_{\mathrm{TF}}^{\mathrm{var}} = \frac{1225}{144(12\pi)^{2/3}}$ Cited Only to `\cite{thomas1927-tf}` (`companion to qou-au2c Item 3`)

- Attaches `\cite{thomas1927-tf}` directly to the closed-form rational screening constant $c_{\mathrm{TF}}^{\mathrm{var}} = \frac{1225}{144(12\pi)^{2/3}} \approx 0.756635$. L. H. Thomas (1927) introduced the Thomas–Fermi functional and numerically integrated the exact TF ODE ($c_{\mathrm{TF}} \approx 0.768745$), whereas $\frac{1225}{144(12\pi)^{2/3}}$ is R. E. Roberts's variational trial-function constant from $\phi(x) = (1 + a\sqrt{x})e^{-a\sqrt{x}}$ (`roberts_thomas_fermi_virial_c_TF`, R. E. Roberts, *Phys. Rev.* 170, 8–11, 1968, DOI `10.1103/PhysRev.170.8`).

## 5. Reference Metadata & Raw-Parenthetical Cleanups Surfaced in `[660:780]`

1. **`folio/references/kashaev-tirkkonen2014.json` (`[719]`):** Key carries wrong year `2014` for Kashaev & Tirkkonen, *"A proof of the volume conjecture on torus knots"*, *Zap. Nauchn. Sem. POMI* 269 (2000), 262–268; English transl. *J. Math. Sci.* 115(1) (2003), 2033–2036, DOI `10.1023/A:1022521608092` (explicitly noted in `kashaev-tirkkonen2014.json`; cited in 3 blocks: `torus-knot-kashaev-invariants`, `b1-torus-knot-rows-theorem`, `modular-s-transform-q-q-tilde`).
2. **`folio/references/klein1888.json` (`[725]`):** **Clarification / Queued in Ready PR [`litlfred/qou#21711`](https://github.com/litlfred/qou/pull/21711) @ `bd4543ac254b`:** `klein1888.json` already carried `"publisher": "B. G. Teubner"` and `"publisher-place": "Leipzig"`; `#21711` adds an explicit `note` documenting the 1884 German Teubner edition vs the 1888 Morrice English translation key year (and cross-referencing duplicate `klein1884ikosaeder`).
3. **`folio/references/an-juno2016.json` (`[668]`) & `folio/references/pdg2024.json` (`[686, 695, 696, 742]`):** **Verified valid in Wave 12 (correction of Wave-11 diagnostic artifact):** Direct inspection confirmed both JSON files already use valid CSL-JSON `{"literal": "JUNO Collaboration"}` and `{"literal": "Particle Data Group"}` as their second `author` element (the trailing comma `An, Fengpeng, :` came only from the Wave-11 Python sampler script reading `family`/`given` without `literal`). No edit needed on `an-juno2016.json` or `pdg2024.json`.
4. **`folio/references/garoufalidis-gu-marino2023peacock.json` (`[690]`):** **Queued in Ready PR [`litlfred/qou#21711`](https://github.com/litlfred/qou/pull/21711) @ `bd4543ac254b`:** corrected `note` and `errata[0]` from `(5.59a)`/`(5.60)` to §3.1 global equations `(59a)`, `(59b)`, `(60)` verified against `library/arxiv-2012.00062v3`.
5. **Raw inline parentheticals in `[745]` `folio/meqou-empirics/observations/fine-structure-data.md:5-6`:** `(Parker et al., 2018)` (*Science* 360, 191–195, 2018, Cs-133 recoil $\alpha^{-1}$) and `(Morel et al., 2020)` (*Nature* 588, 61–65, 2020, Rb-87 recoil $\alpha^{-1}$) appear as unlinked prose parentheticals rather than `\cite{...}` bibliography entries.

## Wave-29 Batch-1 Remediation (`2026-12-30`)
- Mechanical/primary-source citation, author-name, edition-locator, un-keyed inline citation, and calibration-label fixes queued in Ready PR [`litlfred/qou#22037`](https://github.com/litlfred/qou/pull/22037) (`Closes #22034`, `5458136bacc6f856c2d52dfd08c78fb42a1b8cde`, `9/9 merge-guard PASS`, `5/5 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).

## Wave-30 Batch-2 Remediation (`2026-12-30`)
- Disjoint mechanical/factual citation, duplicate-bibliography, theorem-hypothesis, calibration-prose, and locator-bracket fixes queued in Ready PR [`litlfred/qou#22060`](https://github.com/litlfred/qou/pull/22060) (`Closes #22045`, `a3502cf37e3b800a8d6238b09b37a9fe31406fdc`, `9/9 merge-guard PASS`, `6/6 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).

### Wave 31 Remediation Update (2026-12-30T23:27Z — S2)
- Opened Ready PR **[`#22093`](https://github.com/litlfred/qou/pull/22093)** (`Closes #22079`, `claude/fix-cold-audit-citations-oa-and-attested-2026-12-30` @ `fe4cfe7690099e71682a1087a57139dad926f4b3`, `merge-guard: 9/9 PASS`, `4/4 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`, `0` open-PR overlap):
  - **`qou-au2d`:** Regenerated `authors-note-open-access.md` and `closed-access-reference-index.md` (`1,484` non-OA / `1,874` cited; `audit-open-access-bibliography.py --check` exits `0`) and repaired the post-`#21664` `#meqou-annexes:app:closed-access-index` cross-paper anchor in `scripts/audit-open-access-bibliography.py:1193`.
  - **`qou-aubc` Item 2:** Added `schwinger1981` alongside `thomas1927-tf` and `scott1952` on `coupled-qou-beyond-sm-predictive-system.{md,ts,jsonld}` + cold `proof-narrative-lean-equiv` re-attestation.
  - **`qou-au2c` Item 5:** Moved `\cite{mayer1949,haxel-jensen-suess1949}` directly onto `[2, 8, 20, 28, 50, 82, 126]` in `huygens-q-geodesic-caustic-and-belt-folding.md` + cold `proof-narrative-lean-equiv` re-attestation.
  - **`qou-au7c` Item 3 / `qou-auyc`:** Replaced `garoufalidis2013` with `garoufalidis-kashaev2017` in `fivetwo-stokes-connection.{md,ts,jsonld}` + cold `proof-narrative-lean-equiv` re-attestation.
  - **`qou-au7c` Item 2:** Clarified single-tetrahedron $\Phi_b$ simple-pole residues vs two-tetrahedron $4_1$ double-pole residues under `\cite[§1.3, §2.1]{garoufalidis-kashaev2017}` in `state-integral-residue-holomorphic-blocks.md` + cold `proof-narrative-lean-equiv` re-attestation.
  - **Deferred due to active open-PR overlap:** `accuracy-dashboard.md` template citation placement (`scripts/generate-accuracy-scorecard.py` / `ACCURACY.md` touched by open PRs `#21758` and `#21406`).

## Re-check, not claimed 2026-12-31T15:46:50Z (editor session_01EucfRqm6G9mfzrAwgFGDgH, swarm qou-sw31)
Every item re-read on `origin/main` @ `8238b4b1a4` (paths under `folio/`; the paper now lives in the five `meqou-*` folders). External DOIs and page numbers were not re-verified.
- Item 1: PARTLY; `wenzl1988` cite fixed; still open in `meqou-standard-model/mass-archimedean-realisation/atomic-mass-gb-nf-interpretation.md`: lines 9-10 ('Exact canonical derivation matching CODATA'), 100-103 ('muon-anchored Hecke energy'), 112, 119-120.
- Item 2 (4_1 simple vs double pole): fixed (`77846bda6a`).
- Item 3: PARTLY; no block cites `garoufalidis2013`, but `folio/references/garoufalidis2013.json` and `schema/references.ts:2679` remain (retiring a record goes to fsh-guts, never a plain delete).
- Item 4 (Roberts TF constant): OPEN; three blocks still cite only `thomas1927-tf` for the trial-density constant; no Roberts 1968 record.
- Item 5.1 (`kashaev-tirkkonen2014`): PARTLY; year 2003 inside, key not renamed, DOI in record differs from this bean's, note says 'No DOI asserted'. 5.2 fixed. 5.3 not re-checked (bean says no defect). 5.4 fixed. 5.5 (raw 'Parker et al., 2018', 'Morel et al., 2020'): OPEN, `meqou-empirics/observations/fine-structure-data.md:5-6`.

## Update 2026-12-31T22:41:12Z (editor session_01EucfRqm6G9mfzrAwgFGDgH, swarm qou-sw31)
Draft PR #22279 (@ `6d73cb15acc7`) covers item 4 (`roberts1968`, Crossref-verified to exist as Phys. Rev. 170, 8–11; the paper was not read, the attribution of the constant is this bean's) and item 5.5 (`parker2018`, `morel2020`). Still open: item 1 (statement change, needs a card), item 3 (retiring `garoufalidis2013.json` needs the owner's consent), item 5.1 (`kashaev-tirkkonen2014`: record DOI and this bean's DOI disagree).

## Update 2026-12-31T23:03:44Z (editor session_01EucfRqm6G9mfzrAwgFGDgH)
- Item 1: draft PR #22293 (@ `0f74dbb66b39`) applies the owner-carded corrections ("A Correct them (Recommended)", relayed by the swarm manager) to the three calibration-free passages. Lines 9 and 80 (0.18 % mean, Z = 1..20) are untouched: no computation field and no witness found, so their pin is unverified.
- Item 5.1: CORRECTION to this bean. Crossref resolves the RECORD`s DOI 10.1023/A:1022608131142 to Kashaev and Tirkkonen, "Proof of the Volume Conjecture for Torus Knots", J. Math. Sci. 115(1) (2003) 2033-2036; the DOI quoted above (…1022521608092) does not resolve to this paper. PR #22279 (now @ `9df0ef6e30a5`) fixes the record`s note; the key is unchanged.
- Still open: item 3 (retiring `garoufalidis2013.json` needs the owner`s consent).

## Update 2026-12-31T23:12:35Z (editor session_01EucfRqm6G9mfzrAwgFGDgH)
Item 1: PR #22293 merged as `8f384ca3a6`. Open: item 3 (owner consent to retire `garoufalidis2013.json`); items 4, 5.1 and 5.5 are in PR #22279 (not yet merged); lines 9 and 80 of the interpretation block (0.18 % figure, pin unverified).

## Update 2026-12-31T23:20:35Z (editor session_01EucfRqm6G9mfzrAwgFGDgH)
PR #22279 merged as `3248469d41`: items 4, 5.1 and 5.5 are on main. Open: item 3 (retirement of `garoufalidis2013.json`; question with exact steps is with the swarm manager for an owner card) and the unsupported "0.18 % mean, Z = 1..20" figure (origin: `docs/audits/2026-05-04-per-derivation-weights-result.md:9`, 0.18 % on A ≤ 9 for a different assembly; correction options with the swarm manager).

## Update 2026-12-31T23:41:47Z (editor session_01EucfRqm6G9mfzrAwgFGDgH)
Owner card 2026-12-31 ~23:30Z (relayed). Draft PR #22318 (@ `7a62f5470145`): item 3, `garoufalidis2013.json` and its attestation retired to the Recycle Bin (`cat/cat-harness/fsh-guts` @ `fdfc72e173`), library fields carried into `garoufalidis-kashaev2017.json`. Draft PR #22314: the unsupported '0.18 %, Z = 1..20' in the interpretation block becomes the witnessed 0.49 % over Z = 1..10. With both merged every item of this bean is addressed.

## Closed 2027-01-01T03:02:56Z (editor session_01EucfRqm6G9mfzrAwgFGDgH)
PR #22314 merged as `71ab6d7d1d` (witnessed 0.49 % over Z = 1..10 replaces the unsupported 0.18 %, Z = 1..20) and PR #22318 as `76f8466a9e` (item 3: `garoufalidis2013` retired to the Recycle Bin). Items 1, 2, 4, 5.1, 5.5 were merged earlier (#22293, #22093, #22279). Nothing left open.
