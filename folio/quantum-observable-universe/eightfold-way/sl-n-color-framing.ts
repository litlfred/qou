import { proposition } from "../../schema/builders";

/**
 * The SU(N) framing of the Hecke generator, and the one-gluon color factors.
 *
 * The Hecke generator sigma (eigenvalues q, -q^{-1}) is the gl_N braiding.
 * Rescaled by q^{-1/N} it becomes the SU(N) braiding, whose log-exponents
 * are exactly twice the one-gluon color factors (C_2(R) - 2C_F)/2. The
 * rescaling is forced by requiring the color singlet Lambda^N V to braid
 * trivially with V; it is not chosen to match the color-factor ratio.
 *
 * ANTI-FITTING: the scalar q^{-1/N} is fixed by the singlet-transparency
 * condition alone (forced_framing_eq_inv). The ratio (N+1)/(N-1) = 2 at
 * N = 3 is then a consequence. The color factors are standard SU(N) group
 * theory.
 *
 * Created 2026-11-15 (bean qou-sl3f, PR #7830). Owner ruling G5 = (a),
 * relayed by the qou-qs0e coordinator: adopt the SU(N) frame for color
 * observables only.
 *
 * Lean: QOU/Braiding/SlNFramingColourFactor.lean, sorry-free, nine
 * declarations. lean.ref names the forcing lemma, which is the block's
 * load-bearing claim; the exponent identities are slExp_sym_eq /
 * slExp_anti_eq / glExp_*_eq / sl_ratio_eq_two_iff in the same namespace.
 * The equality of the monodromy with q^2 is checked on explicit Jimbo
 * matrices (N = 2, 3) and by Young contents (all N) in
 * computations/probes/sl_n_framing_colour_factor_probe.py, not in Lean.
 */
export default proposition({
  label: "prop:sl-n-color-framing",
  title: "The $\\mathrm{SU}(N)$ framing reproduces the one-gluon color factors",
  uses: ["prop:color-su3-from-g2"],
  cites: ["kassel1995", "jimbo1986"],
  lean: { ref: "qou:QOU.Braiding.SlNFraming.forced_framing_eq_inv" },
  computation: {
    engine: "python+mpmath",
    script:
      "computations/eightfold_way/eightfold_heatkernel_ospos_v3framing_probe.py",
    witness:
      "computations/eightfold_way/eightfold-heatkernel-ospos-v3framing.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Statement fix (review ew.json, verdict disagree): the statement read items 1, 2 and 4 as facts about the Jimbo braiding operator, but the Lean proves only the exponent identities (slExp_sym_eq, slExp_anti_eq, glExp_*_eq, sl_ratio_eq_two_iff) and, for item 4, `forced_framing_eq_inv` with the monodromy $q^2$ as hypothesis shape. Added a Scope note: the eigenvalue reading is the cited ribbon formula (kassel1995), the monodromy $q^2$ is the cited content formula (checked numerically only in the probe), and what is proved is the arithmetic. The proof now shows the $C_2 - 2C_F$ cancellation for items 1 and 2." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration forced_framing_eq_inv proves item 4 in the form that c^{2N}(x^N)² = 1 with c, x > 0 forces c = x⁻¹; items 1–3 appear in the same file only as exponent identities (slExp_sym_eq, slExp_anti_eq, sl_ratio_eq_two_iff), and their reading as eigenvalues of the Jimbo braiding on Sym²V and Λ²V is not formalised." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The arithmetic of items 1--4 is machine-checked." },
  ],
});
