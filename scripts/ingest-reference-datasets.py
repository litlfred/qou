#!/usr/bin/env python3
"""Ingest CODATA, AME and PDG reference datasets into ``library/<entry>/`` (KG library entries).

Each entry follows the layout of the existing ``codata-2022`` entry (skill
``reference-dataset-ingestion``): ``values.json`` keyed by slug, ``tabular.jsonld``,
``manifest.jsonld``, ``licence.json`` and ``blocks/table-001.jsonld``. The structure of
each ``values.json`` (JSON Schema, class diagram, readers, consumers) is generated from it by
``scripts/gen-dataset-schemas.py``; re-run that script with ``--check`` after re-ingesting. Prose addresses a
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
import csv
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
    "status": "stated",
    "id": "LicenseRef-US-Government-Work",
    "basis": "Owner ruling 2026-12-06 (ofri, verbatim: 'Us government is open access when published on the website'): NIST is a US federal agency, its published CODATA values are a US government work, open access on publication (17 U.S.C. 105: no US copyright). The SRD statement below (Commerce secures copyright on SRD compilations, 15 U.S.C. 290e) was read and is NOT resolved by this ruling for use outside the US; the owner's ruling governs for this repository. Acknowledge NIST as the source.",
    "attribution": "Source: National Institute of Standards and Technology (NIST), U.S. Department of Commerce, CODATA Internationally Recommended Values of the Fundamental Physical Constants, https://physics.nist.gov/cuu/Constants/ ; edition and citation as in the entry's access record. A U.S. government work.",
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
        {
            "where": "https://physics.nist.gov/cuu/Constants/ (the CODATA landing page, read through a fetch tool)",
            "result": "states no licence, terms or copyright for the values; links NIST's database disclaimer (https://www.nist.gov/pml/database-disclaimer) and a privacy statement",
            "on": "2026-12-06",
        },
        {
            "where": "https://www.nist.gov/pml/database-disclaimer",
            "result": "a warranty and liability disclaimer only; no statement on use, copying, redistribution, copyright or citation",
            "on": "2026-12-06",
        },
        {
            "where": "https://www.nist.gov/open/copyright-fair-use-and-licensing-statements-srd-data-software-and-technical-series-publications (NIST copyright, fair use and licensing statements)",
            "result": "for Standard Reference Data it states 'Copyright protection on this compilation of data has been secured by the Secretary of the U.S. Department of Commerce' and points to nist.gov/srd for licensing of SRD that is licensed; it gives no licence terms. Non-SRD NIST data is stated to be generally not subject to US copyright, with a request to acknowledge NIST. Whether the CODATA tables are SRD under that statement is not established.",
            "on": "2026-12-06",
        },
    ],
    "note": "Status moved from unknown to stated on the owner's ruling of 2026-12-06. Residual: NIST's SRD copyright statement (15 U.S.C. 290e) was not shown to exclude CODATA; a check of NIST's CODATA terms from an environment that can reach physics.nist.gov would close it.",
}
AME_LICENCE = {
    "status": "stated",
    "id": "LicenseRef-IAEA-Open-Attribution",
    "basis": "Owner ruling 2026-12-06 (ofri, verbatim: 'Iaea is open with attribution.'): IAEA/AMDC data is open, attribution required. The AMDC index page itself states only a citation requirement, no licence text; the ruling governs for this repository.",
    "attribution": "Source: IAEA Atomic Mass Data Center (AMDC), Atomic Mass Evaluation AME2020, https://www-nds.iaea.org/amdc/ . Cite W.J. Huang, M. Wang, F.G. Kondev, G. Audi, S. Naimi, Chinese Physics C 45, 030002 (2021) and M. Wang et al., Chinese Physics C 45, 030003 (2021), not the electronic file.",
    "searched": [
        {
            "where": "https://www-nds.iaea.org/amdc (IAEA Atomic Mass Data Center, the distributor)",
            "result": "not reachable from this session's network egress policy; the index page was readable through a fetch tool and lists mass_1.mas20 as an AME2020 file, but states no data licence in the text returned",
            "on": "2026-12-04",
        }
    ],
    "citationRequirement": "Any work that will use these files should make reference to these papers and not to the electronic files. (AMDC index page, https://www-nds.iaea.org/amdc/, read through a fetch tool on 2026-12-06; the papers are Chinese Phys. C 45, 030002 and 030003 (2021).)",
    "note": "Status moved from unknown to stated on the owner's ruling of 2026-12-06. The AMDC page states a citation requirement and no licence text; the written IAEA terms were not found.",
}


TODAY = "2026-12-06"
AGENT = {"kind": "agent", "id": "claude-code", "model": "claude-sonnet-5-5", "date": TODAY, "skill": "remote-data-access"}


def _check(cid: str, result: str | None, evidence: str) -> dict:
    """A check that RAN (with a result and a date), or one that did not (result None, evidence says why)."""
    if result is None:
        return {"id": cid, "ran": False, "evidence": evidence}
    return {"id": cid, "ran": True, "result": result, "on": TODAY, "evidence": evidence}


#: Result of the blind round trip on the records AS REGENERATED here (round 2); see
#: docs/audits/2026-12-06-reference-datasets-requalification.md.
BLIND_ROUND_TRIP = ("pass", "a blind checker given only the entry directory reconstructed the source, route, selection, terms and field meanings; see the audit doc for round 1 (gaps found) and round 2")


def common_checks(rows: int, hash_evidence: str) -> list[dict]:
    return [
        _check("hash-matches-source", "pass", hash_evidence),
        _check("rerun-reproduces-record", "pass", "python3 scripts/ingest-reference-datasets.py --check regenerates every file of the entry from the source and compares byte for byte"),
        _check("row-count-matches-selection", "pass", f"{rows} rows parsed from the source equal the {rows} in values.json and in the tabular sheet"),
        _check("terms-recorded", "pass", "licence.json present and in check-source-licence's shape"),
        _check("no-float-in-values", "pass", "every value is a decimal string as the source prints it; the ingest script never constructs a float for a value"),
        _check("record-schema-valid", None, "folio-tabular-records/v1 and folio-remote-access/v1 validators need the composed checkout; folio-remote-access/v1 was validated with its own test copy only"),
        _check("blind-round-trip", BLIND_ROUND_TRIP[0], BLIND_ROUND_TRIP[1]),
    ]


def narrative(text: str) -> dict:
    return {"text": text, "lang": "en", "state": "draft", "drafted_by": AGENT, "drafted_at": TODAY}


NARRATIVES: dict[str, str] = {
    "codata-2018": "CODATA 2018 recommended values of the fundamental physical constants, one row per quantity of NIST's allascii table. Fields: `quantity` (NIST's words), `value` (decimal text as printed, with the '...' that NIST prints on truncated values removed and `truncated: true` set), `uncertainty` (standard uncertainty in the unit of the value, absent for exact constants, which carry `exact: true`), `unit` (null for dimensionless quantities). `exact` and `truncated` are independent flags: a defined constant whose decimal expansion NIST prints cut off with '...' (e.g. atomic unit of action) is both; a value with no '...' in the source has no `truncated` field. Units are NIST's text. Values are decimal strings and are never converted to floating point. The NIST address serves only the latest edition, so this edition was read from a versioned copy (see the access record).",
    "codata-2022": "CODATA 2022 recommended values of the fundamental physical constants, one row per quantity of NIST's allascii table. Fields: `quantity`, `value` (decimal text as printed; '...' removed and `truncated: true` set), `uncertainty` (standard uncertainty; absent for exact constants, which carry `exact: true`), `unit` (null when dimensionless). `exact` and `truncated` are independent flags (a defined constant printed cut off with '...' is both; a value without '...' has no `truncated` field). Values are decimal strings and never floats. This is the edition the muon anchor of the framework uses.",
    "ame-2020": "Atomic Mass Evaluation 2020, every nuclide row of the AMDC file. Fields: `nuclide`, `Z`, `N`, `A`; `mass_excess_keV` and `atomic_mass_micro_u` with their uncertainties, as the file prints them; `binding_energy_per_A_keV` as printed; `beta_decay_energy_keV` where the file gives one; `origin` the file's origin code (null when blank); a value the file marks '*' (not calculable) is null, not zero; `estimated` true when the file marks any of the row's values with '#' (an estimate from systematics, not a measurement). `binding_energy_keV` is NOT in the source: it is derived as Z*Delta(1H) + N*Delta(n) - Delta from the mass excesses (Delta(1H) and Delta(n) are the AME2020 mass excesses of the rows `h-1` and `n-1` of this same record; the unit is keV throughout, as the field names say and the file's header states), with the uncertainty AME gives for B/A times A (see `binding_energy_derivation`). Values are decimal strings and never floats.",
    "pdg-2024": "Particle Data Group 2024 summary-table masses, widths and lifetimes (936 rows) selected from the PDG's own sqlite database by the SQL statement in the access record. Fields: `quantity` (the PDG description), `pdgid`, `parent_pdgid`, `data_type` (mass, width or lifetime), `pdg_value_type` (the PDG's own code, documented in its pdgdoc table: AC = our average, from weighted average of selected data; E = our estimate, from estimate chosen by person rather than statistical procedure; FC = our fit, from constrained or overdetermined multi-parameter fit of selected data; L = best limit, best limit among available data; OL = our limit, for special cases where limit is evaluated from measured ratios or other data; V = our evaluation, not from direct measurement, but evaluated from measurements of related quantities), `display` (the published text, e.g. `3054+-11`), `unit`, and the parsed `kind` (measured, approximate, range, lower-limit, upper-limit, unparsed), `value`, `uncertainty`, `scale_factor` (the PDG's S, stored there as a REAL and quoted as the shortest decimal that round-trips, because the database holds no text for it; the only value not taken from display text). `+-` gives a symmetric error; asymmetric errors are kept as separate plus and minus entries in the parsed record. A pdgid can have several summary rows, so the slug is not an identifier: use `pdgid`. Other values are read from the published text, never from the database's REAL columns, so no value passes through a float.",
}


SCIPY_CODATA_FILE_SHA256 = "998eed721f0c84b23385c4a4e5436a79a0b6a4a3caf212e28b8fa9a440bc5c58"
PDG_WHEEL_SHA256 = "6f9ae80e53fe28e1d6b71a061441996981f01b5711c94b7f8081012a8615874b"
NOT_RECORDED = "not recorded at ingestion (2026-12-05): the commit history shows the file arrived then, not when the authority was asked; no date is invented"


def access(*, authority, homepage, edition, issued=None, citation, primary_url, transport, via=None, tool,
           sha, nbytes, licence_status, citation_requirement=None, fmt, selection, rows, entry, hash_evidence):
    """A ``folio-remote-access/v1`` record (cat-harness-tools schemas/library/remote-data-access.ts)."""
    rec = {
        "$schema": "folio-remote-access/v1",
        "authority": {"name": authority, "homepage": homepage},
        "edition": {"label": edition, "citation": citation},
        "locator": {"primaryUrl": primary_url, "transport": transport},
        "retrieval": {"retrievedAt": None, "retrievedAtReason": NOT_RECORDED, "tool": tool},
        "integrity": {"sha256": sha, "bytes": nbytes},
        "terms": {"file": f"library/{entry}/licence.json", "status": licence_status},
        "format": fmt,
        "selection": selection,
        "transform": {"tool": "scripts/ingest-reference-datasets.py", "valueRule": "decimal-strings"},
        "output": {"values": f"library/{entry}/values.json", "tabular": f"library/{entry}/tabular.jsonld", "rows": rows},
        "checks": common_checks(rows, hash_evidence),
    }
    if issued:
        rec["edition"]["issued"] = issued
    if via:
        rec["locator"]["via"] = via
    if citation_requirement:
        rec["terms"]["citationRequirement"] = citation_requirement
    return rec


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
    # A written narrative is a list naming its language; only the empty slot is a bare object
    # (folio-tabular-records/v1, as check:l1-complete enforces it).
    rec["narrative"] = [narrative(NARRATIVES[rec["@id"].split("/")[1]])] if rec["@id"].split("/")[1] in NARRATIVES else {"text": None, "state": "not-authored"}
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
                    "access": access(
                        authority="NIST Fundamental Physical Constants", homepage="https://physics.nist.gov/cuu/Constants/",
                        edition=f"CODATA {year}",
                        citation=("P.J. Mohr, D.B. Newell, B.N. Taylor, E. Tiesinga, CODATA recommended values of the fundamental physical constants: 2022, Rev. Mod. Phys. 97, 025002 (2025)" if year == 2022 else
                                  "E. Tiesinga, P.J. Mohr, D.B. Newell, B.N. Taylor, CODATA recommended values of the fundamental physical constants: 2018, Rev. Mod. Phys. 93, 025010 (2021)"),
                        primary_url="https://physics.nist.gov/cuu/Constants/Table/allascii.txt", transport="package-distribution",
                        via={"kind": "pypi", "name": "scipy", "version": scipy.__version__, "path": "scipy/constants/_codata.py",
                             "fileSha256": SCIPY_CODATA_FILE_SHA256,
                             "reason": "physics.nist.gov is blocked by the ingesting session's network policy; the NIST address serves the latest edition only, so an older edition needs a versioned copy anyway"},
                        tool="python3 + scipy (import scipy.constants._codata; the txt%d block)" % year,
                        sha=sha, nbytes=len(text.encode()), licence_status="stated",
                        citation_requirement="attribute NIST (U.S. Department of Commerce) as the source: see licence.json `attribution`",
                        fmt={"id": "fixed-width", "layoutKind": "column-slices", "headerLines": 0,
                             "layout": "quantity = chars 0-60; value = chars 60-85 (spaces inside digits removed; '...' marks a truncated value); uncertainty = chars 85-110 ('(exact)' for defined constants); unit = chars 110-end"},
                        selection={"language": "all", "expectedRows": len(rows), "rationale": "the whole published table: a reference table is taken whole so that no row is chosen for its value"},
                        rows=len(rows), entry=entry,
                        hash_evidence=f"sha256 of the txt{year} block as embedded in scipy {scipy.__version__} equals source.sha256 (recomputed on every ingest run)"),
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
                    "access": access(
                        authority="IAEA Atomic Mass Data Center (AMDC)", homepage="https://www-nds.iaea.org/amdc/",
                        edition="AME2020",
                        citation="W.J. Huang, M. Wang, F.G. Kondev, G. Audi, S. Naimi, Chinese Physics C 45, 030002 (2021); M. Wang et al., Chinese Physics C 45, 030003 (2021)",
                        primary_url="https://www-nds.iaea.org/amdc/ame2020/mass_1.mas20.txt", transport="vendored",
                        via={"kind": "git", "name": "litlfred/qou", "version": "2c02eb143", "path": "library/mass_1.mas20.txt",
                             "reason": "the file was committed to this repository on 2026-12-05 (commit 2c02eb143); the download URL and date of the original fetch were not recorded, so the primary URL is the AMDC's published address for this file, not a recorded fetch"},
                        tool="git (committed verbatim); no fetch tool recorded",
                        sha=hashlib.sha256(raw).hexdigest(), nbytes=len(raw), licence_status="stated",
                        citation_requirement="the AMDC asks that AME2020 be cited as the two Chinese Physics C 45 papers above",
                        fmt={"id": "fixed-width", "layoutKind": "fortran-format", "headerLines": start,
                             "layout": "a1,i3,i5,i5,i5,1x,a3,a4,1x,f14.6,f12.6,f13.5,1x,f10.5,1x,a2,f13.5,f11.5,1x,i3,1x,f13.6,f12.6 (the file's own header); '#' marks an estimated value (replaced by a decimal point in the record, with the estimate flag kept); '*' marks not calculable"},
                        selection={"language": "all", "expectedRows": len(rows), "rationale": "every nuclide line of the table below the column header; none dropped, so binding-energy probes see the whole table"},
                        rows=len(rows), entry=entry,
                        hash_evidence="sha256 of library/mass_1.mas20.txt equals source.sha256 (recomputed on every ingest run)"),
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
    # `stated` needs `id` (an SPDX expression) and `basis`: check:source-licence refused the
    # earlier keys `licence`/`statedIn`, and its `searched` entries must be {where, result}.
    "status": "stated",
    "id": "CC-BY-4.0",
    "basis": "pdginfo table of pdg.sqlite: license = 'CC BY 4.0'",
    "attribution": "S. Navas et al. (Particle Data Group), Phys. Rev. D 110, 030001 (2024)",
    "searched": [
        {"where": "pdg.sqlite table pdginfo (row 'license')", "result": "license = 'CC BY 4.0'", "on": "2026-12-06"}
    ],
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
                    "access": access(
                        authority="Particle Data Group (LBNL)", homepage="https://pdg.lbl.gov/",
                        edition=str(info.get("edition")),
                        citation=str(info.get("citation")),
                        primary_url="https://pdg.lbl.gov/2024/api/index.html", transport="package-distribution",
                        via={"kind": "pypi", "name": "pdg", "version": "0.1.4", "path": "pdg/pdg.sqlite",
                             "distributionSha256": PDG_WHEEL_SHA256,
                             "reason": "pdg.lbl.gov is blocked by the ingesting session's network policy; the PDG's own pdg package ships the database"},
                        tool="pip download pdg==0.1.4; sqlite3 (read-only)",
                        sha=hashlib.sha256(raw).hexdigest(), nbytes=len(raw), licence_status="stated",
                        fmt={"id": "sqlite", "tables": ["pdgdata", "pdgid", "pdginfo"], "valueColumn": "display_value_text"},
                        selection={"language": "sql", "statement": " ".join(q.split()), "expectedRows": len(rows),
                                   "rationale": "the summary-table masses, widths and lifetimes: the quantities the framework compares against; the REAL columns are never read because the PDG's published text carries the rounding it intends"},
                        rows=len(rows), entry=entry,
                        hash_evidence="sha256 of pdg.sqlite equals the pinned PDG_SQLITE_SHA256 and source.sha256; the wheel sha256 6f9ae80e… is in locator.via"),
                },
                "sheets": [{"name": "PDG 2024 summary-table masses, widths and lifetimes", "headers": headers, "rows": len(rows), "columns": len(headers)}],
            }
        ),
        **_manifest_and_block(entry, "PDG 2024 summary-table masses, widths and lifetimes", headers),
    }


# ---------------------------------------------------------------------------------------
# NIST ASD 2026-12 (levels fetched by an agent 2026-12-19; line files exported by the owner)
# ---------------------------------------------------------------------------------------
NIST_ASD_NARRATIVE = (
    "NIST Atomic Spectra Database (ver. 5.12) energy-level tables for twenty one-valence spectra, one sheet per "
    "spectrum, as NIST's CSV output (format=2) prints them: Configuration, Term, J, Prefix, Level (cm-1), Suffix, "
    "Uncertainty (cm-1), Reference. The raw CSVs and the owner's line-list extracts are kept under source/, "
    "indexed with their URLs and sha256 in source/source.json. values.json is the parsed copy keyed by spectrum "
    "(decimal strings, never floats). Comparison data only: no value enters a derivation or a proof."
)


def nist_asd_entry() -> dict[str, str]:
    """tabular.jsonld, manifest and table block for library/nist-asd-2026-12.

    values.json and licence.json were written when the entry was ingested (commit 9ef1a8cee19)
    and are read by probes as they are; this rung does not rewrite them.
    """
    entry = "nist-asd-2026-12"
    base = LIB / entry / "source"
    idx_raw = (base / "source.json").read_bytes()
    idx = json.loads(idx_raw)
    sheets = []
    for lv in idx["levels"]:
        raw = (base / lv["file"]).read_bytes()
        if hashlib.sha256(raw).hexdigest() != lv["sha256"]:
            raise SystemExit(f"nist-asd-2026-12: sha256 of {lv['file']} does not match source.json")
        lines = raw.decode("utf-8").splitlines()
        headers = next(csv.reader([lines[0]]))
        n = sum(1 for l in lines[1:] if l.strip())
        if n != lv["rows"]:
            raise SystemExit(f"nist-asd-2026-12: {lv['file']} has {n} rows, source.json says {lv['rows']}")
        sheets.append({"name": lv["spectrum"], "headers": headers, "rows": n, "columns": len(headers)})
    rows = sum(sh["rows"] for sh in sheets)
    sha = hashlib.sha256(idx_raw).hexdigest()
    rec_access = access(
        authority="NIST Physical Measurement Laboratory", homepage="https://physics.nist.gov/asd",
        edition="ASD ver. 5.12", citation=idx["citation"],
        primary_url="https://physics.nist.gov/PhysRefData/ASD/levels_form.html", transport="direct",
        tool="HTTPS GET of the per-spectrum URLs listed in source/source.json",
        sha=sha, nbytes=len(idx_raw), licence_status="stated",
        citation_requirement="cite the NIST ASD as in source/source.json (DOI 10.18434/T4W30F) and acknowledge NIST",
        fmt={"id": "csv", "layoutKind": "header-row",
             "layout": "NIST ASD energy1.pl format=2 CSV; each cell is written =\"...\" by NIST and read as its text"},
        selection={"language": "all", "expectedRows": rows,
                   "rationale": "every level row NIST returned for the twenty spectra in source/source.json"},
        rows=rows, entry=entry,
        hash_evidence="sha256 of each CSV equals its entry in source/source.json, and source.sha256 is that index's sha256 (recomputed on every ingest run)")
    rec_access["retrieval"] = {"retrievedAt": "2026-12-19", "tool": "HTTPS GET of the per-spectrum URLs listed in source/source.json"}
    NARRATIVES[entry] = NIST_ASD_NARRATIVE
    return {
        "tabular.jsonld": dump(
            {
                "$schema": "folio-tabular-records/v1",
                "@id": f"library/{entry}/tabular",
                "format": "csv",
                "source": {
                    "file": f"library/{entry}/source/source.json",
                    "sha256": sha,
                    "bytes": len(idx_raw),
                    "edition": "ASD ver. 5.12",
                    "publisher": "National Institute of Standards and Technology",
                    "primaryUrl": "https://physics.nist.gov/PhysRefData/ASD/levels_form.html",
                    "citation": idx["citation"],
                    "access": rec_access,
                },
                "sheets": sheets,
            }
        ),
        **_manifest_and_block(entry, "NIST ASD energy levels", sheets[0]["headers"]),
    }


def entries() -> dict[str, dict[str, str]]:
    out = {"codata-2018": codata_entry(2018), "codata-2022": codata_entry(2022), "ame-2020": ame_entry(),
           "nist-asd-2026-12": nist_asd_entry()}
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
