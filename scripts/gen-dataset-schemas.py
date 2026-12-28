#!/usr/bin/env python3
"""Describe the internal structure of the reference datasets in the knowledge graph.

Issue #20952 (owner, 2026-12-27). Each reference dataset under ``library/<entry>/``
already records WHERE its bytes came from (``folio-remote-access/v1`` in
``tabular.jsonld``). This script records WHAT is inside and WHO reads it, as three
generated files per entry, in ``docs/reference-datasets/<entry>/``:

``values.schema.json``
    A JSON Schema (draft 2020-12) for ``values.json``: the slug key pattern, every
    field with its type, unit, nullability and meaning. ``values.json`` is validated
    against it, so the schema cannot claim a shape the data does not have.
    ``additionalProperties: false`` means a new field fails the check until it is
    declared here.

``schema.md``
    The same schema for a reader: a Mermaid class diagram (the UML view), a field
    table, the readers, the authority's own access route and the consumers.

``access.jsonld``
    The graph nodes (DCAT, PROV): the dataset; its distribution, which conforms to
    the schema; the reader services that serve it (the Python reader
    ``qou_substrate.library``, the Rust crate ``qou-constants``, prose
    ``{{ qou.library.<entry>.<slug> }}``); the authority's download or query
    address; and a ``consumers`` list of the files that read it.

Consumers are found from source text, so the list is only as good as the scan.
Three forms are recognised, and each consumer row says which:

* ``ref``: a literal ``qou.library.<entry>.<slug>`` (this covers the
  ``data-ref:`` tags that ``scripts/lean-ref-check.py`` resolves);
* ``python-call``: ``library.exact|mpf|record|uncertainty("<slug>"[, entry="…"])``;
* ``rust-const``: ``<module>::<CONST>`` of ``qou-constants`` (``codata2022::M_E_MEV``),
  resolved to its slug through ``crates/qou-constants/src/generated.rs``.

A read through a variable slug, a ``use`` list or a whole-table iteration is not
seen. The list is a lower bound, and ``schema.md`` says so.

Usage::

    python3 scripts/gen-dataset-schemas.py           # write the files
    python3 scripts/gen-dataset-schemas.py --check   # exit 1 on drift or invalid data

The field meanings are taken from the ingest code that writes each ``values.json``
(``scripts/ingest-reference-datasets.py``) and from the entry's own ``narrative``.
"""

from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LIB = ROOT / "library"
# The platform's library check allows only its own list of files inside an entry, so the
# generated descriptions live here, one folder per dataset.
OUT_DIR = "docs/reference-datasets"
SITE = "https://github.com/litlfred/qou/blob/main"
DEC = r"^-?(\d+(\.\d*)?|\.\d+)([eE][-+]?\d+)?$"
SLUG = r"^[a-z0-9][a-z0-9+-]*$"

# ── field specs ────────────────────────────────────────────────────────────────
# type: decimal (exact decimal string, never a float) | string | integer | boolean
#       | uncertainties (PDG list of {plus, minus})
# req: present on every record; null: the value may be JSON null.


def F(name, typ, desc, *, unit=None, req=True, null=False, enum=None, pattern=None):
    return {
        "name": name,
        "type": typ,
        "desc": desc,
        "unit": unit,
        "req": req,
        "null": null,
        "enum": enum,
        "pattern": pattern,
    }


CODATA_FIELDS = [
    F("quantity", "string", "The quantity's name exactly as CODATA prints it."),
    F(
        "value",
        "decimal",
        "The recommended value. A value CODATA prints with a trailing '...' "
        "(an exact value with infinitely many digits) is stored without it and marked `truncated`.",
        unit="the record's `unit`",
    ),
    F(
        "uncertainty",
        "decimal",
        "Standard uncertainty, in the same unit as `value`; null when the value is exact.",
        unit="the record's `unit`",
        null=True,
    ),
    F(
        "unit",
        "string",
        "Unit as CODATA prints it; null for a dimensionless quantity.",
        null=True,
    ),
    F("exact", "boolean", "True when CODATA marks the value '(exact)'."),
    F(
        "truncated",
        "boolean",
        "Present and true when CODATA printed the value with a trailing '...'.",
        req=False,
    ),
]

AME_FIELDS = [
    F(
        "nuclide",
        "string",
        "Nuclide label, mass number then element symbol (`4He`); `n` for the neutron.",
    ),
    F("Z", "integer", "Proton number."),
    F("N", "integer", "Neutron number."),
    F("A", "integer", "Mass number, Z + N."),
    F(
        "origin",
        "string",
        "AME origin code for the row (`x`, `-a`, `+n`, …); null when the column is blank.",
        null=True,
    ),
    F("mass_excess_keV", "decimal", "Mass excess Δ as printed.", unit="keV"),
    F("mass_excess_unc_keV", "decimal", "Uncertainty of the mass excess.", unit="keV"),
    F(
        "binding_energy_per_A_keV",
        "decimal",
        "Binding energy per nucleon B/A as printed.",
        unit="keV",
    ),
    F("binding_energy_per_A_unc_keV", "decimal", "Uncertainty of B/A.", unit="keV"),
    F(
        "beta_decay_energy_keV",
        "decimal",
        "β-decay energy where the file gives one; null where AME marks it '*' (not calculable) or leaves it blank.",
        unit="keV",
        null=True,
    ),
    F(
        "beta_decay_energy_unc_keV",
        "decimal",
        "Uncertainty of the β-decay energy; null with it.",
        unit="keV",
        null=True,
    ),
    F(
        "beta_decay_energy_estimated",
        "boolean",
        "Present and true when AME marks the β-decay energy with '#' (from systematics).",
        req=False,
    ),
    F(
        "atomic_mass_micro_u",
        "decimal",
        "Atomic mass in micro-u (integer part × 10⁶ + the printed micro-u).",
        unit="µu",
    ),
    F(
        "atomic_mass_unc_micro_u",
        "decimal",
        "Uncertainty of the atomic mass.",
        unit="µu",
    ),
    F(
        "estimated",
        "boolean",
        "True when AME marks any of the mass excess, B/A or atomic mass with '#' (an estimate from systematics, not a measurement).",
    ),
    F(
        "binding_energy_keV",
        "decimal",
        "DERIVED, not in the source: Z·Δ(¹H) + N·Δ(n) − Δ, from this record's own mass excesses. "
        "Present for measured rows with A > 1.",
        unit="keV",
        req=False,
    ),
    F(
        "binding_energy_unc_keV",
        "decimal",
        "DERIVED: AME's σ(B/A) × A.",
        unit="keV",
        req=False,
    ),
    F(
        "binding_energy_derivation",
        "string",
        "The formula used for the two derived fields.",
        req=False,
    ),
]

PDG_FIELDS = [
    F(
        "quantity",
        "string",
        "PDG description of the summary-table entry (`pi+- MASS`).",
    ),
    F("pdgid", "string", "PDG identifier of the entry (`S008M`)."),
    F("parent_pdgid", "string", "PDG identifier of the particle the entry belongs to."),
    F("data_type", "string", "What is measured.", enum=["mass", "width", "lifetime"]),
    F(
        "pdg_value_type",
        "string",
        "PDG value type code: AC average/conservative, E estimate, FC fit, L limit, "
        "V value from a single measurement, OL other limit.",
        enum=["AC", "E", "FC", "L", "V", "OL"],
    ),
    F(
        "display",
        "string",
        "The value exactly as PDG displays it (`139.57039+-0.00018`).",
    ),
    F("unit", "string", "Unit of every numeric field of the record."),
    F(
        "kind",
        "string",
        "How `display` was parsed.",
        enum=[
            "measured",
            "approximate",
            "range",
            "lower-limit",
            "upper-limit",
            "unparsed",
        ],
    ),
    F(
        "value",
        "decimal",
        "Central value; for a limit the limit; null for an unparsed display or a range without a centre.",
        unit="the record's `unit`",
        null=True,
    ),
    F(
        "uncertainty",
        "decimal",
        "Symmetric uncertainty, when PDG gives exactly one; else null.",
        unit="the record's `unit`",
        null=True,
    ),
    F(
        "uncertainty_plus",
        "decimal",
        "Upper asymmetric uncertainty.",
        unit="the record's `unit`",
        req=False,
    ),
    F(
        "uncertainty_minus",
        "decimal",
        "Lower asymmetric uncertainty.",
        unit="the record's `unit`",
        req=False,
    ),
    F(
        "uncertainties",
        "uncertainties",
        "Several uncertainties as printed (e.g. statistical then systematic), each {plus, minus}.",
        unit="the record's `unit`",
        req=False,
    ),
    F(
        "low",
        "decimal",
        "Lower end of a range.",
        unit="the record's `unit`",
        req=False,
        null=True,
    ),
    F(
        "high",
        "decimal",
        "Upper end of a range.",
        unit="the record's `unit`",
        req=False,
        null=True,
    ),
    F(
        "scale_factor",
        "decimal",
        "PDG scale factor S applied to the uncertainty.",
        req=False,
    ),
    F("comment", "string", "PDG's footnote for the entry.", req=False),
]

NIST_FIELDS = [
    F("configuration", "string", "Electron configuration (`2p6.3s`)."),
    F("term", "string", "Term symbol; a trailing `*` marks odd parity."),
    F("J", "string", "Total angular momentum, as printed (`1/2`)."),
    F(
        "prefix",
        "string",
        "NIST prefix to the level value (`[`, `(`), empty when none.",
    ),
    F(
        "level_cm-1",
        "decimal",
        "Level energy above the ground level.",
        unit="cm⁻¹",
        pattern=r"^(-?(\d+(\.\d*)?|\.\d+)([eE][-+]?\d+)?)?$",
    ),
    F(
        "suffix",
        "string",
        "NIST suffix to the level value (`]`, `)`, `+x`), empty when none.",
    ),
    F(
        "uncertainty_cm-1",
        "decimal",
        "Uncertainty of the level; empty string when NIST gives none.",
        unit="cm⁻¹",
        pattern=r"^(-?(\d+(\.\d*)?|\.\d+)([eE][-+]?\d+)?)?$",
    ),
    F("reference", "string", "NIST bibliography code for the level; empty when none."),
]

DATASETS = {
    "codata-2018": {
        "family": "codata",
        "record": "CodataValue",
        "label": "CODATA 2018 recommended values",
        "fields": CODATA_FIELDS,
        "rust_module": "codata2018",
    },
    "codata-2022": {
        "family": "codata",
        "record": "CodataValue",
        "label": "CODATA 2022 recommended values",
        "fields": CODATA_FIELDS,
        "rust_module": "codata2022",
    },
    "ame-2020": {
        "family": "ame",
        "record": "AmeNuclide",
        "label": "AME2020 atomic masses",
        "fields": AME_FIELDS,
        "rust_module": "ame2020",
    },
    "pdg-2024": {
        "family": "pdg",
        "record": "PdgSummaryValue",
        "label": "PDG 2024 summary-table masses, widths and lifetimes",
        "fields": PDG_FIELDS,
        "rust_module": "pdg2024",
    },
    "nist-asd-2026-12": {
        "family": "nist-asd",
        "record": "NistLevel",
        "label": "NIST ASD energy levels",
        "fields": NIST_FIELDS,
        "rust_module": None,
        "nested": "Spectrum",
    },
}

# The authority's own query interface, where it has one beyond the file download.
AUTHORITY_SERVICES = {
    "pdg-2024": {
        "name": "PDG API (pdgLive REST API and the `pdg` Python package)",
        "endpoint": "https://pdgapi.lbl.gov/",
        "note": "this entry was read from the PDG SQLite file, not from the API",
    },
    "nist-asd-2026-12": {
        "name": "NIST ASD energy-levels query (CGI)",
        "endpoint": "https://physics.nist.gov/cgi-bin/ASD/energy1.pl",
        "note": "one GET per spectrum, format=2 (CSV); the exact URLs are in source/source.json",
    },
}

READERS = [
    {
        "id": "reader/python",
        "name": "qou_substrate.library (Python)",
        "path": "tools/qou-substrate/python/qou_substrate/library.py",
        "api": "dataset(entry), record(slug, entry), exact(slug, field, entry), uncertainty(slug, entry), "
        "mpf(slug, field, entry), ref_value('qou.library.<entry>.<slug>[.<field>]')",
        "serves": None,
    },
    {
        "id": "reader/rust",
        "name": "qou-constants (Rust crate, generated by scripts/gen-qou-constants.py)",
        "path": "crates/qou-constants/src/lib.rs",
        "api": "codata2018, codata2022, ame2020, pdg2024 modules of named constants; *_TABLE arrays; codata_lookup",
        "serves": {"codata-2018", "codata-2022", "ame-2020", "pdg-2024"},
    },
    {
        "id": "reader/prose",
        "name": "Prose values {{ qou.library.<entry>.<slug>.<field> }}",
        "path": "tools/qou-substrate/python/qou_substrate/library.py",
        "api": "{{ qou.library.<entry>.<slug>.<field> }} in content blocks, resolved by the values pipeline",
        "serves": None,
    },
]

# ── JSON Schema ────────────────────────────────────────────────────────────────


def field_schema(f: dict) -> dict:
    if f["type"] == "decimal":
        s = {"type": "string", "pattern": f["pattern"] or DEC}
    elif f["type"] == "uncertainties":
        s = {
            "type": "array",
            "items": {
                "type": "object",
                "additionalProperties": False,
                "required": ["plus", "minus"],
                "properties": {
                    "plus": {"type": "string", "pattern": DEC},
                    "minus": {"type": "string", "pattern": DEC},
                },
            },
        }
    else:
        s = {"type": f["type"]}
    if f["enum"]:
        s["enum"] = list(f["enum"])
    if f["null"]:
        s["type"] = [s["type"], "null"]
        if "enum" in s:
            s["enum"].append(None)
    s["description"] = f["desc"]
    if f["unit"]:
        s["x-unit"] = f["unit"]
    if f["type"] == "decimal":
        s["x-valueKind"] = "exact-decimal-string"
    return s


def record_schema(fields: list[dict]) -> dict:
    return {
        "type": "object",
        "additionalProperties": False,
        "required": [f["name"] for f in fields if f["req"]],
        "properties": {f["name"]: field_schema(f) for f in fields},
    }


def json_schema(entry: str, spec: dict) -> dict:
    rec = record_schema(spec["fields"])
    base = {
        "$schema": "https://json-schema.org/draft/2020-12/schema",
        "$id": f"{SITE}/{OUT_DIR}/{entry}/values.schema.json",
        "title": f"{spec['label']} — library/{entry}/values.json",
        "description": "Generated by scripts/gen-dataset-schemas.py (issue #20952). Numbers are exact decimal "
        "strings and never floats. `x-unit` gives each field's unit.",
        "$defs": {spec["record"]: rec},
    }
    if spec.get("nested"):
        base["type"] = "object"
        base["description"] += (
            " Keyed by NIST spectrum name (`Al III`); each value is that spectrum's levels."
        )
        base["propertyNames"] = {"pattern": r"^[A-Z][a-z]? [IVXL]+$"}
        base["additionalProperties"] = {
            "type": "array",
            "items": {"$ref": f"#/$defs/{spec['record']}"},
        }
    else:
        base["type"] = "object"
        base["description"] += " Keyed by slug."
        base["propertyNames"] = {"pattern": SLUG}
        base["additionalProperties"] = {"$ref": f"#/$defs/{spec['record']}"}
    return base


# ── consumers ──────────────────────────────────────────────────────────────────

SCAN_SUFFIXES = {".py", ".rs", ".ts", ".md", ".lean"}
SKIP_DIRS = {
    "library",
    "reference-datasets",
    "fsh-guts",
    "node_modules",
    ".lake",
    ".git",
    "target",
    "_kg",
    "__pycache__",
}
SKIP_FILES = {"crates/qou-constants/src/generated.rs", "scripts/gen-dataset-schemas.py"}


def defaults() -> dict:
    return json.loads((LIB / "reference-dataset-defaults.json").read_text())["defaults"]


def rust_const_map() -> dict[tuple[str, str], str]:
    """(module, CONST) -> slug, from the generated Rust constants."""
    out: dict = {}
    gen = ROOT / "crates/qou-constants/src/generated.rs"
    if not gen.exists():
        return out
    module = None
    for line in gen.read_text().splitlines():
        m = re.match(r"\s*pub mod (\w+) \{", line)
        if m:
            module = m.group(1)
            continue
        m = re.match(r'\s*pub const (\w+): \w+ = \w+ \{ slug: "([^"]+)"', line)
        if m and module:
            out[(module, m.group(1))] = m.group(2)
    return out


def scan_files():
    for p in ROOT.rglob("*"):
        if p.suffix not in SCAN_SUFFIXES or not p.is_file():
            continue
        rel = p.relative_to(ROOT)
        if rel.parts[0] in SKIP_DIRS or any(part in SKIP_DIRS for part in rel.parts):
            continue
        if rel.as_posix() in SKIP_FILES:
            continue
        yield rel.as_posix(), p


def find_consumers(
    slugs: dict[str, set[str]],
) -> dict[str, dict[str, dict[str, set[str]]]]:
    """entry -> file -> {"slugs": set, "via": set}."""
    dflt = defaults()
    rmap = rust_const_map()
    mod_entry = {s["rust_module"]: e for e, s in DATASETS.items() if s["rust_module"]}
    mod_entry["codata"] = dflt["codata"]
    mod_entry["kg_default_codata"] = dflt["codata"]
    for (mod, const), slug in list(rmap.items()):
        if mod == mod_entry.get("codata").replace("-", ""):
            rmap.setdefault(("codata", const), slug)
            rmap.setdefault(("kg_default_codata", const), slug)
    ref_re = re.compile(
        r"qou\.library\.([a-z0-9-]+)\.([A-Za-z0-9+-]+(?:\.[A-Za-z0-9+-]+)*)"
    )
    py_re = re.compile(
        r"\blibrary\.(?:exact|mpf|record|uncertainty)\(\s*[\"']([a-z0-9+-]+)[\"']([^)]*)\)"
    )
    rs_re = re.compile(
        r"\b(codata2018|codata2022|ame2020|pdg2024|codata|kg_default_codata)::([A-Z][A-Z0-9_]*)\b"
    )
    out: dict = {}

    def add(entry, rel, slug, via):
        if entry not in slugs or slug not in slugs[entry]:
            return
        d = out.setdefault(entry, {}).setdefault(rel, {"slugs": set(), "via": set()})
        d["slugs"].add(slug)
        d["via"].add(via)

    for rel, p in scan_files():
        try:
            text = p.read_text(encoding="utf-8")
        except (UnicodeDecodeError, OSError):
            continue
        if "library" in text:
            for m in ref_re.finditer(text):
                entry, rest = m.group(1), m.group(2)
                if entry not in slugs:
                    continue
                # The slug may itself contain dots? No: slugs are [a-z0-9+-]; the tail is a field.
                add(entry, rel, rest.split(".")[0], "ref")
            if p.suffix == ".py":
                for m in py_re.finditer(text):
                    slug, args = m.group(1), m.group(2)
                    em = re.search(r"entry\s*=\s*[\"']([a-z0-9-]+)[\"']", args)
                    entry = em.group(1) if em else "codata"
                    entry = dflt.get(entry, entry)
                    add(entry, rel, slug, "python-call")
        if p.suffix == ".rs" and "::" in text:
            for m in rs_re.finditer(text):
                slug = rmap.get((m.group(1), m.group(2)))
                if slug:
                    add(mod_entry[m.group(1)], rel, slug, "rust-const")
    return out


# ── JSON-LD and Markdown ───────────────────────────────────────────────────────


def tabular_access(entry: str) -> dict:
    t = json.loads((LIB / entry / "tabular.jsonld").read_text())
    return (t.get("source") or {}).get("access") or {}


def access_jsonld(entry: str, spec: dict, consumers: dict, n_records: int) -> dict:
    acc = tabular_access(entry)
    base = f"library/{entry}/"
    ds_id = f"{base}dataset"
    graph = [
        {
            "@id": ds_id,
            "@type": "dcat:Dataset",
            "dcterms:title": spec["label"],
            "dcterms:publisher": (acc.get("authority") or {}).get("name"),
            "dcterms:bibliographicCitation": (acc.get("edition") or {}).get("citation"),
            "dcat:landingPage": {"@id": (acc.get("authority") or {}).get("homepage")}
            if (acc.get("authority") or {}).get("homepage")
            else None,
            "dcterms:license": {"@id": f"{base}licence.json"},
            "prov:wasDerivedFrom": {"@id": (acc.get("locator") or {}).get("primaryUrl")}
            if (acc.get("locator") or {}).get("primaryUrl")
            else None,
            "dcterms:source": {"@id": f"{base}tabular"},
            "dcterms:hasPart": {"@id": f"{base}blocks/table-001"},
            "dcat:distribution": {"@id": f"{base}values.json"},
            "dcat:keyword": [spec["family"]],
        },
        {
            "@id": f"{base}values.json",
            "@type": "dcat:Distribution",
            "dcat:mediaType": "application/json",
            "dcterms:conformsTo": {"@id": f"{OUT_DIR}/{entry}/values.schema.json"},
            "dcat:downloadURL": {"@id": f"{SITE}/library/{entry}/values.json"},
            "fac:recordType": spec["record"],
            "fac:recordCount": n_records,
            "fac:keyedBy": "NIST spectrum name" if spec.get("nested") else "slug",
        },
        {
            "@id": f"{OUT_DIR}/{entry}/values.schema.json",
            "@type": "dcterms:Standard",
            "dcterms:format": "JSON Schema 2020-12",
            "dcterms:description": f"Field-level schema of values.json; diagram in {OUT_DIR}/{entry}/schema.md",
        },
    ]
    for r in READERS:
        if r["serves"] is not None and entry not in r["serves"]:
            continue
        graph.append(
            {
                "@id": f"{base}{r['id']}",
                "@type": "dcat:DataService",
                "dcterms:title": r["name"],
                "dcat:servesDataset": {"@id": ds_id},
                "dcat:endpointDescription": r["api"],
                "dcat:endpointURL": {"@id": f"{SITE}/{r['path']}"},
            }
        )
    svc = AUTHORITY_SERVICES.get(entry)
    if svc:
        graph.append(
            {
                "@id": f"{base}authority-service",
                "@type": "dcat:DataService",
                "dcterms:title": svc["name"],
                "dcterms:publisher": (acc.get("authority") or {}).get("name"),
                "dcat:endpointURL": {"@id": svc["endpoint"]},
                "dcat:servesDataset": {"@id": ds_id},
                "rdfs:comment": svc["note"],
            }
        )
    rows = consumers.get(entry, {})
    graph.append(
        {
            "@id": f"{base}consumers",
            "@type": "prov:Collection",
            "rdfs:comment": "Files that read this dataset, found by scripts/gen-dataset-schemas.py from literal "
            'references only (`qou.library.<entry>.<slug>`, library.<fn>("<slug>"), qou-constants '
            "<module>::<CONST>). A lower bound.",
            "prov:hadMember": [
                {
                    "@id": f"{SITE}/{f}",
                    "fac:reads": sorted(v["slugs"]),
                    "fac:via": sorted(v["via"]),
                }
                for f, v in sorted(rows.items())
            ],
        }
    )
    for node in graph:
        for k in [k for k, v in node.items() if v is None]:
            del node[k]
    return {
        "@context": {
            "@base": "https://litlfred.github.io/folio/",
            "dcat": "http://www.w3.org/ns/dcat#",
            "dcterms": "http://purl.org/dc/terms/",
            "prov": "http://www.w3.org/ns/prov#",
            "rdfs": "http://www.w3.org/2000/01/rdf-schema#",
            "fac": "https://litlfred.github.io/folio-assistant/ns/fac#",
        },
        "@id": f"{base}access",
        "dcterms:description": "Generated by scripts/gen-dataset-schemas.py (issue #20952): the dataset, its "
        "schema, the services that read it and the files that consume it.",
        "@graph": graph,
    }


def mermaid(entry: str, spec: dict, readers: list[str], authority: str | None) -> str:
    rec = spec["record"]
    lines = ["```mermaid", "classDiagram", "  direction LR"]
    ds = "Dataset"
    lines.append(f'  class {ds}["library/{entry}/values.json"]')
    lines.append(f"  class {rec} {{")
    for f in spec["fields"]:
        t = {"decimal": "decimal", "uncertainties": "Uncertainty[]"}.get(
            f["type"], f["type"]
        )
        opt = "?" if (not f["req"] or f["null"]) else ""
        unit = (
            f" [{f['unit']}]"
            if f["unit"] and not f["unit"].startswith("the record")
            else ""
        )
        lines.append(f"    +{t}{opt} {f['name'].replace('-', '_')}{unit}")
    lines.append("  }")
    if spec.get("nested"):
        lines.append(f"  class {spec['nested']} {{")
        lines.append("    +string name «key»")
        lines.append("  }")
        lines.append(f'  {ds} "1" *-- "many" {spec["nested"]} : keyed by spectrum name')
        lines.append(f'  {spec["nested"]} "1" *-- "many" {rec} : levels')
    else:
        lines.append(f'  {ds} "1" *-- "many" {rec} : keyed by slug')
    if any(f["type"] == "uncertainties" for f in spec["fields"]):
        lines.append("  class Uncertainty {")
        lines.append("    +decimal plus")
        lines.append("    +decimal minus")
        lines.append("  }")
        lines.append(f"  {rec} *-- Uncertainty")
    for i, r in enumerate(readers):
        cid = f"Reader{i}"
        lines.append(f'  class {cid}["{r}"]')
        lines.append(f"  {cid} ..> {ds} : reads")
    if authority:
        lines.append(f'  class Authority["{authority}"]')
        lines.append(f"  {ds} ..> Authority : derived from")
    lines.append("```")
    return "\n".join(lines)


def schema_md(entry: str, spec: dict, consumers: dict, n_records: int) -> str:
    acc = tabular_access(entry)
    readers = [
        r["name"] for r in READERS if r["serves"] is None or entry in r["serves"]
    ]
    auth = (acc.get("authority") or {}).get("name")
    out = [
        f"# {spec['label']}: structure of `values.json`",
        "",
        "<!-- Generated by scripts/gen-dataset-schemas.py (issue #20952). Do not edit; re-run the script. -->",
        "",
        f"`library/{entry}/values.json` holds {n_records} "
        + (
            "spectra, each a list of energy levels"
            if spec.get("nested")
            else f"records of type `{spec['record']}`, keyed by slug"
        )
        + ". Every number is an exact decimal string, never a float. The machine-readable schema is "
        f"[`values.schema.json`](values.schema.json), and `values.json` is validated against it. The graph nodes "
        f"(dataset, schema, readers, consumers) are in [`access.jsonld`](access.jsonld); where the bytes came from is in "
        f"[`tabular.jsonld`](../../../library/{entry}/tabular.jsonld).",
        "",
        "## Diagram",
        "",
        mermaid(entry, spec, readers, auth),
        "",
        f"## Fields of `{spec['record']}`",
        "",
        "| Field | Type | Unit | Required | Null | Meaning |",
        "|---|---|---|---|---|---|",
    ]
    for f in spec["fields"]:
        t = f["type"] + (f" ({', '.join(f['enum'])})" if f["enum"] else "")
        out.append(
            f"| `{f['name']}` | {t} | {f['unit'] or ''} | {'yes' if f['req'] else 'no'} | "
            f"{'yes' if f['null'] else 'no'} | {f['desc']} |"
        )
    out += ["", "## How to read it", ""]
    for r in READERS:
        if r["serves"] is None or entry in r["serves"]:
            out.append(
                f"- **{r['name']}** ([`{r['path']}`]({SITE}/{r['path']})): {r['api']}"
            )
    loc = acc.get("locator") or {}
    out += ["", "## Where it comes from", ""]
    if auth:
        out.append(
            f"- Authority: {auth}"
            + (f" ({loc.get('primaryUrl')})" if loc.get("primaryUrl") else "")
        )
    if loc.get("transport"):
        out.append(f"- Transport: `{loc['transport']}`")
    svc = AUTHORITY_SERVICES.get(entry)
    if svc:
        out.append(
            f"- Authority query interface: {svc['name']}, {svc['endpoint']} ({svc['note']})"
        )
    rows = consumers.get(entry, {})
    out += [
        "",
        f"## Consumers ({len(rows)} files)",
        "",
        "Found from literal references only: `qou.library.<entry>.<slug>` (including `data-ref:` tags), "
        '`library.exact|mpf|record|uncertainty("<slug>")` and `qou-constants` `<module>::<CONST>`. '
        "A read through a variable slug or a whole-table loop is not seen, so this is a lower bound.",
        "",
    ]
    if rows:
        out += ["| File | Reads | Via |", "|---|---|---|"]
        for f, v in sorted(rows.items()):
            sl = sorted(v["slugs"])
            shown = ", ".join(f"`{s}`" for s in sl[:6]) + (
                f" and {len(sl) - 6} more" if len(sl) > 6 else ""
            )
            out.append(
                f"| [`{f}`]({SITE}/{f}) | {shown} | {', '.join(sorted(v['via']))} |"
            )
    else:
        out.append("No consumer found.")
    return "\n".join(out) + "\n"


# ── main ───────────────────────────────────────────────────────────────────────


def dump(obj) -> str:
    return json.dumps(obj, indent=2, ensure_ascii=False) + "\n"


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument(
        "--check",
        action="store_true",
        help="exit 1 if a file would change or data is invalid",
    )
    args = ap.parse_args()
    try:
        import jsonschema  # noqa: PLC0415
    except ImportError:
        jsonschema = None
        print(
            "gen-dataset-schemas: jsonschema not installed; validation SKIPPED",
            file=sys.stderr,
        )

    data = {e: json.loads((LIB / e / "values.json").read_text()) for e in DATASETS}
    slugs = {e: set(d) for e, d in data.items() if not DATASETS[e].get("nested")}
    consumers = find_consumers(slugs)
    rc = 0
    for entry, spec in DATASETS.items():
        schema = json_schema(entry, spec)
        if jsonschema is not None:
            errs = list(
                jsonschema.Draft202012Validator(schema).iter_errors(data[entry])
            )
            for e in errs[:10]:
                print(
                    f"INVALID {entry}: {'/'.join(map(str, e.absolute_path))}: {e.message[:200]}"
                )
            if errs:
                print(f"INVALID {entry}: {len(errs)} error(s)")
                rc = 1
        files = {
            "values.schema.json": dump(schema),
            "access.jsonld": dump(
                access_jsonld(entry, spec, consumers, len(data[entry]))
            ),
            "schema.md": schema_md(entry, spec, consumers, len(data[entry])),
        }
        for name, text in files.items():
            p = ROOT / OUT_DIR / entry / name
            old = p.read_text() if p.exists() else None
            if old == text:
                continue
            if args.check:
                print(
                    f"DRIFT {OUT_DIR}/{entry}/{name}: re-run scripts/gen-dataset-schemas.py"
                )
                rc = 1
            else:
                p.parent.mkdir(parents=True, exist_ok=True)
                p.write_text(text)
                print(f"wrote {OUT_DIR}/{entry}/{name}")
    if rc == 0:
        n = sum(len(v) for v in consumers.values())
        print(
            f"gen-dataset-schemas: OK ({len(DATASETS)} datasets, {n} consumer file-links)"
        )
    return rc


if __name__ == "__main__":
    sys.exit(main())
