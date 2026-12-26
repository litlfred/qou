import { proof } from "../../schema/builders";

export default proof({
  label: "prf:commutative-image-degeneration",
  of: "prop:commutative-image-degeneration",
  title: "Proof that the braid relation identifies two commuting Hecke generators",
  uses: ["prop:commutative-image-degeneration"],
  lean: { ref: "qou:QOU.Eightfold.isUnit_of_heckeQuad" },
});
