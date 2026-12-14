import { proof } from "../../schema/builders";

export default proof({
  label: "prf:closed-diagram-frame-coinvariant",
  title: "Proof that closed diagrams are frame-coinvariant",
  uses: ["cor:closed-diagram-frame-coinvariant"],
});
