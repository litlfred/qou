"""Signed-letter start generation + certificates for the O'Hara route-1 re-run.

REUSES ohara_lib (energy, normalisation, flow, guard, Alexander certificate) and
multistart/ms_lib (random_warp, mobius_image, perturb, shape_spectrum) UNCHANGED,
imported from the read-only qou checkout.

The only new geometry is `braid_strand_positions_signed`: ohara_lib's embedding
encodes a letter's sign as `word[k] >= 0`, which cannot express s0^-1 (since -0 == 0).
This is a line-for-line copy of ohara_lib.braid_strand_positions that takes the sign
from an explicit (gen, sign) pair; `selftest()` checks it reproduces ohara_lib's
embedding bit-for-bit on all-positive words.
"""
import sys, itertools
from pathlib import Path
import numpy as np  # float64-ok: numerical gradient flow of a discretised curve energy is float64 by design; results are stated as float64 upper bounds, never as identities

QOU = Path("/home/user/qou-main/computations/probes/ohara_link_energy")
sys.path.insert(0, str(QOU / "multistart"))
sys.path.insert(0, str(QOU))
import ohara_lib as L          # noqa: E402
import ms_lib as MS            # noqa: E402  (start helpers + shape invariant, unchanged)
import signed_topology as T    # noqa: E402


def braid_strand_positions_signed(word, n, phi, R=3.0, a=1.0):
    m = len(word)
    phi = np.asarray(phi) % (2 * np.pi)
    slot = np.minimum((phi / (2 * np.pi) * m).astype(int), m - 1)
    tau = phi / (2 * np.pi) * m - slot
    pos_at_slot = np.zeros((m + 1, n), dtype=int)
    cur = list(range(n))
    for k in range(m + 1):
        for p in range(n):
            pos_at_slot[k, cur[p]] = p
        if k < m:
            i = word[k][0]; cur[i], cur[i + 1] = cur[i + 1], cur[i]
    out = np.zeros((len(phi), n, 3))
    s = L.smooth_step(tau)
    th = np.pi * s
    gi = np.array([word[k][0] for k in range(m)])[slot]
    sg = np.array([word[k][1] for k in range(m)])[slot]
    for lab in range(n):
        p0 = pos_at_slot[slot, lab]
        roff = a * (p0 - (n - 1) / 2.0)
        z = np.zeros(len(phi))
        c = a * (gi + 0.5 - (n - 1) / 2.0)
        lower = p0 == gi
        upper = p0 == gi + 1
        roff = np.where(lower, c - 0.5 * a * np.cos(th), roff)
        z = np.where(lower, sg * 0.5 * a * np.sin(th), z)
        roff = np.where(upper, c + 0.5 * a * np.cos(th), roff)
        z = np.where(upper, -sg * 0.5 * a * np.sin(th), z)
        r = R + roff
        out[:, lab, 0] = r * np.cos(phi)
        out[:, lab, 1] = r * np.sin(phi)
        out[:, lab, 2] = z
    return out


def components(word, n):
    return T.components(word, n)


def braid_curves_var(word, n, M, R=3.0, a=1.0, zamp=1.0, warp=None):
    """= ms_lib.braid_curves_var with the signed embedding."""
    comps = components(word, n)
    phi = np.arange(M) * (2 * np.pi / M)
    P = braid_strand_positions_signed(word, n, phi, R, a)
    r = np.hypot(P[..., 0], P[..., 1]); z = P[..., 2] * zamp
    pg = phi.copy()
    if warp:
        assert sum(k * abs(c) for k, c, _ in warp) < 1
        for k, c, th in warp: pg = pg + c * np.sin(k * phi + th)
    Q = np.stack([r * np.cos(pg)[:, None], r * np.sin(pg)[:, None], z], -1)
    return [np.concatenate([Q[:, lab, :] for lab in c], axis=0) for c in comps]


def make_certify(canon_word, canon_n, comp_alex):
    """Certificate as ms_lib.make_certify: link Alexander (Burau, signed) at t=-1,2,3 up to
    units, and each component's Alexander (any order)."""
    ref_link = L.alexander_from_poly(str(T.alexander(canon_word, canon_n)))
    ref_comp = [L.alexander_from_poly(p) for p in comp_alex]
    def certify(curves):
        if len(curves) != len(ref_comp): return False
        if len(curves) == 2:
            v, _ = L.alexander_values(curves)
            if not L.same_up_to_units(v, ref_link): return False
        vals = [L.alexander_values([c])[0] for c in curves]
        for perm in itertools.permutations(range(len(curves))):
            if all(L.same_up_to_units(vals[i], ref_comp[j]) for i, j in zip(perm, range(len(curves)))):
                return True
        return False
    return certify


def selftest():
    rng = np.random.default_rng(0)
    phi = rng.uniform(0, 2 * np.pi, 777)
    for w, n in (([0, 0], 2), ([0, 1] * 3 + [0, 0, 1], 3), ([0, 1, 2, 1, 0], 4)):
        a = L.braid_strand_positions(w, n, phi)
        b = braid_strand_positions_signed([(g, 1) for g in w], n, phi)
        assert np.array_equal(a, b), w
    return True
