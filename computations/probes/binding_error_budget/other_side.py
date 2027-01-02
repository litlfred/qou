"""The strong pieces of every `rows_cache.json` nucleus with its other species on the preferred sites, and both sides together.

`rows_cache.json` holds the strong pieces with the Z protons placed on the preferred sites first. Every cell weight is unchanged when
protons and neutrons are exchanged, so the other placement open to a nucleus is the one with its N neutrons there first
(QOU/Nuclear/StrongPlacementMirror.lean). A nucleus takes the better-bound of the two (owner card 2027-01-01 20:19Z), so no row
chooses a side. Run as a script to write `rows_other_side.json`; probes call `sides(r)` and take the larger binding."""
import json
import os
import sys
from multiprocessing import Pool

HERE = os.path.dirname(os.path.abspath(__file__))
COMP = os.path.abspath(os.path.join(HERE, "..", ".."))
ROWS, OTHER = os.path.join(HERE, "rows_cache.json"), os.path.join(HERE, "rows_other_side.json")
PIECES = ("edge_unc", "face", "tet", "hinge")
_other = None


def sides(r):
    """The row as cached and the same row with the other species placed first. `place` = (placed first, rest)."""
    global _other
    if _other is None:
        _other = json.load(open(OTHER))["rows"]
    z, n = r["Z"], r["N"]
    return [{**r, "place": (z, n)}, {**r, **dict(zip(PIECES, _other[f"{z},{n}"])), "place": (n, z)}]


def _pieces(job):
    a, zs = job
    comp = EV.complex_for_a(a)
    out = {}
    for z in zs:
        for k in {z, a - z}:
            p = EV._strong_pieces_at(comp, k, mp.mpf(1))  # bond share 1: the unshared edge sum
            out[(k, a - k)] = [str(p[x]) for x in "EFTH"]
    EV._comp_cache.pop(a, None)
    return out


if __name__ == "__main__":
    sys.path[:0] = [COMP, os.path.join(COMP, "substrate"), os.path.join(COMP, "..", "tools", "qou-substrate", "python")]
    import mpmath as mp
    from qou_substrate.precision import set_compute_dps
    set_compute_dps(30)
    from qou_substrate.constants import M_E_MEV, q_at
    from qou_substrate.witness import atomic_write_json
    import mass_table_comprehensive as M
    from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator

    q = q_at(30)
    EV = TetrahedralSimplicialEvaluator(q, mp.mpf(str(M_E_MEV)), M.borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"], max_a=430)
    rows = json.load(open(ROWS))["rows"]
    limit = int(sys.argv[2]) if len(sys.argv) > 2 else 10**9
    rows = [r for r in rows if r["Z"] + r["N"] <= limit]
    by = {}
    for r in rows:
        by.setdefault(r["Z"] + r["N"], set()).add(r["Z"])
    got = {}
    with Pool(int(sys.argv[1]) if len(sys.argv) > 1 else 4) as pool:
        for i, d in enumerate(pool.imap_unordered(_pieces, sorted(by.items(), reverse=True))):
            got.update(d)
            if i % 40 == 0:
                print("mass numbers done", i, len(by), flush=True)
    worst = max(abs(mp.mpf(r[x]) - mp.mpf(v)) for r in rows for x, v in zip(PIECES, got[(r["Z"], r["N"])]))
    print("cached side reproduced to", mp.nstr(worst, 3), "MeV")
    assert worst < mp.mpf(10) ** -15
    if limit == 10**9:
        atomic_write_json(OTHER, {"description": __doc__.split("\n")[0], "pieces": list(PIECES),
                                  "rows": {f"{r['Z']},{r['N']}": got[(r["N"], r["Z"])] for r in rows}})
