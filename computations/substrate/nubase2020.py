#!/usr/bin/env python3
# polynomial_q_not_applicable: reference-data reader; no q-polynomial logic.
"""NUBASE2020 half-lives, read from the vendored evaluation table.

Source: F.G. Kondev, M. Wang, W.J. Huang, S. Naimi and G. Audi,
"The NUBASE2020 evaluation of nuclear physics properties",
Chin. Phys. C 45, 030001 (2021). The table file
``computations/data/nubase2020.mas20.txt`` is the evaluation's
``nubase_4.mas20.txt``, vendored unchanged (sha256
``1585a5eea86c5e17e90307c7e6e786d060049c4039e392a261ff6db977df9859``).
The paper is ingested at ``library/kondev-2021-chinese-phys-c-45-030001``.

Why this module exists: nuclear probes typed half-lives by hand, for
example Ra-226 as ``50492160000.0`` s. That literal is 1.600 ky in
Julian years (365.25 d). NUBASE states its own convention instead
(Kondev 2021, Section 2.3 and the table legend):

    1 y = 365.2422 d = 31 556 926 s

so the hand-typed value was not the evaluation's number. This reader
converts the quoted digits with the evaluation's own year, so a
consumer gets exactly what NUBASE2020 says.

Values are returned as ``mpmath.mpf`` built from the quoted decimal
string (no float64 on the path). Columns follow the table header:
half-life in columns 70-78, unit in 79-80, uncertainty in 82-88.
"""
from __future__ import annotations

from functools import lru_cache
from pathlib import Path

import mpmath as mp

NUBASE2020_TXT = Path(__file__).resolve().parent.parent / "data" / "nubase2020.mas20.txt"

# NUBASE2020 legend: 1 y = 365.2422 d = 31 556 926 s.
SECONDS_PER_YEAR = 31556926

_PREFIX_EXP = {
    "y": -24, "z": -21, "a": -18, "f": -15, "p": -12, "n": -9,
    "u": -6, "m": -3, "k": 3, "M": 6, "G": 9, "T": 12, "P": 15,
    "E": 18, "Z": 21, "Y": 24,
}
_BASE_SECONDS = {"s": 1, "m": 60, "h": 3600, "d": 86400, "y": SECONDS_PER_YEAR}


def _unit_seconds(unit: str) -> mp.mpf:
    """Seconds in one NUBASE half-life unit (``s``, ``ms``, ``ky``, ...)."""
    unit = unit.strip()
    if unit in _BASE_SECONDS:
        return mp.mpf(_BASE_SECONDS[unit])
    if len(unit) == 2 and unit[0] in _PREFIX_EXP and unit[1] in ("s", "y"):
        return mp.mpf(_BASE_SECONDS[unit[1]]) * mp.mpf(10) ** _PREFIX_EXP[unit[0]]
    raise ValueError(f"unknown NUBASE half-life unit {unit!r}")


@lru_cache(maxsize=None)
def _rows() -> dict:
    rows = {}
    with open(NUBASE2020_TXT, encoding="utf-8") as fh:
        for line in fh:
            if line.startswith("#") or len(line) < 80:
                continue
            a = int(line[0:3])
            zzz = line[4:7]
            state = line[7]
            rows[(a, int(zzz), state)] = line.rstrip("\n")
    return rows


def raw_row(A: int, Z: int, state: str = "0") -> str:
    """The table line for nuclide (A, Z); ``state`` "0" is the ground state."""
    try:
        return _rows()[(A, Z, state)]
    except KeyError:
        raise KeyError(f"NUBASE2020 has no row for A={A}, Z={Z}, state {state!r}") from None


def half_life_quoted(A: int, Z: int, state: str = "0") -> tuple[str, str, str]:
    """(value, unit, uncertainty) exactly as quoted in the table."""
    line = raw_row(A, Z, state)
    return line[69:78].strip(), line[78:80].strip(), line[81:88].strip()


def half_life_seconds(A: int, Z: int, state: str = "0") -> mp.mpf:
    """NUBASE2020 half-life in seconds, from the quoted digits.

    Raises ``ValueError`` for stable, particle-unstable, systematic
    (``#``) or bound-only (``>``/``<``) entries, because those are not
    measured values and a caller should decide what to do with them.
    """
    value, unit, _ = half_life_quoted(A, Z, state)
    if not value or value in ("stbl", "p-unst") or any(c in value for c in "#<>~"):
        raise ValueError(f"NUBASE2020 half-life for A={A}, Z={Z} is {value!r}, not a measured value")
    return mp.mpf(value) * _unit_seconds(unit)


def half_life_uncertainty_seconds(A: int, Z: int, state: str = "0") -> mp.mpf:
    """NUBASE2020 standard uncertainty of the half-life, in seconds."""
    value, unit, unc = half_life_quoted(A, Z, state)
    if not unc or any(c in unc for c in "#<>~") or not unc.replace(".", "", 1).isdigit():
        raise ValueError(f"NUBASE2020 half-life uncertainty for A={A}, Z={Z} is {unc!r}")
    return mp.mpf(unc) * _unit_seconds(unit)


if __name__ == "__main__":
    mp.mp.dps = 30
    print("226Ra", half_life_quoted(226, 88), half_life_seconds(226, 88))
