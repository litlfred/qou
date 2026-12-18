"""qou_substrate.library: reads library/<entry>/values.json exactly (#11252, PR 3)."""
from __future__ import annotations

import json

import mpmath
import pytest

from qou_substrate import library


@pytest.fixture()
def lib(tmp_path, monkeypatch):
    root = tmp_path / "library"
    (root / "codata-2022").mkdir(parents=True)
    (root / "codata-2018").mkdir()
    (root / "ame-2020").mkdir()
    (root / "reference-dataset-defaults.json").write_text(json.dumps(
        {"defaults": {"codata": "codata-2022", "ame": "ame-2020"}}))
    (root / "codata-2022" / "values.json").write_text(json.dumps({
        "proton-electron-mass-ratio": {"quantity": "proton-electron mass ratio",
                                       "value": "1836.152673426", "uncertainty": "0.000000032",
                                       "unit": None, "exact": False},
        "speed-of-light-in-vacuum": {"value": "299792458", "uncertainty": None,
                                     "unit": "m s^-1", "exact": True},
    }))
    (root / "codata-2018" / "values.json").write_text(json.dumps({
        "proton-electron-mass-ratio": {"value": "1836.15267343", "uncertainty": "0.00000011",
                                       "exact": False},
    }))
    (root / "ame-2020" / "values.json").write_text(json.dumps({
        "he-4": {"mass_excess_keV": "2424.91587", "beta_decay_energy_keV": None},
    }))
    library._CACHE.clear()
    monkeypatch.delenv("QOU_LIBRARY_DIR", raising=False)
    yield root
    library._CACHE.clear()


def test_family_reads_default_edition(lib):
    assert library.default_entry("codata", root=lib) == "codata-2022"
    assert library.exact("proton-electron-mass-ratio", root=lib) == "1836.152673426"


def test_explicit_edition_overrides_default(lib):
    assert library.exact("proton-electron-mass-ratio", entry="codata-2018", root=lib) == "1836.15267343"


def test_exact_strings_are_never_floats(lib):
    s = library.exact("proton-electron-mass-ratio", root=lib)
    assert isinstance(s, str)
    with mpmath.workdps(40):
        v = library.mpf("proton-electron-mass-ratio", root=lib)
        assert v == mpmath.mpf("1836.152673426")


def test_uncertainty_none_for_exact_constants(lib):
    assert library.uncertainty("speed-of-light-in-vacuum", root=lib) is None
    assert library.uncertainty("proton-electron-mass-ratio", root=lib) == "0.000000032"


def test_ame_fields_and_refs(lib):
    assert library.exact("he-4", "mass_excess_keV", "ame", root=lib) == "2424.91587"
    assert library.ref_value("qou.library.ame-2020.he-4.mass_excess_keV", root=lib) == "2424.91587"
    assert library.ref_value("qou.library.codata-2022.proton-electron-mass-ratio", root=lib) == "1836.152673426"
    with pytest.raises(library.LibraryNotFound):
        library.exact("he-4", "beta_decay_energy_keV", "ame", root=lib)


def test_missing_things_raise(lib):
    with pytest.raises(library.LibraryNotFound):
        library.exact("no-such-slug", root=lib)
    with pytest.raises(library.LibraryNotFound):
        library.dataset("codata-1998", root=lib)
    with pytest.raises(ValueError):
        library.parse_ref("qou.values.x")


def test_records_are_read_only(lib):
    rec = library.record("proton-electron-mass-ratio", root=lib)
    with pytest.raises(TypeError):
        rec["value"] = "1"  # type: ignore[index]


def test_env_var_finds_library(lib, monkeypatch):
    monkeypatch.setenv("QOU_LIBRARY_DIR", str(lib))
    assert library.library_dir() == lib


def test_repository_library_when_present():
    """On a checkout with PR #11248's datasets, the reader agrees with qou_substrate.codata."""
    try:
        library.library_dir()
        s = library.exact("proton-electron-mass-ratio")
    except library.LibraryNotFound:
        pytest.skip("this checkout has no library/reference-dataset-defaults.json yet (PR #11248)")
    from qou_substrate.codata import codata
    assert s == codata("proton-electron mass ratio").value_str


# ── shared library (folio-assistant-sci), owner 2026-12-11 ───────────────────

@pytest.fixture()
def shared(tmp_path):
    root = tmp_path / "folio-assistant-sci" / "library"
    (root / "nist-asd-2024").mkdir(parents=True)
    (root / "benchmark-sources.json").write_text("{}")
    (root / "nist-asd-2024" / "values.json").write_text(json.dumps({
        "c-i-2s2-2p2-1d2-level": {"value": "10192.657", "uncertainty": "0.003", "unit": "cm-1",
                                  "exact": False, "use": "comparison-target"},
        "not-a-target": {"value": "1", "uncertainty": None, "exact": False},
    }))
    library._CACHE.clear()
    yield root
    library._CACHE.clear()


def test_shared_benchmark_value_is_exact_string(shared):
    assert library.benchmark("nist-asd-2024", "c-i-2s2-2p2-1d2-level", shared) == "10192.657"
    assert library.ref_value("folio-assistant-sci.library.nist-asd-2024.c-i-2s2-2p2-1d2-level.uncertainty",
                             shared) == "0.003"


def test_shared_benchmark_refuses_non_target(shared):
    with pytest.raises(library.LibraryNotFound):
        library.benchmark("nist-asd-2024", "not-a-target", shared)


def test_shared_library_from_env(shared, monkeypatch):
    monkeypatch.setenv("FOLIO_ASSISTANT_SCI_LIBRARY", str(shared))
    assert library.shared_library_dir() == shared
