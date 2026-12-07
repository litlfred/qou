# Preregistration: block-weighted (weight-space) twist for ¹⁴C → ¹⁴N

Written 2026-12-03, before `weight_space_twist_probe.py` was run. Step 1 of the ranked plan in
`docs/audits/2026-12-03-nuclear-qbeta-binding-pieces.md`.

## Question

PR #10932 used the twist Φ_n on the LOWEST block T = |T_z| (a hypothesis). Replace that
assignment by a trace that sums the blocks the nucleus's weight lies in, with no block chosen.

## Construction (fixed now)

n = 3A quark strands, doublet; the T_z weight space of V^{⊗n} is ⊕_{T ≥ |T_z|} (d(n,T) copies),
d(n,T) = C(n, n/2−T) − C(n, n/2−T−1) (Schur–Weyl Specht dimension). Φ_n acts on block T by
q^{2c}, 4c = 2T(2T+2) + n(n−4) (`four_contentSum_twoRow`). Weight-space trace

    W(T_z) = Σ_{T ≥ |T_z|, T ≡ n/2 mod 1} d(n,T) · q^{2c(n,T)},

and the bar-symmetric version with q^{2c} + q^{−2c}. Energy by the ruled log law,
mass shift +α ln W, α = 8G·m_e (same proxy scale as #10932; not derived for this channel).
Twist splitting Δ = α [ln W(T_z,parent) − ln W(T_z,daughter)].

## Expectations

* E1 Structural: for q > 1 the sum is dominated by the top block T = n/2, which every isobar
  shares, so the splitting vanishes: |Δ| < 1e-6 MeV for ¹⁴C (n = 42), against 1.563 MeV from
  the lowest-block reading. The isobar dependence of the twist therefore comes entirely from
  pinning the nucleus to a block, not from the twist.
* E2 Same for the bar-symmetric twist.
* E3 Consequence: route 1 (derive the T(T+1) coefficient from the twist) needs a derived block
  assignment (the nucleus state lies in the T = |T_z| block), i.e. it is the G5 question, and
  cannot come from any trace over the weight space.
Comparison values (ENSDF analog 2.3128 MeV) appear in prose only.
