# Premise N's tower factor through the Galois pairing (2026-12-14)

- Preregistration: `computations/probes/np_c3_proof/PREREGISTRATION-premise-n-galois.md`
  (commit d528c04f6).
- Probe: `probe_premise_n_galois.py`. Result: `result_premise_n_galois.json`.
- Lean: `QOU/Nuclear/NPTowerFraming.lean` (`hbar_sq`, `hbar_pow_even`). It compiles with no
  `sorry`; its axioms are propext and Quot.sound.
- Companions: `rem:np-split-galois-pairing` (PR #14378) and premise E (PR #14411).

## Literature

ħ = 1 − q⁻¹ and [2] − 2 = (q^{1/2} − q^{−1/2})² are standard: the q-integer square identity, as in
Kassel, *Quantum Groups*, VI. The tower series itself is the corpus's own (bean qou-y3bm, open).

## Result: all preregistered predictions held (N1–N3)

- **N1 (as predicted, T fails the Galois form).** T = q²/(2q − 1). No q^a·T with |a| ≤ 6 is
  symmetric under q ↔ q⁻¹.
- **N2 (term by term it has the form).** ħ² = q⁻¹([2] − 2), and [2] − 2 = (q^{1/2} − q^{−1/2})² is
  symmetric. So each tower term ħ^{2k} = q^{−k}([2] − 2)^k has framing grade −k. Up to framing, ħ is
  the different of the square-root extension k(q^{1/2}).
- **N3 (exploratory, not adopted).** Dropping the framing from every term gives
  T_sym = 1/(3 − [2]) = −q/(q² − 3q + 1). It is symmetric with classical value 1. At the proton
  pin, its cell is 1.277482 MeV, −1.225 % against CODATA, compared with −1.333 % for T (comparison
  only).

## Verdict

In the C3 cell [2]q²(t/3)T:
- t/3 and [2] are symmetric (rem:np-split-galois-pairing, premise E);
- q² is a single framing monomial;
- T is the only factor that mixes framing grades, because its terms carry q^{−k}.

So premise N comes down to how the ħ-tower is framed. The framing-free tower T_sym is a candidate
reading. It moves the n–p cell by +0.11 percentage points but does not close the gap. It changes a
production number, so adopting it is the owner's call. Nothing is changed here.

## Part 2: the tower's framing, from the braid (owner card 21:08Z "Probe the tower's framing first")

- Preregistration: `PREREGISTRATION-tower-framing.md` (commit 800102456).
- Probe: `probe_tower_framing.py`. Result: `result_tower_framing.json`.
- Lean: `tower_mul_bar_diagonal` and `tsym_fibonacci` in `NPTowerFraming.lean`. Axioms are propext
  and Quot.sound.

All preregistered predictions held (F1–F5). The Hecke eigenvalues of the braiding are q and −q⁻¹.
With their bar images, written in the ħ-jet coordinate (q = Σħ^n, q⁻¹ = 1 − ħ), they give 16 jet
diagonals D(x, y) = Σ c_n(x)c_n(y)ħ^{2n}:

- D(q, q) = T, the corpus tower. Self-pairing the eigenvalue q gives the framing q^{−n} per level.
- D(q, q⁻¹) = 1 − ħ² = T⁻¹. Pairing the eigenvalue with its Galois image gives exactly the
  inverse of the tower.
- Every diagonal that involves a bar image is a polynomial of degree ≤ 2 in ħ. Only D(±q, ±q) is
  an infinite tower.
- None of the 16 equals ±T_sym. T_sym = (1 − ħ)/(1 − ħ − ħ²) has Fibonacci jet coefficients, which
  no product of braid-eigenvalue jets produces.

**Verdict.** The braid gives T, with its framing q^{−n} per level. The framing-free T_sym has no
braid origin among these pairings, so it is not supported, and premise N stays with the corpus T.
What remains open in N is the reason the tower is the self-pairing D(q, q) of the eigenvalue q,
rather than its Galois pairing D(q, q⁻¹), which is T⁻¹. That is the same "mode and pairing" datum
as D1/D2 in the 2026-12-04 audit, now stated in braid terms.
