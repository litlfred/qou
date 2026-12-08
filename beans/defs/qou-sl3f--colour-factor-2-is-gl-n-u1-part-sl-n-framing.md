---
# qou-sl3f
$schema: bean/1.0.0
title: 'G5 colour-factor 2: it is the u1 part of gl_N; sl_N framing q^(-1/N) is forced by singlet transparency. Owner: adopt SU(N) frame for colour observables?'
status: completed
type: task
priority: normal
tags:
    - quark-state
    - colour
created_at: 2026-11-15T09:00:00Z
updated_at: 2026-12-07T13:33:28Z
parent: qou-qs0e
---

**Finding (verified, sorry-free Lean pending verification):**
`level_three_colour_channel_probe` A4 misses the QCD ratio |C(3bar)/C(6)| = 2 by exactly 2.
Cause: the Hecke generator (eigenvalues q, -1/q) is the **gl_N** braiding. Its exponents are
2c_R + 1/N, where c_R = (C2(R) - 2C_F)/2 is the one-gluon colour factor. The u1 part adds the
same 1/N to both channels, and that is what makes L_sym + L_anti = 0 (|det T| = 1). The SU(N)
braiding q^(-1/N) sigma has exponents exactly 2c_R, so the ratio is (N+1)/(N-1) = 2 at N=3.

**Forced, not fitted:** in gl_N the monodromy of V around Lambda^N_q (the colour singlet /
quantum determinant) is q^2. This was shown on explicit Jimbo matrices for N=2,3 and from Young
contents for all N. Requiring the singlet to braid trivially (the SU vs U condition) gives
c^(2N) q^2 = 1, so c = q^(-1/N). The level-3 probe's A6 "e = e_max/3 exactly" is this value at N=3.

Probe: computations/probes/sl_n_framing_colour_factor_probe.py (5/5).
Lean: QOU/Braiding/SlNFramingColourFactor.lean.

**Re-scope of the probe's attribution (scope a):** "det T = -1 caps colour" is right as
arithmetic, but det T = -1 is itself the gl_N (u1-carrying) normalisation and not a structural
obstruction. It is NOT the same mechanism as the nuclear cap in any sense that matters: sl_2
framing gives the nuclear ratio 3, not 33.7. That nuclear negative is scope (a).

**OPEN (owner decision):** should colour observables be read in the SU(N) frame (sigma_sl = q^(-1/N) sigma)?
Default if no ruling: nothing changes, the probe keeps reporting ratio 1, and the new probe records both arms.
Applying it universally would shift the Markov parameter z -> q^(-1/N) z and every unnormalised
tr_M(w) by q^(-writhe(w)/N). Writhe-0 words (Borromean) are untouched. Words with nonzero writhe
are touched, including the convention-D decay channel. So it must not be applied outside colour
observables without a separate ruling.

**Hypothesis only, not tested:** the stripped u1 factor q^(1/N) per crossing reads as charge
(1/N)(1/N)·N, i.e. baryon number 1/N per quark.

**2026-11-15 update: owner ruling G5 = (a)**, relayed by the qou-qs0e coordinator (session_01M5GA1LmsEf8tSMxFjMkmnn). I did not see it first-hand.
Ruling: adopt the SU(N) frame for colour observables ONLY. z, convention D and the writhe-normalised tr_M stay as ruled.
Implemented on PR #7830:
- Lean is verified at 9225bee9d.
- New blocks in eightfold-way sec:color-algebra: prop:sl-n-color-framing (lean.ref forced_framing_eq_inv) and rem:sl-n-color-frame-scope, which holds the scoped convention, the det T re-scope and the 33.7 -> 3 fact.
- level_three_colour_channel_probe: re-scope note at the top of the docstring, plus a caveat. Its producer was re-run; values are unchanged.
Remaining: owner merge go. Sidecars (.qa.json / .jsonld) were not generated, because the folio-assistant pipeline is not available in this container.

## 2026-11-22 tracker hygiene (qou-w3yy, owner-approved)

Parent set to `qou-qs0e`: old parent `qou-qs4c` is not an epic/milestone/feature; re-pointed to its nearest legal ancestor. No change to this bean's scope or status.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-07 — closed on merge (thread "Derive the Standard Model scope", qou-0uga triage)

PR #7830 merged 2026-11-15T08:47Z; `BraidKnotOctonion/SlNFramingColourFactor.lean` (forced_framing_eq_inv) on main. The only remaining item listed above was the owner merge go, which happened.
