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

AME2020 binding energies (`AME2020_B_<X>_MEV`, `AME2020_BA_<X>_MEV`) are read
through the particle API (`qou_substrate.particles.nuclide(<X>).ame2020`) when
its value equals the one here digit for digit (owner card 2026-12-07, "Yes,
where digits match"); the 13 entries typed with a float64 tail keep their own
value until the owner rules on them (`api_mismatches()` lists them).
"""
from __future__ import annotations

import json
import re
import sys
from decimal import Decimal
from pathlib import Path

_TABLE = Path(__file__).resolve().parent / "named_inputs.json"
_SUBSTRATE = Path(__file__).resolve().parents[1] / "tools" / "qou-substrate" / "python"
_AME_KEY = re.compile(r"AME2020_(B|BA)_([A-Z][a-z]?)(\d+)_MEV")


def _api_ame(name: str) -> str | None:
    """The AME2020 binding energy (MeV) of `name` through the particle API, as a digit string."""
    m = _AME_KEY.fullmatch(name)
    if not m:
        return None
    if str(_SUBSTRATE) not in sys.path:
        sys.path.insert(0, str(_SUBSTRATE))
    from qou_substrate.particles import nuclide

    x = nuclide(m.group(2) + m.group(3))
    per_a = x.ame2020("binding_energy_per_A_keV")
    if per_a is None:
        return None
    total = Decimal(per_a) * (x.a if m.group(1) == "B" else 1) / 1000
    return format(total.normalize(), "f")


class _NamedInputs:
    def __init__(self, path: Path) -> None:
        self._inputs = json.loads(path.read_text(encoding="utf-8"))["inputs"]
        self._api: dict[str, str | None] = {}

    def _value(self, name: str) -> str:
        own = self._inputs[name]["value"]
        if name not in self._api:
            api = _api_ame(name)
            self._api[name] = api if api is not None and Decimal(api) == Decimal(own) else None
        return self._api[name] or own

    def __getattr__(self, name: str) -> float:
        if name.startswith("_"):
            raise AttributeError(name)
        try:
            return float(self._value(name))
        except KeyError:
            raise AttributeError(f"no named input {name!r} in {_TABLE.name}") from None

    def api_mismatches(self) -> list[tuple[str, str, str]]:
        """AME2020 entries whose value differs from the particle API: (name, here, API)."""
        out = []
        for name in sorted(self._inputs):
            api = _api_ame(name)
            if api is not None and Decimal(api) != Decimal(self._inputs[name]["value"]):
                out.append((name, self._inputs[name]["value"], api))
        return out

    def entry(self, name: str) -> dict:
        return dict(self._inputs[name])

    def mpf(self, name: str):
        import mpmath
        return mpmath.mpf(self._value(name))

    def str(self, name: str) -> "str":
        """The digit string as published, for `mpf(...)` / `arb(...)` or a witness field."""
        return self._value(name)

    def uncertainty(self, name: str) -> str | None:
        """The published standard uncertainty as a digit string, where the entry records one."""
        return self._inputs[name].get("uncertainty")

    def names(self) -> list[str]:
        return sorted(self._inputs)


NI = _NamedInputs(_TABLE)
