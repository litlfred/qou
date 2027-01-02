import { proof } from "../../schema/builders";

export default proof({
  label: "prf:os-reflection-positivity-from-reeb",
  title: "Proof of the reflection-positive field on the thermal circle",
  of: "prop:os-reflection-positivity-from-reeb",
  uses: [
    "prop:os-reflection-positivity-from-reeb",
    "meqou-geometry-and-mass:prop:haar-state-thermal-reflection-positivity",
    "meqou-foundations:def:reeb-thermal-circle",
  ],
  cites: ["chen-junge2023"],
});
