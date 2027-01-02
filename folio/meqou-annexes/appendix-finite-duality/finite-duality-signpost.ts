import { prose } from "../../schema/builders";

export default prose({
  label: "prose:finite-duality-signpost",
  title: "Finite duality over ordered rings in Volume 0",
  uses: [
    "meqou-foundations:prop:ordered-ring-farkas",
    "meqou-foundations:prop:lp-weak-duality-ordered-ring",
    "meqou-foundations:prop:lp-strong-duality",
    "meqou-foundations:thm:lp-duality-ordered-ring",
    "meqou-foundations:prop:sdp-weak-duality",
    "meqou-foundations:prop:lagrangian-dual-function",
    "meqou-foundations:prop:lagrangian-dual-ray-cells",
    "meqou-foundations:prop:relaxed-vertex-rounding",
    "meqou-foundations:prop:canonical-exact-penalty-and-resistance-sandwich",
    "meqou-foundations:prop:cascade-termination-light-cone",
  ],
});
