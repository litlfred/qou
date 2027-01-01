import { proof } from "../../schema/builders";

export default proof({
  label: "prf:planar-bounds-sharp",
  title: "Proof that the conditions for planar strands cannot be weakened",
  uses: ["prop:planar-bounds-sharp", "thm:strands-are-planar"],
});
