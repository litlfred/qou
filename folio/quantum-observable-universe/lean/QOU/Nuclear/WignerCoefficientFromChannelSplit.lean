import QOU.Nuclear.SpinIsospinEdgeChannelSplit
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination

/-!
# `QOU.Nuclear.WignerCoefficientFromChannelSplit` — the Wigner coefficient from the channel split

Bean `qou-8d6i`.  Owner cards 2026-12-11 (verbatim): *"Yes, derive κ_W then 3 arms (Recommended)"*,
*"derive.  not fit"*, and on the edge weights *"Yes, that reading (Recommended)"*.

`SpinIsospinEdgeChannelSplit` gives the two channel strengths from the edge weights:
`4 V₀₁ = 4 w_like`, `16 w_pn = 12 V₁₀ + 4 V₀₁`, and four times the contact force is
`Σ (1 − st) + Δ (s − t)`.  This file carries that force from one pair to a nucleus.

## Steps

1. **Even pairs keep `s − t`** (`even_projector_split`, proved, any ring with commuting involutions):
   `(1 − st)(s − t) = 2 (s − t)`.  A pair in contact is spatially even, so it lies on `st = −1`, the
   image of `(1 − st)/2`.  Summed over the even pairs, `s − t` therefore gives the same total as
   over all pairs: the spin-minus-isospin exchange does not care which pairs are even.
2. **Pair sums (hypotheses of `PairSums` here, proved in `QOU.Nuclear.NucleonPairSums`).**
   Over the `A` nucleons of a state with spin
   `S`, isospin `T` and spin–isospin shape `λ`:
   `4 Σ_{i<j} s_ij = 4S(S+1) + A(A − 4)` and `4 Σ_{i<j} t_ij = 4T(T+1) + A(A − 4)`, by Dirac's
   exchange identity `s_ij = (1 + σ_i·σ_j)/2` (Dirac 1929); and `Σ_{i<j} (st)_ij = c(λ)`, the content
   sum, because the sum of all transpositions acts on the block `λ` by `c(λ)` (Jucys 1966; Murphy 1981).
   The number of spatially even pairs is
   `N_even = (A(A−1)/2 − c(λ))/2`, since `r_ij = −(st)_ij` for fermions.
3. **Contact counting (the reading the owner chose for the edge weights, at the scale of a nucleus).**
   The `zA/2` contacts (FCC coordination `z = 12`) are spread evenly over the `N_even` even pairs, and
   each contact carries the mean force of its pair.  Cleared: `N_even · E = (zA/2) · Σ_{even} F`.

## What is proved

`contact_energy` (cleared, no division):

    32 · N_even · E = 8 z A Σ N_even + z A Δ (4S(S+1) − 4T(T+1)).

So the isospin-dependent part of the contact energy is `−(zA Δ / (8 N_even)) · 4T(T+1)/4`.  The
spin–isospin shape has at most four rows, so `c(λ) ≥ A²/8 − O(A)` and `N_even ≤ 3A²/16 + O(A)`, with
equality to leading order on the balanced shape of four rows of length `A/4`.  There the leading
term is

    E_T = −κ_W · T(T+1) / A,     κ_W = 2 z Δ / 3,

and with the channel split `12 Δ = 16 (w_pn − w_like)`, `kappa_W_from_edge_weights` gives
`36 κ_W = 32 z (w_pn − w_like)`: `κ_W = (32/3) (w_pn − w_like)` at `z = 12`.  Nothing is fitted.

The SU(4) strength `Σ` enters only through the constant `zAΣ/4` (the contacts are all even), so under
fixed contact counting the isospin shape is `T(T+1)` and not the Casimir `T(T+4)`.  That is a consequence
of the readings in steps 2 and 3, recorded here and not assumed.

Refs: [wigner1937].
-/

namespace QOU.Nuclear.WignerCoefficientFromChannelSplit

section Algebra

variable {A : Type*} [Ring A]

/-- **Even pairs keep `s − t`.**  For commuting involutions, `(1 − st)(s − t) = 2(s − t)`. -/
theorem even_projector_split (s t : A) (hs : s * s = 1) (ht : t * t = 1) (hst : s * t = t * s) :
    (1 - s * t) * (s - t) = 2 * (s - t) := by
  have h1 : s * t * s = t := by rw [hst, mul_assoc, hs, mul_one]
  have h2 : s * t * t = s := by rw [mul_assoc, ht, mul_one]
  calc (1 - s * t) * (s - t) = s - t - (s * t * s - s * t * t) := by noncomm_ring
    _ = s - t - (t - s) := by rw [h1, h2]
    _ = 2 * (s - t) := by noncomm_ring

end Algebra

section Nucleus

variable {R : Type*} [CommRing R]

/-- **Pair sums over a nucleus** (proved for every nucleon state in
`NucleonPairSums.pairSums_of_state`).  `A` nucleons, `S2 = 4S(S+1)`, `T2 = 4T(T+1)`, `c` the content
sum of the spin–isospin shape, `sumS`, `sumT`, `sumST` the pair sums of the spin, isospin and
spin–isospin exchanges, `nEven` the number of spatially even pairs.  The fields are Dirac's exchange
identity, the class-sum-of-transpositions identity, and the fermion relation `r = −st`. -/
structure PairSums (A S2 T2 c sumS sumT sumST nEven : R) : Prop where
  dirac_spin : 4 * sumS = S2 + A * (A - 4)
  dirac_iso : 4 * sumT = T2 + A * (A - 4)
  content : sumST = c
  even_count : 4 * nEven = A * (A - 1) - 2 * c

/-- **The contact energy of a nucleus.**  With the pair sums, the even-sector sum
`hEvenF4` (a hypothesis: the pair-sum reading of `even_projector_split`, that the even-pair sum of
`s − t` is the all-pair sum), and contact counting
`8 · nEven · E = z A · (Σ_even force4)` (that is, `nEven · E = (zA/2) · Σ_even F` with
`F = force4/4`), where on the even sector `force4 = 2Σ + Δ(s − t)`:
`32 · nEven · E = 8 z A Σ nEven + z A Δ (S2 − T2)`. -/
theorem contact_energy (A S2 T2 c sumS sumT sumST nEven z Sig Del E evenSumF4 : R)
    (hp : PairSums A S2 T2 c sumS sumT sumST nEven)
    (hEvenF4 : evenSumF4 = 2 * Sig * nEven + Del * (sumS - sumT))
    (hContact : 8 * nEven * E = z * A * evenSumF4) :
    32 * nEven * E = 8 * z * A * Sig * nEven + z * A * Del * (S2 - T2) := by
  have hd : 4 * (sumS - sumT) = S2 - T2 := by
    linear_combination hp.dirac_spin - hp.dirac_iso
  linear_combination 4 * hContact + 4 * z * A * hEvenF4 + z * A * Del * hd

/-- **κ_W from the edge weights.**  With `κ_W = 2zΔ/3` (cleared: `3κ_W = 2zΔ`) and the channel split
`12Δ = 16(w_pn − w_like)`: `36 κ_W = 32 z (w_pn − w_like)`, i.e. `9κ_W = 8z(w_pn − w_like)`. -/
theorem kappa_W_from_edge_weights (z Del kW wPn wLike : R)
    (hk : 3 * kW = 2 * z * Del) (hsplit : 12 * Del = 16 * (wPn - wLike)) :
    36 * kW = 32 * z * (wPn - wLike) := by
  linear_combination 12 * hk + 2 * z * hsplit

/-! ### Like pairs: what contact counting gives for the odd–even term

Owner card 2026-12-11 (verbatim): *"B: derive G·A from V₀₁ like-pair edges (Recommended)"*.  For `n` like
nucleons (`t = +1` on every like pair), an even pair has `st = −1`, hence `s = −1`: it is spin-singlet and
carries `V₀₁`.  So the even like pairs number `N = Σ (1 − s)/2`, and Dirac's identity
`4 Σ s = 4S(S+1) + n(n − 4)` gives `8N = n(n + 2) − 4S(S+1)` (`like_even_count`).  Paired fillings have
`S = 0`, an odd nucleon `S = 1/2`.  The second difference across an even `n` is
`N(n−1) + N(n+1) − 2N(n) = −1/2` (`like_even_count_staggering`, cleared by 8).  Under contact counting
each even like pair carries `g · V₀₁` with `g` the contacts per even pair, so the odd–even gap is
`Δ = g V₀₁ / 4`.  With `g ≈ 2z/A` this is `z V₀₁ / (2A)`: a `1/A` law with no `Ω`.  The quasi-spin gap
`GΩ/2` (#13409) needs the coherence of a pair spread over `Ω` slots, which contact counting does not
see.  So `G·A` is **not** derived by this route.
-/

/-- Even like pairs from Dirac's identity: `2N = n(n−1)/2 − Σs` and `4Σs = S2 + n(n−4)` give
`8N = n(n+2) − S2`, with `S2 = 4S(S+1)`. -/
theorem like_even_count (n S2 sumS N : R) (hdirac : 4 * sumS = S2 + n * (n - 4))
    (hcount : 4 * N = n * (n - 1) - 2 * sumS) :
    8 * N = n * (n + 2) - S2 := by
  linear_combination 2 * hcount - hdirac

/-- **Odd–even second difference of the even like-pair count.**  With `S2 = 0` at even `n` and
`S2 = 3` at `n ± 1`: `8 (N(n−1) + N(n+1) − 2 N(n)) = −4`. -/
theorem like_even_count_staggering (n Nm Np N0 : R)
    (hm : 8 * Nm = (n - 1) * (n - 1 + 2) - 3) (hp : 8 * Np = (n + 1) * (n + 1 + 2) - 3)
    (h0 : 8 * N0 = n * (n + 2) - 0) :
    8 * (Nm + Np - 2 * N0) = -4 := by
  linear_combination hm + hp - 2 * h0

end Nucleus

end QOU.Nuclear.WignerCoefficientFromChannelSplit
