# Preregistration: how special is the vev fixed point? (bean qou-wk5c)

Written 2026-12-13, before any run. Owner: "work vev conjecture".

## Why

`ident:electroweak-vev-fixed-point` matches v_weak/m_p to −29.4 ppb (σ = 256 ppb),
but it rests on three undischarged choices (the dressing exponent, the
zero-mode coefficient, and the loop sign and normalisation). Before trying to
derive them, check whether the match is special. If many neighbouring choices
also land within 1σ, the −29 ppb is not evidence for these particular choices.
The AGENTS "defined residual" check asks for the width of the window before a
match is quoted as evidence.

## Family (fixed before running)

1/α = q[4][6][8]·d^e + z/π − α·s·H·(1 − c·ℏ_q²·α), with v = m_p/α
- d = [2]_q/2; e ∈ {0, 1, 2}
- z ∈ {0, 1/2, 2/3, 1, 3/2, 2}
- H = [2]_q/(8π); s ∈ {−1, 0, +1}; c ∈ {0, 1}, and c is ignored when s = 0
- ℏ_q = 1 − 1/q, at the proton-pinned q₀

That is 3·6·(2·2 + 1) = 90 variants; the corpus choice is e=1, z=1, s=+1, c=1.

To isolate the formula from the proton-mass chain (which carries the fitted
constant 12), N_v = 1/α is compared with N_v^exp = v_exp/m_p^exp (CODATA 2022 G_F
and m_p). Comparison only; no proof uses these values.

## Measured outputs

M1. The residual of each variant in ppb, and the number of variants within 1σ
    (256 ppb) and within 3σ.
M2. The residual of the corpus variant (expected near −29 ppb, give or take the
    m_p chain).
M3. The spacing of the variants around the corpus one: the smallest |ppb| gap to
    the next variant.

## Reading rule, fixed now

- If the corpus variant is the only one within 3σ and its neighbours sit more
  than 10σ away, the match is isolated: weak evidence for the choices, worth
  deriving.
- If two or more variants land within 1σ, the match does not pick out the
  choices, and the conjecture's accuracy is not evidence for its form.
