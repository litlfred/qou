"""Volume of the atom word's closure, averaged over its sign choices (bean qou-a3lh).

The atom word has two averaged letters (σ + σ⁻¹)/2 in each nucleon block, so it names
a family of braids. For each choice of signs the closure is a connected sum of the
block closures, and the mean over the choices is

    Vol(Z, N) = Z · V̄_p + N · V̄_n

(`QOU` Lean: `LinkVolume.linkVol_join`, `BranchMeanVolume.branch_mean_linkVol`, for
v₃ · linkVol). V̄_p and V̄_n are read from the witness of
`probes/a3lh_true_volume/block_closure_volumes.py`.

`arm="core"` counts only the confinement core (σ₀σ₁⁻¹)³ of each block, whose closure is
the Borromean rings: Vol = 8G per nucleon (`LinkVolume.borromean_linkVol`).
"""
from __future__ import annotations

import json
from pathlib import Path

import mpmath as mp

WITNESS = (Path(__file__).resolve().parent / "probes" / "a3lh_true_volume"
           / "a3lh-block-closure-volumes.witness.json")


def atom_volume(Z: int, N: int, *, arm: str = "branch_mean") -> mp.mpf:
    """Volume of the closure of the atom word with Z protons and N neutrons."""
    if arm == "core":
        return (Z + N) * 8 * mp.catalan
    if arm != "branch_mean":
        raise ValueError(f"unknown arm: {arm!r}")
    data = json.loads(WITNESS.read_text())["data"]
    return Z * mp.mpf(data["mean_volume_p"]) + N * mp.mpf(data["mean_volume_n"])
