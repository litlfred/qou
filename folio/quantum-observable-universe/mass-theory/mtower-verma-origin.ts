import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:mtower-verma-origin",
  title: "Premise $P_f$: the slot functional is bar covariant and the radial factor has Verma log-determinant form",
  uses: ["prop:mtower-radial-trace-log","def:mass-identity"],
  tags: ["mass-tower","verma-module","open-problem"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "OPEN. Narrowed after F10c to premise P plus the log-det form (F3f R2); sharpened after O1 to P_f (slot functional only), owner 2026-11-30 \"Apply sharpening (Recommended)\". Owner 2026-11-30: \"Conditional on P (Recommended)\". It is kept as a named conjecture rather than a silent premise, so the open input stays visible. Evidence for the exponent match: R1, `computations/probes/mtower/f3f_radial_tensor_probe.out.txt`. Refutation of the strand-tower route: `QOU/MassTheory/MTower/SlotTransport.lean` (`functional_affine`; front F3d). Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound." },
    { kind: "note", date: "2026-11-30", body: "Open flags as work items (owner directive 2026-11-30: \"acknowledge inconsistencies or open questions where appropriate in the text. And make sure they are also work items.\"): the remaining inputs after the gap-1 analysis (PR #10543) are (a) radial levels = one-strand framings and (S2) the exclusion statistic, bean qou-uptl. The statement is unchanged (owner: \"Merge as is\")." },
    { kind: "note", date: "2026-12-01", body: "Choice (a) narrowed (#10558, merged; Lean `QOU/MassTheory/MTower/FramingLevels.lean`): the level weights K_m = q^{−(2m+1)} are derived as the de-framing by the def's ribbon twist θ = [2]z_D = q² (`theta_plus`, `kinked_unknot_normalised`, `level_weight_eq_deframing`), and the chirality m ≥ 0 is derived from finiteness (`negative_framings_not_summable`). S2 = exclusion is derived from P+ (#10554). The remaining choice is (a-0), the slot is the framed one-strand gas: bean qou-uptl. Statement unchanged." },
    { kind: "status", date: "2026-12-01", body: "(a-0)… E(x) = Σ_j (x/h)^j/P_{S_j}(q²) (F12g #10582); the cable weight is the Frobenius trace τ₀ (F12h #10587); the Molien colour weight = τ₀ Plancherel, one-row mass 1/P_{S_j}(q²) (F12i #10592); derived by the owner's extension of the Molien ruling to the slot (2026-12-01). Owner card answer (~09:18Z 2026-12-01): \"Extend Molien to the slot (Recommended)\"; owner-rulings row 2026-12-01 \"Extend the Molien ruling to the slot: (a-0) derived\". Bean qou-uptl closed. P_f and the log-det form now follow from the ruled principles; the block keeps its conjecture label, conditional on the Molien ruling's scope extension (a relaxable principle, rem:mtower-assumed-principles item 11)." },
  ],
});
