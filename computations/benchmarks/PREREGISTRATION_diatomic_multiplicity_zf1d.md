# Preregistration addendum: zf1d sign bit and homonuclear diatomic ground multiplicity (milestone qou-zfm0)

Written 2026-12-19, before any target is read into a script. This adds a
route to the zf1d row of `PREREGISTRATION_blocked_zfm0.md`. It moves no
bar. The singlet ratio T(b)/T(a) stays blocked, because it needs a
two-electron exchange integral.

## Why this bean

Of the ten blocked beans, the zf1d sign bit has the narrowest blocker. It
needs only Hund's first rule applied to an open pi shell, which is the
Conditional statement zf2b already used. Each other blocker is a
derivation: a relativistic split (zf1b), a first-row Morse range (zf1e,
zf1f), a polarizability (zf5a, zf5b, zf6a), a crowding term (zf4b), or the
owner's registration (zf3a). The answer for O2 is well known, so this run is
not blind for O2. The other 15 molecules widen it into a count.

## Observable

The ground-state spin multiplicity 2S+1 of each homonuclear diatomic X2,
with X running through Li, Be, B, C, N, O, F, Ne, Na, Mg, Al, Si, P, S, Cl,
Ar (16 molecules).

- S1 (the zf1d sign bit, pass/fail): O2 is predicted to be a triplet.
- C1 (count, no bar): the number of the 16 molecules whose predicted 2S+1
  matches the target.

## Route (one route only)

Route MO+H1.

1. Valence molecular orbitals from the valence s and p shells, in a fixed
   order. **This is a Selected input.** It is the standard textbook order
   and is not derived in the corpus:
   - For X in {Li, Be, B, C, N, Na, Mg, Al, Si, P}: sg, su, pu, sg', pg, su'.
   - For X in {O, F, Ne, S, Cl, Ar}: sg, su, sg', pu, pg, su'.

   Here pu and pg are doubly degenerate (4 electrons each). The order is
   fixed by the atom's row and group, never by the result.
2. Electrons fill in that order. Inside an open degenerate shell they stay
   unpaired first. This is **Conditional** on
   `conj:shell-filling-pairing-gap` (Hund's first rule), as in zf2b.

Prediction: the open shell with k electrons in g orbitals gives
2S+1 = min(k, 2g - k) + 1. A closed configuration gives 1.

## Dataset

The ground electronic state of each molecule, as listed in the NIST
Chemistry WebBook (SRD 69) under "Constants of diatomic molecules"
(K. P. Huber and G. Herzberg, 1979, as compiled there). The multiplicity is
read from the ground-state term symbol. When the WebBook has no diatomic
entry for a molecule, the molecule is reported as "no target" and dropped
from the denominator, with the reason stated. No value is mirrored.
