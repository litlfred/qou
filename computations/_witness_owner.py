"""Refuse to overwrite a witness another producer owns (bean qou-s5ik).

Two producer families write the filename family
``chi-{atom}-h{n}-at-q0-{dps}dps-matrix-m.witness.json``:

* the matrix-M mpfr backend, ``chi_at_q0_via_matrix_m_mpfr.py``;
* the lossless Rust / seminormal route, ``chi_via_rust_lossless.py`` and its
  ⁴He predecessor ``chi_4he_via_rust_lossless.py``.

They compute the same quantity by different routes, and before this guard
whichever ran last silently owned the file: ``scriptFile`` flipped between the
two and a consumer had no way to tell which computation it was reading.

The committed caches are partitioned by atom (matrix-M owns deuteron,
tritium and helium-3; the lossless route owns helium-4, lithium-5 and
lithium-6). This guard keeps that partition: a producer may overwrite a
witness only when the witness is absent or was written by its own family.
Handing a file to the other family is a deliberate act, done by setting
``QOU_WITNESS_TAKE_OWNERSHIP=1`` for that run.
"""
from __future__ import annotations

import json
import os
from pathlib import Path

# Scripts that are one producer family for ownership purposes.
_FAMILIES = (
    frozenset({"chi_via_rust_lossless.py", "chi_4he_via_rust_lossless.py"}),
    frozenset({"chi_at_q0_via_matrix_m_mpfr.py"}),
)


def _family(script: str) -> frozenset:
    name = Path(script).name
    for fam in _FAMILIES:
        if name in fam:
            return fam
    return frozenset({name})


def check_witness_owner(out: Path, script: str) -> None:
    """Raise if ``out`` exists and was written by another producer family."""
    out = Path(out)
    if not out.exists() or os.environ.get("QOU_WITNESS_TAKE_OWNERSHIP") == "1":
        return
    try:
        recorded = json.loads(out.read_text()).get("scriptFile")
    except (OSError, ValueError):
        return  # unreadable or partial file: the producer's own resume logic decides
    if not recorded or Path(recorded).name in _family(script):
        return
    raise RuntimeError(
        f"{out.name} is owned by {recorded}, not {Path(script).name}. "
        "Both write this filename for different computations (bean qou-s5ik). "
        "Run the owning producer, or set QOU_WITNESS_TAKE_OWNERSHIP=1 to "
        "hand the file over deliberately."
    )
