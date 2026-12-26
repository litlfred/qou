import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-singlet-unique-character",
  of: "prop:colour-singlet-unique-character",
  title: "Proof of on the colour-singlet channel every braid word acts by the sign character, and the unrestricted Markov trace is not a character",
  lean: { ref: "qou:QOU.StandardModel.ColourSingletUniqueCharacter.char_gen_eq" },
  uses: ["prop:colour-singlet-unique-character"],
});
