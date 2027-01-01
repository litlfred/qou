import { proof } from "../../schema/builders";

export default proof({
  label: "prf:euler-heisenberg-vacuum-birefringence-and-schwinger",
  proves: "thm:euler-heisenberg-vacuum-birefringence-and-schwinger",
  uses: ["thm:euler-heisenberg-vacuum-birefringence-and-schwinger"],
  tags: ["euler-heisenberg", "schwinger-field", "proof"],
});
