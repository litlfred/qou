import { proof } from "../../schema/builders";

export default proof({
  label: "prf:alpha-k-derivation-procedure-sketch",
  renamedFrom: ["rem:alpha-k-derivation-procedure-proof-sketch"],
  sketch: true,
  of: "conj:alpha-k-derivation-procedure",
  title: "Proof sketch: alpha k derivation procedure",
  uses: ["conj:alpha-k-derivation-procedure"],
  authorNotes: [
    { kind: "note", date: "2026-11-21", body: "Moved out of the prose by the voice-leak drain (qou-d4kh, W14b, 2026-11-21): the 60-digit evaluation at the proton pin is the witness `y-lambda-jones-markov-witness.json`." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): For exact rational forms, replace numeric `numpy.linalg.solve` with\n`sympy` over a symbolic $q$." },
  ],
});
