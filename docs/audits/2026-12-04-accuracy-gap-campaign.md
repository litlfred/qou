# Accuracy and β-decay gap campaign: ranked unknowns (2026-12-04)

Campaign epic `qou-2tzh` under milestone `qou-10v9`. Lead thread "Run research campaign on accuracy and
beta decay gaps". Labels are kept honest: nothing below is wired, no measured value enters a proof, and
textbook coefficients appear only as comparison (they name what is missing, they do not supply it).

Constants: the Rust CODATA/AME correction (PR 11248) does not feed any Python witness used here; its
ACCURACY.md rerun (0a5cc68ac) moved no displayed number. All targets below are from
`qou_substrate` CODATA 2022 and `computations/data/ame2020.json`.

## 1. Where the error is (measured)

Two independent probes agree: this thread's
`computations/probes/composite_beta_error_split/` (preregistered, `PREREGISTRATION.md` beside it) and the
error-attribution thread's `computations/probes/error_attribution/` (branch `claude/project-thread-2zgwe8`,
issue #11256, audit `2026-12-04-error-attribution.md`).

| scored quantity | current | share of its squared error by source |
|---|---|---|
| binding, 2542 nuclides | 29.7 % mean | strong part 97–98 %, corpus Coulomb 2–3 % (vs a textbook reference Coulomb) |
| nuclear rest masses | 0.231 % mean | binding 99 %, nucleon masses 1 % |
| composite β⁻ Q, 1009 transitions | 59.9 % median (row) | binding difference 99 %, free-neutron Q_n under 1 % |
| α-decay Q, 1051 emitters | 192 % median | parent–daughter binding difference 98 %, ⁴He 1–2 % |
| free-neutron Q_β | −58.4 % | one unknown with m_n and Δ_pn (Q_β = Δ_pn − m_e exactly): missing factor 2.40 |
| m_μ | +211 ppb | structural μ–p identity residual; q₀ input floor 0.015 ppb |
| m_τ/m_e, α⁻¹ | 61 ppm, −0.37 ppb | **measurement-limited**: CODATA–PDG spread is 64 % of the m_τ residual; the Rb–Cs spread is 3× the α residual |

**Composite β⁻ split (this thread, exact frame Q = Q_n + B(Z+1) − B(Z), AME frame check 4e-5 MeV):**

| binding model | median |Q err|/Q | with Q_n exact | Q_n only |
|---|---|---|---|
| `B_3d_beta` (lattice Coulomb; what the scorecard row uses) | 59.9 % | 59.4 % | 10.8 % |
| `B_pred` (production since PR 11205, corpus Coulomb) | **175.9 %** | 165.2 % | 10.8 % |

By A band on production: 76 % (A < 20), 88 % (20–59), 164 % (60–149), 454 % (≥ 150). The scorecard row
and the binding row therefore describe two different binding models (bean `qou-isow`).

Diagnostic regression of the production ΔB residual (comparison only, never wired):
Δ[(N−Z)²/A] coefficient +14.0 MeV, pairing −9.2/√A MeV, Coulomb shape ≈ 0, constant +3.0 MeV;
after those shapes the median falls 176 % → 43 % (Q_n exact). So nuclear β-decay is the asymmetry and
pairing problem plus one per-conversion constant (`qou-ymc9`), not the free-neutron problem.

## 2. Ranked gaps

Rank = error share × reach (how many scored rows it moves), then tractability.

| # | gap | error it carries | rows it moves | beans | literature (verified) | tractability | child thread |
|---|---|---|---|---|---|---|---|
| 1 | **Extensive strong deficit**: one factor ≈ 1.29 on the strong part above A = 16; residual 99.6 % volume-shaped | 97–98 % of binding; 99 % of rest-mass; most of Q_α | binding, masses, Q_α, fusion | `qou-h1e0`, `qou-brng`, `qou-m1js` | Weizsäcker 1935; Bethe–Bacher 1936 (comparison); FCC lattice nuclear models, arXiv:1101.4251 | medium: three loci left (bond weight `b_pair` incl. the Peter–Weyl shell weight `q·M₁(q⁻¹)`, which was **selected** against ²H; cell terms; the one-strand-pair-per-bond premise) | Derive the extensive many-body binding term |
| 2 | **Asymmetry ≈ half missing; no pairing term** | dominant shapes of ΔB: composite β 176 % → 43 % once removed; light band +17 % | composite β, light binding, drip lines | `qou-o16c`, `qou-r6r0`, `qou-ymc9`, `qou-nvoq` | Wigner, Phys. Rev. 51 (1937) 106 (SU(4) supermultiplet symmetry energy); Bohr–Mottelson–Pines, Phys. Rev. 110 (1958) 936 (pairing) | medium-high: model already has isospin edge classes (like = 0.788 × pn) and an SU(4)-type Casimir is a corpus-shaped object | Derive asymmetry and pairing binding terms (round 2, PR #11277: oscillator-shell spacing within 8–19 % of the Fermi gas but rests on the radius law, so Reading; composite β median 176 % → 114 %; pairing-gap slope −0.22, the A^{-1/3} window missed, G not derived) |
| 3 | **No shell term; Coulomb shape for A ≥ 5** | residual −0.58 MeV per unit distance to a magic number; Q_α kinks at 82/126 | binding near closures, Q_α, Q_β steps | `qou-jn4w`, `qou-mgq3` | Mayer 1949; Haxel–Jensen–Suess 1949; Strutinsky, Nucl. Phys. A95 (1967) 420 | low-medium (needs a spin–orbit object in the strand picture). PR #11272 (scope a): the ribbon-twist reading fixes C = −2 ln q₀, D = −ln q₀ (C/D = 2, Nilsson μ = 1), gets 2/7 magic gaps and worsens the heavy residual (RMS 10.3 → 19.1 MeV); with the ratio at 2 no strength exceeds 5/7, and the gap test needs μ ∈ (0.10, 0.85). So spin–orbit needs a strength source separate from the orbit–orbit term. | Derive shell structure and Coulomb shape |
| 4 | **Free-neutron Q_β = (h[2]/2)·y₃·E₀**: needs ×2.40 = y₃ ×1.76 · scale ×1.37 | 100 % of Q_β, Δ_pn, most of m_n's 486 ppm | Q_β, m_n, Δ_pn, (τ_n via phase space) | `qou-99qc` (owner call), `qou-8t9i`, `qou-1j51`, `qou-8pt8`, `qou-jm0v`, `qou-pdix`, `qou-cds1` | Jones, Ann. Math. 126 (1987) 335; Wenzl, Invent. Math. 92 (1988) 349 (Markov traces); Borodin–Bufetov arXiv:1905.04692 | low: y₃ above y_D is **excluded for every positive Markov trace** (Lean `QBetaChiralityMarkovGap`); every scale route on record misses (C9-Λ rounds 1–11, E₀ currents) | Close neutron–proton splitting and Q_β gap (ledger PR #11270: biggest unknown is the surviving q = 1 count in the strong flavour cell, needs 1.803 vs corpus 3/2 or 2; then Λ, the E₀ weight e_E = q(q−1), the EM length, self-energy ×3/2; score only total m_n − m_p and Q_β, since the strong/EM split is scheme-dependent); Derive the E0 energy scale |
| 5 | **g_A^{(0)} −1.6 % (16σ), \|V_ud\| +0.5 % (17σ)**: g_A^{(0)} = (5/3)[3]/[2]² and V_ud from a unitary Cayley collision weight, both on `WeakAxialAndCabibboCayleyClass`; μ_p/μ_n shares the same G and Lean `both_close_iff` shows the two rows need different G (cannot both close) | 100 % of those rows | g_A, V_ud, μ_p/μ_n, τ_n | none found | 5/3 is the static SU(6) quark-model value; lattice QCD gives g_A = 1.271(13) (Chang et al., Nature 558 (2018) 91, doi:10.1038/s41586-018-0161-8); V_ud from superallowed decays carries a ≈2.4 % inner radiative correction (Hardy–Towner, 2020 critical survey). Question to settle first: is g_A^{(0)} meant as the bare or the physical coupling, and is V_ud compared in the same radiative scheme? | **Comparison settled (bean `qou-j0m5`, child thread):** g_A^{(0)} carries no electroweak radiative content, so the consistent target is QCD-only g_A (FLAG 2024, 2+1+1: 1.263(10)) → −0.67 %, −0.85σ; the −16σ is largely a scheme artifact. \|V_ud\| is already compared in the right scheme; its +0.55 % is the Cabibbo angle missing (\|V_us\| 0.2036 vs 0.2245, −9.3 %, −26σ). The QCD scheme widens the μ_p/μ_n G gap (0.088 → 0.105–0.132). τ_n probe omits (1+RC) = 3.886 %, not scoreable. Rescoring these rows waits on the owner. PR #11279: g_A^{(0)} rescored vs FLAG 2024 (−0.67 %, −0.85σ), V_ud row becomes the Cabibbo-angle row (\|V_us\| −9.24 %); outer radiative correction reproduces 0.015035 with the model α (τ_n 929.8 → 916.0 s), Lean class compiles; inner γW box and axial δ_RC^λ open (bean `qou-serz`); nothing wired. If #11279 merges first, ACCURACY §5.1 row 5 here must be regenerated to its numbers. | g_A/V_ud thread |
| 6 | **m_μ +211 ppb** (μ–p identity) | 100 % of the row | m_μ, every μ-pinned witness | held by owner | — | low | none (owner hold) |
| 7 | **Deuteron, ruled pipeline −99.7 %; Gap A exchange sign** | 100 % of the row | ²H, A ≤ 4 chains | Gap A audits | — | blocked: no word is right under both readings (Lean no-go); needs a reading ruling | none (owner call) |
| 8 | Structural honesty (no number): GB spectral sequence stops at E3/E5/E7 not E2; convergence bounds vacuous | 0 % (but blocks "Derived" labels) | step-7/8 claims | `qou-533j`, `qou-alds` | Féray–Méliot arXiv:1001.2180 | high, needs owner consent for content edits | — |
| 9 | Reporting: composite β row on the wrong binding model; §5.1 frontier stale (4.48 % binding) | — | the page | `qou-isow`, `qou-ewhv` | — | trivial, owner call (numbers on a reader page) | this thread |

Literature gap: the library holds none of the nuclear-structure references above (`qou-zghj`).

## 3. Preregistered tests (definitions fixed before any number)

Each child thread writes its own preregistration file before computing; these are the minimum outputs
every candidate must report so results are comparable across threads.

- **T1 (gap 1).** A candidate strong-part change is reported as: mean/median binding over 2542; the
  A > 16 uniform-scale diagnostic before and after (target: wanted factor → 1.00 with no fitted constant);
  light band separately; and **whether the ²H normalisation of `q·M₁(q⁻¹)` is still used** (if so, the
  result is Selected, not Derived).
- **T2 (gap 2).** Asymmetry/pairing candidates report: composite β⁻ median on the 1009 set (production
  binding), the diagnostic shape coefficients of the residual after the candidate, and the |N−Z| ≤ 1 vs
  ≥ 2 light-band split. The β-differences test asymmetry more sharply than total binding because volume and
  surface cancel in ΔB.
- **T2b (`qou-ymc9`).** Compute the model's own change in strong part per n→p conversion at fixed A, split
  into edge, face, tetrahedron and hinge pieces, before comparing to the +3.0 MeV constant.
- **T3 (gap 3).** Shell candidates report the residual's distance-to-magic slope and the Q_α median, with the
  magic numbers derived, not inserted.
- **T4 (gap 4).** Any route reports y₃ and the scale separately (the product is not enough), and states which
  Markov/non-Markov functional it uses; a non-Markov functional needs a named Lean class before any row.
- **T5 (gap 5).** Producer `computations/probes/weak-kms-passivity-couplings-and-tau-n-probe`. First fix the
  comparison: state whether g_A^{(0)} is bare or physical and in which scheme V_ud is compared, then report
  both rows and μ_p/μ_n together (they share G); no change of formula before that.

## 4. What closes what

| if closed | binding mean | composite β median | free-neutron rows |
|---|---|---|---|
| gap 1 alone (strong factor) | 29.7 % → ~3 % (diagnostic s = 1.297) | little (ΔB largely cancels it) | none |
| gap 2 alone (asymmetry + pairing) | light band and drip lines | 176 % → ~43 % (diagnostic) | none |
| gap 1 + 2 + 3 | textbook-SEMF level | binding-exact limit is 10.8 % (Q_n residual) | none |
| gap 4 | none | 10.8 % → ~0 | Q_β, m_n, Δ_pn |

The diagnostic numbers in this table are what a perfect fix of each shape would buy; they are measured
on the target and are not predictions of any candidate.
