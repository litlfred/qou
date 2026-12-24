# Does the single-strand Yukawa profile give r_s? A half-amplitude reading closes to 0.4 %, with no derivation of the half (bean `qou-mbfv`)

**Date:** 2026-12-06 · follows PR #12372 · **Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/bond_length_strand_yukawa_rs/PREREGISTRATION.md) (committed alone first; it discloses one hand computation made beforehand) · **Probe:** `yukawa_probe.py`, witness `yukawa.witness.json` (mpmath 40 dps, proton pin, Lambert W for the 1/r form, no root-finds). Scope (a); nothing wired, nothing Derived.

## Literature first
Yukawa e^{−mr}/r with range ħ/(mc); the corpus bond e^{−2r/λ̄} (StrandPairBondRange); the half-density radius as the standard size of an exponential/Fermi profile (Bohr–Mottelson); Lindemann for ln 2. No held paper gives a strand tube radius from the Yukawa profile.

## Results
Table: r_s = radius where a profile equals a normalisation N, then d = 2r_s/(2√3 − 3), for strand e^{−r}, bond e^{−2r}, and Yukawa e^{−r}/r, with eight N (1/2, 1/√2, 1/e, 1/q₀, 1/[2]_{q₀}, 1/q₀², 1/(1+q₀), z_D) plus e^{−r}/r = 1: 25 entries in the witness. Entries within 1 % of 3/2:

| reading | r_s/λ̄ | d | vs 3/2 |
|---|---|---|---|
| bond half-amplitude e^{−2r} = 1/2 (same value as strand e^{−r} = 1/√2) | (ln 2)/2 = 0.34657 | 1.4935 | −0.43 % |
| bond e^{−2r} = 1/[2]_{q₀} | 0.34929 | 1.5052 | +0.35 % |

- **Y2 held (disclosed, not blind).** The half-amplitude reading gives −0.43 %.
- **Y3 held.** At that d the ruled-cell consistency c_eff(3) is +0.62 % from q₀², against +0.83 % at d = 3/2: consistent, and slightly better, but both within one percent, so no discrimination.
- **Y4 failed.** I predicted at most 2 entries within 1 %; there are 3. They are two distinct values: the second is the first with 2 replaced by [2]_{q₀} = 2.011, a 0.5 % perturbation, so it adds no independent support. Of the other 22 entries none is within 7 %.
- **Y5 held (exact).** r_s = (ln 2)/2 is transcendental, so d = 2r_s/(2√3 − 3) is never exactly 3/2 (Lindemann); the best reading would replace 3/2 by 1.4935, not derive it.

## Reading
1. One convention-dependent normalisation, "the strand-pair bond has fallen to one half at the tube radius", closes d to 0.4 %. The factor 1/2 has no corpus derivation (it is the usual half-value size convention), and the entry sits among 25 tries, so this is a **selection hazard and a candidate reading, not a derivation**.
2. If it were adopted it would change d to 1.4935 and the cell/Coulomb site-sum inputs (currently 3/2) by −0.4 %: that is a change of premise for the owner, not a precision increase, and is not proposed here.
3. The dynamical link between the strand tube and the pion length is still not in the corpus: the half-amplitude choice is the *form* such a link would take (one line: the tube radius is where the pair bond has half its contact-free amplitude), and the corpus would need to say why half.

## Not established
Why 1/2; whether the same half-amplitude rule reproduces any independent quantity (for example the surface width in the Coulomb fold, a = λ̄/2 itself: e^{−2a} = 1/e, not 1/2, so the same rule does not give the bond range). Next: test the half-amplitude rule on the strand-pair range a and the surface width as a consistency check, before any adoption.
