# G2 (qou-2k68): f-sum-rule stiffness for the electron localisation coefficient L

Written 2026-12-05 before the probe was run.

## Target
`ElectronInertiaBalance.lean` proves the requirement `L·W_e = 1/(2q²)`.
Targets with no data:
- U-1 weight `W = q(q−1)`: `L_U1 = 1/(2q³(q−1))` (no `L` regular at `q = 1` can meet it; proved).
- U-2 weight `W = tr_D(e) = q³(q⁴+1)/(q²+1)²`: `L_U2 = (q²+1)²/(2q⁵(q⁴+1))`, `L_U2(1) = 1`.

## Literature
In the continuum `L = ħ²/(2m)` is fixed by the Thomas–Reiche–Kuhn f-sum rule
`½⟨[X,[H,X]]⟩ = ħ²/(2m)`, which is also how Kohn (Phys. Rev. 133, A171, 1964) and
Scalapino–White–Zhang (PRB 47, 7995, 1993) define the stiffness / Drude weight of a lattice
model (kinetic-energy term of the Drude weight). For the XXZ chain the Drude weight is known in closed
form (Shastry–Sutherland, PRL 65, 243, 1990); for `Δ = (q+q⁻¹)/2 > 1` (real `q > 1`, the
corpus regime) it vanishes at T = 0, and the one-magnon curvature is `L = 1` (already measured,
`electron_kinetic_magnon_probe.py`). So the remaining, choice-free candidate is the f-sum double
commutator on the Hecke side itself.

## Candidate (one object, no free parameter)
- Position `X` = content of the last strand, read from the Jucys–Murphy element `J_3 = q^{2c_3}`.
- Hamiltonian `H = −(e_1 + e_2)`, Temperley–Lieb generators `e_i = q − σ_i`.
- `L_f = ½·τ([X,[H,X]])` with τ = convention-D Markov trace (`y_(1³) = 0`), two states:
  (i) unweighted τ, (ii) electron-weighted `τ(e·)/τ(e)`, `e = σ₁σ₂σ₁`.

## Predictions
- P1: `L_f` is regular at `q = 1` (finite matrices), so it cannot equal `L_U1` (consistency check).
- P2: neither state gives `L_U2` exactly. (Expected scope-(a) negative, in line with 0/18 single traces.)
- P3: the (3)-block contributes 0 (X is scalar there); only `y_(2,1) = q²/(q²+1)²` carries L_f.

## Second and third checks (added after the first pass; NOT preregistered, exploratory)
- `kohn_spread_probe.py`: Kohn/Resta spread `Var(X)` in the electron-weighted functional `τ(e·)/τ(e)`.
- `gns_state_probe.py`: the positive GNS vector state `ω(F) = τ(e*Fe)/τ(e*e)` (orthogonal seminormal
  form), f-sum stiffness and spread there.
