import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pauli-factor-wedderburn",
  title:
    "Pauli factor $F_{\\mathrm{Pauli}}$ is the alt/sym Wedderburn-block trace ratio",
  lean: {
    ref: "qou:QOU.BraidKnot.pauli_factor_wedderburn",
    validation: "not_checked",
  },
  uses: [
    "prop:confinement-categorical",
  ],
  tags: [
    "pauli-factor",
    "wedderburn",
    "alternating-block",
    "symmetric-block",
    "trace-ratio",
    "fermion-statistics",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/pauli_factor_wedderburn_probe.py",
    witness: "computations/probes/pauli-factor-wedderburn-probe.witness.json",
    status: "verified",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `rem:gram-matrix-spectral-connection` from uses: the trace-ratio identity is proved from nonvanishing of the symmetric-block trace (Lean `pauli_factor_wedderburn`); the Gram/E-infinity remark is context and carries `conj:e-infinity-page-identifications` into the cone (owner: propagation runs both ways)." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration pauli_factor_wedderburn proves only that the Pauli factor, defined as the quotient of two supplied traces, times the symmetric-block trace equals the alternating-block trace; the identification with the Wedderburn-block characters of $H_n(R,q)$ and the formula $(-1)^w q^{-2w}$ are not formalised." },
    {
      kind: "caveat",
      date: "2026-11-16",
      body: "The statement previously said $F_{\\mathrm{Pauli}}$ vanishes for bosonic braids and is a unit for fully fermionic ones. Both blocks are one-dimensional, so the character ratio is $(-1)^w q^{-2w}$ ($w$ = writhe): always a unit, never zero (this matches `computations/probes/pauli_factor_wedderburn_probe.py`). The vanishing Pauli factor used in `computations/spectral_decomposition_qvalue_d.py` is a different object, $|\\mathrm{tr}_M(e_{(1^3)} T_\\beta e_{(1^3)})| / |\\mathrm{tr}_M(T_\\beta)|$, which is identically zero under convention D because $y_{(1^3)} = 0$, for every braid. Neither object has the bosonic/fermionic behaviour that was claimed.",
    },
  ],
});
