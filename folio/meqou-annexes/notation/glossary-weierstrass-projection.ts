import { remark } from "../../schema/builders";

export default remark({
  label: "rem:glossary-weierstrass-projection",
  title: "Weierstrass projection $\\wp_q(z)$",
  tags: [
    "glossary",
    "weierstrass",
    "elliptic-function",
    "descartes",
    "projection",
    "lattice",
  ],
  // The ref carries the MODULE path `QOU/Archimedean/WeierstrassProjection.lean`
  // plus the declaration name. The previous `QOU.Archimedean.weierstrassProjection`
  // resolved to the *wrong* file: its module prefix is `QOU.Archimedean`, and
  // `QOU/Archimedean.lean` exists but contains no Weierstrass declaration —
  // a silent mis-resolution rather than a visible break.
  //
  // Target: `noncomputable def weierstrassProjection : R_q → R_q → PowerSeries R_q_rat`,
  // the formal cleared-pole Weierstrass series Z² ℘_q(Z) over ℚ[q, q⁻¹]⟦Z⟧.
  // Its differential equation is proved unconditionally as `weierstrass_diff_eq`
  // in the same module (via `MathlibExt.FormalWeierstrassLaurentODE`).
  lean: { ref: "qou:QOU.MassTheory.WeierstrassProjection.weierstrassProjection",
    validation: "not_checked",
  },
  uses: [
    "meqou-geometry-and-mass:prop:descartes-elliptic-curve",
  ],
  defines: ["weierstrass-projection"],
});
