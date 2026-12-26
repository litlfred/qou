# Strong-CP claims on main: audit against the texture and framing lemmas (2026-12-25)

Scope: the prose and Lean docstrings on `main` (740ad4ab5e) that say why θ̄_tree = 0. Each claim is checked against the lemmas in
`QOU/StandardModel/StrongCPTextureAndRadiativeShape.lean` (PR #19366). This audit only reports findings and proposes fixes.
Every change to paper prose or to a block statement needs the owner's card. Nothing here edits the paper.

Owner rules applied: no empirical values in formal proofs; never choose between alternatives by their miss.

## Findings

### F1. "z₁₃ = 0 is essential/necessary" is false as stated

Sites:
- `appendix-standard-model/nearest-neighbor-complex-cayley-su3-comparison.md`, item 1 ("Why sequential Bring-handle topology ($z_{13}=0$) is essential").
- `lean/QOU/StandardModel/F9FinalRibbonBitAndStrongCPProtectionBridge.lean`, header item "Tridiagonal Necessity & Sufficiency" (from #19221).
- `docs/audits/2026-12-24-wave20-strong-cp-eta-prime-chiral-anomaly.md` §1.1 ("sharp iff obstruction ... $k_{13} \neq 0$", from #18962).

What is proved: Im det(I + K) = 2Φ with Φ = Im(z₁₂ z₂₃ z̄₁₃) (`skewGen3_det_im_eq_two_flux`), and over an ordered ring Im det = 0 iff Φ = 0 (`skewGen3_det_im_eq_zero_iff_flux`). So z₁₃ = 0 is sufficient, not necessary. `skewGen3_flux_zero_with_z13_ne_zero` gives an explicit z₁₃ ≠ 0 with Φ = 0. Φ is also invariant under diagonal rephasing (`triangleFlux_rephase`), so "z₁₃ = 0" is not even a rephasing-invariant condition, while "Φ = 0" is.

The Lean theorems in #19221 are correct: they prove "z₁₃ = 0 ⇒ Φ = 0" and "Φ ≠ 0 ⇒ leak". Only the word "Necessity" and the "iff in k₁₃" wording overstate them.

Proposed fix: replace "z₁₃ = 0" by "Φ = 0" as the condition, and call z₁₃ = 0 one sufficient frame for it.

### F2. Selection of z₁₃ = 0 by the neutron-EDM bound

Site: comparison block, item 1. It argues that a nonzero z₁₃ "violates $|\bar\theta| < 10^{-10}$ by more than three orders of magnitude", so z₁₃ = 0 is essential.

This chooses a structural hypothesis by its miss against a measured bound. `intro-named-choices.md` (line 110) says measured bounds enter only at comparison points. The comparison can report the leak size, but the choice of frame cannot rest on it.

Proposed fix: state z₁₃ = 0 (better, Φ = 0) as the named hypothesis of `ident:strong-cp-nearest-neighbor-su3-coupling`. Keep the 2 × 10⁻⁷ rad leak as a comparison-section remark, not as a reason.

### F3. Frame alignment is equivalent to θ̄_tree = 0 (circularity)

Sites: `strong-cp-nearest-neighbor-su3-coupling.md` (the ident block) and the "protection" wording in #18962/#19221.

What is proved: for M = U_L D U_R† with D positive diagonal, det M is real positive iff det U_L · conj(det U_R) is (`biunitary_det_pos_iff`), and an axial rotation moves arg det freely (`axial_scalar_rotation`). Requiring SU(3) (not U(3)) frames is therefore the same statement as arg det(M_u M_d) = 0. It is not a mechanism that protects θ̄; it restates it in a frame.

Proposed fix: describe the texture as "θ̄_tree = 0 written in an SU(3) frame". Keep frame alignment as the named hypothesis. Its physics prior art is the NNI basis (Branco–Lavoura–Mota 1989) and Nelson–Barr (Nelson 1984, Barr 1984). These are in `references.bib` since #15458 but are not cited in these blocks.

### F4. "θ = −θ ⇒ θ = 0" misses θ = π

Sites: #19221 Theorem 4 item 1 (`hodd : theta_qcd = -theta_qcd`, closed by `linarith`), and the comparison block item 2.

In Lean θ is an element of an ordered ring, so the step is valid. But the physical θ is an angle, and θ ≡ −θ (mod 2π) allows θ = π. `framing_eq_one_or_neg_one_of_transparent` shows the framing twist is ±1, i.e. θ ∈ {0, π}. `framing_sign_consistent` and `duality_forces_cube` show that both signs satisfy every ribbon relation. Only N34 (Λ³W ≅ 𝟙) fixes ε = +1, as `MesonSingletTwistForced` also uses.

The comparison block item 2 says positivity of det(M_u M_d) rules out θ = π. That removes π from arg det, not from θ_QCD. #15655/#15891 give det M_u det M_d ≥ 0. Neither addresses the sign of the colour twist.

Proposed fix: name N34 as the input that removes θ_QCD = π. Keep "N32-odd ⇒ 2θ = 0" stated over the angle group, with the two solutions.

### F5. Citation of Vafa–Witten for θ̄_tree = 0

Sites: ident block and comparison item 2 cite `[@vafa-witten1984]` for θ̄_tree = 0 and for ruling out θ = π.

Vafa–Witten (1984) shows that parity is not spontaneously broken in vector-like theories at θ = 0. It does not give θ̄ = 0, and it does not exclude θ = π as a value of the Lagrangian parameter.

Proposed fix: cite Nelson 1984 / Barr 1984 for "a real mass determinant from a symmetry plus a texture", and keep Vafa–Witten only for the parity statement, if it is used at all.

### F6. Radiative shift: J·G form is proved, the size is a field

Site: ident block ("$|\delta\bar\theta_{\mathrm{loop}}| \le \kappa |J_{\mathrm{CP}}|$").

`oneLoop_det_linear_term`, `conj_tr3_of_hermitian`, `tr3_comm_cube` and `det3_comm_swap`, together with Teranishi (1986), give δθ̄ = J·G with G CP-even. The block already says κ is a parameter and not derived, which matches. No change needed beyond citing Teranishi 1986 and Khriplovich–Vainshtein for the order of the first nonzero term.

## Summary

| # | Site | Kind | Needs owner card |
|---|---|---|---|
| F1 | comparison item 1; #19221 header; Wave 20 audit | overstatement (sufficient vs necessary) | prose: yes; Lean docstring: chore |
| F2 | comparison item 1 | choice by miss against a measured bound | yes |
| F3 | ident block; #18962/#19221 wording | circular "protection" | yes |
| F4 | #19221 Thm 4; comparison item 2 | θ = π not excluded without N34 | yes |
| F5 | ident block; comparison item 2 | citation does not support claim | yes |
| F6 | ident block | consistent; add citations | yes (citations in prose) |
