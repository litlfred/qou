"""Reader for the authoritative NIST CODATA table — the source of truth.

**Do not transcribe CODATA values. Read them from here.**

`data/allascii.txt` is NIST's *Fundamental Physical Constants — Complete
Listing*, 2022 CODATA adjustment (``http://physics.nist.gov/constants``),
committed verbatim as downloaded. Reading it is exact and costs nothing, so a
hand-typed literal is never necessary — and a hand-typed literal is what
allowed the corpus to carry the CODATA-**2018** muon-electron mass ratio
``206.7682830`` under a "CODATA 2022" comment across 138 sites, while a second
registry carried the correct 2022 value ``206.7682827``. Nothing could detect
the disagreement, because there was nothing authoritative to compare against.

Usage
-----

    from qou_substrate.codata import codata, value_str

    codata("muon-electron mass ratio").value        # mpf('206.7682827')
    codata("muon-electron mass ratio").uncertainty  # mpf('0.0000046')
    value_str("proton-electron mass ratio")         # '1836.152673426'

Values are returned as ``mpmath.mpf`` built from the table's own digit string,
so they carry full table precision and never round-trip through float64 (see
the NO-FLOAT64 family in ``scripts/precision-gates.sh``).

Table format (fixed-width; NIST groups digits in threes for legibility):

    muon-electron mass ratio      206.768 2827           0.000 0046
    alpha particle mass           6.644 657 3450 e-27    0.000 000 0021 e-27   kg

An uncertainty printed ``(exact)`` — for the defined constants c, h, e, k,
N_A — is returned as ``None``, and ``CodataEntry.is_exact`` is True.
"""

from __future__ import annotations

import re
from dataclasses import dataclass
from pathlib import Path

import mpmath as _mp

_TABLE_PATH = Path(__file__).resolve().parent / "data" / "allascii.txt"

_HEADER_RULE = "-" * 40  # the dashed rule that opens the data section

# Fixed-width column starts, read off the NIST header row.
_COL_VALUE = 60
_COL_UNCERT = 85
_COL_UNIT = 110


@dataclass(frozen=True)
class CodataEntry:
    """One row of the NIST table.

    ``value`` and ``uncertainty`` are built from the printed digit strings at
    the CALLER's working precision, on every access. They used to be ``mpf``
    fields built once, at whatever ``mp.dps`` was current when the table was
    first parsed — and ``qou_substrate.constants`` parses it at import time,
    at mpmath's default 15 dps. Every ``codata(...).value`` was therefore a
    53-bit number, and a producer that wrote it at its output precision
    emitted the binary64 expansion (``137.0359991770000078759...`` for the
    table's ``137.035999177``), which is what
    ``witness_float64_padding_audit.py`` flags.
    """

    quantity: str
    unit: str
    value_str: str  # digits exactly as printed, whitespace removed
    uncertainty_str: str
    has_uncertainty: bool  # False for "(exact)" rows and unparseable fields

    @property
    def value(self) -> _mp.mpf:
        return _mp.mpf(self.value_str)

    @property
    def uncertainty(self) -> _mp.mpf | None:
        """None for rows the table marks "(exact)"."""
        if not self.has_uncertainty:
            return None
        return _mp.mpf(self.uncertainty_str)

    @property
    def is_exact(self) -> bool:
        return self.uncertainty is None

    @property
    def rel(self) -> float:
        """Relative standard uncertainty (0.0 when exact)."""
        if self.uncertainty is None or self.value == 0:
            return 0.0
        return float(abs(self.uncertainty / self.value))

    @property
    def rel_ppb(self) -> float:
        return self.rel * 1e9


def _clean_number(field: str) -> str:
    """``'206.768 2827'`` -> ``'206.7682827'``; ``'6.644 657 e-27'`` -> ``'6.644657e-27'``.

    NIST's digit grouping and the space before the exponent are presentation
    only.
    """
    return re.sub(r"\s+", "", field.strip())


def _parse_table(path: Path = _TABLE_PATH) -> dict[str, CodataEntry]:
    lines = path.read_text(encoding="utf-8", errors="replace").split("\n")

    start = None
    for i, line in enumerate(lines):
        if line.startswith(_HEADER_RULE):
            start = i + 1
            break
    if start is None:
        raise ValueError(f"{path}: no header rule found; is this the NIST listing?")

    entries: dict[str, CodataEntry] = {}
    for line in lines[start:]:
        if not line.strip():
            continue
        quantity = line[:_COL_VALUE].strip()
        value_field = line[_COL_VALUE:_COL_UNCERT]
        uncert_field = line[_COL_UNCERT:_COL_UNIT]
        unit = line[_COL_UNIT:].strip()
        if not quantity or not value_field.strip():
            continue

        value_str = _clean_number(value_field)
        uncert_str = _clean_number(uncert_field)

        # Parse only to validate; the mpf values are rebuilt from the strings
        # at the caller's precision (see CodataEntry).
        if uncert_str.startswith("(exact"):
            has_uncertainty = False
        else:
            try:
                _mp.mpf(uncert_str)
                has_uncertainty = True
            except (ValueError, TypeError):
                has_uncertainty = False

        try:
            _mp.mpf(value_str)
        except (ValueError, TypeError):
            # A few rows carry non-numeric values; skip rather than guess.
            continue

        entries[quantity.lower()] = CodataEntry(
            quantity=quantity,
            unit=unit,
            value_str=value_str,
            uncertainty_str=uncert_str,
            has_uncertainty=has_uncertainty,
        )

    return entries


_CACHE: dict[str, CodataEntry] | None = None


def table() -> dict[str, CodataEntry]:
    """The whole parsed table, keyed by lowercased quantity name."""
    global _CACHE
    if _CACHE is None:
        _CACHE = _parse_table()
    return _CACHE


def codata(quantity: str) -> CodataEntry:
    """Look up one quantity by its exact NIST name (case-insensitive).

    Raises ``KeyError`` with near-miss suggestions rather than returning a
    default — a silently-wrong constant is the failure mode this module exists
    to remove.
    """
    entries = table()
    key = quantity.strip().lower()
    if key in entries:
        return entries[key]

    words = [w for w in re.split(r"[\s\-]+", key) if len(w) > 2]
    near = [q for q in entries if all(w in q for w in words)][:8]
    hint = f"  Did you mean: {near}" if near else ""
    raise KeyError(f"{quantity!r} not in the CODATA table.{hint}")


def value_str(quantity: str) -> str:
    """The value's digit string exactly as NIST prints it (whitespace removed)."""
    return codata(quantity).value_str


def uncertainty_str(quantity: str) -> str:
    """The standard uncertainty's digit string as printed."""
    return codata(quantity).uncertainty_str


# The public API of this module: what `from qou_substrate.codata import *`
# exports and what the API pages document. Names that start with an
# underscore are private. tests/test_public_api.py checks this list.
__all__ = [
    "CodataEntry",
    "table",
    "codata",
    "value_str",
    "uncertainty_str",
]
