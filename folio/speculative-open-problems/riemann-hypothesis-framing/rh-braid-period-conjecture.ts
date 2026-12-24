import { remark } from "../../schema/builders";

export default remark({
  label: "rem:rh-braid-period-conjecture",
  title: "One conjecture behind the transcendence questions: the braid relations generate all the relations",
  uses: [
    "conj:classical-riemann-hypothesis",
  ],
  lean: {
    ref: "qou:BraidPeriod.bpc_zeta_algebraicIndependent",
    validation: "leanok",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Owner request (project thread, 2026-12-04): \"can we formalize this into one conjecture all depend on? main open conjectures here all say the same thing: the braid relations generate all the relations.\" Lean: MathlibExt.BraidPeriodConjecture (algebraic) and QOU.Transcendental.Zeta.BraidPeriodRealisation (archimedean, T2). Lean-direct exit 0, sorry-free, axioms propext/Classical.choice/Quot.sound only. Named, not proved: the conjecture, ShuffleRealised (IKZ), BraidRealisation (Drinfeld, Le–Murakami), MotivicMZVData (Brown), BraidPeriodData.doubleShuffle_le (Furusho 2011)." },
  ],
  cites: [
    "kontsevich-zagier2001",
    "andre2004-motifs",
    "drinfeld1991",
    "furusho2010",
    "furusho2011",
    "ihara-kaneko-zagier2006",
    "le-murakami1996",
    "brown2012-mtm-over-z",
    "deligne-goncharov2005",
    "enriquez2007-cyclotomic",
    "apery1979",
    "rivoal2000",
  ],
  tags: ["riemann-hypothesis", "periods", "multiple-zeta-values", "associators", "grothendieck-teichmuller", "speculative"],
});
