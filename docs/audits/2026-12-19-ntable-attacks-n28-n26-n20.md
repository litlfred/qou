# N-table attacks, 2026-12-19: N28 real form, N26 γ₂P₃, N20 exterior side, N12 bar parity, N44 link-locality

Owner card tap 2026-12-19 00:05Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM1BHLi7MrcWDKz8Ja1QFxoS), verbatim "Lean PR, reword N28 N26 N20" on "Put the five attack results into a PR?". Count unchanged (14).

Five Lean files in `QOU/PreTranscription/`, all ring-first, no `sorry`, `#print axioms` = propext, Classical.choice, Quot.sound.

| row | result | Lean | row change |
|---|---|---|---|
| N28 | reduced: the real form follows from the compact form O(SU_q(2)) | `T2CentralMetricRealForm` | real form removed from the choice; "null-fibre" wording fixed |
| N26 | partly structural: μ̄(123) via F₂ → Heis(ℤ), length ≥ 6 | `T2BorromeanHeisenbergMilnor` | one inserted sentence |
| N20 | reformulation, same count | `T2SlotExteriorKoszul` | exterior (Koszul) form stated |
| N12 | negative | `T2N12BarParitySpin` | none |
| N44 | negative | `T2N44LinkLocalCandidates` | none |

## N28: real form

- For real q, Γ_1(u) is a ∗-calculus for O(SU_q(2)) with η_ij^∗ = −η_ji (Heckenberger–Schmüdgen q-alg/9512001 §6; Schmüdgen math/0105251).
- The bimodule central metric (β = −q⁴α) has Hermitian Gram matrix diag(αq⁶(q²+1), −αq²(q²+1), −αq⁴, −αq²): signature (1,3), θ timelike, for every q > 0 (`gram_compact`, `compact_lorentzian_theta_timelike`). On SU_q(1,1) it is Lorentzian with θ spacelike (`split_lorentzian_theta_spacelike`).
- The compact form is hypothesis (2) of `thm:su2-emergence`, not part of condition 3 of the definition. So the real form leaves N28 but rests on that hypothesis.
- Not read, from memory only: Woronowicz 1989 criterion κ(R)^∗ ⊂ R (checked numerically through degree 4, sibling script). Whether (2,2) needs |q| = 1 is unverified.
- The old N28 text called θ a "Reeb null-fibre direction". In the η normalisation θ is timelike; "null" is dropped.

## N26: γ₂P₃ and the Heisenberg group

- F₂ → Heis(ℤ), [a,b] ↦ (0,0,1); zero abelianisation lands in the centre.
- A state machine on B₃ words, well defined on B₃, gives a homomorphism P₃ → Heis(ℤ); Δ² ↦ 1.
- z ∈ 4ℤ on pure words and μ̄ = z/4 is a homomorphism on zero-linking words; the four chiral cubes give ∓1 and the 12 relator rotations 0.
- `braid_length_ge_six`: any word for a braid with zero linking and μ̄ ≠ 0 has length ≥ 6 (parity plus kernel `decide` over 1,365 words of length ≤ 5).
- Still needs the census: the list of length-6 words. rank γ₂F₂/γ₃F₂ = 1 is Witt's formula, quoted, not formalised; the overall sign of z/4 vs μ̄(123) is not checked.

## N20: exterior side

- The slot level factor 1 + xw is the graded character of Λ(ψ), ψ² = 0, the Koszul dual of the Sym level (`koszul_level`, `koszul_slot`).
- Within the corpus's two statistics (Sym and Λ), totality ⇔ reading on Λ. Outside them it is weaker: truncated (Gentile) levels also pass totality (`coeff_hTrunc_of_le`).
- Correction: the cleared partial sums are subtraction-free in q, q⁻¹ and q − 1, not in ℕ[q^{±1}] (`clearedSlotEuler_pos`).
- Still chosen: Λ rather than Sym (one bit), and totality in q > 1.

## N12: bar parity (negative)

- Both channel projectors are bar-fixed (`channels_bar_fixed`), and the 2P_n mass map is wholly bar-even, so parity cannot tell scalar from vector. On σ^{2n} the bar-odd half is h·W_n(δ)·(2σ − h) (`even_carrier_bar_odd_part`). The split is the same on T(2,6) and T(2,8).

## N44: link-locality (negative)

- Ribbon twist fixes only the total; Voronoi dual faces are rhombi; Ã₃ puts tets and octs at inequivalent nodes; graph metric equality is the hypothesis itself.
- `half_twist_split_forced`: whole half-twists per cell with strict lowering force the equal split. Equal split ⇔ metric-blind share ⇔ that condition, each a hypothesis.
- Flag: `tfcg_gluing_and_link_locality_bridge` builds `EdgeLinkLocal` only from factors already assumed equal; it is not a discharge.

Files and sibling READMEs: /mnt/project-files/ntable-attacks-2026-12-18/.
