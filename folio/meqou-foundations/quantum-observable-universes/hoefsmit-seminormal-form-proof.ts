import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hoefsmit-seminormal-form",
  title: "Proof of Hoefsmit's seminormal representations of $H_n(q)$, checked on $H_3(q)$",
  uses: ["prop:hoefsmit-seminormal-form"],
  cites: ["hoefsmit1974", "ram1997", "wenzl1988", "rutherford1948", "jimbo1986", "young1932"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Irreducibility, pairwise non-isomorphism and exhaustion are proved in `QOU.SchurWeyl.HeckeSimpleModules` and `QOU.SchurWeyl.heckeProduct_bijective`." },
  ],
});
