import { proof } from "../../schema/builders";

export default proof({
  label: "prf:murakami-murakami-kashaev-coloured-jones",
  of: "prop:murakami-murakami-kashaev-coloured-jones",
  title: "Proof that Kashaev's invariant of links is the coloured Jones polynomial",
  uses: ["prop:murakami-murakami-kashaev-coloured-jones", "prop:alexander-theorem", "prop:markov-theorem"],
  cites: ["murakami-murakami2001", "kashaev1997"],
  lean: { ref: "qou:QOU.LinkCarrier.KashaevJones.murakami_murakami",
    validation: "not_checked",
  },
});
