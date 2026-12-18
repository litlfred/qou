import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:toffoli-hadamard-universality",
  title: "Toffoli and Hadamard are universal for quantum computation",
  lean: { ref: "qou:QOU.InformationTheory.ToffoliHadamard.toffoli_hadamard_computational_universality", validation: "leanok" },
  provedIn: { cite: "shi2002", locator: "Thm. 1.2 (see also aharonov2003, Thm. 1)" },
  cites: ["shi2002", "aharonov2003"],
  tags: ["toffoli", "hadamard", "quantum-universality", "quantum-circuit", "classical"],
  authorNotes: [
    { kind: "note", date: "2026-12-16", body: "Lean (`qou-12h1`): `QOU.InformationTheory.ToffoliHadamard.toffoli_hadamard_computational_universality` (`QOU/InformationTheory/ToffoliHadamardUniversality.lean`) formalises Shi (2002) Thm. 1.2 / Aharonov (2003) Thm. 1 ring-first at Stage `T2` over any ordered commutative ring $R$ with dyadic Hadamard witness $2 s^2 = 1$: exact $(m + 1)$-qubit real-amplitude simulation preserving the first-$m$-qubit Born distribution (`encodeReal_simulates_circuit`), norm-square preservation of all Toffoli+Hadamard circuits (`evalTHCircuit_normSq_preserved`), Aharonov's explicit 12-gate 3-qubit infinite-order rotation $W_{\\mathrm{Ah}}^n |111\\rangle \\neq |111\\rangle$ for all $n \\ge 1$ (`aharonov_toffoli_hadamard_infinite_order`), and polynomial-size $T \\cdot c_{\\mathrm{SK}} \\cdot (T + \\mathrm{logInvEps})^d$ compilation within $\\varepsilon$ in total variation on the first $m$ qubits. Sorry-free; `#print axioms` shows no `sorryAx`." },
  ],
});
