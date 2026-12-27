#!/usr/bin/env python3
"""Closure volumes of the nucleon blocks of the atom word (bean qou-a3lh).

Resolves the averaged letters of `mass_at_3A_proper.atom_braid_word_3A` both ways,
closes each braid, and reads the hyperbolic volume from SnapPy's quad-double
arithmetic. Preregistered in PREREGISTRATION.md, item 1.
"""
from __future__ import annotations

import itertools
import sys
import warnings
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1]))
import _path_bridge  # noqa: F401, E402

import mpmath as mp  # noqa: E402

from _precision import set_compute_dps  # noqa: E402

set_compute_dps(60)

with warnings.catch_warnings():
    warnings.simplefilter("ignore")
    import snappy  # noqa: E402

from _li_2_q_util import load_q_50dps  # noqa: E402
from mass_at_3A_proper import atom_braid_word_3A  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

DIGITS = 50


def signed_letters(Z: int, N: int, include_inter: bool = True) -> list[tuple[int, bool]]:
    """(generator with sign, averaged?) for each letter; generators count from 1."""
    q, _, _ = load_q_50dps()
    h = q - 1 / q
    out = []
    for c, d, g in atom_braid_word_3A(Z, N, q=q, include_inter=include_inter):
        d = mp.mpf(d)
        if mp.fabs(d) < mp.mpf(10) ** -30:
            out.append((g + 1, False))
        elif mp.fabs(d + h) < mp.mpf(10) ** -30:
            out.append((-(g + 1), False))
        else:
            out.append((g + 1, True))
    return out


def branches(letters: list[tuple[int, bool]]):
    slots = [i for i, (_, averaged) in enumerate(letters) if averaged]
    for signs in itertools.product((1, -1), repeat=len(slots)):
        word = [g for g, _ in letters]
        for i, s in zip(slots, signs):
            word[i] *= s
        yield signs, word


def volume(link) -> mp.mpf:
    """Volume of a hyperbolic link complement; refuses a degenerate triangulation."""
    m = link.exterior().high_precision()
    for _ in range(50):
        if m.solution_type() == "all tetrahedra positively oriented":
            return mp.mpf(str(m.volume()))
        m.randomize()
    raise RuntimeError(f"no positively oriented triangulation: {link}")


def main() -> int:
    w = WitnessBuilder("a3lh-block-closure-volumes")
    w.set_description(
        "Hyperbolic volume of the closure of each nucleon block of the atom word, for "
        "each choice of sign of its two averaged letters, and the mean over the choices.")
    w.add_parameter("snappy_version", snappy.__version__)
    means, by_signs = {}, {}
    for name, (Z, N) in (("p", (1, 0)), ("n", (0, 1))):
        rows = []
        for signs, word in branches(signed_letters(Z, N)):
            v = volume(snappy.Link(braid_closure=word))
            by_signs[name, signs] = v
            rows.append({"signs": list(signs), "braid_word": word, "volume": mp.nstr(v, DIGITS)})
            print(name, signs, mp.nstr(v, 20))
        means[name] = mp.fsum(by_signs[name, tuple(r["signs"])] for r in rows) / len(rows)
        w.add_data(f"block_{name}", rows)
        w.add_data(f"mean_volume_{name}", mp.nstr(means[name], DIGITS))
        print(f"mean {name}", mp.nstr(means[name], 30))

    core = volume(snappy.Link(braid_closure=[1, -2] * 3))
    w.add_assertion("core_closure_is_8G", computed=mp.nstr(core, DIGITS),
                    expected=mp.nstr(8 * mp.catalan, DIGITS), tolerance="1e-45",
                    unit="volume", source="LinkVolume.borromean_linkVol")

    # Whole deuteron word, bond resolved to a crossing: volumes of its connected
    # summands against the block volumes, for all 16 choices.
    worst = mp.mpf(0)
    letters = signed_letters(1, 1)
    for signs, word in branches(letters):
        p_signs, bond, n_signs = signs[:2], signs[2], signs[3:]
        if bond != 1:
            continue
        link = snappy.Link(braid_closure=word)
        link.simplify("global")
        total = mp.fsum(volume(s) for s in link.deconnect_sum())
        worst = max(worst, mp.fabs(total - by_signs["p", p_signs] - by_signs["n", n_signs]))
    w.add_assertion("deuteron_volume_is_sum_of_blocks", computed=mp.nstr(worst, 5),
                    expected="0", tolerance="1e-45", unit="volume",
                    source="LinkVolume.linkVol_join")
    print("largest deviation from additivity", mp.nstr(worst, 5))
    w.save(extra={"q0Anchor": "proton", "q0AnchorReason": "reads q_0 through _li_2_q_util.load_q_50dps() with its default anchor='proton' (q_parameter.Q_MP)"})
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
