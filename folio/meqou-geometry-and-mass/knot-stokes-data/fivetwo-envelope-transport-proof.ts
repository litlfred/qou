import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fivetwo-envelope-transport",
  renamedFrom: ["meqou-annexes:prf:fivetwo-envelope-transport"],
  title: "Proof that the $5_2$ envelope transports to $S(\\pi) - S(0) = \\pi^2$",
  uses: ["prop:fivetwo-envelope-transport"],
  tags: ["five-two", "envelope", "mean-value-theorem", "deformed-saddle"],
});
