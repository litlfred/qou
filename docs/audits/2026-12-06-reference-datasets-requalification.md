# Reference datasets requalified to the remote-data-access process (2026-12-06)

Entries: `library/ame-2020`, `codata-2018`, `codata-2022`, `pdg-2024`. Process: skill `remote-data-access` (folio-assistant-sci PR 289), schema `folio-remote-access/v1` (cat-harness-tools PR 2646), carried in `source.access` of each `tabular.jsonld`. Generator: `scripts/ingest-reference-datasets.py` (`--check` clean). **No `values.json` changed** (AME2020 values read by the binding probes are byte-identical).

## Literature and existing KG first
Reused, not invented: DCAT (downloadURL, Distribution), PROV-O (wasDerivedFrom, atTime), Dublin Core (issued, license, bibliographicCitation), CSVW for tabular output. In-repo: `source-licence.ts` shape, `reference-dataset-ingestion` skill, `req:propose-and-cull#checks-before-adjudication`, `Process_BlindRoundTrip`.

## Per entry

| Entry | Lacked | Fixed here | Remains |
|---|---|---|---|
| ame-2020 | no route record (file arrived by commit 2c02eb143, URL and date unrecorded); licence unknown with thin evidence (now stated, attributed); no field meanings; no checks record | access record (transport `vendored`, honest about the missing fetch record), fortran layout, citation requirement, 3 more dated licence searches, draft narrative incl. derived `binding_energy_keV`, `#`/`*` handling, checks | `retrievedAt` null (unknowable); licence now `stated` (owner ruling: IAEA open with attribution); written IAEA terms not found; independent re-download from the authority |
| codata-2018 | same; licence now STATED as a U.S. government work (owner ruling 2026-12-06) with NIST attribution; edition not reachable at NIST (serves latest only) | access record via SciPy 1.18.1 embed with file sha256, column-slice layout, narrative (exact/truncated flags) | `retrievedAt` null; licence `stated`: U.S. government work, open access on publication, attributed to NIST (owner ruling 2026-12-06; SRD copyright statement 15 U.S.C. 290e not shown to exclude CODATA, residual); embed not compared with a NIST-held 2018 file |
| codata-2022 | same | same | same; primary URL may later serve a newer edition than the pinned sha |
| pdg-2024 | licence.json malformed against `source-licence` (wrong keys, string `searched`); no selection statement; no wheel hash | licence rewritten to the stated CC-BY-4.0 shape with basis from `pdginfo.license`; full SQL selection, wheel sha256 6f9ae80e…, tables, valueColumn; narrative with the PDG's own value-type codes from `pdgdoc`; `scale_factor` caveat | `retrievedAt` null; selection rationale is "what the framework compares against", a choice by interest, noted; web terms not consulted; CSVW migration of the selection output is a question for the schema owners |

## Checks and blind round trip
Round 1 (before fixes) found: no route or transport record, malformed PDG licence, unexplained fields, undated checks. Round 2 (blind checker, entry files only) reconstructed authority, edition, route, hashes, layout, selection, terms and sample-row field meanings for all four. Its remaining gaps: `retrievedAt` null, `record-schema-valid` not run (needs the composed platform checkout), checks are self-reports without an attached log, `scale_factor` provenance, exact/truncated interplay, AME derivation units. The last four were answered in the narratives and the entries regenerated; a third pass was not run.

## Not done / listed for others
- Platform validators (`folio-tabular-records/v1`, `folio-remote-access/v1`, `check:source-licence`) were not run on the composed checkout; recorded as `ran: false`.
- Generated artefacts (checklist, svg, pot, README) in the sci PR need regeneration with the platform tooling.
- AME2020 licence `stated` on the owner's ruling (IAEA open with attribution, 2026-12-06); the written IAEA terms were not found.
- Narratives are drafts by an agent; a human confirms.
