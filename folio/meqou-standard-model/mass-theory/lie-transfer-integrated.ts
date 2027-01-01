import { remark } from "../../schema/builders";

export default remark({
  label: "rem:lie-transfer-integrated",
  interprets: "prop:drinfeld-kohno-enveloping-algebra",
  title: "Lie algebras, differential operators and difference equations in one filtered picture",
  uses: ["meqou-foundations:prop:transfer-matrix-difference-equation", "prop:kz-flat-every-n", "prop:drinfeld-kohno-enveloping-algebra", "prop:photon-vertex-cube-commutator", "prop:photon-vertex-lie-invisible", "prop:photon-vertex-sl2", "prop:photon-augmentation-jet", "prop:baxterised-hecke-ybe", "prop:quantum-torus-q-difference-kernel", "meqou-foundations:prop:skew-poisson-integration", "meqou-foundations:rem:enveloping-algebra"],
  cites: ["kohno1987", "drinfeld1991", "blanes-casas-oteo-ros2009"],
  tags: ["lie-algebra", "divided-powers", "difference-equation", "differential-operator", "transfer-matrix", "photon", "drinfeld-kohno"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-28",
      body: "Owner card choice 2026-11-28 21:43Z, *\"Everything, plus Baxterised R(u)\"* (thread \"Relate transfer matrices to Lie algebra and photon\"; review doc https://claude.ai/artifact/Uq287qia8aKztLdtfhaWsj). Item D of the review: a restatement that ties existing blocks together. It adds no new mathematics; each sentence points to a block. The q-symmetriser normalisation sentence is standard (Geck-Pfeiffer) and is not checked in Lean here. The literature on exponentials of tangent operators (Magnus via Blanes-Casas-Oteo-Ros 2009, held in library/phys-rep09; Quillen 1968, Kirillov-Reshetikhin 1990, Hasse-Schmidt derivations) is partly cited in prose only; the owner has another agent ingesting the rest (2026-11-28).",
    },
  ],
});
