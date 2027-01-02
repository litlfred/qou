import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:toffoli-transfer-matrix",
  lean: { ref: "qou:QOU.InformationTheory.toffoli_transfer_amplitudes_signs", validation: "not_checked" },
  title:
    "The massive Toffoli transfer matrix $M(q)$ and the flip amplitude $P_{7,6}(q)$",
  tags: [
    "toffoli",
    "transfer-matrix",
    "hecke-algebra",
    "destructive-interference",
    "planck-computation",
    "braiding",
  ],
  uses: [
    "prop:skein-polynomial-transfer-matrix",
    "meqou-geometry-and-mass:rem:discrete-planck-step",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body: "Lean backing moved from the context-class definition QOU.Information.toffoli_transfer_matrix (whose old ref QOU.InformationTheory.toffoli_transfer_matrix had drifted) to `lean/QOU/InformationTheory/ToffoliTransferAmplitudes.lean`, which derives the amplitudes from the crossing-coefficient chain of ToffoliAllOrderingsConeAndRadical with no assumed amplitude. Item 1: tracedVol1_2_control_types gives $\\hat V_1 = z + d$ with $d \\in \\{0, -h/2, -h\\}$, and tracedVol1_2_control_types_distinct shows the three differ when $h \\neq 0$ (in a ring without zero divisors with $2 \\neq 0$). Items 3, 4, 6: offDiag_76_cleared, offDiag_67_cleared, diag_77_cleared, diag_66_cleared give the four closed forms at $z = q^3/(q^2+1)$, $h = q - q^{-1}$, stated over any commutative ring with witnesses $q\\,q_i = 1$, $(q^2+1)\\,d_i = 1$ and denominators cleared ($X \\cdot D = N$ for $X = N/D$). Item 5: offDiagTransfer8_h_zero, every target-flip entry vanishes at $h = 0$. toffoli_transfer_amplitudes_signs collects the signs, in every ordered commutative ring with those witnesses: both diagonals positive for $q > 0$, each off-diagonal zero exactly at $q = 1$, $P_{7,6} < 0 < P_{6,7}$ for $q > 1$, and $P_{6,7} + P_{7,6} > 0$ for $q \\neq 1$. Item 2: toffoli_flip_closed_forms gives the three target flips from a neutron to a proton target in closed form over any commutative ring, $8P(\\mathfrak{p}\\mathfrak{p}) = -4h(z^2+1)$, $8P(\\text{mixed}) = -h(3h^2-6hz+4z^2+4)$ for both mixed orderings, $8P(\\mathfrak{n}\\mathfrak{n}) = -4h(2h^2-3hz+z^2+1)$; toffoli_item2_no_universal_core proves $P(\\mathfrak{p}\\mathfrak{p}) < P(\\text{mixed}) < P(\\mathfrak{n}\\mathfrak{n})$ for $q > 0$, $q \\neq 1$ in every ordered commutative ring, so the three are pairwise distinct.",
    },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration toffoli_transfer_matrix returns the type-dependence of $\\hat V_1$, the classical limit and the diagonal formula as fields of its context; none of the three, nor the distinctness of the three target-flip amplitudes, is derived.",
    },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-hand-adjudicated.lean` inhabits `ToffoliTransferMatrixContext` at `q_real = 1` with `P_flip = 0` and `P_7_7 = 1/2`.",
      see: "docs/audits/2026-08-30-context-classes-hand-adjudicated.lean",
    },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module " +
        "`lean/QOU/Information/toffoli_transfer_matrix.lean` uses " +
        "`Real.sqrt`. These are real-analytic constructs with no " +
        "generic-`CommRing` counterpart, so the `ℝ` specialisation is " +
        "forced by the statement itself rather than chosen. The block " +
        "therefore sits on the archimedean side of the §7c wall by " +
        "construction.",
    },
  ],
});
