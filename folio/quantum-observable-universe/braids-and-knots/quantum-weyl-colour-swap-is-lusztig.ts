import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-weyl-colour-swap-is-lusztig",
  renamedFrom: ["conj:quantum-weyl-colour-swap-is-lusztig"],
  title: "The explicit colour swap is Lusztig's quantum Weyl element",
  proofs: ["prf:quantum-weyl-colour-swap-is-lusztig"],
  lean: { ref: "qou:QOU.Braiding.QuantumWeylColourSwapLusztig.Tw_is_lusztig" },
  uses: ["prop:quantum-weyl-colour-swap"],
  cites: ["lusztig1993"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "The two steps that were argued only in words are now proved: the integral divided powers are the unique solutions of [a]_v!·D = E^a over ℤ[v, v⁻¹] and specialise uniquely to every unit q of every commutative ring, and Lusztig's sum is taken over all a, b, c, the terms of index at least 4 vanishing. The formula on V itself is proved too. Lean: `Tw_is_lusztig`, `swap_eq_sum` in BraidKnotOctonion/QuantumWeylLusztigDividedPowers.lean. Axioms: propext, Classical.choice, Quot.sound.",
    },
    {
      kind: "status",
      date: "2026-12-15",
      body: "Proved and restated as a proposition (bean qou-qwls). Owner card tap 17:43:02Z 2026-12-15, verbatim option \"Yes, open draft PR\" on \"Open a math PR for the two new Lean proofs (Lusztig colour swap, Weinberg collapse)?\" (thread \"Pull back the SM and eightfold-way conjectures\"). Lean: `QOU.Braiding.QuantumWeylColourSwapLusztig.Tw_eq_lusztig`, for every unit q (q·qi = 1) of any commutative ring, with ring-first divided powers (`two_dE2`, `six_dE3`, `two_dF2`, `six_dF3`: [a]_q!·E^(a) = E^a) and `DE_pow_four`, `DF_pow_four`; that these tables are the specialised integral-form divided powers is standard and not formalised. Axioms: propext, Classical.choice, Quot.sound. Issue #14953, PR #14954.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split from prop:quantum-weyl-colour-swap (owner standing rule 2026-12-11: no real proof → conjecture + tracking bean). The identification was checked only by the exact probe computations/braiding/quantum_weyl_colour_swap_probe.py, which is not a proof. Tracking bean qou-qwls.",
    },
  ],
  tags: ["colour", "quantum-group", "braid-group", "lusztig"],
});
