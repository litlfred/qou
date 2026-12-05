# SPECULATIVE — feasibility of a QOU Kron/admittance calculation of d–d electron screening in PdD

**Status: speculative feasibility note. Not a derivation, not a scorecard row, no Lean, no production code.**
Written 2026-12-05 at the owner's request ("explore to see if worthwhile; would be a separate paper of speculations"). Nothing here may be cited from a proof, the scorecard, or a content block outside `folio/speculative-open-problems/`.

## 1. The proposal (as pasted, unverified)

Compute the dynamic screening energy U_e for d+d in FCC β-PdD₀.₇ (TiD₂ as contrast) as a port-impedance shift: single-atom Seifert shell admittances (g = l, b₁ = 2l+1) at q₀; an O_h block-reduced monovacancy cage (blocks ≤ 4×4); 8 hierarchical Kron/Schur doublings for the bulk; coupling to the bare d–d Coulomb cell c = q₀² across a "q^k atomic-to-nuclear turns ratio"; read U_e(E_cm) at ω = v_rel/r_turn. Claimed: zero tunable parameters, three zero-fit checks.

## 2. What the literature says (checked 2026-12-05)

Verified against the pages named:

| Claim in the proposal | Status |
|---|---|
| A Karahadian / Schenkel / Munday 2026 result | **Partly.** Karahadian, Colborne, Persaud, Schenkel, Munday, *Enhanced nuclear fusion in the sub-keV energy regime*, [arXiv:2512.06212](https://arxiv.org/abs/2512.06212), submitted **5 Dec 2025** (not 2026). Abstract: D–D fusion in Pd and Ti hydride foils, a yield plateau below 2.5 keV, enhancement "> 10¹⁸ relative to bare-nucleus rates", low absolute rates. The abstract gives **no U_e and no screening model**. Not peer-reviewed as far as I could see. |
| Ta U_e ≈ 309–313 eV | **Verified in range.** [nucl-th/0401043](https://arxiv.org/pdf/nucl-th/0401043) quotes Raiola et al. Ta fit 309 ± 12 eV; Huke et al., [arXiv:0805.4538](https://www.arxiv.org/abs/0805.4538) Table I gives Ta 322 ± 15 eV (D/M 0.9), Zr 297 ± 8, Al 190 ± 15, Pd **313 ± 2** (D/M **0.3**, implantation deliberately aborted), C 0 (no enhancement). |
| Ti 125 ± 34 eV, Ta 313 ± 58 eV | **Not verified.** Ti is not in Huke Table I; the ± values did not appear in any page I could read. |
| "Pd 300–800 eV" | **Not verified** (Huke's 350–800 eV range is for Sr, flagged there as an estimate). |
| Gas baseline 20–25 eV | **Not verified as stated.** nucl-th/0401043 gives the *calculated adiabatic limit* U_ad = 28 eV and says gas-target data **also exceed U_ad**, less strongly than metals. So the gas "baseline" is itself contested. |
| Debye-type models explain it | **Opposite.** Huke et al. state Debye–Hückel "could be clearly excluded", and attribute much of the apparent U_e to **deuteron-density dynamics / surface layers** (Ta might be ~400 eV once layers are considered). nucl-th/0401043 calls the anomalous U_e "substantially unexplained". |
| rt-TDDFT cost (50k–500k CPU-h), "underpredicts 3×–10×" | **Not verified.** No source found; treat as rhetoric. |

Consequence: the measured targets are themselves **moving and loading-dependent** (D/M 0.3 for Pd versus the proposal's PdD₀.₇; surface layers; density dynamics). A zero-parameter prediction would be compared against a number with a systematic of order its own size.

Not searched: Czerski, Kasagi–Ichimaru, Ichimaru's plasma-screening papers, recent Kasagi Pd data. Add before any real paper.

## 3. A physics check that does not depend on QOU

The enhancement form f = exp(πη U_e/E) is the small-U/E expansion. For d+d, 2πη ≈ 31.3·E_keV^(-1/2) (E in keV cm), so πη ≈ 15.7 at 1 keV. With U_e = 0.3 keV and E_cm = 1 keV that is f ≈ e^4.7 ≈ 1×10². The headline 10¹⁸ in the preprint is relative to bare-nucleus rates at the quoted energies; a few-hundred-eV U_e explains **far less** than that, and at E_cm ≲ U_e (E_lab ≲ 0.6 keV) the linear form is invalid (the barrier shift must be done properly). So the proposed check 3 ("reproduce the sub-2 keV plateau with f = exp(πηU/E)") cannot be passed or failed in the form written. (My arithmetic; not from a source. Worth re-deriving carefully.)

## 4. What exists in the corpus and what would be new

| Piece | Corpus status |
|---|---|
| Kron/Schur elimination | **Exists.** `MathlibExt/Electrical/KronSchur.lean` (`kron_schur`), `kron-groebner-elimination` block, Kron tower resistance. Tower doublings are used for networks of resistances; applying them to a 3-D lattice with matrix (not scalar) ports at frequency ω is **new**. |
| Tellegen gyrator | **Exists** as a lossless two-port on the SU_q(2) cap pairing (`suq2-kirchhoff-gyrator-right-hand-rule`). Its identification with "4d Byers–Yang currents / collective plasmon recoil" is **new and unmotivated**. |
| Seifert shell readout g = l, b₁ = 2l+1 | **Exists** for the Hopf-electron family (hydrogen-like shells): `two-component-seifert-orbital-and-spin-stats`, `electron-shells-hopf`. A **shell admittance** for a many-electron atom such as Pd [Kr]4d¹⁰, as a rational function of q₀, **does not exist**: no block defines an admittance per shell, nor an atomic-number-dependent screening (no Z = 46 dependence anywhere I grepped). This is the largest missing piece. |
| c = q₀² Coulomb cell | **Exists, Conditional** (owner ruling 2026-12-03, unsigned holonomy; no instance of `CellFibreSteps`). Nuclear-scale object. |
| Frequency / energy scale ω | **Open.** E₀ = m_e/(q(q−1)) needs the named choice U-1 (a "Reading" per the 2026-12-04 ruling); a collision frequency in eV needs it. |
| O_h block reduction, 8 doublings, laptop timings | Pure linear algebra; **new but routine**. The ≤ 4×4 claim is plausible after symmetry, unchecked. The 256³ cells need uniform lattice periodicity; a vacancy breaks it, so the Schur fixed point is an environment *model*, not an exact infinite-bulk solve. |

## 5. Hidden choices — is "zero parameters" defensible?

No, not as written. Each of these is a free choice or an unstated map:

1. **Lattice → tower map.** "a ≈ 4.02 Å mapped onto its q^k tower index": a length ratio (≈10⁵ between lattice constant and nuclear cell) is not an integer power of q₀ ≈ 1.11; any k is **selected** (k ≈ ln(10⁵)/ln q₀ ≈ 110). That is a fit-by-selection under the repo's NO FITTING rule.
2. **Turns ratio** between the atomic network and the nuclear Coulomb cell: unspecified, enters U_e directly.
3. **r_turn** (the transit radius), hence ω = v/r_turn: unspecified.
4. **Port potential drop** V_shunted from Y_cage: needs a definition of the source (current vs voltage drive, which port is driven).
5. **Per-species ports**: D (l = 0), Pd, Ti, Ta each need a rule for the d-shell channels; Ti (3d²) and Ta (5d³) are open shells with no closed-shell admittance.
6. **Loading x** (0.7 vs the 0.3 measured) and vacancy model (monovacancy chosen by hand).
7. **Energy scale** (U-1 above).
8. **Selection against data**: if choices 1–3 are tuned until Pd > Ti ordering or the 300 eV magnitude appears, the result is a fit, and (per the repo ruling) a more accurate fitted route is *worth less* than an honest derived miss.

Defensible version: "a **parameterised** admittance model with named choices (a), (b), (c), and a sensitivity table showing which ordering outcomes survive variation of them." That is a model study, not a prediction.

## 6. Preregistered pass/fail checks (written before any compute)

Pre-commitment: no number below is to be computed until the go decision, and none may be altered afterwards.

- **P0 (parameter audit, must pass first).** The calculation specifies, as a written table, how every free choice in §5 is fixed *without reference to any measured U_e*. If any is fixed by inspecting the data, the run is labelled FIT and excluded from claims.
- **P1 (gas baseline).** With the cage switched off, the model returns U_e within the *adiabatic window* [20, 28] eV (nucl-th/0401043 gives 28 eV). Fail if outside, or if the window is reached only by a choice from §5.
- **P2 (ordering).** For the sign convention fixed in P0: U_e(Ta) > U_e(Pd) > U_e(Ti) > U_e(gas) is the **tested hypothesis only if** a source for Ti is verified; with the verified data (Ta 309–322, Pd 313 ± 2 at D/M 0.3, Zr 297, Al 190, C 0) the pass condition is: C < Al < {Zr, Pd, Ta}, no single-number match required. Fail on any inversion.
- **P3 (no-leak).** Sensitivity: U_e must be stable (within the factor given by the spread of the measured values, ≈ ±15 %) under ±1 change of the tower index k. Fail otherwise (that would be the selection hiding).
- **P4 (energy dependence).** Over E_cm ∈ [0.2, 1.25] keV (lab ≤ 2.5 keV) the barrier-penetration enhancement is computed with the full Gamow integral with the shifted potential, not exp(πηU/E); compare the logarithmic *slope* only, and only against data from a published table (to be sourced). No pass criterion against the 10¹⁸ headline until the preprint's normalisation is understood.
- **Rejection rule.** Two of P1–P3 failing, or P0 failing, ends the line; the result is written up as a documented negative.

## 7. Verdict and options

**Worthwhile as a clearly labelled speculation, at small scale; not worthwhile as a "zero-parameter replication of TDDFT".** The missing many-electron shell admittance is the real research content; the Kron machinery is the easy half. The measured targets carry unresolved systematics, and the paste's central benefit claims (cost ratio, 10¹⁸ explanation, zero parameters) do not survive §§2, 3 and 5.

Options (the card carries the full frame): **A** stop; **B** proceed to a parameterised model study under P0–P4 inside `folio/speculative-open-problems/` (needs your consent for speculative content); **C** first do a 1-hour literature pass (Czerski, Kasagi–Ichimaru, Pd/Ti data) and then decide.
Recommendation (my judgement): **C**, then **B** only if P0's parameter table can be written honestly.

## 8. Not verified / not done

Ti and Ta ± values; Pd 300–800 eV; the TDDFT cost and 3–10× underprediction; peer-review status of arXiv:2512.06212; Debye-model numbers; any QOU number (none computed).
