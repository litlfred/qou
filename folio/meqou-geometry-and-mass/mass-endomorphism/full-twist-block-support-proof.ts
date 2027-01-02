import { proof } from "../../schema/builders";

export default proof({
  label: "prf:full-twist-block-support",
  title: "Proof that full-twist-fixed elements live on the blocks of content sum zero",
  uses: ["prop:full-twist-block-support"],
  cites: ["mathas1999", "murphy1992"],
});
