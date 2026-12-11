import { proof } from "../../schema/builders";

export default proof({
  label: "prf:toffoli-lp-stability",
  title: "Proof of LP-dual stability of the $q$-Toffoli braid and its cone threshold",
  uses: ["prop:toffoli-lp-stability"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Part 3 extended for the restored item 3 (owner card tap 2026-12-11, \"All 9 (Recommended)\"): explicit eigenbasis $P(q)$ with $GP = PD$, invertibility from the polynomial certificate $N \\cdot q^3P = 2q^3(q^2+1)(q^4+q^2+1)I$, the one-dimensional radical and $\\kappa_{\\mathrm{quot}} = b/a$ (Lean `QOU.Information.toffoli_lp_stability_full`)." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): toffoli_all_eight_orderings_cone_pos_of_one_lt; #tbl:toffoli-lp-stability-table2-data" },
    { kind: "status", date: "2026-11-28", body: "Updated for `qou-3j5m`: replaced open-step / research-log commentary with the complete proof of all four parts of `prop:toffoli-lp-stability` (exact amplitudes, radical-quotient spectrum `kappa_quot(G(q))`, strict monotonicity of `u^5+u^3-u^2+u-1` on `[0, infty)` locating `q_c in (1/2, 9/10)` strictly below `q = 1`, and the degree-2 / `(z, hbar_x)` polynomial identities)." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **Witness:** `toffoli-lp-stability.witness.json` evaluates $P_{7,7}(q)$, $\\Phi(q)$, and the Gram spectrum $\\{\\lambda_i(\\mathrm{G}(q))\\}$ on the grid $q \\in \\{0.30, 0.35, q_\\star, 0.45, 0.60, 0.80, 0.95, 1.00, 1.05, q_0, 1.25, 1.50, 2.00, 3.00\\}$. Those three confirmations — $P_{7,7}(q_\\star) = 0$, a q-AND zero between $q = 0.45$ and $q = 0.60$, and both amplitudes strictly positive at $q_0$ — belong to the pre-2026-08-30 convention-$C$ producer and are **not** properties of the derived family: the convention-$D$ diagonal has no positive zero, the only off-diagonal zero is at $q = 1$, and $P_{7,6}(q_0) < 0$. The witness has not been regenerated; per item 3 of the proposition the producer needs its Gram trace rule and precision fixed before it can be re-run, so the file on disk should be read as a record of the excised frame." },
    {
      kind: "refined-framing",
      body: "This proof used to close with \"all amplitudes of the correct sign\", and located the sign reversal at q_Φ ≈ 0.466 with the claim that the gate fails CCNOT semantics on (q_Φ, 1). Both were withdrawn along with Φ.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The consequences previously drawn here — that the $q$-GoL ([q-Game of Life](#prop:q-game-of-life)) is thereby well-defined and information-preserving, and that a substrate with $q < q_\\star$ could support no universal reversible computation — both rest on the withdrawn threshold $q_\\star$ and on the uniform-positivity step, so neither is carried by this proof as it now stands. They are neither asserted nor refuted here." },
  ],
});
