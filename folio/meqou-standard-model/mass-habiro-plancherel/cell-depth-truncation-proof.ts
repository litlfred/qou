import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cell-depth-truncation",
  title: "Proof of the cell-depth truncation statements",
  uses: ["prop:cell-depth-truncation", "meqou-foundations:prop:hecke-semisimple-criterion"],
});
