"""The A=3 Borromean cluster energy c3 (MeV), read from the producer that computes it.

Probes that compare a magnitude against c3 import it from here, so the value
follows the canonical intra-nucleon word and the Markov convention instead of a
typed-in literal. The old literal 0.297 MeV was the grouped-word,
convention-C value; at convention D the producer gives 0.1915 MeV on the
canonical borromean word (bean qou-cds5). Producer:
computations/deltalambda/borromean_h9_magnitude_lift_probe.py.
"""
from __future__ import annotations

import json
from pathlib import Path

import mpmath as mp

C3_WITNESS = (Path(__file__).resolve().parent / "deltalambda"
              / "borromean-h9-magnitude-lift.witness.json")


def c3_cluster_mev() -> mp.mpf:
    """Mean <T, 3He> atom-dressed H9 Borromean cluster c3, in MeV."""
    w = json.loads(C3_WITNESS.read_text())
    return mp.mpf(w["results"]["atom_dressed_mean"]["c3_mean_MeV"])


C3_SOURCE = "computations/deltalambda/borromean-h9-magnitude-lift.witness.json"


def c3_cluster_mev_str() -> str:
    """The same value as a decimal string, at full recorded precision."""
    w = json.loads(C3_WITNESS.read_text())
    return w["results"]["atom_dressed_mean"]["c3_mean_MeV"]
