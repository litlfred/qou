"""The shell term must not depend on the size of the computation box (2027-01-01 audit).

Before the repair the empty box lacked the spin-orbit shift, and 16O went from 11 to 80 MeV when
the box margin went from 8 to 12 pion lengths.
"""
import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "computations"))
import nuclear_shell_term as nst  # noqa: E402

Q0 = 1.10997858275138
M_P = 938.272089


class WideBox(nst.ShellTerm):
    def _grid(self, A, k=1):
        R = nst.LAM * A ** (1.0 / 3.0)
        Rb = R + 12 * nst.LAM
        n = int(Rb * nst.NGRID_PER_FM * k)
        h = Rb / (n + 1)
        return R, h, h * nst.np.arange(1, n + 1)


@pytest.mark.parametrize("Z,N,b_pre", [(8, 8, 100.0), (20, 20, 290.0), (50, 82, 1050.0)])
def test_box_margin_does_not_matter(Z, N, b_pre):
    depth = nst.ShellTerm(M_P, Q0).e_fermi + b_pre / (Z + N)
    here = nst.ShellTerm(M_P, Q0)._delta_b_grid(Z, N, depth, 1)[0]
    wide = WideBox(M_P, Q0)._delta_b_grid(Z, N, depth, 1)[0]
    assert abs(here - wide) < 0.05


def test_empty_well_has_no_shell_levels_of_its_own():
    """At zero depth the well is the empty box: the two spectra are the same."""
    t = nst.ShellTerm(M_P, Q0)
    well, free = t._levels(40, 0.0), t._levels(40, None)
    assert abs(well[0] - free[0]).max() == 0
    assert (well[1] == free[1]).all()
