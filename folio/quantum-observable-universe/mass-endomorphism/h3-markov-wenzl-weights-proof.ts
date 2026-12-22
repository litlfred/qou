import { proof } from "../../schema/builders";

export default proof({
  label: "prf:h3-markov-wenzl-weights",
  title: "Proof of Closed-form Jones/Temperley–Lieb weights on $H_3(q)$ (Borromean Jones polynomial)",
  uses: ["prop:h3-markov-wenzl-weights", "def:quantum-observable-universe", "def:fundamental-object", "rem:exclusion-forces-convention-d"],
  cites: ["kazhdanwenzl1993"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Temperley–Lieb uniqueness argument (... $z = q^3/(q^2+1)$; `QOU.BraidsAndKnots.MarkovTraceTLUniqueness`)" },
  ],
});
