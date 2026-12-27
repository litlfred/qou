import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-beta-gamma-gamma-canonical-derivation",
  title:
    "The categorical-chain reading of the $\\mathfrak{Q}_\\beta$ precision ladder, traced through cat-action → Frobenius → Wedderburn → Wenzl bridge on canonical typed-$B_3$ braids",
  interprets: "rem:q-beta-categorical-precision-ladder",
  uses: ["rem:kashiwara-jones-alternation-interpretation", "def:qbeta-d-frame-ck-ladder"],
  cites: [
    "wenzl1988",
    "jones1985",
    "hoefsmit1974",
  ],
  tags: [
    "gamma-gamma",
    "categorical-derivation",
    "story-A-vs-B",
    "wenzl-bridge",
    "story-B-canonical",
    "1ppb-roadmap",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-22",
      body: "Owner card 2026-12-22, \"State the scope, drop 'validated'\": the claim that $c_3 = -2$ is empirically validated (a 112-fold smaller residual) held only at the auxiliary loop parameter. Evidence: `computations/qbeta/qbeta-c3-ladder-trace-convention-sensitivity.witness.json` (proton pin: $c_3 \\approx -1.76$ at $\\sqrt q/(q+1)$, $\\approx -974$ at $q^3/(q^2+1)$).",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body: "The categorical derivation steps summarised here are carried by `prop:hoefsmit-V21-cos-symmetrization`, `prop:markov-trace-frobenius-selection`, `prop:hecke-1d-irrep-closed-form-character`, `conj:tau-M-asymptotic-rep-theory` and `rem:q-beta-categorical-precision-ladder`.",
    },
    {
      kind: "status",
      body: "This is a **derivation summary**, documenting the conclusion of the\nγγ chain trace. The chain itself is per-step formalised by:\n\n- [`prop:hoefsmit-V21-cos-symmetrization`](#prop:hoefsmit-V21-cos-symmetrization) (Step 1)\n- [`prop:markov-trace-frobenius-selection`](#prop:markov-trace-frobenius-selection) (Step 2)\n- [`prop:hecke-1d-irrep-closed-form-character`](#prop:hecke-1d-irrep-closed-form-character) (Steps 3-4)\n- [`conj:tau-M-asymptotic-rep-theory`](#conj:tau-M-asymptotic-rep-theory) (Steps 7-9)\n- [`rem:q-beta-categorical-precision-ladder`](#rem:q-beta-categorical-precision-ladder) (full ladder)",
    },
  ],
});
