import { proof } from "../../schema/builders";

export default proof({
  label: "prf:matter-without-roots",
  title: "Proof that matter crossings need no root of $q$",
  uses: ["prop:matter-without-roots", "meqou-foundations:prop:coherent-strands"],
});
