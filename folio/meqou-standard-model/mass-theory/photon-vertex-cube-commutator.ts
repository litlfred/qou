import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-vertex-cube-commutator",
  title: "The cube of the photon vertex is a commutator of pure-braid generators",
  lean: { ref: "qou:HeckeTemperleyLieb.KohnoThree.photon_vertex_cube_every_item" },
  uses: ["def:photon", "prop:borromean-photon-factorisations"],
  cites: ["kohno1985"],
  tags: ["photon", "borromean", "pure-braid", "drinfeld-kohno", "lie-algebra", "linking-neutrality"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: HeckeTemperleyLieb.KohnoThree.photon_vertex_cube_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21302." },
    {
      kind: "status",
      date: "2026-11-28",
      body: "(Superseded 2026-12-28.) Owner card choice 2026-11-28 21:43Z, *\"Everything, plus Baxterised R(u)\"* (thread \"Relate transfer matrices to Lie algebra and photon\"; review doc https://claude.ai/artifact/Uq287qia8aKztLdtfhaWsj). Lean: `QOU.TransferMatrixLie.vertex_cube_eq_commutator`, `vertex_cube_eq_commutatorElement` (sorry-free), in any group with two braid-related elements. Independently checked on the faithful Artin action of B3 on F3 (`/mnt/project-files/transfer-lie-photon-2026-11-28/artin.py`), which also finds V^3 = [A01, A02^-1] = [A12^-1, A02^-1]. Kohno's identification of the associated graded is cited, not proved in Lean; `QOU.QFTMath.InfPureBraid` builds U(t_n) but not the comparison map.",
    },
  ],
});
