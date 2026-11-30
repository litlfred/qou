import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mtower-derivation-gap",
  title: "What the mass tower does not yet derive",
  interprets: "conj:mass-endomorphism-tower",
  uses: ["conj:mass-endomorphism-tower", "def:mass-identity", "prop:mtower-radial-trace-log", "conj:mtower-verma-origin"],
  tags: ["mass-tower", "open-problem"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "F9 (epic qou-mfx2, PR #10489); owner 2026-11-30 \"make sure written up in apper what is proeved/conjecrueded\"; claim table `computations/probes/mtower/f9_claim_table.md`. Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound. Owner ruling 2026-11-30 (F3c): \"Record the gap as open and keep production on S (Recommended)\". Owner 2026-11-30 on Q1 Σg(1/R_k) as the carried form: \"NO I DO NOT WANT\" (it fails the Markov moves and conjugation); the ribbon variants are research columns. The B/A values use the single-crossing letters superseded on 2026-11-21 and are labelled a bond-count diagnostic (owner, F11 card 4). Production code and the dashboard are unchanged. The $B/A$ values are dimensionless diagnostics from `docs/audits/2026-11-30-f6-markov-invariant-mass.md` (K = 6); owner 2026-11-30 \"Remarks only (Recommended)\". Recurrence question: bean `qou-mtrc`. Orientation (item 2): owner 2026-11-30 \"1y\" (OPEN); front F10d, `computations/probes/mtower/f10d_orientation_probe.out.txt`; Lean `QOU/MassTheory/MTower/SuqHaar.lean` (`inversion_commutes_bar`, `gas_particle_hole`, `E_first_zero`). A paired-word probe (F10e) is running and is not anticipated here. Owner, 2026-11-30: \"i only want derived. i worried agent it fitting\". The carried form is open (card in progress); the consistency audit is front F11." },
    { kind: "note", date: "2026-11-30", body: "Open flags as work items (owner directive 2026-11-30: \"acknowledge inconsistencies or open questions where appropriate in the text. And make sure they are also work items.\"): slot-functional choices (a) levels = framings and (S2) exclusion, bean qou-uptl (gap-1 verdict PR #10543); orientation item, same bean (may coincide with S2); JW general-k step, bean qou-qqyw; recurrence and colour-tower tail, bean qou-mtrc; binding scale, beans qou-splp, qou-6tos; vacuum form, bean qou-wfiy; level combination, bean qou-2y6k." },
  ],
});
