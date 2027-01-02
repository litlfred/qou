import { remark } from "../../schema/builders";

// A selected closed form: both integers, 120 and 90, are choices. The Lean carries the arithmetic.
export default remark({
  label: "rem:n-v-leading-order-derivation",
  renamedFrom: ["conj:n-v-leading-order-derivation"],
  title: "Leading-order $N_v = |S_5| \\cdot q_0^{90}$ ($= 120 \\cdot q_0^{90}$)",
  cites: ["codata2022"],
  uses: [
    "meqou-standard-model:prop:trace-fixing-symmetric-group-action",
    "def:n-v-tower-depth-ninety",
    "ex:hadron-half-life-verification",
    "def:muon-lepton-relation",
    "meqou-standard-model:def:proton-borromean-assembly",
  ],
  defines: [],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Paragraph \"Not a law in q\" added, owner card tap 2027-01-02 14:28:31Z, option \"Yes, and add a sentence to each page\", on the card \"Open a math PR with two proofs that these choices can't be derived?\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMN8ATVWX3bCp4bB7JV2qB5d). Lean `QOU.Observations.VevNoPowerLaw.no_power_law`; note `docs/audits/2027-01-02-vev-not-a-power-law.md`. No number changed." },
    { kind: "status", date: "2027-01-02", body: "Kind conjecture -> remark, owner card tap 2027-01-02 09:58:06Z, option \"Yes, all three\", on the card \"Open one math PR that settles three observation conjectures?\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMN3T6FeLVHaTkdRXtFGg1Ey). The closed form reads the number N_v with two selected integers, and every prefactor has a depth that fits. No number changed. Verdicts: `docs/audits/2027-01-02-three-observation-conjectures.md`. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/observation-conjectures-2027-01-02/`." },
    {
      kind: "status",
      date: "2026-12-28",
      body: "Bean qou-uuqg. `conj:n-v-bring-action` is retired; its well-defined part is `prop:trace-fixing-symmetric-group-action`, which holds for every $S_k$ with $k < n!$. So assumption (i) of the sketch, that the prefactor is $120$, is now stated here as an assumption of its own. It stays open (bean qou-5lib).",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "**Measured values out of Lean (owner card 2026-12-11, \"Named hypothesis, value in prose\").** `v_over_m_e_bridge q v m` is now a named hypothesis (∃ ε₁, |ε₁| ≤ 6/1000 ∧ v/m = 40·q⁹⁰·(1+ε₁)), and `n_v_leading_order` is conditional on it for any q, v, m. The decimals q₀ = 1.10998, m_e and v are retired to fsh-guts retired-lean/q0-measured-comparisons-2026-12-11/; the numeric check (ε ≈ 0.00573, headroom 1.048) stays in prose. This supersedes the 2026-11-22 choice to keep the comparison in Lean, and the 2026-09-03 notes below describe the retired version.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **EMPIRICAL-IN-STATEMENT; NOT-A-CONJECTURE (fit).** The Lean theorem is a decimal check with v, m_e and q₀ = 1.10998 as literals. Choosing 120 and 90 because they minimise the residual is fitting (the block says so). It may also use a stale q₀ after the proton-pin migration. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    {
      kind: "status",
      date: "2026-09-03",
      body:
        "**The bridge is now a THEOREM, and the block is axiom-clean.** " +
        "`v_over_m_e_bridge` was an `axiom` asserting " +
        "`\u2203 \u03b5\u2081, |\u03b5\u2081| \u2264 0.006 \u2227 v/m_e = 40\u00b7q\u2080\u2079\u2070\u00b7(1+\u03b5\u2081)` \u2014 but q\u2080, m_e " +
        "and v are concrete decimal literals, so that is a finite arithmetic " +
        "fact about rationals, not an open claim. Assuming a decidable " +
        "numeric statement is the shape AGENTS.md \u00a7\u201cAxiomatization is NOT a " +
        "Proof\u201d warns about, and it cost something real: every result in this " +
        "file named the axiom in `#print axioms`. It is now proved (witness = " +
        "the exact residual, bound discharged by `norm_num`), and " +
        "`n_v_leading_order` went from naming it to " +
        "`[propext, Classical.choice, Quot.sound]`. lean-direct exit 0, zero " +
        "warnings, 3.2 s.",
    },
    {
      kind: "caveat",
      date: "2026-09-03",
      body:
        "**Proving the number did not derive the structure \u2014 bean `qou-5lib`.** " +
        "Fix the two integers (|S_5| = 120, tower depth = 90) and everything " +
        "else is arithmetic, which is precisely why the axiom carried **no " +
        "conjectural content**: it asserted the arithmetic and left the " +
        "categorical claim unstated. Still open, and expressed by no Lean " +
        "object: BraneTowerLevel as a Gr\u00f6bner\u2013Shirshov filtration grade; the " +
        "q\u2080-rescaling-per-generation lemma; the categorical derivation of " +
        "|S_5|/3 = 40; and the depth-90 Coxeter tower. No carrier was invented " +
        "for them on purpose \u2014 a class that merely re-pins 120 and 90 would be " +
        "provable, hence would assert nothing.",
    },
    {
      kind: "note",
      date: "2026-09-03",
      body:
        "**The file\u2019s own numeric check was wrong in all three figures, and the " +
        "bound is tighter than it looked.** Recomputed in exact rational " +
        "arithmetic (`fractions.Fraction`) and cross-checked at mp.dps=50: " +
        "`q\u2080\u2079\u2070 = 11977.4350` (the docstring said \u224812012, 0.29 % high), " +
        "`ratio = 40.2290` (said \u224840.11), `\u03b5 = 0.0057255983` (said \u22480.003). " +
        "So `|\u03b5| \u2264 0.006` holds with a headroom factor of **1.048** \u2014 the old " +
        "text understated \u03b5 by 1.9\u00d7 and made the bound look about twice as " +
        "slack as it is. Anyone tightening the bound or re-pinning q\u2080 should " +
        "know it is 4.8 % from failing.",
    },
  ],
  tags: ["n-v", "electroweak", "derivation", "conditional"],
  lean: { ref: "qou:QOU.Observations.n_v_leading_order" },
  computation: {
    engine: "mpmath",
    script: "computations/probes/nv_categorical_derivation_probe.py",
    witness: "computations/probes/nv-categorical-derivation-probe.witness.json",
    status: "experimental",
  },
});
