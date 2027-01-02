import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kz-flat-every-n",
  title: "A KZ-type connection is flat exactly when its residues satisfy the infinitesimal pure braid relations",
  lean: { ref: "qou:QOU.Mass.InfinitesimalPureBraid.curvature_zero_iff_isFlat" },
  uses: ["meqou-geometry-and-mass:def:kz-connection-sl2"],
  cites: ["kohno1987", "drinfeld1991"],
  tags: ["kz-connection", "drinfeld-kohno", "lie-algebra", "flatness", "differential-equation"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): original wording: \"That step is proved here for two strands only ([Hecke monodromy](#conj:hecke-monodromy-step-two)).\" The back-reference now sits in conj:hecke-monodromy-step-two." },
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `conj:hecke-monodromy-step-two` from uses: flatness is proved from invariance of the Casimir and the Arnold relation; the conjecture is the monodromy step that follows and is cited as not proved." },
    {
      kind: "status",
      date: "2026-11-28",
      body: "Owner card choice 2026-11-28 21:43Z, *\"Everything, plus Baxterised R(u)\"* (thread \"Relate transfer matrices to Lie algebra and photon\"; review doc https://claude.ai/artifact/Uq287qia8aKztLdtfhaWsj). Lean (proved earlier, not previously in the paper): `QOU.Mass.InfinitesimalPureBraid.casimir_isFlat`, `curvature_zero_iff_isFlat`, `casimir_curvature_zero`, `kz_sl2_curvature_zero` (sorry-free). The monodromy step, that the holonomy satisfies the Hecke relations for n >= 3, is not proved; it is `conj:hecke-monodromy-step-two`.",
    },
  ],
});
