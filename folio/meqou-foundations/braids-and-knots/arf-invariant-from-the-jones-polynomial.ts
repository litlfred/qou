import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:arf-invariant-from-the-jones-polynomial",
  title: "The Jones polynomial at $t = i$ is the sign of the Arf invariant",
  lean: { ref: "qou:QOU.LinkCarrier.jones_theorem_19" },
  proofs: ["prf:arf-invariant-from-the-jones-polynomial"],
  uses: ["prop:jones-polynomial-of-a-knot-near-one", "prop:positive-braid-genus"],
  cites: ["jones1985"],
  tags: ["jones-polynomial", "arf-invariant", "seifert-form", "gauss-sum"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-xlfx, group 1). Lean (HeckeTemperleyLieb/JonesArf.lean): jones_theorem_19 is W_K(i) = Arf for every braid word; gaussSum_knot is the sum of signs; arf_eq_of_close_eq the independence of the word; jones_corollary_20 the values modulo 8; arf_trefoil, arf_figureEight, arf_seven the examples. In Lean the formula for theta is the definition; SeifertDeterminant.lean proves that its determinant is the Alexander polynomial. Lean gets V^2 = 1 from the action on a module (JonesFourthRoot.lean), the page from the non-degenerate form." },
  ],
});
