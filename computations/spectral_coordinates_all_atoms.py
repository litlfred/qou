#!/usr/bin/env python3
"""
Per-generator spectral coordinates V̂_i for any atom.

Computes the Hoefsmit seminormal eigenvalues of the per-generator
transfer matrices on V_(2,1) for any atomic braid word. These are
the spectral coordinates that enter the mass-endomorphism tower.

Generic infra — works for any (Z,N).
"""
import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import sys
import json
import time
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from witness_base import WitnessBuilder  # noqa: E402
import mpmath as mp  # noqa: E402
from _precision import fmt, set_compute_dps  # noqa: E402
from q_parameter import Q_MP  # noqa: E402
from canonical_braid_crossings import (  # noqa: E402
    atom_canonical_crossings, d_for_ctype,
)


def _eigvals_2x2_mp(M):
    """Exact 2x2 eigenvalues in high-precision mpmath via quadratic formula."""
    a, b, c, d = M[0, 0], M[0, 1], M[1, 0], M[1, 1]
    tr = a + d
    disc = mp.sqrt((a - d) ** 2 + 4 * b * c)
    return ((tr + disc) / 2, (tr - disc) / 2)


def spectral_coordinates(Z, N):
    """Compute per-generator spectral coordinates V̂_i for atom (Z,N)."""
    set_compute_dps()
    q = Q_MP
    h = q - 1 / q
    d1 = q**3 / (q**2 + 1)
    d2 = -1 / q / (q**2 + 1)
    b = mp.sqrt(q**4 + q**2 + 1) / (q**2 + 1)

    # Hoefsmit seminormal V_(2,1) of H_3. The off-diagonal generator must
    # use diagonal entries (d2, d1) — NOT (d1, d2) — to satisfy the braid
    # relation σ₀σ₁σ₀ = σ₁σ₀σ₁ (verified symbolically; the swapped form
    # fails it). The (d1, d2) ordering was a latent bug.
    I2 = mp.eye(2)
    sigma0 = mp.matrix([[q, mp.mpf(0)], [mp.mpf(0), -1 / q]])
    sigma1 = mp.matrix([[d2, b], [b, d1]])

    crossings = atom_canonical_crossings(Z, N)

    gen_products = {}
    for gen, ctype in crossings:
        sigma = sigma0 if gen % 2 == 0 else sigma1
        # Every ctype resolves through the canonical `d_for_ctype`. The
        # private if/elif this replaces had `else: M = eye(2)`, which did not
        # approximate an unrecognised crossing -- it DELETED it. When
        # `averaged_weighted` was added for the colour-weighted p-n interface
        # (qou-gdtb), every Z>=1,N>=1 atom silently lost its one interface
        # crossing from the spectral coordinate, with no error raised.
        M = sigma + d_for_ctype(ctype, h) * I2

        if gen not in gen_products:
            gen_products[gen] = mp.eye(2)
        gen_products[gen] = gen_products[gen] * M

    result = {}
    for gen in sorted(gen_products.keys()):
        eigvals = _eigvals_2x2_mp(gen_products[gen])
        V_hat = max(abs(e) for e in eigvals)
        converges = bool(V_hat < q)  # Li₂^q converges for |V| < q
        result[gen] = {
            "V_hat": V_hat,
            "eigenvalues": eigvals,
            "li2q_converges": converges,
        }

    return crossings, result


def main():
    t0 = time.perf_counter()
    atoms = [
        (1, 0, "proton"),
        (0, 1, "neutron"),
        (1, 1, "deuteron"),
        (1, 2, "tritium"),
        (2, 1, "He-3"),
        (2, 2, "He-4"),
    ]

    all_results = {}
    for Z, N, name in atoms:
        try:
            crossings, specs = spectral_coordinates(Z, N)
            n_cross = len(crossings)
            n_gen = len(specs)
            converges = all(s["li2q_converges"] for s in specs.values())
            max_V = max(s["V_hat"] for s in specs.values())

            all_results[name] = {
                "Z": Z, "N": N,
                "crossings": n_cross,
                "generators": n_gen,
                "max_V_hat": fmt(max_V),
                "li2q_all_converge": converges,
                "per_generator": {
                    str(g): {"V_hat": fmt(s["V_hat"]), "converges": s["li2q_converges"]}
                    for g, s in specs.items()
                },
            }

            status = "✓ converges" if converges else "✗ DIVERGES"
            print(f"{name:10s} (Z={Z},N={N}): {n_cross} crossings, "
                  f"{n_gen} gens, max V̂={mp.nstr(max_V, 6)} {status}")
        except Exception as e:
            print(f"{name:10s}: ERROR — {e}")

    wb = WitnessBuilder("spectral-coordinates-all-atoms", start_time=t0)
    wb.data["atoms"] = all_results
    wb.data["finding"] = (
        "Li₂^q blow-up tower DIVERGES for A≥2 (max V̂ > 1 for deuteron+). "
        "The binding energy formula B = m_e × C_knot × |sum| uses the "
        "interface operator, NOT the Li₂^q blow-up expansion. "
        "C_knot = 35/6 + 2ℏ² (0.015%) is an empirical identification; "
        "its derivation requires the interface operator's eigenvalue "
        "structure, not the Li₂^q convergent series."
    )
    wb.add_assertion(
        "proton_converges",
        computed=1 if all_results.get("proton", {}).get("li2q_all_converge") else 0,
        expected=1,
        tolerance=0,
    )
    wb.save()
    print(f"\n✓ Witness: spectral-coordinates-all-atoms.witness.json")


if __name__ == "__main__":
    main()
