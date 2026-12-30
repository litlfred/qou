import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-filtration-depth-bounds",
  title: "Lower bound on the photon stopping depth $L(n)$",
  lean: { ref: "qou:QOU.PhotonStoppingDepth.photon_depth_every_item" },
  uses: ["def:photon"],
  cites: ["iwahori1964"],
  tags: ["photon", "hecke-algebra", "filtration", "sliding-photon", "gamma-gamma"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.PhotonStoppingDepth.photon_depth_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21251." },
    { kind: "status", date: "2026-12-23", body: "The Iwahori–Matsumoto facts are no longer assumed (issue #18301): `photon_length_lower_bound` proves the bound for H_n(q) over every nontrivial commutative ring from the T_w basis and its multiplication rule. The abstract `photon_depth_lower_bound` stays in the sibling `.lean`." },
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11, rules 2 and 4): the Iwahori–Matsumoto filtration facts are now stated as hypotheses (the Lean carries them as hypotheses, and the source was not checked); the statement keeps the proved lower bound, now also for any $k$ with $F_k = H_n(q)$, so it no longer presumes that $L(n)$ exists. The upper bound moved to `rem:photon-filtration-depth-upper-bound`. `lean.ref` is `photon_depth_lower_bound` in the sibling `.lean`. Supersedes the 2026-11-29 caveat." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration depth_lower_bound proves, for an abstract multiplicative filtration $C_\\bullet$ with $F_1 \\subseteq C_2$ and an element outside $C_{N-1}$, that membership in $F_1^k$ forces $N \\le 2k$; the Iwahori–Matsumoto facts about $H_n(q)$ enter as hypotheses, and the upper bound $L(n) \\le \\lfloor n^2/4 \\rfloor$ is not formalised beyond the identity $\\sum_j \\lceil j/2 \\rceil = \\lfloor n^2/4 \\rfloor$." },
    {
      kind: "status",
      date: "2026-11-25",
      body: "Lean (sorry-free): `QOU.PhotonStoppingDepth.photon_pow_le`, `depth_lower_bound`, `filtration_le_photon_pow`, `sum_ceil_half`; `QOU.PhotonStoppingDepthThree` proves $L(3) = 2$ in the concrete model of $H_3(q)$. The Iwahori–Matsumoto facts about $H_n(q)$ for general $n$ (multiplicativity of the length filtration, $T_{w_0} \\notin C_{N-1}$, the reduced-word normal form) are standard and cited; the Lean files carry them as hypotheses because the corpus has a concrete model of $H_3(q)$ only. Measured: $L(4) = 4$, $L(5) = 6$, $L(6) = 9$ (`computations/probes/photon_jet_spectral/photon_stopping_depth_probe.py`). Audit: `docs/audits/2026-11-25-photon-jet-and-hearing-the-shape.md` §12.",
    },
    { kind: "note", date: "2026-12-14", body: "Formal counterpart (moved from prose): photon_depth_lower_bound via depth_lower_bound" },
  ],
});
