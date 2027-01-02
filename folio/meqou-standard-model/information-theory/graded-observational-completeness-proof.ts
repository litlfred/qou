import { proof } from "../../schema/builders";

export default proof({
  label: "prf:graded-observational-completeness-and-inner-outer-ca",
  of: "thm:graded-observational-completeness-and-inner-outer-ca",
  title:
    "Proof of inner versus outer cellular-automaton decidability and graded Gödel completeness",
  lean: {
    ref: "qou:QOU.Information.boolJetTower_graded_completeness_capstone",
    validation: "not_checked",
  },
  uses: [
    "thm:graded-observational-completeness-and-inner-outer-ca",
    "meqou-geometry-and-mass:thm:geometry-of-incompleteness",
    "meqou-geometry-and-mass:def:jet-horizon",
  ],
  cites: [
    "goedel1930",
    "goedel1931",
    "loeb1955",
    "lawvere1969",
    "pudlak1986",
    "wolpert2008",
    "birkedal2012",
  ],
});
