# G5: what can force the s-wave exchange sign

**Date:** 2026-12-04 · **Issue:** #11216 · **Preregistration:** [`preregistration.md`](../../computations/probes/g5_exchange_sign_tensor/preregistration.md), committed alone first (`de7ec3ef4`).
**Lean:** `QOU/Nuclear/ExchangeSignFromTensor.lean` (generic ordered field; no measured value). Sorry-free: `lean -DautoImplicit=false -s 65536` exit 0; `#print axioms` on all seven theorems shows only propext, Classical.choice, Quot.sound.
**Exact check:** [`exact_check.py`](../../computations/probes/g5_exchange_sign_tensor/exact_check.py) → `exact_check.out.txt`, sympy, 9/9.
Prior: #11188 (p-shell, spin reading), #11199 (class `SpinReadingPShellPair`, no instance), #11212 (stabilizer, negative), #11144 (ruling: spin reading recorded as negative).

Nothing is fitted, nothing is wired, no scored number moves.

## 1. Literature (read first)

| source | what it says about the sign |
|---|---|
| Wigner 1937, Phys. Rev. 51, 106 | In an s-wave, (S,T) = (1,0) and (0,1) are one SU(4) multiplet. Any SU(4)-invariant force leaves them degenerate. |
| Exchange operators (Wigner, Majorana, Bartlett, Heisenberg; Serber = (1+P_M)/2) | In an s-wave P_M = +1 and P_σP_τ = −1. Wigner and Majorana terms are equal on both channels; only Bartlett and Heisenberg split them, by 2(c_B − c_H). That sign is fixed phenomenologically. |
| One-pion exchange | Central part (σ₁·σ₂)(τ₁·τ₂) = −3 on both channels. Tensor part (τ₁·τ₂)S₁₂ kills S = 0 and couples ³S₁ to ³D₁ only. |
| Large N_c: [Kaplan–Savage hep-ph/9509371](https://arxiv.org/abs/hep-ph/9509371), [Kaplan–Manohar nucl-th/9612021](https://arxiv.org/abs/nucl-th/9612021); Serber from large N_c: [Calle Cordón–Ruiz Arriola 0904.0421](https://arxiv.org/pdf/0904.0421) | The leading potential is central + (σσ)(ττ) + (ττ)S₁₂. On the s-wave channels the first two are equal, so at leading order the only split is the tensor. |
| Pionless EFT: [Mehen–Stewart–Wise hep-ph/9902370](https://arxiv.org/abs/hep-ph/9902370) | SU(4) appears in the unitary limit. The SU(4)-breaking contact C_T has its sign from data. |

So in the literature the sign is not given by any symmetry. The one place it is structural is the
tensor force: it acts only on S = 1, and second-order coupling only lowers.

## 2. Results (all preregistered predictions held)

| # | result | label | evidence |
|---|---|---|---|
| P1 | A spin ↔ isospin swap-invariant energy is degenerate on (1,0) and (0,1). The Wigner/Majorana part drops out of the split, which is 2(c_B − c_H) with a free sign. | Derived | `swapInvariant_degenerate`, `exchange_split`; exact C1–C2 |
| P2 | A coupling g ≠ 0 of a level E to a partner ED > E lowers that sector strictly, for either sign of g. The corpus theorem `tensorOp_annihilates_singlet` gives S₁₂(n)\|s⟩ = 0 for every unit n, so only (1,0) has a partner. The sign is forced; the size is not. | Derived | `trial_rayleigh_lt`, `lowering_pos`; exact C4 |
| P3 | A bond letter acting on the strand label only (any element of the Hecke alphabet, tensored with the identity on the spatial state) has zero matrix element between orthogonal spatial states. The present alphabet has no such coupling. | Derived | `labelOp_offDiag_zero`; exact C3 |
| P4 | Class `SpinSpaceTensorCoupling` (no instance; no sign in its fields) gives an instance of `SpinReadingPShellPair`, hence G5's T = \|T_z\| on the s-wave pair, when the letter does not split the channels itself. Under the ruled flavour reading the letter splits them the wrong way, and the tensor wins only if its lowering exceeds E₀(w_{T=1} − w_{T=0}). That is a size condition. | Conditional | `toPShellPair`, `groundIsospin_of_tensor`, `flavourReading_iff` |
| P5 | Whether the model contains a spin–space coupling at all. | Reading | open |

## 3. What this means for G5

- **What is derived.** Symmetry cannot pick the sign (P1). A spin–space coupling picks it, in the right
  direction, with no sign input of its own (P2). This is the leading-order large-N_c mechanism.
- **What improves.** The premise of G5 can be traded: `triplet_heavier` (a signed assumption) follows from
  `SpinSpaceTensorCoupling` (an unsigned one: "there is a nonzero coupling"). That holds when the bond letter
  is SU(4)-neutral or read on spin.
- **What stays open.** The bond alphabet cannot supply the coupling (P3), so P5 is a Reading. Under the
  ruled flavour reading the letter's own split has the wrong sign, and whether a tensor term overturns it
  is a size question (E₀ times 0.0045 in letter weights, from #11188), not a sign question.
- Gap A (the order-h⁰ size) is untouched.

## 4. Not done

- No candidate spin–space term was built from braid words. A three-strand word using a third strand as the
  spatial direction is the obvious next attempt; it would have to be preregistered.
- No ACCURACY row is added: P4 is a conditional class with no instance, and nothing is scored.
