import { example } from "../../schema/builders";

/**
 * The six-term Gröbner–Shirshov normal form of the nucleon Hecke
 * element and its Markov trace in characters.
 */
export default example({
  label: "ex:nucleon-hecke-element-normal-form",
  title: "Six-term normal form and Markov trace of the nucleon",
  interprets: "def:nucleon-hecke-element",
  uses: ["def:nucleon-hecke-element"],
  tags: [
    "nucleon",
    "normal-form",
    "hecke-algebra",
    "markov-trace",
    "witness",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **Witness**: `breit-wheeler-nucleon-nf.witness.json`." },
  ],
});
