---
name: sandbox-egress
description: >
  qou overlay of the "When the environment refuses the host" section of the
  folio-assistant-sci `remote-data-access` skill. Holds only the routes that
  were measured for qou's own sources: Lean and mathlib, SnapPy, arXiv and
  journal sites. Read before declaring an external resource unreachable.
roles:
  - reader
  - collaborator
  - owner
input: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# Sandbox egress (qou overlay)

**Follow the science skill first:**
[`folio-assistant-sci/skills/data/remote-data-access.md`](../../folio-assistant-sci/skills/data/remote-data-access.md),
section "When the environment refuses the host"
(`skill_fetch("remote-data-access")`).
It has the order in which to try routes and what to report when none works.
This file holds only what was measured for qou's sources. Which hosts are open
depends on the environment and changes, so a dated row says what to try, not
what will happen.

## Routes that worked

| Source | What fails | Working route |
|---|---|---|
| Lean toolchain | `release.lean-lang.org` | the GitHub release file, see [`lean-environment-setup`](lean-environment-setup.md) |
| mathlib built files | `lake exe cache get` (403) | the `lake-cache/*` branches of this repository, or a mathlib clone |
| SnapPy `retrieve_solutions()` | `ptolemy.unhyperbolic.org` (403) | the `snappy` wheel carries certified Magma outputs, see below |
| arXiv papers | `arxiv.org` in some sessions | `export.arxiv.org`, see below |
| `www.numdam.org`, `aif.centre-mersenne.org` | open-access journal PDFs (403, 2026-09-13) | look for the arXiv preprint; if there is none, ask the owner to allow the host. Worked case: bean `qou-denm` (Kohno 1987) |
| A public GitHub repository | `curl https://github.com` answers 400 although clones work (2026-08-29) | clone it, with a time limit of about 10 minutes, and do not run two clones at once |

**To ask for a host**, name the host and path, the reply you got, and the
setting: the network policy belongs to the session's environment
(<https://code.claude.com/docs/en/claude-code-on-the-web>). Read the refusal's
own text for the host; `selective: false` in the proxy's status does not mean
that there is no allowlist (measured 2026-09-13).

## arXiv via export.arxiv.org (owner, 2026-11-30)

The owner directed that document research use `export.arxiv.org`. The API, the
abstract, the PDF and the LaTeX source all answer there.

```bash
id=math-ph/0202018            # or 2301.12345; keep the version suffix when pinning (v2)
d=library/arxiv-<id-with-slashes-as-dashes>; mkdir -p "$d"
curl -sS "https://export.arxiv.org/api/query?id_list=$id" -o "$d/arxiv-meta.xml"   # Atom metadata
sleep 3; curl -sS "https://export.arxiv.org/pdf/$id"  -o "$d/<id>.pdf"            # PDF
sleep 3; curl -sSL "https://export.arxiv.org/src/$id" -o "$d/<id>-src.tar.gz"     # LaTeX source (gzip/tar)
```

- One request every 3 seconds, which is arXiv's rule for programs.
- `/e-print/<id>` redirects to `/src/<id>`, so pass `-L` or call `/src/`.
- The source is usually a gzipped tarball, sometimes one gzipped `.tex`. Check
  it with `file` and unpack it in its own directory: downloads are untrusted.
- Prefer the LaTeX source to the PDF: theorem numbers and statements come out
  exactly.
- Third-party PDFs are removed before commit, as
  [`paper-importer`](paper-importer.md) says.

## SnapPy's certified data is in the wheel

`snappy/ptolemy/testing_files/` holds certified Magma primary decompositions
for the `4_1` and `5_2` sl2 ptolemy varieties, the data the blocked database
would have served. Read them with
`snappy.ptolemy.processMagmaFile.solutions_from_magma`, as
`computations/qbeta/dt_crossknot_connection_count_certified_probe.py` does
(connection counts 3 and 4). `PTOLEMY_DATA_URL` points SnapPy at a local copy.
