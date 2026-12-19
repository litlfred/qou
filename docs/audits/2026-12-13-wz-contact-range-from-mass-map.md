# W/Z contact range: can the electroweak mass map supply it?

Date 2026-12-13. Bean `qou-7kxf` (contact-range half; the exponent half was closed in PR #14068).
Owner card "All three, in that order", third item. Scope (a) negative. Preregistration:
[`PREREGISTRATION.md`](../../computations/probes/wz_contact_range/PREREGISTRATION.md), committed before the probe ran.

> **Correction (2026-12-13, same day).** The claim below that the range needs a
> **new** input is wrong about "new". The corpus already supplies the absolute
> scale conditionally through `conj:electroweak-vev-fixed-point` (v_weak = N_v·m_p),
> which gives M_W = 80.240 GeV and m_W/m_π = 574.9 (−0.16 %). The mass-map
> negative below still stands. See `2026-12-13-w-carrier-routes.md`.

## Answer first

**No.** The corpus has two candidate laws for how a range shrinks, and neither produces the W/Z
contact range without one new input.

* **The linear strand law** (`StrandPairBondRange`, Conditional) gives range λ̄_π / k. To reach the W
  range it needs k ≈ m_W/m_π ≈ **576** strands. That is the catalogue's negative, unchanged.
* **The electroweak mass map** 2P_m(h) (W at slot m = 2, Z at 3, H at 4) is *exponential* in the slot
  index. The identity `[2]_q · 2P_m(q − q⁻¹) = q^{2m+1} + q^{−(2m+1)}` was checked exactly for m = 0..40.
  So an exponential law would need a slot gap of about **34** from m = 0 (the Lean bound `slot_ratio_le` already forces at least 28),
  far fewer than 576 but still not the block's m = 2. The block's own span is small: 2P_4/2P_0 =
  **1.466** at q₀, so its slots fix W:Z:H ratios, not the W scale.

Under either law the range needs one new input: an absolute step length, or a slot for the pion.
Picking the pion slot so the gap matches m_W/m_π would be selection against the target, and is not
done. The contact range stays a **Gap**. What changed is that the "576" figure is now known to be
specific to the linear law. An exponential law turns the hierarchy into a count of about 30 slot steps.

## Numbers (proton-pinned q₀ = 1.10997858275…, exact rational arithmetic)

| quantity | value |
|---|---|
| 2P₀…2P₅ at q₀ | 1, 1.04371, 1.13303, 1.27187, 1.46630, 1.72482 |
| span 2P₄/2P₀ | 1.4663036475 |
| Laurent identity at q₀, m = 0..79 (exact Fractions) | holds |
| 2P₃/2P₂ (Z/W step, undressed) | 1.1225414907 |
| *comparison only:* R = m_W/m_π (PDG 2024) | 575.83 |
| linear law: strands needed | 575.8 |
| exponential law: smallest slot gap from m = 0 with 2P ratio ≥ R | 34 |
| smallest s with 2 q₀^{2s} ≥ R (the Lean bound) | 28 |

The measured R appears only in the comparison rows and in no claim's premise.
Data: [`wz_contact_range_results.json`](../../computations/probes/wz_contact_range/wz_contact_range_results.json),
script [`wz_contact_range_probe.py`](../../computations/probes/wz_contact_range/wz_contact_range_probe.py).

## Link to the h-order work in this thread

In the contact (Fermi) limit, W exchange between two weak vertices becomes one four-fermion vertex.
Its connected h-order is 2, which is the exponent 2 of PR #14068. So the coupling side of
G_F ∝ g²/M_W² has an h-order reading. The 1/M_W² side does not: no word in the corpus carries the W
scale. That is the same gap, seen from the operator side.

## Lean (added on owner "lean prove all")

[`QOU/StandardModel/WZMassLaurent.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/WZMassLaurent.lean)
is sorry-free, depends only on the standard axioms, and was checked with lean-direct with exit 0. It proves the following for every m:

* `twoP_rec`: `2P_{m+2} = (h² + 2)·2P_{m+1} − 2P_m`, using two Pascal steps.
* `twoP_laurent`: `(q + q⁻¹)·2P_m(q − q⁻¹) = q^{2m+1} + q^{−(2m+1)}`, from `q q⁻¹ = 1` alone.
* `slot_ratio_le`: for `0 ≤ q⁻¹ ≤ 1 ≤ q`, slots s apart differ in mass by at most `2 q^{2s}`. So a
  ratio R between two slots needs `2 q^{2s} ≥ R`, and the step count grows like log R, never like R.

The numbers at q₀ in the table are computed, not proved, because they depend on the pinned q₀.

## Not done

* No pion slot is assigned, and no step length is introduced.

## Literature

* Fermi, Z. Phys. 88 (1934) 161; Peskin–Schroeder ch. 20–21 (W exchange → Fermi contact, G_F/√2 = g²/8M_W²).
* Yukawa, Proc. Phys.-Math. Soc. Japan 17 (1935) 48 (range ħ/Mc).
* PDG 2024 (m_W = 80.3692 GeV, m_π± = 139.57039 MeV), comparison only.
