import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pontryagin-invariant-twice-milnor",
  title:
    "Proof: Pontryagin's invariant of two three-component links is twice the difference of their Milnor numbers",
  of: "prop:pontryagin-invariant-twice-milnor",
  uses: ["prop:pontryagin-invariant-twice-milnor"],
});
