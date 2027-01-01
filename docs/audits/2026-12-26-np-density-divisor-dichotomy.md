# The neutron–proton divisor: a derived count and a density reading give no split (2026-12-26)

Bean qou-v3oz. Thread "Derive the 12 in the proton mass formula". Docs only: nothing is wired, no scored row moves. Owner card 2026-12-26 12:39:04Z: "Keep the mixed cell, named". No measured value is used.

## Setting
`def:sector-labelled-mass` and the R2 cell: on each nucleon weight space W_μ (rank 3, μ = ±1 for p, n), the cell is

  Ω(P_μ V³) / (d_μ/[2]³) = q^μ · t/3,   with Ω(P_μ V³) = q^μ t/[2]³ and t = Tr_{W_μ}(V³) = P/q⁶, the same on both weight spaces (`normalised_split_V3_eq_zero`).

The owner's 2026-12-18 instruction was to keep K as a density and to derive the count.

## Claim 1: the count 3 is forced
Let R be a commutative ring and A = End_R(R^d). Every R-linear f : A → R with f(xy) = f(yx) is c·Tr. *Proof.* With matrix units, e_ij = e_i1 e_1j and e_1j e_i1 = δ_ij e_11, so f(e_ij) = δ_ij f(e_11). Hence f = f(e_11)·Tr. If f(1) = 1, then d·f(e_11) = 1, so the normalised trace is Tr/d when d is invertible. On W_μ, d = rank W_μ = 3. So the per-state divisor is the classical count 3, not a quantum dimension.

## Claim 2: with K as a density, the split vanishes
K acts on W_μ as the scalar q^μ. A density reading normalises the state ρ_μ = K|_{W_μ}/Tr(K|_{W_μ}) = 1/3 · id. Then ⟨V³⟩_μ = Tr(ρ_μ V³) = t/3 for both μ, so m_n − m_p = 0. By Claim 1 this holds for every normalised trace on End(W_μ), not only for Tr. This is the same as the K-density no-go found on 2026-12-18 (Θ commutes with the B₃ image), now in its simplest form.

## Consequence
The scored −1.33 % cell q^μ·t/3 keeps K's eigenvalue in the numerator and the plain count in the denominator. It is neither the density reading (split 0) nor the full K-observable reading (Markov backup ×3q³/[2]³, which re-pins q₀). So the R2 cell rests on a mixed normalisation, and it is not derived from "K as density" plus "derive the count". Which of the three options holds (name the mixed cell as a choice; strict density with no derived split; a source outside the trace structure) is the owner's choice.

## Bounds this sits inside
`2026-12-23-np-trace-reading-bound` (best trace mixture −1.14 %), `2026-12-23-np-second-order-classification` (m is independent of every listed condition; m_eff is not an integer, `NPSecondOrderObstructions`).

## Literature
Uniqueness of the trace on a full matrix algebra is standard (e.g. Lam, *A First Course in Noncommutative Rings*, the trace on M_n). Klein-Kreisler and Ruiz-Altaba (hep-ph/9612303): with U_q(sl₂) isospin and an additive mass operator, q drops out of the nucleon masses. This agrees with Claim 2.
