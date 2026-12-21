# N40: can the multiplicity 12 or m_s/m̂ come from the definitions of K and π? (2026-12-13)

Bean `qou-mk34` (stays open). Preregistered: `computations/eightfold_way/kaon_multiplicity/PREREGISTRATION.md`; probe and output beside it (exact sympy, `python3 -I`). `def:mass-identity` unchanged, nothing wired.

## Literature first
Scherer, arXiv:0908.3425 (held as `library/arxiv-0908.3425v1`, section "Symmetry breaking through the quark masses"): at lowest order `M_π² = 2B₀m̂`, `M_K² = B₀(m̂ + m_s)` with one shared `B₀`. GMOR 1968, Okubo 1962 and Weinberg 1977 are in `folio/references/` (cited from memory, not re-read).

## Result
- **R1, reduction (exact).** Whenever meson mass² is linear in the constituent quark masses with a common coefficient, `m_K²/m_π² = (1+r)/2` with `r = m_s/m̂`. So deriving `[3][4]` is the same as deriving `r_q = 2[3][4] − 1` (23 at `q = 1`); verified symbolically.
- **R3, corollary.** The flavour difference between K and π then sits in the quark mass `m_s` versus `m̂`, not in the meson definition: any definition of K and π that treats them alike (same word, same module, as found in earlier audits) can only give ratio 1.
- **R2, search.** Over 56 irreps of `U_q(sl₂)×U_q(sl₃)_col×U_q(sl₃)_gen` (3136 ordered pairs), no pair has `dim_q X / dim_q Y = r_q`, and none has `(1 + ratio)/2 = [3][4]`. (The earlier route found 8 pairs for `[3][4]` itself; `r_q` is not a dimension ratio there at all.) Scope (a): excludes `m_s/m̂` as a quantum-dimension ratio in this space.

## Reading
The open question is exactly one number, `m_s/m̂`: a derivation must come from the generation (quark mass) side, not from how K and π are defined. The row stays **Selected**.
