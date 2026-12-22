import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:fai-projector-coadjoint-orbit-full",
  renamedFrom: ["conj:fai-projector-coadjoint-orbit-conjecture"],
  title: "Rank-1 projectors identify $\\mathbb{P}(V) \\cong G/T$ with a closed coadjoint orbit",
  lean: { ref: "qou:QOU.ProjectorOrbit.projector_coadjoint_orbit", validation: "not_checked" },
  uses: ["lem:fai-projector-coadjoint-orbit", "def:involutive-structure"],
  proofs: ["prf:fai-projector-coadjoint-orbit-full"],
  tags: ["rank-one-projector", "coadjoint-orbit"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Restated from a conjecture and proved (bean qou-1byl; owner card 2026-12-22, verbatim option \"Open one PR with all seven\"; issue #17141). Lean: `QOU.ProjectorOrbit.projector_coadjoint_orbit`." },
  ],
});
