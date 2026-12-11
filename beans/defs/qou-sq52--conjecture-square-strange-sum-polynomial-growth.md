---
# qou-sq52
$schema: bean/1.0.0
title: "Conjecture: Σ_{n<N} (ζ;ζ)_n² grows polynomially (5₂ boundary value F(1))"
status: todo
type: task
priority: normal
created_at: 2026-12-11T16:30:00Z
updated_at: 2026-12-11T16:30:00Z
---

Tracking bean for the last open input of the unconditional 5₂ Kashaev/Ohtsuki growth rate.
Thread: "5₂ Kashaev: algebraic route and horn split". Carl's card was "Do both", recorded
under the standing rule (card cmsg_01CLiYvjTLE97k3bqmy2GDQMHs3MZcfdrVRiNNyanqfcJH).

## Statement (conjecture, named `SquareStrangeGrowth`)

Let ζ = e^{2πi/N} and S_N = Σ_{n<N} (ζ;ζ)_n². Then |S_N| ≤ C·N^k for some fixed C and k.
Measured: |S_N| ≈ N².

## Why it matters

The inner sum is F(y) = Σ_j y^j/(ζ;ζ)_j².
- Reflection gives F(1) = N⁻²·conj(S_N) and F(ζ) = N⁻²·conj(Σ ζ^{n+1}(ζ;ζ)_n²).
- The horn law (PR 11482, `horn_law_const_loss` and `horn_law_mirror_const_loss`) bounds
  F on the whole circle in terms of F(1) and F(ζ).
- So this conjecture, together with Zagier's theorem for F(ζ), gives the conditional rate
  0.4588 for 5₂. The true rate is 0.4501.

## What is proved (PR 13451, merged)

`QOU/BraidsAndKnots/StrangeFineRootOfUnity.lean` is ring-first and has no sorry.
- `bopr_root_of_unity`: Σ ζ^{n+1}(ζ;ζ)_n² = Σ (ζ⁻¹;ζ⁻¹)_n. So F(ζ) is the
  Kontsevich–Zagier strange function divided by N², and Zagier (Topology 40, 2001) gives
  O(N^{−1/2}).
- `fine_root_of_unity`: S_N = Σ_n Ψ_n (ζ⁻¹;ζ⁻¹)_n, where Ψ_n = Σ_{c≤n}(−1)^c ζ^{c(c+1)/2}
  is a partial false theta (a root-of-unity Fine identity).
- The cyclic recurrence at y = ζ⁻¹ gives S_N = (1 + conj K)/2 − (1−ζ⁻¹)·G(ζ⁻¹)/2, where
  K = Σ(ζ;ζ)_n and G(y) = Σ yⁿ(ζ;ζ)_n².

## Evidence (floating point, not a proof)

- S_N = K²/N + ½·conj(K) + O(√N), with K the Kontsevich–Zagier value. At N = 192 the
  remainder is ≈ 2.8·|K|/N.
- S_N/N² ≈ i·e^{−iπN/6}·(1 + O(N^{−1/2})).

## Routes ruled out

- Summation by parts on the ratio r = (1−ζ^k)². Although |1−r| ≥ 1, the complex saddle
  at ζ^k = 2 caps the gain at e^{−0.11N}, against term growth e^{0.32N}.
- Hadamard convolution through L(y) = Σ yⁿ(ζ;ζ)_n. The terms grow at rate 0.19.
- Propagating the cyclic recurrence from F(ζ) around the circle. The backward third
  amplifies by up to (5/3)^{N/3}.

## Next

Find a strange identity (Eichler integral of a unary or binary theta) for Σ(q)_n², the
analogue of Zagier's identity for Σ(q)_n. Such a finite closed form would give polynomial
growth by the triangle inequality. Literature checked, none found: Hikami math/0303250 and
math-ph/0305039; BOPR PNAS 2012; Bringmann–Folsom–Rhoades.
