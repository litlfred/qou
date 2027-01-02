import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:taylor-series-from-values-at-roots-of-unity",
  title: "The Taylor series at $q = 1$ from the values at roots of unity",
  lean: { ref: "qou:QOU.BraidKnot.QHabiro.jet_eq_of_values" },
  proofs: ["prf:taylor-series-from-values-at-roots-of-unity"],
  uses: ["prop:habiro-cyclotomic-series", "prop:habiro-ohtsuki-expansion", "prop:habiro-trefoil-cyclotomic-expansion", "meqou-geometry-and-mass:thm:torus-knot-n-dim-jones"],
  cites: ["zagier2001strange", "habiro2000", "masbaum2003", "hikami-lovejoy2014", "bryson-ono-pitman-rhoades2012", "habiro2004cyclotomic"],
  tags: ["habiro-ring", "kontsevich-zagier-series", "coloured-jones-polynomial", "trefoil", "roots-of-unity"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 12). Lean: BraidKnotOctonion/QHabiroTaylor.lean, QHabiroTrefoil.lean and QHabiroTorusKnot.lean. Item 1 is jet_eq_of_values, with the first condition written as divisibility by the cyclotomic polynomial; that the values at primitive roots of unity give this is cyclotomic_dvd_of_root. Item 2 is zagierElement_values, with the trefoil polynomials defined by Morton's formula (torusJones 2 3); that these are the coloured Jones polynomials of the closed braid is jonesPoly_eq_torusJones. All torus knots: toExp_jet_torus, in the variable log q. The second condition of item 1 is a theorem in Lean only in the variable log q (Good.spec_jonesSeries). Not in Lean: the formula of item 3 and the example. A script that is not in the repository checks the Taylor series of item 3 up to h^11, item 3 modulo (q;q)_N for N up to 6, and item 2 for N up to 8." },
  ],
});
