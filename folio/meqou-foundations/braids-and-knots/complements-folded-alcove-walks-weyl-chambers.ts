import { remark } from "../../schema/builders";

export default remark({
  label: "rem:complements-folded-alcove-walks-weyl-chambers",
  title:
    "Compléments sur les marches d'alcôves pliées et les chambres de Weyl: Folded Hecke Alcove Walks, Weyl-Chamber Projections, and $A_3$ Root--Weight Duality",
  interprets: "thm:folded-walk-jet-cutoff-and-interval-pruner",
  uses: [
    "thm:folded-walk-jet-cutoff-and-interval-pruner",
    "prop:trace-locality-meets-gs-non-locality",
  ],
  cites: ["ram2006", "schwer2006", "kapovich-leeb-millson2008"],
  tags: [
    "hecke-algebra",
    "alcove-walk",
    "groebner-shirshov",
    "weyl-chamber",
    "root-lattice",
    "complements",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-08",
      body:
        "Compute Accelerator 4 (qou-ca4f) EGA/SGA Compléments block: contrasts global Gröbner-Shirshov reduction with Ram (2006) and Schwer (2006) positively folded Hecke alcove walks and Kapovich-Leeb-Millson (2008) convex Weyl-chamber polyhedral projections, and records the explicit root-lattice Q(A_3) = D_3 = Lambda_FCC (tetrahedral-octahedral complex with octahedral cells and delta(q) > 0) vs weight-lattice P(A_3) = D_3^* = Lambda_BCC (tilde{A}_3 Sommerville disphenoid apartment) distinction.",
    },
  ],
});
