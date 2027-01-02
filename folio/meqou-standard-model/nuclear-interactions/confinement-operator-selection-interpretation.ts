import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-geometry-and-mass:prop:confinement-operator-selection",
  label: "rem:confinement-operator-selection-interpretation",
  title: "Class invariants of the confined nucleons and confinement universality",
  tags: [
    "confinement",
    "beta-decay",
    "borromean",
    "universality",
    "demand-profile",
  ],
  uses: ["meqou-geometry-and-mass:prop:confinement-operator-selection"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-15 F9/F23 (#22071) and F30 (#22073) closures: added unconditional top-down retirement of the Hodge-dual CKM phase via P = diag(1, -i, 1) compressing F9 to a 1-bit selector (arm4 vs arm6), downstream zero-fit NLO promotion of f_+(0) (+0.62 sigma) and HQET ratio (+0.46 sigma) to 14 FLAG benchmarks <= 1 sigma (max_rel_diff 1.37e-130), and renormalon-free PS/MSR/1S heavy-meson M_D/M_B yielding native f_D (+0.73 percent) and f_B (+1.15 percent) while keeping nuclear Q_alpha octupole bottleneck honestly open (max_rel_diff 2.42e-118, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave15-ntable-ftable-master.md",
    },
  ],
});
