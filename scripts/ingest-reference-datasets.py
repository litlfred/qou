#!/usr/bin/env python3
"""Ingest CODATA, AME and PDG reference datasets into ``library/<entry>/`` (KG library entries).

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
  * PDG 2024: the PDG's own database file ``pdg.sqlite`` from the PyPI package ``pdg==0.1.4``
    (sha256 pinned), because pdg.lbl.gov is refused by this environment's egress policy.
    Summary-table masses, widths and lifetimes; values are read from the published display
    string, never from the database's REAL columns. Set ``PDG_SQLITE`` or install the package;
    without it, ``library/pdg-2024`` is left as committed and not checked.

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


def _conform_tabular_v1(rec: dict) -> dict:
    """Fill the fields the platform's ``folio-tabular-records/v1`` schema and ``check:l1-complete`` require.

    Shapes here are COUNTED from the parsed rows, so ``shape_source`` is ``counted``. The
    source file's mtime is not recorded (``null``, a determined unknown), and the file is a
    text/database file with no magic bytes, so ``mimetype_source`` is ``unrecognised`` with
    ``mimetype_sniffed`` ``null`` — the pairing the platform's source schema requires.
    The narrative slot starts ``not-authored``; no agent text is invented.
    """
    rec["source"] = {
        **rec["source"],
        "mtime": None,
        "mimetype_sniffed": None,
        "mimetype_source": "unrecognised",
    }
    for sheet in rec["sheets"]:
        sheet.setdefault("shape_source", "counted")
    rec["n_sheets"] = len(rec["sheets"])
    rec["header_vocabulary"] = list(dict.fromkeys(h for sh in rec["sheets"] for h in sh["headers"]))
    rec["narrative"] = {"text": None, "state": "not-authored"}
    return rec


def dump(obj) -> str:
    if isinstance(obj, dict) and obj.get("$schema") == "folio-tabular-records/v1":
        obj = _conform_tabular_v1(obj)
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


# ---------------------------------------------------------------------------------------
# PDG 2024
# ---------------------------------------------------------------------------------------
#: The official PDG database file, as shipped in the `pdg` package on PyPI (version 0.1.4 is
#: the 2024 edition). pdg.lbl.gov is refused by this environment's egress policy, so the copy
#: comes from PyPI; its sha256 is pinned so a different file is refused rather than ingested.
PDG_SQLITE_SHA256 = "a925777fd0066bce4a90752959c07a87d3834a8d68f39a53ba8cd38d22fd532e"
PDG_OBTAINED_FROM = (
    "PyPI package pdg==0.1.4 (https://pypi.org/project/pdg/0.1.4/), file pdg/pdg.sqlite, "
    "the PDG's own 2024 database release (data_release_timestamp 2025-04-14 13:53:03 PDT). "
    "pdg.lbl.gov itself is refused by this session's network policy."
)
PDG_LICENCE = {
    "status": "stated",
    "licence": "CC BY 4.0",
    "statedIn": "pdginfo table of pdg.sqlite: license = 'CC BY 4.0'",
    "attribution": "S. Navas et al. (Particle Data Group), Phys. Rev. D 110, 030001 (2024)",
    "searched": ["pdg.sqlite table pdginfo (row 'license')"],
}
_PDG_NUM = r"[0-9]+(?:\.[0-9]*)?|\.[0-9]+"
_PDG_RE = re.compile(
    rf"^(?P<approx>~)?\(?(?P<v>{_PDG_NUM})(?P<errs>(?:\+-(?:{_PDG_NUM})|\+(?:{_PDG_NUM})-(?:{_PDG_NUM}))*)\)?"
    rf"(?:E(?P<exp>[-+]?[0-9]+))?$"
)
_PDG_ERR = re.compile(rf"\+-({_PDG_NUM})|\+({_PDG_NUM})-({_PDG_NUM})")


def pdg_sqlite() -> Path | None:
    import importlib.util  # noqa: PLC0415
    import os  # noqa: PLC0415

    cands = []
    if os.environ.get("PDG_SQLITE"):
        cands.append(Path(os.environ["PDG_SQLITE"]).expanduser())
    spec = importlib.util.find_spec("pdg")
    if spec and spec.submodule_search_locations:
        cands += [Path(d) / "pdg.sqlite" for d in spec.submodule_search_locations]
    for c in cands:
        if c.is_file() and hashlib.sha256(c.read_bytes()).hexdigest() == PDG_SQLITE_SHA256:
            return c
    return None


def _scale(s: str, exp: str | None) -> str:
    """Apply a printed power of ten to a decimal string without a float."""
    if exp is None:
        return s
    d = Decimal(s).scaleb(int(exp))
    return format(d, "f") if -30 < d.adjusted() < 30 else str(d)


def pdg_parse(display: str, limit_type: str | None) -> dict:
    t = display.replace(" ", "")
    if limit_type in ("U", "L"):
        m = re.match(rf"^[<>]=?({_PDG_NUM})(?:E([-+]?[0-9]+))?$", t)
        return {"kind": "upper-limit" if limit_type == "U" else "lower-limit",
                "value": _scale(m.group(1), m.group(2)) if m else None, "uncertainty": None}
    if limit_type == "R":
        parts = [p for p in display.split("to")]
        nums = [p.strip() for p in parts]
        ok = all(re.fullmatch(_PDG_NUM, n) for n in nums)
        out = {"kind": "range", "value": None, "uncertainty": None,
               "low": nums[0] if ok else None, "high": nums[-1] if ok else None}
        if ok and len(nums) == 3:
            out["value"] = nums[1]
        return out
    m = _PDG_RE.match(t)
    if not m:
        return {"kind": "unparsed", "value": None, "uncertainty": None}
    exp = m.group("exp")
    out = {"kind": "approximate" if m.group("approx") else "measured", "value": _scale(m.group("v"), exp), "uncertainty": None}
    errs = []
    for e in _PDG_ERR.finditer(m.group("errs") or ""):
        if e.group(1) is not None:
            errs.append({"plus": _scale(e.group(1), exp), "minus": _scale(e.group(1), exp)})
        else:
            errs.append({"plus": _scale(e.group(2), exp), "minus": _scale(e.group(3), exp)})
    if len(errs) == 1 and errs[0]["plus"] == errs[0]["minus"]:
        out["uncertainty"] = errs[0]["plus"]
    elif len(errs) == 1:
        out["uncertainty_plus"], out["uncertainty_minus"] = errs[0]["plus"], errs[0]["minus"]
    elif errs:
        out["uncertainties"] = errs  # e.g. stat then syst, as printed
    return out


def pdg_entry() -> dict[str, str] | None:
    import sqlite3  # noqa: PLC0415

    src = pdg_sqlite()
    if src is None:
        return None
    raw = src.read_bytes()
    con = sqlite3.connect(f"file:{src}?mode=ro", uri=True)
    info = dict(con.execute("select name, value from pdginfo"))
    q = (
        "select d.pdgid, i.description, i.data_type, d.value_type, d.limit_type, d.display_value_text,"
        " d.unit_text, d.scale_factor, d.comment, i.parent_pdgid"
        " from pdgdata d join pdgid i on i.id = d.pdgid_id"
        " where d.in_summary_table = 1 and i.data_type in ('M', 'G', 'T') order by d.pdgid, d.sort"
    )
    recs = []
    for pid, desc, dtype, vtype, lim, disp, unit, sf, comment, parent in con.execute(q):
        rec = {
            "quantity": desc, "pdgid": pid, "parent_pdgid": parent,
            "data_type": {"M": "mass", "G": "width", "T": "lifetime"}[dtype],
            "pdg_value_type": vtype, "display": disp.strip(), "unit": unit,
        }
        rec.update(pdg_parse(disp.strip(), lim))
        if sf is not None:
            rec["scale_factor"] = format(Decimal(str(sf)).normalize(), "f")  # PDG stores S as REAL; quoted as given
        if comment:
            rec["comment"] = comment
        recs.append(rec)
    # Slugs: the PDG description, mechanically slugified. A charge sign is a '+-', '+' or '-'
    # ending a word ('pi+- MASS', 'Xi(1530)- WIDTH') and becomes pm / plus / minus; any other
    # '-' is a hyphen ('d-QUARK MASS').
    # A description shared by several rows gets '-<pdgid>' on every member; a pdgid with several
    # summary rows (S012T: with and without CPT) also gets its comment. The record keeps both.
    def base(d: str) -> str:
        d = re.sub(r"\+-(?=[\s)]|$)", " pm ", d)
        d = re.sub(r"\+(?=[\s)]|$)", " plus ", d)
        d = re.sub(r"-(?=[\s)]|$)", " minus ", d)
        return slugify(d.replace("+", " plus "))

    by_base: dict[str, list] = {}
    for r in recs:
        by_base.setdefault(base(r["quantity"]), []).append(r)
    rows: dict = {}
    for b, group in by_base.items():
        for r in group:
            slug = b if len(group) == 1 else f"{b}-{r['pdgid'].lower()}"
            if sum(1 for g in group if g["pdgid"] == r["pdgid"]) > 1:
                slug = f"{slug}-{slugify(r.get('comment') or '')}"
            if slug in rows:
                raise SystemExit(f"pdg slug collision: {slug}")
            rows[slug] = r
    rows = dict(sorted(rows.items()))
    entry = "pdg-2024"
    headers = ["Quantity", "PDG id", "Value", "Uncertainty", "Unit"]
    return {
        "values.json": dump(rows),
        "licence.json": dump(PDG_LICENCE),
        "tabular.jsonld": dump(
            {
                "$schema": "folio-tabular-records/v1",
                "@id": f"library/{entry}/tabular",
                "format": "sqlite",
                "source": {
                    "file": "pdg.sqlite (not committed; identified by sha256)",
                    "sha256": hashlib.sha256(raw).hexdigest(),
                    "bytes": len(raw),
                    "edition": info.get("edition"),
                    "publisher": info.get("producer"),
                    "primaryUrl": "https://pdg.lbl.gov/2024/api/index.html",
                    "obtainedFrom": PDG_OBTAINED_FROM,
                    "citation": info.get("citation"),
                    "dataRelease": info.get("data_release_timestamp"),
                    "selection": "pdgdata rows with in_summary_table = 1 and data_type in (M, G, T); values read from display_value_text, never from the REAL columns",
                },
                "sheets": [{"name": "PDG 2024 summary-table masses, widths and lifetimes", "headers": headers, "rows": len(rows), "columns": len(headers)}],
            }
        ),
        **_manifest_and_block(entry, "PDG 2024 summary-table masses, widths and lifetimes", headers),
    }


def entries() -> dict[str, dict[str, str]]:
    out = {"codata-2018": codata_entry(2018), "codata-2022": codata_entry(2022), "ame-2020": ame_entry()}
    pdg = pdg_entry()
    if pdg is None:
        print(f"note: pdg.sqlite (sha256 {PDG_SQLITE_SHA256[:12]}…) not found; library/pdg-2024 not regenerated or checked. "
              "Install pdg==0.1.4 or set PDG_SQLITE.")
    else:
        out["pdg-2024"] = pdg
    return out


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
    written = []
    for entry, files in entries().items():
        written.append(entry)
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
    print("wrote library/" + ", library/".join(written))
    return 0


if __name__ == "__main__":
    sys.exit(main())
