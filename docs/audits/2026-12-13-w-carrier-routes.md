# The missing W carrier: braid resolvent, then the G_F cross-check (bean qou-7kxf)

The owner chose "Both, braid first" on 2026-12-13. Exact arithmetic throughout.
The measured masses appear only in comparison columns, never in a proof.

## 1. Braid resolvent (preregistered `computations/probes/wz_resolvent/PREREGISTRATION.md`)

The propagator of slot word σ^{2k} is taken to be R_k(x) = (1 − x·σ^{2k})⁻¹ in H₂.

| Claim | Result |
|---|---|
| R1: poles at x = q^{∓2k} (W: k=2, Z: k=3, H: k=4) | holds, exact |
| R2: pole ratio between neighbouring slots is q² for every step | holds |
| R3 (predicted before the run): no scale beyond the slot ladder | holds |

**Scope (a) negative.** The resolvent only reproduces the slot ladder. Its step,
q₀² = 1.2321, is not m_Z/m_W = 1.1346 (comparison only), and nothing in it
reaches the pion scale. Braid relations on the W word alone do not supply the
range.

## 2. G_F cross-check, and a correction to my earlier audit

`2026-12-13-wz-contact-range-from-mass-map.md` said the contact range needs one
**new** input. **That was wrong about "new".** The corpus already holds a
conditional input that supplies the absolute scale:
`conj:electroweak-vev-fixed-point`, the Bring–Schwinger fixed point
v_weak = N_v·m_p, with G_F = α_v²/(√2 m_p²).
- v_weak is predicted at 246.2196 GeV (−29.4 ppb, accuracy-headlines witness).
- SM row 2 gives M_W = 80.240 GeV (−0.16 %).
- So the contact range m_W/m_π comes out at **574.9** against 575.8 measured
  (−0.16 %), with m_π the CAL-3 proxy.

The earlier corpus search searched the mass-map files, not the SM-parameter
rows, which is how it missed this.

So the "missing vertex operator" is not missing: it is the electroweak vev
fixed point. That link is **Conditional**, and the conjecture block itself
lists three choices still undischarged:
- the dressing exponent;
- the per-carrier zero-mode rule;
- the SU(2)_L loop sign.

The open question becomes "derive those three choices", not "find an operator".

## Status

- Braid resolvent: scope (a) negative, recorded.
- Contact range: Conditional on `conj:electroweak-vev-fixed-point`. Not Derived.
- Bean qou-7kxf stays open, because the conjecture it now rests on is open.
