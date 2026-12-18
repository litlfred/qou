# PREREG: the dropped vertex inside the trace (2026-12-15, written before the run)

Owner: "A B C" on the card "Which way should we try next on the τ gap?". This is route B.

## Idea
The exact split σ0³σ1⁻¹ = V + h·σ0²σ1⁻¹ (Lean tower_split) is kept inside one trace instead of being
added as a separate channel. The weight of a connector is the trace of its whole Hecke element, which
contains the h-weighted vertex. The size argument in the audit forces one extra cone direction for
the τ, so the step carries 1/ħ.

## Rules (fixed now)
m_τ/m_μ = R · W(c_τ)/W(c_μ) / ħ_q, with
  W ∈ {|tr_M| (convention D, z = q³/(q²+1)), |χ_(2,1)|} of the connectors (conjugacy-invariant), and
  R ∈ {1, Vol(R³L)/Vol(RL)}.
Four rules, exact in q (sympy), evalf at the production q0 only for the comparison.

## Literature (route C, same day)
Bonahon–Wong–Yang (arXiv:2112.12852) build the quantum trace of a punctured-torus mapping class
flip by flip, one quantum dilogarithm per diagonal exchange, and conjecture growth vol/(4π) per
level. The subleading terms of such expansions are the 1-loop (torsion) invariants
(Dimofte–Garoufalidis). Matching their expansion parameter to ħ_q needs a convention we do not
have, so that route is not tested here.

## Disclosure
While drafting I worked out the rough sizes in my head: about 14 and 20.6 for tr_M, and about 11
and 16.1 for χ_(2,1).

## Pass criterion
Same as the other τ PREREGs: < 1 % at q0; ppm and σ against PDG 2024 reported. A pass is at most
Selected.
