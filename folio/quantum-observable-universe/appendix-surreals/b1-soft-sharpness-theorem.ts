import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean: the earlier encoding combined two fields of an uninstantiated context class, so it said nothing about the claim; it is in fsh-guts at retired-lean/empty-conjecture-lean-2026-12-11/ (owner card 2026-12-11, \"Retire Lean + beans (Recommended)\"). The conjecture stands with no Lean link until its objects exist; the missing objects are tracked by qou-c6tz. Its argument block prf:b1-soft-sharpness-theorem went to fsh-guts with it (retired-blocks/appendix-surreals/2026-12-11-empty-lean/)." },
    { kind: "status", date: "2026-12-08", body: "Demoted from prop: to conj: (owner card 2026-12-08, 'Fix all 16 in one math PR'). The rank bound is Borel's theorem and $D(z) \\neq 0$ for non-real $z$ is classical; the identification of the depth-2 component of $\\tau_{\\mathrm{arch}}(\\mathrm{Li}_2^q(z_K))$ with a regulator value rests on conj:depth-2-identification-bloch-suslin. The Lean ref combines two fields of the uninstantiated class B1SoftSharpnessContext and is kept as the conjecture's formal shadow. Tracking: qou-sdbm." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration b1_soft_sharpness proves only depth_Mikusinski ≤ depth_Goncharov, obtained from a Borel-regulator non-vanishing that is a hypothesis field of B1SoftSharpnessContext; the non-vanishing of τ_arch(Li_n^q(z_K)) modulo P_{n−1} for every n ≥ 2 is not formalised." },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note.** The Lean sibling's single `ℝ` is the field " +
        "`borel_regulator : ℝ` of `B1SoftSharpnessContext`. Borel's regulator " +
        "is a transcendental period — it is a real number by construction, not " +
        "an element of the substrate ring — so `ℝ` is the correct base ring " +
        "here and is not a gratuitous specialisation. The depth inequality " +
        "`depth_Mikusinski ≤ depth_Goncharov` is the archimedean realisation of " +
        "the statement; no generic-ring form of the regulator exists to " +
        "generalise it to.",
    },
  ],
  label: "conj:b1-soft-sharpness-theorem",
  renamedFrom: ["prop:b1-soft-sharpness-theorem"],
  tracking: ["qou-sdbm", "qou-c6tz"],
  title:
    "Non-vanishing of the depth-2 Borel regulator for non-real shape parameters",
  uses: ["conj:depth-2-identification-bloch-suslin"],
  cites: ["bloch2000", "suslin1991"],
  tags: [
    "soft-sharpness",
    "borel-theorem",
    "polylog-non-vanishing",
    "lewin-theorem",
    "keystone-discharge",
    "graded-mikusinski",
  ],
});
