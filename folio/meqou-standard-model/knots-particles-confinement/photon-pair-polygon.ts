import { remark } from "../../schema/builders";

export default remark({
  label: "rem:photon-pair-polygon",
  title: "The photon-pair vertex as a q-deformed triangle, and the three-particle polytope",
  uses: [
    "prop:photon-pair-cubic",
    "def:q-normal",
    "meqou-foundations:prop:figure-eight-reeb-rotation",
    "meqou-foundations:rem:figure-eight-reeb-rotation-reeb-reading",
    "def:confined-particle",
  ],
  cites: ["furey2016"],
  authorNotes: [
    { kind: "note", date: "2026-11-29", body: "Thread 'Try polytope methods for three particles'. Exact checks (python-flint, exact rational q0 from the 50-digit pin): 27-word expansion matched against chain_reaction_cascade_probe.Chars.chi on 6 random states to 1e-38 at 40 dps; Gram rank of the 243 symmetric basis matrices 243/243; exact reading-3 LP certificate with primal minus dual equal to 0. Scripts: computations/probes/photon_pair_polygon_exact_lp_probe.py." },
  ],
  tags: ["photon-pair", "polytope", "reeb-rotation", "furey", "three-particle", "linear-programming"],
});
