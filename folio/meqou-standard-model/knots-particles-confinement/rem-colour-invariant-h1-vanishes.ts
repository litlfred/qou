import { remark } from "../../schema/builders";

export default remark({
  label: "rem:colour-invariant-h1-vanishes",
  title: "Colour-invariant classes in the first cohomology of Bring's surface vanish",
  interprets: "prop:three-generations-even-ladder",
  uses: ["prop:three-generations-even-ladder", "meqou-foundations:def:brings-surface"],
  tags: ["leptons", "generations", "s5", "conditional"],
  authorNotes: [
    { kind: "status", date: "2026-12-13", body: "Owner card 2026-12-13 (record as remark, keep Conditional). Probe `computations/probes/sm_closure/s3_colour_isotypic_h1_probe.py`, audit `docs/audits/2026-12-13-s3-s6-closure-attempt.md`. Beans qou-x4qm, qou-hlx7." },
  ],
});
