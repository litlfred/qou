import { remark } from "../../schema/builders";

export default remark({
  label: "rem:rh-braid-functional-equations",
  title: "Braid relations as period relations, and two conjectures on the braid–modular dictionary",
  interprets: "rem:rh-cech-patching",
  uses: [
    "rem:rh-cech-patching",
    "rem:rh-quantum-modular-continuation",
    "conj:classical-riemann-hypothesis",
  ],
  lean: {
    ref: "qou:MathlibExt.BraidModular.three_term_iff",
    validation: "leanok",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Owner card 'Both: theorems + named conjectures' (braid/functional-equation question, 2026-12-04). B₃ ↠ SL₂(ℤ), period relations from IsCocycle, three-term ⇔ (1+U+U²): MathlibExt.BraidModular, Lean-direct, sorry-free. Selberg 1/4 and Ihara's GT question: named Props in QOU.Transcendental.Zeta.BraidSpectralConjectures, never assumed. Kernel = ⟨Δ⁴⟩ named (KerToSLEqDeltaFourth), cited Kassel–Turaev." },
    { kind: "status", date: "2026-12-04", body: "Kernel = ⟨Δ⁴⟩ now proved: MathlibExt.BraidModularKernel.ker_toSL (ping-pong on ℙ¹(ℚ) through C₂ * C₃), discharging KerToSLEqDeltaFourth. Lean-direct, sorry-free, standard axioms only." },
  ],
  cites: ["kassel2008", "kohnen-zagier1984", "lewis-zagier2001", "selberg1965", "kim-sarnak2003", "ihara1990", "belyi1979"],
  tags: ["riemann-hypothesis", "braid-groups", "period-polynomials", "quantum-modular-forms", "speculative"],
});
