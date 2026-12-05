# polynomial_q_not_applicable: input table loader; no q-polynomial logic.
"""Named inputs for compute (milestone qou-sdx0, bean sdx7).

Compute used to carry measured values (AME2020, CODATA, PDG), closed-form
constants and q₀ snapshots as decimals typed in where they were used. They now
live in `named_inputs.json`, one entry per distinct digit string, each with its
kind, source, the quantity it is, and the reference value it was identified with.

    from named_inputs import NI as _NI
    _NI.AME2020_BA_He4_MEV        # float('7.0739'): bit-identical to the old literal
    NI.entry("AME2020_BA_He4_MEV")  # the full record (kind, source, match, reference)
    NI.mpf("AME2020_BA_He4_MEV")    # the same digit string as an mpmath mpf

A value here is an input for compute. It never enters a formal proof.
Regenerate / extend with scripts/drain-literals-to-named-inputs.py.
"""
from __future__ import annotations

import json
from pathlib import Path

_TABLE = Path(__file__).resolve().parent / "named_inputs.json"


class _NamedInputs:
    def __init__(self, path: Path) -> None:
        self._inputs = json.loads(path.read_text(encoding="utf-8"))["inputs"]

    def __getattr__(self, name: str) -> float:
        try:
            return float(self._inputs[name]["value"])
        except KeyError:
            raise AttributeError(f"no named input {name!r} in {_TABLE.name}") from None

    def entry(self, name: str) -> dict:
        return dict(self._inputs[name])

    def mpf(self, name: str):
        import mpmath
        return mpmath.mpf(self._inputs[name]["value"])

    def names(self) -> list[str]:
        return sorted(self._inputs)


NI = _NamedInputs(_TABLE)
