import { remark } from "../../schema/builders";

export default remark({
  label: "rem:brings-q-hyperbolic-geometry",
  title: "q-Hyperbolic Geometry on Bring's Curve",
  interprets: "meqou-foundations:prop:jackson-q-bessel-contiguity-recurrence",
  tags: ["brings-curve", "q-bessel", "quantum-hyperbolic-plane"],
  cites: ["jackson1905"],
  uses: [
    "rem:brings-curve",
    "meqou-foundations:prop:jackson-q-bessel-contiguity-recurrence"
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Provenance: Jackson (1905, Proc. London Math. Soc. s2-2(1), 192-220, DOI 10.1112/plms/s2-2.1.192) defines the first- and second-kind basic Bessel functions J_nu^{(1)}(x;q) and J_nu^{(2)}(x;q) via basic hypergeometric power series.",
    },
  ],
});
