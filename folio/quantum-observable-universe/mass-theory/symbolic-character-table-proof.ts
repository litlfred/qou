import { proof } from "../../schema/builders";

export default proof({
  label: "prf:symbolic-character-table",
  title: "Proof of the symbolic single-generator and pair character table",
  uses: ["prop:symbolic-character-table"],
  cites: ["hoefsmit1974", "sagan2001", "geckpfeiffer2000"],
});
