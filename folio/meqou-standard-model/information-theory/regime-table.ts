import { remark } from "../../schema/builders";

export default remark({
  label: "rem:regime-table",
  title: "Master regime table for the aether deformation parameter $q$",
  tags: [
    "regime",
    "limits",
    "summary",
    "reference",
  ],
  interprets: "meqou-foundations:def:aether-parameter",
  cites: ["abdo2009", "amelinocamelia2013"],
  uses: [
    "meqou-foundations:def:quantum-planck-constant",
    "meqou-foundations:def:information-speed-of-light",
    "meqou-geometry-and-mass:def:operational-entropy",
    "meqou-geometry-and-mass:rem:hausdorff-dimension-recurrence",
    "meqou-geometry-and-mass:def:gravitational-constant",
    "rem:dsr-planck-scale-phenomenology",
    "conj:dispersion-suppression-scale",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-24",
      body: "Bean qou-d93c: resolved the `rem:`/`def:` link-text mismatches (`rem:operational-entropy` -> `#def:operational-entropy`, `rem:gravitational-constant` -> `#def:gravitational-constant`) and declared all referenced blocks and bibliography keys.",
    },
  ],
});
