#!/usr/bin/env python3
"""Thin Python facade delegating non-rigid QOU particle & slit-lattice dynamics to Rust (`qou-visualizer-cli`).

Retires the legacy hardcoded `Q0_VACUUM = 1.1097` Forward-Euler loop (flagged in
`docs/audits/2026-10-04-workplan-and-migration/TOOLS_report.md` item 5) in favor of
the symplectic Velocity-Verlet Rust engine in `crates/qou-visualizer-core` (`network` module)
anchored strictly at the `2026-11-28` proton-pinned aether modulus `q_0^{(p)}`.
"""
from __future__ import annotations

from decimal import Decimal
import json
import os
from pathlib import Path
import subprocess
from typing import Any

import numpy as np

REPO_ROOT = Path(__file__).resolve().parent.parent

# Active 2026-11-28 proton-pinned 80-dps aether modulus string (`q_0^{(p)}`):
Q0_PROTON_80DPS_STR = (
    "1.10997858275138080759166909561076887987449912187357873607281424267070900516131836"
)
VOL_BORROMEAN_80DPS_STR = "7.327724753417752"

# Exact Decimal constants (zero binary64 literal drift):
Q0_PROTON_DEC = Decimal(Q0_PROTON_80DPS_STR)

# Deprecated legacy alias preserved strictly so `simulations/q_double_slit.py` imports cleanly:
# NOTE (`2026-11-28` terminology & proton-pin ruling): `q_0` is the dimensionless aether
# deformation modulus pinned on `m_p / m_e`, NEVER the muon-to-electron mass ratio `m_mu / m_e`.
AETHER_MODULUS_REGIMES: tuple[Decimal, Decimal] = (Decimal("1"), Q0_PROTON_DEC)
M_MU_M_E_RATIOS: tuple[Decimal, Decimal] = AETHER_MODULUS_REGIMES


def _find_or_run_rust_cli(args: list[str]) -> dict[str, Any]:
    """Invoke `qou-visualizer-cli` from shared Cargo target dir or via `cargo run`."""
    target_dir = Path(os.environ.get("CARGO_TARGET_DIR", "/tmp/qou-shared-cargo-target"))
    candidates = [
        target_dir / "release" / "qou-visualizer-cli",
        target_dir / "debug" / "qou-visualizer-cli",
        REPO_ROOT / "target" / "release" / "qou-visualizer-cli",
    ]
    env = os.environ.copy()
    cargo_bin = str(Path.home() / ".cargo" / "bin")
    if cargo_bin not in env.get("PATH", ""):
        env["PATH"] = f"{cargo_bin}:{env.get('PATH', '')}"
    env.setdefault("CARGO_TARGET_DIR", str(target_dir))
    env.setdefault("CARGO_BUILD_JOBS", "2")

    for bin_path in candidates:
        if bin_path.is_file() and os.access(bin_path, os.X_OK):
            proc = subprocess.run(
                [str(bin_path), *args],
                cwd=str(REPO_ROOT),
                env=env,
                check=True,
                capture_output=True,
                text=True,
            )
            return json.loads(proc.stdout)

    proc = subprocess.run(
        [
            "cargo",
            "run",
            "--quiet",
            "--release",
            "-p",
            "qou-visualizer-core",
            "--bin",
            "qou-visualizer-cli",
            "--",
            *args,
        ],
        cwd=str(REPO_ROOT),
        env=env,
        check=True,
        capture_output=True,
        text=True,
    )
    return json.loads(proc.stdout)


def load_isotope(z: int, a: int) -> dict[str, Any]:
    """Load nuclide `(Z, A)` metadata from the canonical QOU isotope witnesses."""
    paths_to_try = [
        REPO_ROOT / "computations" / f"canonical-isotope-witness-Z{z:02d}.witness.json",
        REPO_ROOT / "computations" / f"canonical-isotope-witness-Z{z}.witness.json",
        REPO_ROOT
        / "qou-mass"
        / "src"
        / "qou_mass"
        / "data"
        / "isotopes"
        / f"canonical-isotope-witness-Z{z}.witness.json",
        REPO_ROOT
        / "qou-mass"
        / "src"
        / "qou_mass"
        / "data"
        / "isotopes"
        / f"canonical-isotope-witness-Z{z:02d}.witness.json",
    ]
    for json_path in paths_to_try:
        if json_path.exists():
            data = json.loads(json_path.read_text(encoding="utf-8"))
            for row in data.get("data", {}).get("rows", []):
                if row.get("A") == a:
                    return row
    return {"element": "C" if (z, a) == (6, 12) else "Unknown", "A": a, "Z": z, "ame_reference": {"atomic_mass_u": a}}


class DynamicSpacetimeLattice:
    """Non-rigid deformable barrier nuclide lattice backed by `qou-visualizer-core`."""

    def __init__(self, isotope_data: dict[str, Any], nodes: Any, initial_q: Decimal | str | int = Decimal("1")) -> None:
        self.isotope_data = isotope_data
        self.z = int(isotope_data.get("Z", 6))
        self.a = int(isotope_data.get("A", 12))
        self.mass = isotope_data.get("ame_reference", {}).get("atomic_mass_u", self.a)
        self.element = isotope_data.get("element", "C")
        self.nodes = np.asarray(nodes, dtype=np.float64).copy()
        self.velocities = np.zeros_like(self.nodes)
        q_init = Decimal(str(initial_q))
        self.initial_q_str = str(q_init)
        self.q_section = np.full(len(self.nodes), float(q_init), dtype=np.float64)

    def set_arbitrary_q_section(self, q_array: Any) -> None:
        arr = np.asarray(q_array, dtype=np.float64)
        if len(arr) != len(self.nodes):
            raise ValueError("q_array must match the number of lattice points.")
        self.q_section = arr


class ComplexMolecule:
    """Transiting projectile carrier (distinct from the barrier nuclide!)."""

    def __init__(
        self,
        center_position: Any,
        velocity: Any,
        projectile_species: str = "proton",
    ) -> None:
        self.center = np.asarray(center_position, dtype=np.float64).copy()
        self.velocity = np.asarray(velocity, dtype=np.float64).copy()
        self.projectile_species = projectile_species
        self.atoms_relative = np.array(
            [[0.0, 0.0, 0.0], [1e-5, 1e-5, 0.0], [-1e-5, 1e-5, 0.0]],
            dtype=np.float64,
        )

    def get_absolute_positions(self) -> np.ndarray:
        return self.atoms_relative + self.center


def evaluate_phase_state(q_avg: float, kinetic_energy: float, interaction_energy: float) -> str:
    denom = abs(interaction_energy) if abs(interaction_energy) > 0 else 1.0
    effective_ratio = (kinetic_energy / denom) * q_avg
    if effective_ratio < 0.5:
        return "Solid"
    if effective_ratio < 1.5:
        return "Liquid"
    if effective_ratio < 5.0:
        return "Gas"
    return "Plasma"


def simulate_transit(
    lattice: DynamicSpacetimeLattice,
    molecule: ComplexMolecule,
    dt: float = 0.08,
    steps: int = 200,
) -> tuple[np.ndarray, list[np.ndarray], list[np.ndarray], str, float, bool]:
    """Delegate symplectic Velocity-Verlet slit-lattice transit to `qou-visualizer-cli`."""
    del dt  # governed by symplectic `dt_fm_over_c` in `qou-visualizer-core`
    slit_slug = "au197" if lattice.z >= 70 else "c12"
    snap = _find_or_run_rust_cli(
        ["network", "slit_lattice_transit", molecule.projectile_species, str(max(1, int(steps))), slit_slug]
    )

    q_req = Decimal(lattice.initial_q_str)
    rust_nodes = snap["nodes"]
    wall_nodes = [nd for nd in rust_nodes if not nd["is_projectile"]]
    proj_node = next((nd for nd in rust_nodes if nd["is_projectile"]), rust_nodes[-1])

    lat_init = lattice.nodes.copy()
    n_wall = min(len(lattice.nodes), len(wall_nodes))
    for idx in range(n_wall):
        anc = wall_nodes[idx].get("anchor_pos") or wall_nodes[idx]["pos"]
        pos = wall_nodes[idx]["pos"]
        # Apply fm-scale symplectic recoil displacement scaled cleanly onto caller lattice coordinates:
        recoil = (np.asarray(pos, dtype=np.float64) - np.asarray(anc, dtype=np.float64)) * 1e-6
        lattice.nodes[idx] = lat_init[idx] + recoil
        if q_req <= Decimal("1"):
            lattice.q_section[idx] = 1.0
        else:
            lattice.q_section[idx] = float(wall_nodes[idx]["q_local"])

    trail = np.asarray(snap["projectile_trail_xyz"], dtype=np.float64) * 1e-4
    molecule.center = trail[-1].copy() if len(trail) > 0 else molecule.center

    ke = float(snap["kinetic_energy_mev"])
    pe = float(snap["potential_energy_mev"])
    q_avg = float(np.mean(lattice.q_section))
    phase = evaluate_phase_state(q_avg, ke, pe)
    winding = float(proj_node["accumulated_phase_rad"])
    drift = abs(float(snap["relative_energy_drift"]))
    invariant_stable = drift < 1e-4 and float(np.max(lattice.q_section)) <= float(Q0_PROTON_DEC) + 1e-12

    return trail, [lat_init, lattice.nodes.copy()], [lattice.q_section.copy()], phase, winding, invariant_stable
