import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:fl-leaves-are-dressing-orbits",
  title: "Theorem 7.2 (Tetraplectic leaves are dressing orbits)",
  provedIn: { cite: "fothleitner2003", locator: "§7, Thm. 7.2" },
  proofs: ["prf:fl-leaves-are-dressing-orbits"],
  uses: ["def:fl-dressing-action", "prop:fl-leaves-in-cells", "fl-flag-lambda"],
  cites: ["fothleitner2003"],
});
