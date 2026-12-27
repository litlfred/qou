#!/usr/bin/env python3
"""Volume-free per-unit test of the proton 12 (bean qou-b3sp, scope a).

Preregistration: docs/audits/2026-12-27-proton-twelve-volume-free-premise.md
(committed in f86dc726ae before this probe existed).

A per-unit rule gives each unit u of a closed braid word a fixed mass eps,
normalised by the electron word: n_u(e) * eps = m_e.  Its proton constant is
c_u = 2 * n_u(beta_Bor) / n_u(e) in units of m_e.  Exact arithmetic only
(integers and Fraction); no q, no measured value.
"""
from __future__ import annotations

import json
from fractions import Fraction
from pathlib import Path

# Letters (generator index, sign); B_3 generators sigma_0, sigma_1.
ELECTRON = [(0, +1), (1, +1), (0, +1)]                # sigma0 sigma1 sigma0
BETA_BOR = [(0, +1), (1, -1)] * 3                     # (sigma0 sigma1^-1)^3
N_STRANDS = 3


def permutation(word):
    """Underlying permutation of a braid word, as a tuple image of range(n)."""
    perm = list(range(N_STRANDS))
    for i, _ in word:
        perm[i], perm[i + 1] = perm[i + 1], perm[i]
    return tuple(perm)


def components(word):
    """Number of components of the closure = number of cycles of the permutation."""
    perm, seen, cycles = permutation(word), set(), 0
    for s in range(N_STRANDS):
        if s not in seen:
            cycles += 1
            while s not in seen:
                seen.add(s)
                s = perm[s]
    return cycles


def counts(word):
    return {
        "crossing": len(word),
        "abs_writhe": abs(sum(e for _, e in word)),
        "strand": N_STRANDS,
        "component": components(word),
    }


PREDICTED = {  # preregistered table: (n_beta, n_e, c_normalised, c_unnormalised)
    "crossing": (6, 3, Fraction(4), 12),
    "abs_writhe": (0, 3, Fraction(0), 0),
    "strand": (3, 3, Fraction(2), 6),
    "component": (3, 2, Fraction(3), 6),
}


def main() -> int:
    nb, ne = counts(BETA_BOR), counts(ELECTRON)
    rows, checks = [], []
    for u, (pb, pe, pc, pc2) in PREDICTED.items():
        c_norm = Fraction(2 * nb[u], ne[u])
        c_raw = 2 * nb[u]
        ok = (nb[u], ne[u], c_norm, c_raw) == (pb, pe, pc, pc2)
        checks.append(ok)
        rows.append({"unit": u, "n_beta_Bor": nb[u], "n_electron": ne[u],
                     "c_normalised": str(c_norm), "c_unnormalised": c_raw,
                     "hit": c_norm == 12, "matches_prediction": ok})
        print(f"{u:11s} n(beta)={nb[u]} n(e)={ne[u]} c={c_norm} c'={c_raw} "
              f"{'OK' if ok else 'DIFFERS'}")
    hits = [r["unit"] for r in rows if r["hit"]]
    verdict = "hit: " + ", ".join(hits) if hits else "null"
    print("verdict:", verdict)
    out = {
        "probe": "proton_twelve_per_unit_probe",
        "bean": "qou-b3sp",
        "preregistration": "docs/audits/2026-12-27-proton-twelve-volume-free-premise.md",
        "prereg_commit": "f86dc726ae",
        "scope": "a",
        "arithmetic": "exact (int, Fraction)",
        "permutations": {"electron": permutation(ELECTRON),
                         "beta_Bor": permutation(BETA_BOR)},
        "rows": rows,
        "all_predictions_held": all(checks),
        "verdict": verdict,
    }
    Path(__file__).with_name("proton_twelve_per_unit_probe.out.json").write_text(
        json.dumps(out, indent=2) + "\n")
    return 0 if all(checks) else 1


if __name__ == "__main__":
    raise SystemExit(main())
