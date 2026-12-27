import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fourier-block-traces",
  title: "The categorical Fourier transform sees the block traces",
  lean: { ref: "qou:QOU.Core.FourierBlockTraces.fourier_block_traces" },
  proofs: ["prf:fourier-block-traces"],
  uses: ["def:categorical-fourier", "prop:categorical-fourier-exists", "prop:q-exponential-exists"],
  tags: ["fourier", "peter-weyl", "trace"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New, with prop:categorical-fourier-peter-weyl (bean qou-1zh7). Audit: docs/audits/2026-12-27-fourier-peter-weyl.md." },
  ],
});
