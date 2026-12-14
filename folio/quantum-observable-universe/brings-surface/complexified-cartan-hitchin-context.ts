import { remark } from "../../schema/builders";

/**
 * Readings of prop:complexified-cartan-modular-double-hitchin not proved in its
 * Lean: unit tangent homology, Goldman components, theta characteristics and
 * Verlinde, the Fuchsian density.
 */
export default remark({
  label: "rem:complexified-cartan-hitchin-context",
  title: "The unit tangent bundle, flat bundles and theta characteristics of Bring's surface",
  interprets: "prop:complexified-cartan-modular-double-hitchin",
  uses: ["prop:complexified-cartan-modular-double-hitchin", "lem:brings-euler-characteristic"],
  cites: ["verlinde1988", "riera-rodriguez-1992"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved out of `prop:complexified-cartan-modular-double-hitchin` by the result-completeness drain (owner standing rule 2026-12-11, rule 3). Not in Lean: `BringUnitTangentH1` is a model type defined as $\\mathbb{Z}^8 \\oplus \\mathbb{Z}/6$, and `verlindeSU2K2` is defined as the even-spin count.",
    },
  ],
  tags: ["brings-surface", "hitchin", "goldman", "verlinde", "unit-tangent-bundle"],
});
