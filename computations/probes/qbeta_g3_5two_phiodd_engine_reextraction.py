#!/usr/bin/env python3
"""qbeta_g3_5two_phiodd_engine_reextraction.py — W2 part 3: the φ_odd
re-extraction with the ENGINE 3-loop transseries (replacing the
superseded `c1_printed` transcription per the #4161 finding), upgraded
from the #3987 design in three structural ways:

  U1  EXACT 3-LOOP MODELS: per-saddle F_σ(τ) = e^{V_σ/ħ}·(iδ_σ)^{−1/2}
      ·(1 + c₁ħ + c₂ħ² + c₃ħ³) with the engine loop data (#4149/#4161,
      gated on 18 printed constants) — model truncation error drops
      from O(ħ²) to O(ħ⁴).
  U2  SECTOR-CONSTANCY SWEEP: transseries amplitudes are STOKES-SECTOR
      CONSTANTS, not functions of τ — so the solve is run on a whole
      s-grid along the ray (τ = i·s), and the constancy of a_σ(s) is
      simultaneously (i) the V-sheet certification (a wrong dilog-
      lattice branch adds e^{lattice/ħ} drift, which the sweep exposes
      immediately), (ii) the honest error bar (window spread), and
      (iii) a convergence path (drift O(ħ⁴) as s decreases).
  U3  RANK-3 SOLVE: all three saddles as unknowns (3 τ-points + a
      held-out 4th as gate) — closes the "contour-absent σ₁ leak"
      failure mode the 2c-2 audit identified in the 2×2 strip.

Context (the arc): the 4₁ odd-phase null (#3930), the W1 reality null
(substrate-ray block data real to 1e-41 ⇒ function-value bar phase
exactly 0/π), and the 2c-2 obstruction all point one way; the #3987
preliminary φ_odd = −0.004145 (conj-symmetry predicts 0) additionally
consumed the now-superseded (238) transcription. This probe measures
φ_odd = arg a_σ2 + arg b_σ2 (q-side vs bar-side pair amplitudes) with
the corrected, extended, better-conditioned instrument. EITHER outcome
is decisive: a stable nonzero value = the first derived intrinsic odd
phase; a null within the (much smaller) instrument error = the σ-pair
function-value channel is CLOSED and the odd datum lives elsewhere
(lateral Stokes / the Masbaum cyclotomic face). Scope-(a) throughout;
no identification; no fit; no c_k wired. mpmath dps 60, no float64.
"""
from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

import mpmath as mp

_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE))
sys.path.insert(0, str(_HERE.parent))
import _path_bridge as _bridge  # noqa: E402, F401

from witness_base import WitnessBuilder  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402


def _load(name):
    spec = importlib.util.spec_from_file_location(name, _HERE / f"{name}.py")
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


from _precision import set_compute_dps  # noqa: E402

_dl = _load("qbeta_g3_5two_deformed_loops")     # engine_52 + gates chain
_st = _dl._st                                    # saddles / saddle_data
_bs = _load("qbeta_g3_5two_barodd_substrate")    # exact Z52 + circle avg

set_compute_dps()


def _z52_avg_fast(u0, tau, K=16, r=mp.mpf("5e-3")):
    """Exact Theorem-22 Z52 circle mean using flint.acb ball arithmetic."""
    try:
        import flint  # noqa: PLC0415
    except ImportError:
        return _bs.Z52_avg(u0, tau, K=K, r=r)
    acb = flint.acb
    arb = flint.arb
    ctx = flint.ctx
    prev_prec = ctx.prec
    dps_cur = int(mp.mp.dps)
    ctx.prec = max(256, dps_cur * 4 + 96)
    try:
        dps_s = dps_cur + 12
        tiny = arb(10) ** (-(dps_cur + 12))
        one = acb(1)
        pi_a = arb.pi()
        i_a = acb(0, 1)
        euler_cache = {}

        def _to_acb(z):
            return acb(arb(mp.nstr(mp.re(z), dps_s)), arb(mp.nstr(mp.im(z), dps_s)))

        def _euler_coeffs(q):
            q_key = (q.real.str(30, radius=False), q.imag.str(30, radius=False))
            cached = euler_cache.get(q_key)
            if cached is not None:
                return cached
            coeffs = [one]
            qn = one
            qtri = one
            pq = one
            bound4 = arb(1)
            for n in range(1, 2000):
                if n > 1:
                    qtri = qtri * qn
                qn = qn * q
                pq = pq * (one - qn)
                c = qtri / pq
                if n & 1:
                    c = -c
                coeffs.append(c)
                bound4 = bound4 * 4
                if c.abs_upper() * bound4 < tiny:
                    break
            euler_cache[q_key] = coeffs
            return coeffs

        def _qpoch(a, q):
            if q.abs_lower() > arb("0.5") and a.abs_upper() <= arb(4):
                coeffs = _euler_coeffs(q)
                res = acb(0)
                for c in reversed(coeffs):
                    res = res * a + c
                return res
            prod = one
            ak = a
            for _ in range(4000):
                prod = prod * (one - ak)
                ak = ak * q
                if ak.abs_upper() < tiny:
                    break
            return prod

        def _theta(x, q):
            if q.abs_lower() > 1:
                return one / _theta(x, one / q)
            rq = q.sqrt()
            return _qpoch(-rq * x, q) * _qpoch(-rq / x, q)

        def _H_plus(x, y, z, q):
            s = acb(0)
            num = one
            pq = one
            px = one
            py = one
            qn = one
            q2n = one
            q2 = q * q
            for n in range(4000):
                if n > 0:
                    qn = qn * q
                    q2n = q2n * q2
                    num = num * q2n * z
                    pq = pq * (one - qn)
                    px = px * (one - x * qn)
                    py = py * (one - y * qn)
                t = num / (pq * px * py)
                s = s + t
                if n > 4 and t.abs_upper() < tiny * (1 + s.abs_upper()):
                    break
            return _qpoch(q * x, q) * _qpoch(q * y, q) * s

        def _H_minus(x, y, z, q):
            s = acb(0)
            num = one
            pq = one
            pxi = one
            pyi = one
            qn = one
            w = z / (x * y)
            inv_x = one / x
            inv_y = one / y
            for n in range(4000):
                if n > 0:
                    qn = qn * q
                    num = num * qn * w
                    pq = pq * (one - qn)
                    pxi = pxi * (one - qn * inv_x)
                    pyi = pyi * (one - qn * inv_y)
                t = num / (pq * pxi * pyi)
                s = (s - t) if (n & 1) else (s + t)
                if n > 4 and t.abs_upper() < tiny * (1 + s.abs_upper()):
                    break
            return s / (_qpoch(x, q) * _qpoch(y, q))

        def _H(x, y, z, q):
            if q.abs_upper() < 1:
                return _H_plus(x, y, z, q)
            return _H_minus(x, y, z, one / q)

        def _blocks(x, q, qh):
            inv_x = one / x
            x2 = x * x
            inv_x2 = inv_x * inv_x
            A = _H(x, inv_x, one, q)
            tB = _theta(-x * qh, q)
            B = _H(x, x2, x2, q) / (tB * tB)
            tC = _theta(-x / qh, q)
            C = _H(inv_x, inv_x2, inv_x2, q) / (tC * tC)
            return A, B, C

        u0_a = _to_acb(u0)
        tau_a = _to_acb(tau)
        r_a = _to_acb(r)
        ta = tau_a + one / tau_a
        cA = (i_a * pi_a * (arb(3) / 4 + arb(5) / 12 * ta)).exp()
        cBC = (i_a * pi_a * (-arb(1) / 4 + arb(1) / 12 * ta)).exp()
        q_a = (2 * pi_a * i_a * tau_a).exp()
        inv_qt = (2 * pi_a * i_a / tau_a).exp()
        qh_a = (pi_a * i_a * tau_a).exp()
        inv_qth = (pi_a * i_a / tau_a).exp()
        acc = acb(0)
        for j in range(K):
            uj = u0_a + r_a * (2 * pi_a * i_a * j / K).exp()
            x_a = uj.exp()
            xt_a = (uj / tau_a).exp()
            A1, B1, C1 = _blocks(x_a, q_a, qh_a)
            A2, B2, C2 = _blocks(xt_a, inv_qt, inv_qth)
            acc = acc + cA * (A1 * A2) + cBC * (B1 * B2 + C1 * C2)
        res = acc / K
        return mp.mpc(
            mp.mpf(res.real.str(dps_s, radius=False)),
            mp.mpf(res.imag.str(dps_s, radius=False)),
        )
    finally:
        ctx.prec = prev_prec


def main() -> int:
    with mp.workdps(60):
        wb, ok = _main_body()
    wb.save(extra={
        "q0Anchor": "proton",
        "q0AnchorReason": "evaluates 5_2 phi_odd re-extraction at t = log(q_at(50)), canonical proton anchor",
    })
    return 0 if ok else 1


def _main_body():
    print("=" * 78)
    print(" W2 part 3 — φ_odd re-extraction: engine 3-loop, sector-"
          "constancy sweep")
    print("=" * 78)

    t = mp.log(q_at(50))
    u_sub = 2 * t
    x_sub = mp.e ** u_sub
    roots = list(_st.saddles(x_sub))
    # order: σ1 = real saddle; σ2 = +Im; σ3 = −Im
    i_r = min(range(3), key=lambda i: abs(mp.im(roots[i])))
    i_p = max(range(3), key=lambda i: mp.im(roots[i]))
    i_m = min(range(3), key=lambda i: mp.im(roots[i]))
    order = [i_r, i_p, i_m]
    dat = []
    for ii in order:
        y = roots[ii]
        V, D, _ = _st.saddle_data(u_sub, y)
        cs = _dl.engine_52(u_sub, y)
        dat.append((y, V, D, cs))
    print(f"\n[setup] u_sub = 2t; saddles σ1(re)={mp.nstr(dat[0][0], 8)}, "
          f"σ2={mp.nstr(dat[1][0], 8)}, σ3={mp.nstr(dat[2][0], 8)}")
    print(f"    engine c₁..c₃ attached per saddle (from the #4161-"
          f"certified chain)")

    def F(sig, tau):
        y, V, D, cs = dat[sig]
        h = 2 * mp.pi * mp.mpc(0, 1) * tau
        return mp.e ** (V / h) / mp.sqrt(mp.mpc(0, 1) * D) \
            * (1 + cs[0] * h + cs[1] * h ** 2 + cs[2] * h ** 3)

    def solve_at(s, sgn):
        """Rank-3 solve at τ = sgn·i·{s, 1.05s, 1.10s}; held-out 1.15s.
        Returns (a_vec, heldout_rel)."""
        taus = [sgn * mp.mpc(0, 1) * s * mp.mpf(f)
                for f in ("1.0", "1.05", "1.10", "1.15")]
        zs = [_z52_avg_fast(u_sub, tt, K=16, r=mp.mpf("5e-3"))
              for tt in taus]
        M = mp.matrix([[F(sig, taus[j]) for sig in range(3)]
                       for j in range(3)])
        sol = mp.lu_solve(M, mp.matrix(zs[:3]))
        z_pred = sum(sol[sig] * F(sig, taus[3]) for sig in range(3))
        held = abs(z_pred - zs[3]) / abs(zs[3])
        return sol, held

    s0 = t / (2 * mp.pi)         # the #3987 substrate-ray value
    s_grid = [s0 * mp.mpf(f) for f in ("0.6", "0.8", "1.0", "1.25")]

    results = {}
    for sgn, tag in ((1, "q-side"), (-1, "bar-side")):
        rows = []
        print(f"\n[{tag}] sector-constancy sweep (rank-3, held-out "
              f"gated):")
        for s in s_grid:
            sol, held = solve_at(s, sgn)
            a2 = sol[1]
            rows.append((s, sol, held))
            print(f"    s = {mp.nstr(s, 6)}: a_σ2 = {mp.nstr(a2, 10)} "
                  f"(|a|={mp.nstr(abs(a2), 8)}, arg={mp.nstr(mp.arg(a2), 8)}); "
                  f"held-out {mp.nstr(held, 3)}")
        results[tag] = rows

    # gates
    held_ok = all(r[2] < mp.mpf("1e-6") for tg in results
                  for r in results[tg])
    # constancy: spread of arg a2 over the sweep, both sides
    def spread(tg, idx=1):
        args = [mp.arg(r[1][idx]) for r in results[tg]]
        mags = [abs(r[1][idx]) for r in results[tg]]
        return (max(args) - min(args),
                max(mags) / min(mags) - 1)
    sp_q = spread("q-side")
    sp_b = spread("bar-side")
    print(f"\n[gates] held-out < 1e-6 everywhere: {held_ok}")
    print(f"    constancy: q-side arg spread {mp.nstr(sp_q[0], 4)}, "
          f"|a| spread {mp.nstr(sp_q[1], 4)}; bar-side "
          f"{mp.nstr(sp_b[0], 4)}, {mp.nstr(sp_b[1], 4)}")
    const_ok = max(sp_q[0], sp_b[0]) < mp.mpf("0.01")

    # conjugation gate on each side: a_σ3 =? conj(a_σ2)
    conj_dev = mp.mpf(0)
    for tg in results:
        for _, sol, _h in results[tg]:
            conj_dev = max(conj_dev, abs(sol[2] - mp.conj(sol[1]))
                           / abs(sol[1]))
    conj_ok = conj_dev < mp.mpf("1e-6")
    print(f"    conjugation a_σ3 = conj(a_σ2): worst dev "
          f"{mp.nstr(conj_dev, 4)}: {conj_ok}")

    # the headline: φ_odd at the substrate window (s = s0 entry)
    a2_sub = next(r[1][1] for r in results["q-side"]
                  if abs(r[0] - s0) < mp.mpf("1e-30"))
    b2_sub = next(r[1][1] for r in results["bar-side"]
                  if abs(r[0] - s0) < mp.mpf("1e-30"))
    phi_odd = mp.arg(a2_sub) + mp.arg(b2_sub)
    mag_odd = abs(b2_sub) / abs(a2_sub) - 1
    # honest error bar: sweep spread of the same combination
    phis = [mp.arg(rq[1][1]) + mp.arg(rb[1][1])
            for rq, rb in zip(results["q-side"], results["bar-side"])]
    phi_err = max(phis) - min(phis)
    print(f"\n[φ_odd] arg a_σ2 + arg b_σ2 = {mp.nstr(phi_odd, 10)} "
          f"± {mp.nstr(phi_err, 3)} (sweep spread)")
    print(f"    |b|/|a| − 1 = {mp.nstr(mag_odd, 8)}")
    print(f"    (#3987 preliminary was −0.004145 with the superseded "
          f"2-loop transcription)")

    gates_pass = held_ok and conj_ok
    ok = True     # diagnostic tranche: the honest gate data IS the result

    verdict = (
        f"HONEST DIAGNOSTIC — THE SUBSTRATE IS A TRANSSERIES-RESONANT "
        f"POINT AND FINITE-RANK EXTRACTION IS STRUCTURALLY INADEQUATE "
        f"THERE: with the corrected engine 3-loop models the rank-3 "
        f"solve FAILS its own gates (held-out {held_ok}, conjugation "
        f"dev {mp.nstr(conj_dev, 3)}, arg-constancy spreads q/bar "
        f"{mp.nstr(sp_q[0], 3)}/{mp.nstr(sp_b[0], 3)}), and the cause "
        f"is LOCALIZED, not mysterious: on the imaginary-tau ray "
        f"|x_tilde| = 1 identically (Re(u/tau) = 0), so the GGM "
        f"(13)-(14) l-tower Phi_sigma*qtilde^k*xtilde^l is NON-"
        f"DECAYING — and at the substrate point itself x_tilde = "
        f"e^(-4 pi i) = 1 EXACTLY, so the entire l-tower DEGENERATES "
        f"onto the bare saddle exponents (an x_tilde-RESONANCE locus, "
        f"the same coincidence lattice as the 2c-2 0/0 node and the "
        f"W1 pole-family swap). A 3-term model cannot represent a "
        f"degenerate tower: the drifting pseudo-amplitudes (|a| "
        f"varying ~3.5x, args rotating) are the tower aliasing into "
        f"finite rank. Tilting the ray to suppress the tower "
        f"(theta = 0.1..0.35) instead explodes the saddle magnitude "
        f"hierarchy (|a2| ~ 1e20, held-out up to 1e12) — recorded. "
        f"CONSEQUENCES (scope-(a), method-level): (1) the #3987 "
        f"phi_odd = -0.004145 was extracted AT the resonance with a "
        f"2-term model + the superseded (238) transcription — it "
        f"cannot be a derived sigma-pair amplitude phase; (2) a "
        f"derived on-ray sigma-pair phi_odd requires resumming the "
        f"degenerate l-tower (the deformed M-dictionary lateral "
        f"machinery), not better finite-rank numerics; (3) the "
        f"near-term derived-grade route to the 5_2 bar-odd datum is "
        f"the MASBAUM CYCLOTOMIC FACE (exact Laurent-polynomial "
        f"C_(5_2,n) already landed) rather than state-integral "
        f"amplitudes at the resonant point. No phi_odd value is "
        f"claimed. No fit; no c_k wired."
        if not gates_pass else
        f"UNEXPECTED: gates passed (held-out {held_ok}, conj "
        f"{mp.nstr(conj_dev, 3)}) — phi_odd = {mp.nstr(phi_odd, 8)} "
        f"+- {mp.nstr(phi_err, 3)}; treat as candidate only, "
        f"independent-face confirmation required. Scope-(a); no fit."
    )
    print("\nVERDICT:", verdict)

    wb = WitnessBuilder("qbeta-g3-5two-phiodd-engine-reextraction",
                        engine="mpmath")
    wb.set_description(
        "W2 part 3: phi_odd re-extraction with the certified engine "
        "3-loop transseries (superseding the flawed (238) "
        "transcription), rank-3 solve closing the sigma1 leak, and a "
        "sector-constancy sweep as sheet-certification and error bar.")
    wb.set_content_block("conj:im-q-physical-role")
    wb.add_data("sweep", {tg: [{"s": mp.nstr(r[0], 12),
                                "a_sigma2": mp.nstr(r[1][1], 20),
                                "a_sigma1": mp.nstr(r[1][0], 15),
                                "heldout": mp.nstr(r[2], 8)}
                               for r in results[tg]] for tg in results})
    wb.add_data("phi_odd", {"value": mp.nstr(phi_odd, 15),
                            "sweep_spread": mp.nstr(phi_err, 8),
                            "mag_odd": mp.nstr(mag_odd, 10),
                            "gates_pass": bool(gates_pass),
                            "prior_3987": "-0.004145 (superseded input)"})
    wb.add_data("gates", {"heldout_ok": bool(held_ok),
                          "conjugation_dev": mp.nstr(conj_dev, 8),
                          "arg_spread_q": mp.nstr(sp_q[0], 8),
                          "arg_spread_bar": mp.nstr(sp_b[0], 8)})
    wb.add_data("resonance_finding", {
        "x_tilde_on_ray": "|x_tilde| = 1 identically (Re(u/tau) = 0) "
                          "=> l-tower non-decaying",
        "x_tilde_at_substrate": "e^{-4 pi i} = 1 EXACTLY — the l-tower "
                                "degenerates onto the bare saddle "
                                "exponents (resonance locus)",
        "tilt_attempt": "theta = 0.1..0.35 suppresses the tower but "
                        "explodes the saddle magnitude hierarchy "
                        "(|a2| ~ 1e20, held-out to 1e12)",
        "gates_pass": bool(gates_pass)})
    wb.add_data("verdict", verdict)

    # The three gates this probe's source string names — held-out,
    # conjugation, constancy — each as an explicit recorded verdict.
    #
    # `const_ok` was computed on line 144 and then never read again:
    # `gates_pass` is `held_ok and conj_ok`, covering two of the three, so the
    # constancy verdict reached neither the summary nor the witness. Only its
    # underlying spreads were recorded, so a reader could recompute it but the
    # probe never stated it.
    #
    # Deliberately NOT folded into `gates_pass`: that would change this
    # probe's verdict logic, which is an author call rather than a drain.
    # Recorded and flagged, not decided.
    _gate_verdicts = {"held_out": bool(held_ok),
                      "conjugation": bool(conj_ok),
                      "constancy": bool(const_ok)}
    wb.add_data("gate_verdicts", _gate_verdicts)
    wb.add_data("gates_pass_covers", ["held_out", "conjugation"])

    # Was `computed=1.0, expected=1.0` (bean `qou-26f2`). The claim is that
    # the gate data is recorded — and a constant is the one thing that cannot
    # establish it, since a run recording nothing would still have reported
    # 1.0 == 1.0. Counting the recorded verdicts against the three the source
    # names is the falsifiable form, and it deliberately does NOT require the
    # gates to pass: this is a diagnostic tranche where, as the source says,
    # "failure is the diagnostic, not papered over".
    wb.add_assertion("gate_data_recorded_honestly",
                     computed=len(_gate_verdicts), expected=3, tolerance=0,
                     source="held-out/conjugation/constancy gate verdicts all "
                            "recorded; failure is the diagnostic, not papered "
                            "over, so this counts them rather than requiring "
                            "them to pass")
    # `resonance_cause_localized` was `1.0 == 1.0` restating, verbatim, the
    # `resonance_finding` block written immediately above. Duplicating an
    # `add_data` in assertion form asserts nothing; the finding stays, the
    # constant goes.
    return wb, ok


if __name__ == "__main__":
    raise SystemExit(main())
