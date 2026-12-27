import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-fourier-peter-weyl",
  renamedFrom: ["conj:categorical-fourier-peter-weyl"],
  title: "The Fourier transform in Peter–Weyl components",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.FourierTransform.fourier_peterWeyl" },
  proofs: ["prf:categorical-fourier-peter-weyl"],
  uses: ["prop:oq-su2-hopf-bijective-antipode"],
  cites: ["woronowicz1987"],
  tags: ["fourier", "peter-weyl"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Replaces `conj:categorical-fourier-peter-weyl` (bean qou-1zh7). That statement put the decomposition over Z[q,q^-1], where it does not exist (prop:peter-weyl-splitting-units), and identified the component transform with the trace-paired one, which sees only block traces (prop:fourier-block-traces). Audit: docs/audits/2026-12-27-fourier-peter-weyl.md." },
  ],
});
