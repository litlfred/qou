import { definition } from "../../schema/builders";

export default definition({
  label: "def:hecke-chebyshev-crossing-coefficients",
  defines: ["hecke-chebyshev-crossing-coefficients"],
  title: "Ring-first Hecke--Chebyshev crossing coefficients of $\\sigma^n$ and $T_{2,n}$",
  uses: [
    "def:hecke-transfer-matrix-operator",
    "prop:transfer-matrix-difference-equation",
  ],
  tags: [
    "torus-knot",
    "chebyshev",
    "transfer-matrix",
    "hecke-algebra",
    "recurrence",
    "ring-first",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Promoted to Volume 0 (`qou-axp1` Tranche A6b-prep) as the particle-free `[CommRing R]` crossing-coefficient sequence $(a_n, a_{n-1})$ of $\\sigma^n$ / $T_+^n = T(h; a_n, a_{n-1})$ in $H_2(R, q)$ (`a_0 = 0, a_1 = 1, a_{n+1} = h a_n + a_{n-1}`), matching `prop:transfer-matrix-difference-equation`.",
    },
  ],
});
