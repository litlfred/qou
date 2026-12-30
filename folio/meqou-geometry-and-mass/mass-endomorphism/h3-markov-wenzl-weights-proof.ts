import { proof } from "../../schema/builders";

export default proof({
  label: "prf:h3-markov-wenzl-weights",
  title: "Proof of Closed-form Jones/Temperley–Lieb weights on $H_3(q)$ (Borromean Jones polynomial)",
  uses: ["prop:h3-markov-wenzl-weights", "meqou-foundations:def:quantum-observable-universe", "meqou-foundations:def:fundamental-object", "meqou-foundations:rem:exclusion-forces-convention-d"],
  cites: ["kazhdanwenzl1993"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Lean support cited there: QOU.QuantumObservableUniverse.braiding_eq_kauffman. Former wording: the normal-form basis in the Lean proof; at $q = 1$ it gives $1/4$. The Lean proof also gives uniqueness of the three weights whenever $[3]_q$ is invertible, without the condition on $h$. | condition 5, excludes rank one (`QOU.QuantumObservableUniverse.fibreRank_eq_two_of_chiral`). The second is | torsion-free, $s = p^3$ (`QOU.QuantumObservableUniverse.twistScalar_eq_cube`). If also | acts as zero on $V^{\\otimes 3}$ (`QOU.QuantumObservableUniverse.antisymmetriser_eq_zero`). This is what the | a direct computation, not part of the Lean proof, shows" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Temperley–Lieb uniqueness argument (... $z = q^3/(q^2+1)$; `QOU.BraidsAndKnots.MarkovTraceTLUniqueness`)" },
  ],
});
