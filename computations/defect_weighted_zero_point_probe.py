"""Defect-weighted zero-point probe: channel-information energy under the ACTUAL defect measure.

Audit-only probe (2026-07-04 audit sec 5 follow-up 2). The sec-4 probe used the bare
Plancherel measure and was refuted as a sole uniform mechanism (sign flips). This probe
replaces the measure with the physical one: the convolution-defect's own per-channel
weights

    w_lam = y_lam * (chi_free^lam - chi_atom^lam)

(the per-partition object of `binding_canonical` / conj:binding-qbeta-complex-volume),
normalized by |w|, and asks whether the channel-information energy under THAT measure

    E_defect_info = (E0/2) * sum_lam |w_lam|/Z * ln dim_q(lam),   Z = sum |w_lam|

tracks the per-isotope binding residuals r_raw = B_AME - B(q0). Channel data from the
production transfer-matrix path (tr_m_atom_zn -> chi_atom; chi_free_lr -> chi_free;
y_lambda_at -> y_lam) — fit-free, but no longer measure-naive.

Tier: shape-probe; verdict scope-(a) either way; nothing wired.
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402
import json
import sys
import time
from datetime import datetime, timezone
from pathlib import Path

_REPO = Path(__file__).resolve().parent.parent
if str(_REPO / "tools" / "qou-substrate" / "python") not in sys.path:
    sys.path.insert(0, str(_REPO / "tools" / "qou-substrate" / "python"))

from _precision import set_compute_dps  # noqa: E402
set_compute_dps(85)

import mpmath as mp
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)
from qou_substrate.witness import atomic_write_json  # noqa: E402

from phase5_n8_dim_q_table import hook_lengths  # noqa: E402
from tr_m_atom_via_transfer import tr_m_atom_zn  # noqa: E402
from chi_free_via_lr import chi_free_lr  # noqa: E402
# Frobenius route: identical values (agree to 1.3e-67 per
# chi-free-via-frobenius.witness.json) and far faster as A grows —
# 31x at 6Li, 104x at 7Li — because it needs O(A^2) cycle types where
# the LR route enumerates O(3^A) tuples.
from chi_free_via_frobenius import chi_free_frobenius  # noqa: E402
from wedderburn_jones_markov import y_lambda_at  # noqa: E402

COMPUTE_DPS = 85
DPS = 50
WITNESS_IN = Path(__file__).with_name("binding-bar-even-odd-probe.witness.json")
ISOTOPES = {_lab: _nuclide(_lab).zn for _lab in ("2H", "3H", "3He", "4He")}  # iso -> (Z, N)


def dim_q_numeric(lam: tuple[int, ...], q0: mp.mpf) -> mp.mpf:
    """Symmetric-convention q-hook quantum dimension at q0."""
    # unnormalized bracket b(h) = q^h - q^-h: the (q - q^-1) factors cancel
    # exactly between the n factorial brackets and the n hooks
    def b(h: int) -> mp.mpf:
        return q0**h - q0**(-h)
    val = mp.mpf(1)
    for k in range(1, sum(lam) + 1):
        val *= b(k)
    for h in hook_lengths(lam):
        val /= b(h)
    return val


def main() -> int:
    start = time.monotonic()
    set_compute_dps(COMPUTE_DPS)
    src = json.loads(WITNESS_IN.read_text())
    q0 = mp.mpf(src["constants"]["q_0"])
    e0 = mp.mpf(src["constants"]["E0_MeV"])

    rows = {}
    ratios_list = []
    print("  iso |  E_defect_info  |  r_raw = B_AME-B(q0) |  ratio")
    for iso, (z, nn) in ISOTOPES.items():
        _, _, chi_atom, _ = tr_m_atom_zn(z, nn, dps=COMPUTE_DPS)
        chi_free = chi_free_frobenius(z, nn, dps=COMPUTE_DPS)
        n = 3 * (z + nn)
        y = {tuple(k): mp.mpf(str(v)) for k, v in y_lambda_at(n, q0).items()}
        w = {lam: y[lam] * (chi_free.get(lam, mp.mpf(0)) - chi_atom.get(lam, mp.mpf(0)))
             for lam in y}
        zabs = mp.fsum(abs(v) for v in w.values())
        e_def = (e0 / 2) * mp.fsum(
            abs(v) / zabs * mp.log(dim_q_numeric(lam, q0)) for lam, v in w.items())
        d = src["isotopes"][iso]
        r_raw = mp.mpf(d["B_AME_MeV"]) - mp.mpf(d["B_q0_MeV"])
        ratio = e_def / r_raw if r_raw != 0 else None
        if ratio is not None:
            ratios_list.append(ratio)
        rows[iso] = {
            "Z": z, "N": nn, "strands": n,
            "E_defect_info_MeV": mp.nstr(e_def, DPS),
            "residual_raw_MeV": mp.nstr(r_raw, DPS),
            "ratio": mp.nstr(ratio, DPS) if ratio is not None else None,
        }
        from decimal import Decimal as _Dec
        _df = lambda _x: _Dec(mp.nstr(mp.mpf(_x), 18))
        print(f"  {iso:4s}|  {_df(e_def):10.3f}     |  {_df(r_raw):10.3f}          |  "
              f"{_df(ratio):8.3f}" if ratio is not None else f"  {iso}: r_raw = 0")

    tracks = bool(ratios_list
                  and all(mp.mpf(1) / mp.mpf(2) <= r <= mp.mpf(2) for r in ratios_list))
    print(f"\n  defect-weighted info candidate tracks r_raw (all in [0.5,2]): {tracks}")

    witness = {
        "description": ("Defect-weighted zero-point probe: channel-information energy "
                        "(E0/2)*sum |w|/Z * ln dim_q under the actual convolution-defect "
                        "channel weights w = y*(chi_free - chi_atom) from the production "
                        "transfer path, vs per-isotope binding residuals."),
        "audit_only": True,
        "tier": "shape-probe (fit-free; production channel weights; nothing wired)",
        "precision_dps": {"compute": COMPUTE_DPS, "serialized": DPS},
        "source_witness": WITNESS_IN.name,
        "constants": {"q_0": mp.nstr(q0, 20), "E0_MeV": mp.nstr(e0, 20)},
        "isotopes": rows,
        "verdict": {"defect_weighted_info_tracks_raw_residual": tracks},
        "timestamp": datetime.now(timezone.utc).isoformat(timespec="seconds"),
    }
    from witness_base import WitnessBuilder  # noqa: E402
    _payload = WitnessBuilder.wrap_legacy(
        "defect-weighted-zero-point-probe", witness,
        script_path=__file__, engine="mpmath", start_time=start,
    ).build()
    _payload.pop("allPassed", None)
    _payload.pop("assertions", None)
    _payload["q0Anchor"] = "proton"
    _payload["q0Value"] = str(q0)
    out = atomic_write_json(
        Path(__file__).with_name("defect-weighted-zero-point-probe.witness.json"),
        _payload,
    )
    print(f"\n  Witness: {out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
