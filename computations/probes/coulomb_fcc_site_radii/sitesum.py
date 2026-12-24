"""Site-sum Coulomb energy and charge radius on the first A sites of the site-centred FCC ball.

See PREREGISTRATION.md (pushed before this file). mpmath throughout. Reuses the site ordering and the
smeared-Yukawa pair kernel of `coulomb_lattice_strand_sum` (PR #11819), so S(A) agrees with #12608.
"""
from __future__ import annotations

import sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[2]
sys.path.insert(0, str(_ROOT / "computations" / "probes" / "coulomb_lattice_strand_sum"))
sys.path.insert(0, str(_ROOT / "computations" / "probes" / "coulomb_alpha_one_radius"))
import lattice_strand_sum_probe as L  # noqa: E402

P = L.P
mp = P.mp
A_MAX = 320


def constants():
    """λ̄_π, ħc, α (Form B at the proton pin), q₀, ƛ_p. Same sources as #11819 / #12608."""
    q0 = P.q_at(dps=P.WORK_DPS)
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    aq = 1 / P.ALPHA.solve_form_b_alpha_inv(q0)
    # m_p is the calibration pin (the proton anchors q0), so ƛ_p is not an independent measured input.
    m_p = P.codata("proton mass energy equivalent in MeV").value
    return {"q0": q0, "hbar_c": hbar_c, "lam": lam, "aq": aq, "lam_p": hbar_c / m_p}


def spreads(C):
    """Yukawa range a of each premise arm; r_p^2 = 6 a^2."""
    return {"Y_half": C["lam"] / 2, "Y4": 4 * C["lam_p"] / mp.sqrt(6), "Y0": mp.mpf(0)}


def spacings(C):
    return {"D2": mp.mpf(3) / 2 * C["lam"], "D1": C["lam"], "D3": C["q0"] ** 2 * C["lam"]}


def cumulative_tables(a_max: int = A_MAX):
    """For A = 1..a_max: pair-distance multiset (squared, lattice units, NN distance sqrt2) and
    the point second moment sum_i |x_i - xbar|^2 in lattice units^2."""
    pts = L.fcc_ball(a_max)
    assert len(pts) == a_max
    cnt: dict[int, int] = {}
    cnts, m2 = [None], [None]
    sx = [0, 0, 0]
    sxx = 0
    for k in range(a_max):
        p = pts[k]
        for j in range(k):
            s = sum((p[i] - pts[j][i]) ** 2 for i in range(3))
            cnt[s] = cnt.get(s, 0) + 1
        sx = [sx[i] + p[i] for i in range(3)]
        sxx += sum(c * c for c in p)
        A = k + 1
        cnts.append(dict(cnt))
        # sum |x - xbar|^2 = sum|x|^2 - |sum x|^2 / A
        m2.append(mp.mpf(sxx) - mp.mpf(sum(c * c for c in sx)) / A)
    return cnts, m2


class SiteSum:
    def __init__(self, a_max: int = A_MAX):
        self.C = constants()
        self.cnts, self.m2 = cumulative_tables(a_max)
        self._v: dict = {}

    def _V(self, s, d, a):
        key = (s, d, a)
        if key not in self._v:
            self._v[key] = L.V(d * mp.sqrt(mp.mpf(s) / 2), a, self.C["aq"], self.C["hbar_c"])
        return self._v[key]

    def S(self, A, d, a):
        if A < 2:
            return mp.mpf(0)
        return mp.fsum(n * self._V(s, d, a) for s, n in self.cnts[A].items())

    def E_C(self, Z, A, d, a):
        """Isospin-averaged site-sum Coulomb energy, MeV."""
        if Z < 2 or A < 2:
            return mp.mpf(0)
        return mp.mpf(Z * (Z - 1)) / (A * (A - 1)) * self.S(A, d, a)

    def R_pt(self, A, d):
        """Point rms radius about the centroid, fm (lattice NN distance sqrt2 -> d)."""
        return d / mp.sqrt(2) * mp.sqrt(self.m2[A] / A)

    def R_ch(self, A, d, a):
        return mp.sqrt(self.R_pt(A, d) ** 2 + 6 * a ** 2)

    def c_E(self, A, d, a):
        """c at which the uniform point ball (3/5) Z(Z-1) a hbar c / (c lam A^1/3) equals the site sum."""
        ball_c1 = mp.mpf(3) / 5 * self.C["aq"] * self.C["hbar_c"] / (self.C["lam"] * mp.cbrt(A))
        per_zz = self.S(A, d, a) / (A * (A - 1))  # E_C / (Z(Z-1))
        return ball_c1 / per_zz if per_zz else mp.nan

    def c_R(self, A, d, a):
        return self.R_ch(A, d, a) / (mp.sqrt(mp.mpf(3) / 5) * self.C["lam"] * mp.cbrt(A))
