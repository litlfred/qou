# Pre-registration H: provisional definitions that split the magnetic and axial channels

Written 2026-12-03 **before** `channel_split_probe.py` was written or run. Owner instruction
(verbatim): *"If we're missing definitions here we need to fill them in. Make some provisional
definitions based on the expected dynamics of the physics and if there are choices of like two
different operators or two different interactions. Just label the two two and try to identify
what the other one is. If they're pre-free parameters then those need to be called out,
documented and derived".*

Everything below is **provisional**: a definition proposed so that it can be tested, not a
derivation. Nothing is wired into ACCURACY.md.

## What the target is (fixed before computing)

`both_close_iff` (sorry-free) says the two rows close together only if the isovector magnetic
element and the axial element differ: the magnetic one must carry `d_M/d_A = 1.05223` relative
to the axial one (FINDINGS §6). Tests E, F and G show no braid action and no edge change does
this on three strands, because the axial operator `A = Σσ_zτ_3` and the isovector magnetic
operator `M_V` are the same matrix. A split therefore needs a **new operator term in one
channel only**.

## Physics used to choose candidates

In the nucleon, the magnetic moment and `g_A` differ by (i) relativistic lower components,
which reduce `g_A` below 5/3 and do not touch the moment ratio at leading order, and (ii)
two-body (meson-exchange) currents, which add to the isovector **magnetic** moment and are
suppressed in the space part of the axial current (the Chemtob–Rho pattern). QOU already has
an analogue of (i): the axial channel alone carries `d = [3]_q/[2]_q^2`. The missing piece is
(ii).

## Definitions, with the labelled alternatives

- **P1, vector/axial split on strands.**
  - P1a mirror grading (V = mirror-even, A = mirror-odd): excluded by test G (the odd part
    vanishes on `p`).
  - P1b chiral action for A, mirror action for V: excluded by test E (`g_A` −53 %).
  - P1c (the "other one", already in the corpus): axial = `G·d`, vector = `G`. This **is** a
    V/A split, with no free parameter. It accounts for (i) and leaves the 5.2 % gap.
- **P2, exchange (crossing) current in the magnetic channel only:**
  `M_V(κ) = M_V + κ·E`, axial unchanged. Two candidate operators `E`:
  - P2a `E = W = Σ_{i≠j} σ_z^i τ_3^j` (the pion-exchange-like spin-isospin pair operator).
  - P2b `E = ½ Σ_gens [X, [X, M_V]]` over the two chiral generators `X = Ř_i ⊗ Ř_i`
    (the second-order response of `M_V` to one crossing, test F).
  - **κ is a free parameter.** It is called out, not fitted.

## Computation (q₀ proton pin, mpmath 50 digits; and q = 1)

1. `⟨p|E|p⟩` for P2a and P2b.
2. `κ_req` = the κ that makes `G_M/G_A = 1.05223` with `G_A = ⟨p|M_V|p⟩` (the shared q-CG G).
3. Whether E is isovector only (does not change the isoscalar `S`): `⟨p|E_S|p⟩` is reported
   where E has an isoscalar part.

## Derivation attempt for κ (candidate list fixed now, all reported)

Each candidate is the strength of one or two crossings in a structure already on record:

| label | κ | reading |
|---|---|---|
| K1 | `h²/4`, `h = q − q⁻¹` | two crossings' mirror-odd scalars `h/2` |
| K2 | `h/2` | one crossing's mirror-odd scalar |
| K3 | `1 − d`, `d = [3]_q/[2]_q^2` | the axial depletion read as the exchange share |
| K4 | `(q − 1)²` | second-order expansion parameter |

Predictions, made now:

1. `q = 1`: P2b gives 0 at q = 1 for the chiral action (test F: chiral generators commute with
   `M_V` at q = 1). P2a does not vanish at q = 1 (W is not zero on `p`).
2. No candidate in K1–K4 matches `κ_req` within 1 % for either operator. If one does, it is
   reported as a **match from a fixed list of four**, which is weak evidence, and the
   definition stays provisional.
3. Whatever closes the ratio, `g_A` keeps its own −0.51 % (P2 does not touch the axial channel).

No measured value enters a proof. The target ratio 1.05223 enters only the definition of
`κ_req`, which is a reported number, not a derived one.
