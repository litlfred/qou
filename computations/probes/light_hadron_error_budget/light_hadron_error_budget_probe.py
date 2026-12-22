#!/usr/bin/env python3
"""Light-hadron error budget: where each residual comes from.

Owner, 2026-12-01: "Let's focus on small hadron masses. Detailed analysis of
where is coming from".  Audit: docs/audits/2026-12-01-light-hadron-error-budget.md.

For every light hadron the model reports a number for (ACCURACY.md Table 3.1a,
the master atlas hadron rows, the low-nucleus rows of
mass-table-comprehensive.witness.json and the F3b mass-tower impact probe) this
probe re-evaluates the formula chain from q0 alone, splits the residual into
links, and prints the exact sensitivity of the observable to each link.

Nothing here is tuned and nothing is adopted.  Measured values appear only at the
comparison boundary (the REF block below) and in the calibration inputs
(m_e, m_p/m_e, m_pi).  mpmath at 80 dps; no float64 in any reported number.

Run from the repository root:
    python3 computations/probes/light_hadron_error_budget/light_hadron_error_budget_probe.py
"""
from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
COMP = ROOT / "computations"
sys.path.insert(0, str(COMP))
import _path_bridge  # noqa: E402,F401

import mpmath as mp  # noqa: E402
from mpmath import mpf  # noqa: E402
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (bean qou-q5pf)

mp.mp.dps = 80
OUT = {}

# ---------------------------------------------------------------------------
# Comparison boundary (CODATA 2022 / PDG 2024 / AME2020).  Strings, exact.
# ---------------------------------------------------------------------------
REF = dict(
    m_e=("0.51099895069", "0.00000000016"),
    mp_over_me=(_codata_value("proton-electron mass ratio"), "0.000000032"),
    m_p=("938.27208943", "0.00000029"),
    m_n=("939.56542194", "0.00000048"),
    m_mu=("105.6583755", "0.0000023"),
    m_pi=("139.57039", "0.00018"),
    m_K=("493.677", "0.013"),
    alpha_inv=("137.035999177", "0.000000021"),
)
R = {k: (mpf(v), mpf(s)) for k, (v, s) in REF.items()}
m_e = R["m_e"][0]
Q_EXP = R["m_n"][0] - R["m_p"][0] - m_e          # 0.78233355931 MeV
DNP_EXP = R["m_n"][0] - R["m_p"][0]               # 1.29333251 MeV
RKPI_EXP = R["m_K"][0] / R["m_pi"][0]

VOL41 = mpf("2.0298832128193072500424051085490405718833786150605995840349782135531949525164880")


def qint(q, n):
    return (q ** n - q ** (-n)) / (q - 1 / q)


def hbar(q):
    return (q - 1) / q


def trM_bor(q):                        # BorromeanMarkovTrace.lean, convention D
    h = q - 1 / q
    return abs((4 + h ** 2 - 3 * h ** 4 - h ** 6) / (h ** 2 + 4))


def F_bor(q):
    return trM_bor(q) * qint(q, 3) * qint(q, 2) / q ** 3


def proton_ratio(q, N12=mpf(12), two=mpf(2)):
    """m_p/m_e = 2 (Vol(4_1)/hbar_q^2) F_Bor - 12  (the q0 pin)."""
    return two * VOL41 / hbar(q) ** 2 * F_bor(q) - N12


def ppb(pred, ref):
    return (pred / ref - 1) * mpf(10) ** 9


def s(x, n=16):
    return mp.nstr(x, n)


# ---------------------------------------------------------------------------
# 0. The q0 pin
# ---------------------------------------------------------------------------
def solve_q0(target, **kw):
    return mp.findroot(lambda q: proton_ratio(q, **kw) - target, mpf("1.11"))  # measured-inverse: q0 pin solved from the measured m_p/m_e (CAL-2)


q0 = solve_q0(R["mp_over_me"][0])
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
assert abs(q0 / mpf(Q_50_DIGIT_STR) - 1) < mpf("1e-45"), "q0 pin does not reproduce Q_50"
dratio_dq = mp.diff(lambda q: proton_ratio(q), q0)
sig_q0 = R["mp_over_me"][1] / abs(dratio_dq)
dq_d12 = 1 / dratio_dq                     # d q0 / d(integer 12), from F(q)-12 = target
h0 = q0 - 1 / q0
hb0 = hbar(q0)
OUT["q0"] = dict(q0=s(q0, 60), sigma_q0_from_mp_over_me=s(sig_q0, 6),
                 rel_sigma_q0_ppb=s(sig_q0 / q0 * mpf(10) ** 9, 6),
                 dq0_d_integer12=s(dq_d12, 10),
                 dq0_d_ratio=s(1 / dratio_dq, 10),
                 h=s(h0, 30), hbar_q=s(hb0, 30))

# muon pin (held): m_mu/m_e = Vol/hbar^2 ; the two pins differ by the "12"
q_mu = mp.findroot(lambda q: VOL41 / hbar(q) ** 2 - R["m_mu"][0] / m_e, q0)  # measured-inverse: muon pin from the measured m_mu/m_e
N12_needed_for_mu = 2 * (R["m_mu"][0] / m_e) * F_bor(q_mu) - R["mp_over_me"][0]
OUT["q0"]["q_mu_pin"] = s(q_mu, 30)
OUT["q0"]["q_mu_minus_q0_rel_ppb"] = s((q_mu / q0 - 1) * mpf(10) ** 9, 8)
OUT["q0"]["integer_12_needed_for_muon_consistency"] = s(N12_needed_for_mu, 12)


def at_both_pins(fn):
    a, b = fn(q0), fn(q_mu)
    return a, b, (b / a - 1) * mpf(10) ** 9


# ---------------------------------------------------------------------------
# 1. Q_beta, m_n, Delta m_np  (owner D1 = A, 2026-11-20)
#    Q_beta = |eps(V^3)| * E0_tower
#    eps(V^3) = (q^2-1) P(q) / (q^4 (q^2+1)^3)        (Lean QOU.QBeta.FlavourWeightSplit)
#             = -h * tr_W(V^3) / [2]^3,  tr_W(V^3) = 3 - h^4 [3]  (FlavourSplitWordShare)
#    E0_tower = m_e / (q(q-1)) / (1 - hbar^2)           (qbeta_e0.canonical)
# ---------------------------------------------------------------------------
def eps_V3(q):
    P = q ** 12 - 3 * q ** 10 + 3 * q ** 8 - 5 * q ** 6 + 3 * q ** 4 - 3 * q ** 2 + 1
    return (q ** 2 - 1) * P / (q ** 4 * (q ** 2 + 1) ** 3)


def eps_factored(q):
    h = q - 1 / q
    return -h * (3 - h ** 4 * qint(q, 3)) / qint(q, 2) ** 3


def E0_order0(q, me=m_e):
    return me / (q * (q - 1))


def tower_factor(q):
    return 1 / (1 - hbar(q) ** 2)


def Qbeta(q, me=m_e):
    return abs(eps_V3(q)) * E0_order0(q, me) * tower_factor(q)


assert abs(eps_V3(q0) - eps_factored(q0)) < mpf("1e-70"), "eps factorisation fails"
Qp = Qbeta(q0)
_MP_SUBSTRATE = json.loads((ROOT / "computations" / "m-p-substrate-identity-50dps.witness.json").read_text())
assert abs(Qp - mpf(_MP_SUBSTRATE["data"]["predictions"]["Q_beta_MeV"])) < mpf("1e-24"), Qp  # read, not retyped
F_req = Q_EXP / Qp
links = dict(
    h_prefactor=h0,
    word_trace_3=mpf(3),
    word_share_1_minus_h4_3_over_3=1 - h0 ** 4 * qint(q0, 3) / 3,
    inv_bracket2_cubed=1 / qint(q0, 2) ** 3,
    E0_order0_MeV=E0_order0(q0),
    tower_1_over_1_minus_hbar2=tower_factor(q0),
)
prod = mp.fprod(links.values())
assert abs(prod - Qp) < mpf("1e-70")
ln_gap = mp.log(Q_EXP / Qp)
# what each link alone would have to be multiplied by to close the gap: F_req (same for all);
# the informative quantities are the exponents a normalisation would need.
k_bracket2 = 3 - mp.log(F_req) / mp.log(qint(q0, 2))   # [2]^k in place of [2]^3
# Q_beta(q) decreases from its q -> 1+ limit (3/4) m_e: h*3/[2]^3 ~ 6(q-1)/8, E0 ~ m_e/(q-1).
# The first q > 1 with Q_beta = Q_exp lies past the zero of eps (P(q) = 0), far from q0.
Q_classical_limit = Qbeta(1 + mpf(10) ** -40)
assert abs(Q_classical_limit / m_e - mpf(3) / 4) < mpf("1e-30")
q_eps_zero = mp.findroot(lambda q: eps_V3(q), (mpf("1.5"), mpf("2")), solver="anderson")
q_close = mp.findroot(lambda q: Qbeta(q) - Q_EXP, (q_eps_zero + mpf("0.01"), mpf("2.5")), solver="anderson")  # measured-inverse: q where Q_beta equals the measured value (diagnostic)
dlnQ_dlnq = mp.diff(lambda x: mp.log(Qbeta(mp.e ** x)), mp.log(q0))
sig_Q_from_q0 = Qp * abs(dlnQ_dlnq) * sig_q0 / q0
sig_Q_from_me = Qp * R["m_e"][1] / m_e           # direct m_e (E0) leg only
Q0, Qmu, Qshift = at_both_pins(Qbeta)
# q = 1 / O(h) split (reproduces QOU/QBeta/QBetaErrorBudget.lean, 2026-11-21):
#   Q_beta = (3/4) m_e * A1 * A2 * A3 * A4,  each A_i -> 1 as q -> 1
#   A1 = (q+1)/(2 q^2)   [h * E0_order0 / m_e = (q+1)/q^2, = 2 at q = 1]
#   A2 = 8/[2]^3         [global [2]^3 normalisation]
#   A3 = 1 - h^4[3]/3    [word share of tr_W(V^3)]
#   A4 = 1/(1-hbar^2)    [tower]
A = dict(A1_scale_times_h=(q0 + 1) / (2 * q0 ** 2), A2_bracket2_cubed=8 / qint(q0, 2) ** 3,
         A3_word_share=1 - h0 ** 4 * qint(q0, 3) / 3, A4_tower=tower_factor(q0))
assert abs(mpf(3) / 4 * m_e * mp.fprod(A.values()) - Qp) < mpf("1e-70")
classical_gap = (Q_EXP / m_e) / (mpf(3) / 4)
qdef_gap = F_req / classical_gap
OUT["Qbeta_split"] = dict(
    classical_factor_needed=s(classical_gap, 15),
    O_h_factor_needed=s(qdef_gap, 15),
    share_of_log_gap_classical_pct=s(mp.log(classical_gap) / ln_gap * 100, 8),
    A={k: s(v, 18) for k, v in A.items()},
    log_share_of_gap_pct={k: s(-mp.log(v) / ln_gap * 100, 8) for k, v in A.items()},
)
OUT["Qbeta"] = dict(
    pred_MeV=s(Qp, 25), exp_MeV=s(Q_EXP, 15), rel_err_pct=s((Qp / Q_EXP - 1) * 100, 12),
    F_required=s(F_req, 15), ln_gap=s(ln_gap, 15),
    links={k: s(v, 20) for k, v in links.items()},
    link_log_share_of_prediction={k: s(mp.log(abs(v)), 12) for k, v in links.items()},
    word_share_effect_pct=s((links["word_share_1_minus_h4_3_over_3"] - 1) * 100, 10),
    tower_effect_pct=s((links["tower_1_over_1_minus_hbar2"] - 1) * 100, 10),
    pred_order0_E0_MeV=s(Qp / tower_factor(q0), 20),
    exponent_k_of_bracket2_needed=s(k_bracket2, 15),
    q_needed_to_close=s(q_close, 20),
    Q_classical_limit_over_me=s(Q_classical_limit / m_e, 20),
    Q_exp_over_me=s(Q_EXP / m_e, 20),
    q_eps_zero=s(q_eps_zero, 20),
    mp_over_me_at_q_needed=s(proton_ratio(q_close), 15),
    dlnQ_dlnq=s(dlnQ_dlnq, 15),
    sigma_from_q0_MeV=s(sig_Q_from_q0, 6), sigma_from_me_MeV=s(sig_Q_from_me, 6),
    muon_pin_shift_ppb=s(Qshift, 10),
)

mp_pred = m_e * proton_ratio(q0)
mn_pred = mp_pred + m_e + Qp
dnp_pred = mn_pred - mp_pred
dmn = mn_pred - R["m_n"][0]
OUT["m_n"] = dict(
    pred_MeV=s(mn_pred, 25), exp_MeV=s(R["m_n"][0], 15), err_ppm=s(ppb(mn_pred, R["m_n"][0]) / mpf(1000), 12),
    delta_MeV=s(dmn, 15),
    budget_MeV=dict(m_p_leg=s(mp_pred - R["m_p"][0], 6), m_e_leg="0 (input)",
                    Qbeta_leg=s(Qp - Q_EXP, 15)),
    sigma_pred_MeV=s(mp.sqrt((m_e * R["mp_over_me"][1]) ** 2 + R["m_e"][1] ** 2 * (1 + R["mp_over_me"][0]) ** 2
                             + sig_Q_from_q0 ** 2), 6),
)
X = (q0 - 1) ** 2 * (1 - q0 ** -4) / 3
mn_flavour = mp_pred * (1 + X / (1 - X / 2))
OUT["m_n"]["unscored_alternatives"] = dict(
    flavour_split_X_route_ppm=s(ppb(mn_flavour, R["m_n"][0]) / mpf(1000), 10),
    order0_E0_route_ppm=s(ppb(mp_pred + m_e + Qp / tower_factor(q0), R["m_n"][0]) / mpf(1000), 10),
)
OUT["Delta_m_np"] = dict(
    pred_MeV=s(dnp_pred, 20), exp_MeV=s(DNP_EXP, 15), rel_err_pct=s((dnp_pred / DNP_EXP - 1) * 100, 12),
    budget_MeV=dict(m_e_leg="0 (input)", Qbeta_leg=s(Qp - Q_EXP, 15)),
    sign_note="Delta m_np = m_e + Q_beta > 0 by construction (Q_beta = |eps| E0); "
              "the sign of eps flips with K <-> K^-1, |eps| does not",
)

# ---------------------------------------------------------------------------
# 2. m_K / m_pi  (Selected)
#    R^2 = [3][4] + (alpha/pi)(1 + log(1 + hbar_q))
# ---------------------------------------------------------------------------
from meson_em_sinh_closed_form import alpha_em_inv_derived  # noqa: E402


def alpha_inv_formB(q):
    h2 = (q - 1 / q) ** 2
    T = q * qint(q, 9) * qint(q, 10) + mpf(8) / (12 * mp.pi)
    H = qint(q, 2) / (8 * mp.pi)
    roots = mp.polyroots([-H * h2, H, T, -1], maxsteps=200, extraprec=2 * mp.mp.prec)
    aB = min([mp.re(r) for r in roots if abs(mp.im(r)) == 0 and mp.re(r) > 0],
             key=lambda r: abs(r - mpf("0.0073")))
    return 1 / aB


def core(q):
    return qint(q, 3) * qint(q, 4)


def em_factor(q):
    return 1 + mp.log(1 + hbar(q))


def rkpi(q, ainv):
    return mp.sqrt(core(q) + em_factor(q) / (ainv * mp.pi))


a_cs = mpf(alpha_em_inv_derived(q0))
a_B = alpha_inv_formB(q0)
a_exp = R["alpha_inv"][0]
arms = {"cs_tower": a_cs, "form_B": a_B, "codata": a_exp}
rk = {k: rkpi(q0, v) for k, v in arms.items()}
R_core = mp.sqrt(core(q0))
EM = em_factor(q0) / (a_B * mp.pi)
# sensitivities on the ratio, in ppb per unit
dlnR_dlnq = mp.diff(lambda x: mp.log(rkpi(mp.e ** x, alpha_inv_formB(mp.e ** x))), mp.log(q0))
dlnR_dlnq_fixed_alpha = mp.diff(lambda x: mp.log(rkpi(mp.e ** x, a_B)), mp.log(q0))
dlnR_dalphainv = mp.diff(lambda a: mp.log(rkpi(q0, a)), a_B)
dlnR_dlnEM = EM / (2 * rk["form_B"] ** 2)
# change of the EM addend that closes the residual, relative
err_B = ppb(rk["form_B"], RKPI_EXP)
need_EM_rel = -(err_B * mpf(10) ** -9) / dlnR_dlnEM
need_core_ratio_ppb = -2 * err_B          # on R^2 core-only lever (same lever as EM in absolute R^2)
OUT["mK_over_mpi"] = dict(
    exp=s(RKPI_EXP, 15),
    pred_by_alpha_arm={k: s(v, 20) for k, v in rk.items()},
    err_ppb_by_alpha_arm={k: s(ppb(v, RKPI_EXP), 10) for k, v in rk.items()},
    alpha_inv_by_arm={k: s(v, 18) for k, v in arms.items()},
    core_only=s(R_core, 20), core_only_err_ppb=s(ppb(R_core, RKPI_EXP), 12),
    EM_addend_on_R2=s(EM, 18), EM_factor=s(em_factor(q0), 18),
    EM_lift_ppb=s(ppb(rk["form_B"], R_core), 12),
    dlnR_dlnq_total=s(dlnR_dlnq, 12), dlnR_dlnq_alpha_fixed=s(dlnR_dlnq_fixed_alpha, 12),
    dR_ppb_per_unit_alpha_inv=s(dlnR_dalphainv * mpf(10) ** 9, 12),
    dlnR_dlnEM=s(dlnR_dlnEM, 12),
    EM_relative_change_to_close=s(need_EM_rel, 10),
    q0_input_sigma_ppb=s(abs(dlnR_dlnq) * sig_q0 / q0 * mpf(10) ** 9, 6),
    exp_sigma_ppb=s(R["m_K"][1] / R["m_K"][0] * mpf(10) ** 9, 8),
    alpha_arm_spread_ppb=s(ppb(rk["cs_tower"], rk["form_B"]), 10),
    alpha_codata_vs_formB_ppb=s(ppb(rk["codata"], rk["form_B"]), 10),
    muon_pin_shift_ppb=s(ppb(rkpi(q_mu, alpha_inv_formB(q_mu)), rk["form_B"]), 10),
)
mK = rk["form_B"] * R["m_pi"][0]
OUT["m_K"] = dict(pred_MeV=s(mK, 15), err_ppb=s(ppb(mK, R["m_K"][0]), 10),
                  sigma_from_m_pi_MeV=s(rk["form_B"] * R["m_pi"][1], 6))

# look-elsewhere, recomputed: q-integer pair family {[a][b] : 1<=a<=b<=12}
target2 = RKPI_EXP ** 2
fam = sorted(((abs(core_ab / target2 - 1), a, b) for a in range(1, 13) for b in range(a, 13)
              for core_ab in [qint(q0, a) * qint(q0, b)]))
OUT["mK_over_mpi"]["scan_family_top3"] = [(f"({a},{b})", s(d * mpf(10) ** 6, 8) + " ppm") for d, a, b in fam[:3]]

# ---------------------------------------------------------------------------
# 3. Gell-Mann--Okubo deviation ratio (dimensionless; sign Derived, magnitude Open)
#    (4M_K - 3M_eta - M_pi)/(M_pi - M_eta) = -((q-1)/(q+1))^2,  M = m^2 on the meson octet
# ---------------------------------------------------------------------------
gmo_pred = -((q0 - 1) / (q0 + 1)) ** 2
mK_av = (mpf("493.677") + mpf("497.611")) / 2
mpi_av = (2 * mpf("139.57039") + mpf("134.9768")) / 3
meta = mpf("547.862")
gmo_obs = (4 * mK_av ** 2 - 3 * meta ** 2 - mpi_av ** 2) / (mpi_av ** 2 - meta ** 2)
OUT["GMO_meson"] = dict(pred=s(gmo_pred, 15), obs_isospin_avg=s(gmo_obs, 12),
                        pred_over_obs=s(gmo_pred / gmo_obs, 10))

# ---------------------------------------------------------------------------
# 4. Light nuclei: nuclear mass residual = N*Delta(m_n) - Delta(B)  (exact split)
# ---------------------------------------------------------------------------
mt = json.loads((COMP / "mass-table-comprehensive.witness.json").read_text())["data"]["rows"]
nuc = {}
for r in mt:
    if r["A"] in (2, 3) and r["atom"] in ("D", "T"):
        m_pred = mpf(r["m_approx_MeV"]); m_obs = mpf(r["m_observed_MeV"])
        dB = mpf(r["B_pred_MeV"]) - mpf(r["B_AME_MeV"])
        Np = r["N"]; Zp = r["Z"]
        recon = Zp * (mp_pred - R["m_p"][0]) + Np * dmn - dB
        nuc[r["atom"]] = dict(m_pred=r["m_approx_MeV"], m_obs=r["m_observed_MeV"],
                              delta_MeV=s(m_pred - m_obs, 10),
                              neutron_leg_MeV=s(Np * dmn, 10), binding_leg_MeV=s(-dB, 10),
                              reconstruction_MeV=s(recon, 10),
                              B_pred=r["B_pred_MeV"], B_AME=r["B_AME_MeV"], B_method=r["binding_method"])
OUT["light_nuclei_mass_table"] = nuc

# mass tower (provisional colour-fidelity): binding unit E0 = Q_beta(CODATA)
f3b = (COMP / "probes" / "mtower" / "f3b_low_hadron_impact_probe.out.txt").read_text().splitlines()
tow = {}
for line in f3b:
    c = [x.strip() for x in line.strip().strip("|").split("|")]
    if len(c) == 8 and c[0] in ("2H", "3H", "3He", "4He", "6Li", "7Li"):
        BA, Bc, Bs = mpf(c[1]), mpf(c[2]), mpf(c[3])
        scale = Qp / Q_EXP           # if the unit were the model's own Q_beta
        tow[c[0]] = dict(B_AME=c[1], B_code=c[2], B_swap=c[3],
                         B_code_over_AME=s(Bc / BA, 8),
                         B_code_if_unit_is_model_Qbeta=s(Bc * scale, 10),
                         ratio_if_unit_is_model_Qbeta=s(Bc * scale / BA, 8))
single = {}
for line in f3b:
    line = line.strip()
    if line.startswith("p:") or line.startswith("n:"):
        parts = line.replace("=", " ").split()
        single[parts[0][0]] = dict(code=mpf(parts[3]), swap=mpf(parts[6]))
tower_np = dict(code=single["n"]["code"] - single["p"]["code"], swap=single["n"]["swap"] - single["p"]["swap"])
OUT["mass_tower_f3b"] = dict(rows=tow, unit_scale_model_over_CODATA=s(Qp / Q_EXP, 15),
                             tower_n_minus_p_MeV={k: s(v, 10) for k, v in tower_np.items()},
                             tower_n_minus_p_in_units_of_Qbeta_CODATA={k: s(v / Q_EXP, 10) for k, v in tower_np.items()})

if __name__ == "__main__":
    print(json.dumps(OUT, indent=1, ensure_ascii=False, default=_mpf_strict_json_default))
    atomic_write_json(Path(__file__).with_suffix(".out.json"), OUT, indent=1, ensure_ascii=False)
