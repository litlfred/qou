import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-connection-unique",
  title: "Proof of uniqueness of categorical connections up to gauge",
  uses: [
    "prop:categorical-connection-unique",
    "def:categorical-connection",
    "prop:categorical-connection-exists",
    "prop:categorical-connection-exists-braided",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration `QOU.CategoricalConnection.unique_up_to_gauge` proves a different and narrower fact: when the multiplication $\\mu$ is an epimorphism, two connections with the same $1$-form object and the same right-hand side of the Leibniz rule are equal, because the rule fixes $\\mu \\circ \\nabla$ and $\\mu$ can be cancelled. It does not form differences of connections and does not state the affine structure." },
  ],
});
