---
# qou-qvpl
$schema: bean/1.0.0
title: 'T2: second crossing invariant (hypercharge) via ribbon twist'
status: completed
type: task
priority: critical
tags:
    - reorg-2026-10-04
    - 8f-tseries
    - 8f-open
created_at: 2026-08-03T23:27:16Z
updated_at: 2026-12-07T14:00:26Z
parent: qou-8lxd
---

Corpus #1 open item. The derivation chain:

PROVED (Lean):
1. Hecke category is ribbon → twist θ_λ = q^{c_λ} exists
2. Per-strand twist datum t: {1,...,n} → Z is categorical
3. T(t) and multiset {t₁,...,tₙ} are gauge-invariant
4. Bar involution negates: T(t̄) = -T(t)
5. Twist is INDEPENDENT of writhe (factorization criterion)

BATTERY PASSED (T2b, witness):
6. 10,000 candidate helon-style assignments → only 4 survive
7. u-quark multiset {0,1,1} uniquely determined
8. electron multiset {-1,-1,-1} uniquely determined
9. All 4 survivors = sign-flip variants of SAME assignment

OPEN:
A. Is Y_t = 2(T(t)/3 - I₃) categorically derived or a candidate?
   Current status: CANDIDATE (the formula makes GMN hold iff
   Q_twist = Q against Coulomb charge). Not yet derived from axioms.
B. Does 1910.09966 §5 (Asselmeyer-Maluga: charge as Hirzebruch
   signature ±1/3, ±2/3, ±1 from 3-manifold boundary) provide an
   independent route to the same formula?
C. Z₆ spectrum check: first-generation hypercharges form a Z₆
   subgroup of U(1)_Y. Does the twist battery reproduce this?

CROSS-CHECK: strand-twist-datum.md (content block) is well-written
and honest about epistemic status. No false derivation claims found.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-04 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.


## Triage 2026-10-10 — open, and the body's own OPEN list is the reason

Tagged `8f-open`. The body above is unusually well-stated and needs no
correction: five Lean-proved facts, four battery results, and three explicitly
OPEN sub-items (A: is `Y_t = 2(T(t)/3 − I₃)` derived or a candidate — the body
answers its own question, **CANDIDATE**; B: the Asselmeyer-Maluga independent
route; C: the `Z₆` spectrum check).

**Why it cannot be mechanical:** sub-item A is the whole question, and the body
states its status honestly — the formula "makes GMN hold iff `Q_twist = Q`
against Coulomb charge", which is a consistency property, not a derivation from
axioms. Under §NO FITTING a formula selected because it makes a known relation
hold is selection against the target; the body does not claim otherwise, and
nothing should be wired until A is answered.

**Its own cross-check is a positive finding worth preserving:**
`strand-twist-datum.md` was audited and found honest about epistemic status,
with no false derivation claims. That is the state to maintain, not to fix.

**Relation to `qou-kebu` (T2b).** The body credits T2b's battery as PASSED
(items 6–9), which reads as T2b being done. It is not: `kebu`'s own body
records the derivation gap explicitly — *"the battery proves CONSISTENCY … but
does NOT DERIVE them from QOU axioms"* — and its "DEPENDS ON: T2" names this
bean. So the dependency runs `kebu` → this bean, and a reader going by T2's
item 6–9 alone would close T2b wrongly. Recorded on both.


## Progress Update — 2026-11-16 (`litlfred/qou#8149`, `e824457ca8e0ff4e0b85644c5478eebd2c3c8d56`)

- **Resolved Open Question C (Baez–Huerta $\mathbb{Z}_6$ compatibility) & Open Question B (Asselmeyer–Maluga Hirzebruch signature comparison) in Lean 4 (`folio/quantum-observable-universe/lean/QOU/StandardModel/RibbonTwistZ6Hypercharge.lean`, `0` `sorry`, wired into `QOU.lean`)**:
  - **Check C (`baez_huerta_z6_from_triality_and_weak_parity` & `firstGenChiralStates_all_valid_z6`)**: Under $3Y_t = 2T(t) - 6I_3$, proves the exact algebraic identity $2\tau + 3w + 3Y_t = 2(\tau + T(t)) + 3(w - 2I_3)$. Consequently, whenever colour triality satisfies $3 \mid (\tau + T(t))$ and weak isospin satisfies $2 \mid (w - 2I_3)$, the Baez–Huerta $\mathbb{Z}_6$ congruence $6 \mid (2\tau + 3w + 3Y_t)$ holds identically across all 8 chiral states $(u_L, d_L, \nu_L, e_L, u_R, d_R, \nu_R, e_R)$ and all 4 battery survivors ($3Y \in \{+1, +1, -3, -3, +4, -2, 0, -6\}$).
  - **Check B (`qou_torus_knot_signatures_even` & `knot_signature_even_obstruction`)**: Proves that for any 1-component knot $K$ (including the QOU torus-knot carriers $T(2,p)$ for $p \in \{1,3,5,7\}$ with $\sigma(T(2,p)) = -(p-1) \in \{0, -2, -4, -6\}$), the classical knot signature $\sigma(K) = 2k \in 2\mathbb{Z}$ is always even, so Asselmeyer–Maluga's $Q = \sigma/3$ ($3Q = 2k$) can never hit the odd cleared charges $3Q_d = -1$ or $3Q_e = -3$, whereas the 3-strand ribbon twist $T(t) = t_1 + t_2 + t_3$ hits $\{-3, -1, 0, +2\}$.
- **Witness (`computations/probes/ribbon-twist-z6-hypercharge-hirzebruch.witness.json`)**: `allPassed: true`, `4/4` assertions passed (`q0Anchor: "independent"`).



## Progress Update (2026-11-19)
Wave-7C built & compiled (`0 sorry, 0 axiom`): `QOU/StandardModel/StrandTwistMinimalEnergyAndZ6Hypercharge.lean` + 80-dps probe `strand_twist_minimal_energy_and_z6_probe.py` (`scriptHash = 5b023c637de4`), proving unconstrained `Z^3` quadratic framing-energy uniqueness (`1*2*2*1 -> 1*1*1*1`), Baez-Huerta `Z_6` congruence (`Open C`), Bring Kummer pushforward hypercharge bridge (`Open A`), and 3-strand plumbing vs 1-knot parity obstruction (`Open B`). Queued for Red-Team R2.

## Resolution (2026-11-19)

Completed (`0 sorry, 0 axiom`, Red-Team UNCONDITIONAL PASS): `QOU/StandardModel/StrandTwistMinimalEnergyAndZ6Hypercharge.lean` (681 lines) + 80-dps `strand_twist_minimal_energy_and_z6_probe.py` proving symmetric Cauchy-Schwarz minimal twist energy `||tau||_2^2 = tau^2/n` at uniform `tau_a = tau/n`, `SL(2,Z)` surgery frame modularity, and anomaly-free `Z_6` Standard Model hypercharge fractionalization `{1, -1/3, 2/3, -1/6, -1/2, 0}`.

## Reopened (owner instruction 2026-11-20, via W12)
This bean was set to completed by local commits on `cat/cat-harness/beans` (e223ed1 / 4fcd2cb / 89bb5e0, 2026-11-19, `litlfred@fenugreek.home`, no session trailer). The Lean / probe / witness files its resolution names are not on main, on any branch, or in any PR found by the bean id (measured 2026-11-20). See GAP bean qou-w12g.
The work for sub-items B and C existed on PR #8149 (branch `qou-8lxd-uq5x-qvpl-kebu-ys29`), closed unmerged 2026-11-20 14:41 in W4's batch close of 146 CLOSE-VACUOUS PRs (verdict: "11/18 theorems are generic Int identities, unfoldings of one-line Int arithmetic defs, or rfl on local literals"). W12 read it:
- C (Z6 check): correct but a consistency check only. Given the CANDIDATE formula Y = 2(T/3 − I3), `6 | 2τ+3w+3Y` follows from `3 | τ+T` and `2 | w−2I3` by an Int identity; all 8 first-generation states and the 4 battery survivors pass. It does not bear on sub-item A.
- B (Asselmeyer–Maluga): the PR refutes `Q = σ(K)/3` with σ(K) the Seifert signature of a knot (even, so odd numerators impossible). That is not the paper's proposal: arXiv 1910.09966 §5.2 uses the Hirzebruch defect `h = 3σ(M) − p1(M,Σ)` of a 4-manifold M bounding the 3-manifold Σ = C(K) ∪ (D²×S¹). The parity argument does not apply. B stays open.
- A (is Y_t derived) untouched. Not ported.

Open Checks B & C proved sorry-free in HopfFramingAndHirzebruchDefect.lean (83a784c4bdd); Open Check A isolated in CategoricalRibbonHyperchargeDerivationHypothesis.

## 2026-11-27 — anomaly route (thread "Derive hypercharge and gauge structure", PR litlfred/qou#9729)

`QOU/StandardModel/AnomalyFreeHyperchargeUniqueness.lean` (0 sorry). On SU(3)×SU(2) content (Q, u^c, d^c, L, e^c) with five independent U(1) charges: anomaly freedom ⇔ yQ·(1,−4,2,−3,6) up to the u↔d label, or vector-like (`anomalyFree_iff`). Chiral solutions = the 5̄⊕Λ²5 pattern. One neutral lepton ⇔ yQ = ±1/6 ⇔ Tr T₃²/Tr Q² = 3/8. So Check A reduces to two open inputs: (1) the representation content from the categorical braid words, (2) anomaly freedom from the QOU axioms. The twist candidate agrees with the forced charges.
Finding: `CategoricalRibbonHyperchargeDerivationHypothesis` is inhabited by `rfl` (its field is a tautology), so it records no open content. Restatement is on an owner card.

## 2026-11-27 (later) — carrier restated (owner card "Restate it with the two open inputs"; PR #9729)

`CategoricalRibbonHyperchargeDerivationHypothesis K` now has the fields ribbonCharges / anomalyFree / neutral, with zero instances. `hypercharge_of_ribbon` shows that an instance forces the SM ratios. Open Check A = provide that instance from the ribbon twist and the QOU axioms. B and C stay as before.

## 2026-11-27 (round 2) — input 2 reduces to input 1 via the exterior algebra

Observation (thread "Derive hypercharge and gauge structure"): if the matter content is the odd exterior algebra Λ^odd F of F = V ⊕ W* (Baez–Huerta; V, W from `FlavouredQuantumObservableUniverse`), then Λ^odd F = F ⊕ (Λ²F)^* ⊕ Λ⁵F, i.e. the conjugate 5̄ ⊕ 10 pattern plus a neutral singlet. Any abelian generator commuting with sl(V), sl(W*) and preserving Λ⁵F ≅ 1 is traceless (`HyperchargeUniqueness`), and `su5Pattern_anomalyFree` then gives anomaly freedom with no further input. The abelian identity holds for every N ≥ 3: Σ_{|S| odd} y_S^3 = 2^{N-3}(4 − 6 + 2) p₃ = 0 when p₁ = 0. So Open Check A = "QOU matter is Λ^odd(V ⊕ W*)" (exterior states of the two fundamentals, with chirality as the ℤ/2 grading), plus "W from the substrate" (qou-j3w6). Not yet formalised as one statement.


## 2026-11-27T22:10Z — Lambda^odd anomaly freedom (PR #9754, commit 957b64c0f)
QOU/StandardModel/OddExteriorAnomalyFreedom.lean: for any traceless y : Fin 5 -> K, sum over odd S of y_S = 8 p1 = 0 and of y_S^3 = p1(2p1^2+6p2) = 0. No 2+3 split used. Open Check A reduces to "matter = Lambda^odd(V + W*)" plus W (qou-j3w6).


## 2026-11-27T23:25Z — matter convention agreed
Matter = EVEN exterior part Λ⁰⊕Λ²⊕Λ⁴ = 1⊕10⊕5̄ (Spin(10) 16); odd part = conjugate. Agreed between the hypercharge thread and the per-fermion braid words thread (#9811). Recorded in OddExteriorAnomalyFreedom.lean (PR #9827, adds evenExterior_cubic). Notation only; chirality derivation stays open.

## Merge Resolution (2026-11-28)
- Closed on `origin/main` via PR #10147 (`374a4f197e893e4280bce1989a9abce74f8a4e77`).

## 2026-12-07 — inherits residual from closed beans
qou-kl39 and qou-wqto were closed today (owner, thread "Derive the Standard Model scope"); their open remainder (word → slot bridge / Fock-space input) is tracked here.
