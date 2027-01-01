import { proof } from "../../schema/builders";

export default proof({
  label: "prf:integral-shuffle-character-trivial",
  title: "Proof that integer shuffle characters vanish on nonempty words",
  uses: ["prop:integral-shuffle-character-trivial"],
});
