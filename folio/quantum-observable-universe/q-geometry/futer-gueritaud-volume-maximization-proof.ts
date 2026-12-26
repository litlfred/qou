import { proof } from "../../schema/builders";

export default proof({
  label: "prf:futer-gueritaud-volume-maximization",
  title: "Proof: Casson–Rivin volume maximisation",
  uses: [
    "prop:futer-gueritaud-volume-maximization",
    "thm:rivin-concavity-one-tetrahedron",
  ],
  cites: ["futer-gueritaud-angled"],
});
