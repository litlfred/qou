"""Reader of the knowledge-graph reference datasets, ``library/<entry>/values.json``.

One constants source for every language (issue #11252, PR 3). The Rust crate
``qou-constants`` is generated from the same files (``scripts/gen-qou-constants.py``,
PR #11248), and prose reads them as ``{{ qou.library.<entry>.<slug>.value }}``.

Each dataset is a JSON object keyed by slug. Every number in it is an exact
decimal **string**; this module never turns one into a ``float``. Use
:func:`exact` for the string and :func:`mpf` for an mpmath value built from it
at the caller's working precision.

The edition of a family (``codata``, ``ame``) is read from
``library/reference-dataset-defaults.json``, the one setting every language
shares. Pass an explicit entry name (``"codata-2018"``) to override it.

Finding the library: the ``QOU_LIBRARY_DIR`` environment variable, else the
first ``library/`` directory holding ``reference-dataset-defaults.json`` above
this file or above the current directory. An installed wheel ships no
library, so outside the repository set ``QOU_LIBRARY_DIR`` or pass ``root=``.

Example
-------
>>> from qou_substrate import library  # doctest: +SKIP
>>> library.exact("electron-mass-energy-equivalent-in-mev")  # doctest: +SKIP
'0.51099895069'
>>> library.ref_value("qou.library.ame-2020.he-4.mass_excess_keV")  # doctest: +SKIP
'2424.91587'

Comparison values only: a CODATA or AME number is a measurement and never
enters a derivation or a proof, except the calibration inputs named in
``skills/local/calibration-and-fitting.md``.

data-ref: qou.library.codata-2022.electron-mass-energy-equivalent-in-mev
"""

from __future__ import annotations

import json
import os
from pathlib import Path
from types import MappingProxyType
from typing import TYPE_CHECKING, Any, Mapping, Optional, Union

if TYPE_CHECKING:
    from .precision import Mpf

DEFAULTS_FILE = "reference-dataset-defaults.json"
REF_PREFIX = "qou.library."
#: References into the shared library of the platform layer folio-assistant-sci, the
#: one library every folio ingests benchmark targets through (owner, 2026-12-11).
SHARED_PREFIX = "folio-assistant-sci.library."
SHARED_REGISTRY = "benchmark-sources.json"

_CACHE: dict[tuple[Path, str], Mapping[str, Mapping[str, Any]]] = {}

__all__ = [
    "DEFAULTS_FILE",
    "REF_PREFIX",
    "LibraryNotFound",
    "library_dir",
    "default_entry",
    "entry_name",
    "dataset",
    "record",
    "exact",
    "uncertainty",
    "mpf",
    "parse_ref",
    "ref_value",
    "shared_library_dir",
    "shared_record",
    "benchmark",
]


class LibraryNotFound(FileNotFoundError):
    """No ``library/`` directory, entry or slug where one was asked for."""


def library_dir(root: Union[str, Path, None] = None) -> Path:
    """The ``library/`` directory to read.

    Parameters
    ----------
    root : str or Path, optional
        A repository root, or the ``library/`` directory itself.

    Returns
    -------
    Path
        The directory holding ``reference-dataset-defaults.json``.

    Raises
    ------
    LibraryNotFound
        If no such directory is found.
    """
    candidates: list[Path] = []
    if root is not None:
        r = Path(root)
        candidates += [r, r / "library"]
    else:
        env = os.environ.get("QOU_LIBRARY_DIR")
        if env:
            candidates.append(Path(env))
        for start in (Path(__file__).resolve().parent, Path.cwd().resolve()):
            for d in (start, *start.parents):
                candidates.append(d / "library")
    for c in candidates:
        if (c / DEFAULTS_FILE).is_file():
            return c
    raise LibraryNotFound(
        "no library/ directory with reference-dataset-defaults.json was found; "
        "set QOU_LIBRARY_DIR or pass root="
    )


def default_entry(family: str, root: Union[str, Path, None] = None) -> str:
    """The default entry of a dataset family, e.g. ``"codata"`` -> ``"codata-2022"``.

    Parameters
    ----------
    family : str
        A key of ``defaults`` in ``reference-dataset-defaults.json``.
    root : str or Path, optional
        See :func:`library_dir`.

    Returns
    -------
    str
        The entry name.
    """
    data = json.loads((library_dir(root) / DEFAULTS_FILE).read_text(encoding="utf-8"))
    try:
        return data["defaults"][family]
    except KeyError:
        raise LibraryNotFound(f"no default edition for dataset family {family!r}") from None


def entry_name(entry: str, root: Union[str, Path, None] = None) -> str:
    """``entry`` if it names an edition (``"codata-2018"``), else the family's default."""
    if (library_dir(root) / entry / "values.json").is_file():
        return entry
    return default_entry(entry, root)


def dataset(entry: str = "codata", root: Union[str, Path, None] = None) -> Mapping[str, Mapping[str, Any]]:
    """Every record of one dataset, keyed by slug, read-only and cached.

    Parameters
    ----------
    entry : str, optional
        An edition (``"codata-2022"``, ``"ame-2020"``) or a family (``"codata"``,
        ``"ame"``), which means its default edition.
    root : str or Path, optional
        See :func:`library_dir`.

    Returns
    -------
    Mapping[str, Mapping[str, Any]]
        Slug to record; every number in a record is an exact decimal string.
    """
    lib = library_dir(root)
    name = entry_name(entry, root)
    key = (lib, name)
    if key not in _CACHE:
        path = lib / name / "values.json"
        try:
            raw = json.loads(path.read_text(encoding="utf-8"))
        except OSError:
            raise LibraryNotFound(f"no dataset {name!r} ({path})") from None
        _CACHE[key] = MappingProxyType({k: MappingProxyType(dict(v)) for k, v in raw.items()})
    return _CACHE[key]


def record(slug: str, entry: str = "codata", root: Union[str, Path, None] = None) -> Mapping[str, Any]:
    """One record by slug, e.g. ``record("he-4", "ame")``."""
    data = dataset(entry, root)
    try:
        return data[slug]
    except KeyError:
        raise LibraryNotFound(f"no slug {slug!r} in {entry_name(entry, root)!r}") from None


def exact(slug: str, field: str = "value", entry: str = "codata",
          root: Union[str, Path, None] = None) -> str:
    """The exact decimal string of one field.

    Parameters
    ----------
    slug : str
        The record's slug, e.g. ``"proton-electron-mass-ratio"``.
    field : str, optional
        The field; ``"value"`` for CODATA, e.g. ``"mass_excess_keV"`` for AME.
    entry : str, optional
        Edition or family; see :func:`dataset`.
    root : str or Path, optional
        See :func:`library_dir`.

    Returns
    -------
    str
        The string exactly as the dataset holds it.

    Raises
    ------
    LibraryNotFound
        If the slug or field is absent, or the field holds no number.
    """
    rec = record(slug, entry, root)
    v = rec.get(field)
    if not isinstance(v, str):
        raise LibraryNotFound(f"{entry_name(entry, root)}.{slug} has no exact {field!r} (got {v!r})")
    return v


def uncertainty(slug: str, entry: str = "codata", root: Union[str, Path, None] = None) -> Optional[str]:
    """The CODATA standard uncertainty string, or ``None`` for an exact constant."""
    rec = record(slug, entry, root)
    return None if rec.get("exact") else rec.get("uncertainty")


def mpf(slug: str, field: str = "value", entry: str = "codata",
        root: Union[str, Path, None] = None) -> "Mpf":
    """:func:`exact` as an ``mpmath.mpf`` at the caller's working precision.

    Built from the decimal string, so the value carries every digit the
    dataset has, up to ``mp.dps``.
    """
    from mpmath import mp

    return mp.mpf(exact(slug, field, entry, root))


def shared_library_dir(root: Union[str, Path, None] = None) -> Path:
    """The ``library/`` directory of the shared platform layer folio-assistant-sci.

    Benchmark targets (NIST ASD levels and lines, WebBook and CCCBDB vibrational
    fundamentals, ...) are ingested ONCE there, for every folio, and never typed
    into a script here. Found from ``FOLIO_ASSISTANT_SCI_LIBRARY``, else
    ``$FOLIO_ASSISTANT_ROOT/folio-assistant-sci/library``, else a
    ``folio-assistant-sci/library`` mounted beside or inside this repository
    (``scripts/setup-folio-assistant.sh`` mounts it from ``index.lock.json``).

    Raises
    ------
    LibraryNotFound
        If no mounted copy holds ``benchmark-sources.json``.
    """
    cands: list[Path] = []
    if root is not None:
        r = Path(root)
        cands += [r, r / "library"]
    else:
        env = os.environ.get("FOLIO_ASSISTANT_SCI_LIBRARY")
        if env:
            cands.append(Path(env))
        fa = os.environ.get("FOLIO_ASSISTANT_ROOT")
        if fa:
            cands.append(Path(fa).expanduser() / "folio-assistant-sci" / "library")
        for start in (Path(__file__).resolve().parent, Path.cwd().resolve()):
            for d in (start, *start.parents):
                cands += [d / "folio-assistant-sci" / "library",
                          d / "folio-assistant" / "folio-assistant-sci" / "library"]
    for c in cands:
        if (c / SHARED_REGISTRY).is_file():
            return c
    raise LibraryNotFound(
        "the shared library folio-assistant-sci/library (with benchmark-sources.json) is not mounted; "
        "run scripts/setup-folio-assistant.sh, or set FOLIO_ASSISTANT_SCI_LIBRARY"
    )


def shared_record(entry: str, slug: str, root: Union[str, Path, None] = None) -> Mapping[str, Any]:
    """One record of a shared-library entry, e.g. ``("nist-asd-2024", "c-i-2s2-2p2-1d2-level")``."""
    lib = shared_library_dir(root)
    key = (lib, entry)
    if key not in _CACHE:
        path = lib / entry / "values.json"
        try:
            raw = json.loads(path.read_text(encoding="utf-8"))
        except OSError:
            raise LibraryNotFound(f"no shared dataset {entry!r} ({path})") from None
        _CACHE[key] = MappingProxyType({k: MappingProxyType(dict(v)) for k, v in raw.items()})
    try:
        return _CACHE[key][slug]
    except KeyError:
        raise LibraryNotFound(f"no slug {slug!r} in shared dataset {entry!r}") from None


def _shared_exact(entry: str, slug: str, field: str, root: Union[str, Path, None]) -> str:
    v = shared_record(entry, slug, root).get(field)
    if not isinstance(v, str):
        raise LibraryNotFound(f"{SHARED_PREFIX}{entry}.{slug} has no exact {field!r} (got {v!r})")
    return v


def benchmark(entry: str, slug: str, root: Union[str, Path, None] = None) -> str:
    """The exact value string of a benchmark TARGET in the shared library.

    Refuses a record not marked ``use: comparison-target``: a measured value is
    compared with a prediction and never enters a derivation or a proof.
    """
    rec = shared_record(entry, slug, root)
    if rec.get("use") != "comparison-target":
        raise LibraryNotFound(f"{entry}.{slug} is not marked use: comparison-target")
    return _shared_exact(entry, slug, "value", root)


def parse_ref(ref: str) -> tuple[str, str, Optional[str]]:
    """Split ``qou.library.<entry>.<slug>[.<field>]`` into ``(entry, slug, field)``.

    Slugs contain ``-`` but never ``.``, and entry names contain neither, so the
    split is unambiguous. Field defaults to ``None`` (meaning ``"value"``).
    """
    if not ref.startswith(REF_PREFIX):
        raise ValueError(f"not a library reference: {ref!r} (expected {REF_PREFIX}<entry>.<slug>)")
    parts = ref[len(REF_PREFIX):].split(".")
    if len(parts) == 2:
        return parts[0], parts[1], None
    if len(parts) == 3:
        return parts[0], parts[1], parts[2]
    raise ValueError(f"malformed library reference: {ref!r}")


def ref_value(ref: str, root: Union[str, Path, None] = None) -> str:
    """The exact string a ``data-ref:`` tag or a ``{{ qou.library.… }}`` placeholder names.

    A ``folio-assistant-sci.library.<entry>.<slug>[.<field>]`` reference is read from the
    shared library (:func:`shared_library_dir`); ``root`` then names that library.
    """
    if ref.startswith(SHARED_PREFIX):
        entry, slug, field = parse_ref(REF_PREFIX + ref[len(SHARED_PREFIX):])
        return _shared_exact(entry, slug, field or "value", root)
    entry, slug, field = parse_ref(ref)
    return exact(slug, field or "value", entry, root)
