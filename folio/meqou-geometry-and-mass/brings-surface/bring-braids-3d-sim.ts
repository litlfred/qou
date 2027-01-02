import { simulator } from "../../schema/builders";

/**
 * Closed braid words on the {5,4} tiling of Bring's
 * surface, on five surfaces in space. The tiling, the gluing and the words are
 * combinatorial; positions are floating point, for drawing only. Checked by
 * tests/bring-braids-3d.test.mjs.
 */
export default simulator({
  label: "sim:bring-braids-3d",
  title: "Closed braids on Bring's surface",
  html: "simulators/bring_braids_3d.html",
  uses: ["meqou-foundations:def:brings-surface", "meqou-foundations:def:braid-closure"],
  tags: ["brings-surface", "hyperbolic-tiling", "braid-closure", "3d", "simulation"],
  defaultView: {
    name: "default",
    title: "The braid $(\\sigma_0\\sigma_1^{-1})^3$ on the closed surface",
    params: { surface: "solid", word: "borromean", zoom: 1.2 },
  },
  views: [
    { name: "hyperboloid", title: "The tiling of the hyperbolic plane on a hyperboloid", params: { surface: "bowl", word: "borromean" } },
    { name: "disc", title: "The tiling in the Poincaré disc", params: { surface: "disc", word: "borromean" } },
    { name: "true-size-ring", title: "A strip round a shortest closed geodesic, at true size", params: { surface: "ring", word: "borromean", loop: "A" } },
    { name: "star-solid", title: "The dodecadodecahedron", params: { surface: "star", word: "borromean" } },
  ],
});
