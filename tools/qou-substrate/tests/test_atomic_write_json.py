"""Tests for `atomic_write_json` and atomic `WitnessBuilder.save()` (bean qou-lz8f).

Verifies:
1. A serialization failure (`TypeError`) NEVER truncates or alters an existing
   witness file on disk and leaves zero `.tmp` files behind.
2. `mpmath.mpf` and real `mpmath.mpc` values serialize at full `OUTPUT_DPS`
   via `qou_substrate.precision.fmt` (never binary64 or 15-digit default repr).
3. `WitnessBuilder.save()` formats embedded `mpf` fields at full `OUTPUT_DPS`.
"""

from __future__ import annotations

import json
from pathlib import Path

import mpmath as mp
import pytest

from qou_substrate.precision import fmt, set_compute_dps
from qou_substrate.witness import WitnessBuilder, atomic_write_json


def test_atomic_write_preserves_existing_file_on_type_error(tmp_path: Path) -> None:
    target = tmp_path / "existing.witness.json"
    original_bytes = b'{\n  "preserved_payload": "intact",\n  "count": 42\n}\n'
    target.write_bytes(original_bytes)

    class _Unserializable:
        pass

    with pytest.raises(TypeError, match="not JSON serializable"):
        atomic_write_json(target, {"ok": 1, "boom": _Unserializable()})

    assert target.read_bytes() == original_bytes
    leftovers = [p for p in tmp_path.iterdir() if p != target]
    assert leftovers == []


def test_atomic_write_formats_mpf_at_full_output_dps(tmp_path: Path) -> None:
    set_compute_dps()  # 70 compute / 60 output
    val = mp.sqrt(mp.mpf(2))
    expected_str = fmt(val)
    assert len(expected_str.replace(".", "")) >= 60

    target = tmp_path / "mpf-full.witness.json"
    returned = atomic_write_json(
        target,
        {"sqrt2": val, "real_mpc": mp.mpc(val, 0)},
        indent=2,
        ensure_ascii=True,
    )
    assert returned == target
    raw_text = target.read_text(encoding="utf-8")
    assert raw_text.endswith("\n")
    parsed = json.loads(raw_text)
    assert parsed["sqrt2"] == expected_str
    assert parsed["real_mpc"] == expected_str


def test_witness_builder_save_formats_mpf_at_output_dps(tmp_path: Path) -> None:
    set_compute_dps()
    val = mp.mpf(1) / mp.mpf(7)
    wb = WitnessBuilder("test-atomic-wb", engine="python", output_dir=tmp_path)
    wb.set_description("Verify WitnessBuilder.save formats mpf via precision.fmt")
    wb.add_data("one_seventh", val)
    wb.add_assertion("exact_check", computed=1, expected=1, tolerance=0)
    out = wb.save({"q0Anchor": "independent", "q0AnchorReason": "pure unit test"})

    loaded = json.loads(out.read_text(encoding="utf-8"))
    assert loaded["data"]["one_seventh"] == fmt(val)
