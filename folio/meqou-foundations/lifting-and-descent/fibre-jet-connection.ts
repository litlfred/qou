import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fibre-jet-connection",
  title: "The connection on the first jets of a fibre bundle",
  lean: {
    ref: "qou:MathlibExt.VerticalConnection.fibre_jet_connection",
  },
  uses: ["cor:jet-prolongation-C", "ex:c-quantum-universe"],
  cites: ["kobayashi1963", "bismut1986"],
  proofs: ["prf:fibre-jet-connection"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Bean qou-pzx7. Lean: over a commutative ring $\\mathcal{A}$ of functions on $E$, with vector fields $\\mathrm{Der}_k(\\mathcal{A})$, a projection $v$ to the vertical fields, a metric covariant derivative along the fibres, and a set of horizontal fields that spans and preserves $g_V$. Argued in the proof only: that horizontal lifts of fields on $B$ are such a set, that the Levi-Civita connections of the fibres form one covariant derivative, that $T = \\pi^*T^*B$ with the pull-back of the Levi-Civita connection is a metric connection, that $\\mathrm{Hom}(\\pi^*TB, V) \\cong \\pi^*T^*B \\otimes V$, and that $\\mathrm{O}(r)$ has dimension $r(r-1)/2$. The setting is an open set with orthonormal frames; the gluing is the frame-change rule, as for `cor:jet-prolongation-C`.",
    },
  ],
  tags: ["archimedean", "jet-bundle", "vertical-connection", "state-bundle"],
});
