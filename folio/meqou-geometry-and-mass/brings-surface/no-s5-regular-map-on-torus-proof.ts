import { proof } from "../../schema/builders";

export default proof({
  label: "prf:no-s5-regular-map-on-torus",
  title: "Proof that no regular map with automorphism group S5 lies on the torus",
  uses: ["prop:no-s5-regular-map-on-torus", "lem:s5-no-euclidean-generating-vector"],
});
