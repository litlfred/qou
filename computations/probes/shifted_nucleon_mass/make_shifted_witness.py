"""Build the shifted-neutron-mass SCRATCH copies of the two witnesses every nucleon-mass consumer reads.

Conditional comparison only. Run it in a scratch checkout (git worktree), never in the main tree:
the scored witnesses must stay as committed. Shift: Q' = Q (1+o)^-2, o = tanh(ln q0) (PR 12524, class
OneSidedVertexNormalised, exponent 2 underived), dm = Q' - Q = -0.17020660 MeV, m_p unchanged.

Why the mass table can be shifted analytically instead of re-run (checked on the rows a partial rerun
printed: 112Nb, 89Nd, 136W, 150Rn, 275Cm): every m_* column is Z m_p + N m_n - B(K) with B independent of
m_n, so each m column moves by exactly N*dm and every B column is byte-identical.
Usage: make_shifted_witness.py  (cwd = scratch checkout root, PYTHONPATH includes tools/qou-substrate/python)"""
import json, mpmath as mp
from qou_substrate.constants import q_at
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json

def main():
    set_compute_dps()
    q = q_at(); o = mp.tanh(mp.log(q)); f = (1 + o) ** -2
    fn = "computations/m-p-substrate-identity-50dps.witness.json"
    d = json.load(open(fn)); P = d["data"]["predictions"]
    Q = mp.mpf(P["Q_beta_MeV"]); dm = Q * f - Q
    P["m_n_MeV"] = mp.nstr(mp.mpf(P["m_n_MeV"]) + dm, 40); P["Q_beta_MeV"] = mp.nstr(Q * f, 40)
    P["Delta_m_pn_MeV"] = mp.nstr(mp.mpf(P["Delta_m_pn_MeV"]) + dm, 40); P["M_N_MeV"] = mp.nstr(mp.mpf(P["M_N_MeV"]) + dm / 2, 40)
    atomic_write_json(fn, d)
    fm = "computations/mass-table-comprehensive.witness.json"
    w = json.load(open(fm)); D = w["data"]
    cols = [k for k in D["rows"][0] if k.startswith("m_") and k.endswith("_MeV") and k != "m_observed_MeV"]
    for r in D["rows"]:
        for c in cols:
            if r.get(c) not in (None, ""): r[c] = mp.nstr(mp.mpf(str(r[c])) + r["N"] * dm, 22)
    D["summary"]["m_n_pred_MeV"] = mp.nstr(mp.mpf(str(D["summary"]["m_n_pred_MeV"])) + dm, 25)
    atomic_write_json(fm, w)
    print("o", o, "f", f, "dm", dm, "columns shifted", cols)


if __name__ == "__main__":
    main()
