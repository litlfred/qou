import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cp-character-ratio-writhe",
  title: "Proof that the alternating-to-symmetric character ratio depends only on length and writhe",
  uses: ["prop:cp-character-ratio-writhe"],
});
