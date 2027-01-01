import { proof } from "../../schema/builders";

export default proof({
  label: "prf:dt-spectrum-bar-eigenspace",
  title: "Proof that the $5_2$ DT-spectrum split is a bar-eigenspace decomposition",
  uses: ["prop:dt-spectrum-bar-eigenspace", "meqou-foundations:def:bar-involution"],
  cites: ["garoufalidis-gu-marino2023peacock", "garoufalidis-gu-marino2021"],
  citedSteps: [{ cite: "garoufalidis-gu-marino2023peacock", locator: "§3.2, eqs. (96)–(98)" }],
});
