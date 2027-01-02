import { remark } from "../../schema/builders";

export default remark({
  label: "rem:force-knot-identification",
  title:
    "Forces and the weak vertex, from the involutive structure and the saturating generators",
  interprets: "meqou-geometry-and-mass:prop:torus-knot-generators",
  tags: [
    "force",
    "electromagnetic",
    "strong",
    "weak",
    "involution",
    "dagger",
    "torus-knot",
    "crossing-energy",
    "coulomb",
    "symplectic",
  ],
  uses: ["rem:torus-knot-prime-powers", "meqou-foundations:def:reeb-time-loop", "def:beta-decay-skein", "ident:electroweak-higgs-torus-link-triplet"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card 2027-01-02, relayed by the swarm manager. On \"Knot T(3,5): correct the roughly 12 pages that call it the weak force or boson, so that they call it the vertex of the weak interaction (an assumption), with W, Z and Higgs as the links T(2,4), T(2,6), T(2,8)?\": \"Yes, correct them (Recommended)\". On \"Which vertex is the knot T(3,5) in the book?\": \"Beta decay (Recommended)\". The passage that gave W and Z their mass from T(3,5) is left out. Former wording: \"Unlike the massless $T_{2,9}$, $T_{3,5}$ gives nonzero mass to the weak bosons. Its hyperbolic volume is zero, but its $10$ crossings generate crossing energy via the mass formula. The $10$ crossings of $T_{3,5}$ do not cancel. This yields the massive $W$ and $Z$. This too is a model statement without derivation: the crossing energy of $T_{3,5}$ is not computed here, and no $W$ or $Z$ mass is derived from it.\". The strong-force passage now says three turns of T(2,9) over the trefoil instead of three strands, since T(2,9) has two strands. Faults listed in docs/audits/2027-01-02-torus-knot-operators.md, sections 6 and 7." },
    {
      kind: "note",
      date: "2026-11-15",
      body: "§III Weak force: the previous identity $q[L_+] - q^{-1}[L_-] = (q^{1/2} - q^{-1/2})[L_0]$ cannot hold in $H_n(q)$, since its left side equals $(q - q^{-1})[2]_q P_+$, which is not a scalar. It is replaced by the corpus Skein relation $L_+ - L_- = (q - q^{-1})L_0$ (AGENTS.md §7a) and by the proved identities `QOU.QuarkState.Helicity.skein_asym_eq` (q-weighted difference $= (q-q^{-1})[2]_q P_+$), `skein_mirror_eq` (mirror weighting gives $P_-$) and `QOU.QuarkState.OneSidedWeakVertex.two_smul_oneSidedL_eq_skein` ($[2]_q W_L = [2]_q\\sigma - (q\\sigma - q^{-1}\\sigma^{-1})$). These are library declarations with no content block, so they are not `uses[]` edges. The crossing-count and W/Z-mass sentences are scoped as model statements without derivation (owner decision relayed 2026-11-15, bean qou-hlx7).",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): Under the definition of the left line as the eigenline on which $\\sigma_i$ acts with eigenvalue of modulus greater than $1$, the choice is no longer a separate convention: weighting the positive crossing by that eigenvalue gives a multiple of the left projector ([the weak vertex insertion](#prop:weak-vertex-left-projector))." },
  ],
});
