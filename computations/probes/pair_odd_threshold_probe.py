"""Evaluate the Lean threshold `QOU.Mass.PairOddBound.pairThreshold x` at sample x.

Thread "Model JWST little red dots as aeon relics", owner 2026-11-29 ("Open PR, then do the m bound").
Lean proves: for real q > 1, x = (q - 1/q)^2, every even k > pairThreshold x gives
tr(P B^{k+1}) < 0 on the (4,2) block, i.e. every odd pair m = k + 1 past the threshold fails.
This script only evaluates that closed-form function (mpmath, 50 digits) for orientation;
nothing here enters a proof.
"""
from __future__ import annotations

import mpmath as mp

with mp.workdps(max(50, mp.mp.dps)):


    def c1(x):
        return -x**4 - 6*x**3 - 8*x**2 - 2*x + 1


    def c2(x):
        return x**7 + 8*x**6 + 20*x**5 + 15*x**4 - 10*x**3 - 12*x**2 + 8*x + 9


    def c3(x):
        return -x**8 - 9*x**7 - 27*x**6 - 30*x**5 - 3*x**4 + 2*x**3 - 24*x**2 - 18*x + 1


    def threshold(x):
        r = mp.sqrt(x * (x + 4))
        mu, nu = (-(2 + x) - r) / 2, (-(2 + x) + r) / 2
        a = (c3(x) - (mu + nu) * c2(x) + mu * nu * c1(x)) / ((1 - mu) * (1 - nu))
        b = (c3(x) - (1 + nu) * c2(x) + nu * c1(x)) / ((mu - 1) * (mu - nu))
        c = (c3(x) - (1 + mu) * c2(x) + mu * c1(x)) / ((nu - 1) * (nu - mu))
        assert b < 0
        return mp.log((abs(a) + abs(c) + 1) / (-b)) / mp.log(abs(mu))


    if __name__ == "__main__":
        xs = [("0.001", mp.mpf("0.001")), ("0.01", mp.mpf("0.01")), ("0.1", mp.mpf("0.1")),
              ("(sqrt19-3)/2 pair edge", (mp.sqrt(19) - 3) / 2), ("sqrt3-1 nucleons", mp.sqrt(3) - 1)]
        for name, x in xs:
            t = threshold(x)
            kmin = max(0, int(mp.floor(t)) + 1)
            kmin += kmin % 2
            print(f"x = {name}: threshold {mp.nstr(t, 12)}; every odd m >= {kmin + 1} fails")
