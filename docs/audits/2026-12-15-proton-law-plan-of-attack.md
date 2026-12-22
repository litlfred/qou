# Proton mass law: plan of attack (2026-12-15)

Thread "Plan the attack on the proton mass law"; owner "go" on "Restate small, then attack" (owner-rulings row 2026-12-15). Doc: https://claude.ai/artifact/W5YcsxqbHULaYF8rSXmrGd. Read on main 5593ea1f3. Nothing wired, no number moves.

## Literature first

Corpus audits read (not redone): 2026-11-21-proton-minus-twelve-origin, 2026-11-21-proton-two-twelve-count-survey, 2026-11-21-proton-q3-kl-coordinate, 2026-12-06-proton-twelve-term-derivation-search, 2026-12-06-proton-twelve-subgroup-or-average, 2026-12-07-proton-identity-vs-ruled-tower, 2026-12-07-proton-identity-second-functional; probes proton_q3_normaliser, proton_d_trace_normaliser; PR #14139. Outside: neumann-zagier1985, dimofte-gukov-lenells-zagier-2009, pandey-wong-2021/2023 (1-loop conjecture for fundamental shadow links, incl. the Borromean rings), habiro2004cyclotomic; not yet ingested: Garoufalidis–Scholze–Wheeler–Zagier, The Habiro ring of a number field, arXiv:2412.04241; Garoufalidis–Zagier, Knots, perturbative series and quantum modularity, arXiv:2111.06645.

## 0. Bottom line

- **Restate first? Yes, but keep it small.** One Lean module and one proposition, `ProtonBlochRelation`, built on the same pattern as the muon's PR 14627, after that PR merges. It is pure algebra and can be proved now. It removes two posits, the factor 2 and Vol(4₁), because 2·Vol(4₁) is the Bloch class 4[ζ₆] of the letter's mapping torus m203, and the gluing equations for it are already proved on main. That leaves three posits: the readout (shared with the muon), the normaliser q⁻³ with its sign, and the constant −12.
- **Restating derives nothing.** The hard part is the −12 and a residual of 4.5·10⁻⁴ next to it. On main, every derivation attempted for the 12 has come out negative (section 3 lists them).
- **The most important fact for planning:** keep the integer 12 and the muon relation exactly, and CODATA 2022 misses m_p by −244 ppb at the muon pin. That is about 9.5σ on the muon side. So an exact proof of the law as written would make the muon relation false. The goal is to derive the parts and state the residual, not to prove the law exactly. (Measured values only decide which conjecture is worth stating; they never enter a proof.)

## 1. Each factor: what is on main

| Factor | Pre-archimedean form | Status on main | Where |
|---|---|---|---|
| **2** | 2·2[ζ₆] = 4[ζ₆], the class of the mapping torus M_V (m203) of the letter V = σ₁σ₂⁻¹ | Algebraic half **proved**: the regular shape ζ₆ solves all 8 gluing equations of m203 over any commutative ring. The archimedean step Vol(M_V) = 2Vol(4₁) is **cited** (Thurston, Bloch–Wigner). "The pin's volume is Vol(M_V)" is a **named reading** (owner, 2026-12-04). Other readings of 2: dim V₍₂,₁₎, the site-versus-bond handshake (proved), 2 rotations of the word (proved) | `MappingTorusLetterVolume.lean`; `ProtonMuonCarrierAndFactorTwoBridge.lean`; `ProtonTwoTwelveCounts.lean` |
| **Vol(4₁)** | Bloch class 2[ζ₆] ∈ B(F), ζ² − ζ + 1 = 0 | Class **proved** pre-archimedean. Regulator D(2[ζ₆]) = 2Cl₂(π/3) **cited** (Neumann–Zagier 1985). PR 14627 restates the muon relation as ħ_q²·μ = m_e·ι(2[ζ]) | `prop:pre-archimedean-figure-eight-bloch-class`; PR 14627 `MuonBlochRelation.lean` |
| **1/ħ_q²** | Cone sum Σ_{γ∈ℕ²} p^{\|γ\|} = Σ_n (n+1)pⁿ = (1−p)⁻², p = q⁻¹ (the "pointed words" sum) | Finite telescope **proved** over any commutative ring (`cone_double_telescope`, lattice Stokes). Also proved: `pointed_words_sum`, `euler_inv_hbar` ((1 − q∂_q)(1/ħ) = 1/ħ²). The limit N → ∞ is archimedean. **Hypothesis:** that the mass is this cone sum applied to the class (the muon thread's push A) | `ConeJacksonVolume.lean`; `MTower/ProtonSecondFunctional.lean` |
| **F_Bor** | tr_M(β_Bor) = (4 + h² − 3h⁴ − h⁶)/[2]², with h = q − q⁻¹; normaliser [3]_q!/q³ = c_sign = P_{S₃}(q⁻²) | The trace's closed form is **proved** (convention D; Ocneanu uniqueness cited). The normaliser identities are **proved**. The choice k = −3 in q^k[3]_q! is **asserted**: the KL-coordinate route came out negative, and there is an open tension because y₍₁³₎ = 0 at z_D while c_sign is that block's Schur element. The \|·\| is not ring-level: tr_M changes sign at q ≈ 1.6587 and is negative near q = ∞ | `f-bor-borromean-observable`; `BorromeanMarkovTrace.lean`; `proton-normaliser-kl-coordinate` |
| **−12** | weight-0 rational next to a weight-2 regulator | A **fitted input** (owner, 2026-12-04). Readings: 12 = 2F_Bor(1) = 4F_e(1) = 2\|S₃\| (`twelve_readings`). The exact target at the muon pin is 11.99955224, i.e. w = +4.4776·10⁻⁴ m_e | `ProtonTwelveOrigin.lean`; bean qou-694w |
| **The law itself** | — | `conj:proton-borromean-assembly`, bean qou-w9n2. Proved **not** to be a ruled-tower rest mass (it has a double pole, the tower at most a simple one), nor a product of two tower masses. The second-functional statement ("Option B") is waiting for an owner card (qou-kpja) | `ProtonTowerPoleOrder`, `ProtonTowerBound`, audit 2026-12-07 |

## 2. The ring-first restatement (proposal)

There are **two formal frames**. Both are pre-archimedean, and the law needs both.

**Frame P (around q = ∞, p = q⁻¹, the ring ℤ((p))).** Here the cone sum lives: C(p) = (1−p)⁻² ∈ ℤ[[p]]. F_Bor is also in ℤ((p)). Exact computation:

F_Bor = −(p²−p+1)(p²+p+1)(p¹² − 3p¹⁰ + 2p⁸ − 4p⁶ + 2p⁴ − 3p² + 1) / (p⁴(1+p²)) = −p⁻⁴ + 3p⁻² − 3 + 8p² + …

The factor (p²−p+1)(p²+p+1) = 1+p²+p⁴ is just [3]_q from the normaliser. Proposed restatement, in Q ⊕ (ℤ((p)) ⊗ B(ℚ(ζ₆))):

  Π(p) = ( −12 , F_Bor(p)·C(p) ⊗ 4[ζ₆] ),   m_p/m_e = (id + regulator D)(Π) evaluated at p₀, **regulator applied last**.

With the muon class μ = C(p) ⊗ 2[ζ₆], this reads Π = 2F_Bor·μ − 12. This is the two-pin elimination (`two_pin_elimination_div`) lifted to the class level.

**Frame H (around q = 1, ħ-adic, ℚ[[X]], X = ln q).** This is where the readings of 12 live (F_Bor(1) = 6), along with the Kashaev and Dimofte–Gukov–Lenells–Zagier expansions and the "coefficient of the double pole". q = 1 is the edge of frame P (the cone sum diverges at p = 1), so frame P cannot see the −12. A trap to avoid: 1/(qħ_q²) = 1/X² − 1/12 + X²/240 − …, but that −1/12 multiplies Vol·F_Bor, so it does not produce the 12.

**The bridge:** the Habiro ring of a number field (Garoufalidis–Scholze–Wheeler–Zagier, arXiv 2412.04241). It holds both the q = 1 expansion and the Bloch-class seed of 4₁ over ℚ(ζ₆). It is the natural setting for comparing the frames, and it is not yet in `references.bib`.

**What restating buys:**
1. The 2 and Vol(4₁) stop being posits.
2. Exactly three posits remain: (P1) mass = regulator of class × cone, shared with the muon; (P2) the normaliser q⁻³ and the sign, which replaces \|·\| on 1 < q < 1.6587; (P3) the −12.
3. It shows a **weight mismatch**: −12 has weight 0 and sits next to the regulator of a weight-2 class. Any derivation must produce a *rational* weight-0 class from the same object. This is a sharp filter. For example, the 1-loop torsion of 4₁ lies in ℚ(√−3), not ℚ.

**What it does not buy:** any derivation of P1, P2 or P3.

## 3. Candidate derivations (ranked)

1. **B, weight-0 companions of the Borromean/m203 object.** Literature first: the perturbative invariants of the Borromean complement and of m203 (Pandey–Wong 2021 and 2023; the Dimofte–Garoufalidis 1-loop conjecture, proved in arXiv 2411.03801; DGLZ 2009). Check whether any rational, q-independent constant gives 12, or 12 − δ. *New on main:* nobody has tested the companion invariants of the proton's own 3-manifold. Medium cost; the prior is low to medium.
2. **E, the normaliser as an inverse Plancherel weight.** On main (Item 4) the H₃ generic degrees P^Iw₍₁³₎ = q³/((1+q)(1+q+q²)) are already proved. Test whether c_sign = [3]_q!/q³ is forced as the inverse sign-Plancherel weight in the balanced convention, and whether that settles the y₍₁³₎ = 0 tension. *Cheap and exact.* This would derive P2.
3. **C, the Habiro-ring frame.** Write the 4₁ and Borromean series as Habiro elements (Garoufalidis–Zagier, arXiv 2111.06645; GSWZ 2024). Then read the constant term of the proton combination. This is research and may not close.
4. **A, cone boundary terms.** `cone_double_telescope` gives F(1) − 2F(pᴺ) + F(p²ᴺ). Check whether a truncated-cone readout leaves a Vol-free constant. The prior is low: the analogous empty-word vacuum V_J gave 12·Vol, not 12. It is cheap to rule out in Lean.
5. **D, Option B, the second mass functional** (qou-kpja). This is not a derivation. It records honestly what is proved. It is a separate owner card that is already pending.

**Do not redo (negative on main):** counts K1–K7; subgroup or average readings; q-deformed 6 (V_E); empty-word vacuum (V_J); derivative vacuum (V_K, whose constant is the next coefficient); the tower on β_Bor (T1b, −60%); the Yukawa word, which is traceless (PR 14139); the KZ-associator and braided charge insertions (K1 = 0); mixed and state-integral carriers (hundreds of ppm); the parameter-free α/π·(1/6)-type terms for δ, which were found by search and must be treated as look-elsewhere hits.

## 4. Preregistered probes (proposed; each PREREG committed before its first run)

- **P1, restatement check (exact):** Π = 2F_Bor·μ − 12 symbolically in p; F_Bor ∈ ℤ[p, p⁻¹, (1+p²)⁻¹]; tr_M > 0 on (1, q*), where q* is the root of the degree-12 factor. Pass: exact identities.
- **P2, companion constants:** published perturbative constants of the Borromean complement and m203, against 12. Pass: q-independent, rational, |c − 12| ≤ 10⁻³. The number of candidates is declared in advance.
- **P3, chart sensitivity:** the Vol-free constant term at q = 1 in the charts ħ_q, h_q, X and qħ_q². Record which chart (if any) yields one. Exact.
- **P4, residual δ:** any new δ candidate is declared with the size of its family. CODATA 2022 and the muon pin are used only for scoring, in the comparison remark.

## 5. Lean milestones (ring-first, no fractions, q a generic unit, ζ₆ the only special element)

- **L0, on main or in PR:** MuonBlochRelation (14627), MappingTorusLetterVolume, ConeJacksonVolume, ProtonTwelveOrigin, ProtonSecondFunctional, MuonQuantumVolume.two_pin_elimination_div.
- **L1, `ProtonBlochRelation.lean`:** over a commutative K-algebra E, the relation ħ_q²·π = m_e·(F_Bor·ι(4[ζ]) − 12ħ_q²). It carries readout, nothing-lost and consistency theorems, mirroring 14627, plus 4[ζ] = 2·2[ζ] tied to the m203 gluing.
- **L2:** the class-level two-pin elimination π = 2F_Bor·μ − 12m_e, from L1 and the muon relation.
- **L3:** the frame-P form, i.e. F_Bor as an explicit Laurent element and the cone in `PowerSeries`. This waits for the muon thread's cone-sum module (their push A).
- **L4 (only on an owner card):** replace the bare −12 with a content-bearing weight-0 hypothesis class.
- **L5:** c_sign = (sign Plancherel weight)⁻¹ in the balanced convention (candidate E).

## 6. Risks and no-gos

- **The law is off by −244 ppb at the muon pin.** Deriving the integer exactly would break the muon relation, so derive the parts and state the residual.
- **q₀ is solved from this law.** Every q₀ row inherits it, and any change to the law needs the owner's tap (q₀ is a master parameter).
- **Look-elsewhere:** 12 has many readings. Every new reading must be preregistered with its trial count.
- **Sign:** \|·\| is not ring-level, and F_Bor < 0 near p = 0, so the restatement states the interval hypothesis.
- **Restating may be mistaken for progress.** Label it as a restatement: the conjecture stays open.
- **No measured values** in Lean or in proofs. **q stays out of the axioms.**
- **Coordination:** the muon thread owns the cone-sum Bloch mass (A) and the derivation from def:mass-identity (B). This plan does not touch those files. L1 starts after 14627 merges. Push B there is the same question as P1 here, so its result feeds this plan.

## 7. Sources

Corpus: `observations/proton-borromean-assembly`, `braids-and-knots/f-bor-borromean-observable`, `mass-theory/proton-muon-stokes-ahat-and-factor-two`, audits `2026-11-21-proton-minus-twelve-origin`, `2026-12-06-proton-twelve-term-derivation-search`, `2026-12-06-proton-twelve-subgroup-or-average`, `2026-12-07-proton-identity-vs-ruled-tower`, `2026-12-07-proton-identity-second-functional`, beans qou-w9n2, qou-694w, qou-kpja, owner rulings 2026-12-04 (fitted 12; factor-2 reading).
Outside, to ingest: Garoufalidis–Scholze–Wheeler–Zagier, *The Habiro ring of a number field*, https://arxiv.org/abs/2412.04241 ; Garoufalidis–Zagier, *Knots, perturbative series and quantum modularity*, https://arxiv.org/abs/2111.06645 . Already in the bib: dimofte-gukov-lenells-zagier-2009, pandey-wong-2021/2023, neumann-zagier1985, habiro2004cyclotomic.

## Status (2026-12-15)

- L1 and L2 done: `QOU/MassTheory/ProtonBlochRelation.lean` (lean-direct exit 0, sorry-free, axioms `propext, Classical.choice, Quot.sound` on all 8 declarations), `prop:proton-borromean-assembly-pre-archimedean` with its proof. The readout must be unital (`reg 1 = 1`): the weight-0 constant is read as itself, which is the `id ⊕ D` readout of section 2.
- L3 waits for `QOU.MassTheory.MuonConeBlochMass` (muon thread, push A). Muon thread push B came out scope-(a) negative: the corpus route from a Frobenius–Hopf object lands on the quantum class `Q_J`, not the classical class.
