import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:wenzl-bridge-jimbo-model",
  title: "The Wenzl bridge for the Jimbo model $V = R^d$: the Markov trace is unique and equals the Wenzl trace",
  lean: {
    ref: "qou:QOU.MassTheory.WenzlBridgeJimboModel.wenzl_bridge_jimbo_model",
  },
  proofs: ["prf:wenzl-bridge-jimbo-model"],
  cites: ["jimbo1986", "wenzl1988"],
  tags: ["wenzl-bridge", "markov-trace", "uniqueness", "schur-weyl-duality", "jimbo-r-matrix"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Restated over a commutative ring (bean qou-aq30). Existence and uniqueness ask only that $q$ and $[d]_{q^2}$ are units, so roots of unity are allowed there; the Wenzl weights need every $1 - q^m$ to be a unit." },
    {
      kind: "note",
      date: "2026-12-19",
      body: "Split out of conj:wenzl-bridge-applicability-qou on the owner's card of 2026-12-19 (bean qou-11n7): this is the part that is proved, for the concrete Jimbo model. The identification of an arbitrary aether's fibre-functor trace with the Jimbo trace stays in the conjecture.",
    },
    { kind: "note", date: "2026-12-27", body: "Block-wise form of part 3 over a field: `QOU.SchurWeyl.JimboGL.markov_tr_blockE` (`QOU/BraidsAndKnots/JimboGLWeyl.lean`). For K a field of characteristic zero and q ≠ 0 not a root of unity, every Markov trace with parameter z_d takes the value s_λ(1, q², …, q^{2(d−1)})/[d]_{q²}^n on the seminormal block idempotent of (λ, t). `qtr_jimbo_blockIdempotent` is the unnormalised trace Tr(K^{⊗n} ρ(E)) = s_λ(1, q², …, q^{2(d−1)}), and `normaliser_eq` shows that a single normaliser Z must be [d]_{q²}^n. This reads the Wenzl weights off the tensor representation. It does not cover the commutative-ring form of parts 1 and 2." },
  ],
});
