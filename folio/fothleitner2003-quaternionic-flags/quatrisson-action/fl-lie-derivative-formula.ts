import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:fl-lie-derivative-formula",
  title: "Theorem 6.1 (Lie derivative along an infinitesimal action)",
  provedIn: { cite: "fothleitner2003", locator: "§6, Thm. 6.1" },
  uses: ["fl-intrinsic-derivative-setup", "def:fl-mult-act"],
  cites: ["fothleitner2003", "luweinstein1990"],
});
