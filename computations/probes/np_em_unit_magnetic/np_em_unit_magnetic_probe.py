#!/usr/bin/env python3
"""EM energy unit of m_n − m_p, and the sign of the magnetic term (issue #11053).

Pre-registration: PREREGISTRATION.md in this directory (committed f0dcb9859 before this file).
Beans qou-tcl1, qou-tcl3, qou-mbfv.

Exact arithmetic for every charge-spin factor (Fractions over an explicit 64-dim
spin ⊗ flavour space). Energies are mpmath at 50 dps from the corpus's own mpf values.
No float.
"""
from fractions import Fraction as F
from itertools import product
import sys
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1]))          # computations/
import coulomb_energy as ce                         # noqa: E402
import _path_bridge  # noqa: E402, F401
from q_parameter import Q_MP                        # noqa: E402  (proton pin)
import canonical_mass as cm                         # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

with mp.workdps(max(50, mp.mp.dps)):
    QU, QD = F(2, 3), F(-1, 3)
    checks = []


    def check(name, ok, detail=""):
        checks.append((name, bool(ok), detail))
        print(("PASS " if ok else "FAIL ") + name + ("  " + detail if detail else ""))


    def mpq(fr):
        return mp.mpf(fr.numerator) / fr.denominator


    # ── M1: charge-spin factors on the S = 1/2 nucleon, built from scratch ──────
    # One strand = (spin s ∈ {+,−}) ⊗ (flavour f ∈ {u,d}). Three strands: 64 basis states.
    # Nucleon = the totally symmetric spin-flavour state of S = 1/2, Sz = +1/2 and the given
    # flavour content (colour antisymmetry makes spin-flavour ⊗ space symmetric; space is 0s).
    STR = list(product("+-", "ud"))
    BASIS = list(product(STR, repeat=3))


    def symmetrise(vec):
        out = {}
        for perm in [(0, 1, 2), (0, 2, 1), (1, 0, 2), (1, 2, 0), (2, 0, 1), (2, 1, 0)]:
            for k, a in vec.items():
                kk = tuple(k[p] for p in perm)
                out[kk] = out.get(kk, F(0)) + a
        return {k: v for k, v in out.items() if v != 0}


    def spin_pair_dot(vec, a, b):
        """⟨σ_a·σ_b⟩-action: σ_a·σ_b = 2·P_ab^spin − 1."""
        out = {}
        for k, amp in vec.items():
            out[k] = out.get(k, F(0)) - amp
            kl = list(k)
            sa, fa = kl[a]
            sb, fb = kl[b]
            kl[a], kl[b] = (sb, fa), (sa, fb)
            kk = tuple(kl)
            out[kk] = out.get(kk, F(0)) + 2 * amp
        return out


    def inner(u, v):
        return sum(u.get(k, F(0)) * a for k, a in v.items())


    def charge(f):
        return QU if f == "u" else QD


    def nucleon(flav):
        # seed: two like quarks spin-up/up paired to spin 1, odd quark spin-down, plus the
        # Sz=+1/2 partners; the S=1/2 projection is done by the spin-raising-free combination
        # 2|↑↑↓⟩ − |↑↓↑⟩ − |↓↑↑⟩ on the (like, like, odd) positions, then symmetrised.
        like = "u" if flav.count("u") == 2 else "d"
        odd = "d" if like == "u" else "u"
        seed = {}
        for coef, spins in [(2, "++-"), (-1, "+-+"), (-1, "-++")]:
            k = ((spins[0], like), (spins[1], like), (spins[2], odd))
            seed[k] = seed.get(k, F(0)) + coef
        v = symmetrise(seed)
        n = inner(v, v)
        return v, n


    def factors(flav):
        v, n = nucleon(flav)
        coul = F(0)
        mag = F(0)
        for a, b in [(0, 1), (0, 2), (1, 2)]:
            # charges are diagonal: weight each basis component by Q_aQ_b
            for k, amp in v.items():
                coul += amp * amp * charge(k[a][1]) * charge(k[b][1])
            sv = spin_pair_dot(v, a, b)
            mag += sum(v.get(k, F(0)) * amp * charge(k[a][1]) * charge(k[b][1]) for k, amp in sv.items())
        # total spin check: Σ_{a<b} σ_a·σ_b = 2S(S+1) − 9/2 = −3 for S = 1/2
        tot = F(0)
        for a, b in [(0, 1), (0, 2), (1, 2)]:
            tot += inner(v, spin_pair_dot(v, a, b))
        return coul / n, mag / n, tot / n


    Cp, Mp, Tp = factors("uud")
    Cn, Mn, Tn = factors("udd")
    check("M1 state is S=1/2 (Σσ·σ = −3) for p and n", Tp == -3 and Tn == -3)
    check("M1 Coulomb factors p 0, n −1/3", Cp == 0 and Cn == F(-1, 3), f"p {Cp}, n {Cn}")
    check("M1 magnetic factors p 4/3, n 1", Mp == F(4, 3) and Mn == 1, f"p {Mp}, n {Mn}")
    dC, dM = Cn - Cp, Mn - Mp
    check("M1 both n−p factors −1/3", dC == F(-1, 3) and dM == F(-1, 3))

    # ── M2: sign. H_C = +α ΣQQ/r ; H_M = −(2πα/3) ΣQQ σ·σ δ/(m m) ──────────────
    # ΔE_C = α·dC·⟨1/r⟩, ΔE_M = −(2πα/3)·dM·⟨δ⟩/m². With dC = dM = −1/3 < 0:
    #   ΔE_C < 0 for every ⟨1/r⟩ > 0, ΔE_M > 0 for every ⟨δ⟩ > 0, m > 0.
    # Hydrogen sanity of the operator sign: Q_aQ_b = −1, triplet σ·σ = +1 → E_M > 0 (triplet up).
    hyd = -(2 * mp.pi / 3) * (-1) * 1
    check("M2 operator sign reproduces hydrogen (triplet above singlet)", hyd > 0)
    check("M2 sign: ΔE_C coefficient < 0, ΔE_M coefficient > 0", dC < 0 and -dM > 0,
          "magnetic opposes Coulomb in m_n − m_p")

    # ── M3: H-cell at c = q0^2 (Conditional on CellFibreSteps + SharedCellCoulomb) ─
    ALPHA_HC = ce.alpha_em_hbar_c_mev_fm()
    f0 = ce.shape_factor(1)


    def em_coulomb_np(c):
        r_rms = mp.sqrt(mp.mpf(3) / 5) * c * ce.LAMBDA_BAR_PI_FM
        return f0 * 2 * mpq(dC) * ALPHA_HC / r_rms        # ordered-pair convention: 2·dC


    c_q2 = Q_MP ** 2
    EC_q2 = em_coulomb_np(c_q2)
    EC_1 = em_coulomb_np(mp.mpf(1))
    check("M3 reproduces #10962 arm A at c=1 (−0.4558312608)",
          abs(EC_1 - mp.mpf("-0.4558312608")) < mp.mpf("1e-9"), mp.nstr(EC_1, 12))
    check("M3 c = q0^2 gives ≈ −0.3700 MeV", abs(EC_q2 - mp.mpf("-0.3700")) < mp.mpf("5e-4"), mp.nstr(EC_q2, 12))

    # ── U: unit reduction. α·m_N·⟨λ̄_N/r⟩ = α·m_π·⟨λ̄_π/r⟩ on the same geometry ──
    mN = cm.nucleon_mass_mev("p") if hasattr(cm, "nucleon_mass_mev") else cm.proton_mass_mev()
    mN = mp.mpf(str(mN))
    HBARC = ce.HBAR_C_MEV_FM
    lam_N = HBARC / mN
    alpha = ALPHA_HC / HBARC
    r_rms_q2 = mp.sqrt(mp.mpf(3) / 5) * c_q2 * ce.LAMBDA_BAR_PI_FM
    inv_r = f0 / r_rms_q2                                  # ⟨1/r⟩ in the corpus convention, fm^-1
    via_N = alpha * mN * (2 * mpq(dC)) * (lam_N * inv_r)
    via_pi = alpha * (HBARC / ce.LAMBDA_BAR_PI_FM) * (2 * mpq(dC)) * (ce.LAMBDA_BAR_PI_FM * inv_r)
    check("U two units give one energy (≤1e-40 MeV)", abs(via_N - EC_q2) < mp.mpf("1e-40") and abs(via_pi - EC_q2) < mp.mpf("1e-40"))
    form_N = lam_N * inv_r
    form_pi = ce.LAMBDA_BAR_PI_FM * inv_r

    # ── M4: magnitude arm (Gaussian 0s, strand mass m_N/3) — readings, not claims ──
    b = r_rms_q2 * mp.sqrt(mp.mpf(2) / 3)                  # single-particle rms = √(3/2)·b
    m_q = mN / 3
    lam_q = HBARC / m_q
    # Gaussian: ρ_rel(0) = (4π b²)^{-3/2}, ⟨1/r⟩_rel = 1/(√π b); ratio = −1/(12 (b/λ̄_q)²)
    ratio_mag = -(lam_q / b) ** 2 / 12
    check("M4 ratio ≈ −0.027", abs(ratio_mag - mp.mpf("-0.027")) < mp.mpf("0.003"), mp.nstr(ratio_mag, 10))
    EM_mag = ratio_mag * EC_q2
    total = EC_q2 + EM_mag
    check("M4 ΔE_M ≈ +0.010 MeV", abs(EM_mag - mp.mpf("0.010")) < mp.mpf("0.002"), mp.nstr(EM_mag, 10))
    check("M5 total stays above −0.37 MeV (short of band)", total > mp.mpf("-0.37") and abs(total) < mp.mpf("0.58"),
          mp.nstr(total, 10))

    # break-even: magnetic would have to exceed 2|ΔE_C| to flip the total; it is never helping
    print(f"\n  EM Coulomb (c=q0^2)  = {mp.nstr(EC_q2, 10)} MeV")
    print(f"  EM magnetic (arm)    = {mp.nstr(EM_mag, 10)} MeV")
    print(f"  EM total (arm)       = {mp.nstr(total, 10)} MeV")
    print(f"  form factors: <λ̄_π/r> = {mp.nstr(form_pi, 10)}, <λ̄_N/r> = {mp.nstr(form_N, 10)}")
    print("  literature QED part (comparison only): -0.58 / -1.00 / -1.30 MeV")

    out = {
        "description": "EM energy unit reduction and magnetic-term sign for m_n - m_p (issue #11053)",
        "preregistration": "computations/probes/np_em_unit_magnetic/PREREGISTRATION.md (f0dcb9859)",
        "q0_anchor": "proton",
        "charge_spin_factors": {"coulomb": {"p": str(Cp), "n": str(Cn)}, "magnetic": {"p": str(Mp), "n": str(Mn)}},
        "c_q0sq": mp.nstr(c_q2, 30),
        "EM_coulomb_np_c_q0sq_MeV": mp.nstr(EC_q2, 30),
        "form_factor_lambda_pi_over_r": mp.nstr(form_pi, 30),
        "form_factor_lambda_N_over_r": mp.nstr(form_N, 30),
        "magnetic_arm": {"shape": "Gaussian 0s (reading)", "strand_mass": "m_N/3 (reading)",
                         "ratio_to_coulomb": mp.nstr(ratio_mag, 30), "EM_magnetic_MeV": mp.nstr(EM_mag, 30),
                         "EM_total_MeV": mp.nstr(total, 30)},
        "checks": [{"name": n, "pass": ok, "detail": d} for n, ok, d in checks],
    }
    atomic_write_json(HERE / "np_em_unit_magnetic_probe.result.json", out, indent=2, ensure_ascii=False)
    print(f"\n{sum(ok for _, ok, _ in checks)}/{len(checks)} checks pass")
