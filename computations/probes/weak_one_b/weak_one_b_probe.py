import sys, json, os
_ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../..")
sys.path.insert(0, os.path.join(_ROOT, "tools/qou-substrate/python"))
from qou_substrate.precision import set_compute_dps; set_compute_dps()
from qou_substrate.witness import atomic_write_json, q0_stamped, WitnessBuilder as _WB
import mpmath as mp
from qou_substrate.constants import q_at  # proton-pinned q0 at full precision (reference-literal ratchet)
from qou_substrate.constants import M_E_MEV_STR  # CODATA 2022 m_e (reference-literal ratchet)
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
_HERE = os.path.dirname(os.path.abspath(__file__))
q0 = q_at(mp.mp.dps); bottle = mp.mpf("878.4"); Vpdg = mp.mpf("0.97373"); gl = mp.mpf("1.2630")
qn = lambda k, b: (b**k - b**-k)/(b - 1/b)
def g(arm, b):
    r = qn(3, b)/qn(2, b)**2
    return mp.mpf(5)/3*r if arm == "5/3" else (3 - 4/qn(3, b))*r
def V2(b): h = b - 1/b; return qn(2, b)**2/(qn(2, b)**2 + 4*h**2)
_W = json.load(open(os.path.join(_ROOT, "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json")))["data"]
_M = _W["free_neutron_lifetime_matrix"]; _B = _W["inner_gamma_w_radiative_box"]
_arm = {"5/3": "sym3_5_over_3_axial_arm", "sharedG": "shared_g_qcg_axial_arm"}
tau0 = {k: mp.mpf(str(_M[v]["outer_plus_inner_delta_rv"]["tau_n_pred_s"])) for k, v in _arm.items()}
tauR1 = {k: mp.mpf(str(_M[v]["outer_plus_inner_plus_born_delta_rc_lambda"]["tau_n_pred_s"])) for k, v in _arm.items()}
born = {"5/3": mp.mpf(str(_B["delta_RC_lambda_born_sym3"])), "sharedG": mp.mpf(str(_B["delta_RC_lambda_born_shared_g"]))}
def tau(arm, b, read, fscale=1):
    lam = lambda bb: g(arm, bb)*(1 + (born[arm] if read == "R1" else 0))
    t0 = tauR1[arm] if read == "R1" else tau0[arm]
    return t0*V2(q0)*(1+3*lam(q0)**2)/(V2(b)*(1+3*lam(b)**2))*fscale
me = mp.mpf(M_E_MEV_STR); al = 1/mp.mpf("137.035999084")
def f0(D):
    # closed form of int_1^W0 sqrt(W^2-1) W (W0-W)^2 dW
    W0 = D/me; r = mp.sqrt(W0*W0-1)
    return W0**4*r/30 - 3*W0**2*r/20 + W0*mp.acosh(W0)/4 - 2*r/15
_FF_CACHE = {}
def fF(D):
    """Certified Fermi phase-space integral via substitution W = cosh(u) and
    dyadic ball-arithmetic flint.acb.integral (with Stirling tail on [0, 2^-16])."""
    key = mp.nstr(D, 30)
    if key in _FF_CACHE:
        return _FF_CACHE[key]
    import flint
    acb, arb, ctx = flint.acb, flint.arb, flint.ctx
    prev = ctx.prec
    ctx.prec = 256
    try:
        W0 = arb(mp.nstr(D / me, 50))
        u0 = W0.acosh()
        al_a = arb(mp.nstr(al, 50))
        R_a = arb(mp.nstr(mp.mpf("0.84") / mp.mpf("386.15926796"), 50))
        gam_a = (1 - al_a * al_a).sqrt()
        pi_a = arb.pi()
        pref = 2 * (1 + gam_a) * (2 * R_a) ** (2 * gam_a - 2) / ((2 * gam_a + 1).gamma() ** 2)
        def integrand(u, analytic):
            ch = u.cosh()
            sh = u.sinh()
            y = al_a * ch / sh
            iy = acb(0, 1) * y
            log_g = pi_a * y + (gam_a + iy).lgamma() + (gam_a - iy).lgamma()
            return pref * (sh ** (2 * gam_a)) * ch * ((W0 - ch) ** 2) * log_g.exp()
        u_lo = arb(1) / (1 << 16)
        def tail_integrand(u, analytic):
            ch = u.cosh()
            sh = u.sinh()
            return pref * 2 * pi_a * (al_a ** (2 * gam_a - 1)) * sh * (ch ** (2 * gam_a)) * ((W0 - ch) ** 2)
        tot = acb.integral(tail_integrand, acb(0), acb(u_lo), rel_tol=2**-60).real
        pts = [u_lo]
        v = u_lo * 2
        while v < u0:
            pts.append(v)
            v = v * 2
        pts.append(u0)
        for a, b in zip(pts[:-1], pts[1:]):
            tot = tot + acb.integral(integrand, acb(a), acb(b), rel_tol=2**-60).real
        val = mp.mpf(tot.str(25, radius=False))
    finally:
        ctx.prec = prev
    _FF_CACHE[key] = val
    return val
cells = {"exp": mp.mpf("1.293332"), "one_sided": mp.mpf("1.289137"), "scored": mp.mpf("1.459343")}
out = {"T3": {}}
for k, D in cells.items():
    out["T3"][k] = {"f0": mp.nstr(f0(D), 10), "fF": mp.nstr(fF(D), 10)}
sc = {}
for k in ("one_sided", "scored"):
    sc[k] = {"f0": f0(cells["exp"])/f0(cells[k]), "fF": fF(cells["exp"])/fF(cells[k])}
    out["T3"][k]["tau_scale_f0"] = mp.nstr(sc[k]["f0"], 7); out["T3"][k]["tau_scale_fF"] = mp.nstr(sc[k]["fF"], 7)
out["T3"]["sanity_fF_over_f0_exp"] = mp.nstr(fF(cells["exp"])/f0(cells["exp"]), 6)
out["T3"]["sanity_1.6887_over_f0_exp"] = mp.nstr(mp.mpf("1.6887")/f0(cells["exp"]), 6)
def scan(arm, read, fs):
    inside = lambda b: abs(mp.sqrt(V2(b))-Vpdg)/Vpdg <= mp.mpf("0.0025") and abs(tau(arm, b, read, fs)-bottle) <= bottle/100
    grid = [mp.mpf("1.00001")] + [mp.mpf(1) + mp.mpf(i)/10000 for i in range(1, 2001)]
    flags = [inside(b) for b in grid]
    if not any(flags): return None
    def edge(lo, hi):  # lo outside, hi inside (or reverse): narrow the boundary to 1e-12
        in_lo = inside(lo)
        for _ in range(60):
            mid = (lo+hi)/2
            if inside(mid) == in_lo: lo = mid
            else: hi = mid
        return (lo+hi)/2
    i0 = flags.index(True); i1 = len(flags)-1-flags[::-1].index(True)
    lo = edge(grid[i0-1], grid[i0]) if i0 > 0 else grid[0]
    hi = edge(grid[i1], grid[i1+1]) if i1 < len(grid)-1 else grid[-1]
    return (mp.nstr(lo, 8), mp.nstr(hi, 8), sum(flags))
def bV():
    # b at which the model's V_ud equals the PDG value (comparison only). Closed form:
    # with x = b - 1/b, V2 = (x^2 + 4)/(5x^2 + 4), so x^2 = 4(1 - v^2)/(5v^2 - 1).
    x = mp.sqrt(4*(1 - Vpdg**2)/(5*Vpdg**2 - 1)); return (x + mp.sqrt(x*x + 4))/2
bv = bV(); out["bV"] = mp.nstr(bv, 8); out["V_at_bV"] = mp.nstr(mp.sqrt(V2(bv)), 8)
out["T1"] = {}; out["T2"] = {}
for arm in tau0:
    for read in ("R0", "R1"):
        out["T1"][f"{arm}_{read}_expEndpoint"] = scan(arm, read, 1)
        out["T1"][f"{arm}_{read}_oneSided_f0"] = scan(arm, read, sc["one_sided"]["f0"])
        out["T1"][f"{arm}_{read}_oneSided_fF"] = scan(arm, read, sc["one_sided"]["fF"])
        t = tau(arm, bv, read)
        out["T2"][f"{arm}_{read}"] = {"tau_at_bV": mp.nstr(t, 7), "rel_vs_bottle": mp.nstr((t-bottle)/bottle, 4),
            "g_A_at_bV": mp.nstr(g(arm, bv), 6), "g_A_vs_lattice": mp.nstr((g(arm, bv)-gl)/gl, 4),
            "tau_q0": mp.nstr(tau(arm, q0, read), 7)}
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
atomic_write_json(os.path.join(_HERE, "weak_one_b.witness.json"), _WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"), indent=1)
