#!/usr/bin/env python3
"""Exploratory combination check for deuteron binding scale ratios at 85 dps."""
from __future__ import annotations

import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / "substrate"))

import _path_bridge  # noqa: F401, E402
import mpmath as mp  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from codata_constants import AME_B_DEUTERON_MEV_VALIDATION, M_E_MEV  # noqa: E402
from knot_volumes import vol_at  # noqa: E402
from q_parameter import q_at  # noqa: E402

DPS = 85


def main() -> int:
    set_compute_dps(DPS)

    target = mp.mpf(str(AME_B_DEUTERON_MEV_VALIDATION))
    me = mp.mpf(str(M_E_MEV))
    q0 = q_at(DPS)
    e0 = me / (q0 * (q0 - mp.mpf(1)))
    g8 = vol_at("L6a4", dps=DPS)
    quaternion_quantum = mp.mpf("2.277455")
    kashiwara = mp.mpf(1) / mp.mpf(32)

    print(f"Target: {mp.nstr(target, 16)}")
    print(f"E0: {mp.nstr(e0, 16)}")
    print(f"me: {mp.nstr(me, 16)}")
    print(f"q0: {mp.nstr(q0, 16)}")
    print(f"g8: {mp.nstr(g8, 16)}")
    print(f"quaternion_quantum: {mp.nstr(quaternion_quantum, 16)}")
    print(f"kashiwara: {mp.nstr(kashiwara, 16)}")

    print("\n--- Testing combinations ---")
    scales = [("E0", e0), ("me", me), ("g8", g8), ("1", mp.mpf(1))]
    for name, scale in scales:
        val = quaternion_quantum * scale
        err = val / target - mp.mpf(1)
        print(f"quaternion_quantum * {name} = {mp.nstr(val, 16)} (error: {float(err):.4f})")

        val2 = quaternion_quantum * kashiwara * scale
        err2 = val2 / target - mp.mpf(1)
        print(f"quaternion_quantum * kashiwara * {name} = {mp.nstr(val2, 16)} (error: {float(err2):.4f})")

        val3 = (quaternion_quantum - kashiwara) * scale
        err3 = val3 / target - mp.mpf(1)
        print(f"(quaternion_quantum - kashiwara) * {name} = {mp.nstr(val3, 16)} (error: {float(err3):.4f})")

        val4 = quaternion_quantum * (mp.mpf(1) - kashiwara) * scale
        err4 = val4 / target - mp.mpf(1)
        print(f"quaternion_quantum * (1 - kashiwara) * {name} = {mp.nstr(val4, 16)} (error: {float(err4):.4f})")

        val5 = scale / (quaternion_quantum * kashiwara)
        err5 = val5 / target - mp.mpf(1)
        print(f"{name} / (quaternion_quantum * kashiwara) = {mp.nstr(val5, 16)} (error: {float(err5):.4f})")

        val6 = quaternion_quantum * scale / kashiwara
        err6 = val6 / target - mp.mpf(1)
        print(f"quaternion_quantum * {name} / kashiwara = {mp.nstr(val6, 16)} (error: {float(err6):.4f})")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
