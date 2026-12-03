#!/usr/bin/env python3
"""Controlled QOU Double-Slit & Deformable Slit-Lattice Simulation (`qou-visualizer-core` CLI wrapper).

Delegates both the 600 eV Bach et al. (2013) double-slit cross-check and the symplectic
non-rigid `^12C` slit-lattice transit to the pure-Rust `qou-visualizer-cli` engine.
"""
from __future__ import annotations

import os
from pathlib import Path
import sys

SIM_DIR = Path(__file__).resolve().parent
if str(SIM_DIR) not in sys.path:
    sys.path.insert(0, str(SIM_DIR))

import numpy as np

from q_dynamics_engine import (  # noqa: E402
    AETHER_MODULUS_REGIMES,
    ComplexMolecule,
    DynamicSpacetimeLattice,
    Q0_PROTON_80DPS_STR,
    _find_or_run_rust_cli,
    load_isotope,
    simulate_transit,
)

# Configurable macroscopic layout [m] for lattice projection plot:
D = 0.5e-3
d = 0.1e-3
w = 0.05e-3
OUTPUT_PATH = str(SIM_DIR / "q_double_slit_output.png")


def create_double_slit_nodes() -> list[list[float]]:
    """Generate initial barrier lattice coordinates around both slits."""
    nodes: list[list[float]] = []
    for x_center in (D / 2.0, -D / 2.0):
        for y_offset in np.linspace(-d / 2.0, d / 2.0, 5):
            for z_offset in np.linspace(0.0, w, 2):
                nodes.append([float(x_center), float(y_offset), float(z_offset)])
    return nodes


def run_simulation(save_plot: bool = True) -> dict[str, object]:
    z_material, a_material = 6, 12
    print(f"Loading barrier nuclide Z={z_material}, A={a_material} (distinct from projectile)...")
    isotope_data = load_isotope(z_material, a_material)
    print(
        f"Loaded barrier material: {isotope_data.get('element', 'C')} "
        f"(A={isotope_data.get('A', 12)}, active q_0 anchor = proton: {Q0_PROTON_80DPS_STR[:20]}...)"
    )

    ds_snap = _find_or_run_rust_cli(["double-slit", "0.0"])
    bm = ds_snap["bach_metrics"]
    print(
        f"Bach 2013 600 eV cross-check (Rust SI engine): "
        f"lambda_dB={ds_snap['wavelength_pm']:.5f} pm, "
        f"Delta_theta={ds_snap['fringe_spacing_mrad']:.6f} mrad "
        f"(obs {bm['digitized_fringe_spacing_mrad']:.6f} mrad), "
        f"Pearson r={bm['pearson_r_150_bins']:.4f}"
    )

    nodes = create_double_slit_nodes()
    results: list[dict[str, object]] = []

    for q_regime in AETHER_MODULUS_REGIMES:
        print(f"\n--- Simulating symplectic slit-lattice transit (aether modulus q_0 = {q_regime}) ---")
        lattice = DynamicSpacetimeLattice(isotope_data, nodes, initial_q=q_regime)
        molecule = ComplexMolecule(
            center_position=[D / 4.0, 0.0, -1e-3],
            velocity=[0.0, 0.0, 2e2],
            projectile_species="proton",
        )
        trajectory, lat_hist, _q_hist, phase, winding, inv_stable = simulate_transit(
            lattice, molecule, steps=250
        )
        final_q_avg = float(np.mean(lattice.q_section))
        print(f"  Bounded local <q_i(x)>: {final_q_avg:.8f} (in [1, q_0])")
        print(f"  Dynamic Phase State:    {phase}")
        print(f"  Accumulated q-Phase:    {winding:.6f} rad")
        print(f"  Symplectic & Bounded:   {inv_stable}")
        results.append(
            {
                "q_regime": str(q_regime),
                "trajectory": trajectory,
                "lat_init": lat_hist[0],
                "lat_final": lattice.nodes.copy(),
                "final_q_avg": final_q_avg,
                "phase": phase,
                "winding": winding,
                "inv_stable": inv_stable,
            }
        )

    if save_plot and os.environ.get("QOU_SKIP_MATPLOTLIB") != "1":
        try:
            import matplotlib
            matplotlib.use("Agg")
            import matplotlib.pyplot as plt

            fig, axes = plt.subplots(len(results), 1, figsize=(8, 9))
            if len(results) == 1:
                axes = [axes]
            for ax, item in zip(axes, results):
                lat0 = item["lat_init"]
                lat1 = item["lat_final"]
                traj = item["trajectory"]
                ax.scatter(lat0[:, 0] * 1e3, lat0[:, 1] * 1e3, c="lightgray", s=14, label="Initial Slit Lattice")
                ax.scatter(lat1[:, 0] * 1e3, lat1[:, 1] * 1e3, c="crimson", s=14, marker="x", label="Recoiled Lattice")
                ax.plot(traj[:, 0] * 1e3, traj[:, 1] * 1e3, c="royalblue", label="Projectile Trajectory")
                ax.set_title(
                    f"q_0={item['q_regime'][:8]} | <q_local>={item['final_q_avg']:.6f} | Phase: {item['phase']}"
                )
                ax.set_xlabel("x [mm]")
                ax.set_ylabel("y [mm]")
                ax.legend(loc="lower right", fontsize=8)
                ax.grid(True)
            plt.tight_layout()
            plt.savefig(OUTPUT_PATH)
            plt.close(fig)
            print(f"\nSaved symplectic slit-lattice plot to {OUTPUT_PATH}")
        except ImportError:
            print("\nmatplotlib not installed; skipped PNG plot generation.")

    return {"bach_metrics": bm, "regimes": results}


if __name__ == "__main__":
    run_simulation()
