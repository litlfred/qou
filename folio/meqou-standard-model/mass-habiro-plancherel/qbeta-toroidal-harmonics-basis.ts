import { proposition } from "../../schema/builders";

/**
 * Rewritten 2026-08-21 (bean qou-6y28). The original manifest imported
 * `Proposition` from "../../ontologist" — a module that has NEVER existed
 * in this repository (`git log --all` on that path returns zero commits).
 * It therefore never imported, the block never rendered, and no per-block
 * checker ever saw it, from 290ce47222 (2026-07-06) onward.
 *
 * Two fields from the original are deliberately NOT carried over:
 *
 *   - `status: "verified"`. AGENTS.md §4 is explicit that formalization
 *     status is DERIVED at build time and never stored in a `.ts`. A
 *     stored "verified" on a block nothing had ever checked is the exact
 *     claim that rule exists to prevent.
 *   - `statement` / `proofStrategy` as manifest strings. The narrative
 *     belongs in the `.md`, which already carries both verbatim.
 *
 * Relabelled 2027-01-01 (b9cj knot relabels): the c_4 = 2 / C = -22
 * claim that the old header comment discussed is gone (Recycle Bin,
 * retired convention C). The block is in the chapter manifest.
 */
export default proposition({
  label: "prop:qbeta-toroidal-harmonics-basis",
  renamedFrom: ["conj:qbeta-toroidal-harmonics-basis"],
  tracking: ["qou-0ctx"],
  title: "Liouville normal form of the toroidal-harmonic equation and its turning points",
  provedIn: {
    cite: "olver1974",
    locator: "Chapter 11 (Liouville-Green approximation at a simple turning point, Airy comparison equation) and Chapter 12 (simple poles and other transition points); the parabolic-cylinder (Weber) comparison equation for two coalescing turning points is Olver 1975",
  },
  cites: ["olver1974", "olver1975"],
  tags: ["qbeta", "toroidal-harmonics", "habiro", "continuum-limit"],
  uses: [
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 17:48Z, verbatim option \"Open all of them\" (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMXC8VFafAiNhrPZDD6DCnPF, \"Open the relabel PRs for the sorted knot conjectures, plus the kbr1 Lean PR?\"), under the Jan 1 rule (ruling PR #22398): conjecture to cited proposition. Only Step 3 (the Liouville-Green reduction of the toroidal equation) had precise content; it is stated here with the Liouville normal form computed directly (constant term n^2, not the former n^2 - 1/4) and the turning-point facts cited to Olver. Steps 1-2 are in rem:qbeta-toroidal-harmonics-reading, marked as a reading. The constants c_4 = 2 and C = -22 were stated, not derived, and belong to retired convention C: they are not reintroduced. Pre-edit text in fsh-guts retired-text/b9cj-knot-relabels-2027-01-01." },
    { kind: "status", date: "2026-12-11", body: "Restated as a conjecture by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 1), tracked by qou-0ctx. The block's own proof sketch says none of its three steps is proved, and it has no Lean. Still not wired into the chapter manifest, for the reason in the header comment." },
  ],
});
