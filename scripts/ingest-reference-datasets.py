#!/usr/bin/env python3
"""Ingest CODATA and AME reference datasets into ``library/<entry>/`` (KG library entries).

Each entry follows the layout of the existing ``codata-2022`` entry (skill
``reference-dataset-ingestion``): ``values.json`` keyed by slug, ``tabular.jsonld``,
``manifest.jsonld``, ``licence.json`` and ``blocks/table-001.jsonld``. Prose addresses a
value as ``{{ qou.library.<entry>.<slug>.value }}``; ``scripts/gen-qou-constants.py`` turns
the same files into the Rust ``qou-constants`` crate.

Every value is kept as the digit string the source prints. Nothing passes through a float.

Sources:
  * CODATA <year>: SciPy's verbatim embed of NIST's ``allascii.txt`` (``scipy.constants._codata``,
    block ``txt<year>``), because physics.nist.gov is refused by this environment's egress
    policy. The 2022 block's sha256 equals the one recorded by the earlier ingestion.
  * AME2020: ``library/mass_1.mas20.txt`` (Huang et al. / Wang et al., Chin. Phys. C 45,
    030002-3, March 2021), parsed from its documented Fortran fixed-width format.

Usage:
    python3 scripts/ingest-reference-datasets.py            # write all entries
    python3 scripts/ingest-reference-datasets.py --check    # exit 1 if any entry is stale
"""
from __future__ import annotations

import argparse
import hashlib
import json
import re
import sys
from decimal import Decimal
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LIB = ROOT / "library"
CONTEXT = [
    "https://litlfred.github.io/folio-assistant/ns/content/v1.jsonld",
    {"@base": "https://litlfred.github.io/folio/"},
]
NIST_LICENCE = {
    "status": "unknown",
    "searched": [
        {
            "where": "https://physics.nist.gov/cuu/Constants/ (NIST, the publisher)",
            "result": "not reachable: physics.nist.gov is blocked by this session's network egress policy",
            "on": "2026-09-30",
        },
        {
            "where": "SciPy, scipy/constants/_codata.py (the copy actually used)",
            "result": "SciPy's code is BSD-3-Clause; the module states its source is NIST (https://physics.nist.gov/cuu/Constants/) and states no licence for the data itself",
            "on": "2026-09-30",
        },
    ],
    "note": "CODATA values are published by NIST as Standard Reference Data; whether the SRD Act (15 U.S.C. 290e) or U.S. government-work status governs reuse is NOT established here. Next place to look: NIST's CODATA terms-of-use page, from an environment that can reach physics.nist.gov.",
}
AME_LICENCE = {
    "status": "unknown",
    "searched": [
        {
            "where": "https://www-nds.iaea.org/amdc (IAEA Atomic Mass Data Center, the distributor)",
            "result": "not reachable from this session's network egress policy; the index page was readable through a fetch tool and lists mass_1.mas20 as an AME2020 file, but states no data licence in the text returned",
            "on": "2026-12-04",
        }
    ],
    "note": "AME2020 is published in Chinese Physics C 45, 030002 and 030003 (2021). The terms for reuse of the mass tables are NOT established here.",
}


def slugify(s: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", s.lower()).strip("-")


def dump(obj) -> str:
    return json.dumps(obj, indent=2, ensure_ascii=False) + "\n"


# ── CODATA ───────────────────────────────────────────────────────────────────


def codata_rows(text: str) -> dict:
    out: dict = {}
    for line in text.splitlines():
        if not line.strip():
            continue
        quantity = line[:60].strip()
        value = re.sub(r"\s+", "", line[60:85])
        unc = line[85:110].strip()
        unit = line[110:].strip() or None
        row = {"quantity": quantity}
        truncated = "..." in value
        row["value"] = value.replace("...", "")
        if unc.startswith("(exact"):
            row["uncertainty"] = None
            row["unit"] = unit
            row["exact"] = True
        else:
            row["uncertainty"] = re.sub(r"\s+", "", unc)
            row["unit"] = unit
            row["exact"] = False
        if truncated:
            row["truncated"] = True
        out[slugify(quantity)] = row
    return out


def codata_entry(year: int) -> dict[str, str]:
    import scipy  # noqa: PLC0415
    import scipy.constants._codata as c  # noqa: PLC0415

    text = getattr(c, f"txt{year}")
    entry = f"codata-{year}"
    sha = hashlib.sha256(text.encode()).hexdigest()
    rows = codata_rows(text)
    return {
        "values.json": dump(rows),
        "licence.json": dump(NIST_LICENCE),
        "tabular.jsonld": dump(
            {
                "$schema": "folio-tabular-records/v1",
                "@id": f"library/{entry}/tabular",
                "format": "fixed-width",
                "source": {
                    "file": f"allascii-codata-{year}.txt",
                    "sha256": sha,
                    "bytes": len(text.encode()),
                    "edition": f"CODATA {year}",
                    "publisher": "NIST",
                    "primaryUrl": "https://physics.nist.gov/cuu/Constants/Table/allascii.txt",
                    "obtainedFrom": f"SciPy {scipy.__version__} (PyPI), scipy/constants/_codata.py, block txt{year}: SciPy's verbatim embed of NIST's allascii table; physics.nist.gov itself is blocked by this session's network policy",
                },
                "sheets": [
                    {
                        "name": f"CODATA {year} recommended values",
                        "headers": ["Quantity", "Value", "Uncertainty", "Unit"],
                        "rows": len(rows),
                        "columns": 4,
                    }
                ],
            }
        ),
        **_manifest_and_block(entry, f"CODATA {year} recommended values", ["Quantity", "Value", "Uncertainty", "Unit"]),
    }


# ── AME ──────────────────────────────────────────────────────────────────────

# Fortran format from the file header:
# a1,i3,i5,i5,i5,1x,a3,a4,1x,f14.6,f12.6,f13.5,1x,f10.5,1x,a2,f13.5,f11.5,1x,i3,1x,f13.6,f12.6
AME_COLS = [
    ("cc", 0, 1), ("nz", 1, 4), ("N", 4, 9), ("Z", 9, 14), ("A", 14, 19), ("el", 20, 23),
    ("origin", 23, 27), ("mass_excess_keV", 28, 42), ("mass_excess_unc_keV", 42, 54),
    ("binding_per_A_keV", 54, 67), ("binding_per_A_unc_keV", 68, 78), ("beta_type", 79, 81),
    ("beta_keV", 81, 94), ("beta_unc_keV", 94, 105), ("mass_u_int", 106, 109),
    ("mass_micro_u", 110, 123), ("mass_unc_micro_u", 123, 135),
]


def ame_value(field: str) -> tuple[str | None, bool]:
    s = field.strip()
    if not s or s == "*":
        return None, False
    est = "#" in s
    s = s.replace("#", ".")  # '#' stands in place of the decimal point
    s = s.rstrip(".")
    return s, est


def ame_entry() -> dict[str, str]:
    src = LIB / "mass_1.mas20.txt"
    raw = src.read_bytes()
    lines = raw.decode("ascii").splitlines()
    start = next(i for i, l in enumerate(lines) if "MASS EXCESS" in l) + 2
    rows: dict = {}
    for line in lines[start:]:
        if len(line) < 100:
            continue
        f = {k: line[a:b] for k, a, b in AME_COLS}
        n, z, a = int(f["N"]), int(f["Z"]), int(f["A"])
        el = f["el"].strip()
        me, me_est = ame_value(f["mass_excess_keV"])
        meu, _ = ame_value(f["mass_excess_unc_keV"])
        ba, ba_est = ame_value(f["binding_per_A_keV"])
        bau, _ = ame_value(f["binding_per_A_unc_keV"])
        bt, bt_est = ame_value(f["beta_keV"])
        btu, _ = ame_value(f["beta_unc_keV"])
        mu, mu_est = ame_value(f["mass_micro_u"])
        muu, _ = ame_value(f["mass_unc_micro_u"])
        slug = f"{el.lower()}-{a}" if el != "n" else "n-1"
        row = {
            "nuclide": f"{a}{el}" if el != "n" else "n",
            "Z": z, "N": n, "A": a,
            "origin": f["origin"].strip() or None,
            "mass_excess_keV": me, "mass_excess_unc_keV": meu,
            "binding_energy_per_A_keV": ba, "binding_energy_per_A_unc_keV": bau,
            "beta_decay_energy_keV": bt, "beta_decay_energy_unc_keV": btu,
            # AME prints the atomic mass as an integer part (u) and micro-u: "1 008664.91590".
            "atomic_mass_micro_u": format(int(f["mass_u_int"]) * 1000000 + Decimal(mu), "f") if mu else None,
            "atomic_mass_unc_micro_u": muu,
            "estimated": bool(me_est or ba_est or mu_est),
        }
        if bt_est:
            row["beta_decay_energy_estimated"] = True
        rows[slug] = row
    # Derived: total binding energy from the mass excesses, as exact decimal strings.
    dn = Decimal(rows["n-1"]["mass_excess_keV"])
    dh = Decimal(rows["h-1"]["mass_excess_keV"])
    for row in rows.values():
        if row["A"] > 1 and row["mass_excess_keV"] is not None and not row["estimated"]:
            b = row["Z"] * dh + row["N"] * dn - Decimal(row["mass_excess_keV"])
            row["binding_energy_keV"] = format(b, "f")
            if row["binding_energy_per_A_unc_keV"] is not None:
                row["binding_energy_unc_keV"] = format(Decimal(row["binding_energy_per_A_unc_keV"]) * row["A"], "f")
            row["binding_energy_derivation"] = "Z*Delta(1H) + N*Delta(n) - Delta; uncertainty = AME sigma(B/A) * A"
    entry = "ame-2020"
    return {
        "values.json": dump(rows),
        "licence.json": dump(AME_LICENCE),
        "tabular.jsonld": dump(
            {
                "$schema": "folio-tabular-records/v1",
                "@id": f"library/{entry}/tabular",
                "format": "fixed-width",
                "source": {
                    "file": "library/mass_1.mas20.txt",
                    "sha256": hashlib.sha256(raw).hexdigest(),
                    "bytes": len(raw),
                    "edition": "AME2020",
                    "publisher": "IAEA Atomic Mass Data Center",
                    "primaryUrl": "https://www-nds.iaea.org/amdc/ame2020/mass_1.mas20.txt",
                    "citation": "W.J. Huang, M. Wang, F.G. Kondev, G. Audi, S. Naimi, Chinese Physics C 45, 030002 (2021); M. Wang et al., Chinese Physics C 45, 030003 (2021)",
                    "fortranFormat": "a1,i3,i5,i5,i5,1x,a3,a4,1x,f14.6,f12.6,f13.5,1x,f10.5,1x,a2,f13.5,f11.5,1x,i3,1x,f13.6,f12.6",
                },
                "sheets": [
                    {
                        "name": "AME2020 atomic masses",
                        "headers": ["Nuclide", "Mass excess", "Binding energy/A", "Beta-decay energy", "Atomic mass"],
                        "rows": len(rows),
                        "columns": 5,
                    }
                ],
            }
        ),
        **_manifest_and_block(entry, "AME2020 atomic masses", ["Nuclide", "Mass excess", "Binding energy/A", "Beta-decay energy", "Atomic mass"]),
    }


def _manifest_and_block(entry: str, label: str, headers: list[str]) -> dict[str, str]:
    man_id = f"https://litlfred.github.io/folio-assistant/assets/library/jsonld/qou/{entry}/manifest.jsonld"
    return {
        "manifest.jsonld": dump(
            {
                "@context": CONTEXT,
                "@id": man_id,
                "@type": ["cat-harness:SourceDocument"],
                "title": entry,
                "contains": [f"library/{entry}/blocks/table-001"],
                "provenance": "ingested",
                "inSubgraph": "https://litlfred.github.io/qou/directory/library",
                "meta": {"title_source": "slug", "tabular_record": "folio-tabular-records/v1", "tabular_depth": "table"},
            }
        ),
        "blocks/table-001.jsonld": dump(
            {
                "@context": CONTEXT,
                "@id": f"library/{entry}/blocks/table-001",
                "@type": ["cat-harness:Block", "doco:Table"],
                "kind": "table",
                "label": label,
                "headers": headers,
                "derivedFrom": man_id,
                "sourceDocument": man_id,
                "provenance": "ingested",
            }
        ),
    }


def entries() -> dict[str, dict[str, str]]:
    return {"codata-2018": codata_entry(2018), "codata-2022": codata_entry(2022), "ame-2020": ame_entry()}


#: Other copies of CODATA 2022 in the tree. `library/codata-2022` is canonical for qou; these
#: must agree with it row for row or `--check` fails.
SUBSTRATE_ALLASCII = ROOT / "tools/qou-substrate/python/qou_substrate/data/allascii.txt"
SCI_REL = Path("folio-assistant-sci/library/codata-2022/values.json")


def sci_copy() -> Path | None:
    import os  # noqa: PLC0415

    cands = []
    if os.environ.get("FOLIO_ASSISTANT_ROOT"):
        cands.append(Path(os.environ["FOLIO_ASSISTANT_ROOT"]).expanduser() / SCI_REL)
    cands += [ROOT / SCI_REL, ROOT / "folio-assistant" / SCI_REL, ROOT.parent / "folio-assistant" / SCI_REL]
    return next((p for p in cands if p.is_file()), None)


def copy_disagreements() -> list[str]:
    """Rows where another CODATA 2022 copy differs from library/codata-2022 (canonical)."""
    canon = json.loads((LIB / "codata-2022/values.json").read_text())
    out = []
    nist = SUBSTRATE_ALLASCII.read_text()
    body = nist.split("-" * 20, 1)[1].split("\n", 1)[1]  # drop NIST's header block
    copies = [("tools/qou-substrate/.../allascii.txt", codata_rows(body))]
    sci = sci_copy()
    if sci is None:
        print("note: folio-assistant-sci/library/codata-2022 not mounted; that copy was not compared")
    else:
        copies.append((str(SCI_REL), json.loads(sci.read_text())))
    for name, rows in copies:
        for slug in sorted(set(canon) | set(rows)):
            a, b = canon.get(slug), rows.get(slug)
            if a is None or b is None or (a["value"], a["uncertainty"]) != (b["value"], b["uncertainty"]):
                out.append(f"{name}: `{slug}` canonical {a and (a['value'], a['uncertainty'])} vs copy {b and (b['value'], b['uncertainty'])}")
    return out


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--check", action="store_true")
    args = ap.parse_args()
    stale = []
    for entry, files in entries().items():
        for rel, text in files.items():
            p = LIB / entry / rel
            if args.check:
                if not p.exists() or p.read_text() != text:
                    stale.append(str(p.relative_to(ROOT)))
            else:
                p.parent.mkdir(parents=True, exist_ok=True)
                p.write_text(text)
    if args.check:
        for s in stale:
            print(f"stale: {s} (run python3 scripts/ingest-reference-datasets.py)")
        bad = copy_disagreements()
        for b in bad:
            print(f"copy drift: {b}. library/codata-2022 is canonical; fix the copy.")
        if not stale and not bad:
            print("library entries current; CODATA 2022 copies agree with library/codata-2022")
        return 1 if (stale or bad) else 0
    print("wrote library/codata-2018, library/codata-2022, library/ame-2020")
    return 0


if __name__ == "__main__":
    sys.exit(main())
