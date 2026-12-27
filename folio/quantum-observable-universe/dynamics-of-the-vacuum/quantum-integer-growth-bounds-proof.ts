import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-integer-growth-bounds",
  title: "Proof: growth bounds for the symmetric $q$-integer at real $q$",
  uses: ["prop:quantum-integer-growth-bounds", "def:q-step"],
});
