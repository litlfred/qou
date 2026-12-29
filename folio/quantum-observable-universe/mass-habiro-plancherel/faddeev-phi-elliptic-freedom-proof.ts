import { proof } from "../../schema/builders";

export default proof({
  label: "prf:faddeev-phi-elliptic-freedom",
  title: "Proof: the two Faddeev shift equations are preserved by any doubly periodic factor",
  uses: ["lem:faddeev-phi-elliptic-freedom"],
});
