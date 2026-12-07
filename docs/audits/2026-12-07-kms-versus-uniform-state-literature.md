# Can the uniform state replace the KMS/Haar state at the weak vertex? (literature audit, scope a)

Issue #12597. Probe: `computations/probes/kms_uniform_literature/` (PREREGISTRATION.md committed first, probe.py, probe_out.json).

Date: 2026-12-07. Nothing wired; nothing Derived. Scope (a): statements below are what the cited sources prove, plus elementary consequences marked as such. No measured value enters any statement; q₀ appears only in the numerical illustration at the end.

## Sources read
- **W87** Woronowicz, *Twisted SU(2) group*, Publ. RIMS 23 (1987) 117–181. Held: `library/woronowicz1987-twisted-su2/` (OCR text; the explicit Haar formula after (1.22) is lost in the OCR, so it is NOT used below).
- **HN21** Habbestad–Neshveyev, *Subproduct systems with quantum group symmetry*, arXiv:2111.10911v2. Held as a referenced source (text withheld); read from `litlfred/qou-private` uploads/2111.10911v2.pdf (sha256 7971e8b7…, matches the manifest).
- Cross-checks already in the corpus: **BDV05** Bichon–De Rijdt–Vaes, math/0502018, §1 eq. (1.1) and Notation 1.7 (`library/arxiv-math-0502018v2`); **HK05** Hadfield–Krähmer, math/0405249, "The Haar functional" (`library/arxiv-math-0405249v5`).

## Literature

### What the sources say

1. **The invariant state is unique** (W87 eq. (1.22); BDV05 Def. 1.2). There is exactly one state h with h∗a = a∗h = h(a)I. Any other state, the uniform one included, is not invariant under the q-comultiplication.

2. **On each irreducible block, h induces the quantum-trace weight, not the uniform one** (BDV05 eq. (1.1)): (ι⊗h)(Uˣ(ξη*⊗1)Uʸ*) = δ_{xy} ⟨Q_x ξ, η⟩ / dim_q(x), with dim_q(x) = Tr Q_x ≥ dim x, and equality only if Q_x = 1. For the spin-½ block of SU_q(2), Q = diag(q, q⁻¹) up to convention, so the weights are q^{±1}/[2] = (1±o)/2. This is the corpus's Gibbs weight p₊ exactly. The uniform weight 1/2 corresponds to Q = 1, the Kac case, which for SU_q(2) means q = ±1.

3. **h is a twisted trace: a KMS state at β = 1, not β = 0** (HK05): h(xy) = h(y σ(x)) with σ(a) = q⁻²a, σ(d) = q²d, σ(b) = b, σ(c) = c. A trace (the uniform state) is the β = 0 KMS state of any dynamics. So "uniform instead of Gibbs" is a change of inverse temperature from 1 to 0 for the modular dynamics. No source supplies a reason to make that change.

4. **Every tracial state of C(SU_q(2)) lives on the classical circle** (elementary consequence of W87 Appendix A2). W87 Thm A2.3 and its proof give the extension 0 → 𝒦⊗C(S¹) → A → C(S¹) → 0, where the quotient sets γ = 0. A bounded trace vanishes on the compacts, so for |q| < 1 every tracial state is a measure on that circle of characters. None of them is the Haar state.

5. **The uniform state can be carried over, but not as a group state** (W87 Thm A2.2 and the Remark after it). As C*-algebras, A_ν ≅ A₀ for all ν ∈ [−1, 1]. So the classical uniform Haar measure does transport to a state on C(SU_q(2)). Woronowicz's remark says the isomorphism is only one of "pseudospaces", not of pseudogroups. The transported state is not invariant.

6. **A uniform weight on C² forces the classical loop value** (HN21 Lemma 1.4 and Prop. 1.5). A Temperley–Lieb tensor ξ_A has loop parameter λ = (Tr A*A)²/α. On a fibre of dimension m with |A| scalar (the uniform case), λ = m². The SU_q(2) system (q^{−1/2}X₁X₂ − q^{1/2}X₂X₁) has λ = [2]_q². So on C² the uniform weight needs [2]_q = 2, which means q = 1. Some Kac-type group with uniform weights, O_m⁺, could share the same tensor category, but only on a fibre with m = [2]_q, an integer at least 3. At q₀, [2] = 2.0109, so no such group exists.


## Probe results (preregistered; exact in sympy, numerics at 80 dps)

| Test | Pre-stated | Result |
|---|---|---|
| T1 split (1+o)⁻² = q⁻²([2]/2)², per-vertex density ([2]/2)q⁻¹ = 1/(1+o), ([2]/2)² = 1/(1−o²) | exact | **pass** |
| T2 conjugation: other direction (1−o)⁻², ratio q⁴ | exact | **pass** |
| T3 [n] − n = Σ (q^{m/2} − q^{−m/2})² ≥ 0 (n ≤ 8), so [n]/n ≥ 1 | exact | **pass**; [n]/n at q₀ = 1.0054 (n=2) to 1.189 (n=10) |
| T4 lead: reversal-symmetric ([n]/n)^k, n ≤ 10, k = −1…−4, within 1 % of F_req | at or below decoy null | 1 hit, (n=6, k=−3) at +0.44 %; decoy mean 1.08 over 200 seeded q. **At null: no lead** |
| T5 Habbestad–Neshveyev Lemma 1.4 on C²: (e⊗1)(1⊗e)(e⊗1) = [2]⁻²(e⊗1); λ = 4 iff q = 1 | exact | **pass** |
| T6 implied inverse temperature solving (1+tanh(β ln q₀))⁻² = F_req | report only | β = 0.97129. A post-hoc number, not a candidate |
| T7 Kac obstruction: [2]_{q₀} ∈ (2,3) | exact | **pass**, [2]_{q₀} = 2.01090 |

Leads followed:
- **Ratios across blocks** (T4): the only reversal-symmetric quantities in this data are powers of [n]/n. Below 1 they need k < 0, which is Haar over uniform, the opposite of the step in question. Even then, the grid gives as many hits as the decoys. No lead.
- **Temperature** (T6): the factor is the β = 1 value of 1/(1+tanh(β ln q)) per vertex. Hitting F_req exactly needs β ≈ 0.971, but nothing in W87 or HN21 selects such a β. Recorded only.
- **Kac partner** (T7): no Kac-type O_m⁺ shares the SU_q(2) category at q₀, so there is no uniform-weight model of the same category to borrow.

## Verdict
**No. The KMS/Haar state cannot be replaced by the uniform state as a theorem.** Points 1 to 6 rule it out for every q ≠ ±1, at the level of the compact quantum group, its dual blocks, its C*-algebra and its Temperley–Lieb data. So the step stays a premise, and in the Lean class it should be named as one: "at the weak vertex, the state is the β = 0 (tracial) state, not the β = 1 (modular) one." It must not be cited as a consequence of W87 or HN21.

## What the literature does give: an exact split of the factor (useful for options A and B)
The uniform-to-Haar density on the spin-½ block is the Connes–Radon–Nikodym factor (dim_q/dim)·Q⁻¹. On the up state this is ([2]/2)·q⁻¹ = 1/(1+o). So, exactly (checked in sympy):

  (1+o)⁻² = q⁻² · ([2]/2)²,  with ([2]/2)² = 1/(1−o²).

- **q⁻²** is the modular (handed) piece, the eigenvalue of Q⁻¹. Under conjugation x ↦ x̄, Q_{x̄} ≅ (Q_x^T)⁻¹, so this piece becomes q⁺². That is exactly the q⁴ disagreement the β⁻/β⁺ reversal test found. The literature explains the failure: the handed piece is modular data, and modular data is odd under charge conjugation.
- **([2]/2)² = (dim_q/dim)²** is invariant under conjugation (BDV05: dim_q(x̄) = dim_q(x)), so it is safe under reversal. But it is at least 1. It **raises** Q, by +1.09 % at q₀.

Consequence, a sharp negative for option A: **any reversal-symmetric factor built from W87 and HN21 data (dim_q/dim and its powers) is ≥ 1, so it moves Q the wrong way.** The needed multiplier is 0.8249 < 1. A direction-independent static normalisation therefore cannot come from the Haar/uniform comparison. If one exists, it has to come from somewhere else, for example a ratio of different blocks, not from the uniform/Haar density on one block.

Illustration only (q₀ = 1.1099785827…, CODATA used only as the comparison target): q⁻² = 0.81165 (−1.61 % from F_req = 0.824947); ([2]/2)² = 1.01093; their product (1+o)⁻² = 0.82052 (−0.54 %); q⁴ = 1.5180.

## Not read / limits
- The explicit W87 Haar formula, h = (1−ν²) Σ ν^{2k}⟨e_k, π(·)e_k⟩, is not legible in the held OCR. It was not used. Points 1 to 5 rest on (1.22), Appendix A2 and BDV05/HK05.
- HN21 does not treat KMS states of the gauge action. Its relevant content is Lemma 1.4, Prop. 1.5 and §3 (O_P ≅ C(SU_q(2)), λ = [2]²).
- Neshveyev–Tuset's book (§2.2, the Woronowicz characters f_z) is still on the uploads-wanted list. It would give point 3 in textbook form.
