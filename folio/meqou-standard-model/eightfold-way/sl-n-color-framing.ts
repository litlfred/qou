import { proposition } from "../../schema/builders";

/**
 * The SU(N) framing of the Hecke generator, and the one-gluon color factors.
 *
 * The Hecke generator sigma (eigenvalues q, -q^{-1}) is the gl_N braiding.
 * Rescaled by q^{-1/N} it becomes the SU(N) braiding, whose log-exponents
 * are exactly twice the one-gluon color factors (C_2(R) - 2C_F)/2. The
 * rescaling is forced by requiring the color singlet Lambda^N V to braid
 * trivially with V; it is not chosen to match the color-factor ratio.
 *
 * ANTI-FITTING: the scalar q^{-1/N} is fixed by the singlet-transparency
 * condition alone (forced_framing_eq_inv). The ratio (N+1)/(N-1) = 2 at
 * N = 3 is then a consequence. The color factors are standard SU(N) group
 * theory.
 *
 * Created 2026-11-15 (bean qou-sl3f, PR #7830). Owner ruling G5 = (a),
 * relayed by the qou-qs0e coordinator: adopt the SU(N) frame for color
 * observables only.
 *
 * Lean: BraidKnotOctonion/SlNFramingColourFactor.lean, over any commutative ring.
 * lean.ref names items 2 to 4 (`slN_colour_framing`); item 1 is `channels` and
 * item 5 is `forced_framing_eq_inv` with `monodromy_eq_iff`
 * (BraidKnotOctonion/AntisymmetriserFullTwist.lean); the duality that identifies
 * the Casimir tensor is `dual_gT` (BraidKnotOctonion/ColourChannels.lean).
 */
export default proposition({
  label: "prop:sl-n-color-framing",
  title: "The $\\mathrm{SU}(N)$ framing reproduces the one-gluon color factors",
  uses: ["prop:color-su3-from-g2"],
  cites: ["jimbo1986"],
  lean: { ref: "qou:QOU.Braiding.SlNFraming.slN_framing_every_item" },
  computation: {
    engine: "python+mpmath",
    script:
      "computations/eightfold_way/eightfold_heatkernel_ospos_v3framing_probe.py",
    witness:
      "computations/eightfold_way/eightfold-heatkernel-ospos-v3framing.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Braiding.SlNFraming.slN_framing_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21256." },
    { kind: "note", date: "2026-12-23", body: "Every item is proved in Lean over a commutative ring; the ribbon formula and the content formula are no longer inputs. Items 1 and 3: `channels`, `slN_colour_framing` (eigenspaces of the Jimbo braiding and the rescaled eigenvalues). Item 2: `casimir_V`, `exchange`, `casimir_VV`, `exchange_chan`, with `dual_gT` identifying the Casimir tensor. Item 5: `antisymm_mul_qJM`, $Y_m L = q^2 Y_m - (q^2-1) Y_{m+1}$, gives the monodromy (`action_monodromy`, `monodromy_eq_iff`), and `forced_framing_eq_inv` the positive scalar over an ordered ring." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The arithmetic of items 1--4 is machine-checked." },
  ],
});
