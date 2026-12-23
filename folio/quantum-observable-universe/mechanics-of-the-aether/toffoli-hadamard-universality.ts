import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:toffoli-hadamard-universality",
  title: "Toffoli and Hadamard are universal for quantum computation",
  lean: { ref: "qou:QOU.InformationTheory.ToffoliHadamard.toffoli_hadamard_universality", validation: "leanok" },
  provedIn: { cite: "shi2002", locator: "Thm. 1.2 (see also aharonov2003, Thm. 1)" },
  cites: ["shi2002", "aharonov2003"],
  tags: ["toffoli", "hadamard", "quantum-universality", "quantum-circuit", "classical"],
  tracking: ["qou-xa8x"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Lean (bean qou-xa8x): QOU.InformationTheory.ToffoliHadamard.toffoli_hadamard_universality proves the statement with no compiler hypothesis. The constants c and d are independent of m, of the circuit and of the gates. The Solovay-Kitaev theorem (QOU.InformationTheory.solovay_kitaev, exists_short_words) is proved in QOU/Transcendental/SolovayKitaev for a closed group of unitaries in a finite-dimensional real C*-algebra; the passage from Aharonov's plane to every coordinate plane (wedge_ket_mem) is ring-first. The theorem uses Toffoli gates with distinct controls only. The initial state may be any normalised state, given to the new circuit through its real encoding." },
    { kind: "note", date: "2026-12-22", body: "Statement corrected: the earlier text had every m and gates of any width over a finite gate set. It fails for m = 1, where the new circuit has two qubits and Toffoli gates with distinct controls do not exist. The size bound is now explicit, and gates act on at most two qubits. The earlier lean.ref, toffoli_hadamard_computational_universality, assumed a per-gate compiler whose accuracy did not depend on its length parameter, so over the reals it applied only to gates realised exactly; that hypothesis is repaired and the theorem stays as the ring-first reduction." },
    { kind: "note", date: "2026-12-16", body: "Lean (`qou-12h1`): `QOU.InformationTheory.ToffoliHadamard.toffoli_hadamard_computational_universality` (`QOU/InformationTheory/ToffoliHadamardUniversality.lean`) formalises Shi (2002) Thm. 1.2 / Aharonov (2003) Thm. 1 ring-first at Stage `T2` over any ordered commutative ring $R$ with dyadic Hadamard witness $2 s^2 = 1$: exact $(m + 1)$-qubit real-amplitude simulation preserving the first-$m$-qubit Born distribution (`encodeReal_simulates_circuit`), norm-square preservation of all Toffoli+Hadamard circuits (`evalTHCircuit_normSq_preserved`), Aharonov's explicit 12-gate 3-qubit infinite-order rotation $W_{\\mathrm{Ah}}^n |111\\rangle \\neq |111\\rangle$ for all $n \\ge 1$ (`aharonov_toffoli_hadamard_infinite_order`), and polynomial-size $T \\cdot c_{\\mathrm{SK}} \\cdot (T + \\mathrm{logInvEps})^d$ compilation within $\\varepsilon$ in total variation on the first $m$ qubits. Sorry-free; `#print axioms` shows no `sorryAx`." },
  ],
});
