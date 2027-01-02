import { proof } from "../../schema/builders";

export default proof({
  label: "prf:borromean-markov-trace-closed-form",
  title: "Proof of Borromean Markov trace $\\mathrm{tr}_M(\\beta_{\\mathrm{Bor}}) = (4 + h^2 - 3h^4 - h^6)/(h^2 + 4)$",
  uses: ["prop:borromean-markov-trace-closed-form"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Producer: `y-lambda-wenzl-bridge-symbolic-witness.json`, used by the formal derivation." },
  ],
});
