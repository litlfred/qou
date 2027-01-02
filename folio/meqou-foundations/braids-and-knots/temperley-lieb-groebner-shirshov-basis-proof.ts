import { proof } from "../../schema/builders";

export default proof({
  label: "prf:temperley-lieb-groebner-shirshov-basis",
  of: "prop:temperley-lieb-groebner-shirshov-basis",
  title: "Proof: The Gröbner–Shirshov basis of the Temperley–Lieb algebra",
  uses: ["prop:temperley-lieb-groebner-shirshov-basis", "thm:jones-markov-trace"],
  cites: ["bergman1978"],
  lean: { ref: "qou:QOU.MathlibExt.TemperleyLiebGrobner.kim_lee_proposition_3_1" },
});
