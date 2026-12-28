import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-length-spectrum-traces",
  title: "The trace conditions behind Bring's length spectrum",
  lean: { ref: "qou:QOU.BringLengthSpectrum.bring_length_spectrum_traces" },
  cites: ["takeuchi1977", "clark-voight2019", "horie-yamauchi2025"],
  tags: ["brings-surface", "length-spectrum", "quaternion-algebra", "arithmetic-group", "selberg-trace"],
  proofs: ["prf:bring-length-spectrum-traces"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "lean.ref is bring_length_spectrum_traces in BringPrincipalTraces.lean (bean qou-tcat), one theorem for (T), (C5), (C2), (S), (W) and (P), over a linearly ordered commutative ring with a positive root of r^2 = 5.",
    },
    {
      kind: "status",
      date: "2026-12-25",
      body: "KG backfill, bean `qou-6hun`. Lean: `QOU/BringsSurface/BringLengthSpectrum.lean`, sorry-free (`takeuchi_lambda_eq`, `takeuchi_signs`, `trace_congr_five`, `trace_ne_one_mod_two`, `systole_trace_min`, `systole_witness_nrd`, `second_witness_nrd`, `systole_witness_congr`, `second_witness_congr`). (P) is `principal_traces` and `principal_traces_attained` in `QOU/BringsSurface/BringPrincipalTraces.lean` (bean `qou-lsp5`), with the integrality of the norm and the bound on the conjugate trace proved there. The identification of Bring's surface group with the principal congruence subgroup is cited, not proved. The geodesic counts 20 and 30 come from a floating-point probe (`computations/probes/bring_length_spectrum/`) and are not part of the statement.",
    },
  ],
});
