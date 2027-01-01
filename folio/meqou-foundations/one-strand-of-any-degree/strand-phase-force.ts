import { prose } from "../../schema/builders";

export default prose({
  label: "prose:strand-phase-force",
  title: "Carrier, phase and force",
  uses: ["def:strand-force", "prop:phase-or-force"],
});
