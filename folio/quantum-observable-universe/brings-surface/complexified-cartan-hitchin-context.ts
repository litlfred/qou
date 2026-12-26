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
  cites: ["verlinde1988", "riera-rodriguez-1992", "atiyah1971", "johnson1980"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "The Verlinde dimensions $16, 136, 800, 3611$ and the level-$2$ value $2^{g-1}(2^g+1)$ are now theorems about the Temperley--Lieb modular category (`genusDim_level_one`, `genusDim_level_two`, `genusDim_four_level_three`, `genusDim_four_level_four`), in place of the citation.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved out of `prop:complexified-cartan-modular-double-hitchin` by the result-completeness drain (owner standing rule 2026-12-11, rule 3). Not in Lean: `BringUnitTangentH1` is a model type defined as $\\mathbb{Z}^8 \\oplus \\mathbb{Z}/6$, and `verlindeSU2K2` is defined as the even-spin count.",
    },
    { kind: "note", date: "2026-12-14", body: "The Lean records this homology as a model type, not as a computation of H_1(T^1 B) (moved from prose)." },
    { kind: "note", date: "2026-12-14", body: "In the Lean the level-2 Verlinde dimension is defined as the even-spin count, so the match holds by definition there (moved from prose)." },
  ],
  tags: ["brings-surface", "hitchin", "goldman", "verlinde", "unit-tangent-bundle"],
});
