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
