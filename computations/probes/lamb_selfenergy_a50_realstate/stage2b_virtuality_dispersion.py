"""Stage 2b-i of the real-state route (see PREREGISTRATION.md, addendum 2).

Question: is the electron factor fixed by its discontinuity in the Coulomb-photon
virtuality x = k^2 = -q^2 (cut on x < 0, i.e. timelike q^2), plus the single charge
condition R(0) = 0, with NO other constant?

R(x) = x L(x), L from hep-ph/9610443 eq. (3), is used here ONLY as a check object
(it is not a proof input). It is written with manifestly even building blocks so
that its continuation to complex x is unambiguous:
    H(x) = 2 artanh(w)/w,  w^2 = x/(x+4)       ( = (s/k) ln((s+k)/(s-k)) )
    J(x) = Int_0^1 dz ln((1 + x z(1-z))/(x z)) / (1 - x z^2)   ( = Phi(k)/k )
Test: R(x) = (x/pi) Int_0^inf dt Im R(-t + i0) / (t (t + x)).
mpmath only, 30 digits; tail t > 1e7 by the asymptote Im R -> -pi/3.
"""
import json
from qou_substrate.witness import q0_stamped  # noqa: E402
import mpmath as mp
from qou_substrate._witness_io import _mpf_strict_json_default

mp.mp.dps = 30


def J(x):
    g = lambda z: mp.log((1 + x * z * (1 - z)) / (x * z)) / (1 - x * z**2)
    pts = [0, 1]
    if mp.im(x) == 0 and mp.re(x) > 1:
        pts = [0, 1 / mp.sqrt(x), 1]
    if mp.re(x) < -4:
        r = mp.sqrt(1 + 4 / mp.re(x))
        pts = [0, (1 - r) / 2, (1 + r) / 2, 1]
    return mp.quad(g, pts)


def H(x):
    w = mp.sqrt(x / (x + 4))
    return 2 * mp.atanh(w) / w


def R(x):
    lk, h, j = mp.log(x), H(x), J(x)
    L = (-mp.mpf(1) / 4 + lk / 2 + x / (1 - x) * lk / 8 - h / 2 + h / (x + 4)
         - 3 / x + 3 * h / (2 * x) + x * j / 8 + j / 2 - 2 / x * (j + lk - 1))
    return x * L


def im_cut(t):
    return mp.im(R(mp.mpc(-t, mp.mpf("1e-25"))))


T_MAX = mp.mpf(10) ** 7


def dispersive(x):
    f = lambda t: im_cut(t) / (t * (t + x))
    i = mp.quad(f, [0, mp.mpf("0.5"), 2, 4])
    i += mp.quad(lambda u: 2 * u * f(4 + u**2), [0, 1, 3, 10, 100, mp.sqrt(T_MAX)])
    i += (-mp.pi / 3) / x * mp.log(1 + x / T_MAX)
    return x / mp.pi * i


def main():
    rows, worst = [], mp.mpf(0)
    for xs in ["0.25", "2"]:
        x = mp.mpf(xs)
        a, b = R(x), dispersive(x)
        gap = abs(a - b) / abs(a)
        worst = max(worst, gap)
        rows.append({"x=k^2": xs, "R_direct": mp.nstr(a, 20),
                     "R_dispersive": mp.nstr(b, 20), "rel_gap": mp.nstr(gap, 3)})
    out = {"probe": "lamb_selfenergy_a50_realstate/stage2b_virtuality_dispersion",
           "rows": rows, "worst_rel_gap": mp.nstr(worst, 3),
           "asymptote_im_at_t=1e6": mp.nstr(im_cut(mp.mpf(10) ** 6), 12),
           "single_subtraction_suffices": bool(worst < mp.mpf("1e-10"))}
    print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
    out = q0_stamped(out, "independent", "pure QED check (electron self-energy and vacuum-polarisation dispersion); no q-deformation and no read of the q0 pin")
    with open(__file__.replace(".py", ".witness.json"), "w") as fh:
        json.dump(out, fh, indent=1, default=_mpf_strict_json_default)


if __name__ == "__main__":
    main()
