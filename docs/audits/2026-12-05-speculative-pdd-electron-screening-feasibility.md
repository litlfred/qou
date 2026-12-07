# SPECULATIVE — feasibility of a QOU Kron/admittance calculation of d–d electron screening in PdD

**Status: speculative feasibility note. Not a derivation, not a scorecard row, no Lean, no production code.**
Written 2026-12-05 at the owner's request ("explore to see if worthwhile; would be a separate paper of speculations"). Nothing here may be cited from a proof, the scorecard, or a content block outside `folio/speculative-open-problems/`.

## 1. The proposal (as pasted, unverified)

Compute the dynamic screening energy U_e for d+d in FCC β-PdD₀.₇ (TiD₂ as contrast) as a port-impedance shift: single-atom Seifert shell admittances (g = l, b₁ = 2l+1) at q₀; an O_h block-reduced monovacancy cage (blocks ≤ 4×4); 8 hierarchical Kron/Schur doublings for the bulk; coupling to the bare d–d Coulomb cell c = q₀² across a "q^k atomic-to-nuclear turns ratio"; read U_e(E_cm) at ω = v_rel/r_turn. Claimed: zero tunable parameters, three zero-fit checks.

## 2. What the literature says (checked 2026-12-05)

Verified against the pages named:

| Claim in the proposal | Status |
|---|---|
| A Karahadian / Schenkel / Munday 2026 result | **Partly.** Karahadian, Colborne, Persaud, Schenkel, Munday, *Enhanced nuclear fusion in the sub-keV energy regime*, [arXiv:2512.06212](https://arxiv.org/abs/2512.06212), submitted **5 Dec 2025** (not 2026). Abstract: D–D fusion in Pd and Ti hydride foils, a yield plateau below 2.5 keV, enhancement "> 10¹⁸ relative to bare-nucleus rates", low absolute rates. The abstract gives **no U_e and no screening model**. **Published:** per [LBL news (2026-07-23)](https://newscenter.lbl.gov/2026/07/23/when-it-comes-to-fusion-materials-matter/) the paper appeared in *Nature Communications* on July 18 (the page gives no year; the arXiv page shows no journal reference). The LBL page reports no screening potential and says the mechanism is **not established**: electron and defect shielding is a hypothesis the authors plan to test. |
| Ta U_e ≈ 309–313 eV | **Verified in range.** [nucl-th/0401043](https://arxiv.org/pdf/nucl-th/0401043) quotes Raiola et al. Ta fit 309 ± 12 eV; Huke et al., [arXiv:0805.4538](https://www.arxiv.org/abs/0805.4538) Table I gives Ta 322 ± 15 eV (D/M 0.9), Zr 297 ± 8, Al 190 ± 15, Pd **313 ± 2** (D/M **0.3**, implantation deliberately aborted), C 0 (no enhancement). |
| Ti 125 ± 34 eV, Ta 313 ± 58 eV | **Not verified, and Ti contradicted.** The review [arXiv:0804.3886](https://arxiv.org/pdf/0804.3886) quotes **Ti U_e = 36 ± 11 eV ("normal", gas-like)**, Pd 250 ± 15 eV ("anomalous"), Ta 340 ± 24 eV (LUNA) and 322 ± 15 (earlier). The Ti 125 value was not found anywhere; the literature disagrees by 3×. |
| "Pd 300–800 eV" | **Not verified** (Huke's 350–800 eV range is for Sr, flagged there as an estimate). |
| Gas baseline 20–25 eV | **Verified in range.** Gas-target U_e = 25 ± 5 eV (cited in Huke, nucl-ex/0701065, and arXiv:0804.3886), adiabatic estimate U_ad = 2·13.6 = 27.2 eV (0804.3886); nucl-th/0401043 gives 28 eV and notes some gas data exceed it. |
| Debye-type models explain it | **Contested.** arXiv:0804.3886 applies a classical Debye length to quasi-free metal electrons and gets a generic U_e ≈ 300 eV (also 600 eV prediction vs 680 ± 60 observed for d(³He,p)), "no idea why the simple Debye model appears to work so well"; Ichimaru: d-band and H-induced s-band screening, "more efficient in Pd than in Ti", magnitude unexplained; Kasagi: correlates with deuteron density/fluidity. But Huke et al. state Debye–Hückel "could be clearly excluded", and attribute much of the apparent U_e to **deuteron-density dynamics / surface layers** (Ta might be ~400 eV once layers are considered). nucl-th/0401043 calls the anomalous U_e "substantially unexplained". |
| rt-TDDFT cost (50k–500k CPU-h), "underpredicts 3×–10×" | **Not verified.** No source found; treat as rhetoric. |

Consequence: the measured targets are themselves **moving and loading-dependent** (D/M 0.3 for Pd versus the proposal's PdD₀.₇; surface layers; density dynamics). A zero-parameter prediction would be compared against a number with a systematic of order its own size.

Literature pass (card option C), 2026-12-05: covered via reviews only (0804.3886, nucl-ex/0701065, 0805.4538, nucl-th/0401043). Primary Czerski/Kasagi/Ichimaru papers were not opened; their numbers are second-hand. arXiv:2512.06212 shows no journal reference on its arXiv page (journal publication reported by LBL, see §2); its 10^18 is vs "theoretical bare-nucleus" rates, tied to no energy.

**Consequence for any model:** a Debye-type free-electron estimate already lands near 300 eV with no d-shell physics, so reproducing ~300 eV in Pd/Ta is *not* evidence for a QOU d-shell mechanism. The discriminating data are the Ti-vs-Pd contrast (36 vs 250 eV in 0804.3886) and the density/temperature dependence.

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
- **P1 (gas baseline).** With the cage switched off, the model returns U_e within [20, 30] eV (measured 25 ± 5; adiabatic 27–28). Fail if outside, or if the window is reached only by a choice from §5.
- **P2 (ordering).** Pass condition from sourced data only: U_e(C)=0 ≈ U_e(Ti ≈ 36, gas-like) < U_e(Al ≈ 190) < {Zr ≈ 297, Pd 250–313, Ta 309–340}; the Ti-vs-Pd gap (≈ 7×) is the discriminating test, since a free-electron Debye estimate gives ≈ 300 eV for all. Fail on any inversion, or if the model gives Ti ≈ Pd.
- **P2b (beat Debye).** The model must predict something a Debye length does not: the Ti/Pd contrast or the temperature trend (Debye: U_e ∝ T^-1/2). Matching ≈ 300 eV alone passes nothing.
- **P3 (no-leak).** Sensitivity: U_e must be stable (within the factor given by the spread of the measured values, ≈ ±15 %) under ±1 change of the tower index k. Fail otherwise (that would be the selection hiding).
- **P4 (energy dependence).** Over E_cm ∈ [0.2, 1.25] keV (lab ≤ 2.5 keV) the barrier-penetration enhancement is computed with the full Gamow integral with the shifted potential, not exp(πηU/E); compare the logarithmic *slope* only, and only against data from a published table (to be sourced). No pass criterion against the 10¹⁸ headline until the preprint's normalisation is understood.
- **Rejection rule.** Two of P1–P3 failing, or P0 failing, ends the line; the result is written up as a documented negative.

## 7. Verdict and options

**Worthwhile as a clearly labelled speculation, at small scale; not worthwhile as a "zero-parameter replication of TDDFT".** The missing many-electron shell admittance is the real research content; the Kron machinery is the easy half. The measured targets carry unresolved systematics, and the paste's central benefit claims (cost ratio, 10¹⁸ explanation, zero parameters) do not survive §§2, 3 and 5.

Options (the card carries the full frame): **A** stop; **B** proceed to a parameterised model study under P0–P4 inside `folio/speculative-open-problems/` (needs your consent for speculative content); **C** first do a 1-hour literature pass (Czerski, Kasagi–Ichimaru, Pd/Ti data) and then decide.
Outcome: option C was taken; the P0 table (§7a) first stopped at row 1, then §7b found row 1 Conditionally sourced; it now stops at row 2 (turns ratio).

## 7a. P0 parameter table (no compute) — result: STOPS at row 1, documented negative

Rule applied (owner, 2026-12-05: "worthwhile only if no fitting"; coordinator: stop at the first choice with no corpus source). Corpus search: `folio/quantum-observable-universe` markdown/Lean for Bohr radius, atomic length, lattice constant, Z-dependence, Pd/palladium, screening, plus `FccContinuumPressureRadius` and the shell-readout blocks.

| # | Free choice | Corpus source that fixes it without reference to U_e data | Verdict |
|---|---|---|---|
| 1 | Map from the lattice constant (a ≈ 4.02 Å) and the d–d approach length to a tower index k / length in the q-cell | **None found.** The FCC structure in the corpus (`FccContinuumPressureRadius`, `fccNN`: 12 nearest neighbours) is a *nuclear-cell* lattice with the ball anchor in units of the cell; no block maps an atomic length (Bohr radius, Å) onto a power of q₀. `fine-structure-observation` and the shell blocks give shell *numbers*, not an atomic length scale, and α_em remains Conditional. | **UNSOURCED, stop** |
| 2–8 | Turns ratio; r_turn / ω; port definition; per-species d-shell admittance (Pd, Ti, Ta); loading x; vacancy model; energy scale (U-1) | Not evaluated, per the stop rule. Already known unsourced: no many-electron admittance and no Z-dependence in the corpus (§4); E₀ scale awaits the U-1 Reading. | not reached |

**Conclusion.** The calculation cannot currently be written without a length-scale input that the corpus does not supply. Any value of that input would be chosen with a target U_e in view, i.e. a fit under the NO-FITTING rule. Documented negative: **scope-(a)** (this construction as specified, with the corpus as it stands, has no fit-free length map); not a structural exclusion. What would reopen it: a corpus derivation of an atomic length scale (e.g. Bohr radius / a₀ from q₀ and the electron shell data) that does not use U_e or any screening measurement. (Superseded by §7b: row 1 is Conditionally sourced via a₀ = ƛ_e/α_EM; the line is open at row 2.)

## 7b. Follow-up (card option A, 2026-12-05): is row 1 really unsourced?

**Revised verdict: row 1 is CONDITIONALLY sourced; I was wrong to call it unsourced.** What I missed in §7a: the corpus does not need a "lattice → q^k" map at all, because the atomic length scale is a standard identity plus rows the corpus already carries.

- **Identity (textbook, not QOU):** a₀ = ƛ_e / α_EM, where ƛ_e = ħ/(m_e c) is the electron reduced Compton length. So a₀ is the CAL-1 length unit divided by α_EM. Equivalently the Rydberg energy is ½α²m_ec² (no new parameter).
- **Corpus rows for α_EM:** `ACCURACY.md` carries α_EM⁻¹ = 137.035999174 (Form C, −0.024 ppb, −0.16σ) and Rydberg 13.605693124 eV (+0.043 ppb), both marked **Conditional** on `conj:alpha-em-two-loop-bloch-schwinger` (Lean class `QOU.Archimedean.AlphaEmFormCConditionalContent.FormCPinned`, no instance). Form B (Schwinger) is −0.365 ppb, Conditional. So a₀ is available as *Conditional-derived*, not Derived.
- **Nuclear length:** from m_π (CAL-3), ƛ_π = ħ/(m_π c); no tower index is needed because the atomic-to-nuclear ratio is then ƛ_e/(α ƛ_π) = m_π/(α m_e), built only from CAL-1, CAL-3 and the Conditional α.
- **The lattice constant** (Pd a ≈ 4.02 Å, Ti hcp) is *problem data* (the geometry being asked about), not a QOU quantity and not a screening datum. It must be declared as an input and cannot be tuned. Loading x and the vacancy model are likewise problem definition, fixed before any run.

What this does **not** do:
1. The Conditional status propagates: any result inherits `conj:alpha-em-two-loop-bloch-schwinger`. Per the standing rule it may appear only as a Conditional row, never Derived, and only if a compiled Lean conjecture class exists (it does for α_EM).
2. It removes only "unsourced length map". The turns ratio, r_turn and ω, the port definition, the per-species shell admittance (§4) and the energy scale (U-1) remain unsourced in this table; the first of them (turns ratio) is the next row to test.
3. The §6 conclusion must be read as: the line is **not closed**; P0 now stops at row 2, not row 1. Nothing was computed.

Lean-first note: the identity a₀α = ƛ_e is trivial algebra and needs no new Lean; any real claim would be a statement about the Conditional α row, which is already formalised.

## 7c. Rows 2-8 of the P0 table (coordinator go-ahead 2026-12-05; doc only, no U_e looked at)

Corpus search for `turns ratio`, `transformer`, atomic-to-nuclear coupling in `folio/quantum-observable-universe` returned **no hits**. `electron-shells-hopf` puts the nucleus and its electrons in **one** braid word (nucleus ⊕ Z electrons, each electron σ₀σ₁σ₀), coupled through the electron–nucleus generators and their transfer matrix T_γe, not through a two-network transformer.

| # | Choice | Source without reference to U_e | Verdict |
|---|---|---|---|
| 2 | Turns ratio between atomic network and the d–d cell | **None.** The corpus has no two-network coupling object. | **UNSOURCED, stop as specified** |
| 2′ | Replacement: no turns ratio, one network in which electron-cloud edges attach to the d–d cell | Needs a rule for the edge weights of the electron cloud, which is row 5 | reduces to row 5 |
| 3 | r_turn and ω | **Textbook, parameter-free:** classical Coulomb turning point r_t = e²/(4πε₀E_cm) and v from E_cm and the reduced mass. E_cm is the scan variable, not a tuned quantity. | sourced (not QOU) |
| 3′ | Map from the physical ω to the network's own frequency unit (the gyrator ω₀² = 1/(γ²C₁C₂) etc.) | **None.** Capacitances and inductances have no assigned physical value; this is the same open choice as E₀ (U-1). | UNSOURCED |
| 4 | Port potential drop from Y_cage | Definition only; a drive convention (current-driven at the d–d port, reading the voltage drop) can be fixed from Kron/Schur algebra before any data. | definable, needs your sign-off as a named choice |
| 5 | Pd, Ti, Ta shell admittance | **Partial.** T_total, the Z-electron tensor product, and the sub-shell capacities exist. The readout T_total → admittance is new; shell energies inherit the open 1/n² ladder; Aufbau for open shells is open (§4, 2026-12-05 discussion). | UNSOURCED readout |
| 6 | Loading x, vacancy model, lattice constant | Problem data, declared inputs (a₀ from §7b). Must be fixed before any run. | sourced as input |
| 7 | Per-species d-shell rule | Same as row 5. | UNSOURCED |
| 8 | Energy scale (U-1) | Owner ruled 2026-12-04: U-1 W_e = q(q−1) is a named **Reading**, no numbers change. Using it makes any output Reading-conditional. | sourced as a Reading only |

**Status.** By the stop rule P0 stops at **row 2** (turns ratio). Rows 2′, 3′, 5, 7 are new named definitions rather than corpus facts: they can be written down before data, but nothing in the corpus *forces* them, so a different defensible choice gives a different answer. That is the honest content of "no fitting": the result is a **map from definitional choices to U_e**, not a prediction. Rows 3, 4, 6, 8 are fine. The first hard blocker is therefore the admittance readout (row 5) together with the frequency unit (row 3′); both would need to be fixed by a corpus argument, not by looking at Ti-versus-Pd.

## 7d. Drafting the admittance readout from T_total (owner "go", 2026-12-05; written before any U_e)

**Candidate definition (the only parameter-free one I can write).** Read the electron–nucleus transfer matrix as a two-port chain (ABCD) matrix T = ((A, B), (C, D)) with det T = −1 and tr T = q − q⁻¹ (`shell-eigenvalue-properties`). The textbook chain-to-admittance conversion gives Y₁₁ = D/B, Y₁₂ = −det T / B = 1/B, Y₂₁ = −1/B, Y₂₂ = A/B. For a closed d-shell of Z′ identical stages one would use the cascade T^Z′.

**Why this does not yield what the proposal needs** (scope-(a): this definition, with the corpus as it stands):

1. **Cascade ≠ tensor product.** The corpus's many-electron object is the **tensor product** ⊗ₑ T_γe, whose eigenvalues are products λ±^(1)λ±^(2)…; a circuit cascade is the **matrix product** T^Z′, with eigenvalues λ±^Z′. These are different objects with different spectra, and nothing in the corpus says which one an admittance should use. Choosing between them is a free choice, fixable only by an argument not yet in the corpus.
2. **No frequency.** T_γe depends on q only. A Y built from it is a static number matrix; there is no ω in it. The proposal's content (collective d-band lag, Tellegen gyrator recoil, sub-2 keV slope, ω = v/r_turn) is dynamic, so a static Y cannot carry it. The corpus's only frequency-bearing object is the gyrator two-port with capacitive termination (`suq2-kirchhoff-gyrator-right-hand-rule`), whose C, C₁, C₂ have no assigned physical values (row 3′).
3. **Matrix entries are not in the cited block.** The block gives trace, determinant and eigenvalues; the entries (A, B, C, D) were not located in what I read, so even the static Y₁₂ = 1/B is not evaluated here.
4. **Open-shell and 1/n² issues** (§4) are untouched: Ti 3d², Ta 5d³ need Aufbau, and the shell ladder is not Rydberg.

**Result.** A fit-free, frequency-dependent shell admittance **cannot be defined from the current corpus**. Writing one would require new content, specifically (a) a rule linking the tensor-product spectrum to a port response and (b) a physical value for the network's C and L, i.e. U-1. Both are research problems in themselves, not bookkeeping. Under the NO-FITTING rule the PdD line therefore stops here, as a documented scope-(a) negative at rows 3′ and 5.

What would reopen it: a corpus result giving a frequency-dependent response from T_total with the energy scale fixed by U-1 or its replacement. No such result is known; a literature pass on q-deformed atomic models would be the first step, and nothing speculative has been added to `folio/`.

## 8. Not verified / not done

Ti 125 ± 34 and Ta ± 58 (Ti contradicted by 36 ± 11); Pd 300–800 eV; the TDDFT cost and 3–10× underprediction; the exact Nature Communications citation (volume/DOI not seen); Debye-model numbers; any QOU number (none computed).
