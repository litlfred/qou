# SM conditional C: `ident:bring-a4-seesaw-pmns-weinberg-lock` (S2 sibling dossier, 2026-12-18)

- Branch `claude/sm-cond-pmns-2026-12-18`. No PR (math PRs need Carl's card). No content block, register value, `q₀` or Lean class was changed.
- Block: `folio/quantum-observable-universe/appendix-standard-model/bring-a4-seesaw-pmns-conjecture.{md,ts}`; theorem `thm:bring-a4-seesaw-pmns-weinberg-lock`; Lean `QOU/StandardModel/BringA4SeesawPMNS.lean` (`BringA4SeesawPMNSClass`); bean `qou-w6s6` (completed 2026-12-09, PR #13305); probe `computations/standard_model/seesaw_pmns_weinberg_lock_probe.py`.
- New here: Lean `QOU/StandardModel/BringA4SeesawPMNSAudit.lean` (10 theorems, 0 sorry, axioms ⊆ {propext, Classical.choice, Quot.sound}); probe `computations/probes/pmns_bring_residual_symmetry/` (PREREGISTRATION.md committed before the first run, `probe.py`, `out.json`).
- Stage-T2 caution (#15413): `qou-w6s6` is part of the Wave-6 batch. Its design spec (bean body) states the targets up front ("v²/M_R ≈ 0.050 eV = √Δm²₃₁", "θ₁₃ ≈ 8.52°"). Treat every number in the block as reverse-engineered until shown otherwise. Nothing below builds on it except to test it.

## Summary

| Attack | Result | Tier |
|---|---|---|
| (a) What does `Aut(Bring) = S₅` force for mixing? | **Derived, exact.** The only subgroups of S₅ with a 3-dim irrep are A₄ (5 conjugates), S₄ (5) and A₅ (1). Under the standard residual-symmetry construction, **A₄ gives only TM₂ (one column `(1,1,1)/√3`, one free angle and phase) or the all-1/3 matrix. It never gives TBM.** TBM needs S₄ = Stab(point), with a neutrino Klein group that contains transpositions (odd, outside A₄). The A₅-irreducible 3 and 3′ live in Λ²K⁵ (the corpus's **10**), not in K⁵ or H¹. There A₅ gives GR1 (tan θ₁₂ = 1/φ) from (Z₅, K₄), and two other patterns. Bring does not prefer one (H, G_e, G_ν) over another. | standard group theory, applied to the corpus modules |
| (a′) The block's "A₄-magic" matrix | **Refuted as an A₄ statement.** `a4MagicMajorana` has μ–τ symmetry built in, and μ–τ is not in A₄. Lean `magic_mu_tau_eigen_iff` and `magic_not_mu_tau_witness`. The label should read S₄ (or "A₄ × μτ"). | standard (Lam 2008) |
| (b) "M_R without independent scale tuning" as a ring identity | **No.** The seesaw relation is invariant under `M_R ↦ λM_R`, `m ↦ λ⁻¹m` (`seesaw_rescaling`). Its M_R-free content is only `m₃d₂² = m₂d₃²` (`seesaw_ratio_free_of_MR`). The actual lock `M_R = M_Z(q₀²−1)^{−k}` chooses an integer k. Some k always brackets any target within a factor `r = q₀²−1 ≈ 0.232` (`exponent_selection_brackets_archimedean`). k = 14 is a fit, as the owner already ruled on 2026-12-15 ("the seesaw exponent k = 14 shown openly as a fit"). | standard |
| (c) Dirac vs Majorana from self-conjugacy | **Conditional / conflict found.** Under the owner rulings of 2026-12-07 (ν = closure of σ₁, framing +1; ν̄ = σ₁⁻¹, the CP image), the neutrino word is **not** CP-self-conjugate (`cp_framing_fixed_iff`, `neutrino_framing_one_not_self_conjugate`). The empty word (framing 0) is self-conjugate, but the owner explicitly did not choose it for ν. PR #11308 (merged 2026-12-05) predates both rulings. A Majorana ν_R ν_R term changes framing by 2n (`majorana_bilinear_framing`). Clause 1 therefore needs a named framing-violating ΔLk = ∓2 insertion. The B−L condensate is that insertion, and it is not derived. | framework |
| (d) Clause 2 octant | **Derived prediction.** A 1–2 charged-lepton rotation on any μ–τ-symmetric ν frame leaves `|U_τ3|² = 1/2`. It forces a strictly lower octant, `1/2 − sin²θ₂₃ = s₁₃²/(2(1−s₁₃²))` (`octant_deficit_eq`, `lower_octant_strict`). The comparison block's "upper octant" option comes from a different, unnamed choice: a 1–3 rotation instead of 1–2. | standard (Antusch–King 2005) |
| (e) The charged-lepton arm C3 `sin θ₁₂ᵉ = 3√(m_e/m_μ)` | **Flag: selected against data.** Four arms {1, √3, 3, h₀/√(m_e/m_μ)} are computed. The block headlines C3, the one that hits θ₁₃. C3 equals `√(m_d/m_s)` via the GJ relations, i.e. θ₁₂ᵉ ≈ θ_C. The standard GJ reading gives θ₁₂ᵉ ≈ θ_C/3, the **inverse** of the block's "reciprocal GJ". This is King's TBC mixing (2012), s₁₃ = s_C/√2: known prior art, not a derivation. | fitting flag |

## 1. Physics statement

Neutrinos oscillate, so at least two of them have mass, and the leptonic mixing matrix U_PMNS has two large angles (θ₁₂ ≈ 33°, θ₂₃ ≈ 45°) and one small one (θ₁₃ ≈ 8.5°). The conditional makes two claims:
1. **Seesaw clause.** The SM-singlet right-handed neutrino ν_R (the Λ⁰K⁵ state of the 16) gets a Majorana mass M_R at the scale where SU(2)_R × U(1)_{B−L} breaks to U(1)_Y. That scale is supposed to be fixed by the framework, with no free scale. Light masses then follow from the type-I seesaw, `m_νi = m_D,i²/M_R`, in normal order.
2. **Mixing clause.** `U_PMNS = U_e† U_TBM`. The tribimaximal frame comes from an A₄ inside Aut(Bring) = S₅. A 1–2 complex charged-lepton rotation U_e then lifts θ₁₃ by `sin²θ₁₃ = ½ sin²θ₁₂ᵉ`.

The physics question underneath: does Bring's S₅ (with the corpus's generation module) *determine* a mixing pattern and a seesaw scale, or only accommodate one?

## 2. Mathematical framings

**F1. Representation theory and residual symmetries.** Take a finite group H ≤ S₅ acting on an irreducible 3-dim subspace W of a Bring module: K⁵ (coordinates), H¹(Bring) ≅ 2(W_std ⊗ sgn), or Λ²K⁵. Mixing is `U = U_e†U_ν`, where U_e diagonalises an abelian G_e ≤ H acting on W with three distinct characters, U_ν diagonalises a Klein G_ν ≅ Z₂² (Majorana residual) or a Z₂, and ⟨G_e, G_ν⟩ = H. Then |U_ij|² = tr(P_i Q_j), a trace of products of rank-one projectors, and lies in the character field (here ℚ or ℚ(√5)). This is a finite enumeration over the subgroup lattice of S₅: attack (a).

**F2. Commutant / invariant theory.** The Majorana matrices allowed by G_ν are the G_ν-invariant symmetric bilinear forms on W, the fixed space of Sym²(W*). TBM means the commutant contains the μ–τ involution. The question "A₄ or S₄?" becomes: which invariant ring of symmetric 3×3 matrices? The magic ones (commutant of J) are 4-dimensional. Magic plus μ–τ is 3-dimensional (Lean §3).

**F3. Polynomial system / Gröbner.** The mixing clause is the variety cut out by unitarity, `|U_e3|² = ½ s₁₂ᵉ²`, and the TM₂ and Jarlskog polynomials in (t₁, t₂). These are already cleared in the existing Lean. Eliminating (t₁, t₂) gives the *sum rules*: atmospheric `|U_τ3|² = 1/2` (§4 Lean), solar `|U_τ1|² = 1/6`, `|U_τ2|² = 1/3`, and the cos δ sum rule. Comparing sum-rule varieties is how TBM+corrections is told apart from GR1+corrections (Ballett et al. 2014).

**F4. Integer programme / Diophantine selection (seesaw scale).** `M_R = M_Z r^{−k}`, `m_D ∈ {m_τ, √q₀ m_τ, …}`, `m₂/m₃ ∈ {4h₀², …}`. Choosing (k, framing, ratio) to land on Δm² is an integer programme over a lattice of exponents. The density lemma (Lean §2) says the feasible set is never empty within a factor r⁻¹. So hitting the target carries about log₂(1/r) ≈ 2.1 bits of selection per exponent, plus one bit per binary framing choice.

**F5. Braids / framed links (Dirac vs Majorana).** On framed links, CP acts by mirror and dual. Framing n ↦ −n, and a Majorana mass is a ΔLk = ±2 vertex. Self-conjugacy means framing 0. Lepton-number conservation is framing conservation (Lean §5; corpus `NeutrinoUnknotSweedlerLift.stabilized_unknot_dirac_vs_majorana`).

**F6. Modular forms (not attempted, high value).** Bring's curve is `H/(Γ₀(2) ∩ Γ(5))` (Braden–Disney-Hogg, citing Narasimhan). PSL(2, ℤ/5) ≅ A₅ is the finite modular group Γ₅ of level-5 modular flavour symmetry (Feruglio 2017; Novichkov–Penedo–Petcov–Titov 2019; Ding–King–Liu–Lu 2019). Bring's period point (Riera–Rodríguez point in X₀(5)) could supply the modulus τ that modular flavour models otherwise fit. See attack A7.

## 3. Catalogue: what the corpus already tried, and every attack option

**Already in the corpus**
- `BringA4SeesawPMNS.lean` (qou-w6s6): binomial 16-state count, cleared seesaw splitting, 6×-cleared TBM projectors, "A₄-magic" decomposition, 1–2 skew-Cayley reactor transfer, TM₂ at t₁ = 0, cleared Jarlskog. All correct ring identities, and all *standard*: none of them uses Bring. The A₄ label is wrong (§3 below).
- Witness arms: seesaw k ∈ {12, 14} × {bare, √q₀-framed} m_D × Hecke 4h₀² ratio; θ₁₂ᵉ arms C1–C4; phase φ_e ∈ {π/2, 2π/5}. `selected = none`, but the prose headlines k = 14, the framed arm, C3 and φ_e = π/2.
- `docs/audits/2026-12-12-seesaw-dm31-plus-1p92-sigma-scope.md`: the +1.6 % Δm²₃₁ cell is set by the √q₀ framing premise alone. Every one-loop RG arm moves it by −17 % to +277 %, and none is selected.
- `docs/audits/2026-12-16-bring-ngen3-pmns-overlap-drain.md` (`BringThreeGenAndPmnsOverlapBridge.lean`): S₃ commutant no-go, and TM₁ vs TM₂ under `2s₁₃² = h²`. TM₁ gives s₁₂² = 0.318 and TM₂ gives 0.341. Note that `2s₁₃² = h₀²` is itself a chosen identification.
- `docs/audits/2026-11-24-neutrino-unknot-sweedler-lift.md` (`NeutrinoUnknotSweedlerLift.lean`): a 16-candidate scale menu, four of which land "in band". That is a menu, not a derivation, and the audit's own table shows how dense the menu is. It also has the Dirac/Majorana framing-parity lemma.
- Owner rulings: 2026-12-07 (ν = σ₁, framing ±1; ν̄ = CP image), 2026-12-07 (N32 CP readout at q⁻¹), 2026-12-15 (k = 14 shown openly as a fit; free SM factors F1–F13 named in the N-table).
- Beans: `qou-qydm` (neutrino-mass gap; roast (iii) warns against exactly "a seesaw with a hand-picked heavy scale … Dirac vs Majorana asserted"), `qou-y0mq` (PMNS flavour basis), `qou-gen3`, `qou-nu01`.

**Attack options**

| # | Attack | Framing | Tractable? |
|---|---|---|---|
| A1 | Enumerate the subgroups of S₅ with 3-dim irreps and all residual pairs; compute the forced patterns exactly | F1 | yes: **run** |
| A2 | Decide whether the "A₄-magic" matrix is A₄-invariant or needs μ–τ | F2 | yes: **Lean** |
| A3 | Can "no independent scale tuning" be a ring identity? | F4 | yes: **Lean** |
| A4 | Self-conjugacy of the ruled neutrino word under CP | F5 | yes: **Lean** |
| A5 | Octant forced by a 1–2 charged-lepton rotation | F3 | yes: **Lean** |
| A6 | Fitting audit of the θ₁₂ᵉ arms and the seesaw arms | F4 | yes: **done** (§6) |
| A7 | Modular A₅ at Bring's modulus: evaluate level-5 weight-2 forms (Novichkov et al. basis) at the Riera–Rodríguez τ and read off the mixing, with no τ fit | F6 | hard (needs the period point to 85 dps and the Γ₅ form basis); top remaining |
| A8 | Find which residual subgroups Bring's *geometry* singles out: fixed points of S₅ elements on Bring (the 24 + 30 + 20 special points), the hyperelliptic-like involutions, and the real structure (`BringRealStructureTransport.lean`), as a principled G_e / G_ν choice | F1 | medium |
| A9 | Sum-rule varieties: eliminate (t₁, t₂) for TBM+1–2, GR1+1–2 and A₅(Z₃,K₄)+1–2, and give the cos δ predictions as polynomial identities (Gröbner) | F3 | medium; Lean-able ring identities |
| A10 | Derive θ₁₂ᵉ from the corpus's charged-lepton words (Hopf, T(2,4), T(2,6) class) without a Clebsch choice, e.g. as an overlap of the e and μ Bring eigenlines | F1 + braids | hard; the derivation clause 2 needs |
| A11 | Derive a framing-violating ΔLk = 2 operator in the Hecke/skein calculus, or prove none exists (then the neutrino is Dirac and clause 1 is refuted under the 2026-12-07 rulings) | F5 | medium |
| A12 | Seesaw scale from a ruled structure (Bring–Schwinger α_v, or the two-stage Weinberg threshold of `two-stage-weinberg-chiral-threshold-rg`) with k fixed *before* any comparison | F4 | blocked on a derivation of k |

## 4. Literature and prior art

Searched (WebSearch, 2026-12-18): A₄ TBM, S₄ minimality, A₅ golden ratio, modular A₅, charged-lepton corrections, θ₁₃ ≈ θ_C/√2, GJ Clebsch problem, sum rules, Bring as a modular curve, Majorana and braids.

**Findings that bear directly on the conditional**
1. **Lam 2008** (arXiv:0804.2622, "The horizontal symmetry for neutrino mixing", PRL 101 (2008) 121602): the only finite group that gives TBM for all Yukawa couplings is S₄ (or a group containing it). A₄ "leads to trimaximal but not bimaximal mixing". Our probe reproduces this inside S₅ exactly.
2. **Golden ratio from A₅**: Everett–Stuart 2009 (arXiv:0812.1057, PRD 79 085005); Ding–Everett–Stuart 2012 (arXiv:1110.1688): GR1 (cot θ₁₂ = φ) from A₅ with G_e = Z₅ and G_ν = K₄. A₅ is the minimal group for it. GR2 (cos θ₁₂ = φ/2) has no small group. Kajiyama–Raidal–Strumia 2007 (arXiv:0705.4559, PRD 76 117301; refs to verify) first proposed the golden-ratio solar angle. Our probe finds GR1 exactly in Λ²K⁵.
3. **Bring's curve is a modular curve**: Braden–Disney-Hogg (arXiv:2208.13692, Eur. J. Math. 2023, *already* `braden-disney-hogg-2022`): Bring = `H/(Γ₀(2) ∩ Γ(5))`, credited to Narasimhan 1978. Its period point is distinguished in X₀(5). This links Bring to level-5 modular flavour symmetry (Γ₅ ≅ A₅): Feruglio 2017 (arXiv:1706.08749, *already* `feruglio2017-modular-neutrinos`), Novichkov–Penedo–Petcov–Titov 2019 (JHEP 04 (2019) 174, *already* `novichkov-penedo-petcov-titov2019-modular-a5`), Ding–King–Liu 2019 (arXiv:1903.12588, "Neutrino mass and mixing with A₅ modular symmetry"; journal ref to verify).
4. **Charged-lepton corrections and the ½ sum rule**: Antusch–King 2005 (hep-ph/0508044, PLB 631 (2005) 42): θ₁₃ ≈ θ₁₂ᵉ/√2 (exactly θ₁₂ᵉ sin θ₂₃). The block's Item 3 is this. King 2005 (hep-ph/0506297, JHEP 0508:105); Masina 2006 (PLB 633:134).
5. **θ₁₃ = θ_C/√2**: King 2012, "Tri-bimaximal-Cabibbo mixing" (arXiv:1205.0506, Phys. Lett. B, doi:10.1016/j.physletb.2012.10.028; volume not verified). Same s₁₂ = 1/√3 and s₂₃ = 1/√2, with δ ≈ ±90° from TBM plus a Cabibbo-like charged-lepton correction. This is the block's arm C3 at φ_e = π/2.
6. **GJ Clebsch gives θ₁₂ᵉ ≈ θ_C/3, not 3θ_C**: Antusch–Maurer 2011 (arXiv:1107.3728, PRD 84 (2011) 117301): with GJ, θ₁₃ = θ_C/(3√2) ≈ 3°. Larger θ₁₃ needs Clebsch 9/2 or 6 (SU(5)). This contradicts calling C3 "reciprocal Georgi–Jarlskog".
7. **Sum rules**: Ballett–King–Luhn–Pascoli–Schmidt 2014 (arXiv:1410.7573, JHEP 12 (2014) 122): solar sum rules for TBM, BM and GR plus charged-lepton corrections, with cos δ predictions. These are the tests for A9.
8. **Classification**: Fonseca–Grimus 2014 (arXiv:1405.3678, JHEP 09 (2014) 033): all mixing matrices from finite residual symmetries. Only one column can be fixed by data (TM₁/TM₂-type). de Adelhart Toorop–Feruglio–Hagedorn 2011 (arXiv:1112.1340).
9. **A₄ origins**: Ma–Rajasekaran 2001 (hep-ph/0106291, PRD 64 113012); Altarelli–Feruglio 2005 (hep-ph/0504165, NPB 720:64) and 2006 (*already* `altarelli-feruglio2006`); Harrison–Perkins–Scott 2002 (*already* `harrison2002`).
10. **TM₁/TM₂**: Albright–Rodejohann 2009 (EPJC 62:599), already cited in the 12-16 audit text but not as a bib key.
11. **Seesaw and left–right scale**: Minkowski 1977 (*already*); Mohapatra–Senjanović 1980 (*already* `mohapatra-senjanovic1980`); Yanagida 1979, Gell-Mann–Ramond–Slansky 1979, Schechter–Valle 1980 (missing). In LR models M_R = f v_R has a free Yukawa f. The literature never claims M_R is fixed without a coupling choice, which matches our A3 result.
12. **Majorana vs CP/self-dual**: Kitaev 2006 App. E (*already* `kitaev2006`): self-dual anyons have θ = θ̄. Kauffman (arXiv:1301.6214, Majorana fermions and braid group representations) is background only. No prior art derives Dirac vs Majorana from framed-knot self-conjugacy. The corpus construction would be new, and it is not yet a derivation.

**PRIOR-ART table (entries the paper should add)**

| Proposed key | Reference | Covers | Where it belongs |
|---|---|---|---|
| `lam2008-horizontal-symmetry` | C.S. Lam, PRL 101 (2008) 121602, arXiv:0804.2622 | S₄ minimal for TBM; A₄ gives only trimaximal | `bring-a4-seesaw-pmns-weinberg-lock` Item 2; conjecture clause 2 |
| `everett-stuart2009-a5` | L.L. Everett, A.J. Stuart, PRD 79 (2009) 085005, arXiv:0812.1057 | A₅ → GR1 | comparison block (alternative pattern); intro |
| `kajiyama-raidal-strumia2007` | Y. Kajiyama, M. Raidal, A. Strumia, PRD 76 (2007) 117301, arXiv:0705.4559 | golden-ratio solar angle | same |
| `ding-everett-stuart2012` | G.-J. Ding, L.L. Everett, A.J. Stuart, NPB 857 (2012) 219, arXiv:1110.1688 | GR1 vs GR2 residual symmetries in A₅ | same |
| `antusch-king2005-charged-lepton` | S. Antusch, S.F. King, PLB 631 (2005) 42, hep-ph/0508044 | θ₁₃ = θ₁₂ᵉ s₂₃ (the block's Item 3) | theorem Item 3 (cite as known) |
| `king2012-tbc` | S.F. King, Phys. Lett. B (2012), doi:10.1016/j.physletb.2012.10.028, arXiv:1205.0506 (volume not verified) | s₁₃ = s_C/√2 (TBC) | conjecture clause 2, comparison arm C3 |
| `antusch-maurer2011` | S. Antusch, V. Maurer, PRD 84 (2011) 117301, arXiv:1107.3728 | GJ gives θ₁₂ᵉ = θ_C/3; Clebsch alternatives | comparison arm C2/C3 wording |
| `ballett-etal2014-sum-rules` | P. Ballett, S.F. King, C. Luhn, S. Pascoli, M.A. Schmidt, JHEP 12 (2014) 122, arXiv:1410.7573 | solar sum rules, cos δ | comparison; A9 |
| `fonseca-grimus2014` | R.M. Fonseca, W. Grimus, JHEP 09 (2014) 033, arXiv:1405.3678 | classification of residual-symmetry mixing | theorem Item 2 remark |
| `ma-rajasekaran2001` | E. Ma, G. Rajasekaran, PRD 64 (2001) 113012, hep-ph/0106291 | A₄ origin | Item 2 |
| `altarelli-feruglio2005` | G. Altarelli, F. Feruglio, NPB 720 (2005) 64, hep-ph/0504165 | A₄ TBM model | Item 2 |
| `albright-rodejohann2009` | C.H. Albright, W. Rodejohann, EPJC 62 (2009) 599 | TM₁/TM₂ | Item 4 (TM₂) |
| `ding-king-liu2019-modular-a5` | G.-J. Ding, S.F. King, X.-G. Liu, arXiv:1903.12588 (journal ref to verify) | modular A₅ neutrino models | A7 |
| `narasimhan1978-bring` | (Narasimhan 1978, as cited by Braden–Disney-Hogg; full ref to fetch) | Bring = H/(Γ₀(2)∩Γ(5)) | `brings-surface/` chapter |
| `yanagida1979`, `gellmann-ramond-slansky1979`, `schechter-valle1980` | standard type-I seesaw | seesaw clause 1 | conjecture clause 1 |

(Already present and correctly used: `minkowski1977`, `harrison2002`, `altarelli-feruglio2006`, `georgi-jarlskog1979`, `mohapatra-senjanovic1980`, `feruglio2017-modular-neutrinos`, `novichkov-penedo-petcov-titov2019-modular-a5`, `braden-disney-hogg-2022`, `kitaev2006`, `esteban-nufit2024`.)

## 5. Re-ranked attacks (after the literature)

1. **A7, modular A₅ at Bring's τ.** This is the only route found where Bring could *fix* the one parameter (τ) that the literature fits. Strong prior-art base, and Bring is literally a level-10 modular curve. Needs the period point at high precision and the Novichkov et al. weight-2 basis.
2. **A10, θ₁₂ᵉ from the lepton words.** Without it, clause 2 is TBC with a hand-picked Clebsch.
3. **A11, a ΔLk = 2 operator, or a no-go.** This decides Dirac vs Majorana inside the ruled framing model. A no-go would refute clause 1 as stated.
4. **A9, sum-rule Gröbner identities** for TBM, GR1 and A₅(Z₃,K₄) plus 1–2 corrections. Cheap, Lean-able, and gives the pattern-discriminating cos δ.
5. **A8, a geometric choice of residuals** from Bring's special points and real structure.
6. **A12, the seesaw scale.** Blocked until k is derived. Today it is a fit by ruling.

## 6. Results of the attacks run

**A1 (probe, preregistered; `computations/probes/pmns_bring_residual_symmetry/out.json`).** Exact over ℚ(√5): each trace tr(PQ) is simplified symbolically. (The first run identified the traces by an integer relation at 85 digits; the exact rerun of 2026-12-18 reproduces out.json entry for entry.) Subgroups with 3-dim irreps:
- A₄ (×5): degrees (1,1,1,3);
- S₄ (×5): (1,1,2,3,3);
- A₅ (×1): (1,3,3,4,5).

S₅ itself has none. Its degree arithmetic leaves (2,3,4,5,8) or (4,4,5,5,6). A 2-dim irrep of S₅ is impossible: it would be faithful, and S₅ is not a finite subgroup of GL₂(ℂ). Forced patterns, with ⟨G_e, G_ν⟩ = H required:

| H | W | (G_e, G_ν) | Pattern |
|---|---|---|---|
| A₄ | 3 ⊂ 4 ⊂ K⁵ | (Z₃, K₄ normal) | all-1/3 (θ₁₃ = 35°, excluded) |
| A₄ | same | (Z₃, Z₂) | **TM₂ only**: column (1/3,1/3,1/3), the rest free |
| S₄ | 3 or 3′ in K⁵ / K⁵⊗sgn | (Z₃, K₄ ∋ transpositions) | **TBM** |
| S₄ | same | (Z₄ or K₄, K₄) | BM |
| A₅ | 3, 3′ ⊂ Λ²K⁵ | (Z₅, K₄) | **GR1**: s₁₂² = (5−√5)/10 = 0.2764 |
| A₅ | same | (Z₃, K₄) | θ₁₃ = 0, s₁₂² = (3−√5)/6 = 0.1273 (or its complement) |
| A₅ | same | (K₄, K₄) | entries {1/4, (3±√5)/8}, θ₁₃ large, excluded |

Plus the single-column (G_ν = Z₂) variants listed in `out.json`. The A₅ 3 has multiplicity 0 in the standard 4 (and hence in H⁰(K) and H¹(Bring) restricted to A₅). The golden-ratio 3 sits only in the **10** = Λ²K⁵. **Reading:** Bring permits TBM (through S₄), BM, GR1 and others. It selects none of them. The "A₄" in the block cannot give TBM.

**A2 (Lean).** `magic_democratic_eigen`: magic means (1,1,1) is an eigenvector (TM₂). `magic_mu_tau_eigen_iff`: (0,1,−1) is an eigenvector ⟺ b = c. `magic_not_mu_tau_witness`: [[0,1,2],[1,2,0],[2,0,1]] is magic but not μ–τ symmetric.

**A3 (Lean).** `seesaw_rescaling`, `seesaw_ratio_free_of_MR`, `exponent_selection_brackets` (ring, with the Archimedean step as a named hypothesis), `exponent_selection_brackets_archimedean`. Comparison step, labelled and outside any proof: at r = q₀² − 1 = 0.23205, consecutive k move m_ν by ×4.31. The corpus also lets k skip by 2 (k ∈ {12, 14}), which moves it by ×18.6. With the binary √q₀ framing (×q₀² = 1.232 on Δm²) and the m_D carrier choice (m_τ, not m_t), the 1.6 % agreement of Δm²₃₁ sits well inside what the menu can reach.

**A4 (Lean).** `cp_framing_fixed_iff`, `majorana_bilinear_framing`, `neutrino_framing_one_not_self_conjugate`. Conclusion: under the rulings, ν is not self-conjugate. A Majorana mass is consistent only with a named framing-number-violating condensate. Clause 1 asserts that condensate, and it is not derived. The bean `qou-qydm` roast (iii) trap, "Dirac vs Majorana asserted", applies.

**A5 (Lean).** `octant_deficit_eq`, `lower_octant_strict`: clause 2 forces sin²θ₂₃ < ½. Comparison step, labelled: at s₁₃² = 0.022 this gives sin²θ₂₃ = 0.4888, against the PDG value 0.546 ± 0.021 the corpus uses (−2.7σ). NuFIT octant preferences are themselves unsettled; check the current NuFIT 6.0 NO value before quoting.

**A6 (audit).** Hidden choices in the headline numbers:
- k = 14 (fit by ruling);
- √q₀ framing on m_D;
- m_D,3 = m_τ;
- m₂/m₃ = 4h₀²;
- θ₁₂ᵉ arm C3, out of four;
- φ_e = π/2 vs 2π/5;
- a 1–2 vs 1–3 charged-lepton rotation (octant).

That makes 7 choices, each with ≥ 2 options. The block's sentence "`selected = none`" is accurate for the witness but not for the prose, which headlines one arm per choice.

**Lean file:** `folio/quantum-observable-universe/lean/QOU/StandardModel/BringA4SeesawPMNSAudit.lean`. Compiled with lean-direct (v4.24.0, restored Mathlib). `#print axioms` on all 10 theorems gives a subset of {propext, Classical.choice, Quot.sound}. It imports only `Mathlib.Tactic` and has no ℝ (the Archimedean lemma is over an Archimedean ordered commutative ring with a unit pair r·s = 1, no `[Field]`, no `classical`, and `no_framing_projector` takes an additive, scalar-commuting map instead of a `LinearMap`; restated 2026-12-18 to clear the base-ring, local-classical and pre-transcription ratchets).

## 7. Step 5: is there a framing-changing ΔLk = 2 operator? (owner card 2026-12-18, "Try derivation or no-go first")

**Outcome: there is no no-go. A ΔLk = 2 operator exists and is canonical. It does not, by itself, give a Majorana mass scale or force Majorana over Dirac.** Lean: `BringA4SeesawPMNSAudit.lean` §6. All six theorems use axioms ⊆ {propext, Classical.choice, Quot.sound}. The setting is ring-first, over `CommRing R` with `q·qi = 1`. No measured value is used.

The answer depends on which algebra carries the neutrino word ν = σ₁ ∈ B₂.

1. **Braid group algebra ℤ[B₂] ≅ ℤ[g, g⁻¹].** The writhe B₂ → ℤ is a group homomorphism, so framing is an exact ℤ-grading. Every ΔLk = 2 operator is multiplication by g^{±2} times a degree-0 element. The canonical one is the full twist Δ² = σ₁², which is central and is the ribbon twist squared. It exists. But a framing-graded observable never pairs ν with ν (only ν̄ν), so this layer reads as **Dirac** (framing number conserved). Standard (Kassel–Turaev, *Braid Groups*, §1.1).
2. **Hecke quotient H₂ = R[g]/(g² − hg − 1), h = q − q⁻¹.** This is the algebra in which the corpus's masses and Markov traces are computed (def:mass-identity, `NeutrinoUnknotSweedlerLift`).
   - `hecke2_inverse_unique`: σ₁⁻¹ = σ₁ − h·1. So **ν̄ = ν − h·(empty word)**: the antineutrino is the neutrino minus h times the framing-0, CP-self-conjugate word.
   - `no_framing_projector`: no R-linear map kills framings 0 and +1 while fixing framing −1. Framing is **not** a grading of H₂, so the Hecke relation itself violates framing number.
   - `full_twist_maps_nu_to_nubar`: Δ² · ν̄ = ν.
   - `majorana_pairing_trace` and `majorana_pairing_trace_pos`: with the corpus Markov trace (τ(1) = 1, τ(g) = z, z(q² + 1) = q³), the ΔLk = 2 pairing satisfies **(q² + 1)·τ(σ₁σ₁) = q⁴ + 1 ≠ 0**. The Dirac pairing is τ(σ₁⁻¹σ₁) = 1. The ratio, τ(νν)/τ(ν̄ν) = (q⁴ + 1)/(q² + 1), is a pure framing (twist) factor and is never zero.
   - `classical_limit_self_conjugate`: at h = 0 (q = 1), ν̄ = ν.
3. **Reading.** At the Hecke layer there is no selection rule against a ΔLk = 2 (Majorana-type) pairing. The skein relation itself mixes framing ±1 with framing 0, and the twist that relates ν and ν̄ is central and canonical. So clause 1's Majorana premise is **not refuted**. The B−L condensate of clause 1 can be identified with the full twist Δ² as an operator. What stays open:
   - which layer is physical (braid group algebra, framing conserved, Dirac; or the Hecke quotient, Majorana allowed);
   - any scale for M_R. The pairing ratio is O(1) in q, so it does not produce the seesaw hierarchy. The seesaw scale stays the fitted k = 14 (ruling 2026-12-15).
   - Tier: items 1–2 are standard Hecke-algebra facts. Identifying ν̄ − ν = −h·1 as the Dirac/Majorana splitting is framework.
4. **Suggested next steps** (not done; each needs Carl):
   - (i) Name the "physical layer" choice: the Hecke quotient, which permits Majorana, or the free braid algebra, which is Dirac.
   - (ii) If Hecke, record clause 1's condensate as "the Δ² framing-change pairing", with the scale still a named premise.
   - (iii) Check that the def:mass-identity writhe normalisation q^{−2w} is exactly the removal of this twist. It would make ν and ν̄ equal in mass (both 1/[2] in `stabilized_unknot_dirac_vs_majorana`), which is consistent with Majorana.

### Decision for Carl after step 5
- Which algebra carries lepton number for the neutrino: ℤ[B₂] (framing conserved; Dirac; clause 1's Majorana M_R retired) or the Hecke quotient H₂ (framing not a grading; Majorana pairing (q⁴ + 1)/(q² + 1) ≠ 0 permitted; clause 1 kept with the scale as a named premise)?

## Decisions only Carl can make

1. **Relabel clause 2's "A₄" to S₄?** TBM needs S₄ (Lam 2008; probe A1). Or restate the clause as TM₂ (what A₄ actually forces), or switch the pattern to A₅ GR1, which lives in the corpus's own **10**. Choosing among TBM, GR1 and TM₂ *by data* would be fitting. Choosing by a structural principle (A7/A8) is not.
2. **Dirac or Majorana.** Under your 2026-12-07 framing rulings the neutrino is not self-conjugate. Do you want (i) clause 1 kept with a named ΔLk = 2 condensate premise, (ii) attack A11 for a derivation or no-go first, or (iii) the Dirac reading, which retires clause 1's Majorana M_R?
3. **Arm C3 and the "reciprocal GJ" wording.** It is King's TBC (θ₁₂ᵉ ≈ θ_C), not Georgi–Jarlskog (θ_C/3). Demote C3 from the headline to one arm among four, and cite King 2012 and Antusch–Maurer 2011?
4. **Approve A7** (modular A₅ at Bring's modulus) as the next front for this conditional?
5. **A math PR** for the new audit Lean file plus the bibliography additions above (offer on a card; nothing opened).

## 8. Step 6: the M_R-scale premise after the Hecke ruling (owner card 2026-12-18 18:36Z, "Hecke H2, keep Majorana")

**What changed in the paper.** Clause 1 of `ident:bring-a4-seesaw-pmns-weinberg-lock` now says: lepton number is read in H₂, not ℤ[B₂]; the B−L condensate is the full twist Δ² = σ₁² (it carries ν̄ to ν; traced pairing (q²+1)τ(σ₁σ₁) = q⁴+1, against τ(σ₁⁻¹σ₁) = 1); the scale of M_R is the named premise `conj:majorana-condensate-scale` (bean `qou-mrsc`, Lean class `MajoranaCondensateScalePremise`, no instance). "Without independent scale tuning" is withdrawn. The comparison remark labels k = 14 as a fit. Old wording: fsh-guts `retired-wording/2026-12-18-pmns-clause1-hecke-majorana/`.

**Literature first** (WebSearch 2026-12-18).
- Full twist on Hecke irreducibles: Elias–Hogancamp, *Categorical diagonalization of full twists*, arXiv:1801.00191. FT_n is central and acts on S^λ by v^{2x(λ)}, x(λ) the total content (journal not verified). The corpus already proves the categorical form, `prop:full-twist-twists`.
- Hecke/Temperley–Lieb seesaw readings: Arrieta-Diaz, arXiv:2609.31406 (2026 preprint), with heavy Majorana masses from an A₂ Iwahori–Hecke/TL mass operator plus type-I seesaw. The absolute heavy scale M₀ is a Dirac-Yukawa normalisation choice, and the light scale is calibrated to the two splittings. It is prior art for exactly our situation: the scale is not derived there either.
- Braids and Majorana: Kauffman–Lomonaco, arXiv:1710.04650 (Majorana *operators* give braid representations; no mass scale). Bilson-Thompson, hep-ph/0503213 (`bilson-thompson2005`): neutrinos are untwisted helon triples, lepton number is braid counting, and there is no Majorana or seesaw discussion.
- Weinberg operator in braid or skein language: no prior art found. The standard tree-level realisations (type I/II/III) all carry a free heavy scale.

**Attempted derivation, and the no-go** (Lean `QOU/StandardModel/MajoranaCondensateScale.lean`; axioms ⊆ {propext, Quot.sound}; no sorry; ring-first; no measured values).

| Theorem | Content |
|---|---|
| `full_twist_coords` | Δ² = g² = 1 + h g in H₂ |
| `full_twist_eigen_plus`, `full_twist_eigen_minus` | Δ² acts by q² on g + q⁻¹ and by q⁻² on g − q |
| `full_twist_pow_eigen_plus`, `full_twist_pow_eigen_minus` | Δ^{2m} acts by q^{±2m} |
| `twist_eigen_majorana_no_hierarchy` | if M_R = (twist eigenvalue)·m_D, the seesaw gives q^{±2} m_ν = m_D: no hierarchy from the twist |
| `seesaw_scale_exponent_free` | for units q²−1 and M_Z, every k solves the premise plus the cleared seesaw, so no ring identity selects k |
| `seesaw_under_scale_premise` | under the premise, M_Z m_ν = m_D² (q²−1)^k |
| `rank_two_trace_parameter` | the corpus z(q²+1) = q³ is the rank-two (TL/Jones) trace: [2]² z = q[3] − q⁻¹ |
| `rank_two_pairing_decomposition` | [2]² τ(Δ²) = [3]q² + q⁻² (quantum-dimension average of the twist eigenvalues) |

**Outcome: a sharp no-go relative to H₂, not an absolute one.**
- In H₂ the condensate's only intrinsic numbers are its eigenvalues q^{±2} and the pairing (q⁴+1)/(q²+1). Both are O(1), so the twist cannot generate the seesaw hierarchy.
- Nothing in the ring, the trace or the seesaw relation picks the exponent k.
- A derivation needs extra structure that fixes k. Candidates:
  - (i) the strand count of a ruled condensate word in B_n, since the full twist acts on two-row S^λ by q^{2c(λ)};
  - (ii) the two-stage Weinberg threshold (`ident:two-stage-weinberg-chiral-threshold-rg`), with k fixed before any comparison.
- Labelled comparison, outside any proof: at q₀ ≈ 1.1097, (q₀²−1)^{−14} ≈ 7.9·10⁸ = q₀^{196.8}. The single-row full-twist exponent is n(n−1), and 196.8 sits between 14·13 = 182 and 15·14 = 210, so no strand count reproduces the fitted k = 14 through route (i).

**Fibre rank 2** (coordinator relay of the owner ruling 2026-12-18 18:47Z: sixth, observability axiom ⇔ fibre rank n = 2; to be cited once on main). For two strands H₂ ≅ TL₂ already, so rank 2 imposes no new relation on H₂. It does fix the trace: the corpus Markov trace parameter is exactly the rank-two Jones/TL trace (`rank_two_trace_parameter`). The pairing value (q⁴+1)/(q²+1) = ([3]q² + q⁻²)/[2]² is therefore forced, with no normalisation freedom left. Rank 2 adds nothing that fixes k: `seesaw_scale_exponent_free` holds for every q. On m strands, rank 2 restricts the full-twist eigenvalues to two-row λ, with |c(λ)| ≤ m(m−1)/2, which is still unbounded in m. So the premise stays open.

**Decision for Carl after step 6.** Should the next front for the premise be (i) the strand count of a ruled condensate word (B−L = 2 as a word in B_n), or (ii) fixing k from the two-stage Weinberg threshold before comparison, or should the premise stay as it is? Recommendation: (ii). The threshold structure already exists in the corpus. Route (i) is ruled out at k = 14 by the comparison above.

## 9. Step 7: fix k from the two-stage Weinberg threshold (front (ii)), PREREGISTRATION

Written 2026-12-18 before any computation or Lean for this step. Front (ii) is the recommended option, taken under Carl's standing "take the recommended option" rule as relayed by the coordinator. Card `cmsg_01CLiYvjTLE97k3bqmy2GDQMLnG8Q3gEsaTuTGp9ER2uuC` is still open; if Carl taps otherwise, his tap overrides this step.

**Target.** Derive the exponent k ∈ ℕ in the premise M_R·(q²−1)^k = M_Z (`conj:majorana-condensate-scale`) from the two-stage threshold matching of `thm:two-stage-weinberg-chiral-threshold-rg` / `ident:two-stage-weinberg-chiral-threshold-rg`. The derivation may use only ring data and corpus-derived inputs, with k fixed before any comparison with data.

**Setting (from the corpus, unchanged).** u_i = u_U + B_i^LR t_UV + B_i^SM t_IR for i = 1, 2, 3, with the thirty-fold cleared slopes of the theorem's Item 2, B_3^LR = B_3^SM = 40N_g − 330 (the LR scalars Φ, χ, Δ are colour singlets), and t_IR the IR log interval from M_R to M_Z. The premise gives t_IR = k·ℓ, where ℓ is the log of 1/(q²−1) in the same normalisation. That conversion is an archimedean step, and it is stated only as that identification, never used inside a ring proof.

**Method.**
1. Eliminate u_U. Write the matching as a linear system in (t_UV, t_IR) whose left-hand side is two IR coupling differences Δ₁₂ = u₁ − u₂ and Δ₂₃ = u₂ − u₃.
2. Solve it by Cramer's rule over a commutative ring, with the determinant D(N_Φ, N_χ, N_Δ, N_H) as an explicit integer polynomial.
3. Then decide:
   - (a) whether t_IR is fixed by ring data alone;
   - (b) if not, which inputs fix it, and whether each input is corpus-derived, measured, or an output that already used k (circular);
   - (c) whether the scalar content (N_Φ, N_χ, N_Δ, N_H) is ruled;
   - (d) whether anything forces t_IR/ℓ ∈ ℕ.

**Decision rule** (fixed now).
- **Derived:** t_IR is fixed by ring data and corpus-derived, non-circular inputs, and an exact relation gives k ∈ ℕ.
- **Conditional:** t_IR is fixed only given named inputs that are not derived. These are listed as premises, and no k is computed from data.
- **No-go:** the threshold structure leaves t_IR free given ring data.

**Not done in this step.** No k is computed from measured couplings. That would be a fit, and it is excluded by the calibration-and-fitting rule. No conjecture statement, master parameter or production wiring is changed. If the result would require any of these, the step stops and reports for a card.

### 9.1 Results (after the preregistration above)

Lean: `folio/quantum-observable-universe/lean/QOU/StandardModel/MajoranaScaleThresholdMatching.lean`. It imports `TwoStageWeinbergThresholdRG` and `MajoranaCondensateScale`, works over `CommRing R` with no `sorry`, no `[Field]`, no `classical` and no `Matrix`/`LinearMap`, and uses no measured values. `#print axioms` gives a subset of {propext, Classical.choice, Quot.sound}.

| Theorem | Content |
|---|---|
| `threshold_coupling_differences` | Δ₁₂ = a·t_UV + b·t_IR and Δ₂₃ = c·t_UV + d·t_IR, with a = 88 − 4N_Φ + 4N_χ + 28N_Δ, b = 220 − 2N_H, c = 110 + 10N_Φ + 5N_χ + 20N_Δ, d = 110 + 5N_H. Both u_U and N_g cancel. |
| `threshold_cramer` | D·t_IR = aΔ₂₃ − cΔ₁₂ and D·t_UV = dΔ₁₂ − bΔ₂₃ |
| `threshold_determinant_eq` | D = 30(6N_ΔN_H − 44N_Δ + N_HN_χ + 22N_H − 88N_Φ − 22N_χ − 484) |
| `threshold_tIR_unique` | if D is regular, the content together with (Δ₁₂, Δ₂₃) determines t_IR and t_UV |
| `threshold_tIR_realised` | every t_IR = k·ℓ, for every k, is realised by the IR differences it generates |

**Outcome against the decision rule: conditional, with a no-go from ring data alone.** Steps (a) to (d):
- **(a) Ring data alone.** The threshold structure does not fix t_IR (`threshold_tIR_realised`).
- **(b) What does fix it.** t_IR is fixed exactly by two IR coupling differences once the content is given (`threshold_tIR_unique`, valid wherever D ≠ 0; D = −13860 at N_H = 1 with no LR scalars, and −16800 at (N_Φ, N_χ, N_Δ, N_H) = (1, 0, 1, 2), but D vanishes on a quadric in the content, for example at N_H = 22 with no LR scalars). The two differences need three IR couplings. None of the three is a corpus-derived, non-circular input:
  - α_s(M_Z) is not derived (`prose:sm-params-strong-coupling`).
  - α_em is a conjecture (`conj:alpha-em-two-loop-bloch-schwinger`) at low energy, not at M_Z.
  - The corpus value of sin²θ_W(M_Z) is an *output* of the two-stage comparison that already used M_R^{(k=14)} as input, so using it would be circular.
  - Taking the measured couplings would make k a fit, which is excluded and was not computed.
- **(c) Scalar content.** (N_Φ, N_χ, N_Δ, N_H) is not ruled: the two-stage block records `selected = none`.
- **(d) Integrality.** Nothing forces t_IR/ℓ ∈ ℕ, so k ∈ ℕ is an extra condition the matching does not supply.

**What would turn this into a derivation:**
1. Two IR coupling differences derived in the corpus at M_Z: α_s and either α_em or sin²θ_W, independently of k.
2. A ruled LR scalar content.
3. A reason for integrality, such as an exact relation between the log interval and the r-adic scale of the premise.

No conjecture statement, master parameter or production value was changed, and nothing here requires such a change.

## 10. Step iii: the writhe factor and the full twist (2026-12-19, bean `qou-mrsc`)

Question: is the `def:mass-identity` writhe factor `q^{-2w}` exactly the removal of the condensate `Δ² = σ₁²`?

Answer: on the neutrino pair, yes; as an operator on `H₂`, no. Lean, §4 of `QOU/StandardModel/MajoranaCondensateScale.lean`, sorry-free, ring-first:

- `antineutrino_eq_twist_inv_neutrino`: `ν̄ = g⁻¹ = Δ⁻²·g`. The two words differ by exactly the condensate.
- `neutrino_trace_twist_ratio`: `τ(g) = q⁴ τ(g⁻¹)`. The writhe factor (`q⁻²` and `q⁺²`) removes that ratio.
- `neutrino_mass_one`, `antineutrino_mass_one`: both words have mass `1` under `def:mass-identity`. The `1/[2]` of `stabilized_unknot_dirac_vs_majorana` is the same statement before the division by the vacuum loop `[2]`. Equal masses are consistent with Majorana.
- `twist_trace_defect`: `(q²+1)(τ(Δ²x) − q⁴τ(x)) = (1 − q⁶)(x₁ + h x₂)` for every `x ∈ H₂`.
- `twist_trace_defect_zero_iff`: when `q²+1` and `1−q⁶` are units, the scalar removal is exact only on the line of `g⁻¹`.
- `full_twist_not_scalar`: `Δ²` is not a scalar when `h ≠ 0`.

So `q^{-2w}` removes the twist on the stabilised-unknot carrier and nowhere else. For example it does not identify the Hopf closure `Δ²` with the unlink closure `1`; those masses differ by `(1 − q⁶)/(q²+1)` times the vacuum factor. This is a scope-(a) result: it says what the writhe factor does, and it does not fix the scale `M_R` or the exponent `k`, which stay the named premise `MajoranaCondensateScalePremise` (no instance). Literature: Elias–Hogancamp arXiv:1801.00191 (the full twist acts on `S^λ` by `q^{2·content}`, which is why it is not a scalar for `n ≥ 2`).
