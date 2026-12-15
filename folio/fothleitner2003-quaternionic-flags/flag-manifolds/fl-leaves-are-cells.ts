import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:fl-leaves-are-cells",
  title: "Theorem 5.7 (Tetraplectic leaves are Bruhat cells)",
  proofs: ["prf:fl-leaves-are-cells"],
  uses: ["prop:fl-bruhat-quatrisson-flag", "prop:fl-leaves-in-cells", "fl-spheroid-and-flag"],
  cites: ["fothleitner2003"],
});
