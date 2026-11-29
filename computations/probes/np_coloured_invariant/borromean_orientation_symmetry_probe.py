#!/usr/bin/env python3
"""Do the Borromean rings tell a (W,W,W*) colouring from a (W,W*,W*) one?

Thread "Split n from p with a coloured invariant" (2026-11-28). If u and d are the two
orientations of one strand (up-quark.md / down-quark.md), a coloured invariant sees u as W and
d as the dual W*. Reversing a component swaps W and W*. This probe lists the symmetries of the
Borromean rings (SnapPy, L6a4) that preserve the orientation of S^3, reads off how each permutes
the components and which component orientations it reverses (cusp map +I or -I), and checks
whether the proton colouring (W,W,W*) is carried to the neutron colouring (W,W*,W*).
Combinatorial output only; no measured value enters.
"""
import snappy

M = snappy.Link('L6a4').exterior()
isos = M.is_isometric_to(M, return_isometries=True)
pres = []
for i in isos:
    mats = i.cusp_maps()
    if all(m[0, 0] * m[1, 1] - m[0, 1] * m[1, 0] == 1 for m in mats):
        assert i.extends_to_link()
        signs = []
        for m in mats:
            assert m[0, 1] == 0 and m[1, 0] == 0 and m[0, 0] == m[1, 1] and abs(m[0, 0]) == 1
            signs.append(int(m[0, 0]))
        pres.append((tuple(i.cusp_images()), tuple(signs)))


def orbit(c):
    out = set()
    for perm, s in pres:
        c2 = [0, 0, 0]
        for k in range(3):
            c2[perm[k]] = c[k] * s[k]
        out.add(tuple(c2))
    return out


proton, neutron = (1, 1, -1), (1, -1, -1)
print('isometries:', len(isos), 'orientation-preserving:', len(pres))
print('orientation-preserving with an odd number of reversals:',
      sum(1 for _, s in pres if s.count(-1) % 2 == 1))
orb = orbit(proton)
print('orbit of the proton colouring:', sorted(orb))
assert len(pres) == 24 and len(orb) == 8 and neutron in orb
print('PASS: every orientation of the Borromean rings is one oriented link; '
      'J(W,W,W*) = J(W,W*,W*) for every coloured invariant')
