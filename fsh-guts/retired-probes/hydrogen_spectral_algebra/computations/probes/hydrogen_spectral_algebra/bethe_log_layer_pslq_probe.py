"""L1-L3: is ln k0 in the dilog (Bloch-Wigner) layer or the Gamma/gamma layer?

Preregistered: docs/audits/hydrogen-spectral-algebra/2026-12-19-bloch-and-layer-preregistration.md.
Scope (a). mpmath only. Inputs are the so(4,2) values of bethe_log_so42_probe.py
(1S at dps 75, printed to 70 digits; 2S at dps 55, printed to 50 digits).
A relation counts only if its residual falls by the full precision gain at the next step."""
import json, os
import mpmath as mp
L1S = "2.98412855576549761075977709001379796997518056617002000481592613924065766230675532868606"
# ^ series value (bethe_log_series_probe.py at dps 95, Levin); the old so(4,2) value was cut at phi = 40
#   and wrong from the 17th digit, which invalidated the first L1-L3 run (see findings doc).
L2S = "2.81176989312056351521974278594163615072535298"   # so(4,2), cutoff fixed, dps 50

def dilog_basis():
    l2, l3 = mp.log(2), mp.log(3)
    return [("1", mp.mpf(1)), ("ln2", l2), ("ln3", l3), ("pi^2", mp.pi**2), ("ln2^2", l2**2),
            ("ln2ln3", l2 * l3), ("ln3^2", l3**2), ("Li2(1/3)", mp.polylog(2, mp.mpf(1) / 3)),
            ("Li2(1/4)", mp.polylog(2, mp.mpf(1) / 4)), ("Cl2(pi/3)", mp.clsin(2, mp.pi / 3)),
            ("G", mp.catalan), ("zeta3", mp.zeta(3))]

def gamma_basis():
    g, l2 = mp.euler, mp.log(2)
    return [("1", mp.mpf(1)), ("gamma", g), ("ln2", l2), ("ln3", mp.log(3)), ("lnpi", mp.log(mp.pi)),
            ("gamma ln2", g * l2), ("gamma^2", g**2), ("zeta3", mp.zeta(3)),
            ("zeta'(2)/pi^2", mp.zeta(2, derivative=1) / mp.pi**2),
            ("lnGamma(1/3)", mp.loggamma(mp.mpf(1) / 3)), ("lnGamma(1/4)", mp.loggamma(mp.mpf(1) / 4))]

def search(xstr, basis_fn, dps, H, extra=()):
    """PSLQ at dps and dps+4. A relation with x-coefficient 0 is an identity INSIDE the
    basis (the preregistered dilog basis has one); it is recorded, the last basis element
    it uses is dropped, and the search reruns, so only relations involving x are tested."""
    out = {"basis_identities": []}
    drop = set()
    while True:
        steps = {}
        for d in (dps, dps + 4):
            mp.mp.dps = d
            pairs = [("x", mp.mpf(xstr))] + [(n, mp.mpf(v)) for n, v in extra] + [(n, v) for n, v in basis_fn() if n not in drop]
            names, vals = [n for n, _ in pairs], [v for _, v in pairs]
            rel = mp.pslq(vals, maxcoeff=H, maxsteps=10**6)
            res = None if rel is None else mp.nstr(abs(mp.fsum(c * v for c, v in zip(rel, vals))), 3)
            steps[d] = {"relation": None if rel is None else {n: c for n, c in zip(names, rel) if c}, "residual": res}
        r = steps[dps]["relation"]
        if r is not None and "x" not in r and r == steps[dps + 4]["relation"]:
            out["basis_identities"].append(r)
            drop.add([n for n in names if n in r][-1])
            continue
        out.update({str(k): v for k, v in steps.items()})
        out["dropped"] = sorted(drop)
        a, b = steps[dps]["relation"], steps[dps + 4]["relation"]
        out["held_no_relation"] = not (a is not None and a == b and "x" in a)
        return out

res = {"L1_dilog_1S": search(L1S, dilog_basis, 62, 10**4),
       "L1_dilog_1S_H1e6": search(L1S, dilog_basis, 80, 10**6),
       "L2_gamma_1S": search(L1S, gamma_basis, 62, 10**4),
       "L2_gamma_1S_H1e6": search(L1S, gamma_basis, 80, 10**6),
       "L3a_dilog_2S": search(L2S, dilog_basis, 37, 10**2, extra=[("lnk0_1S", L1S)]),
       "L3b_gamma_2S": search(L2S, gamma_basis, 37, 10**2, extra=[("lnk0_1S", L1S)])}
json.dump(res, open(os.path.splitext(os.path.abspath(__file__))[0] + ".out.json", "w"), indent=1, default=str)
print(json.dumps(res, indent=1, default=str))
