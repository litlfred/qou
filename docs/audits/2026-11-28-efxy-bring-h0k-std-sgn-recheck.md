# Audit Report: `qou-efxy` — Recheck of `BringPrymRiemannRochGenerations` Under $H^0(\mathcal{B}, K_{\mathcal{B}}) \cong \mathrm{std} \otimes \mathrm{sgn} = [2,1,1,1]$

- **Date:** 2026-11-28
- **Bean:** `qou-efxy` (parent: `qou-b9cj`)
- **Lean 4 Modules Updated:**
  - [`BringPrymRiemannRochGenerations.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BringPrymRiemannRochGenerations.lean) (§3b & §4b, `0 sorry`, `0` custom `axiom`s)
  - [`BringSymmetryQuotientGenus.lean`](../../folio/quantum-observable-universe/lean/QOU/BringsSurface/BringSymmetryQuotientGenus.lean)
  - [`StrandCountFromBring.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/StrandCountFromBring.lean)

---

## 1. Summary of Defect & Exact Mathematical Origin

### What was previously asserted
In [`BringPrymRiemannRochGenerations.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BringPrymRiemannRochGenerations.lean) (§3–§4) and [`gap3_ngen3_bring_prym_riemann_roch/RESULTS.md`](../../computations/probes/gap3_ngen3_bring_prym_riemann_roch/RESULTS.md), Bring's $4$-dimensional holomorphic $1$-form space $H^0(\mathcal{B}, K_{\mathcal{B}})$ was identified as an $S_5$-representation with the untwisted standard representation $V_{\mathrm{std}} = [4, 1]$ (`χ = (4, 2, 0, 1, -1, 0, -1)`), from which two subgroup-level claims were drawn:
1. $\mathrm{Pic}^0(\mathcal{B})[3]^{S_4}$ and $\mathrm{Pic}^0(\mathcal{B})[3]^{S_3 \times S_2}$ each contain $3^2 - 1 = 8$ non-trivial $3$-torsion classes; and
2. Breaking $S_5 \to S_4 = \mathrm{Stab}_{S_5}(4)$ unlocks a $1$-dimensional $S_4$-trivial Dirac pairing $\mathrm{Hom}_{S_4}(H^0(\mathcal{B}, K_{\mathcal{B}}), H^1(\mathcal{B}, K_{\mathcal{B}})) \cong F$ (`s5_protects_fourth_lepton_s4_unlocks_pairing`).

### Why $H^0(\mathcal{B}, K_{\mathcal{B}}) \cong [2, 1, 1, 1] = \mathrm{std} \otimes \mathrm{sgn}$ and $H^1(\mathcal{B}, K_{\mathcal{B}}) \cong \mathbf{1}_{\mathrm{triv}}$
1. **Chevalley–Weil & Hodge 1-cochain checks (`h0K_character_forced`):**
   A transposition $\tau = (0\,1) \in S_5$ fixes the $6$ Bézout points $\{x_0 = x_1\} \cap \mathcal{B}$, so by Riemann–Hurwitz $2(4) - 2 = 2(2g(\mathcal{B}/\langle\tau\rangle) - 2) + 6 \implies g(\mathcal{B}/\langle\tau\rangle) = 1$. By Chevalley–Weil, $\dim H^0(\mathcal{B}, K_{\mathcal{B}})^{\langle\tau\rangle} = g(\mathcal{B}/\langle\tau\rangle) = 1$, matching $[2, 1, 1, 1]$ (`(4 + (-2))/2 = 1`) and excluding $[4, 1]$ (`(4 + 2)/2 = 3`). Independently, the Hodge Laplacian on the $60$ edges of the $\{5, 4\}$ map (`bring_discrete_harmonics_probe.py`) has harmonic $1$-cochain character $(8, -4, 0, 2, 2, 0, -2) = 2 \cdot [2, 1, 1, 1]$.
2. **Equivariant adjunction & Koszul check for $H^0(K)$ and $H^1(K)$:**
   On $\mathbb{P}^3 = \mathbb{P}(V_{\mathrm{std}})$, the Euler sequence gives $K_{\mathbb{P}(V_{\mathrm{std}})} \cong (\det V_{\mathrm{std}}^*) \otimes \mathcal{O}(-4) = \mathrm{sgn} \otimes \mathcal{O}(-4)$ (since $\mathbb{C}^5 = \mathbf{1} \oplus V_{\mathrm{std}}$ has determinant $\mathrm{sgn}$). Because the quadric $p_2$ and cubic $p_3$ cutting out $\mathcal{B} \subset \mathbb{P}(V_{\mathrm{std}})$ are $S_5$-invariant, equivariant adjunction gives
   $$K_{\mathcal{B}} \cong K_{\mathbb{P}(V_{\mathrm{std}})}|_{\mathcal{B}} \otimes \mathcal{O}_{\mathcal{B}}(5) \cong \mathrm{sgn} \otimes \mathcal{O}_{\mathcal{B}}(1), \qquad H^0(\mathcal{B}, K_{\mathcal{B}}) \cong \mathrm{sgn} \otimes V_{\mathrm{std}}^* \cong V_{\mathrm{std}} \otimes \mathrm{sgn} = [2, 1, 1, 1].$$
   Meanwhile, every holomorphic automorphism $\sigma \in \mathrm{Aut}^+(\mathcal{B}) \cong S_5$ preserves the complex orientation of $\mathcal{B}$ (equivalently by Serre duality $H^1(\mathcal{B}, K_{\mathcal{B}}) \cong H^0(\mathcal{B}, \mathcal{O}_{\mathcal{B}})^*$, or from $H^3(\mathbb{P}^3, \mathrm{sgn} \otimes \mathcal{O}(-4)) \cong \mathrm{sgn} \otimes \mathrm{sgn}$ in the Koszul resolution), so
   $$H^1(\mathcal{B}, K_{\mathcal{B}}) \cong \mathbf{1}_{\mathrm{triv}} = [5].$$

---

## 2. Complete Impact Ledger on `BringPrymRiemannRochGenerations`

| Structural Claim | Under Untwisted $[4, 1]$ | Under True $[2, 1, 1, 1] = \mathrm{std} \otimes \mathrm{sgn}$ | Machine-Checked Lean Theorem |
|---|---|---|---|
| §1–§2 Riemann–Roch $10 = 4 + 3 + 3$, uniform Dolbeault index $3$, spinor index $0$, descending $\mathbb{Z}_3$ no-go | Holds | **Unchanged** (independent of $S_5$ sign character) | `bring_z3_prym_chevalley_weil_ten_split`, `descending_z3_cannot_give_three_three` |
| §4 Triality grading & division-free $\Lambda^1 F \oplus \Lambda^2 F^*$ gauge anomaly cancellation | Holds | **Unchanged** (depends only on $G_{\mathrm{SM}}$ representations and Dolbeault dimensions $(4, 1), (3, 0)$) | `exterior_su5_anomaly_identities`, `anomaly_matching_and_h0_only_refutation` |
| $\mathbb{F}_3[S_5]$-simplicity of the $4\mathrm{D}$ mod-$3$ composition factor | Simple ($D^{(4,1)}$) | **Simple** ($D^{(2,1,1,1)}$, since $\pm 1 \in \mathbb{F}_3^\times$ preserves every submodule) | `bringAltF3_simple_s5` |
| $C_5$-, $A_5$-, and $S_5$-fixed $3$-torsion classes in any extension $0 \to D \to M \to D \to 0$ | $M^{C_5} = M^{A_5} = M^{S_5} = \{0\}$ | **$M^{C_5} = M^{A_5} = M^{S_5} = \{0\}$** ($\mathrm{sgn}|_{A_5} = 1$; unconditional $S_5$- and $A_5$-breaking survive) | `no_c5_a5_s5_s4_s3xs2_fixed_in_any_alt_pic3_extension` |
| $S_4$-fixed and $(S_3 \times S_2)$-fixed non-trivial $3$-torsion classes in $\mathrm{Pic}^0(\mathcal{B})[3]$ | $8$ and $8$ | **$0$ and $0$** ($M^{S_4} = M^{S_3 \times S_2} = \{0\}$ for *every* extension, matching $g(\mathcal{B}/S_4) = g(\mathcal{B}/(S_3 \times S_2)) = 0$) | `no_c5_a5_s5_s4_s3xs2_fixed_in_any_alt_pic3_extension` |
| Maximal subgroup $H \le S_5$ fixing a non-trivial $\mathcal{L} \in \mathrm{Pic}^0(\mathcal{B})[3] \setminus \{0\}$ | $S_4$ (`|H| = 24`) | **$A_4 = S_4 \cap A_5$ (`|H| = 12`, $g(\mathcal{B}/A_4) = 1$)** with **$8$ non-trivial $A_4$-fixed classes**; odd elements of $S_4 \setminus A_4$ invert $\mathcal{L} \mapsto 2\mathcal{L}$, stabilizing the $4$ étale $\mathbb{Z}_3$-covers dihedral-wise ($S_3^{\mathrm{tw}}$ and $C_6$ also fix $8$ non-trivial classes each; $C_3$ fixes $80$) | `bringAltF3_stabilizer_subspaces` |
| $S_4$-trivial Dirac pairing $\mathrm{Hom}_{S_4}(H^0(K), H^1(K))$ | $\dim_F = 1$ | **$\dim_F = 0$** (`Hom_{S_4}([2,1,1,1], 1) = 0`, as well as `Hom_{A_5} = Hom_{S_5} = 0`) | `h0K_s5_a5_and_s4_forbid_trivial_pairing` |
| Pairing under the actual Kummer stabilizer $A_4$ (or $S_4$ sign-equivariant $\mathrm{Hom}_{S_4}(H^0(K), F_{\mathrm{sgn}})$) | — | **$\dim_F \mathrm{Hom}_{A_4}(H^0(K), F_{\mathrm{triv}}) = 1$**, spanned by `evalFourStd F`, cutting out an $S_4$-stable chiral lepton subspace $\ker \Phi = \{x \mid x_4 = 0\}$ of exact `Module.finrank = 3` | `h0K_a4_unlocks_pairing_and_s4_sign_equivariance` |

---

## 3. Contamination Check Across Paper Content Blocks & Sibling Modules

Searched `folio/` (`git grep` for `BringPrymRiemannRochGenerations`, `s5_protects_fourth_lepton`, `s4_unlocks_pairing`, `Pic[3]`, `hochschild_invariants_of_base`, `h0K_character_forced`):
1. **Paper narrative (`.md` / `.ts`):** **Zero** content blocks in `folio/quantum-observable-universe/` cited the $[4, 1]$ $S_4$ pairing or $S_4$ `Pic[3]` count.
2. **`AnomalyFreeHyperchargeUniqueness.lean`:** Cites only the `5̄ ⊕ Λ²5` abelian charge pattern (`2 y₂ + 3 y₃ = 0`, §4 `exterior_su5_anomaly_identities`), which is completely unaffected.
3. **`S5CharactersOnBringDeformations.lean` (`hochschild_invariants_of_base`) & `WignerTargetEquivariance.lean`:** Only uses the $S_5$-trivial-invariant count (`inner chiStd chiTriv = 0`), which is identical for `chi2111` (`inner chi2111 chiTriv = 0`).
4. **`StrandCountFromBring.lean` & `BringSymmetryQuotientGenus.lean`:** Updated cross-reference docstrings to point to the machine-checked `qou-efxy` theorems in `BringPrymRiemannRochGenerations.lean`.
5. **Authorial physics boundary respected:** Per `qou-efxy` (*"the physics reading is the owner's call"*), `BringKummerGenerationClosureHypothesis` remains uninstantiated (Rule 13a) and no physical interpretation choice between $A_4$-invariant Dirac pairing vs $S_4$ $\mathbb{Z}_2$-odd spurion / CP-twisted pairing is imposed on the paper prose.
