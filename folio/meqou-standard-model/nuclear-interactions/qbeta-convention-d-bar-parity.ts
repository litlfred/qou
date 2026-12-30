import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:qbeta-convention-d-bar-parity",
  lean: {
    ref: "qou:QOU.Nuclear.QBetaConventionDBarParity.qbeta_convention_d_bar_parity_complete",
  },
  title:
    "Bar-parity obstruction of the $\\mathfrak{Q}_\\beta$ cumulant ladder at $z = q^3/(q^2+1)$, bar-covariant state $1/[2]_q$, and two-row Wedderburn parameterisation",
  uses: [
    "meqou-foundations:def:bar-involution",
    "meqou-foundations:def:quantum-planck-constant",
    "prop:q-beta-cos-resummation",
  ],
  cites: [
    "jones1985",
    "wenzl1988",
  ],
  proofs: ["prf:qbeta-convention-d-bar-parity"],
  tags: [
    "q-beta",
    "bar-involution",
    "markov-cyclicity",
    "wedderburn",
    "temperley-lieb",
    "commutative-ring",
    "cumulants",
  ],
  computation: {
    engine: "python+mpmath",
    script: "computations/probes/qbeta_convention_d_bar_covariant_ladder_probe.py",
    witness: [
      "computations/probes/qbeta-convention-d-bar-covariant-ladder-probe.witness.json",
    ],
    status: "experimental",
  },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): the symmetric parameter was written \"$z_C(s) := s/(1 + s^2)$\" (5 occurrences, lines 3 and 27), renamed $z_{\\mathrm{sym}}$ in prose because the subscript C is the excised \"Convention C\" label (owner ruling 2026-11-24, qou-xu3c). Same expression; no mathematical change." },
    {
      kind: "note",
      date: "2026-12-02",
      body: "Bean qou-cds1 (parent qou-wxhi / qou-cdx1). Proved over arbitrary `[CommRing R]` and `[IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports) in `QOU/Nuclear/QBetaConventionDBarParity.lean`, paired with the 85-dps zero-fit witness `computations/probes/qbeta-convention-d-bar-covariant-ladder-probe.witness.json`.",
    },
  ],
});
