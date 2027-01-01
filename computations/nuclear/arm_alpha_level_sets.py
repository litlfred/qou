"""Pairing level sets for the six-emitter alpha half-life check, read from the model's own spectrum.

Owner card 2026-12-15 "Adopt both", redone 2026-12-22 (docs/coordination/owner-rulings.md): the doublet gaps are
9(C - 2D) and 11(C - 2D) in units of hbar*omega_0(A), and each set holds the hole level of its closure, so N = 126
needs no separate factor. Same formulas as `bcs_alpha_level_sets` in lipkin_nogami_shared_core_qbeta_qalpha_probe.py;
this module lets the older arms use them instead of typed-in levels and the factor 1/20. No measured value enters
beyond the calibrations already in the arguments.
"""

from __future__ import annotations

import mpmath as mp

from bcs_alpha_preformation_probe import solve_bcs_fermi_pair_amplitude, twice_nilsson_centroid


def derived_alpha_preformation(
    zp: int, np_: int, gap: mp.mpf, q0: mp.mpf, m_p_mev: mp.mpf, r0_fcc_fm: mp.mpf, hbar_c_mev_fm: mp.mpf
) -> mp.mpf:
    """Largest proton pair amplitude times largest neutron pair amplitude for the parent (zp, np_)."""
    one, two, four = mp.mpf(1), mp.mpf(2), mp.mpf(4)

    def qn(n: int) -> mp.mpf:
        return (q0**n - q0 ** (-n)) / (q0 - one / q0)

    c_unit = mp.sqrt(qn(2) * qn(3) / qn(4)) * (q0 - one) / two
    d_unit = (q0 - one) / (four * q0**2)
    hw = (
        mp.mpf(5) / four * (hbar_c_mev_fm**2) / (m_p_mev * r0_fcc_fm**2)
        * mp.cbrt(mp.mpf(3) / two) * mp.mpf(zp + np_) ** (-one / mp.mpf(3))
    )

    def e_of(sub: tuple[int, int, bool]) -> mp.mpf:
        return twice_nilsson_centroid(one, c_unit, d_unit, sub) / two * hw

    gap_cd = (c_unit - two * d_unit) * hw
    zero = mp.mpf(0)
    p_set = [(e_of((5, 5, True)) - e_of((5, 3, True)), 6), (zero, 4), (mp.mpf(9) * gap_cd, 5)]
    n_set = [(e_of((5, 1, False)) - e_of((6, 4, True)), 1), (zero, 5), (mp.mpf(11) * gap_cd, 6)]
    _, fp, _ = solve_bcs_fermi_pair_amplitude(p_set, zp - 82 + 12, gap)
    _, fn, _ = solve_bcs_fermi_pair_amplitude(n_set, np_ - 126 + 2, gap)
    return max(fp) * max(fn)
