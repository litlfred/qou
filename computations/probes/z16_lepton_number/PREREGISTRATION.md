# Preregistration: a state → L map from the ℤ/16 route (bean qou-kl39, audit row 5)

Committed before `probe.py` exists or runs. No measured value is used anywhere.

## Candidate map (fixed here, not tuned afterwards)

Matter is the even exterior algebra `Λ^even K⁵`, `K⁵ = V ⊕ W*` (V = 2 weak slots, W* = 3 colour
slots), as in `OddExteriorAnomalyFreedom.lean` (convention agreed 2026-11-27). A basis state is an
even subset `S ⊆ {v0, v1, w0, w1, w2}`. Write `k = |S|`, `c = |S ∩ W*|`.

1. **X from degree.** The degree grading `k` is shifted to `X(S) = 5 − 2k`. The shift is *not*
   chosen: it is the unique affine normalisation `X = −2(k − s)` for which `Σ_S X(S) = 0` over the
   16 states (the mixed-gravitational anomaly of the degree U(1)); the probe must recover `s = 5/2`.
2. **Y from the anomaly-forced pattern.** `Y(S) = Σ_{i∈S} y_i` with `y = (y₂, y₂, y₃, y₃, y₃)`,
   `2y₂ + 3y₃ = 0`, scale fixed by the neutral-lepton condition (`neutral_lepton_iff`, Y_Q = ±1/6).
   Both signs are run.
3. **B from colour count.** `B(S) = b(c)` with `b(0)=b(3)=0`, `b(1)=1/3`, `b(2)=−1/3`
   (the representative of `c/3 mod 1` in `(−1/2, 1/2]`, the ℤ/3 centre of SU(3)).
4. **The map.** `(B − L)(S) = (X(S) + 4Y(S))/5`, the inversion of García-Etxebarria–Montero's
   `X = 5(B − L) − 4Y` (arXiv:1808.00009 §5), so `L(S) = B(S) − (X(S) + 4Y(S))/5`.

## Checks (all must pass for the map to be reported as a Conditional candidate)

| # | Check | Pass condition |
|---|---|---|
| P1 | shift forced | the gravitational condition has the unique solution `s = 5/2` |
| P2 | integrality | `L(S) ∈ ℤ` on all 16 states |
| P3 | quarks | `L(S) = 0` on every state with `c ∈ {1, 2}` (the qou-kl39 "returns 0 on a quark" test) |
| P4 | leptons | `L(S) ∈ {±1}` on every state with `c ∈ {0, 3}` |
| P5 | conjugation | `L(Sᶜ) = −L(S)` (complement = conjugate half), and `X, Y, B` are each odd under it |
| P6 | B − L anomaly | `U(1)_{B−L}` linear and cubic anomalies vanish on all 16; the linear one fails without `Λ⁰` |
| P7 | ℤ/4 | `X(S) ≡ 1 (mod 4)` on every state (so ℤ/16 count = number of states) |
| P8 | sign of Y | report whether `L` depends on the sign choice `Y_Q = ±1/6` |

P8 is a report, not a pass/fail: a map that needs one sign is recorded as sign-dependent.
A failure of any of P1–P7 is a Negative and is reported as such, with an issue.

## Scope fixed in advance

Positive outcome = a Conditional candidate only: conditional on matter = `Λ^even(V ⊕ W*)` (N35 plus
the open bridge from braid words to exterior-algebra basis states). It does not touch the skein
module, so it does not contradict `LeptonNumberGradingObstruction.lean`; it does not decide where
the empty-word neutrino's `L` comes from (owner 2026-12-04 kept that open).
