import { remark } from "../../schema/builders";

export default remark({
  label: "rem:rh-sl2-hat-divided-powers",
  title: "The SL₂(Ẑ) divided-power tower: what the profinite modular group sees of ζ, and what it cannot",
  interprets: "rem:rh-cech-patching",
  uses: [
    "rem:rh-cech-patching",
    "rem:rh-quantum-modular-continuation",
    "conj:classical-riemann-hypothesis",
  ],
  lean: {
    ref: "qou:MathlibExt.DividedPowerSL2Tower.dpCoeffReg_congr",
    validation: "leanok",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Owner card 'Formalise the SL₂(Ẑ) divided-power tower with the Eisenstein cocycle' → 'Yes, full tower'. Lean: MathlibExt.DividedPowerSL2Tower, sorry-free, axioms propext/Classical.choice/Quot.sound only. Proved: lattice stability, descent mod N, factoring through SL₂(ℤ/N), compatibility for N | M; S-relation for all even k ≥ 4; U-relation and the cocycle for k = 4, …, 12; von Staudt–Clausen and Adams denominators; Kummer compatibility of the regularised coordinates. Named, cited, not proved: the U-relation for all k (EisensteinPeriodRelations; Zagier 1991, Kohnen–Zagier 1984) and the isomorphism ⟨s, u | s⁴, s² = u³⟩ ≅ SL₂(ℤ) (Serre, Trees)." },
    { kind: "status", date: "2026-12-04", body: "The U-relation is now proved for every even k ≥ 4 (eisensteinPeriodRelations; EisensteinPeriodRelations is a theorem, no longer a cited assumption), from the Bernoulli generating series: for a + b + c = 0, β(at)β(bt)β(ct)(e^{at}e^{bt}e^{ct} − 1) = 0 with β(zt)(e^{zt} − 1) = zt, read at t^{k+1}, gives a G_k(b, c) + b G_k(c, a) + c G_k(a, b) = 0 since B_{k−1} = 0. eisCocycle_exists: the cocycle exists for every even k ≥ 4, unconditionally. Still cited, not proved: ⟨s, u | s⁴, s² = u³⟩ ≅ SL₂(ℤ) (Serre, Trees) and the ℤ_p-family (Pollack–Stevens, Bellaïche–Dasgupta)." },
  ],
  cites: ["zagier1991-periods", "kohnen-zagier1984", "ash-stevens1986", "pollack-stevens2011", "bellaiche-dasgupta2015", "washington1997", "lewis-zagier2001"],
  tags: ["riemann-hypothesis", "modular-symbols", "divided-powers", "kummer-congruences", "p-adic-l-functions", "speculative"],
});
