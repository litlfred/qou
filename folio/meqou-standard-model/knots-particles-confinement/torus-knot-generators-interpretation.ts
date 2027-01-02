import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-geometry-and-mass:prop:torus-knot-generators",
  label: "rem:torus-knot-generators-interpretation",
  title: "Physical interpretation of the torus-knot generators",
  uses: [
    "meqou-geometry-and-mass:prop:torus-knot-generators",
    "meqou-geometry-and-mass:prop:s5-equivariant-torus-knots",
    "meqou-geometry-and-mass:prop:cohomological-embedding",
    "meqou-geometry-and-mass:rem:color-tube-interpretation",
    "meqou-foundations:def:recursive-brane-tower",
    "ident:electroweak-higgs-torus-link-triplet",
    "def:beta-decay-skein",
    "meqou-foundations:prop:one-variable-alexander-torus",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card 2027-01-02, relayed by the swarm manager. On \"Knot T(3,5): correct the roughly 12 pages that call it the weak force or boson, so that they call it the vertex of the weak interaction (an assumption), with W, Z and Higgs as the links T(2,4), T(2,6), T(2,8)?\": \"Yes, correct them (Recommended)\". On \"Which vertex is the knot T(3,5) in the book?\": \"Beta decay (Recommended)\". The page called T(3,5) a force carrier and then said that it is not the weak carrier." },
  ],
});
