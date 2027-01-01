import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:phi-b-unitary-bar-odd",
  label: "rem:faddeev-function-decay-phase",
  title: "Faddeev's function and the phase of a decay",
  tags: ["faddeev", "modular-double", "bar-odd", "decay"],
  uses: ["prop:phi-b-unitary-bar-odd", "meqou-geometry-and-mass:conj:binding-qbeta-complex-volume"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-22",
      body: "The definition-to-contour identity for real $b$ is proved in Lean (bean `qou-phx1`): `Complex.Faddeev.phiB_eq_extension_inv` (identity on the axis), `Complex.Faddeev.fibrePhi_faddeevPhi` (both shift equations). The total-function class `QOU.MathlibExt.PhiBFibreExtension` is inhabited exactly when $b^2$ is not a ratio of two odd positive integers (`phiBFibreExtensionOfPos`, `isEmpty_phiBFibreExtension`).",
    },
    {
      kind: "note",
      date: "2026-12-27",
      body: "Text kept from conj:algebraic-geometric-dilog-equivalence when that conjecture was retired (owner card 2026-12-27). The argument identification and the channel identity are hypotheses, not claims.",
    },
  ],
});
