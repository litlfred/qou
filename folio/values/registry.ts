/**
 * Witnessed-value registry — single source of truth for numerical
 * values quoted in paper prose.
 *
 * Author guidance lives in `.claude/skills/local/witnessed-values.md`.
 *
 * Each registry entry maps a short, stable `name` (e.g. `q_0`,
 * `m_n_MeV`) to the canonical witness JSON file and the dotted path
 * within it that holds the current value.  Markdown content cites
 * the entry via the `:val[name]` directive (see render-latex.ts);
 * the build pipeline substitutes the live witness value at render
 * time, so the paper cannot drift away from its computations.
 *
 * Adding a new entry:
 *   1. Identify the canonical witness JSON the value should track
 *      (look in `computations/*.witness.json`).
 *   2. Pick a stable, snake-case name (mirror the symbol when
 *      possible — `q_0`, `m_n_MeV`, `inv_alpha`).
 *   3. Set `defaultPrecision` no larger than the underlying witness
 *      precision (`dps` for PrecisionScalar, count of significant
 *      digits otherwise).  Authors can request fewer digits per
 *      occurrence via `:val[name]{precision=N}`.
 *   4. `units` is rendered after the number as plain text (e.g.
 *      `MeV`, `\\text{MeV}`).  Use `null` for dimensionless values.
 *   5. If the canonical witness is not yet identified, set
 *      `needsReview: true` and provide a placeholder `witnessFile`
 *      pointing at the closest existing witness.  The codemod skips
 *      such entries and the validator emits a warning (not an error).
 *
 * All paths are repo-root relative.
 *
 * @module folio/values/registry
 */

/** Default rendering format for a witnessed value occurrence. */
export type WitnessedValueFormat = "decimal" | "scientific" | "measured";

/** A single registered witnessed value. */
export interface WitnessedValueEntry {
  /** Short stable identifier — used in `:val[name]`. snake_case. */
  readonly name: string;
  /** Human-readable description of what the value represents. */
  readonly description: string;
  /** Canonical TeX symbol — used in commentary, not for rendering. */
  readonly symbol: string;
  /** Repo-root-relative path to the canonical witness JSON. */
  readonly witnessFile: string;
  /**
   * Dotted JSON path inside the witness file.  Each segment is a
   * literal key; numeric segments index arrays.  Example:
   * `derived_50_digit.q` or `result.0.B_MeV`.
   */
  readonly witnessPath: string;
  /**
   * Default number of significant decimal digits to render when no
   * `precision=` attribute is supplied on the directive.  Must not
   * exceed the underlying witness precision.
   */
  readonly defaultPrecision: number;
  /**
   * Units rendered immediately after the number, separated by a
   * non-breaking space.  Plain text — no math delimiters.  Example:
   * `MeV`, `fm`, `s^{-1}`.  `null` for dimensionless values.
   */
  readonly units: string | null;
  /**
   * Optional sibling registry entry holding the symmetric uncertainty
   * (one-sigma).  Rendered as `value ± err units` when the directive
   * carries `format=measured`.
   */
  readonly errorEntry?: string;
  /**
   * Default rendering format when the directive does not specify one.
   * Defaults to "decimal".
   */
  readonly format?: WitnessedValueFormat;
  /**
   * If true, this entry is a name reservation only — its
   * `witnessFile`/`witnessPath` have not been confirmed by the repo
   * owner.  The codemod skips entries with `needsReview: true`, and
   * the validator downgrades resolution failures from error to
   * warning.  Resolve by verifying the canonical witness and
   * removing the flag.
   */
  readonly needsReview?: boolean;
}

/**
 * Authoritative registry.  Keys mirror `entry.name` for fast lookup
 * by the renderer; `Object.freeze` keeps the table immutable at
 * runtime so accidental mutation in hot reload cannot corrupt the
 * source of truth.
 *
 * Entries are grouped by witness file for auditability — every
 * entry whose `witnessFile` points at the same JSON tracks a
 * coherent computation, so a single witness update propagates
 * atomically to every value in its group.
 */
export const WITNESSED_VALUES: Readonly<Record<string, WitnessedValueEntry>> =
  Object.freeze({
    // ── q-pinning (50-digit, mpmath) ────────────────────────────
    // The most-cited witness in the paper.  Every value below is
    // backed by the same JSON file and was derived from Vol(4_1)
    // and CODATA m_μ/m_e in a single mpmath run.

    q_0: Object.freeze({
      name: "q_0",
      description:
        "Aether deformation parameter, derived from Vol(4_1) and CODATA m_μ/m_e.",
      symbol: "q_0",
      witnessFile:
        "computations/q-pinning-50-digit.witness.json",
      witnessPath: "derived_50_digit.q",
      defaultPrecision: 4,
      units: null,
    }),

    q_inv: Object.freeze({
      name: "q_inv",
      description: "Reciprocal aether deformation parameter q_0^{-1}.",
      symbol: "q_0^{-1}",
      witnessFile:
        "computations/q-pinning-50-digit.witness.json",
      witnessPath: "derived_50_digit.q_inv",
      defaultPrecision: 4,
      units: null,
    }),

    // ── CO bond-order active-set probe (orthogonal-channel binding) ──
    sigma_channel_eV: Object.freeze({
      name: "sigma_channel_eV",
      description:
        "Binding of one orthogonal covalent channel (the bound σ pair) " +
        "of CO, from the bond-order active-set probe.",
      symbol: "b_\\sigma",
      witnessFile:
        "computations/co-bond-order-active-set.witness.json",
      witnessPath: "data.sigma_channel_eV",
      defaultPrecision: 4,
      units: "eV",
    }),

    observed_D0_CO_eV: Object.freeze({
      name: "observed_D0_CO_eV",
      description:
        "Observed CO bond dissociation energy D_0(CO) — experimental " +
        "reference for the bond-order active-set probe.",
      symbol: "D_0(\\mathrm{CO})",
      witnessFile:
        "computations/co-bond-order-active-set.witness.json",
      witnessPath: "data.observed_D0_CO_eV",
      defaultPrecision: 4,
      units: "eV",
    }),

    // ── Molecular experimental comparison refs (organic-chem WS-B B1) ──
    d0_co2_double_ev: Object.freeze({
      name: "d0_co2_double_ev",
      description:
        "Observed CO₂ C=O double-bond comparison energy (per-bond reference).",
      symbol: "D_0(\\mathrm{CO_2})",
      witnessFile:
        "computations/molecular-experimental-refs.witness.json",
      witnessPath: "data.d0_co2_double_ev",
      defaultPrecision: 3,
      units: "eV",
    }),

    d0_h2_ev: Object.freeze({
      name: "d0_h2_ev",
      description:
        "Observed H₂ bond dissociation energy D_0(H₂) — experimental reference.",
      symbol: "D_0(\\mathrm{H_2})",
      witnessFile:
        "computations/molecular-experimental-refs.witness.json",
      witnessPath: "data.d0_h2_ev",
      defaultPrecision: 4,
      units: "eV",
    }),

    d0_cc_ev: Object.freeze({
      name: "d0_cc_ev",
      description:
        "Observed C–C single-bond dissociation energy — experimental reference.",
      symbol: "D_0(\\mathrm{C\\text{-}C})",
      witnessFile:
        "computations/molecular-experimental-refs.witness.json",
      witnessPath: "data.d0_cc_ev",
      defaultPrecision: 3,
      units: "eV",
    }),

    bond_len_benzene_ang: Object.freeze({
      name: "bond_len_benzene_ang",
      description: "Observed benzene aromatic C–C bond length.",
      symbol: "r_{\\mathrm{C-C}}^{\\mathrm{benzene}}",
      witnessFile:
        "computations/molecular-experimental-refs.witness.json",
      witnessPath: "data.bond_len_benzene_ang",
      defaultPrecision: 3,
      units: "Å",
    }),

    bond_len_cc_single_ang: Object.freeze({
      name: "bond_len_cc_single_ang",
      description: "C–C single-bond length reference.",
      symbol: "r_{\\mathrm{C-C}}^{\\mathrm{single}}",
      witnessFile:
        "computations/molecular-experimental-refs.witness.json",
      witnessPath: "data.bond_len_cc_single_ang",
      defaultPrecision: 3,
      units: "Å",
    }),

    bond_len_cc_double_ang: Object.freeze({
      name: "bond_len_cc_double_ang",
      description: "C=C double-bond length reference.",
      symbol: "r_{\\mathrm{C=C}}^{\\mathrm{double}}",
      witnessFile:
        "computations/molecular-experimental-refs.witness.json",
      witnessPath: "data.bond_len_cc_double_ang",
      defaultPrecision: 3,
      units: "Å",
    }),

    benzene_resonance_kcal: Object.freeze({
      name: "benzene_resonance_kcal",
      description: "Observed benzene resonance (delocalization) energy.",
      symbol: "E_{\\mathrm{res}}^{\\mathrm{benzene}}",
      witnessFile:
        "computations/molecular-experimental-refs.witness.json",
      witnessPath: "data.benzene_resonance_kcal",
      defaultPrecision: 2,
      units: "kcal/mol",
    }),

    // ── Predicted bond angles (braid-weight VSEPR master table) ────────
    predicted_ch4_deg: Object.freeze({
      name: "predicted_ch4_deg",
      description: "Predicted CH₄ H–C–H angle (braid-weight VSEPR, no fit).",
      symbol: "\\theta_{\\mathrm{CH_4}}",
      witnessFile:
        "computations/molecular-angle-master-table.witness.json",
      witnessPath: "data.table.CH4.predicted_deg",
      defaultPrecision: 5,
      units: "deg",
    }),
    predicted_nh3_deg: Object.freeze({
      name: "predicted_nh3_deg",
      description: "Predicted NH₃ H–N–H angle (braid-weight VSEPR, no fit).",
      symbol: "\\theta_{\\mathrm{NH_3}}",
      witnessFile:
        "computations/molecular-angle-master-table.witness.json",
      witnessPath: "data.table.NH3.predicted_deg",
      defaultPrecision: 5,
      units: "deg",
    }),
    predicted_h2o_deg: Object.freeze({
      name: "predicted_h2o_deg",
      description: "Predicted H₂O H–O–H angle (braid-weight VSEPR, no fit).",
      symbol: "\\theta_{\\mathrm{H_2O}}",
      witnessFile:
        "computations/molecular-angle-master-table.witness.json",
      witnessPath: "data.table.H2O.predicted_deg",
      defaultPrecision: 5,
      units: "deg",
    }),
    predicted_c2h4_deg: Object.freeze({
      name: "predicted_c2h4_deg",
      description: "Predicted C₂H₄ H–C–H angle (braid-weight VSEPR, no fit).",
      symbol: "\\theta_{\\mathrm{C_2H_4}}",
      witnessFile:
        "computations/molecular-angle-master-table.witness.json",
      witnessPath: "data.table.C2H4.predicted_deg",
      defaultPrecision: 5,
      units: "deg",
    }),
    predicted_co2_deg: Object.freeze({
      name: "predicted_co2_deg",
      description: "Predicted CO₂ O–C–O angle (linear, braid-weight VSEPR).",
      symbol: "\\theta_{\\mathrm{CO_2}}",
      witnessFile:
        "computations/molecular-angle-master-table.witness.json",
      witnessPath: "data.table.CO2.predicted_deg",
      defaultPrecision: 5,
      units: "deg",
    }),
    predicted_h2s_deg: Object.freeze({
      name: "predicted_h2s_deg",
      description:
        "Predicted H₂S H–S–H angle (pure-p base, braid-weight VSEPR).",
      symbol: "\\theta_{\\mathrm{H_2S}}",
      witnessFile:
        "computations/molecular-angle-master-table.witness.json",
      witnessPath: "data.table.H2S.predicted_deg",
      defaultPrecision: 5,
      units: "deg",
    }),

    // ── Bring trefoil + cinquefoil channel (H₂S 1/√5 geometry) ─────────
    bring_g_trefoil: Object.freeze({
      name: "bring_g_trefoil",
      description:
        "Seifert genus of the trefoil T_{2,3} (the chiral channel) in Σ₄.",
      symbol: "g(T_{2,3})",
      witnessFile:
        "computations/bring-trefoil-cinquefoil-channel.witness.json",
      witnessPath: "data.g_trefoil_chiral_channel",
      defaultPrecision: 0,
      units: null,
    }),
    bring_g_cinquefoil: Object.freeze({
      name: "bring_g_cinquefoil",
      description:
        "Seifert genus of the cinquefoil T_{2,5} (the ζ₅ carrier) in Σ₄.",
      symbol: "g(T_{2,5})",
      witnessFile:
        "computations/bring-trefoil-cinquefoil-channel.witness.json",
      witnessPath: "data.g_cinquefoil_zeta5",
      defaultPrecision: 0,
      units: null,
    }),
    bring_sigma4_genus: Object.freeze({
      name: "bring_sigma4_genus",
      description: "Genus of Bring's Seifert fibre Σ₄ (both knots embed: ≤ 4).",
      symbol: "g(\\Sigma_4)",
      witnessFile:
        "computations/bring-trefoil-cinquefoil-channel.witness.json",
      witnessPath: "data.brings_genus_sigma4",
      defaultPrecision: 0,
      units: null,
    }),
    bring_gauss_sum_sqrt5: Object.freeze({
      name: "bring_gauss_sum_sqrt5",
      description:
        "Quadratic Gauss sum over the cinquefoil's ℤ₅-orbit, g = Σ ζ₅^{k²} = √5.",
      symbol: "\\textstyle\\sum_k \\zeta_5^{k^2}",
      witnessFile:
        "computations/bring-trefoil-cinquefoil-channel.witness.json",
      witnessPath: "data.gauss_sum",
      defaultPrecision: 5,
      units: null,
    }),
    bring_inv_sqrt5: Object.freeze({
      name: "bring_inv_sqrt5",
      description:
        "The Bring constant 1/√5 — leading chiral coefficient of the H₂S residual.",
      symbol: "1/\\sqrt5",
      witnessFile:
        "computations/bring-trefoil-cinquefoil-channel.witness.json",
      witnessPath: "data.inv_sqrt5_bring",
      defaultPrecision: 5,
      units: null,
    }),

    // ── Hydrogen-bond cohesion / phase transitions (q-PV=nRT temperature) ──
    hbond_h_squared: Object.freeze({
      name: "hbond_h_squared",
      description:
        "h² = (q₀−q₀⁻¹)² — the predicted H-bond/covalent energy ratio (~0.044).",
      symbol: "h^2",
      witnessFile:
        "computations/hbond-categorical-action.witness.json",
      witnessPath: "data.h_squared_hbond_ratio",
      defaultPrecision: 4,
      units: null,
    }),
    hbond_h2o_L_pred: Object.freeze({
      name: "hbond_h2o_L_pred",
      description:
        "Predicted H₂O latent heat = 2·h²·E_OH (no fit), kJ/mol.",
      symbol: "L_{\\mathrm{H_2O}}^{\\mathrm{pred}}",
      witnessFile:
        "computations/hbond-categorical-action.witness.json",
      witnessPath: "data.H2O_L_pred_kJmol",
      defaultPrecision: 1,
      units: "kJ/mol",
    }),
    hbond_h2o_err_pct: Object.freeze({
      name: "hbond_h2o_err_pct",
      description:
        "H₂O latent-heat prediction error vs measured 40.66 kJ/mol (no fit), %.",
      symbol: "\\varepsilon_{\\mathrm{H_2O}}",
      witnessFile:
        "computations/hbond-categorical-action.witness.json",
      witnessPath: "data.H2O_err_pct",
      defaultPrecision: 1,
      units: "%",
    }),

    // ── Hopf symmetric block e₊ (the retained cosh CARRIER; NOT van der Waals —
    //    vdW is the bar-odd residual, prop:vdw-pskew-isolation; operator-selection SDP) ──
    vdw_sigma1sq_pct_symmetric: Object.freeze({
      name: "vdw_sigma1sq_pct_symmetric",
      description:
        "Symmetric-block fraction q²/(q²+q⁻²) of the Hopf link σ₁² (~60/40, carrier-dominated).",
      symbol: "q^2/(q^2+q^{-2})",
      witnessFile:
        "computations/hbond-vdw-sdp.witness.json",
      witnessPath: "data.sigma1sq_pct_symmetric",
      defaultPrecision: 1,
      units: "%",
    }),
    vdw_e_plus_qdim: Object.freeze({
      name: "vdw_e_plus_qdim",
      description:
        "Markov q-dimension of the symmetric block e₊ (the retained Hopf cosh carrier; NOT van der Waals — vdW is the bar-odd residual, prop:vdw-pskew-isolation).",
      symbol: "\\mathrm{tr}_M(e_+)",
      witnessFile:
        "computations/hbond-vdw-sdp.witness.json",
      witnessPath: "data.tr_M_e_plus_symmetric",
      defaultPrecision: 3,
      units: null,
    }),

    vdw_cosh_2lambda: Object.freeze({
      name: "vdw_cosh_2lambda",
      description:
        "cosh(2λ)=(q²+q⁻²)/2 — the retained bar-even carrier of the Hopf link.",
      symbol: "\cosh 2\lambda",
      witnessFile:
        "computations/vdw-pskew-sinh-probe.witness.json",
      witnessPath: "data.cosh_2lambda",
      defaultPrecision: 5,
      units: null,
    }),
    vdw_bar_odd_residual: Object.freeze({
      name: "vdw_bar_odd_residual",
      description:
        "The van der Waals bar-odd residual sinh(2λ)·(e₊−e₋) (P_skew channel, exact).",
      symbol: "\sinh(2\lambda)(e_+-e_-)",
      witnessFile:
        "computations/vdw-pskew-sinh-probe.witness.json",
      witnessPath: "data.vdw_bar_odd_residual",
      defaultPrecision: 5,
      units: null,
    }),

    H_A: Object.freeze({
      name: "H_A",
      description: "Planck constant ℏ_q = q - q^{-1} at the aether.",
      symbol: "H_A",
      witnessFile:
        "computations/q-pinning-50-digit.witness.json",
      witnessPath: "derived_50_digit.H_A",
      defaultPrecision: 4,
      units: null,
    }),

    hbar_q: Object.freeze({
      name: "hbar_q",
      description: "Categorical Planck constant ℏ_q = (q-1)/q.",
      symbol: "\\hbar_q",
      witnessFile:
        "computations/q-pinning-50-digit.witness.json",
      witnessPath: "derived_50_digit.hbar_q",
      defaultPrecision: 4,
      units: null,
    }),

    hbar_q_sq: Object.freeze({
      name: "hbar_q_sq",
      description: "Squared Planck constant ℏ_q^2 — denominator of ξ(q).",
      symbol: "\\hbar_q^{2}",
      witnessFile:
        "computations/q-pinning-50-digit.witness.json",
      witnessPath: "derived_50_digit.hbar_q_sq",
      defaultPrecision: 4,
      units: null,
    }),

    two_q: Object.freeze({
      name: "two_q",
      description: "Quantum integer [2]_q = q + q^{-1}.",
      symbol: "[2]_q",
      witnessFile:
        "computations/q-pinning-50-digit.witness.json",
      witnessPath: "derived_50_digit.two_q",
      defaultPrecision: 4,
      units: null,
    }),

    qint_3: Object.freeze({
      name: "qint_3",
      description: "Quantum integer [3]_q.",
      symbol: "[3]_q",
      witnessFile:
        "computations/q-pinning-50-digit.witness.json",
      witnessPath: "quantum_integers.[3]_q",
      defaultPrecision: 4,
      units: null,
    }),

    qint_4: Object.freeze({
      name: "qint_4",
      description: "Quantum integer [4]_q.",
      symbol: "[4]_q",
      witnessFile:
        "computations/q-pinning-50-digit.witness.json",
      witnessPath: "quantum_integers.[4]_q",
      defaultPrecision: 4,
      units: null,
    }),

    qint_5: Object.freeze({
      name: "qint_5",
      description: "Quantum integer [5]_q.",
      symbol: "[5]_q",
      witnessFile:
        "computations/q-pinning-50-digit.witness.json",
      witnessPath: "quantum_integers.[5]_q",
      defaultPrecision: 4,
      units: null,
    }),

    z_markov: Object.freeze({
      name: "z_markov",
      description: "Markov parameter z = 1/(q^{1/2} + q^{-1/2}).",
      symbol: "z",
      witnessFile:
        "computations/q-pinning-50-digit.witness.json",
      witnessPath: "derived_50_digit.z_markov",
      defaultPrecision: 4,
      units: null,
    }),

    s_skein: Object.freeze({
      name: "s_skein",
      description: "Skein normalisation s = z · (q - q^{-1}).",
      symbol: "s",
      witnessFile:
        "computations/q-pinning-50-digit.witness.json",
      witnessPath: "derived_50_digit.s_skein",
      defaultPrecision: 4,
      units: null,
    }),

    codata_rel_unc: Object.freeze({
      name: "codata_rel_unc",
      description:
        "CODATA relative uncertainty on m_p/m_e — bounds physical anchoring " +
        "of q_0. Said m_μ/m_e until 2026-08-21, but the witness field this " +
        "reads is proton-derived (anchor: m_p/m_e, limited_by: CODATA " +
        "m_p/m_e); the muon figure is a separate field, " +
        "muon_cross_check_relative_uncertainty, ~1470x looser.",
      symbol: "\\sigma(q_0)/q_0",
      witnessFile:
        "computations/q-pinning-50-digit.witness.json",
      witnessPath: "physical_anchoring_bound.codata_relative_uncertainty",
      defaultPrecision: 3,
      units: null,
      format: "scientific",
    }),

    Vol_4_1: Object.freeze({
      name: "Vol_4_1",
      description: "Hyperbolic volume of the figure-eight knot 4_1.",
      symbol: "\\mathrm{Vol}(4_1)",
      witnessFile:
        "computations/q-pinning-50-digit.witness.json",
      // The witness JSON exposes the 50-digit value as a string under
      // `..._str`, with a parallel f64 mirror at `..._float`.  We
      // dereference the string field to preserve full precision.
      witnessPath: "calibration_inputs.Vol_4_1_str",
      defaultPrecision: 6,
      units: null,
    }),

    m_mu_over_e: Object.freeze({
      name: "m_mu_over_e",
      description: "CODATA muon-electron mass ratio (calibration input).",
      symbol: "m_\\mu/m_e",
      witnessFile:
        "computations/q-pinning-50-digit.witness.json",
      witnessPath: "calibration_inputs.m_mu_over_e_str",
      defaultPrecision: 7,
      units: null,
    }),

    // ── Binding energies (canonical mass tables) ────────────────
    // Verified against the canonical-mass-table and 4He pipelines.

    B_4He_AME_MeV: Object.freeze({
      name: "B_4He_AME_MeV",
      description: "AME experimental binding energy of 4He (helium-4).",
      symbol: "B_{\\mathrm{AME}}({}^4\\mathrm{He})",
      // Re-pointed 2026-08-19 at the AME source of record.
      //
      // This used to read `B_AME_MeV` out of
      // `4he-binding-full-pipeline.witness.json` — a producerless artifact whose
      // own run is recorded as a FAILURE in the commit that added it (e52487a2,
      // 2026-04-20: "blows up to 1.98M MeV ... doesn't extend to 4He without a
      // Kähler lift"; `err_pct: 52959.6`). It pinned that run's experimental
      // by-product field, and the value was WRONG: 28.295674 against AME2020's
      // 28.2956624, i.e. 11.6 eV high where AME's own uncertainty on B is 0.8 eV.
      // The rendered paper therefore printed a different last digit than every
      // compute consumer, which all read `B_he4_MeV` from the AME witness.
      //
      // That witness is now producer-backed (`ame_2020_binding_energies.py`
      // reads the vendored AME2020 table) rather than hand-entered, so this pin
      // tracks the publication instead of a typed literal.
      witnessFile:
        "computations/ame-2020-binding-energies.witness.json",
      witnessPath: "data.B_he4_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),

    // Addressed by NUCLIDE, not by position (bean `qou-xwet`).
    //
    // This pin used to read `data.rows.2.B_AME_MeV`, guarded only by a comment
    // asking nobody to reorder DEFAULT_ATOMS. Reordering was never the risk:
    // `low_isotope_mass_table.py` drove the producer with a restricted
    // `--atoms` set, and because the output filename is fixed, the canonical
    // witness was overwritten by a five-row table. Every index shifted without
    // anything being reordered, and from 2026-06-22 to 2026-08-15 `rows.2` was
    // ³He — so this entry returned 7.71804132 MeV, 3.47× the deuteron's, under
    // the description below. Nothing caught it; it was restored by a second
    // clobber rather than by a fix.
    //
    // `rows_by_nuclide` is keyed by the `--atoms` label, so a missing row is a
    // missing key and fails loudly. Both halves of the guard are now real: the
    // producer refuses to write a partial canonical table, and
    // `registry_witness_pin_validator.py` checks that any surviving positional
    // pin still addresses the nuclide its name claims.
    B_2H_AME_MeV: Object.freeze({
      name: "B_2H_AME_MeV",
      description: "AME experimental binding energy of deuterium (2H).",
      symbol: "B_{\\mathrm{AME}}(\\mathrm{D})",
      witnessFile:
        "computations/canonical-mass-table-extended.witness.json",
      witnessPath: "data.rows_by_nuclide.D.B_AME_MeV",
      defaultPrecision: 5,
      units: "MeV",
    }),

    // ── Pending entries (needsReview) ───────────────────────────
    // Reserved names whose canonical witness has not been confirmed
    // by the repo owner.  Codemod skips these; validator emits a
    // warning if they appear in `.md` content.
    //
    // Resolve by:
    //   1. Identifying the canonical witness file + dotted path
    //   2. Verifying the value matches paper prose
    //   3. Removing the `needsReview: true` flag
    //
    // The placeholder `witnessFile`/`witnessPath` point at the
    // closest existing witness so resolution does not crash; do not
    // rely on the placeholder values.

    m_p_MeV: Object.freeze({
      name: "m_p_MeV",
      description:
        "Proton rest mass in MeV/c^2.  CODATA 2022 value " +
        "938.27208943 MeV, re-exported from codata_constants.py " +
        "via the codata-masses witness.",
      symbol: "m_p",
      witnessFile:
        "computations/codata-masses.witness.json",
      witnessPath: "data.m_p_MeV",
      defaultPrecision: 11,
      units: "MeV",
    }),

    m_n_MeV: Object.freeze({
      name: "m_n_MeV",
      description:
        "Neutron rest mass in MeV/c^2.  AME-2020-derived " +
        "(m_p + m_e + Q_beta) value 939.56542179 MeV, re-exported from " +
        "codata_constants.py via the codata-masses witness.",
      symbol: "m_n",
      witnessFile:
        "computations/codata-masses.witness.json",
      witnessPath: "data.m_n_MeV",
      defaultPrecision: 11,
      units: "MeV",
    }),

    m_e_MeV: Object.freeze({
      name: "m_e_MeV",
      description:
        "Electron rest mass in MeV/c^2.  CODATA 2022 value " +
        "0.51099895 MeV, re-exported from codata_constants.py " +
        "via the codata-masses witness.",
      symbol: "m_e",
      witnessFile:
        "computations/codata-masses.witness.json",
      witnessPath: "data.m_e_MeV",
      defaultPrecision: 8,
      units: "MeV",
    }),

    E_0_N0_MeV: Object.freeze({
      name: "E_0_N0_MeV",
      description:
        "Single Planck-tick (N=0) hadronic energy scale " +
        "E_0^(N=0) = m_e / (q_0 (q_0 - 1)) ≈ 4.186 MeV.  Framework-" +
        "derived from CAL-1 (m_e) and CAL-2 (q_0) alone; no CAL-3 input.",
      symbol: "\\mathbf{E}_0^{(N=0)}",
      witnessFile:
        "computations/q-beta-form-a-n1-extension.witness.json",
      witnessPath: "data.E0_N0_MeV_50dps",
      defaultPrecision: 6,
      units: "MeV",
    }),

    E_0_full_MeV: Object.freeze({
      name: "E_0_full_MeV",
      description:
        "Tower-summed (N → ∞) hadronic energy scale " +
        "E_0^full = E_0^(N=0) / (1 - ℏ_q²) ≈ 4.228 MeV.  Geometric " +
        "brane-tower closed form; framework-derived from CAL-1 + CAL-2.  " +
        "Note: currently overshoots E_0^(cal) by +1.75% — the geometric-" +
        "series direction is an open finding pending categorical Li_2^q " +
        "derivation review (conj:alpha-k-categorical-closure).",
      symbol: "\\mathbf{E}_0^{\\text{full}}",
      witnessFile:
        "computations/q-beta-form-a-n1-extension.witness.json",
      witnessPath: "data.E0_full_MeV_50dps",
      defaultPrecision: 6,
      units: "MeV",
    }),

    E_0_full_li2q_MeV: Object.freeze({
      name: "E_0_full_li2q_MeV",
      description:
        "Aether symmetric q-dilogarithm tower form, candidate " +
        "closure for conj:alpha-k-categorical-closure: " +
        "E_0^(full,Li2q) = E_0^(N=0) · (1 + (-Li_2^q(-ℏ_q²))) ≈ 4.227 MeV. " +
        "Bounded analog of the geometric series form. At the substrate " +
        "level (no atom), agrees with geometric to 0.012% — both " +
        "overshoot E_0^(cal) by ~1.74%. Per-atom Li_2^q evaluations " +
        "(ident:mass-endomorphism-tower) require braid input.",
      symbol: "\\mathbf{E}_0^{\\text{full},\\mathrm{Li}_2^q}",
      witnessFile:
        "computations/q-beta-form-a-n1-extension.witness.json",
      witnessPath: "data.E0_full_li2q_MeV_50dps",
      defaultPrecision: 6,
      units: "MeV",
    }),

    E_0_calibrated_MeV: Object.freeze({
      name: "E_0_calibrated_MeV",
      description:
        "Symbolic CODATA-calibrated hadronic energy scale " +
        "E_0^(cal) = Q_β(n) / |h(h-2)/2| ≈ 4.179 MeV using the symbolic " +
        "single-wrap Δ(net) = h(h-2)/2 (closed-form, no typed-crossings " +
        "noise).  Distinct from the typed-crossings value 4.155 MeV " +
        "computed by `derived_masses.e_0_calibrated_mev()` (which loads " +
        "Δ(net) = -0.18829 from beta-decay-energy-scale.witness.json — " +
        "a 6-term decomposition that picks up finite-size noise).  The " +
        "0.6% typed-vs-symbolic gap is itself a recorded finding.",
      symbol: "\\mathbf{E}_0^{(\\text{cal})}",
      witnessFile:
        "computations/q-beta-form-a-n1-extension.witness.json",
      witnessPath: "data.E0_calibrated_MeV_50dps",
      defaultPrecision: 6,
      units: "MeV",
    }),

    inv_alpha: Object.freeze({
      name: "inv_alpha",
      description:
        "Inverse fine-structure constant 1/α (CODATA).  Canonical witness pending.",
      symbol: "\\alpha^{-1}",
      // REPOINTED 2026-09-26. This read
      // `computations/alpha/alpha-high-precision.witness.json`, which DOES NOT
      // EXIST — not at that path, and `witness.schema.json`-style there is no
      // `computations/alpha/` witness of that name anywhere in the tree. So
      // `:val[inv_alpha]` had nothing to substitute, for a value AGENTS.md
      // §"Precision goals" leans on (the alpha_em^-1 L2 row added 2026-09-07,
      // which moved `scoreable_total` 5 -> 6).
      //
      // `needsReview` stays TRUE: the canonical witness is still not identified,
      // and rule 5 of this module's own docstring is what this fix satisfies —
      // "provide a placeholder `witnessFile` pointing at the closest EXISTING
      // witness". The previous pointer failed the word "existing"; identifying
      // the canonical one is bean `qou-v6so` option 2 and is still open.
      witnessFile:
        "computations/alpha-em-4pi-fixed-point-solve.witness.json",
      witnessPath: "data.CODATA_alpha_inv",
      defaultPrecision: 6,
      units: null,
      needsReview: true,
    }),

    // ── Hyperbolic volumes (encounter chapter) ──────────────────
    // Vol(4_1) computed via the Clausen-function identity
    // 2 · Cl_2(π/3) at 50 dps in `hyperbolic_volumes.py`; the
    // 15-digit serialisation feeds the Lean literal
    // `MostowRigidity.figureEight.volume` via the
    // `:leanval[Vol_4_1]{precision=15}` tag and the
    // `codemod-leanval.ts` codemod.  (Note: the registered name is
    // `Vol_4_1` — uppercase — registered earlier in this file.)

    // Vol_4_1 (uppercase) is registered above pointing at the
    // canonical q-pinning witness; consume that entry for the
    // figure-eight volume.  The hyperbolic-volumes witness retains
    // a parallel `data.vol_4_1_decimal_15` field for self-tests
    // and for cross-validating against the q-pinning value, but
    // the Lean tag uses :leanval[Vol_4_1]{precision=15}.

    vol_4_1_decimal_50: Object.freeze({
      name: "vol_4_1_decimal_50",
      description:
        "Hyperbolic volume of the figure-eight knot complement " +
        "Vol(4_1) = 2 Cl_2(π/3) at 50-digit precision.",
      symbol: "\\mathrm{Vol}(4_1)",
      witnessFile:
        "computations/hyperbolic-volumes.witness.json",
      witnessPath: "data.vol_4_1_decimal_50",
      unit: "",
    }),

    vol_5_2: Object.freeze({
      name: "vol_5_2",
      description:
        "Hyperbolic volume of the 5_2 knot complement " +
        "Vol(5_2) ≈ 2.82812 (SnapPy ManifoldHP 3.3.2, 50 dps, " +
        "2026-06-12; Adams-Hildebrand-Weeks 1991). " +
        "Second-smallest known orientable cusped hyperbolic " +
        "knot-complement volume.",
      symbol: "\\mathrm{Vol}(5_2)",
      witnessFile:
        "computations/hyperbolic-volumes.witness.json",
      witnessPath: "data.vol_5_2_decimal_15",
      defaultPrecision: 15,
      units: null,
    }),

    mostow_gap_4_1: Object.freeze({
      name: "mostow_gap_4_1",
      description:
        "Conservative lower bound on the volume gap " +
        "Vol(5_2) - Vol(4_1) ≈ 0.798; consumed by " +
        "MostowRigidity.figureEight.mostow_gap. " +
        "Deliberately coarse (0.5); the precise gap is " +
        "gap_5_2_minus_4_1_15 in the same witness.",
      symbol: "\\Delta_{\\mathrm{Mostow}}(4_1)",
      witnessFile:
        "computations/hyperbolic-volumes.witness.json",
      witnessPath: "data.gap_lower_bound",
      defaultPrecision: 1,
      units: null,
    }),

    // ── Frobenius Gram matrix / NF basis (H_3) ──────────────────
    // Backed by the rebuilt TR_M[5] Markov trace.  Witnesses
    // regenerated 2026-05-19 after the pyhecke.gram bug fix.

    gram_h: Object.freeze({
      name: "gram_h",
      description:
        "Hecke parameter h = q - q^{-1} = HA at q_0 — aether Hecke-algebra structure constant.",
      symbol: "h",
      witnessFile:
        "computations/gram-matrix-dual.witness.json",
      witnessPath: "parameters.HA",
      defaultPrecision: 5,
      units: null,
    }),

    gram_z: Object.freeze({
      name: "gram_z",
      description:
        "Markov parameter z = 1/(q^{1/2} + q^{-1/2}) at q_0 — Gram-matrix entry tr_M(σ_0) = tr_M(σ_1).",
      symbol: "z",
      witnessFile:
        "computations/gram-matrix-dual.witness.json",
      witnessPath: "parameters.z",
      defaultPrecision: 5,
      units: null,
    }),

    gram_z_sq: Object.freeze({
      name: "gram_z_sq",
      description:
        "Markov trace z^2 of L_± = σ_0σ_1 / σ_1σ_0 at q_0.",
      symbol: "z^2",
      witnessFile:
        "computations/gram-matrix-dual.witness.json",
      witnessPath: "markov_trace_basis.L₊",
      defaultPrecision: 5,
      units: null,
    }),

    gram_tr_M_e_minus: Object.freeze({
      name: "gram_tr_M_e_minus",
      description:
        "Markov trace of e^- = σ_0σ_1σ_0 at q_0: tr_M(e^-) = h·z² + z (post-2026-05-19 TR_M[5] fix per docs/audits/2026-05-19-trm5-markov-bug.md). The earlier z^3 value was a bug.",
      symbol: "h \\cdot z^2 + z",
      witnessFile:
        "computations/gram-matrix-dual.witness.json",
      witnessPath: "markov_trace_basis.e⁻",
      defaultPrecision: 5,
      units: null,
    }),

    gram_det: Object.freeze({
      name: "gram_det",
      description:
        "Determinant of the 6×6 NF Gram matrix at q_0 (post TR_M[5] fix).",
      symbol: "\\det G",
      witnessFile:
        "computations/confinement-operator-selection.witness.json",
      witnessPath: "gram_det",
      defaultPrecision: 4,
      units: null,
    }),

    // ── Confinement operator selection (B_3 ranking) ────────────

    confinement_B3_net_proton: Object.freeze({
      name: "confinement_B3_net_proton",
      description:
        "Net constraint net(B_3 · uud) at q_0 — selects the Borromean operator as the unique confinement choice.",
      symbol: "\\mathrm{net}(\\mathcal{B}_3 \\cdot uud)",
      witnessFile:
        "computations/confinement-operator-selection.witness.json",
      witnessPath: "candidates.proton.B₃ = (σ₀σ₁⁻¹)³.net",
      defaultPrecision: 4,
      units: null,
    }),

    confinement_Lplus_net_proton: Object.freeze({
      name: "confinement_Lplus_net_proton",
      description:
        "Net constraint net(L_+ · uud) at q_0 — runner-up in candidate-operator ranking (no confinement, mesonic pairing).",
      symbol: "\\mathrm{net}(L_+ \\cdot uud)",
      witnessFile:
        "computations/confinement-operator-selection.witness.json",
      witnessPath: "candidates.proton.L₊ = σ₀σ₁.net",
      defaultPrecision: 4,
      units: null,
    }),

    confinement_id_net_proton: Object.freeze({
      name: "confinement_id_net_proton",
      description:
        "Net constraint net(𝟙 · uud) for the unconfined (identity) candidate at q_0.",
      symbol: "\\mathrm{net}(\\mathbf{1} \\cdot uud)",
      witnessFile:
        "computations/confinement-operator-selection.witness.json",
      witnessPath: "candidates.proton.𝟏 (identity, no binding).net",
      defaultPrecision: 4,
      units: null,
    }),

    // ── Molecular Frobenius LP (covalent bond derivation) ───────

    E_mol_eV: Object.freeze({
      name: "E_mol_eV",
      description:
        "Per-crossing molecular energy scale E_mol = m_e · q^{-5} (eV) at q_0 — input parameter to molecular Frobenius LP.",
      symbol: "\\mathbf{E}_{\\mathrm{mol}}",
      witnessFile:
        "computations/molecular-frobenius-lp.witness.json",
      witnessPath: "parameters.E_mol_eV",
      defaultPrecision: 4,
      units: "eV",
    }),

    // ── Annex A 80-dps Master Reference Atlas (Fréchet–Jacobian σ_pred) ──
    q_0_proton: Object.freeze({
      name: "q_0_proton",
      description:
        "Proton-ratio aether pin q_0^(p) at 80-dps precision (solving 2(Vol(4_1)/ℏ_q²)F_Bor(q) - 12 = m_p/m_e; the offset 12 is a FITTED INPUT, owner ruling 2026-12-04, bean qou-694w).",
      symbol: "q_0^{(p)}",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.anchors.q0_proton_80dps",
      defaultPrecision: 15,
      units: null,
      errorEntry: "q_0_proton_sigma",
    }),
    q_0_proton_sigma: Object.freeze({
      name: "q_0_proton_sigma",
      description:
        "Propagated 1σ calibration uncertainty on q_0^(p) from CODATA-2022 m_p/m_e.",
      symbol: "\\sigma(q_0^{(p)})",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.anchors.q0_proton_sigma",
      defaultPrecision: 3,
      units: null,
      format: "scientific",
    }),
    q_0_muon: Object.freeze({
      name: "q_0_muon",
      description:
        "Muon-ratio aether pin q_0^(μ) at 80-dps precision (closed form [1 - sqrt(Vol(4_1)/(m_μ/m_e))]^{-1}).",
      symbol: "q_0^{(\\mu)}",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.anchors.q0_muon_80dps",
      defaultPrecision: 12,
      units: null,
      errorEntry: "q_0_muon_sigma",
    }),
    q_0_muon_sigma: Object.freeze({
      name: "q_0_muon_sigma",
      description:
        "Propagated 1σ calibration uncertainty on q_0^(μ) from CODATA-2022 m_μ/m_e.",
      symbol: "\\sigma(q_0^{(\\mu)})",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.anchors.q0_muon_sigma",
      defaultPrecision: 3,
      units: null,
      format: "scientific",
    }),

    atlas_m_e_MeV: Object.freeze({
      name: "atlas_m_e_MeV",
      description: "Electron rest-mass energy calibration input (80-dps master atlas).",
      symbol: "m_e",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.m_e_MeV.pred",
      defaultPrecision: 11,
      units: "MeV",
      errorEntry: "atlas_m_e_MeV_sigma_pred",
    }),
    atlas_m_e_MeV_sigma_pred: Object.freeze({
      name: "atlas_m_e_MeV_sigma_pred",
      description: "1σ calibration uncertainty on m_e.",
      symbol: "\\sigma_{\\mathrm{pred}}(m_e)",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.m_e_MeV.sigma_pred",
      defaultPrecision: 2,
      units: "MeV",
      format: "scientific",
    }),

    atlas_m_mu_MeV: Object.freeze({
      name: "atlas_m_mu_MeV",
      description: "Proton-anchored muon mass prediction m_e Vol(4_1)/ℏ_{q_0}^2 (80-dps).",
      symbol: "\\mathfrak{m}_\\mu",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.m_mu_MeV.pred",
      defaultPrecision: 10,
      units: "MeV",
      errorEntry: "atlas_m_mu_MeV_sigma_pred",
    }),
    atlas_m_mu_MeV_sigma_pred: Object.freeze({
      name: "atlas_m_mu_MeV_sigma_pred",
      description: "Fréchet–Jacobian σ_pred on m_μ from (m_e, m_p/m_e).",
      symbol: "\\sigma_{\\mathrm{pred}}(\\mathfrak{m}_\\mu)",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.m_mu_MeV.sigma_pred",
      defaultPrecision: 2,
      units: "MeV",
      format: "scientific",
    }),

    atlas_alpha_em_inv_form_b: Object.freeze({
      name: "atlas_alpha_em_inv_form_b",
      description: "Form-B cubic inverse fine-structure constant at q_0^(p) (80-dps).",
      symbol: "\\alpha_{\\mathrm{EM}}^{-1}",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.alpha_em_inv_form_b.pred",
      defaultPrecision: 12,
      units: null,
      errorEntry: "atlas_alpha_em_inv_form_b_sigma_pred",
    }),
    atlas_alpha_em_inv_form_b_sigma_pred: Object.freeze({
      name: "atlas_alpha_em_inv_form_b_sigma_pred",
      description: "Fréchet–Jacobian σ_pred on Form-B α_EM^{-1}.",
      symbol: "\\sigma_{\\mathrm{pred}}(\\alpha_{\\mathrm{EM}}^{-1})",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.alpha_em_inv_form_b.sigma_pred",
      defaultPrecision: 2,
      units: null,
      format: "scientific",
    }),

    atlas_alpha_em_inv_cs: Object.freeze({
      name: "atlas_alpha_em_inv_cs",
      description: "Chern–Simons tower resummed α_EM^{-1} at q_0^(p) (80-dps).",
      symbol: "\\alpha_{\\mathrm{EM,CS}}^{-1}",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.alpha_em_inv_cs.pred",
      defaultPrecision: 12,
      units: null,
      errorEntry: "atlas_alpha_em_inv_cs_sigma_pred",
    }),
    atlas_alpha_em_inv_cs_sigma_pred: Object.freeze({
      name: "atlas_alpha_em_inv_cs_sigma_pred",
      description: "Fréchet–Jacobian σ_pred on CS-resummed α_EM^{-1}.",
      symbol: "\\sigma_{\\mathrm{pred}}(\\alpha_{\\mathrm{EM,CS}}^{-1})",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.alpha_em_inv_cs.sigma_pred",
      defaultPrecision: 2,
      units: null,
      format: "scientific",
    }),

    atlas_m_pi_pm_MeV: Object.freeze({
      name: "atlas_m_pi_pm_MeV",
      description: "Charged pion mass calibration input (80-dps master atlas).",
      symbol: "m_{\\pi^\\pm}",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.m_pi_pm_MeV.pred",
      defaultPrecision: 8,
      units: "MeV",
      errorEntry: "atlas_m_pi_pm_MeV_sigma_pred",
    }),
    atlas_m_pi_pm_MeV_sigma_pred: Object.freeze({
      name: "atlas_m_pi_pm_MeV_sigma_pred",
      description: "1σ calibration uncertainty on m_{π^±}.",
      symbol: "\\sigma_{\\mathrm{pred}}(m_{\\pi^\\pm})",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.m_pi_pm_MeV.sigma_pred",
      defaultPrecision: 2,
      units: "MeV",
      format: "scientific",
    }),

    atlas_mk_over_mpi: Object.freeze({
      name: "atlas_mk_over_mpi",
      description: "Derived kaon-to-pion mass ratio m_{K^±}/m_{π^±} at q_0^(p) (80-dps).",
      symbol: "m_{K^\\pm}/m_{\\pi^\\pm}",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.mk_over_mpi.pred",
      defaultPrecision: 10,
      units: null,
      errorEntry: "atlas_mk_over_mpi_sigma_pred",
    }),
    atlas_mk_over_mpi_sigma_pred: Object.freeze({
      name: "atlas_mk_over_mpi_sigma_pred",
      description: "Fréchet–Jacobian σ_pred on m_{K^±}/m_{π^±}.",
      symbol: "\\sigma_{\\mathrm{pred}}(m_{K^\\pm}/m_{\\pi^\\pm})",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.mk_over_mpi.sigma_pred",
      defaultPrecision: 2,
      units: null,
      format: "scientific",
    }),

    fm3n_m_delta_MeV: Object.freeze({
      name: "fm3n_m_delta_MeV",
      description: "Derived Delta(1232) resonance mass ([5]_{q_0}/[2]_{q_0}^2) m_p at proton-anchored q_0 (85-dps).",
      symbol: "m_{\\Delta}(q_0)",
      witnessFile: "computations/nuclear/fujita-miyazawa-3n-and-bbn-qvalues.witness.json",
      witnessPath: "data.qou_zero_fit_fujita_miyazawa_constants.m_Delta_q0_MeV",
      defaultPrecision: 7,
      units: "MeV",
    }),
    fm3n_dm_delta_MeV: Object.freeze({
      name: "fm3n_dm_delta_MeV",
      description: "Derived Delta(1232)-nucleon excitation gap m_Delta(q_0) - m_p at proton-anchored q_0 (85-dps).",
      symbol: "\\Delta m_{\\Delta}(q_0)",
      witnessFile: "computations/nuclear/fujita-miyazawa-3n-and-bbn-qvalues.witness.json",
      witnessPath: "data.qou_zero_fit_fujita_miyazawa_constants.Delta_m_Delta_minus_m_p_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    fm3n_a2pi_hq_MeV: Object.freeze({
      name: "fm3n_a2pi_hq_MeV",
      description: "Zero-fit SU(6) Fujita-Miyazawa two-pion-exchange 3N coupling A_{2pi}^{FM}(q_0) at f_pi = hbar_q m_p (85-dps).",
      symbol: "A_{2\\pi}^{\\mathrm{FM}}(q_0)",
      witnessFile: "computations/nuclear/fujita-miyazawa-3n-and-bbn-qvalues.witness.json",
      witnessPath: "data.qou_zero_fit_fujita_miyazawa_constants.A_2pi_FM_hbar_q_MeV",
      defaultPrecision: 5,
      units: "MeV",
    }),
    fm3n_b4he_rs_MeV: Object.freeze({
      name: "fm3n_b4he_rs_MeV",
      description: "Zero-fit 4He binding energy with Rayleigh-Schrodinger bound-gap Fujita-Miyazawa 3N closure on K_4 (85-dps).",
      symbol: "B({}^4\\mathrm{He})",
      witnessFile: "computations/nuclear/fujita-miyazawa-3n-and-bbn-qvalues.witness.json",
      witnessPath: "data.zero_fit_fujita_miyazawa_and_bbn_arms.rayleigh_schrodinger_bound_gap_hbar_q.nuclides.4He.B_pred_FM_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    fm3n_b4he_rs_err_pct: Object.freeze({
      name: "fm3n_b4he_rs_err_pct",
      description: "Relative residual of Rayleigh-Schrodinger Fujita-Miyazawa 4He binding energy against AME2020 (%).",
      symbol: "\\delta B({}^4\\mathrm{He})",
      witnessFile: "computations/nuclear/fujita-miyazawa-3n-and-bbn-qvalues.witness.json",
      witnessPath: "data.zero_fit_fujita_miyazawa_and_bbn_arms.rayleigh_schrodinger_bound_gap_hbar_q.nuclides.4He.rel_err_FM_pct",
      defaultPrecision: 3,
      units: "%",
    }),
    fm3n_b4he_slex_MeV: Object.freeze({
      name: "fm3n_b4he_slex_MeV",
      description: "Zero-fit 4He binding energy with Sturm-Liouville excess-P_D Fujita-Miyazawa 3N closure on K_4 (85-dps).",
      symbol: "B_{\\mathrm{SL}}({}^4\\mathrm{He})",
      witnessFile: "computations/nuclear/fujita-miyazawa-3n-and-bbn-qvalues.witness.json",
      witnessPath: "data.zero_fit_fujita_miyazawa_and_bbn_arms.sturm_liouville_excess_pd_hbar_q.nuclides.4He.B_pred_FM_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    fm3n_bbn12_slex_med_pct: Object.freeze({
      name: "fm3n_bbn12_slex_med_pct",
      description: "Median absolute relative Q-value residual across all 12 primordial BBN fusion reactions (%).",
      symbol: "\\mathrm{med}\\,|\\Delta Q|/Q",
      witnessFile: "computations/nuclear/fujita-miyazawa-3n-and-bbn-qvalues.witness.json",
      witnessPath: "data.zero_fit_fujita_miyazawa_and_bbn_arms.sturm_liouville_excess_pd_hbar_q.primordial_bbn_12_reactions.median_abs_rel_err_pct",
      defaultPrecision: 3,
      units: "%",
    }),
    fm3n_fuel12_slex_med_pct: Object.freeze({
      name: "fm3n_fuel12_slex_med_pct",
      description: "Median absolute relative Q-value residual across the 12 preregistered light-ion fuel reactions (%).",
      symbol: "\\mathrm{med}_{\\mathrm{fuel}}\\,|\\Delta Q|/Q",
      witnessFile: "computations/nuclear/fujita-miyazawa-3n-and-bbn-qvalues.witness.json",
      witnessPath: "data.zero_fit_fujita_miyazawa_and_bbn_arms.sturm_liouville_excess_pd_hbar_q.table_37a_preregistered_12_fuel_reactions.median_abs_rel_err_pct",
      defaultPrecision: 3,
      units: "%",
    }),
    fm3n_dd_watson_MeV: Object.freeze({
      name: "fm3n_dd_watson_MeV",
      description: "Zero-fit Watson-FCC annular-blob d + d mirror branch kinetic Q-value split B(3H) - B(3He) (85-dps).",
      symbol: "\\Delta Q_{dd}^{\\mathrm{Watson}}",
      witnessFile: "computations/nuclear/fujita-miyazawa-3n-and-bbn-qvalues.witness.json",
      witnessPath: "data.bbn_dd_mirror_branch_csb_and_convention_audit.convention_1_kinetic_reaction_Q_difference.watson_fcc_blob_continuum_MeV",
      defaultPrecision: 5,
      units: "MeV",
    }),

    atlas_m_k_pm_MeV: Object.freeze({
      name: "atlas_m_k_pm_MeV",
      description: "Charged kaon mass rendered against m_{π^±} at q_0^(p) (80-dps).",
      symbol: "\\mathfrak{m}_{K^\\pm}",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.m_k_pm_MeV.pred",
      defaultPrecision: 8,
      units: "MeV",
      errorEntry: "atlas_m_k_pm_MeV_sigma_pred",
    }),
    atlas_m_k_pm_MeV_sigma_pred: Object.freeze({
      name: "atlas_m_k_pm_MeV_sigma_pred",
      description: "Fréchet–Jacobian σ_pred on m_{K^±} (dominated by m_{π^±} calibration).",
      symbol: "\\sigma_{\\mathrm{pred}}(\\mathfrak{m}_{K^\\pm})",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.m_k_pm_MeV.sigma_pred",
      defaultPrecision: 2,
      units: "MeV",
      format: "scientific",
    }),

    atlas_m_p_MeV: Object.freeze({
      name: "atlas_m_p_MeV",
      description: "Proton rest-mass energy rendered at Arm-P pin q_0^(p) (80-dps).",
      symbol: "\\mathfrak{m}_{\\mathfrak{p}}",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.m_p_MeV.pred",
      defaultPrecision: 11,
      units: "MeV",
      errorEntry: "atlas_m_p_MeV_sigma_pred",
    }),
    atlas_m_p_MeV_sigma_pred: Object.freeze({
      name: "atlas_m_p_MeV_sigma_pred",
      description: "Fréchet–Jacobian σ_pred on m_p from (m_e, m_p/m_e).",
      symbol: "\\sigma_{\\mathrm{pred}}(\\mathfrak{m}_{\\mathfrak{p}})",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.m_p_MeV.sigma_pred",
      defaultPrecision: 2,
      units: "MeV",
      format: "scientific",
    }),

    atlas_q_beta_base_MeV: Object.freeze({
      name: "atlas_q_beta_base_MeV",
      description: "Conditional pivotal T^3 weight-trace base Q_β on Borromean V^3 (80-dps).",
      symbol: "\\mathfrak{Q}_\\beta^{\\mathrm{base}}",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.q_beta_base_MeV.pred",
      defaultPrecision: 8,
      units: "MeV",
      errorEntry: "atlas_q_beta_base_MeV_sigma_pred",
    }),
    atlas_q_beta_base_MeV_sigma_pred: Object.freeze({
      name: "atlas_q_beta_base_MeV_sigma_pred",
      description: "Fréchet–Jacobian σ_pred on Q_β^base.",
      symbol: "\\sigma_{\\mathrm{pred}}(\\mathfrak{Q}_\\beta^{\\mathrm{base}})",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.q_beta_base_MeV.sigma_pred",
      defaultPrecision: 2,
      units: "MeV",
      format: "scientific",
    }),

    atlas_m_n_MeV: Object.freeze({
      name: "atlas_m_n_MeV",
      description: "Conditional neutron mass m_p + m_e + Q_β^base at q_0^(p) (80-dps).",
      symbol: "\\mathfrak{m}_{\\mathfrak{n}}",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.m_n_MeV.pred",
      defaultPrecision: 10,
      units: "MeV",
      errorEntry: "atlas_m_n_MeV_sigma_pred",
    }),
    atlas_m_n_MeV_sigma_pred: Object.freeze({
      name: "atlas_m_n_MeV_sigma_pred",
      description: "Fréchet–Jacobian σ_pred on m_n.",
      symbol: "\\sigma_{\\mathrm{pred}}(\\mathfrak{m}_{\\mathfrak{n}})",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.m_n_MeV.sigma_pred",
      defaultPrecision: 2,
      units: "MeV",
      format: "scientific",
    }),

    atlas_delta_m_np_MeV: Object.freeze({
      name: "atlas_delta_m_np_MeV",
      description: "Conditional nucleon mass difference m_n - m_p at q_0^(p) (80-dps).",
      symbol: "\\Delta m_{np}",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.delta_m_np_MeV.pred",
      defaultPrecision: 8,
      units: "MeV",
      errorEntry: "atlas_delta_m_np_MeV_sigma_pred",
    }),
    atlas_delta_m_np_MeV_sigma_pred: Object.freeze({
      name: "atlas_delta_m_np_MeV_sigma_pred",
      description: "Fréchet–Jacobian σ_pred on Δm_{np}.",
      symbol: "\\sigma_{\\mathrm{pred}}(\\Delta m_{np})",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.delta_m_np_MeV.sigma_pred",
      defaultPrecision: 2,
      units: "MeV",
      format: "scientific",
    }),

    atlas_theta_ch4_deg: Object.freeze({
      name: "atlas_theta_ch4_deg",
      description: "Predicted CH_4 H-C-H tetrahedral angle (80-dps).",
      symbol: "\\theta_{\\mathrm{CH_4}}",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.theta_ch4_deg.pred",
      defaultPrecision: 6,
      units: "deg",
      errorEntry: "atlas_theta_ch4_deg_sigma_pred",
    }),
    atlas_theta_ch4_deg_sigma_pred: Object.freeze({
      name: "atlas_theta_ch4_deg_sigma_pred",
      description: "Fréchet–Jacobian σ_pred on θ(CH_4).",
      symbol: "\\sigma_{\\mathrm{pred}}(\\theta_{\\mathrm{CH_4}})",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.theta_ch4_deg.sigma_pred",
      defaultPrecision: 2,
      units: "deg",
      format: "scientific",
    }),

    atlas_theta_nh3_deg: Object.freeze({
      name: "atlas_theta_nh3_deg",
      description: "Predicted NH_3 H-N-H bond angle via C_{3v} weighted-S^2 minimum (80-dps).",
      symbol: "\\theta_{\\mathrm{NH_3}}",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.theta_nh3_deg.pred",
      defaultPrecision: 6,
      units: "deg",
      errorEntry: "atlas_theta_nh3_deg_sigma_pred",
    }),
    atlas_theta_nh3_deg_sigma_pred: Object.freeze({
      name: "atlas_theta_nh3_deg_sigma_pred",
      description: "Fréchet–Jacobian σ_pred on θ(NH_3).",
      symbol: "\\sigma_{\\mathrm{pred}}(\\theta_{\\mathrm{NH_3}})",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.theta_nh3_deg.sigma_pred",
      defaultPrecision: 2,
      units: "deg",
      format: "scientific",
    }),

    atlas_theta_h2o_deg: Object.freeze({
      name: "atlas_theta_h2o_deg",
      description: "Predicted H_2O H-O-H bond angle via C_{2v} weighted-S^2 minimum (80-dps).",
      symbol: "\\theta_{\\mathrm{H_2O}}",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.theta_h2o_deg.pred",
      defaultPrecision: 6,
      units: "deg",
      errorEntry: "atlas_theta_h2o_deg_sigma_pred",
    }),
    atlas_theta_h2o_deg_sigma_pred: Object.freeze({
      name: "atlas_theta_h2o_deg_sigma_pred",
      description: "Fréchet–Jacobian σ_pred on θ(H_2O).",
      symbol: "\\sigma_{\\mathrm{pred}}(\\theta_{\\mathrm{H_2O}})",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.theta_h2o_deg.sigma_pred",
      defaultPrecision: 2,
      units: "deg",
      format: "scientific",
    }),

    atlas_theta_c2h4_deg: Object.freeze({
      name: "atlas_theta_c2h4_deg",
      description: "Predicted C_2H_4 H-C-H planar bond angle (80-dps).",
      symbol: "\\theta_{\\mathrm{C_2H_4}}",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.theta_c2h4_deg.pred",
      defaultPrecision: 6,
      units: "deg",
      errorEntry: "atlas_theta_c2h4_deg_sigma_pred",
    }),
    atlas_theta_c2h4_deg_sigma_pred: Object.freeze({
      name: "atlas_theta_c2h4_deg_sigma_pred",
      description: "Fréchet–Jacobian σ_pred on θ(C_2H_4).",
      symbol: "\\sigma_{\\mathrm{pred}}(\\theta_{\\mathrm{C_2H_4}})",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.theta_c2h4_deg.sigma_pred",
      defaultPrecision: 2,
      units: "deg",
      format: "scientific",
    }),

    atlas_theta_co2_deg: Object.freeze({
      name: "atlas_theta_co2_deg",
      description: "Predicted CO_2 O-C-O linear bond angle (80-dps).",
      symbol: "\\theta_{\\mathrm{CO_2}}",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.theta_co2_deg.pred",
      defaultPrecision: 5,
      units: "deg",
      errorEntry: "atlas_theta_co2_deg_sigma_pred",
    }),
    atlas_theta_co2_deg_sigma_pred: Object.freeze({
      name: "atlas_theta_co2_deg_sigma_pred",
      description: "Fréchet–Jacobian σ_pred on θ(CO_2).",
      symbol: "\\sigma_{\\mathrm{pred}}(\\theta_{\\mathrm{CO_2}})",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.theta_co2_deg.sigma_pred",
      defaultPrecision: 2,
      units: "deg",
      format: "scientific",
    }),

    atlas_theta_h2s_deg: Object.freeze({
      name: "atlas_theta_h2s_deg",
      description: "Predicted H_2S pure-p base H-S-H angle (80-dps).",
      symbol: "\\theta_{\\mathrm{H_2S}}",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.theta_h2s_deg.pred",
      defaultPrecision: 5,
      units: "deg",
      errorEntry: "atlas_theta_h2s_deg_sigma_pred",
    }),
    atlas_theta_h2s_deg_sigma_pred: Object.freeze({
      name: "atlas_theta_h2s_deg_sigma_pred",
      description: "Fréchet–Jacobian σ_pred on θ(H_2S).",
      symbol: "\\sigma_{\\mathrm{pred}}(\\theta_{\\mathrm{H_2S}})",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.theta_h2s_deg.sigma_pred",
      defaultPrecision: 2,
      units: "deg",
      format: "scientific",
    }),

    atlas_L_h2o_kJmol: Object.freeze({
      name: "atlas_L_h2o_kJmol",
      description: "Predicted H_2O vaporization latent heat 2 h_q^2 E_OH (80-dps).",
      symbol: "L_{\\mathrm{vap}}(\\mathrm{H_2O})",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.L_h2o_kJmol.pred",
      defaultPrecision: 5,
      units: "kJ/mol",
      errorEntry: "atlas_L_h2o_kJmol_sigma_pred",
    }),
    atlas_L_h2o_kJmol_sigma_pred: Object.freeze({
      name: "atlas_L_h2o_kJmol_sigma_pred",
      description: "Fréchet–Jacobian σ_pred on L_vap(H_2O).",
      symbol: "\\sigma_{\\mathrm{pred}}(L_{\\mathrm{vap}})",
      witnessFile: "computations/master-atlas-80dps.witness.json",
      witnessPath: "data.observables.L_h2o_kJmol.sigma_pred",
      defaultPrecision: 2,
      units: "kJ/mol",
      format: "scientific",
    }),
    gt_beff_3h: Object.freeze({
      name: "gt_beff_3h",
      description: "Triton K_3 mirror-doublet reduced weak strength 1 + 3 g_A^(0)(q_0)^2 (85-dps).",
      symbol: "B_{\\mathrm{eff}}({}^3\\mathrm{H})",
      witnessFile: "computations/probes/fcc-gamow-teller-halflife-selection-probe.witness.json",
      witnessPath: "data.k3_mirror_doublet.B_eff_3H",
      defaultPrecision: 6,
      units: null,
    }),
    gt_ft_00_pred_s: Object.freeze({
      name: "gt_ft_00_pred_s",
      description: "Predicted superallowed 0+ -> 0+ Ft value K_beta / (2 |V_ud(q_0)|^2) (85-dps).",
      symbol: "\\mathcal{F}t(0^+ \\to 0^+)",
      witnessFile: "computations/probes/fcc-gamow-teller-halflife-selection-probe.witness.json",
      witnessPath: "data.superallowed_00.Ft_pred_s",
      defaultPrecision: 6,
      units: "s",
    }),
    gt_ft_00_rel_pct: Object.freeze({
      name: "gt_ft_00_rel_pct",
      description: "Relative percentage residual of predicted superallowed Ft(0+ -> 0+) vs Hardy-Towner (85-dps).",
      symbol: "\\delta\\mathcal{F}t / \\mathcal{F}t",
      witnessFile: "computations/probes/fcc-gamow-teller-halflife-selection-probe.witness.json",
      witnessPath: "data.superallowed_00.Ft_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    gt_thalf_3h_pred_s: Object.freeze({
      name: "gt_thalf_3h_pred_s",
      description: "Conditional predicted half-life of 3H -> 3He (85-dps).",
      symbol: "t_{1/2}({}^3\\mathrm{H})",
      witnessFile: "computations/probes/fcc-gamow-teller-halflife-selection-probe.witness.json",
      witnessPath: "data.nuclide_halflives.3H.t_half_pred_s",
      defaultPrecision: 5,
      units: "s",
      format: "scientific",
    }),
    gt_thalf_3h_rel_pct: Object.freeze({
      name: "gt_thalf_3h_rel_pct",
      description: "Relative percentage residual of conditional 3H half-life (85-dps).",
      symbol: "\\delta t_{1/2}({}^3\\mathrm{H})/t_{1/2}",
      witnessFile: "computations/probes/fcc-gamow-teller-halflife-selection-probe.witness.json",
      witnessPath: "data.nuclide_halflives.3H.rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    gt_thalf_137cs_pred_s: Object.freeze({
      name: "gt_thalf_137cs_pred_s",
      description: "Conditional predicted half-life of 137Cs -> 137Ba* (1u, S_MJ = 1/48, 85-dps).",
      symbol: "t_{1/2}({}^{137}\\mathrm{Cs})",
      witnessFile: "computations/probes/fcc-gamow-teller-halflife-selection-probe.witness.json",
      witnessPath: "data.nuclide_halflives.137Cs.t_half_pred_s",
      defaultPrecision: 5,
      units: "s",
      format: "scientific",
    }),
    gt_thalf_137cs_rel_pct: Object.freeze({
      name: "gt_thalf_137cs_rel_pct",
      description: "Relative percentage residual of conditional 137Cs half-life (85-dps).",
      symbol: "\\delta t_{1/2}({}^{137}\\mathrm{Cs})/t_{1/2}",
      witnessFile: "computations/probes/fcc-gamow-teller-halflife-selection-probe.witness.json",
      witnessPath: "data.nuclide_halflives.137Cs.rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    gt_thalf_90sr_pred_s: Object.freeze({
      name: "gt_thalf_90sr_pred_s",
      description: "Conditional predicted half-life of 90Sr -> 90Y (1u, S_MJ = 1/12, 85-dps).",
      symbol: "t_{1/2}({}^{90}\\mathrm{Sr})",
      witnessFile: "computations/probes/fcc-gamow-teller-halflife-selection-probe.witness.json",
      witnessPath: "data.nuclide_halflives.90Sr.t_half_pred_s",
      defaultPrecision: 5,
      units: "s",
      format: "scientific",
    }),
    gt_cohort_mean_abs_dex: Object.freeze({
      name: "gt_cohort_mean_abs_dex",
      description: "Mean |log10(t_pred / t_exp)| across the six composite beta benchmarks (85-dps).",
      symbol: "\\langle\\lvert\\Delta\\log_{10} t_{1/2}\\rvert\\rangle",
      witnessFile: "computations/probes/fcc-gamow-teller-halflife-selection-probe.witness.json",
      witnessPath: "data.cohort_summary.mean_abs_dex",
      defaultPrecision: 3,
      units: null,
    }),
    gt_cohort_median_abs_dex: Object.freeze({
      name: "gt_cohort_median_abs_dex",
      description: "Median |log10(t_pred / t_exp)| across the six composite beta benchmarks (85-dps).",
      symbol: "\\mathrm{med}\\lvert\\Delta\\log_{10} t_{1/2}\\rvert",
      witnessFile: "computations/probes/fcc-gamow-teller-halflife-selection-probe.witness.json",
      witnessPath: "data.cohort_summary.median_abs_dex",
      defaultPrecision: 3,
      units: null,
    }),

    // ── Type-B Higgs boundary pole split (85-dps, proton-pinned) ──
    type_b_q0_85dps: Object.freeze({
      name: "type_b_q0_85dps",
      description: "Bare proton-anchored deformation parameter q_0 (85-dps).",
      symbol: "q_0",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.calibration_inputs.q0_proton_85dps",
      defaultPrecision: 9,
      units: null,
    }),
    type_b_q0_shifted: Object.freeze({
      name: "type_b_q0_shifted",
      description: "Type-B pole-corrected proton-anchored deformation parameter q_0^TypeB (85-dps).",
      symbol: "q_0^{\\mathrm{TypeB}}",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.gap6_proton_muon_type_b_counterterm.q0_type_b_85dps",
      defaultPrecision: 9,
      units: null,
    }),
    type_b_dq_ppb: Object.freeze({
      name: "type_b_dq_ppb",
      description: "Relative shift (q_0^TypeB / q_0 - 1) in parts per billion.",
      symbol: "\\Delta q_0 / q_0",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.gap6_proton_muon_type_b_counterterm.dq_type_b_minus_bare_ppb",
      defaultPrecision: 5,
      units: null,
    }),
    type_b_abs_chi31_P1: Object.freeze({
      name: "type_b_abs_chi31_P1",
      description: "Magnitude |chi_{(3,1)}(P_1)| = q_0^4 h_0^4 at q_0 (85-dps).",
      symbol: "\\lvert\\chi_{(3,1)}(P_1)\\rvert",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.h4_pole_split_at_q0.abs_chi_31_P1_q4_h4",
      defaultPrecision: 6,
      units: null,
    }),
    type_b_trM4_P1: Object.freeze({
      name: "type_b_trM4_P1",
      description: "Canonical H_4(q_0) Markov trace tr_M(P_1) (85-dps).",
      symbol: "\\mathrm{tr}_M(P_1)",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.h4_pole_split_at_q0.trM4_canonical_P1",
      defaultPrecision: 6,
      units: null,
    }),
    type_b_dm_np_strong_MeV: Object.freeze({
      name: "type_b_dm_np_strong_MeV",
      description: "Type-B (3,1) strong neutron-proton isospin mass split |chi_{(3,1)}(P_1)| m_p (85-dps).",
      symbol: "\\Delta\\mathfrak{m}_{np}^{\\mathrm{strong}}",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.gap4_strong_np_isospin_split.pred_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    type_b_dm_np_strong_rel_pct: Object.freeze({
      name: "type_b_dm_np_strong_rel_pct",
      description: "Relative difference of Type-B strong n-p split vs BMW 2015 lattice QCD (+2.52 MeV) in percent.",
      symbol: "\\delta_{\\mathrm{BMW}}(\\%)",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.gap4_strong_np_isospin_split.rel_err_vs_bmw2015_pct",
      defaultPrecision: 4,
      units: null,
    }),
    type_b_dm_np_strong_pull_stat: Object.freeze({
      name: "type_b_dm_np_strong_pull_stat",
      description: "Pull vs BMW 2015 statistical uncertainty (0.17 MeV).",
      symbol: "z_{\\mathrm{stat}}",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.gap4_strong_np_isospin_split.pull_vs_bmw2015_stat_sigma",
      defaultPrecision: 4,
      units: null,
    }),
    type_b_dm_np_strong_pull_comb: Object.freeze({
      name: "type_b_dm_np_strong_pull_comb",
      description: "Pull vs BMW 2015 quadrature-combined uncertainty (0.2941 MeV).",
      symbol: "z_{\\mathrm{comb}}",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.gap4_strong_np_isospin_split.pull_vs_bmw2015_comb_sigma",
      defaultPrecision: 3,
      units: null,
    }),
    type_b_dm_conj_strong_MeV: Object.freeze({
      name: "type_b_dm_conj_strong_MeV",
      description: "Conjugate (2,1,1) - (3,1) Type-B strong split (q_0^4 - q_0^-4) h_0^4 m_p (85-dps).",
      symbol: "\\Delta\\mathfrak{m}_{(2,1,1)-(3,1)}",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.gap4_strong_np_isospin_split.companion_channels_transparent_audit.conjugate_211_minus_31_strong_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    type_b_dm_flagpole_strong_MeV: Object.freeze({
      name: "type_b_dm_flagpole_strong_MeV",
      description: "Flagpole-projected (1 + q_0^-4) h_0^4 m_p strong split (85-dps).",
      symbol: "\\Delta\\mathfrak{m}_{\\mathrm{flag}}",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.gap4_strong_np_isospin_split.companion_channels_transparent_audit.flagpole_up_strong_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    type_b_lambda_q_MeV: Object.freeze({
      name: "type_b_lambda_q_MeV",
      description: "Borromean hyperbolic energy scale Lambda_q = 8 G m_e (85-dps).",
      symbol: "\\Lambda_q",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.gap6_proton_muon_type_b_counterterm.lambda_q_bor_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    type_b_delta_k_dimless: Object.freeze({
      name: "type_b_delta_k_dimless",
      description: "Dimensionless Type-B boundary counterterm -(1/3) tr_M(P_1) (8 G) on the proton identity.",
      symbol: "\\delta k",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.gap6_proton_muon_type_b_counterterm.delta_k_at_bare_q0_dimless",
      defaultPrecision: 6,
      units: null,
    }),
    type_b_twelve_minus_delta_k: Object.freeze({
      name: "type_b_twelve_minus_delta_k",
      description: "Shifted proton-identity constant 12 - delta_k at q_0 (85-dps).",
      symbol: "12 - \\delta k",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.gap6_proton_muon_type_b_counterterm.twelve_minus_delta_k_at_bare_q0",
      defaultPrecision: 8,
      units: null,
    }),
    type_b_delta_E_pole_keV: Object.freeze({
      name: "type_b_delta_E_pole_keV",
      description: "Per-quark Type-B boundary pole shift -(1/3) tr_M(P_1) Lambda_q in keV (85-dps).",
      symbol: "\\Delta\\mathbf{E}_{\\mathrm{pole}}",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.gap6_proton_muon_type_b_counterterm.delta_E_pole_on_proton_pin_keV",
      defaultPrecision: 6,
      units: "keV",
    }),
    type_b_delta_E_pole_MeV: Object.freeze({
      name: "type_b_delta_E_pole_MeV",
      description: "Per-quark Type-B boundary pole shift -(1/3) tr_M(P_1) Lambda_q in MeV (85-dps).",
      symbol: "\\Delta\\mathbf{E}_{\\mathrm{pole}}",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.gap6_proton_muon_type_b_counterterm.delta_E_pole_on_proton_pin_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    type_b_m_mu_pred_MeV: Object.freeze({
      name: "type_b_m_mu_pred_MeV",
      description: "Predicted muon rest mass m_mu under Type-B pole-corrected proton pin (85-dps).",
      symbol: "\\mathfrak{m}_\\mu^{\\mathrm{TypeB}}",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.gap6_proton_muon_type_b_counterterm.m_mu_type_b_pred_MeV",
      defaultPrecision: 10,
      units: "MeV",
    }),
    type_b_m_mu_bare_rel_ppb: Object.freeze({
      name: "type_b_m_mu_bare_rel_ppb",
      description: "Bare proton-pinned muon relative residual in parts per billion.",
      symbol: "\\delta_{\\mathrm{bare}}(\\mathrm{ppb})",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.gap6_proton_muon_type_b_counterterm.bare_rel_ppb_vs_ratio_MeV",
      defaultPrecision: 6,
      units: null,
    }),
    type_b_m_mu_rel_ppb: Object.freeze({
      name: "type_b_m_mu_rel_ppb",
      description: "Type-B pole-corrected muon relative residual vs direct CODATA-2022 m_mu in parts per billion.",
      symbol: "\\delta_{\\mathrm{TypeB}}(\\mathrm{ppb})",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.gap6_proton_muon_type_b_counterterm.type_b_rel_ppb_vs_direct_MeV",
      defaultPrecision: 4,
      units: null,
    }),
    type_b_m_mu_pull_sigma: Object.freeze({
      name: "type_b_m_mu_pull_sigma",
      description: "Type-B pole-corrected muon pull vs direct CODATA-2022 m_mu uncertainty.",
      symbol: "z_{\\mathrm{exp}}(m_\\mu)",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.gap6_proton_muon_type_b_counterterm.type_b_pull_sigma_vs_direct_MeV",
      defaultPrecision: 2,
      units: null,
    }),
    type_b_m_mu_rel_ppb_ratio: Object.freeze({
      name: "type_b_m_mu_rel_ppb_ratio",
      description: "Type-B pole-corrected muon relative residual vs m_e*(m_mu/m_e)_CODATA in parts per billion.",
      symbol: "\\delta_{\\mathrm{TypeB,ratio}}(\\mathrm{ppb})",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.gap6_proton_muon_type_b_counterterm.type_b_rel_ppb_vs_ratio_MeV",
      defaultPrecision: 3,
      units: null,
    }),
    type_b_induced_mmu_shift_keV: Object.freeze({
      name: "type_b_induced_mmu_shift_keV",
      description: "Induced shift m_mu^TypeB - m_mu^bare in keV after dividing through 2 F_Bor(q).",
      symbol: "\\Delta\\mathfrak{m}_\\mu",
      witnessFile: "computations/probes/type-b-higgs-pole-split-probe.witness.json",
      witnessPath: "data.gap6_proton_muon_type_b_counterterm.unit_audit_keV_vs_MeV_factor_1000.induced_m_mu_shift_keV",
      defaultPrecision: 5,
      units: "keV",
    }),
    bor_quad_q0_85dps: Object.freeze({
      name: "bor_quad_q0_85dps",
      description: "Proton-anchored deformation modulus q_0 evaluated at 85 decimal places.",
      symbol: "q_0",
      witnessFile: "computations/probes/borromean-diquark-quadrupole-split-probe.witness.json",
      witnessPath: "data.calibration_inputs.q0_proton_85dps",
      defaultPrecision: 8,
      units: null,
    }),
    bor_quad_q0_inv_half: Object.freeze({
      name: "bor_quad_q0_inv_half",
      description: "Fundamental R-matrix quadrupole framing factor q_0^(-1/2) at 85 decimal places.",
      symbol: "q_0^{-1/2}",
      witnessFile: "computations/probes/borromean-diquark-quadrupole-split-probe.witness.json",
      witnessPath: "data.calibration_inputs.q0_inv_half_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    bor_quad_R_Bor4_bare: Object.freeze({
      name: "bor_quad_R_Bor4_bare",
      description: "Fourth-order bare Borromean diquark splitting ratio R_Bor^(4)(q_0) = h_0^4 (q_0^2 + q_0^-2) [3]_{q_0} / [2]_{q_0}^3.",
      symbol: "R_{\\mathrm{Bor}}^{(4)}(q_0)",
      witnessFile: "computations/probes/borromean-diquark-quadrupole-split-probe.witness.json",
      witnessPath: "data.borromean_diquark_quadrupole_split.R_Bor4_bare_ratio",
      defaultPrecision: 6,
      units: null,
    }),
    bor_quad_R_Bor4_inv: Object.freeze({
      name: "bor_quad_R_Bor4_inv",
      description: "Reciprocal 1 / R_Bor^(4)(q_0) of the bare fourth-order Borromean diquark splitting ratio.",
      symbol: "1 / R_{\\mathrm{Bor}}^{(4)}(q_0)",
      witnessFile: "computations/probes/borromean-diquark-quadrupole-split-probe.witness.json",
      witnessPath: "data.borromean_diquark_quadrupole_split.R_Bor4_inv_ratio",
      defaultPrecision: 5,
      units: null,
    }),
    bor_quad_R_Bor_framed: Object.freeze({
      name: "bor_quad_R_Bor_framed",
      description: "R-framed Borromean diquark-quadrupole splitting ratio q_0^(-1/2) R_Bor^(4)(q_0).",
      symbol: "q_0^{-1/2} R_{\\mathrm{Bor}}^{(4)}(q_0)",
      witnessFile: "computations/probes/borromean-diquark-quadrupole-split-probe.witness.json",
      witnessPath: "data.borromean_diquark_quadrupole_split.R_Bor_framed_ratio_q_inv_half",
      defaultPrecision: 6,
      units: null,
    }),
    bor_quad_ribbon_q6: Object.freeze({
      name: "bor_quad_ribbon_q6",
      description: "Balanced j = 3/2 to j = 1/2 ribbon twist ratio q_0^6.",
      symbol: "q_0^6",
      witnessFile: "computations/probes/borromean-diquark-quadrupole-split-probe.witness.json",
      witnessPath: "data.borromean_diquark_quadrupole_split.ribbon_twist_ratio_j32_over_j12_q6",
      defaultPrecision: 5,
      units: null,
    }),
    bor_quad_dm_strong_MeV: Object.freeze({
      name: "bor_quad_dm_strong_MeV",
      description: "Positive strong Borromean diquark polarization split R_Bor^(4)(q_0) m_p (85-dps).",
      symbol: "\\Delta\\mathfrak{m}_{\\mathrm{strong}}",
      witnessFile: "computations/probes/borromean-diquark-quadrupole-split-probe.witness.json",
      witnessPath: "data.borromean_diquark_quadrupole_split.delta_m_strong_diquark_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    bor_quad_dm_quad_MeV: Object.freeze({
      name: "bor_quad_dm_quad_MeV",
      description: "Opposite-sign trace-free quark charge quadrupole R-framing shift (q_0^(-1/2) - 1) R_Bor^(4)(q_0) m_p (85-dps).",
      symbol: "\\Delta\\mathfrak{m}_{\\mathrm{quad}}",
      witnessFile: "computations/probes/borromean-diquark-quadrupole-split-probe.witness.json",
      witnessPath: "data.borromean_diquark_quadrupole_split.delta_m_quadrupole_shift_MeV",
      defaultPrecision: 5,
      units: "MeV",
    }),
    bor_quad_dm_np_pred_MeV: Object.freeze({
      name: "bor_quad_dm_np_pred_MeV",
      description: "Predicted neutron-proton mass difference q_0^(-1/2) R_Bor^(4)(q_0) m_p (85-dps).",
      symbol: "\\Delta\\mathfrak{m}_{np}",
      witnessFile: "computations/probes/borromean-diquark-quadrupole-split-probe.witness.json",
      witnessPath: "data.borromean_diquark_quadrupole_split.delta_m_np_pred_MeV",
      defaultPrecision: 7,
      units: "MeV",
    }),
    bor_quad_dm_np_rel_pct: Object.freeze({
      name: "bor_quad_dm_np_rel_pct",
      description: "Relative residual (%) of Borromean diquark-quadrupole Delta m_np vs CODATA 2022.",
      symbol: "\\delta(\\Delta m_{np})",
      witnessFile: "computations/probes/borromean-diquark-quadrupole-split-probe.witness.json",
      witnessPath: "data.borromean_diquark_quadrupole_split.delta_m_np_rel_pct",
      defaultPrecision: 4,
      units: null,
    }),
    bor_quad_m_n_pred_MeV: Object.freeze({
      name: "bor_quad_m_n_pred_MeV",
      description: "Predicted neutron rest mass m_p + q_0^(-1/2) R_Bor^(4)(q_0) m_p (85-dps).",
      symbol: "\\mathfrak{m}_n",
      witnessFile: "computations/probes/borromean-diquark-quadrupole-split-probe.witness.json",
      witnessPath: "data.borromean_diquark_quadrupole_split.m_n_pred_MeV",
      defaultPrecision: 9,
      units: "MeV",
    }),
    bor_quad_m_n_rel_ppm: Object.freeze({
      name: "bor_quad_m_n_rel_ppm",
      description: "Relative residual (ppm) of Borromean diquark-quadrupole neutron mass vs CODATA 2022.",
      symbol: "\\delta(m_n)",
      witnessFile: "computations/probes/borromean-diquark-quadrupole-split-probe.witness.json",
      witnessPath: "data.borromean_diquark_quadrupole_split.m_n_rel_ppm",
      defaultPrecision: 3,
      units: null,
    }),
    bor_quad_q_beta_pred_MeV: Object.freeze({
      name: "bor_quad_q_beta_pred_MeV",
      description: "Predicted free-neutron beta-decay Q-value Delta m_np - m_e (85-dps).",
      symbol: "Q_{\\beta^-}(n)",
      witnessFile: "computations/probes/borromean-diquark-quadrupole-split-probe.witness.json",
      witnessPath: "data.borromean_diquark_quadrupole_split.q_beta_free_neutron_pred_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    bor_quad_q_beta_rel_pct: Object.freeze({
      name: "bor_quad_q_beta_rel_pct",
      description: "Relative residual (%) of Borromean diquark-quadrupole free-neutron Q_beta vs CODATA 2022.",
      symbol: "\\delta(Q_{\\beta^-})",
      witnessFile: "computations/probes/borromean-diquark-quadrupole-split-probe.witness.json",
      witnessPath: "data.borromean_diquark_quadrupole_split.q_beta_free_neutron_rel_pct",
      defaultPrecision: 4,
      units: null,
    }),
    bor_quad_err_reduction_factor: Object.freeze({
      name: "bor_quad_err_reduction_factor",
      description: "Factor by which the R-framed Borromean diquark-quadrupole split reduces the U-1 scale residual.",
      symbol: "\\rho_{\\mathrm{err}}",
      witnessFile: "computations/probes/borromean-diquark-quadrupole-split-probe.witness.json",
      witnessPath: "data.borromean_diquark_quadrupole_split.nucleon_split_scale_discharge_audit.error_reduction_factor_delta_m_np",
      defaultPrecision: 3,
      units: null,
    }),

    // ── Wave-5 Mechanism 4 (qou-w5m4): Unit-exact inelastic Cottingham polarizability & Breit-Darwin recoil ──
    cip_q0_85dps: Object.freeze({
      name: "cip_q0_85dps",
      description: "Proton-pinned Borromean deformation modulus q_0 (85-dps).",
      symbol: "q_0",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.calibration_inputs.q0_proton_85dps",
      defaultPrecision: 9,
      units: null,
    }),
    cip_alpha_inv_formb: Object.freeze({
      name: "cip_alpha_inv_formb",
      description: "Derived two-loop Bloch-Schwinger inverse fine-structure constant alpha_EM(q_0)^(-1) (85-dps).",
      symbol: "\\alpha_{\\mathrm{EM}}(q_0)^{-1}",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.calibration_inputs.alpha_EM_inv_FormB_85dps",
      defaultPrecision: 9,
      units: null,
    }),
    cip_lambda_d_reeb_MeV: Object.freeze({
      name: "cip_lambda_d_reeb_MeV",
      description: "Reeb nucleon dipole scale Lambda_D^Reeb(q_0) = m_p / q_0 (85-dps).",
      symbol: "\\Lambda_D^{\\mathrm{Reeb}}(q_0)",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.hadronic_and_constituent_scales.Lambda_D_Reeb_MeV",
      defaultPrecision: 4,
      units: "MeV",
    }),
    cip_r_p_4compton_fm: Object.freeze({
      name: "cip_r_p_4compton_fm",
      description: "Four-Compton proton RMS charge radius 4 hbar c / m_p (85-dps).",
      symbol: "r_p^{(4\\bar\\lambda)}",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.hadronic_and_constituent_scales.r_p_4Compton_fm",
      defaultPrecision: 5,
      units: "fm",
    }),
    cip_r_p_reeb_fm: Object.freeze({
      name: "cip_r_p_reeb_fm",
      description: "Reeb dipole proton RMS charge radius sqrt(12) q_0 hbar c / m_p (85-dps).",
      symbol: "r_p^{\\mathrm{Reeb}}",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.hadronic_and_constituent_scales.r_p_Reeb_fm",
      defaultPrecision: 5,
      units: "fm",
    }),
    cip_m_delta_MeV: Object.freeze({
      name: "cip_m_delta_MeV",
      description: "Zero-fit Delta(1232) decuplet pole scale ([5]_{q_0}/[2]_{q_0}^2) m_p (85-dps).",
      symbol: "m_\\Delta(q_0)",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.hadronic_and_constituent_scales.m_Delta_q0_MeV",
      defaultPrecision: 4,
      units: "MeV",
    }),
    cip_m_rho_MeV: Object.freeze({
      name: "cip_m_rho_MeV",
      description: "Zero-fit vector-meson scale sqrt(2/3) m_p (85-dps).",
      symbol: "m_\\rho(q_0)",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.hadronic_and_constituent_scales.m_rho_q0_MeV",
      defaultPrecision: 4,
      units: "MeV",
    }),
    cip_de_hf_MeV: Object.freeze({
      name: "cip_de_hf_MeV",
      description: "Derived Delta(1232) - N chromomagnetic hyperfine splitting m_Delta(q_0) - m_p (85-dps).",
      symbol: "\\Delta E_{\\mathrm{HF}}(q_0)",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.hadronic_and_constituent_scales.delta_E_HF_Delta_minus_N_MeV",
      defaultPrecision: 4,
      units: "MeV",
    }),
    cip_m_q_reeb_MeV: Object.freeze({
      name: "cip_m_q_reeb_MeV",
      description: "Reeb-dressed constituent quark mass (q_0 / 3) m_p (85-dps).",
      symbol: "M_q^{\\mathrm{Reeb}}(q_0)",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.hadronic_and_constituent_scales.M_q_Reeb_MeV",
      defaultPrecision: 4,
      units: "MeV",
    }),
    cip_beta_m_np_1e4: Object.freeze({
      name: "cip_beta_m_np_1e4",
      description: "Derived chiral O(p^4) isovector magnetic polarizability beta_M^(n-p)(q_0) in 10^(-4) fm^3.",
      symbol: "\\beta_M^{n-p}(q_0)/(10^{-4}\\,\\mathrm{fm}^3)",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.unit_exact_inelastic_polarizability_audit.beta_M_n_minus_p_1e4_fm3",
      defaultPrecision: 4,
      units: null,
    }),
    cip_dm_pol_dip4_mrho_MeV: Object.freeze({
      name: "cip_dm_pol_dip4_mrho_MeV",
      description: "Unit-exact dipole-4 polarizability subtraction -(1/(16 pi)) m_rho^4 Delta beta_M / (hbar c)^3 (85-dps).",
      symbol: "\\Delta m_{\\mathrm{pol}}^{(4)}(m_\\rho)",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.unit_exact_inelastic_polarizability_audit.dm_pol_dipole4_at_mRho_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cip_dm_pol_dip4_ld_MeV: Object.freeze({
      name: "cip_dm_pol_dip4_ld_MeV",
      description: "Unit-exact dipole-4 polarizability subtraction -(1/(16 pi)) (Lambda_D^Reeb)^4 Delta beta_M / (hbar c)^3 (85-dps).",
      symbol: "\\Delta m_{\\mathrm{pol}}^{(4)}(\\Lambda_D^{\\mathrm{Reeb}})",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.unit_exact_inelastic_polarizability_audit.dm_pol_dipole4_at_LambdaD_Reeb_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cip_dm_pol_wlcm_dip3_ld_MeV: Object.freeze({
      name: "cip_dm_pol_wlcm_dip3_ld_MeV",
      description: "Unit-exact WLCM dipole-3 polarizability subtraction -(3/(16 pi)) (Lambda_D^Reeb)^4 Delta beta_M / (hbar c)^3 (85-dps).",
      symbol: "\\Delta m_{\\mathrm{pol}}^{(3)}(\\Lambda_D^{\\mathrm{Reeb}})",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.unit_exact_inelastic_polarizability_audit.dm_pol_wlcm_dipole3_at_LambdaD_Reeb_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cip_dm_em_wlcm_tot_MeV: Object.freeze({
      name: "cip_dm_em_wlcm_tot_MeV",
      description: "Total WLCM dipole-3 electromagnetic self-energy (full Born + dipole-3 polarizability + OPE ct, 85-dps).",
      symbol: "\\Delta m_{np}^{\\mathrm{EM,WLCM}}",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.unit_exact_inelastic_polarizability_audit.dm_em_wlcm_dipole3_total_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cip_dm_strong_typeb_MeV: Object.freeze({
      name: "cip_dm_strong_typeb_MeV",
      description: "Four-strand Type-B (3, 1) strong character split (q_0^2 - 1)^4 m_p (85-dps).",
      symbol: "\\Delta m_{np}^{\\mathrm{strong,TypeB}}",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.dm_strong_TypeB_31_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cip_dm_bor_static_MeV: Object.freeze({
      name: "cip_dm_bor_static_MeV",
      description: "Static three-strand Borromean diquark-quadrupole net nucleon split (85-dps).",
      symbol: "\\Delta m_{np}^{\\mathrm{Bor,static}}",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.dm_borromean_13268_static_net_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cip_dm_bor_static_err_keV: Object.freeze({
      name: "cip_dm_bor_static_err_keV",
      description: "Static Borromean net split residual vs CODATA 2022 in keV.",
      symbol: "\\delta_{\\mathrm{static}}^{\\mathrm{Bor}}(\\mathrm{keV})",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.dm_borromean_13268_static_err_keV",
      defaultPrecision: 3,
      units: null,
    }),
    cip_dm_tb_su6_static_MeV: Object.freeze({
      name: "cip_dm_tb_su6_static_MeV",
      description: "Static Type-B (3, 1) strong + Reeb-SU(6) once-subtracted WL elastic Cottingham split (85-dps).",
      symbol: "\\Delta m_{np}^{\\mathrm{TypeB+WL,static}}",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.dm_typeB_plus_WL_SU6_static_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cip_dgg_hf_reeb_keV: Object.freeze({
      name: "cip_dgg_hf_reeb_keV",
      description: "De Rujula-Georgi-Glashow electromagnetic-quadrupole hyperfine recoil shift in keV.",
      symbol: "\\Delta m_{np}^{\\mathrm{HF,EM}}(\\mathrm{keV})",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.dgg_em_quad_hyperfine_recoil_Reeb_keV",
      defaultPrecision: 3,
      units: null,
    }),
    cip_pb_recoil_keV: Object.freeze({
      name: "cip_pb_recoil_keV",
      description: "Pathway B 4-Compton (1/128) Foldy-Darwin recoil shift in keV.",
      symbol: "\\Delta m_{\\mathrm{FD}}^{(\\mathrm{B})}(\\mathrm{keV})",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.pathway_B_borromean_foldy_darwin_4compton.recoil_shift_keV",
      defaultPrecision: 3,
      units: null,
    }),
    cip_pb_dm_np_MeV: Object.freeze({
      name: "cip_pb_dm_np_MeV",
      description: "Pathway B recoil-dressed Borromean Delta m_np (85-dps).",
      symbol: "\\Delta m_{np}^{(\\mathrm{B})}",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.pathway_B_borromean_foldy_darwin_4compton.dm_np_pred_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cip_pb_err_keV: Object.freeze({
      name: "cip_pb_err_keV",
      description: "Pathway B Delta m_np signed residual vs CODATA 2022 in keV.",
      symbol: "\\delta(\\Delta m_{np}^{(\\mathrm{B})})(\\mathrm{keV})",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.pathway_B_borromean_foldy_darwin_4compton.dm_np_err_keV",
      defaultPrecision: 3,
      units: null,
    }),
    cip_pb_rel_pct: Object.freeze({
      name: "cip_pb_rel_pct",
      description: "Pathway B Delta m_np relative residual (%) vs CODATA 2022.",
      symbol: "\\delta(\\Delta m_{np}^{(\\mathrm{B})})(\\%)",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.pathway_B_borromean_foldy_darwin_4compton.dm_np_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    cip_pb_mn_ppm: Object.freeze({
      name: "cip_pb_mn_ppm",
      description: "Pathway B neutron mass relative residual (ppm) vs CODATA 2022.",
      symbol: "\\delta(m_n^{(\\mathrm{B})})(\\mathrm{ppm})",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.pathway_B_borromean_foldy_darwin_4compton.m_n_rel_ppm",
      defaultPrecision: 3,
      units: null,
    }),
    cip_pb_qb_pct: Object.freeze({
      name: "cip_pb_qb_pct",
      description: "Pathway B free-neutron Q_beta relative residual (%) vs CODATA 2022.",
      symbol: "\\delta(Q_{\\beta^-}^{(\\mathrm{B})})(\\%)",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.pathway_B_borromean_foldy_darwin_4compton.q_beta_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    cip_pa1_recoil_keV: Object.freeze({
      name: "cip_pa1_recoil_keV",
      description: "Pathway A1 Reeb-dipole 1/(96 q_0^2) Foldy-Darwin recoil shift in keV.",
      symbol: "\\Delta m_{\\mathrm{FD}}^{(\\mathrm{A1})}(\\mathrm{keV})",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.pathway_A1_typeB_wl_su6_foldy_darwin_reeb.recoil_shift_keV",
      defaultPrecision: 3,
      units: null,
    }),
    cip_pa1_dm_np_MeV: Object.freeze({
      name: "cip_pa1_dm_np_MeV",
      description: "Pathway A1 recoil-dressed Type-B + Reeb-SU(6) Cottingham Delta m_np (85-dps).",
      symbol: "\\Delta m_{np}^{(\\mathrm{A1})}",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.pathway_A1_typeB_wl_su6_foldy_darwin_reeb.dm_np_pred_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cip_pa1_err_keV: Object.freeze({
      name: "cip_pa1_err_keV",
      description: "Pathway A1 Delta m_np signed residual vs CODATA 2022 in keV.",
      symbol: "\\delta(\\Delta m_{np}^{(\\mathrm{A1})})(\\mathrm{keV})",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.pathway_A1_typeB_wl_su6_foldy_darwin_reeb.dm_np_err_keV",
      defaultPrecision: 3,
      units: null,
    }),
    cip_pa1_rel_pct: Object.freeze({
      name: "cip_pa1_rel_pct",
      description: "Pathway A1 Delta m_np relative residual (%) vs CODATA 2022.",
      symbol: "\\delta(\\Delta m_{np}^{(\\mathrm{A1})})(\\%)",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.pathway_A1_typeB_wl_su6_foldy_darwin_reeb.dm_np_rel_pct",
      defaultPrecision: 4,
      units: null,
    }),
    cip_pa1_mn_ppm: Object.freeze({
      name: "cip_pa1_mn_ppm",
      description: "Pathway A1 neutron mass relative residual (ppm) vs CODATA 2022.",
      symbol: "\\delta(m_n^{(\\mathrm{A1})})(\\mathrm{ppm})",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.pathway_A1_typeB_wl_su6_foldy_darwin_reeb.m_n_rel_ppm",
      defaultPrecision: 3,
      units: null,
    }),
    cip_pa1_qb_pct: Object.freeze({
      name: "cip_pa1_qb_pct",
      description: "Pathway A1 free-neutron Q_beta relative residual (%) vs CODATA 2022.",
      symbol: "\\delta(Q_{\\beta^-}^{(\\mathrm{A1})})(\\%)",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.pathway_A1_typeB_wl_su6_foldy_darwin_reeb.q_beta_rel_pct",
      defaultPrecision: 4,
      units: null,
    }),
    cip_pa2_dm_np_MeV: Object.freeze({
      name: "cip_pa2_dm_np_MeV",
      description: "Pathway A2 4-Compton Foldy-Darwin recoil-dressed Type-B + Reeb-SU(6) Cottingham Delta m_np (85-dps).",
      symbol: "\\Delta m_{np}^{(\\mathrm{A2})}",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.pathway_A2_typeB_wl_su6_foldy_darwin_4compton.dm_np_pred_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cip_pa2_err_keV: Object.freeze({
      name: "cip_pa2_err_keV",
      description: "Pathway A2 Delta m_np signed residual vs CODATA 2022 in keV.",
      symbol: "\\delta(\\Delta m_{np}^{(\\mathrm{A2})})(\\mathrm{keV})",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.pathway_A2_typeB_wl_su6_foldy_darwin_4compton.dm_np_err_keV",
      defaultPrecision: 3,
      units: null,
    }),
    cip_pa2_rel_pct: Object.freeze({
      name: "cip_pa2_rel_pct",
      description: "Pathway A2 Delta m_np relative residual (%) vs CODATA 2022.",
      symbol: "\\delta(\\Delta m_{np}^{(\\mathrm{A2})})(\\%)",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.pathway_A2_typeB_wl_su6_foldy_darwin_4compton.dm_np_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    cip_pa2_mn_ppm: Object.freeze({
      name: "cip_pa2_mn_ppm",
      description: "Pathway A2 neutron mass relative residual (ppm) vs CODATA 2022.",
      symbol: "\\delta(m_n^{(\\mathrm{A2})})(\\mathrm{ppm})",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.pathway_A2_typeB_wl_su6_foldy_darwin_4compton.m_n_rel_ppm",
      defaultPrecision: 3,
      units: null,
    }),
    cip_pa2_qb_pct: Object.freeze({
      name: "cip_pa2_qb_pct",
      description: "Pathway A2 free-neutron Q_beta relative residual (%) vs CODATA 2022.",
      symbol: "\\delta(Q_{\\beta^-}^{(\\mathrm{A2})})(\\%)",
      witnessFile: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
      witnessPath: "data.breit_darwin_and_foldy_darwin_sub_kev_closures.pathway_A2_typeB_wl_su6_foldy_darwin_4compton.q_beta_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    muon_n5_q0_85dps: Object.freeze({
      name: "muon_n5_q0_85dps",
      description: "Proton-calibrated deformation modulus q_0 at 85 decimal places.",
      symbol: "q_0",
      witnessFile: "computations/probes/muon-n5-connector-and-frechet-probe.witness.json",
      witnessPath: "data.stage_t2_proton_pin_frechet_jacobian.q0_proton_85dps",
      defaultPrecision: 8,
      units: null,
    }),
    muon_n5_M_mu_bare: Object.freeze({
      name: "muon_n5_M_mu_bare",
      description: "Bare figure-eight muon-to-electron carrier Vol(4_1)/hbar_q^2 at q_0.",
      symbol: "M_\\mu(q_0)",
      witnessFile: "computations/probes/muon-n5-connector-and-frechet-probe.witness.json",
      witnessPath: "data.stage_t2_proton_pin_frechet_jacobian.M_mu_bare_ratio_85dps",
      defaultPrecision: 9,
      units: null,
    }),
    muon_n5_C_p_q0: Object.freeze({
      name: "muon_n5_C_p_q0",
      description: "Canonical Borromean proton carrier C_p(q_0) = 2(4 + h_0^2 - 3h_0^4 - h_0^6)(h_0^2 + 3)/(q_0^2(q_0^2 + 1)).",
      symbol: "C_p(q_0)",
      witnessFile: "computations/probes/muon-n5-connector-and-frechet-probe.witness.json",
      witnessPath: "data.stage_t2_proton_pin_frechet_jacobian.C_p_borromean_carrier_85dps",
      defaultPrecision: 8,
      units: null,
    }),
    muon_n5_d_ln_M_mu_dq: Object.freeze({
      name: "muon_n5_d_ln_M_mu_dq",
      description: "Logarithmic derivative d(ln M_mu)/dq = -2/(q_0(q_0 - 1)) at q_0.",
      symbol: "(d\\ln M_\\mu/dq)_{q_0}",
      witnessFile: "computations/probes/muon-n5-connector-and-frechet-probe.witness.json",
      witnessPath: "data.stage_t2_proton_pin_frechet_jacobian.d_ln_M_mu_dq_85dps",
      defaultPrecision: 7,
      units: null,
    }),
    muon_n5_q0_d_ln_Cp_dq: Object.freeze({
      name: "muon_n5_q0_d_ln_Cp_dq",
      description: "Dimensionless effective exponent q_0 d(ln C_p)/dq at q_0.",
      symbol: "q_0(d\\ln C_p/dq)_{q_0}",
      witnessFile: "computations/probes/muon-n5-connector-and-frechet-probe.witness.json",
      witnessPath: "data.stage_t2_proton_pin_frechet_jacobian.q0_d_ln_C_p_dq_effective_exponent",
      defaultPrecision: 5,
      units: null,
    }),
    muon_n5_eta_p: Object.freeze({
      name: "muon_n5_eta_p",
      description: "Proton-carrier logarithmic slope ratio eta_p = -(q_0(q_0 - 1)/2) d(ln C_p)/dq at q_0.",
      symbol: "\\eta_p",
      witnessFile: "computations/probes/muon-n5-connector-and-frechet-probe.witness.json",
      witnessPath: "data.stage_t2_proton_pin_frechet_jacobian.eta_p_carrier_elasticity_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    muon_n5_J_frozen: Object.freeze({
      name: "muon_n5_J_frozen",
      description: "Frozen-carrier sensitivity 12 / (m_p/m_e + 12).",
      symbol: "J_{\\mu,12}^{(0)}",
      witnessFile: "computations/probes/muon-n5-connector-and-frechet-probe.witness.json",
      witnessPath: "data.stage_t2_proton_pin_frechet_jacobian.J_mu_12_frozen_carrier_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    muon_n5_J_exact: Object.freeze({
      name: "muon_n5_J_exact",
      description: "Exact proton-calibrated Frechet elasticity J_{mu,12} = (12/(m_p/m_e + 12))/(1 + eta_p).",
      symbol: "J_{\\mu,12}",
      witnessFile: "computations/probes/muon-n5-connector-and-frechet-probe.witness.json",
      witnessPath: "data.stage_t2_proton_pin_frechet_jacobian.J_mu_12_exact_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    muon_n5_K12_target_direct: Object.freeze({
      name: "muon_n5_K12_target_direct",
      description: "Effective constant K_12 matching direct CODATA-2022 m_mu.",
      symbol: "K_{12}^{\\mathrm{target}}",
      witnessFile: "computations/probes/muon-n5-connector-and-frechet-probe.witness.json",
      witnessPath: "data.counterterm_11p99955_and_type_b_consistency.K12_exact_for_codata_direct_MeV",
      defaultPrecision: 9,
      units: null,
    }),
    muon_n5_delta12_target_direct: Object.freeze({
      name: "muon_n5_delta12_target_direct",
      description: "Required counterterm subtraction delta_12 = 12 - K_12^target for direct CODATA-2022 m_mu.",
      symbol: "\\delta_{12}^{\\mathrm{target}}",
      witnessFile: "computations/probes/muon-n5-connector-and-frechet-probe.witness.json",
      witnessPath: "data.counterterm_11p99955_and_type_b_consistency.delta_12_exact_for_codata_direct_MeV",
      defaultPrecision: 6,
      units: null,
    }),

    // ── Wave-6B Weinberg-Locked Type-I Seesaw & Radical-Free Bring-A4 PMNS Mixing (85 dps) ──
    w6s6_q0_85dps: Object.freeze({
      name: "w6s6_q0_85dps",
      description: "Proton-pinned aether modulus q_0 evaluated at 85 decimal places.",
      symbol: "q_0",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.calibration_and_weinberg_locked_scales.q0_proton_85dps",
      defaultPrecision: 10,
      units: null,
    }),
    w6s6_mr_k14_gev: Object.freeze({
      name: "w6s6_mr_k14_gev",
      description: "Weinberg-locked Sweedler 7-hop B - L parity scale M_R^{(k=14)}(q_0) in GeV.",
      symbol: "M_R^{(k=14)}(q_0)",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.calibration_and_weinberg_locked_scales.MR_Sweedler_k14_GeV_85dps",
      defaultPrecision: 4,
      units: "GeV",
    }),
    w6s6_mr_k12_gev: Object.freeze({
      name: "w6s6_mr_k12_gev",
      description: "Lower Sweedler 6-hop B - L scale M_R^{(k=12)}(q_0) in GeV.",
      symbol: "M_R^{(k=12)}(q_0)",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.calibration_and_weinberg_locked_scales.MR_Sweedler_k12_GeV_85dps",
      defaultPrecision: 4,
      units: "GeV",
    }),
    w6s6_w5_sin2_mz: Object.freeze({
      name: "w6s6_w5_sin2_mz",
      description: "One-loop MS-bar sin^2 theta_W(M_Z) locked by M_R^{(k=14)}(q_0).",
      symbol: "\\sin^2\\theta_W(M_Z)",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.calibration_and_weinberg_locked_scales.wave5_locked_sin2_thetaW_MZ_1loop_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    w6s6_s1_sqrt_dm31_ev: Object.freeze({
      name: "w6s6_s1_sqrt_dm31_ev",
      description: "Type-I seesaw atmospheric mass scale sqrt(Delta m_31^2) in eV for Arm S1.",
      symbol: "\\sqrt{\\Delta m_{31}^2}",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.weinberg_locked_type_i_seesaw_spectrum.arms.Arm_S1_MR_k14_q0_framed_tau_Hecke4h2.sqrt_dm31_eV_85dps",
      defaultPrecision: 5,
      units: "eV",
    }),
    w6s6_s1_dm31_ev2: Object.freeze({
      name: "w6s6_s1_dm31_ev2",
      description: "Type-I seesaw atmospheric squared splitting Delta m_31^2 in eV^2 for Arm S1.",
      symbol: "\\Delta m_{31}^2",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.weinberg_locked_type_i_seesaw_spectrum.arms.Arm_S1_MR_k14_q0_framed_tau_Hecke4h2.dm31_sq_eV2_85dps",
      defaultPrecision: 5,
      units: null,
    }),
    w6s6_s1_dm31_rel_pct: Object.freeze({
      name: "w6s6_s1_dm31_rel_pct",
      description: "Relative residual (%) of Arm S1 Delta m_31^2 vs NuFIT 6.0 normal ordering.",
      symbol: "\\delta(\\Delta m_{31}^2)(\\%)",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.weinberg_locked_type_i_seesaw_spectrum.arms.Arm_S1_MR_k14_q0_framed_tau_Hecke4h2.dm31_sq_rel_pct_vs_nufit60",
      defaultPrecision: 3,
      units: null,
    }),
    w6s6_s1_dm21_ev2: Object.freeze({
      name: "w6s6_s1_dm21_ev2",
      description: "Type-I seesaw solar squared splitting Delta m_21^2 in eV^2 for Arm S1.",
      symbol: "\\Delta m_{21}^2",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.weinberg_locked_type_i_seesaw_spectrum.arms.Arm_S1_MR_k14_q0_framed_tau_Hecke4h2.dm21_sq_eV2_85dps",
      defaultPrecision: 4,
      units: null,
    }),
    w6s6_s1_ratio_21_31: Object.freeze({
      name: "w6s6_s1_ratio_21_31",
      description: "Zero-fit 16 h_0^4 solar-to-atmospheric splitting ratio Delta m_21^2 / Delta m_31^2.",
      symbol: "\\Delta m_{21}^2 / \\Delta m_{31}^2",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.weinberg_locked_type_i_seesaw_spectrum.arms.Arm_S1_MR_k14_q0_framed_tau_Hecke4h2.dm21_over_dm31_ratio_85dps",
      defaultPrecision: 5,
      units: null,
    }),
    w6s6_s1_sum_mnu_ev: Object.freeze({
      name: "w6s6_s1_sum_mnu_ev",
      description: "Normal-ordering neutrino mass sum sum m_nu in eV for Arm S1.",
      symbol: "\\sum m_\\nu",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.weinberg_locked_type_i_seesaw_spectrum.arms.Arm_S1_MR_k14_q0_framed_tau_Hecke4h2.sum_m_nu_eV_85dps",
      defaultPrecision: 4,
      units: "eV",
    }),
    w6s6_s2_sqrt_dm31_ev: Object.freeze({
      name: "w6s6_s2_sqrt_dm31_ev",
      description: "Type-I seesaw atmospheric mass scale sqrt(Delta m_31^2) in eV for bare m_tau Arm S2.",
      symbol: "\\sqrt{\\Delta m_{31}^2}^{(0)}",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.weinberg_locked_type_i_seesaw_spectrum.arms.Arm_S2_MR_k14_bare_tau_Hecke4h2.sqrt_dm31_eV_85dps",
      defaultPrecision: 5,
      units: "eV",
    }),
    w6s6_c1_th13_deg: Object.freeze({
      name: "w6s6_c1_th13_deg",
      description: "PMNS reactor angle theta_13 (deg) for bare 1x Fritzsch sqrt(m_e / m_mu) Arm C1.",
      symbol: "\\theta_{13}^{(\\mathrm{C1})}",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.bring_a4_tbm_and_charged_lepton_pmns.arms.PMNS_C1_bare_Fritzsch_sqrt_me_mmu.theta13_PMNS_deg_85dps",
      defaultPrecision: 4,
      units: "deg",
    }),
    w6s6_c2_th13_deg: Object.freeze({
      name: "w6s6_c2_th13_deg",
      description: "PMNS reactor angle theta_13 (deg) for single-sided sqrt(3 m_e / m_mu) Arm C2.",
      symbol: "\\theta_{13}^{(\\mathrm{C2})}",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.bring_a4_tbm_and_charged_lepton_pmns.arms.PMNS_C2_single_sqrt3_GJ_Clebsch.theta13_PMNS_deg_85dps",
      defaultPrecision: 4,
      units: "deg",
    }),
    w6s6_c3_sin2_th13: Object.freeze({
      name: "w6s6_c3_sin2_th13",
      description: "PMNS reactor mixing sin^2 theta_13 for reciprocal 3x Georgi-Jarlskog Arm C3.",
      symbol: "\\sin^2\\theta_{13}^{(\\mathrm{C3})}",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.bring_a4_tbm_and_charged_lepton_pmns.arms.PMNS_C3_reciprocal_3x_GJ_Clebsch.sin2_theta13_PMNS_85dps",
      defaultPrecision: 5,
      units: null,
    }),
    w6s6_c3_th13_deg: Object.freeze({
      name: "w6s6_c3_th13_deg",
      description: "PMNS reactor angle theta_13 (deg) for reciprocal 3x Georgi-Jarlskog Arm C3.",
      symbol: "\\theta_{13}^{(\\mathrm{C3})}",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.bring_a4_tbm_and_charged_lepton_pmns.arms.PMNS_C3_reciprocal_3x_GJ_Clebsch.theta13_PMNS_deg_85dps",
      defaultPrecision: 4,
      units: "deg",
    }),
    w6s6_c3_th13_pull: Object.freeze({
      name: "w6s6_c3_th13_pull",
      description: "Pull (sigma) of Arm C3 theta_13 vs PDG 2024 8.53 +/- 0.13 deg.",
      symbol: "z(\\theta_{13}^{(\\mathrm{C3})})",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.bring_a4_tbm_and_charged_lepton_pmns.arms.PMNS_C3_reciprocal_3x_GJ_Clebsch.theta13_pull_sigma_vs_pdg2024",
      defaultPrecision: 3,
      units: null,
    }),
    w6s6_c4_th13_deg: Object.freeze({
      name: "w6s6_c4_th13_deg",
      description: "PMNS reactor angle theta_13 (deg) for balanced Hecke skein h_0 Arm C4.",
      symbol: "\\theta_{13}^{(\\mathrm{C4})}",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.bring_a4_tbm_and_charged_lepton_pmns.arms.PMNS_C4_hecke_skein_h0.theta13_PMNS_deg_85dps",
      defaultPrecision: 4,
      units: "deg",
    }),
    w6s6_c3_sin2_th12_tm2: Object.freeze({
      name: "w6s6_c3_sin2_th12_tm2",
      description: "Trimaximal TM_2 solar mixing sin^2 theta_12 at orthogonal Bring phase phi_e = pi/2.",
      symbol: "\\sin^2\\theta_{12}^{\\mathrm{TM}_2}",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.bring_a4_tbm_and_charged_lepton_pmns.arms.PMNS_C3_reciprocal_3x_GJ_Clebsch.sin2_theta12_TM2_orth_85dps",
      defaultPrecision: 5,
      units: null,
    }),
    w6s6_c3_sin2_th12_z5: Object.freeze({
      name: "w6s6_c3_sin2_th12_z5",
      description: "Solar mixing sin^2 theta_12 at Bring Z_5 pentagonal phase phi_e = 2 pi / 5.",
      symbol: "\\sin^2\\theta_{12}^{(\\mathbb{Z}_5)}",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.bring_a4_tbm_and_charged_lepton_pmns.arms.PMNS_C3_reciprocal_3x_GJ_Clebsch.sin2_theta12_bring_z5_2pi5_85dps",
      defaultPrecision: 5,
      units: null,
    }),
    w6s6_c3_th23_lo_deg: Object.freeze({
      name: "w6s6_c3_th23_lo_deg",
      description: "Atmospheric angle theta_23 (deg, lower octant) for Arm C3.",
      symbol: "\\theta_{23,<}",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.bring_a4_tbm_and_charged_lepton_pmns.arms.PMNS_C3_reciprocal_3x_GJ_Clebsch.theta23_lower_octant_deg_85dps",
      defaultPrecision: 4,
      units: "deg",
    }),
    w6s6_c3_th23_hi_deg: Object.freeze({
      name: "w6s6_c3_th23_hi_deg",
      description: "Atmospheric angle theta_23 (deg, upper octant) for Arm C3.",
      symbol: "\\theta_{23,>}",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.bring_a4_tbm_and_charged_lepton_pmns.arms.PMNS_C3_reciprocal_3x_GJ_Clebsch.theta23_upper_octant_deg_85dps",
      defaultPrecision: 4,
      units: "deg",
    }),
    w6s6_c3_jcp_orth: Object.freeze({
      name: "w6s6_c3_jcp_orth",
      description: "Leptonic Jarlskog CP invariant J_CP^PMNS at orthogonal Bring phase phi_e = pi/2 (delta_CP = 270 deg).",
      symbol: "J_{\\mathrm{CP}}^{\\mathrm{PMNS}}",
      witnessFile: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
      witnessPath: "data.bring_a4_tbm_and_charged_lepton_pmns.arms.PMNS_C3_reciprocal_3x_GJ_Clebsch.J_CP_PMNS_orth_85dps",
      defaultPrecision: 5,
      units: null,
    }),
    muon_n5_type_b_dk: Object.freeze({
      name: "muon_n5_type_b_dk",
      description: "Zero-parameter Type-B four-strand Markov boundary counterterm delta_k(q_0) = -(1/3) tr_M(P_1)(8G).",
      symbol: "\\delta k(q_0)",
      witnessFile: "computations/probes/muon-n5-connector-and-frechet-probe.witness.json",
      witnessPath: "data.counterterm_11p99955_and_type_b_consistency.type_b_delta_k_at_q0_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    muon_n5_type_b_12mdk: Object.freeze({
      name: "muon_n5_type_b_12mdk",
      description: "Type-B shifted constant 12 - delta_k(q_0).",
      symbol: "12 - \\delta k(q_0)",
      witnessFile: "computations/probes/muon-n5-connector-and-frechet-probe.witness.json",
      witnessPath: "data.counterterm_11p99955_and_type_b_consistency.type_b_twelve_minus_delta_k_85dps",
      defaultPrecision: 9,
      units: null,
    }),
    muon_n5_bare_rel_ppb: Object.freeze({
      name: "muon_n5_bare_rel_ppb",
      description: "Bare muon relative residual in parts per billion against m_e*(m_mu/m_e)_CODATA.",
      symbol: "\\delta_{\\mathrm{bare}}(\\mathrm{ppb})",
      witnessFile: "computations/probes/muon-n5-connector-and-frechet-probe.witness.json",
      witnessPath: "data.counterterm_11p99955_and_type_b_consistency.bare_rel_ppb_vs_ratio",
      defaultPrecision: 6,
      units: null,
    }),
    muon_n5_type_b_rel_ppb: Object.freeze({
      name: "muon_n5_type_b_rel_ppb",
      description: "Nonlinear Type-B pole-corrected muon relative residual (ppb) vs direct CODATA-2022 m_mu.",
      symbol: "\\delta_{\\mathrm{TypeB}}(\\mathrm{ppb})",
      witnessFile: "computations/probes/muon-n5-connector-and-frechet-probe.witness.json",
      witnessPath: "data.counterterm_11p99955_and_type_b_consistency.type_b_nonlinear_rel_ppb_direct",
      defaultPrecision: 4,
      units: null,
    }),
    muon_n5_type_b_pull_sigma: Object.freeze({
      name: "muon_n5_type_b_pull_sigma",
      description: "Nonlinear Type-B pole-corrected muon pull vs direct CODATA-2022 m_mu uncertainty.",
      symbol: "z_{\\mathrm{exp}}(m_\\mu)",
      witnessFile: "computations/probes/muon-n5-connector-and-frechet-probe.witness.json",
      witnessPath: "data.counterterm_11p99955_and_type_b_consistency.type_b_nonlinear_pull_sigma_direct",
      defaultPrecision: 2,
      units: null,
    }),
    muon_n5_frechet_rel_ppb: Object.freeze({
      name: "muon_n5_frechet_rel_ppb",
      description: "First-order linear Frechet J_{mu,12}-predicted muon residual (ppb) under Type-B counterterm.",
      symbol: "\\delta_{\\mathrm{Fr\\acute{e}chet}}(\\mathrm{ppb})",
      witnessFile: "computations/probes/muon-n5-connector-and-frechet-probe.witness.json",
      witnessPath: "data.counterterm_11p99955_and_type_b_consistency.type_b_linear_frechet_residual_ppb_direct",
      defaultPrecision: 4,
      units: null,
    }),
    muon_n5_li2q_neg_fbor: Object.freeze({
      name: "muon_n5_li2q_neg_fbor",
      description: "Symmetric Habiro q-dilogarithm Li_2^q(-F_Bor(q_0)) evaluated via Euler-Habiro pre-folding.",
      symbol: "\\mathrm{Li}_2^q(-F_{\\mathrm{Bor}}(q_0))",
      witnessFile: "computations/probes/muon-n5-connector-and-frechet-probe.witness.json",
      witnessPath: "data.counterterm_11p99955_and_type_b_consistency.li2q_neg_F_Bor_accelerated_85dps",
      defaultPrecision: 6,
      units: null,
    }),

    // ── Wave-5 Two-Stage Left-Right Chiral / Type-B Weinberg RG & Bottle-vs-Beam tau_n Discriminator (85 dps) ──
    w5e5_q0_85dps: Object.freeze({
      name: "w5e5_q0_85dps",
      description: "Proton-pinned aether modulus q_0 evaluated at 85 decimal places.",
      symbol: "q_0",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.calibration_and_electroweak_scales.q0_proton_85dps",
      defaultPrecision: 10,
      units: null,
    }),
    w5e5_inv_aem_mz_qou: Object.freeze({
      name: "w5e5_inv_aem_mz_qou",
      description: "Internal QOU vacuum-polarized inverse electromagnetic coupling alpha_EM^{-1}(M_Z; q_0).",
      symbol: "\\alpha_{\\mathrm{EM}}^{-1}(M_Z; q_0)",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.calibration_and_electroweak_scales.inv_alpha_EM_MZ_qou_internal_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    w5e5_sin2_onshell_qou: Object.freeze({
      name: "w5e5_sin2_onshell_qou",
      description: "Sirlin on-shell weak mixing ratio 1 - M_W(q_0)^2 / M_Z(q_0)^2.",
      symbol: "\\sin^2\\theta_W^{\\mathrm{OS}}(q_0)",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.calibration_and_electroweak_scales.sin2_thetaW_onshell_qou_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    w5e5_desert_nh1_k18_sin2: Object.freeze({
      name: "w5e5_desert_nh1_k18_sin2",
      description: "Single-desert N_H=1 1-loop MS-bar sin^2 theta_W(M_Z) at Sweedler step k = 18.",
      symbol: "\\sin^2\\theta_W^{\\mathrm{SM1,k18}}(M_Z)",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.single_desert_nh1_vs_nh2_baselines.single_desert_NH1_Sweedler_k18.sin2_thetaW_MZ_1loop",
      defaultPrecision: 6,
      units: null,
    }),
    w5e5_desert_nh1_k18_as: Object.freeze({
      name: "w5e5_desert_nh1_k18_as",
      description: "Single-desert N_H=1 1-loop strong coupling alpha_s(M_Z) at Sweedler step k = 18.",
      symbol: "\\alpha_s^{\\mathrm{SM1,k18}}(M_Z)",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.single_desert_nh1_vs_nh2_baselines.single_desert_NH1_Sweedler_k18.alpha_s_MZ_1loop",
      defaultPrecision: 4,
      units: null,
    }),
    w5e5_desert_nh2_k18_sin2: Object.freeze({
      name: "w5e5_desert_nh2_k18_sin2",
      description: "Single-desert N_H=2 Type-B Higgs 1-loop MS-bar sin^2 theta_W(M_Z) at Sweedler step k = 18.",
      symbol: "\\sin^2\\theta_W^{\\mathrm{SM2,k18}}(M_Z)",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.single_desert_nh1_vs_nh2_baselines.single_desert_NH2_Sweedler_k18.sin2_thetaW_MZ_1loop",
      defaultPrecision: 6,
      units: null,
    }),
    w5e5_desert_nh2_k18_as: Object.freeze({
      name: "w5e5_desert_nh2_k18_as",
      description: "Single-desert N_H=2 Type-B Higgs 1-loop strong coupling alpha_s(M_Z) at Sweedler step k = 18.",
      symbol: "\\alpha_s^{\\mathrm{SM2,k18}}(M_Z)",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.single_desert_nh1_vs_nh2_baselines.single_desert_NH2_Sweedler_k18.alpha_s_MZ_1loop",
      defaultPrecision: 4,
      units: null,
    }),
    w5e5_mr_k14_gev: Object.freeze({
      name: "w5e5_mr_k14_gev",
      description: "Pre-existing Sweedler 7-hop intermediate chiral scale M_R(q_0) = M_Z(q_0)(q_0^2 - 1)^{-14} in GeV.",
      symbol: "M_R^{(k=14)}(q_0)",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.calibration_and_electroweak_scales.pre_existing_MR_candidates_GeV.MR_Sweedler_k14_7hop.GeV_85dps",
      defaultPrecision: 4,
      units: "GeV",
    }),
    w5e5_mu_lewb_gev: Object.freeze({
      name: "w5e5_mu_lewb_gev",
      description: "Pre-existing cubic Weinberg UV scale Lambda_EWB(q_0) = v_EW(q_0)^5 / (m_e m_p(q_0)^3) in GeV.",
      symbol: "\\Lambda_{\\mathrm{EWB}}(q_0)",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.calibration_and_electroweak_scales.pre_existing_MU_candidates_GeV.MU_Lambda_EWB_cubic.GeV_85dps",
      defaultPrecision: 4,
      units: "GeV",
    }),
    w5e5_lr_trip_nh2_sin2_1l: Object.freeze({
      name: "w5e5_lr_trip_nh2_sin2_1l",
      description: "Two-stage Mohapatra-Senjanovic seesaw LR + N_H=2 Type-B Higgs 1-loop MS-bar sin^2 theta_W(M_Z) at (k_R=14, Lambda_EWB).",
      symbol: "\\sin^2\\theta_W^{\\mathrm{LR},1\\ell}(M_Z)",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.two_stage_chiral_threshold_running.headline_pre_existing_scale_pairs.triplet_seesaw_NH2_k14_to_Lambda_EWB.route_b_qou_ir_aem.sin2_thetaW_MZ_1loop",
      defaultPrecision: 6,
      units: null,
    }),
    w5e5_lr_trip_nh2_sin2_1l_rel_pct: Object.freeze({
      name: "w5e5_lr_trip_nh2_sin2_1l_rel_pct",
      description: "Relative residual (%) of 1-loop two-stage seesaw LR + N_H=2 sin^2 theta_W(M_Z) vs PDG 2024.",
      symbol: "\\delta\\sin^2\\theta_W^{1\\ell}(\\%)",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.two_stage_chiral_threshold_running.headline_pre_existing_scale_pairs.triplet_seesaw_NH2_k14_to_Lambda_EWB.route_b_qou_ir_aem.sin2_thetaW_MZ_1loop_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    w5e5_lr_trip_nh2_sin2_2l: Object.freeze({
      name: "w5e5_lr_trip_nh2_sin2_2l",
      description: "Closed-form 2-loop leading-log MS-bar sin^2 theta_W(M_Z) for seesaw LR + N_H=2 at (k_R=14, Lambda_EWB).",
      symbol: "\\sin^2\\theta_W^{\\mathrm{LR},2\\ell}(M_Z)",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.two_stage_chiral_threshold_running.headline_pre_existing_scale_pairs.triplet_seesaw_NH2_k14_to_Lambda_EWB.route_b_qou_ir_aem.sin2_thetaW_MZ_2loop_ll",
      defaultPrecision: 6,
      units: null,
    }),
    w5e5_lr_trip_nh2_as_1l: Object.freeze({
      name: "w5e5_lr_trip_nh2_as_1l",
      description: "1-loop strong coupling alpha_s(M_Z) for seesaw LR + N_H=2 at (k_R=14, Lambda_EWB).",
      symbol: "\\alpha_s^{\\mathrm{LR},1\\ell}(M_Z)",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.two_stage_chiral_threshold_running.headline_pre_existing_scale_pairs.triplet_seesaw_NH2_k14_to_Lambda_EWB.route_b_qou_ir_aem.alpha_s_MZ_1loop",
      defaultPrecision: 5,
      units: null,
    }),
    w5e5_lr_trip_nh2_as_2l: Object.freeze({
      name: "w5e5_lr_trip_nh2_as_2l",
      description: "2-loop leading-log strong coupling alpha_s(M_Z) for seesaw LR + N_H=2 at (k_R=14, Lambda_EWB).",
      symbol: "\\alpha_s^{\\mathrm{LR},2\\ell}(M_Z)",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.two_stage_chiral_threshold_running.headline_pre_existing_scale_pairs.triplet_seesaw_NH2_k14_to_Lambda_EWB.route_b_qou_ir_aem.alpha_s_MZ_2loop_ll",
      defaultPrecision: 5,
      units: null,
    }),
    w5e5_lr_trip_nh2_as_2l_rel_pct: Object.freeze({
      name: "w5e5_lr_trip_nh2_as_2l_rel_pct",
      description: "Relative residual (%) of 2-loop leading-log strong coupling alpha_s(M_Z) vs PDG 2024.",
      symbol: "\\delta\\alpha_s^{2\\ell}(\\%)",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.two_stage_chiral_threshold_running.headline_pre_existing_scale_pairs.triplet_seesaw_NH2_k14_to_Lambda_EWB.route_b_qou_ir_aem.alpha_s_MZ_2loop_ll_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    w5e5_lr_doub_nh2_sin2_1l: Object.freeze({
      name: "w5e5_lr_doub_nh2_sin2_1l",
      description: "Two-stage Senjanovic-Mohapatra doublet LR + N_H=2 1-loop MS-bar sin^2 theta_W(M_Z) at (k_R=15, Seesaw_k12).",
      symbol: "\\sin^2\\theta_W^{\\mathrm{LR-2},1\\ell}(M_Z)",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.two_stage_chiral_threshold_running.headline_pre_existing_scale_pairs.doublet_lr_NH2_k15_to_Seesaw_k12.route_b_qou_ir_aem.sin2_thetaW_MZ_1loop",
      defaultPrecision: 6,
      units: null,
    }),
    w5e5_lr_doub_nh2_as_2l: Object.freeze({
      name: "w5e5_lr_doub_nh2_as_2l",
      description: "Two-stage Senjanovic-Mohapatra doublet LR + N_H=2 2-loop leading-log alpha_s(M_Z) at (k_R=15, Seesaw_k12).",
      symbol: "\\alpha_s^{\\mathrm{LR-2},2\\ell}(M_Z)",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.two_stage_chiral_threshold_running.headline_pre_existing_scale_pairs.doublet_lr_NH2_k15_to_Seesaw_k12.route_b_qou_ir_aem.alpha_s_MZ_2loop_ll",
      defaultPrecision: 5,
      units: null,
    }),
    w5e5_route_a_k12_sin2_1l: Object.freeze({
      name: "w5e5_route_a_k12_sin2_1l",
      description: "Pure UV-to-IR Kashaev Route-A 1-loop MS-bar sin^2 theta_W(M_Z) at (k_R=12, Lambda_EWB).",
      symbol: "\\sin^2\\theta_W^{\\mathrm{RouteA}}(M_Z)",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.two_stage_chiral_threshold_running.headline_pre_existing_scale_pairs.triplet_seesaw_NH1_k12_to_Lambda_EWB.route_a_kashaev_uv.sin2_thetaW_MZ_1loop",
      defaultPrecision: 6,
      units: null,
    }),
    w5e5_tau_n_qcg_s: Object.freeze({
      name: "w5e5_tau_n_qcg_s",
      description: "Locked zero-fit correlated 3x3 skew-Cayley + q-CG free-neutron lifetime tau_n^*(q_0) in seconds.",
      symbol: "\\tau_n^\\star(q_0)_{q\\mathrm{CG}}",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.bottle_vs_beam_neutron_lifetime_discriminator.tau_n_star_3x3_qcg_s_85dps",
      defaultPrecision: 6,
      units: "s",
    }),
    w5e5_tau_n_ag2_s: Object.freeze({
      name: "w5e5_tau_n_ag2_s",
      description: "Correlated 2x2 Ademollo-Gatto Pade + q-CG free-neutron lifetime tau_n^*(q_0) in seconds.",
      symbol: "\\tau_n^\\star(q_0)_{\\mathrm{AG2}}",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.bottle_vs_beam_neutron_lifetime_discriminator.tau_n_star_ag2_qcg_s_85dps",
      defaultPrecision: 6,
      units: "s",
    }),
    w5e5_tau_n_sym3_s: Object.freeze({
      name: "w5e5_tau_n_sym3_s",
      description: "Bare one-body Sym^3 axial free-neutron lifetime tau_n(q_0) in seconds.",
      symbol: "\\tau_n(q_0)_{\\mathrm{Sym}^3}",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.bottle_vs_beam_neutron_lifetime_discriminator.tau_n_star_3x3_sym3_s_85dps",
      defaultPrecision: 6,
      units: "s",
    }),
    w5e5_tau_n_bottle_rel_pct: Object.freeze({
      name: "w5e5_tau_n_bottle_rel_pct",
      description: "Relative difference (%) of tau_n^*(q_0)_{qCG} vs PDG 2024 bottle average 878.4 s.",
      symbol: "\\delta_{\\mathrm{bottle}}\\tau_n^\\star(\\%)",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.bottle_vs_beam_neutron_lifetime_discriminator.tau_3x3_qcg_rel_pct_vs_pdg_bottle",
      defaultPrecision: 3,
      units: null,
    }),
    w5e5_tau_n_beam_rel_pct: Object.freeze({
      name: "w5e5_tau_n_beam_rel_pct",
      description: "Relative difference (%) of tau_n^*(q_0)_{qCG} vs NIST cold-neutron beam 887.7 s.",
      symbol: "\\delta_{\\mathrm{beam}}\\tau_n^\\star(\\%)",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.bottle_vs_beam_neutron_lifetime_discriminator.tau_3x3_qcg_rel_pct_vs_nist_beam",
      defaultPrecision: 3,
      units: null,
    }),
    w5e5_tau_n_beam_pull: Object.freeze({
      name: "w5e5_tau_n_beam_pull",
      description: "Pull (sigma) of tau_n^*(q_0)_{qCG} vs NIST cold-neutron beam 887.7 +/- 2.2 s.",
      symbol: "z_{\\mathrm{beam}}",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.bottle_vs_beam_neutron_lifetime_discriminator.tau_3x3_qcg_pull_sigma_vs_nist_beam",
      defaultPrecision: 3,
      units: null,
    }),
    w5e5_lam_star_qcg: Object.freeze({
      name: "w5e5_lam_star_qcg",
      description: "Born-dressed Siegert-invariant q-CG axial coupling ratio lambda_{qCG}^*(q_0).",
      symbol: "\\lambda_{q\\mathrm{CG}}^\\star(q_0)",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.bottle_vs_beam_neutron_lifetime_discriminator.lambda_star_qcg_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    w5e5_lam_req_bottle: Object.freeze({
      name: "w5e5_lam_req_bottle",
      description: "Axial ratio lambda required at locked Ft^*(q_0) to match PDG bottle 878.4 s.",
      symbol: "\\lambda_{\\mathrm{req}}^{\\mathrm{bottle}}",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.bottle_vs_beam_neutron_lifetime_discriminator.lambda_required_at_Ft_star_for_pdg_bottle",
      defaultPrecision: 6,
      units: null,
    }),
    w5e5_lam_req_beam: Object.freeze({
      name: "w5e5_lam_req_beam",
      description: "Axial ratio lambda required at locked Ft^*(q_0) to match NIST beam 887.7 s.",
      symbol: "\\lambda_{\\mathrm{req}}^{\\mathrm{beam}}",
      witnessFile: "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
      witnessPath: "data.bottle_vs_beam_neutron_lifetime_discriminator.lambda_required_at_Ft_star_for_nist_beam",
      defaultPrecision: 6,
      units: null,
    }),
    igw_q0_85dps: Object.freeze({
      name: "igw_q0_85dps",
      description: "Proton-pinned aether modulus q_0 evaluated at 85 decimal places.",
      symbol: "q_0",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.calibration_and_electroweak_scales.q0_proton_85dps",
      defaultPrecision: 7,
      units: null,
    }),
    igw_mz_l2_gev: Object.freeze({
      name: "igw_mz_l2_gev",
      description: "Zero-fit one-step Sirlin Plancherel Z-boson threshold M_Z(q_0) in GeV.",
      symbol: "M_Z(q_0)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.calibration_and_electroweak_scales.MZ_L2_sirlin_1step_GeV",
      defaultPrecision: 6,
      units: null,
    }),
    igw_ma_2pi_gev: Object.freeze({
      name: "igw_ma_2pi_gev",
      description: "Nucleon two-pion axial threshold m_A(q_0) = m_p(q_0) + 2 m_{pi+-} in GeV.",
      symbol: "m_A(q_0)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.calibration_and_electroweak_scales.mA_two_pion_threshold_GeV",
      defaultPrecision: 6,
      units: null,
    }),
    igw_cborn_v_sym3: Object.freeze({
      name: "igw_cborn_v_sym3",
      description: "Zero-fit SU(6) constituent vector elastic Born gamma-W box constant C_Born^V(q_0).",
      symbol: "C_{\\mathrm{Born}}^V(q_0)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.inner_gamma_w_radiative_box.C_Born_vector_sym3",
      defaultPrecision: 6,
      units: null,
    }),
    igw_cborn_a_sym3: Object.freeze({
      name: "igw_cborn_a_sym3",
      description: "Zero-fit SU(6) constituent axial elastic Born gamma-W box constant C_Born^A(q_0).",
      symbol: "C_{\\mathrm{Born}}^A(q_0)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.inner_gamma_w_radiative_box.C_Born_axial_sym3",
      defaultPrecision: 6,
      units: null,
    }),
    igw_delta_rv_pred: Object.freeze({
      name: "igw_delta_rv_pred",
      description: "Zero-fit universal inner gamma-W radiative box Delta_R^V(q_0).",
      symbol: "\\Delta_R^V(q_0)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.inner_gamma_w_radiative_box.Delta_R_V_qou_pred",
      defaultPrecision: 6,
      units: null,
    }),
    igw_delta_rv_ms06_pull: Object.freeze({
      name: "igw_delta_rv_ms06_pull",
      description: "Pull (sigma) of zero-fit Delta_R^V(q_0) against Marciano-Sirlin (2006) 0.02361 +- 0.00038.",
      symbol: "z(\\Delta_R^V)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.inner_gamma_w_radiative_box.Delta_R_V_marciano_sirlin2006_pull_sigma",
      defaultPrecision: 3,
      units: null,
    }),
    igw_delta_rc_lam_sym3_pct: Object.freeze({
      name: "igw_delta_rc_lam_sym3_pct",
      description: "Elastic SU(6) Born axial-minus-vector radiative shift delta_RC^lambda (%) on Sym^3 axial charge.",
      symbol: "\\delta_{\\mathrm{RC}}^{\\lambda,\\%}",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.inner_gamma_w_radiative_box.delta_RC_lambda_born_sym3_pct",
      defaultPrecision: 4,
      units: null,
    }),
    igw_delta_rc_lam_shared_pct: Object.freeze({
      name: "igw_delta_rc_lam_shared_pct",
      description: "Elastic SU(6) Born axial-minus-vector radiative shift delta_RC^lambda (%) on shared-G axial charge.",
      symbol: "\\delta_{\\mathrm{RC}}^{\\lambda,\\mathrm{sh},\\%}",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.inner_gamma_w_radiative_box.delta_RC_lambda_born_shared_g_pct",
      defaultPrecision: 4,
      units: null,
    }),
    igw_lam_dressed_sym3: Object.freeze({
      name: "igw_lam_dressed_sym3",
      description: "Born-dressed axial-to-vector ratio lambda(q_0) on Sym^3 5/3 axial arm.",
      symbol: "\\lambda_{\\mathrm{Sym}^3}(q_0)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.inner_gamma_w_radiative_box.lambda_dressed_sym3",
      defaultPrecision: 6,
      units: null,
    }),
    igw_lam_dressed_shared: Object.freeze({
      name: "igw_lam_dressed_shared",
      description: "Born-dressed axial-to-vector ratio lambda(q_0) on shared-G q-CG axial arm.",
      symbol: "\\lambda_{\\mathrm{shared}}(q_0)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.inner_gamma_w_radiative_box.lambda_dressed_shared_g",
      defaultPrecision: 6,
      units: null,
    }),
    igw_taun_sym3_outer_s: Object.freeze({
      name: "igw_taun_sym3_outer_s",
      description: "Outer-only free-neutron lifetime baseline (s) on Sym^3 5/3 axial arm.",
      symbol: "\\tau_n^{\\mathrm{out}}(s)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.free_neutron_lifetime_matrix.sym3_5_over_3_axial_arm.outer_only_baseline.tau_n_pred_s",
      defaultPrecision: 5,
      units: null,
    }),
    igw_taun_sym3_inner_s: Object.freeze({
      name: "igw_taun_sym3_inner_s",
      description: "Outer + inner Delta_R^V free-neutron lifetime (s) on Sym^3 5/3 axial arm.",
      symbol: "\\tau_n^{\\mathrm{in}}(s)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.free_neutron_lifetime_matrix.sym3_5_over_3_axial_arm.outer_plus_inner_delta_rv.tau_n_pred_s",
      defaultPrecision: 5,
      units: null,
    }),
    igw_taun_sym3_inner_pct: Object.freeze({
      name: "igw_taun_sym3_inner_pct",
      description: "Relative error (%) of outer + inner Delta_R^V free-neutron lifetime on Sym^3 5/3 axial arm.",
      symbol: "\\delta\\tau_n^{\\mathrm{in}}(\\%)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.free_neutron_lifetime_matrix.sym3_5_over_3_axial_arm.outer_plus_inner_delta_rv.rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    igw_taun_sym3_full_s: Object.freeze({
      name: "igw_taun_sym3_full_s",
      description: "Outer + inner Delta_R^V + Born delta_RC^lambda free-neutron lifetime (s) on Sym^3 5/3 axial arm.",
      symbol: "\\tau_n^{\\mathrm{rad}}(s)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.free_neutron_lifetime_matrix.sym3_5_over_3_axial_arm.outer_plus_inner_plus_born_delta_rc_lambda.tau_n_pred_s",
      defaultPrecision: 5,
      units: null,
    }),
    igw_taun_sym3_full_pct: Object.freeze({
      name: "igw_taun_sym3_full_pct",
      description: "Relative error (%) of full model-radiative free-neutron lifetime on Sym^3 5/3 axial arm.",
      symbol: "\\delta\\tau_n^{\\mathrm{rad}}(\\%)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.free_neutron_lifetime_matrix.sym3_5_over_3_axial_arm.outer_plus_inner_plus_born_delta_rc_lambda.rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    igw_taun_sym3_red_fac: Object.freeze({
      name: "igw_taun_sym3_red_fac",
      description: "Error reduction factor of full model-radiative tau_n vs outer-only baseline on Sym^3 arm.",
      symbol: "R_{\\mathrm{err}}(\\tau_n)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.free_neutron_lifetime_matrix.sym3_5_over_3_axial_arm.error_reduction_factor_vs_outer",
      defaultPrecision: 3,
      units: null,
    }),
    igw_taun_shared_outer_s: Object.freeze({
      name: "igw_taun_shared_outer_s",
      description: "Outer-only free-neutron lifetime (s) on shared-G q-CG axial arm.",
      symbol: "\\tau_n^{\\mathrm{sh,out}}(s)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.free_neutron_lifetime_matrix.shared_g_qcg_axial_arm.outer_only_baseline.tau_n_pred_s",
      defaultPrecision: 5,
      units: null,
    }),
    igw_taun_shared_inner_s: Object.freeze({
      name: "igw_taun_shared_inner_s",
      description: "Outer + inner Delta_R^V free-neutron lifetime (s) on shared-G q-CG axial arm.",
      symbol: "\\tau_n^{\\mathrm{sh,in}}(s)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.free_neutron_lifetime_matrix.shared_g_qcg_axial_arm.outer_plus_inner_delta_rv.tau_n_pred_s",
      defaultPrecision: 5,
      units: null,
    }),
    igw_taun_shared_inner_pct: Object.freeze({
      name: "igw_taun_shared_inner_pct",
      description: "Relative error (%) of outer + inner Delta_R^V tau_n on shared-G q-CG axial arm.",
      symbol: "\\delta\\tau_n^{\\mathrm{sh,in}}(\\%)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.free_neutron_lifetime_matrix.shared_g_qcg_axial_arm.outer_plus_inner_delta_rv.rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    igw_taun_shared_inner_pull: Object.freeze({
      name: "igw_taun_shared_inner_pull",
      description: "Pull (sigma) of outer + inner Delta_R^V tau_n on shared-G q-CG axial arm vs PDG 2024.",
      symbol: "z(\\tau_n^{\\mathrm{sh,in}})",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.free_neutron_lifetime_matrix.shared_g_qcg_axial_arm.outer_plus_inner_delta_rv.pull_exp_sigma",
      defaultPrecision: 2,
      units: null,
    }),
    igw_taun_shared_full_s: Object.freeze({
      name: "igw_taun_shared_full_s",
      description: "Outer + inner Delta_R^V + Born delta_RC^lambda tau_n (s) on shared-G q-CG axial arm.",
      symbol: "\\tau_n^{\\mathrm{sh,rad}}(s)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.free_neutron_lifetime_matrix.shared_g_qcg_axial_arm.outer_plus_inner_plus_born_delta_rc_lambda.tau_n_pred_s",
      defaultPrecision: 5,
      units: null,
    }),
    igw_taun_shared_full_pct: Object.freeze({
      name: "igw_taun_shared_full_pct",
      description: "Relative error (%) of full model-radiative tau_n on shared-G q-CG axial arm.",
      symbol: "\\delta\\tau_n^{\\mathrm{sh,rad}}(\\%)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.free_neutron_lifetime_matrix.shared_g_qcg_axial_arm.outer_plus_inner_plus_born_delta_rc_lambda.rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    igw_be1_hydrogen_ev: Object.freeze({
      name: "igw_be1_hydrogen_ev",
      description: "Neutral-hydrogen ground-state atomic binding shift B_e(1) (eV) on free-neutron beta^- release.",
      symbol: "B_e(1)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.free_neutron_lifetime_matrix.borromean_diquark_qbeta_and_hydrogen_atomic_shift.hydrogen_Be1_rydberg_eV",
      defaultPrecision: 5,
      units: null,
    }),
    igw_ft_tree_s: Object.freeze({
      name: "igw_ft_tree_s",
      description: "Tree-level superallowed 0+ -> 0+ comparative half-life Ft_tree (s).",
      symbol: "\\mathcal{F}t_{\\mathrm{tree}}",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.superallowed_00_and_atomic_electron_binding.Ft_tree_pred_s",
      defaultPrecision: 6,
      units: null,
    }),
    igw_ft_tree_pct: Object.freeze({
      name: "igw_ft_tree_pct",
      description: "Relative error (%) of tree-level superallowed Ft_tree vs Hardy-Towner (2020).",
      symbol: "\\delta\\mathcal{F}t_{\\mathrm{tree}}(\\%)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.superallowed_00_and_atomic_electron_binding.Ft_tree_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    igw_ft_rad_s: Object.freeze({
      name: "igw_ft_rad_s",
      description: "Inner-box-dressed superallowed 0+ -> 0+ comparative half-life Ft_rad (s).",
      symbol: "\\mathcal{F}t_{\\mathrm{rad}}",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.superallowed_00_and_atomic_electron_binding.Ft_rad_pred_s",
      defaultPrecision: 6,
      units: null,
    }),
    igw_ft_rad_pct: Object.freeze({
      name: "igw_ft_rad_pct",
      description: "Relative error (%) of inner-box-dressed superallowed Ft_rad vs Hardy-Towner (2020).",
      symbol: "\\delta\\mathcal{F}t_{\\mathrm{rad}}(\\%)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.superallowed_00_and_atomic_electron_binding.Ft_rad_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    igw_vud_ht_rad: Object.freeze({
      name: "igw_vud_ht_rad",
      description: "Implied CKM |V_ud| extracted from Hardy-Towner Ft_exp using model K_beta(q_0) and Delta_R^V(q_0).",
      symbol: "|V_{ud}|_{\\mathrm{HT+box}}",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.superallowed_00_and_atomic_electron_binding.implied_ckm_Vud_from_hardy_towner_and_qou_box.V_ud_implied_with_qou_Delta_R_V",
      defaultPrecision: 6,
      units: null,
    }),
    igw_vud_ht_rad_pct: Object.freeze({
      name: "igw_vud_ht_rad_pct",
      description: "Relative residual (%) of Hardy-Towner + model-box implied |V_ud| against PDG 2024.",
      symbol: "\\delta|V_{ud}|_{\\mathrm{HT+box}}(\\%)",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.superallowed_00_and_atomic_electron_binding.implied_ckm_Vud_from_hardy_towner_and_qou_box.V_ud_implied_rel_pct_vs_pdg",
      defaultPrecision: 3,
      units: null,
    }),
    igw_ctf_roberts: Object.freeze({
      name: "igw_ctf_roberts",
      description: "Exact closed-form Roberts variational Thomas-Fermi virial coefficient 1225 / (144 * (12*pi)^(2/3)).",
      symbol: "c_{\\mathrm{TF}}^{\\mathrm{Rob}}",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.superallowed_00_and_atomic_electron_binding.roberts_thomas_fermi_virial_c_TF",
      defaultPrecision: 6,
      units: null,
    }),
    igw_mean_df0_pct: Object.freeze({
      name: "igw_mean_df0_pct",
      description: "Mean atomic electron-binding phase-space shift (%) across 8 ground-state 0+ -> 0+ beta+ emitters.",
      symbol: "\\langle\\delta f_0/f_0\\rangle_{\\mathrm{atom}}",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.superallowed_00_and_atomic_electron_binding.mean_atomic_phase_space_shift_pct",
      defaultPrecision: 3,
      units: null,
    }),
    igw_mean_dout_rel_pct: Object.freeze({
      name: "igw_mean_dout_rel_pct",
      description: "Mean Sirlin (1967) eq. (20c) relativistic outer radiative correction (%) across 8 superallowed emitters.",
      symbol: "\\langle\\delta_R'\\rangle_{\\mathrm{rel}}",
      witnessFile: "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
      witnessPath: "data.superallowed_00_and_atomic_electron_binding.mean_sirlin1967_rel_outer_delta_R_pct",
      defaultPrecision: 3,
      units: null,
    }),

    // ── Cabibbo SU(3)_F Ademollo-Gatto dressing & Siegert-Miyazawa exchange magnetic moment (85 dps) ──
    cab_exch_q0_85dps: Object.freeze({
      name: "cab_exch_q0_85dps",
      description: "Proton-pinned aether deformation parameter q_0 at 85 dps.",
      symbol: "q_0",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.calibration_inputs.q0_proton_85dps",
      defaultPrecision: 10,
      units: null,
    }),
    cab_exch_q_octet_dim: Object.freeze({
      name: "cab_exch_q_octet_dim",
      description: "Quantum SU(3)_F meson-octet dimension [2]_{q_0}[4]_{q_0} = [3]_{q_0}^2 - 1.",
      symbol: "\\dim_q(\\mathbf{8}_q)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.calibration_inputs.q_octet_dim_two_q_four_q_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    cab_exch_r_kpi: Object.freeze({
      name: "cab_exch_r_kpi",
      description: "GMOR kaon-to-pion squared-mass strong core R_{K/pi}(q_0) = [3]_{q_0}[4]_{q_0}.",
      symbol: "R_{K/\\pi}(q_0)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.calibration_inputs.gmor_kaon_pion_core_R_Kpi_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    cab_exch_eps_flavor: Object.freeze({
      name: "cab_exch_eps_flavor",
      description: "Bar-even kaon-pion flavor-breaking contrast (R_{K/pi}(q_0) - 1)/(R_{K/pi}(q_0) + 1).",
      symbol: "\\varepsilon_F(q_0)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.calibration_inputs.flavor_contrast_eps_F_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    cab_exch_vus_bare: Object.freeze({
      name: "cab_exch_vus_bare",
      description: "Bare SU(3)_F-symmetric Cayley Cabibbo matrix element |V_us^(0)(q_0)|.",
      symbol: "|V_{us}^{(0)}(q_0)|",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.cabibbo_su3_flavor_breaking.V_us_bare_85dps",
      defaultPrecision: 5,
      units: null,
    }),
    cab_exch_vus_bare_rel_pct: Object.freeze({
      name: "cab_exch_vus_bare_rel_pct",
      description: "Relative residual (%) of bare |V_us^(0)(q_0)| against PDG 2024.",
      symbol: "\\delta |V_{us}^{(0)}|(\\%)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.cabibbo_su3_flavor_breaking.V_us_bare_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    cab_exch_vud_bare: Object.freeze({
      name: "cab_exch_vud_bare",
      description: "Bare SU(3)_F-symmetric Cayley Cabibbo matrix element |V_ud^(0)(q_0)|.",
      symbol: "|V_{ud}^{(0)}(q_0)|",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.cabibbo_su3_flavor_breaking.V_ud_bare_85dps",
      defaultPrecision: 5,
      units: null,
    }),
    cab_exch_vud_bare_rel_pct: Object.freeze({
      name: "cab_exch_vud_bare_rel_pct",
      description: "Relative residual (%) of bare |V_ud^(0)(q_0)| against PDG 2024.",
      symbol: "\\delta |V_{ud}^{(0)}|(\\%)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.cabibbo_su3_flavor_breaking.V_ud_bare_rel_pct",
      defaultPrecision: 2,
      units: null,
    }),
    cab_exch_vus_ag: Object.freeze({
      name: "cab_exch_vus_ag",
      description: "Zero-parameter Ademollo-Gatto q-octet dressed Cayley Cabibbo element |V_us^AG(q_0)|.",
      symbol: "|V_{us}^{\\mathrm{AG}}(q_0)|",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.cabibbo_su3_flavor_breaking.V_us_ademollo_gatto_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    cab_exch_vus_ag_rel_pct: Object.freeze({
      name: "cab_exch_vus_ag_rel_pct",
      description: "Relative residual (%) of |V_us^AG(q_0)| against PDG 2024.",
      symbol: "\\delta |V_{us}^{\\mathrm{AG}}|(\\%)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.cabibbo_su3_flavor_breaking.V_us_ademollo_gatto_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    cab_exch_vus_ag_pull: Object.freeze({
      name: "cab_exch_vus_ag_pull",
      description: "Pull (sigma) of |V_us^AG(q_0)| against PDG 2024 uncertainty.",
      symbol: "z(|V_{us}^{\\mathrm{AG}}|)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.cabibbo_su3_flavor_breaking.V_us_ademollo_gatto_pull_sigma",
      defaultPrecision: 3,
      units: null,
    }),
    cab_exch_vus_err_red: Object.freeze({
      name: "cab_exch_vus_err_red",
      description: "Error reduction factor on |V_us| from bare Cayley to Ademollo-Gatto q-octet dressing.",
      symbol: "\\mathcal{R}(|V_{us}|)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.cabibbo_su3_flavor_breaking.V_us_error_reduction_factor",
      defaultPrecision: 3,
      units: null,
    }),
    cab_exch_vud_ag: Object.freeze({
      name: "cab_exch_vud_ag",
      description: "Zero-parameter Ademollo-Gatto q-octet dressed Cayley Cabibbo element |V_ud^AG(q_0)|.",
      symbol: "|V_{ud}^{\\mathrm{AG}}(q_0)|",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.cabibbo_su3_flavor_breaking.V_ud_ademollo_gatto_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    cab_exch_vud_ag_rel_pct: Object.freeze({
      name: "cab_exch_vud_ag_rel_pct",
      description: "Relative residual (%) of |V_ud^AG(q_0)| against PDG 2024.",
      symbol: "\\delta |V_{ud}^{\\mathrm{AG}}|(\\%)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.cabibbo_su3_flavor_breaking.V_ud_ademollo_gatto_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    cab_exch_vud_err_red: Object.freeze({
      name: "cab_exch_vud_err_red",
      description: "Error reduction factor on |V_ud| from bare Cayley to Ademollo-Gatto q-octet dressing.",
      symbol: "\\mathcal{R}(|V_{ud}|)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.cabibbo_su3_flavor_breaking.V_ud_error_reduction_factor",
      defaultPrecision: 3,
      units: null,
    }),
    cab_exch_vus_otb: Object.freeze({
      name: "cab_exch_vus_otb",
      description: "Three-strand Oakes-Type-B strange-pole companion |V_us^OTB(q_0)|.",
      symbol: "|V_{us}^{\\mathrm{OTB}}(q_0)|",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.cabibbo_su3_flavor_breaking.oakes_type_b_strange_pole_companion.V_us_oakes_type_b_85dps",
      defaultPrecision: 5,
      units: null,
    }),
    cab_exch_vus_otb_rel_pct: Object.freeze({
      name: "cab_exch_vus_otb_rel_pct",
      description: "Relative residual (%) of |V_us^OTB(q_0)| against PDG 2024.",
      symbol: "\\delta |V_{us}^{\\mathrm{OTB}}|(\\%)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.cabibbo_su3_flavor_breaking.oakes_type_b_strange_pole_companion.V_us_oakes_type_b_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    cab_exch_vud_otb: Object.freeze({
      name: "cab_exch_vud_otb",
      description: "Three-strand Oakes-Type-B strange-pole companion |V_ud^OTB(q_0)|.",
      symbol: "|V_{ud}^{\\mathrm{OTB}}(q_0)|",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.cabibbo_su3_flavor_breaking.oakes_type_b_strange_pole_companion.V_ud_oakes_type_b_85dps",
      defaultPrecision: 5,
      units: null,
    }),
    cab_exch_vud_otb_rel_pct: Object.freeze({
      name: "cab_exch_vud_otb_rel_pct",
      description: "Relative residual (%) of |V_ud^OTB(q_0)| against PDG 2024.",
      symbol: "\\delta |V_{ud}^{\\mathrm{OTB}}|(\\%)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.cabibbo_su3_flavor_breaking.oakes_type_b_strange_pole_companion.V_ud_oakes_type_b_rel_pct",
      defaultPrecision: 2,
      units: null,
    }),
    cab_exch_ft_bare_rc_s: Object.freeze({
      name: "cab_exch_ft_bare_rc_s",
      description: "Superallowed 0+ -> 0+ Ft using bare Cayley |V_ud^(0)| and inner radiative Delta_R^V.",
      symbol: "\\mathcal{F}t^{(0)}",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.cabibbo_su3_flavor_breaking.downstream_superallowed_Ft_and_tau_n.Ft_bare_with_inner_RC_s",
      defaultPrecision: 6,
      units: "s",
    }),
    cab_exch_ft_ag_rc_s: Object.freeze({
      name: "cab_exch_ft_ag_rc_s",
      description: "Superallowed 0+ -> 0+ Ft using Ademollo-Gatto |V_ud^AG| and inner radiative Delta_R^V.",
      symbol: "\\mathcal{F}t^{\\mathrm{AG}}",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.cabibbo_su3_flavor_breaking.downstream_superallowed_Ft_and_tau_n.Ft_ademollo_gatto_with_inner_RC_s",
      defaultPrecision: 6,
      units: "s",
    }),
    cab_exch_ft_ag_rc_rel_pct: Object.freeze({
      name: "cab_exch_ft_ag_rc_rel_pct",
      description: "Relative residual (%) of Ft^AG against Hardy & Towner 2020 Ft = 3072.27(72) s.",
      symbol: "\\delta\\mathcal{F}t^{\\mathrm{AG}}(\\%)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.cabibbo_su3_flavor_breaking.downstream_superallowed_Ft_and_tau_n.Ft_ademollo_gatto_with_inner_RC_rel_pct",
      defaultPrecision: 2,
      units: null,
    }),
    cab_exch_ft_err_red: Object.freeze({
      name: "cab_exch_ft_err_red",
      description: "Error reduction factor on superallowed Ft from bare Cayley to Ademollo-Gatto |V_ud^AG|.",
      symbol: "\\mathcal{R}(\\mathcal{F}t)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.cabibbo_su3_flavor_breaking.downstream_superallowed_Ft_and_tau_n.Ft_inner_RC_error_reduction_factor",
      defaultPrecision: 3,
      units: null,
    }),
    cab_exch_tau_n_scale: Object.freeze({
      name: "cab_exch_tau_n_scale",
      description: "Multiplicative |V_ud^(0)|^2 / |V_ud^AG|^2 scaling factor on free-neutron lifetime tau_n.",
      symbol: "|V_{ud}^{(0)}|^2/|V_{ud}^{\\mathrm{AG}}|^2",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.cabibbo_su3_flavor_breaking.downstream_superallowed_Ft_and_tau_n.tau_n_vud_sq_scaling_factor",
      defaultPrecision: 6,
      units: null,
    }),
    cab_exch_ga_zero: Object.freeze({
      name: "cab_exch_ga_zero",
      description: "Reflection-depleted Gamow-Teller axial charge g_A^(0)(q_0) = (5/3)[3]_{q_0}/[2]_{q_0}^2.",
      symbol: "g_A^{(0)}(q_0)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.siegert_miyazawa_exchange_magnetic_moment.g_A_zero_depleted_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    cab_exch_ga_zero_flag_rel_pct: Object.freeze({
      name: "cab_exch_ga_zero_flag_rel_pct",
      description: "Relative residual (%) of g_A^(0)(q_0) against FLAG 2024 QCD-only g_A = 1.263(10).",
      symbol: "\\delta g_A^{(0)}(\\%)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.siegert_miyazawa_exchange_magnetic_moment.g_A_zero_vs_flag2024_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    cab_exch_ga_qcg: Object.freeze({
      name: "cab_exch_ga_qcg",
      description: "q-Clebsch-Gordan reflection-depleted axial charge (3 - 4/[3]_{q_0})([3]_{q_0}/[2]_{q_0}^2).",
      symbol: "g_A^{q\\mathrm{CG}}(q_0)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.siegert_miyazawa_exchange_magnetic_moment.g_A_qcg_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    cab_exch_mup_mun_1body_qcg: Object.freeze({
      name: "cab_exch_mup_mun_1body_qcg",
      description: "One-body q-Clebsch-Gordan proton-to-neutron magnetic moment ratio at q_0.",
      symbol: "(\\mu_p/\\mu_n)_{1\\text{-body}}^{q\\mathrm{CG}}",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.siegert_miyazawa_exchange_magnetic_moment.mu_p_over_mu_n_qcg_1body_table34a_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    cab_exch_mup_mun_1body_qcg_rel_pct: Object.freeze({
      name: "cab_exch_mup_mun_1body_qcg_rel_pct",
      description: "Relative residual (%) of one-body q-CG mu_p/mu_n against CODATA 2022.",
      symbol: "\\delta(\\mu_p/\\mu_n)_{1\\text{-body}}(\\%)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.siegert_miyazawa_exchange_magnetic_moment.mu_p_over_mu_n_qcg_1body_table34a_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    cab_exch_delta_g_miy: Object.freeze({
      name: "cab_exch_delta_g_miy",
      description: "Zero-parameter (2,1)-depleted Miyazawa pion-range magnetic exchange shift ([3]_{q_0}/[2]_{q_0}^2)(m_pi/m_p).",
      symbol: "\\Delta G_{\\mathrm{Miy}}(q_0)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.siegert_miyazawa_exchange_magnetic_moment.delta_G_miyazawa_depleted_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    cab_exch_mup_mun_miy: Object.freeze({
      name: "cab_exch_mup_mun_miy",
      description: "Proton-to-neutron magnetic moment ratio under (2,1)-depleted Miyazawa pion-range exchange.",
      symbol: "(\\mu_p/\\mu_n)_{\\mathrm{Miy}}",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.siegert_miyazawa_exchange_magnetic_moment.mu_p_over_mu_n_miyazawa_85dps",
      defaultPrecision: 7,
      units: null,
    }),
    cab_exch_mup_mun_miy_rel_pct: Object.freeze({
      name: "cab_exch_mup_mun_miy_rel_pct",
      description: "Relative residual (%) of Miyazawa pion-exchange mu_p/mu_n against CODATA 2022.",
      symbol: "\\delta(\\mu_p/\\mu_n)_{\\mathrm{Miy}}(\\%)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.siegert_miyazawa_exchange_magnetic_moment.mu_p_over_mu_n_miyazawa_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    cab_exch_miy_err_red: Object.freeze({
      name: "cab_exch_miy_err_red",
      description: "Error reduction factor of Miyazawa mu_p/mu_n over the 1-body q-CG baseline.",
      symbol: "\\mathcal{R}_{\\mathrm{Miy}}(\\mu_p/\\mu_n)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.siegert_miyazawa_exchange_magnetic_moment.miyazawa_error_reduction_vs_table34a",
      defaultPrecision: 3,
      units: null,
    }),
    cab_exch_delta_g_h3: Object.freeze({
      name: "cab_exch_delta_g_h3",
      description: "Pure-q H_3(q) Jucys-Murphy diquark pole exchange shift h_0^2([2]_{q_0}^2 - 2).",
      symbol: "\\Delta G_{H_3}(q_0)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.siegert_miyazawa_exchange_magnetic_moment.h3_diquark_pure_q_companion.delta_G_h3_diquark_pole_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    cab_exch_mup_mun_h3: Object.freeze({
      name: "cab_exch_mup_mun_h3",
      description: "Proton-to-neutron magnetic moment ratio under pure-q H_3(q) diquark pole exchange on q-CG.",
      symbol: "(\\mu_p/\\mu_n)_{H_3}",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.siegert_miyazawa_exchange_magnetic_moment.h3_diquark_pure_q_companion.mu_p_over_mu_n_h3_qcg_85dps",
      defaultPrecision: 7,
      units: null,
    }),
    cab_exch_mup_mun_h3_rel_pct: Object.freeze({
      name: "cab_exch_mup_mun_h3_rel_pct",
      description: "Relative residual (%) of pure-q H_3(q) diquark pole mu_p/mu_n against CODATA 2022.",
      symbol: "\\delta(\\mu_p/\\mu_n)_{H_3}(\\%)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.siegert_miyazawa_exchange_magnetic_moment.h3_diquark_pure_q_companion.mu_p_over_mu_n_h3_qcg_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    cab_exch_h3_err_red: Object.freeze({
      name: "cab_exch_h3_err_red",
      description: "Error reduction factor of pure-q H_3(q) diquark pole mu_p/mu_n over the 1-body q-CG baseline.",
      symbol: "\\mathcal{R}_{H_3}(\\mu_p/\\mu_n)",
      witnessFile: "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
      witnessPath: "data.siegert_miyazawa_exchange_magnetic_moment.h3_diquark_pure_q_companion.h3_diquark_error_reduction_vs_table34a",
      defaultPrecision: 3,
      units: null,
    }),

    // ── Wave-4 3x3 Skew-Cayley Electroweak Unitarity, Correlated (Ft, tau_n) & Projective Weinberg RG (85 dps) ──
    ew_tri_q0_85dps: Object.freeze({
      name: "ew_tri_q0_85dps",
      description: "Proton-pinned aether deformation parameter q_0 at 85 dps.",
      symbol: "q_0",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.calibration_and_electroweak_scales.q0_proton_85dps",
      defaultPrecision: 10,
      units: null,
    }),
    ew_tri_a_star: Object.freeze({
      name: "ew_tri_a_star",
      description: "Rational 1-2 skew-Cayley Cabibbo generator a^*(q_0) in Q(q_0).",
      symbol: "a^\\star(q_0)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.skew_cayley_3x3_ckm_unitarity.a_star_12_rational_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    ew_tri_c_star: Object.freeze({
      name: "ew_tri_c_star",
      description: "Rational 2-3 skew-Cayley generator c^*(q_0) = 2(h_0/[2]_{q_0})^2 in Q(q_0).",
      symbol: "c^\\star(q_0)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.skew_cayley_3x3_ckm_unitarity.c_star_23_rational_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    ew_tri_vud_star: Object.freeze({
      name: "ew_tri_vud_star",
      description: "Rational 3x3 skew-Cayley CKM matrix element |V_ud^*(q_0)|.",
      symbol: "|V_{ud}^\\star(q_0)|",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.skew_cayley_3x3_ckm_unitarity.V_ud_star_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    ew_tri_vud_rel_pct: Object.freeze({
      name: "ew_tri_vud_rel_pct",
      description: "Relative residual (%) of |V_ud^*(q_0)| against PDG 2024.",
      symbol: "\\delta |V_{ud}^\\star|(\\%)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.skew_cayley_3x3_ckm_unitarity.V_ud_star_rel_pct_vs_pdg2024",
      defaultPrecision: 3,
      units: null,
    }),
    ew_tri_vus_star: Object.freeze({
      name: "ew_tri_vus_star",
      description: "Rational 3x3 skew-Cayley CKM matrix element |V_us^*(q_0)|.",
      symbol: "|V_{us}^\\star(q_0)|",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.skew_cayley_3x3_ckm_unitarity.V_us_star_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    ew_tri_vus_rel_pct: Object.freeze({
      name: "ew_tri_vus_rel_pct",
      description: "Relative residual (%) of |V_us^*(q_0)| against PDG 2024.",
      symbol: "\\delta |V_{us}^\\star|(\\%)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.skew_cayley_3x3_ckm_unitarity.V_us_star_rel_pct_vs_pdg2024",
      defaultPrecision: 3,
      units: null,
    }),
    ew_tri_vus_pull: Object.freeze({
      name: "ew_tri_vus_pull",
      description: "Pull (sigma) of |V_us^*(q_0)| against PDG 2024 uncertainty.",
      symbol: "z(|V_{us}^\\star|)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.skew_cayley_3x3_ckm_unitarity.V_us_star_pull_sigma_vs_pdg2024",
      defaultPrecision: 2,
      units: null,
    }),
    ew_tri_vus_err_red: Object.freeze({
      name: "ew_tri_vus_err_red",
      description: "Error reduction factor of |V_us^*(q_0)| relative to bare 2x2 Cayley.",
      symbol: "\\mathcal{R}(|V_{us}^\\star|)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.skew_cayley_3x3_ckm_unitarity.V_us_error_reduction_vs_bare",
      defaultPrecision: 3,
      units: null,
    }),
    ew_tri_vcb_star: Object.freeze({
      name: "ew_tri_vcb_star",
      description: "Rational 3x3 skew-Cayley CKM matrix element |V_cb^*(q_0)|.",
      symbol: "|V_{cb}^\\star(q_0)|",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.skew_cayley_3x3_ckm_unitarity.V_cb_star_85dps",
      defaultPrecision: 5,
      units: null,
    }),
    ew_tri_vcb_rel_pct: Object.freeze({
      name: "ew_tri_vcb_rel_pct",
      description: "Relative residual (%) of |V_cb^*(q_0)| against PDG 2024 inclusive |V_cb|.",
      symbol: "\\delta |V_{cb}^\\star|(\\%)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.skew_cayley_3x3_ckm_unitarity.V_cb_star_rel_pct_vs_pdg2024_incl",
      defaultPrecision: 3,
      units: null,
    }),
    ew_tri_vub_star: Object.freeze({
      name: "ew_tri_vub_star",
      description: "Artin-cascade induced 1-3 skew-Cayley CKM element |V_ub^*(q_0)| = 2 a^* c^* / D^*.",
      symbol: "|V_{ub}^\\star(q_0)|",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.skew_cayley_3x3_ckm_unitarity.V_ub_star_85dps",
      defaultPrecision: 4,
      units: null,
    }),
    ew_tri_delta_rv: Object.freeze({
      name: "ew_tri_delta_rv",
      description: "Zero-fit Bring-Schwinger inner gamma-W radiative box Delta_R^V(q_0).",
      symbol: "\\Delta_R^V(q_0)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.calibration_and_electroweak_scales.Delta_R_V_qou_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    ew_tri_ft_bare_s: Object.freeze({
      name: "ew_tri_ft_bare_s",
      description: "Superallowed Ft with bare 2x2 Cayley |V_ud^(0)| and QOU inner box Delta_R^V(q_0).",
      symbol: "\\mathcal{F}t^{(0)}",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.correlated_ft_and_tau_n_evaluation.superallowed_Ft_comparison.bare_2x2_cayley_pr13277.Ft_pred_s",
      defaultPrecision: 6,
      units: "s",
    }),
    ew_tri_ft_bare_rel_pct: Object.freeze({
      name: "ew_tri_ft_bare_rel_pct",
      description: "Relative residual (%) of bare-Cabibbo superallowed Ft against Hardy & Towner 2020.",
      symbol: "\\delta\\mathcal{F}t^{(0)}(\\%)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.correlated_ft_and_tau_n_evaluation.superallowed_Ft_comparison.bare_2x2_cayley_pr13277.rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    ew_tri_ft_star_s: Object.freeze({
      name: "ew_tri_ft_star_s",
      description: "Correlated superallowed Ft^* with 3x3 skew-Cayley |V_ud^*| and Delta_R^V(q_0).",
      symbol: "\\mathcal{F}t^\\star(q_0)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.correlated_ft_and_tau_n_evaluation.superallowed_Ft_comparison.skew_cayley_3x3_star.Ft_pred_s",
      defaultPrecision: 7,
      units: "s",
    }),
    ew_tri_ft_star_rel_pct: Object.freeze({
      name: "ew_tri_ft_star_rel_pct",
      description: "Relative residual (%) of Ft^*(q_0) against Hardy & Towner 2020 Ft = 3072.27(72) s.",
      symbol: "\\delta\\mathcal{F}t^\\star(\\%)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.correlated_ft_and_tau_n_evaluation.superallowed_Ft_comparison.skew_cayley_3x3_star.rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    ew_tri_ft_star_pull: Object.freeze({
      name: "ew_tri_ft_star_pull",
      description: "Pull (sigma) of Ft^*(q_0) against Hardy & Towner 2020 uncertainty.",
      symbol: "z(\\mathcal{F}t^\\star)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.correlated_ft_and_tau_n_evaluation.superallowed_Ft_comparison.skew_cayley_3x3_star.pull_exp_sigma",
      defaultPrecision: 2,
      units: null,
    }),
    ew_tri_ft_err_red: Object.freeze({
      name: "ew_tri_ft_err_red",
      description: "Error reduction factor of Ft^*(q_0) over bare-Cabibbo inner-box Ft.",
      symbol: "\\mathcal{R}(\\mathcal{F}t^\\star)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.correlated_ft_and_tau_n_evaluation.superallowed_Ft_comparison.Ft_error_reduction_3x3_vs_pr13277",
      defaultPrecision: 3,
      units: null,
    }),
    ew_tri_mean_be_shift_pct: Object.freeze({
      name: "ew_tri_mean_be_shift_pct",
      description: "Mean Roberts Thomas-Fermi atomic electron-binding phase-space shift (%) across 8 superallowed beta+ emitters.",
      symbol: "\\overline{\\delta f_0^{\\mathrm{TF}}}(\\%)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.correlated_ft_and_tau_n_evaluation.superallowed_Ft_comparison.mean_beta_plus_atomic_Be_phase_space_shift_pct",
      defaultPrecision: 3,
      units: null,
    }),
    ew_tri_lam_star_qcg: Object.freeze({
      name: "ew_tri_lam_star_qcg",
      description: "Correlated Siegert-invariant q-CG axial ratio dressed by Born elastic box lambda^*(q_0).",
      symbol: "\\lambda_{q\\mathrm{CG}}^\\star(q_0)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.correlated_ft_and_tau_n_evaluation.free_neutron_tau_n_correlated_matrix.lambda_star_qcg_born_dressed",
      defaultPrecision: 6,
      units: null,
    }),
    ew_tri_tau_star_qcg_s: Object.freeze({
      name: "ew_tri_tau_star_qcg_s",
      description: "Correlated free-neutron lifetime tau_n^* using (|V_ud^*|, lambda_qCG^*, Delta_R^V, delta_out).",
      symbol: "\\tau_n^\\star(q_0)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.correlated_ft_and_tau_n_evaluation.free_neutron_tau_n_correlated_matrix.skew_cayley_3x3_with_qcg_correlated.tau_n_pred_s",
      defaultPrecision: 6,
      units: "s",
    }),
    ew_tri_tau_star_qcg_rel_pct: Object.freeze({
      name: "ew_tri_tau_star_qcg_rel_pct",
      description: "Relative residual (%) of correlated q-CG tau_n^* against PDG 2024 tau_n = 878.4(5) s.",
      symbol: "\\delta\\tau_n^\\star(\\%)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.correlated_ft_and_tau_n_evaluation.free_neutron_tau_n_correlated_matrix.skew_cayley_3x3_with_qcg_correlated.rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    ew_tri_tau_star_sym3_s: Object.freeze({
      name: "ew_tri_tau_star_sym3_s",
      description: "Correlated free-neutron lifetime tau_n^* on the Sym^3 axial arm.",
      symbol: "\\tau_{n,\\mathrm{Sym}^3}^\\star(q_0)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.correlated_ft_and_tau_n_evaluation.free_neutron_tau_n_correlated_matrix.skew_cayley_3x3_with_sym3_correlated.tau_n_pred_s",
      defaultPrecision: 6,
      units: "s",
    }),
    ew_tri_tau_star_sym3_rel_pct: Object.freeze({
      name: "ew_tri_tau_star_sym3_rel_pct",
      description: "Relative residual (%) of Sym^3 correlated tau_n^* against PDG 2024.",
      symbol: "\\delta\\tau_{n,\\mathrm{Sym}^3}^\\star(\\%)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.correlated_ft_and_tau_n_evaluation.free_neutron_tau_n_correlated_matrix.skew_cayley_3x3_with_sym3_correlated.rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    ew_tri_inv_aem_mz_qou: Object.freeze({
      name: "ew_tri_inv_aem_mz_qou",
      description: "QOU-derived inverse electromagnetic coupling alpha_EM^-1(M_Z(q_0); q_0).",
      symbol: "\\alpha_{\\mathrm{EM}}^{-1}(M_Z; q_0)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.calibration_and_electroweak_scales.alpha_em_inv_MZ_qou_85dps",
      defaultPrecision: 7,
      units: null,
    }),
    ew_tri_sin2_onshell: Object.freeze({
      name: "ew_tri_sin2_onshell",
      description: "QOU on-shell weak mixing angle 1 - M_W(q_0)^2 / M_Z(q_0)^2.",
      symbol: "\\sin^2\\theta_W^{\\mathrm{OS}}(q_0)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.two_coupling_projective_weinberg_running.scheme_separation_sirlin1980.on_shell_sin2_1_minus_MW2_MZ2_qou_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    ew_tri_sin2_onshell_rel_pct: Object.freeze({
      name: "ew_tri_sin2_onshell_rel_pct",
      description: "Relative residual (%) of QOU on-shell 1 - M_W^2/M_Z^2 against PDG 2024 on-shell.",
      symbol: "\\delta\\sin^2\\theta_W^{\\mathrm{OS}}(\\%)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.two_coupling_projective_weinberg_running.scheme_separation_sirlin1980.on_shell_rel_pct_vs_pdg2024",
      defaultPrecision: 3,
      units: null,
    }),
    ew_tri_sin2_route_a_k17: Object.freeze({
      name: "ew_tri_sin2_route_a_k17",
      description: "Route-A pure UV-to-IR MS-bar sin^2 theta_W(M_Z) at inv_aU = T_EW/(2*pi), Sweedler k = 17.",
      symbol: "\\sin^2\\theta_W^{\\mathrm{Route\\,A}}(M_Z)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.two_coupling_projective_weinberg_running.route_a_pure_uv_to_ir.Bring_Schwinger_T_EW_over_2pi.Sweedler_k17.sin2_thetaW_MZ_MSbar_pred",
      defaultPrecision: 6,
      units: null,
    }),
    ew_tri_sin2_route_a_k17_rel_pct: Object.freeze({
      name: "ew_tri_sin2_route_a_k17_rel_pct",
      description: "Relative residual (%) of Route-A (T_EW/(2*pi), k=17) MS-bar sin^2 theta_W(M_Z) vs PDG 2024.",
      symbol: "\\delta\\sin^2\\theta_W^{\\mathrm{Route\\,A}}(\\%)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.two_coupling_projective_weinberg_running.route_a_pure_uv_to_ir.Bring_Schwinger_T_EW_over_2pi.Sweedler_k17.sin2_rel_pct_vs_pdg_MSbar",
      defaultPrecision: 3,
      units: null,
    }),
    ew_tri_sin2_route_b_k17: Object.freeze({
      name: "ew_tri_sin2_route_b_k17",
      description: "Route-B QOU-IR-anchored MS-bar sin^2 theta_W(M_Z) at Sweedler k = 17.",
      symbol: "\\sin^2\\theta_W^{\\mathrm{Route\\,B},17}(M_Z)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.two_coupling_projective_weinberg_running.route_b_qou_ir_alpha_em_mz_eliminating_alpha_u.Sweedler_k17.sin2_thetaW_MZ_MSbar_pred",
      defaultPrecision: 6,
      units: null,
    }),
    ew_tri_sin2_route_b_k18: Object.freeze({
      name: "ew_tri_sin2_route_b_k18",
      description: "Route-B QOU-IR-anchored MS-bar sin^2 theta_W(M_Z) at Sweedler k = 18.",
      symbol: "\\sin^2\\theta_W^{\\mathrm{Route\\,B},18}(M_Z)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.two_coupling_projective_weinberg_running.route_b_qou_ir_alpha_em_mz_eliminating_alpha_u.Sweedler_k18.sin2_thetaW_MZ_MSbar_pred",
      defaultPrecision: 6,
      units: null,
    }),
    ew_tri_alpha_s_desert_k18: Object.freeze({
      name: "ew_tri_alpha_s_desert_k18",
      description: "Single-step 1-loop minimal-SM desert strong coupling alpha_s(M_Z) at Route-B k = 18.",
      symbol: "\\alpha_s^{1\\text{-loop}}(M_Z)",
      witnessFile: "computations/standard_model/electroweak-unitarity-triangle.witness.json",
      witnessPath: "data.two_coupling_projective_weinberg_running.route_b_qou_ir_alpha_em_mz_eliminating_alpha_u.Sweedler_k18.alpha_s_MZ_1loop_desert",
      defaultPrecision: 4,
      units: null,
    }),

    // ── Wave-4 Phase 2A (qou-w4m3): Relativistic Born Cottingham + SU(6) Q_iso + Type-B Delta m_np ──
    cott_q0_85dps: Object.freeze({
      name: "cott_q0_85dps",
      description: "Proton-pinned Borromean deformation modulus q_0 (85-dps).",
      symbol: "q_0",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.calibration_inputs.q0_proton_85dps",
      defaultPrecision: 9,
      units: null,
    }),
    cott_alpha_inv_formb: Object.freeze({
      name: "cott_alpha_inv_formb",
      description: "Derived two-loop Bloch-Schwinger inverse fine-structure constant alpha_EM(q_0)^(-1) (85-dps).",
      symbol: "\\alpha_{\\mathrm{EM}}(q_0)^{-1}",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.calibration_inputs.alpha_EM_inv_FormB_85dps",
      defaultPrecision: 9,
      units: null,
    }),
    cott_lambda_d_reeb_MeV: Object.freeze({
      name: "cott_lambda_d_reeb_MeV",
      description: "Zero-fit Reeb nucleon dipole scale Lambda_D^Reeb(q_0) = m_p(q_0) / q_0 (85-dps).",
      symbol: "\\Lambda_D^{\\mathrm{Reeb}}(q_0)",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.zero_fit_hadronic_scales.Lambda_D_Reeb_MeV",
      defaultPrecision: 4,
      units: "MeV",
    }),
    cott_r_p_reeb_fm: Object.freeze({
      name: "cott_r_p_reeb_fm",
      description: "Proton RMS charge radius r_p^Reeb = sqrt(12) hbar c / Lambda_D^Reeb(q_0) (85-dps).",
      symbol: "r_p^{\\mathrm{Reeb}}(q_0)",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.zero_fit_hadronic_scales.r_p_Reeb_fm",
      defaultPrecision: 5,
      units: "fm",
    }),
    cott_r_p_4compton_fm: Object.freeze({
      name: "cott_r_p_4compton_fm",
      description: "Four-Compton proton RMS charge radius r_p^(4 lambda) = 4 hbar c / m_p (85-dps).",
      symbol: "r_p^{(4\\bar\\lambda)}",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.zero_fit_hadronic_scales.r_p_4Compton_fm",
      defaultPrecision: 5,
      units: "fm",
    }),
    cott_lambda_d_4compton_MeV: Object.freeze({
      name: "cott_lambda_d_4compton_MeV",
      description: "Four-Compton dipole scale Lambda_D^(4 lambda) = (sqrt(3)/2) m_p (85-dps).",
      symbol: "\\Lambda_D^{(4\\bar\\lambda)}",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.zero_fit_hadronic_scales.Lambda_D_4Compton_MeV",
      defaultPrecision: 4,
      units: "MeV",
    }),
    cott_mu_p_miyazawa: Object.freeze({
      name: "cott_mu_p_miyazawa",
      description: "Zero-fit Miyazawa-Reeb proton magnetic moment mu_p / mu_N (85-dps).",
      symbol: "\\mu_p(q_0)/\\mu_N",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.zero_fit_hadronic_scales.mu_p_Miyazawa_Reeb_muN",
      defaultPrecision: 5,
      units: null,
    }),
    cott_mu_n_miyazawa: Object.freeze({
      name: "cott_mu_n_miyazawa",
      description: "Zero-fit Miyazawa-Reeb neutron magnetic moment mu_n / mu_N (85-dps).",
      symbol: "\\mu_n(q_0)/\\mu_N",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.zero_fit_hadronic_scales.mu_n_Miyazawa_Reeb_muN",
      defaultPrecision: 5,
      units: null,
    }),
    cott_g_a_sym3: Object.freeze({
      name: "cott_g_a_sym3",
      description: "Zero-fit Sym^3 axial coupling g_A^(0)(q_0) = [5]_{q_0} / (1 + [3]_{q_0}) (85-dps).",
      symbol: "g_A^{(0)}(q_0)",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.zero_fit_hadronic_scales.g_A_Sym3_q0",
      defaultPrecision: 5,
      units: null,
    }),
    cott_f_pi_gt_MeV: Object.freeze({
      name: "cott_f_pi_gt_MeV",
      description: "Chiral Goldberger-Treiman pion decay scale f_pi(q_0) = m_p g_A^(0)(q_0) / (4 pi) (85-dps).",
      symbol: "f_\\pi(q_0)",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.zero_fit_hadronic_scales.f_pi_GoldbergerTreiman_MeV",
      defaultPrecision: 4,
      units: "MeV",
    }),
    cott_m_delta_MeV: Object.freeze({
      name: "cott_m_delta_MeV",
      description: "Zero-fit decuplet-to-octet q-dimension Delta(1232) pole scale ([5]_{q_0} / [2]_{q_0}^2) m_p (85-dps).",
      symbol: "m_\\Delta(q_0)",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.zero_fit_hadronic_scales.m_Delta_10_over_8_MeV",
      defaultPrecision: 4,
      units: "MeV",
    }),
    cott_m_rho_MeV: Object.freeze({
      name: "cott_m_rho_MeV",
      description: "Zero-fit vector-meson dominance rho pole scale sqrt(2/3) m_p (85-dps).",
      symbol: "m_\\rho(q_0)",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.zero_fit_hadronic_scales.m_rho_VMD_2_over_3_MeV",
      defaultPrecision: 4,
      units: "MeV",
    }),
    cott_static_dipole_reeb_MeV: Object.freeze({
      name: "cott_static_dipole_reeb_MeV",
      description: "Closed-form static dipole Cottingham limit -(5/32) alpha_EM(q_0) Lambda_D^Reeb(q_0) (85-dps).",
      symbol: "\\Delta m_{np}^{\\mathrm{static,Reeb}}",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.cottingham_elastic_born_rt05.static_dipole_limit_Reeb_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_static_dipole_4compton_MeV: Object.freeze({
      name: "cott_static_dipole_4compton_MeV",
      description: "Closed-form static dipole Cottingham limit -(5/32) alpha_EM(q_0) Lambda_D^(4 lambda) (85-dps).",
      symbol: "\\Delta m_{np}^{\\mathrm{static,4\\bar\\lambda}}",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.cottingham_elastic_born_rt05.static_dipole_limit_4Compton_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_dm_wl_disp_MeV: Object.freeze({
      name: "cott_dm_wl_disp_MeV",
      description: "Walker-Loud once-subtracted dispersive elastic Born Cottingham pole (Miyazawa-Reeb moments, 85-dps).",
      symbol: "\\Delta m_{np}^{\\mathrm{el,WL}}(q_0)",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.cottingham_elastic_born_rt05.dm_np_WL_once_subtracted_disp_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_dm_wl_sub_el_MeV: Object.freeze({
      name: "cott_dm_wl_sub_el_MeV",
      description: "Walker-Loud elastic subtraction integral over T_1^Born(0, -Q^2) (85-dps).",
      symbol: "\\Delta m_{np}^{\\mathrm{sub,el}}(q_0)",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.cottingham_elastic_born_rt05.dm_np_WL_born_sub_el_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_dm_wl_full_born_MeV: Object.freeze({
      name: "cott_dm_wl_full_born_MeV",
      description: "Full Walker-Loud-Carlson-Miller relativistic Born Cottingham self-energy (85-dps).",
      symbol: "\\Delta m_{np}^{\\mathrm{Born,WL}}(q_0)",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.cottingham_elastic_born_rt05.dm_np_WL_full_born_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_dm_gl_causal_born_MeV: Object.freeze({
      name: "cott_dm_gl_causal_born_MeV",
      description: "Gasser-Leutwyler (1975) / GHLR causal relativistic elastic Born Cottingham self-energy (85-dps).",
      symbol: "\\Delta m_{np}^{\\mathrm{Born,GL}}(q_0)",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.cottingham_elastic_born_rt05.dm_np_GL_causal_born_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_dm_pauli_f2_diff_MeV: Object.freeze({
      name: "cott_dm_pauli_f2_diff_MeV",
      description: "Exact Pauli-F_2^2 difference between Gasser-Leutwyler causal Born and WLCM full Born (85-dps).",
      symbol: "\\Delta m_{np}^{\\mathrm{Born,GL}} - \\Delta m_{np}^{\\mathrm{Born,WL}}",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.cottingham_elastic_born_rt05.dm_np_GL_minus_WL_Pauli_F2_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_dm_wl_disp_su6_MeV: Object.freeze({
      name: "cott_dm_wl_disp_su6_MeV",
      description: "Walker-Loud once-subtracted dispersive elastic Born Cottingham pole on 1-body Reeb-SU(6) moments (85-dps).",
      symbol: "\\Delta m_{np}^{\\mathrm{el,WL,SU(6)}}(q_0)",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.cottingham_elastic_born_rt05.dm_np_WL_disp_Reeb_SU6_1body_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_beta_m_np_1e4_fm3: Object.freeze({
      name: "cott_beta_m_np_1e4_fm3",
      description: "Leading-loop HBchiPT + Delta(1232) isovector magnetic polarizability beta_M^(n-p)(q_0) in 10^(-4) fm^3.",
      symbol: "\\beta_M^{n-p}(q_0)/(10^{-4}\\,\\mathrm{fm}^3)",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.beta_M_n_minus_p_1e4_fm3",
      defaultPrecision: 4,
      units: null,
    }),
    cott_dm_sub_inel_2mrho_MeV: Object.freeze({
      name: "cott_dm_sub_inel_2mrho_MeV",
      description: "Inelastic magnetic-polarizability subtraction integral cut off by m_rho-dipole form factor up to Lambda_0 = 2 m_rho (85-dps).",
      symbol: "\\Delta m_{np}^{\\mathrm{sub,inel}}(2 m_\\rho)",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.dm_sub_inel_at_Lambda0_2mRho_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_dm_sub_inel_mdelta_MeV: Object.freeze({
      name: "cott_dm_sub_inel_mdelta_MeV",
      description: "Inelastic magnetic-polarizability subtraction integral up to Lambda_0 = m_Delta (85-dps).",
      symbol: "\\Delta m_{np}^{\\mathrm{sub,inel}}(m_\\Delta)",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.dm_sub_inel_at_Lambda0_mDelta_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_dm_ope_ct_MeV: Object.freeze({
      name: "cott_dm_ope_ct_MeV",
      description: "Collins / Z-pole OPE high-Q^2 counterterm above Lambda_0 = 2 m_rho (85-dps).",
      symbol: "\\Delta m_{np}^{\\mathrm{ct}}",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.dm_ope_high_Q2_counterterm_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_dm_strong_typeb_MeV: Object.freeze({
      name: "cott_dm_strong_typeb_MeV",
      description: "Type-B (3, 1) four-strand strong isospin split (q_0^2 - 1)^4 m_p (#13260, 85-dps).",
      symbol: "\\Delta m_{np}^{\\mathrm{strong,TypeB}}(q_0)",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.dm_strong_TypeB_31_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_su6_dm_np_MeV: Object.freeze({
      name: "cott_su6_dm_np_MeV",
      description: "Net neutron-proton mass split combining Type-B (3, 1) strong split and 1-body Reeb-SU(6) once-subtracted Cottingham pole (85-dps).",
      symbol: "\\Delta m_{np}^{\\mathrm{SU(6)}}",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.arm_A_su6_1body_typeB_plus_WL_once_sub_elastic.dm_np_pred_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_su6_dm_np_rel_pct: Object.freeze({
      name: "cott_su6_dm_np_rel_pct",
      description: "Relative residual (%) of 1-body Reeb-SU(6) Cottingham + Type-B Delta m_np vs CODATA 2022.",
      symbol: "\\delta(\\Delta m_{np}^{\\mathrm{SU(6)}})",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.arm_A_su6_1body_typeB_plus_WL_once_sub_elastic.dm_np_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    cott_su6_m_n_MeV: Object.freeze({
      name: "cott_su6_m_n_MeV",
      description: "Predicted neutron mass m_n under 1-body Reeb-SU(6) Cottingham + Type-B strong split (85-dps).",
      symbol: "m_n^{\\mathrm{SU(6)}}",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.arm_A_su6_1body_typeB_plus_WL_once_sub_elastic.m_n_pred_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_su6_m_n_rel_ppm: Object.freeze({
      name: "cott_su6_m_n_rel_ppm",
      description: "Relative residual (ppm) of m_n^(SU(6)) vs CODATA 2022.",
      symbol: "\\delta(m_n^{\\mathrm{SU(6)}})",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.arm_A_su6_1body_typeB_plus_WL_once_sub_elastic.m_n_rel_ppm",
      defaultPrecision: 2,
      units: null,
    }),
    cott_su6_q_beta_MeV: Object.freeze({
      name: "cott_su6_q_beta_MeV",
      description: "Free-neutron Q_beta endpoint under 1-body Reeb-SU(6) Cottingham + Type-B strong split (85-dps).",
      symbol: "Q_{\\beta^-}^{\\mathrm{SU(6)}}",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.arm_A_su6_1body_typeB_plus_WL_once_sub_elastic.q_beta_pred_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_su6_q_beta_rel_pct: Object.freeze({
      name: "cott_su6_q_beta_rel_pct",
      description: "Relative residual (%) of Q_beta^(SU(6)) vs CODATA 2022.",
      symbol: "\\delta(Q_{\\beta^-}^{\\mathrm{SU(6)}})",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.arm_A_su6_1body_typeB_plus_WL_once_sub_elastic.q_beta_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    cott_armA_dm_np_MeV: Object.freeze({
      name: "cott_armA_dm_np_MeV",
      description: "Net neutron-proton mass split combining Type-B (3, 1) strong split and Miyazawa-Reeb once-subtracted Cottingham pole (85-dps).",
      symbol: "\\Delta m_{np}^{(\\mathrm{A})}",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.arm_A_typeB_plus_WL_once_sub_elastic.dm_np_pred_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_armA_dm_np_rel_pct: Object.freeze({
      name: "cott_armA_dm_np_rel_pct",
      description: "Relative residual (%) of Miyazawa-Reeb once-subtracted Cottingham + Type-B Delta m_np vs CODATA 2022.",
      symbol: "\\delta(\\Delta m_{np}^{(\\mathrm{A})})",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.arm_A_typeB_plus_WL_once_sub_elastic.dm_np_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    cott_armA_m_n_MeV: Object.freeze({
      name: "cott_armA_m_n_MeV",
      description: "Predicted neutron mass m_n under Miyazawa-Reeb once-subtracted Cottingham + Type-B strong split (85-dps).",
      symbol: "m_n^{(\\mathrm{A})}",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.arm_A_typeB_plus_WL_once_sub_elastic.m_n_pred_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_armA_m_n_rel_ppm: Object.freeze({
      name: "cott_armA_m_n_rel_ppm",
      description: "Relative residual (ppm) of m_n^(A) vs CODATA 2022.",
      symbol: "\\delta(m_n^{(\\mathrm{A})})",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.arm_A_typeB_plus_WL_once_sub_elastic.m_n_rel_ppm",
      defaultPrecision: 2,
      units: null,
    }),
    cott_armA_q_beta_MeV: Object.freeze({
      name: "cott_armA_q_beta_MeV",
      description: "Free-neutron Q_beta endpoint under Miyazawa-Reeb once-subtracted Cottingham + Type-B strong split (85-dps).",
      symbol: "Q_{\\beta^-}^{(\\mathrm{A})}",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.arm_A_typeB_plus_WL_once_sub_elastic.q_beta_pred_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_armA_q_beta_rel_pct: Object.freeze({
      name: "cott_armA_q_beta_rel_pct",
      description: "Relative residual (%) of Q_beta^(A) vs CODATA 2022.",
      symbol: "\\delta(Q_{\\beta^-}^{(\\mathrm{A})})",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.arm_A_typeB_plus_WL_once_sub_elastic.q_beta_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    cott_armB_dm_em_MeV: Object.freeze({
      name: "cott_armB_dm_em_MeV",
      description: "Total zero-fit electromagnetic Cottingham self-energy (full WLCM Born + HBchiPT polarizability subtraction at 2 m_rho + OPE counterterm, 85-dps).",
      symbol: "\\Delta m_{np}^{\\mathrm{EM,full}}(q_0)",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.arm_B_typeB_plus_WL_full_born_polarizability_2mRho.dm_EM_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_armB_dm_np_MeV: Object.freeze({
      name: "cott_armB_dm_np_MeV",
      description: "Net neutron-proton mass split combining Type-B (3, 1) strong split and full Born + HBchiPT polarizability Cottingham self-energy (85-dps).",
      symbol: "\\Delta m_{np}^{(\\mathrm{B})}",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.arm_B_typeB_plus_WL_full_born_polarizability_2mRho.dm_np_pred_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_armB_dm_np_rel_pct: Object.freeze({
      name: "cott_armB_dm_np_rel_pct",
      description: "Relative residual (%) of full polarizability-dressed Cottingham + Type-B Delta m_np vs CODATA 2022.",
      symbol: "\\delta(\\Delta m_{np}^{(\\mathrm{B})})",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.arm_B_typeB_plus_WL_full_born_polarizability_2mRho.dm_np_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    cott_armB_m_n_MeV: Object.freeze({
      name: "cott_armB_m_n_MeV",
      description: "Predicted neutron mass m_n under full polarizability-dressed Cottingham + Type-B strong split (85-dps).",
      symbol: "m_n^{(\\mathrm{B})}",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.arm_B_typeB_plus_WL_full_born_polarizability_2mRho.m_n_pred_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_armB_m_n_rel_ppm: Object.freeze({
      name: "cott_armB_m_n_rel_ppm",
      description: "Relative residual (ppm) of m_n^(B) vs CODATA 2022.",
      symbol: "\\delta(m_n^{(\\mathrm{B})})",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.arm_B_typeB_plus_WL_full_born_polarizability_2mRho.m_n_rel_ppm",
      defaultPrecision: 2,
      units: null,
    }),
    cott_armB_q_beta_MeV: Object.freeze({
      name: "cott_armB_q_beta_MeV",
      description: "Free-neutron Q_beta endpoint under full polarizability-dressed Cottingham + Type-B strong split (85-dps).",
      symbol: "Q_{\\beta^-}^{(\\mathrm{B})}",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.arm_B_typeB_plus_WL_full_born_polarizability_2mRho.q_beta_pred_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    cott_armB_q_beta_rel_pct: Object.freeze({
      name: "cott_armB_q_beta_rel_pct",
      description: "Relative residual (%) of Q_beta^(B) vs CODATA 2022.",
      symbol: "\\delta(Q_{\\beta^-}^{(\\mathrm{B})})",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.arm_B_typeB_plus_WL_full_born_polarizability_2mRho.q_beta_rel_pct",
      defaultPrecision: 3,
      units: null,
    }),
    cott_bor_13268_net_MeV: Object.freeze({
      name: "cott_bor_13268_net_MeV",
      description: "Effective 1-scale pre-fibre Borromean diquark-quadrupole net nucleon split q_0^(-1/2) R_Bor^(4)(q_0) m_p (#13268, 85-dps).",
      symbol: "\\Delta\\mathfrak{m}_{np}^{\\mathrm{Bor}}(q_0)",
      witnessFile: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
      witnessPath: "data.polarizability_and_type_b_closure.reconciliation_13268_borromean_diquark_quadrupole_net_MeV",
      defaultPrecision: 6,
      units: "MeV",
    }),
    tb_eq_defect_trace_q0: Object.freeze({
      name: "tb_eq_defect_trace_q0",
      description: "Two-dimensional (2,1) Type-B reflection defect trace tr(I_2 - T_0^{-1}) = 1 - q_0^{-2} at proton-pinned q_0.",
      symbol: "\\mathrm{tr}(I_2 - T_0^{-1})",
      witnessFile: "computations/probes/muon-type-b-discharge-verify.witness.json",
      witnessPath: "data.stage_t2_algebraic_identities.type_b_reflection_defect_trace_q0",
      defaultPrecision: 8,
      units: null,
    }),
    tb_eq_trM3_V3m1_q0: Object.freeze({
      name: "tb_eq_trM3_V3m1_q0",
      description: "Pure-(2,1) three-strand Ocneanu-Markov trace tr_{M,3}(z_0, h_0; V^3 - 1) at proton-pinned q_0.",
      symbol: "\\mathrm{tr}_{M,3}(V^3 - 1)",
      witnessFile: "computations/probes/muon-type-b-discharge-verify.witness.json",
      witnessPath: "data.stage_t2_algebraic_identities.trM3_borromean_V3_sub_1_q0",
      defaultPrecision: 8,
      units: null,
    }),
    tb_eq_trM4_P1_q0: Object.freeze({
      name: "tb_eq_trM4_P1_q0",
      description: "Factored four-strand Type-B Markov boundary trace tr_{M,4}((V^3 - 1)(D_1 - 1)) at proton-pinned q_0.",
      symbol: "\\mathrm{tr}_{M,4}(P_1)",
      witnessFile: "computations/probes/muon-type-b-discharge-verify.witness.json",
      witnessPath: "data.stage_t2_algebraic_identities.trM4_P1_closed_85dps",
      defaultPrecision: 8,
      units: null,
    }),
    tb_eq_li2q_ratio_O1: Object.freeze({
      name: "tb_eq_li2q_ratio_O1",
      description: "Homogeneous pole-order-one cancellation ratio Li_2^q(-F_Bor(q_0)) / Li_2^q(-1) at proton-pinned q_0.",
      symbol: "R_{\\mathrm{Li}_2^q}^{(1)}(q_0)",
      witnessFile: "computations/probes/muon-type-b-discharge-verify.witness.json",
      witnessPath: "data.stage_t2_algebraic_identities.i5p0_linear_li2q_tower_ratio_O1",
      defaultPrecision: 6,
      units: null,
    }),
    tb_eq_delta_k_q0: Object.freeze({
      name: "tb_eq_delta_k_q0",
      description: "Z/3Z color-singlet equipartitioned per-quark Type-B boundary counterterm delta_k(q_0) = -(1/3) tr_{M,4}(P_1)(8 G).",
      symbol: "\\delta k(q_0)",
      witnessFile: "computations/probes/muon-type-b-discharge-verify.witness.json",
      witnessPath: "data.proton_pinned_muon_discharge_85dps.delta_k_at_q0_85dps",
      defaultPrecision: 7,
      units: null,
    }),
    tb_eq_twelve_minus_dk: Object.freeze({
      name: "tb_eq_twelve_minus_dk",
      description: "Pole-corrected proton calibration constant 12 - delta_k(q_0) at 85 dps.",
      symbol: "12 - \\delta k(q_0)",
      witnessFile: "computations/probes/muon-type-b-discharge-verify.witness.json",
      witnessPath: "data.proton_pinned_muon_discharge_85dps.twelve_minus_delta_k_at_q0_85dps",
      defaultPrecision: 10,
      units: null,
    }),
    tb_eq_m_mu_pred_MeV: Object.freeze({
      name: "tb_eq_m_mu_pred_MeV",
      description: "Predicted muon rest mass under Type-B color-singlet equipartition discharge (MeV, 85 dps).",
      symbol: "\\mathfrak{m}_\\mu^{\\mathrm{TypeB}}",
      witnessFile: "computations/probes/muon-type-b-discharge-verify.witness.json",
      witnessPath: "data.proton_pinned_muon_discharge_85dps.m_mu_type_b_pred_MeV",
      defaultPrecision: 10,
      units: null,
    }),
    tb_eq_m_mu_sigma_MeV: Object.freeze({
      name: "tb_eq_m_mu_sigma_MeV",
      description: "Propagated 1-sigma calibration uncertainty on predicted Type-B muon rest mass (MeV).",
      symbol: "\\sigma_{\\mathrm{pred}}(\\mathfrak{m}_\\mu^{\\mathrm{TypeB}})",
      witnessFile: "computations/probes/muon-type-b-discharge-verify.witness.json",
      witnessPath: "data.proton_pinned_muon_discharge_85dps.m_mu_type_b_sigma_pred_MeV",
      defaultPrecision: 3,
      units: null,
    }),
    tb_eq_m_mu_bare_ppb: Object.freeze({
      name: "tb_eq_m_mu_bare_ppb",
      description: "Bare proton-pinned muon relative error vs direct CODATA-2022 m_mu (ppb).",
      symbol: "\\delta_{\\mathrm{bare}}(m_\\mu)",
      witnessFile: "computations/probes/muon-type-b-discharge-verify.witness.json",
      witnessPath: "data.proton_pinned_muon_discharge_85dps.m_mu_bare_rel_ppb_direct",
      defaultPrecision: 6,
      units: null,
    }),
    tb_eq_m_mu_ppb: Object.freeze({
      name: "tb_eq_m_mu_ppb",
      description: "Type-B equipartition-discharged muon relative error vs direct CODATA-2022 m_mu (ppb).",
      symbol: "\\delta_{\\mathrm{TypeB}}(m_\\mu)",
      witnessFile: "computations/probes/muon-type-b-discharge-verify.witness.json",
      witnessPath: "data.proton_pinned_muon_discharge_85dps.m_mu_type_b_ppb_err_direct",
      defaultPrecision: 4,
      units: null,
    }),
    tb_eq_m_mu_pull_sigma: Object.freeze({
      name: "tb_eq_m_mu_pull_sigma",
      description: "Type-B equipartition-discharged muon pull vs direct CODATA-2022 experimental uncertainty.",
      symbol: "z_{\\mathrm{exp}}(m_\\mu)",
      witnessFile: "computations/probes/muon-type-b-discharge-verify.witness.json",
      witnessPath: "data.proton_pinned_muon_discharge_85dps.m_mu_type_b_pull_sigma_exp",
      defaultPrecision: 3,
      units: null,
    }),
    tb_eq_reduction_factor: Object.freeze({
      name: "tb_eq_reduction_factor",
      description: "Muon relative error reduction factor |delta_bare / delta_TypeB|.",
      symbol: "\\mathcal{R}_{\\mu}",
      witnessFile: "computations/probes/muon-type-b-discharge-verify.witness.json",
      witnessPath: "data.proton_pinned_muon_discharge_85dps.error_reduction_factor_bare_over_type_b",
      defaultPrecision: 4,
      units: null,
    }),
    tb_eq_mtau_me_pred: Object.freeze({
      name: "tb_eq_mtau_me_pred",
      description: "Downstream Q = 2/3 Koide tau-to-electron mass ratio propagated from m_mu^{TypeB}.",
      symbol: "(\\mathfrak{m}_\\tau / m_e)^{\\mathrm{TypeB}}",
      witnessFile: "computations/probes/muon-type-b-discharge-verify.witness.json",
      witnessPath: "data.downstream_koide_tau_propagation.m_tau_over_m_e_type_b_85dps",
      defaultPrecision: 9,
      units: null,
    }),
    tb_eq_koide_gap_bare_ppb: Object.freeze({
      name: "tb_eq_koide_gap_bare_ppb",
      description: "Koide m_tau/m_e offset (ppb) between bare proton-pinned m_mu and measured CODATA m_mu.",
      symbol: "\\Delta_{\\mathrm{Koide}}^{\\mathrm{bare}}",
      witnessFile: "computations/probes/muon-type-b-discharge-verify.witness.json",
      witnessPath: "data.downstream_koide_tau_propagation.koide_R2a_vs_R1_gap_bare_ppb",
      defaultPrecision: 5,
      units: null,
    }),
    tb_eq_koide_gap_tb_ppb: Object.freeze({
      name: "tb_eq_koide_gap_tb_ppb",
      description: "Koide m_tau/m_e offset (ppb) between Type-B discharged m_mu and measured CODATA m_mu.",
      symbol: "\\Delta_{\\mathrm{Koide}}^{\\mathrm{TypeB}}",
      witnessFile: "computations/probes/muon-type-b-discharge-verify.witness.json",
      witnessPath: "data.downstream_koide_tau_propagation.koide_R2a_vs_R1_gap_type_b_ppb",
      defaultPrecision: 3,
      units: null,
    }),
    tb_eq_mtau_me_ppm: Object.freeze({
      name: "tb_eq_mtau_me_ppm",
      description: "Downstream Koide m_tau/m_e relative residual (ppm) vs CODATA-2022.",
      symbol: "\\delta_{\\mathrm{CODATA}}(m_\\tau / m_e)",
      witnessFile: "computations/probes/muon-type-b-discharge-verify.witness.json",
      witnessPath: "data.downstream_koide_tau_propagation.m_tau_over_m_e_type_b_rel_ppm_codata",
      defaultPrecision: 4,
      units: null,
    }),
    tb_eq_mtau_me_pull_sigma: Object.freeze({
      name: "tb_eq_mtau_me_pull_sigma",
      description: "Downstream Koide m_tau/m_e pull vs CODATA-2022 experimental uncertainty.",
      symbol: "z_{\\mathrm{exp}}(m_\\tau / m_e)",
      witnessFile: "computations/probes/muon-type-b-discharge-verify.witness.json",
      witnessPath: "data.downstream_koide_tau_propagation.m_tau_over_m_e_type_b_pull_sigma_codata",
      defaultPrecision: 3,
      units: null,
    }),
    cg_unit_step_pred_MeV: Object.freeze({
      name: "cg_unit_step_pred_MeV",
      description: "Zero-parameter q-Chebyshev second-order Coleman-Glashow baryon-octet combination (unit-step arm) at local patch benchmark q_0.",
      symbol: "\\Delta_{\\mathrm{CG}}^{(1)}(q_0)",
      witnessFile: "computations/eightfold_way/eightfold-quark-nf-coleman-glashow.witness.json",
      witnessPath: "data.part3_coleman_glashow_second_order_qou_8q7e.pdg_2024_coleman_glashow_comparison_MeV.CG_predicted_unit_step_q0_MeV",
      defaultPrecision: 4,
      units: "MeV",
    }),
    cg_unit_step_pull_sigma: Object.freeze({
      name: "cg_unit_step_pull_sigma",
      description: "Magnitude of experimental pull (sigma) for unit-step second-order q-Chebyshev Coleman-Glashow prediction vs PDG 2024.",
      symbol: "\\lvert z_{\\mathrm{exp}}(\\Delta_{\\mathrm{CG}}^{(1)})\\rvert",
      witnessFile: "computations/eightfold_way/eightfold-quark-nf-coleman-glashow.witness.json",
      witnessPath: "data.part3_coleman_glashow_second_order_qou_8q7e.pdg_2024_coleman_glashow_comparison_MeV.unit_step_abs_z_score",
      defaultPrecision: 3,
      units: null,
    }),
    cg_qcheb_unit_ratio: Object.freeze({
      name: "cg_qcheb_unit_ratio",
      description: "Zero-parameter unit-step q-Chebyshev Coleman-Glashow ratio Delta_CG / (Delta_Xi - Delta_N) at local patch benchmark q_0.",
      symbol: "\\Delta_{\\mathrm{CG}}^{(1)} / (\\Delta_\\Xi - \\Delta_N)",
      witnessFile: "computations/eightfold_way/eightfold-quark-nf-coleman-glashow.witness.json",
      witnessPath: "data.part3_coleman_glashow_second_order_qou_8q7e.zero_parameter_qcheb_ratios_at_q0.unit_step_CG_over_dXi_minus_dN_85dps",
      defaultPrecision: 6,
      units: null,
    }),
    gmo_decuplet_r0_twostep: Object.freeze({
      name: "gmo_decuplet_r0_twostep",
      description: "Two-step balanced q-Chebyshev baryon-decuplet second-difference curvature ratio r_0 = h_0^2 + 2 at local patch benchmark q_0.",
      symbol: "r_{0}^{(2)}(q_0)",
      witnessFile: "computations/eightfold_way/eightfold-casimir-gmo-second-order.witness.json",
      witnessPath: "data.qou_8pl2_crossing_energy_second_order_discriminators.baryon_octet_and_decuplet_audit.zero_parameter_qcheb_decuplet_ratio_predictions_85dps.two_step_r0_eq_h0_sq_plus_2",
      defaultPrecision: 6,
      units: null,
    }),
    sm_molien_d6_warsaw_dof: Object.freeze({
      name: "sm_molien_d6_warsaw_dof",
      description: "First-principles 1-generation SMEFT Molien-Weyl Hilbert series real operator count at mass dimension d = 6 (76 Delta B = 0 + 8 |Delta B| = 1).",
      symbol: "N_{d=6}^{\\mathrm{SMEFT,1g}}",
      witnessFile: "computations/standard_model/sm-molien-kaon34-d6order.witness.json",
      witnessPath: "data.esvm_sm_1gen_molien_weyl_hilbert_series.eom_ibp_reduced_counts_by_mass_dimension.d_6_warsaw_real_dof",
      defaultPrecision: 2,
      units: null,
    }),
    sm_patisalam_k7_GeV: Object.freeze({
      name: "sm_patisalam_k7_GeV",
      description: "Pati-Salam d = 6 geometric-mean Sweedler midpoint threshold scale M_{4C}^{(k=7)}(q_0) = sqrt(M_Z M_R) at local patch benchmark q_0.",
      symbol: "M_{4C}^{(k=7)}(q_0)",
      witnessFile: "computations/standard_model/sm-ffw-rows5-20-rows31-35.witness.json",
      witnessPath: "data.qou_50aa_rows31_32_35_scale_origins_and_chiral_observables.row31_patisalam_d6_scale_and_selection.m4c_k7_geometric_mean_gev_85dps",
      defaultPrecision: 6,
      units: "GeV",
    }),
  });

/** Return the entry registered under `name`, or `undefined`. */
export function lookupValue(name: string): WitnessedValueEntry | undefined {
  return WITNESSED_VALUES[name];
}

/** Iterate over all registered names — useful for validation. */
export function registeredNames(): readonly string[] {
  return Object.freeze(Object.keys(WITNESSED_VALUES));
}

/**
 * Names of entries that are **fully verified** (no `needsReview` flag).
 * The codemod uses this list to decide which literals to rewrite —
 * pending entries are never auto-applied.
 */
export function verifiedNames(): readonly string[] {
  return Object.freeze(
    Object.values(WITNESSED_VALUES)
      .filter(e => !e.needsReview)
      .map(e => e.name),
  );
}
