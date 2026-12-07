import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wigner-np-pairing",
  title: "Proof of Wigner energy from $T{=}0$ np pairing: $(2,2)$ partition at $k{=}4$",
  uses: ["prop:wigner-np-pairing"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Moved out of the proof (asserted, not derived; outside what the proof establishes). The former text also gave d_q((2,2)) = [2]_q, which is wrong: dim_q(2,2) = [4]_q/[2]_q = q^2 + q^{-2}. Former text:\n\nThe scaling $\\min(Z, N)/A$ counts the maximum number of\nproton-neutron $T{=}0$ pairs per nucleon.  Each pair contributes\n$\\hat{V}_{\\mathrm{pn}} \\cdot \\alpha$ of binding through the\nstandard channel.\n\nThe Kerov $q$-hook walk \\cite{kerov1996} provides the iterative\nconstruction: at each nucleon addition, the pn crossings project\nonto the $(2,2)$ partition, accumulating the Wigner energy step\nby step from $A = 1$.  The Féray–Méliot $q$-Plancherel CLT\n\\cite{feray-meliot2012} gives the asymptotic convergence rate\n$O(1/\\sqrt{k})$ of the accumulator across Hecke levels." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **Witness**: `jet-knot-invariants.witness.json`." },
  ],
});
