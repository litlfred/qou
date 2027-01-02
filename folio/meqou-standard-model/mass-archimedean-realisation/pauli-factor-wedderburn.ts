import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pauli-factor-wedderburn",
  title:
    "Pauli factor $F_{\\mathrm{Pauli}}$ is the alt/sym Wedderburn-block trace ratio",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.PauliFactorWedderburn.pauli_factor_wedderburn",
  },
  uses: [
    "meqou-geometry-and-mass:prop:confinement-categorical",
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
    { kind: "status", date: "2026-12-07", body: "Lean `QOU.MassTheory.Backing.PauliFactorWedderburn` takes the two one-dimensional characters of $H_n(R,q)$ as algebra maps (trivial $\\sigma_i \\mapsto q$; sign $=$ trivial $\\circ$ Goldman–Iwahori $\\theta$, $\\sigma_i \\mapsto -q^{-1}$) and proves, for every braid word, $\\chi_{(1^n)} = (-1)^{p+m} q^{-2p} q^{2m}\\,\\chi_{(n)}$ (`sign_eq_pauli_mul_triv`), that $\\chi_{(n)}$ and the factor are units, and that the factor depends only on the writhe." },
    {
      kind: "caveat",
      date: "2026-11-16",
      body: "The statement previously said $F_{\\mathrm{Pauli}}$ vanishes for bosonic braids and is a unit for fully fermionic ones. Both blocks are one-dimensional, so the character ratio is $(-1)^w q^{-2w}$ ($w$ = writhe): always a unit, never zero (this matches `computations/probes/pauli_factor_wedderburn_probe.py`). The vanishing Pauli factor used in `computations/spectral_decomposition_qvalue_d.py` is a different object, $|\\mathrm{tr}_M(e_{(1^3)} T_\\beta e_{(1^3)})| / |\\mathrm{tr}_M(T_\\beta)|$, which is identically zero under convention D because $y_{(1^3)} = 0$, for every braid. Neither object has the bosonic/fermionic behaviour that was claimed.",
    },
  ],
});
