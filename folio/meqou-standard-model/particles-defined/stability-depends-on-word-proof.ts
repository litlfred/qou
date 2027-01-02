import { proof } from "../../schema/builders";

export default proof({
  label: "prf:stability-depends-on-word",
  of: "prop:stability-depends-on-word",
  title: "Proof: stability depends on the word, not only on its closed braid",
  uses: ["prop:stability-depends-on-word", "def:stable-atom", "prop:categorical-proton-exists"],
  lean: { ref: "qou:QOU.BraidKnot.stability_depends_on_word" },
});
