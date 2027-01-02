import { proof } from "../../schema/builders";

export default proof({
  label: "prf:links-from-braid-words",
  title: "Proof that the Bloch classes of three links come out of their braid words",
  uses: ["thm:links-from-braid-words", "thm:region-equations-of-a-link-diagram"],
});
