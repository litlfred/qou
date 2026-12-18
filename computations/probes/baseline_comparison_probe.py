#!/usr/bin/env python3
import json
import sys
from pathlib import Path
import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import _path_bridge as _bridge  # noqa: E402, F401
from _precision import set_compute_dps  # noqa: E402

set_compute_dps(85)
from codata_constants import M_E_MEV, M_P_MEV_VALIDATION, Q_BETA_MEV  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402


def main():
    set_compute_dps(85)
    q_p = q_at(85)

    M_e = mp.mpf(str(M_E_MEV))
    M_p = mp.mpf(str(M_P_MEV_VALIDATION))
    Q_n = mp.mpf(str(Q_BETA_MEV))
    M_n = M_p + M_e + Q_n
    M_N_avg = (M_p + M_n) / 2

    h_p = q_p - 1 / q_p
    hbar_p = 1 - 1 / q_p
    q2_p = q_p + 1 / q_p

    X_base = (1 / mp.mpf(3)) * hbar_p**2 * h_p * q2_p
    DeltaM_Xbase = X_base * M_N_avg

    _casc_wit = json.loads((HERE.parent / "mn-delta-pn-qbeta-habiro-cascade-probe.witness.json").read_text(encoding="utf-8"))
    Q_base_N2 = mp.mpf(str(_casc_wit["data"]["Q_beta_N2_MeV"]))
    DeltaM_Qbase = Q_base_N2 + M_e
    
    print(f"DeltaM from X_baseline : {DeltaM_Xbase} MeV")
    print(f"DeltaM from Q_N2_base  : {DeltaM_Qbase} MeV")
    print(f"Diff: {DeltaM_Qbase - DeltaM_Xbase} MeV")
    print(f"Diff/DeltaM: {(DeltaM_Qbase - DeltaM_Xbase) / DeltaM_Qbase}")

if __name__ == "__main__":
    main()
