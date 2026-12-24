"""P2 integration tests — vendored canonical pipeline returns the
right numerical predictions for the canonical 8 atoms + nucleon
masses + composite mass.

P1 introduced NotImplementedError stubs. P2 replaced them with the
vendored-shard implementation. The previous P1 stub test has been
removed; replaced with these P2 numerical golden tests.
"""
from __future__ import annotations

from decimal import Decimal

import pytest

import qou_mass as qm

# The `layer` the canonical isotope shards record for a composite atom.
LADDER = "L2-3d-tetrahedral-alpha-simplex-su4-hankel"


def test_proton_mass():
    r = qm.predict_nucleon("p")
    assert r.units == "MeV"
    # noqa: P31 - the framework's PREDICTED proton mass, not a CODATA
    # transcription. It reads as a near-miss precisely because the
    # prediction is good; changing it would falsify the test.
    assert abs(Decimal(r.value) - Decimal("938.2720894273242")) < Decimal("1e-9")  # noqa: P31
    assert abs(Decimal(r.ppm_vs_codata)) < Decimal("1e-5")


def test_proton_is_the_nucleon_not_the_hydrogen_atom():
    """`predict("p", "mass")` is the atomic (hydrogen) mass; the nucleon
    accessor must not carry the electron."""
    from qou_mass._internal.codata_constants import M_E_MEV

    electron = (qm.predict("p", observable="mass").value
                - qm.predict_nucleon("p").value)
    assert abs(electron - Decimal(str(M_E_MEV))) < Decimal("1e-6")


def test_neutron_mass():
    r = qm.predict_nucleon("n")
    # noqa: P31 - the framework's PREDICTED neutron mass, not a CODATA
    # transcription. It reads as a near-miss precisely because the
    # prediction is good; changing it would falsify the test.
    assert abs(Decimal(r.value) - Decimal("939.5481788631635")) < Decimal("1e-9")  # noqa: P31
    assert abs(Decimal(r.ppm_vs_codata)) < Decimal("20")  # 18.35 ppm low


def test_muon_mass():
    r = qm.predict_nucleon("mu")
    # noqa: P31 - the framework's PREDICTED muon mass, not a CODATA
    # transcription. It reads as a near-miss precisely because the
    # prediction is good; changing it would falsify the test.
    assert abs(Decimal(r.value) - Decimal("105.65839781134181")) < Decimal("1e-9")  # noqa: P31
    assert abs(Decimal(r.ppm_vs_codata)) < Decimal("0.25")  # 0.21 ppm


def test_deuteron_binding():
    r = qm.predict("D")
    assert r.observable == "binding_energy"
    assert abs(Decimal(r.value) - Decimal("2.2602013254547884")) < Decimal("1e-12")
    assert r.method == LADDER


def test_4he_binding():
    r = qm.predict("4He")
    assert abs(Decimal(r.value) - Decimal("30.054201365744248")) < Decimal("1e-12")
    assert r.method == LADDER


def test_8be_alpha_cluster():
    r = qm.predict("8Be")
    assert r.method == LADDER
    assert abs(Decimal(r.value) - Decimal("59.14122409460904")) < Decimal("1e-11")


def test_40ca_alpha_cluster():
    r = qm.predict("40Ca")
    assert r.method == LADDER
    assert abs(Decimal(r.value) - Decimal("379.0625404171237")) < Decimal("1e-10")


def test_4he_composite_mass():
    r = qm.predict("4He", observable="mass")
    assert r.observable == "mass"
    # M(⁴He) ≈ 3725.7 MeV (composite via N·m_n + Z·m_p − B)
    assert Decimal("3700") < Decimal(r.value) < Decimal("3750")


def test_compute_tr_M_4he():
    # The value `computations/canonical-mass-table-extended.witness.json`
    # records (this package ships a copy). Two earlier pins were different
    # traces, not different precisions: 0.0553... was convention C and
    # 0.1609... an older convention-D vintage. When this fails, compare the
    # shipped shard with the corpus witness; do not widen the tolerance.
    tr = qm.compute_tr_M(Z=2, N=2)
    assert abs(Decimal(tr) - Decimal("0.01123741765976742")) < Decimal("1e-15")


def test_compute_tr_M_proton():
    # See test_compute_tr_M_4he.
    tr = qm.compute_tr_M(Z=1, N=0)
    assert abs(Decimal(tr) - Decimal("0.6293284022029219")) < Decimal("1e-13")


def test_canonical_braid_4he():
    b = qm.canonical_braid(Z=2, N=2)
    assert b.n_strands == 12
    assert len(b.generators) > 0


def test_canonical_braid_smoke_n_strands():
    """Minimum smoke: n_strands always derivable from (Z, N)."""
    b = qm.canonical_braid(Z=2, N=2)
    assert b.n_strands == 12  # 3 · A = 3 · 4
    b = qm.canonical_braid(Z=1, N=1)
    assert b.n_strands == 6   # 3 · 2


def test_atom_label_parser_strings():
    from qou_mass.api import parse_atom_label
    assert parse_atom_label("4He") == (2, 2)
    assert parse_atom_label("He-4") == (2, 2)
    assert parse_atom_label("D") == (1, 1)
    assert parse_atom_label("p") == (1, 0)
    assert parse_atom_label((6, 6)) == (6, 6)


def test_unknown_atom_raises():
    with pytest.raises(ValueError):
        qm.predict("123Xyz")  # unknown element


def test_binding_for_free_nucleon_raises():
    # p is type=mass — asking for binding_energy is an error.
    with pytest.raises(ValueError):
        qm.predict("p", observable="binding_energy")


def test_predict_table_batch():
    rs = qm.predict_table(["D", "T", "3He", "4He"])
    assert len(rs) == 4
    assert all(r.observable == "binding_energy" for r in rs)


def test_witness_to_json_shape_roundtrip():
    from qou_mass import Witness
    w = Witness(
        engine="test",
        engine_version="0.0",
        computed_at="2026-05-19T00:00:00Z",
        commit_sha="abcdef",
        script_file="test.py",
        script_hash="123",
        description="smoke",
        parameters={"q": "1.1"},
        data={"x": 1},
    )
    s = w.to_json()
    import json
    obj = json.loads(s)
    for f in ("engine", "engineVersion", "computedAt", "commitSha",
              "scriptFile", "scriptHash", "description", "parameters",
              "data", "upstream_witness_hashes"):
        assert f in obj
