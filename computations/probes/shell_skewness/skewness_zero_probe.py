"""Production arm with one skewness in every use of the closed shell table.

The production arm uses skewness 4 in the binding and in Q_alpha and skewness 0 in Q_beta. This
script reruns the production script unchanged except for the two lines that build the tables, with
the same skewness K in both, and writes the medians. It changes no production file.

Usage: python3 skewness_zero_probe.py K
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
NUCLEAR = HERE.parents[1] / "nuclear"
SCRIPT = NUCLEAR / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
WITNESS = NUCLEAR / "lipkin-nogami-shared-core-qbeta-qalpha.witness.json"
ARM = "arm_4_combined_ln_shared_hf_pauli_y1"


def main() -> int:
    k = int(sys.argv[1])
    src = SCRIPT.read_text(encoding="utf-8")
    for old, new in (
        ("sh_tbl_sym = build_shell_table(zero)", f"sh_tbl_sym = build_shell_table(mp.mpf({k}))"),
        ("sh_tbl_skew4 = build_shell_table(four)", f"sh_tbl_skew4 = build_shell_table(mp.mpf({k}))"),
    ):
        if src.count(old) != 1:
            raise SystemExit(f"production script changed: {old!r}")
        src = src.replace(old, new)
    space = {"__name__": "production_with_one_skewness", "__file__": str(SCRIPT)}
    sys.path.insert(0, str(NUCLEAR))
    exec(compile(src, str(SCRIPT), "exec"), space)
    kept = {}

    class Builder(space["WitnessBuilder"]):
        def add_data(self, key, value, *args, **kwargs):
            kept[key] = value
            return super().add_data(key, value, *args, **kwargs)

        def save(self, *args, **kwargs):
            return "not written"

    space["WitnessBuilder"] = Builder
    space["main"]()
    keys = [
        "binding_2548_median_pct", "rest_mass_2548_median_pct", "qalpha_1051_median_pct",
        "qalpha_heavy_A_ge_150_median_pct", "qalpha_midheavy_150_to_209_median_pct",
        "wkb_6_emitter_median_abs_dex", "qbeta_1009_canonical_median_pct",
        "qbeta_1009_two_mass_subtraction_median_pct",
    ]
    ref = json.loads(WITNESS.read_text(encoding="utf-8"))["data"]["ablation_arms"][ARM]
    new = kept["ablation_arms"][ARM]
    out = {
        "skewness_everywhere": k,
        "arm": ARM,
        "medians": {key: {"production": ref[key], "one_skewness": new[key]} for key in keys},
        "half_life_log10_error": {
            n: {"production": ref["benchmarks_6_heavy_alpha"][n]["dex_prolate_BCS"],
                "one_skewness": v["dex_prolate_BCS"]}
            for n, v in new["benchmarks_6_heavy_alpha"].items()
        },
    }
    path = HERE / f"skewness-{k}-everywhere.json"
    path.write_text(json.dumps(out, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(out, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
