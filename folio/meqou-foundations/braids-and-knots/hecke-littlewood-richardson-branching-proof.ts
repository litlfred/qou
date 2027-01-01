import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-littlewood-richardson-branching",
  title: "Proof of prop:hecke-littlewood-richardson-branching",
  proves: "prop:hecke-littlewood-richardson-branching",
  uses: ["prop:hecke-littlewood-richardson-branching", "prop:hecke-semisimple-criterion"],
  cites: ["ram1991", "macdonald1995"],
  citedSteps: [{ cite: "ram1991" }, { cite: "macdonald1995", locator: "§I.7" }],
  tags: ["littlewood-richardson", "branching", "hecke-algebra", "wedderburn"],
});
