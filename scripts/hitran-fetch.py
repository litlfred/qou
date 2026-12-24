#!/usr/bin/env python3
"""Fetch HITRAN line-by-line transitions for the zero-fit benchmark molecules (bean qou-zf3a).

The line lists go to a PRIVATE store outside the repository (default
~/space_cats/hitran-data). Only cited comparison tables derived from them are
ever committed; the raw lines are not (HITRAN terms of use, see
computations/benchmarks/hitran/README.md).

The HITRANonline API key is personal. It is read from the environment variable
HITRAN_API_KEY or, when that is unset, from a hidden prompt. It is never written
to disk, never printed and never put in a log line: every URL shown has the key
replaced by "<key>".

    ./scripts/hitran-fetch.sh              # fetch every molecule in the plan
    ./scripts/hitran-fetch.sh --dry-run    # show the plan, no network, no key
    ./scripts/hitran-fetch.sh --only CO    # one molecule

Endpoint: the HITRANonline web API v2, https://hitran.org/api/v2/<key>/<section>
(sections info and transitions), the interface HAPI2 uses. The free account
has a daily request limit; the full plan is seven requests.
"""
from __future__ import annotations

import argparse
import datetime as _dt
import getpass
import hashlib
import json
import os
import sys
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path

HOST = "https://hitran.org"
API_VERSION = "v2"

# HITRAN global isotopologue ids, from the ISO table of HAPI 1.3.0.0 (hapi.py):
# (molecule number, local isotopologue) -> global id.
# D2 is not an isotopologue in HITRAN (molecule 45, H2, lists only H2 and HD), so
# its published values stay the NIST/Huber-Herzberg constants already in the repo.
PLAN = [
    # name, isotopologues (global id: formula), numin, numax (cm-1), why this range
    ("H2O", {1: "H2(16O)"}, 0, 26000, "rotation, fundamentals, overtones up to the visible (qou-zf1e)"),
    ("CO2", {7: "(12C)(16O)2"}, 0, 10000, "nu2, Fermi dyad, nu3 and combination bands"),
    ("CO", {26: "(12C)(16O)"}, 0, 8500, "rotation, fundamental, first and second overtone"),
    ("CH4", {32: "(12C)H4"}, 0, 9000, "dyad, pentad and octad regions"),
    ("O2", {36: "(16O)2"}, 0, 16000, "magnetic-dipole lines up to the A band"),
    ("H2", {103: "H2", 115: "HD"}, 0, 40000, "quadrupole rotation-vibration lines of H2 and HD"),
]
# The standard .par fields and the state labels, by their HITRANonline names.
PARAMS = ["molec_id", "local_iso_id", "nu", "sw", "a", "elower", "gamma_air", "delta_air",
          "gamma_self", "n_air", "n_self", "gp", "gpp", "statep", "statepp"]


def _redact(url: str, key: str) -> str:
    return url.replace(key, "<key>") if key else url


def _get(url: str, key: str) -> bytes:
    try:
        with urllib.request.urlopen(url, timeout=300) as r:
            return r.read()
    except urllib.error.HTTPError as e:
        hint = " (the daily request limit, or a wrong key)" if e.code in (401, 403) else ""
        raise SystemExit(f"HTTP {e.code} from {_redact(url, key)}{hint}") from None
    except urllib.error.URLError as e:
        raise SystemExit(f"cannot reach {HOST}: {e.reason}") from None


def _api(section: str, key: str, query: dict | None = None) -> dict:
    url = "/".join([HOST, "api", API_VERSION, key, section])
    if query:
        url += "?" + urllib.parse.urlencode(query)
    return json.loads(_get(url, key))


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--store", default=os.environ.get("HITRAN_STORE", "~/space_cats/hitran-data"),
                    help="private directory for the line lists (outside the repo)")
    ap.add_argument("--only", nargs="*", help="molecule names from the plan")
    ap.add_argument("--dry-run", action="store_true", help="print the plan; no key, no network")
    a = ap.parse_args()

    plan = [p for p in PLAN if not a.only or p[0] in a.only]
    store = Path(a.store).expanduser()
    repo = Path(__file__).resolve().parent.parent
    if store.resolve() == repo or repo in store.resolve().parents:
        raise SystemExit(f"refusing to write HITRAN lines inside the repository ({store})")

    for name, isos, lo, hi, why in plan:
        print(f"{name:4} ids {sorted(isos)} {lo}-{hi} cm-1: {why}")
    if a.dry_run:
        print(f"store: {store} (dry run, nothing fetched)")
        return 0

    key = os.environ.get("HITRAN_API_KEY") or getpass.getpass("HITRANonline API key (hidden): ")
    key = key.strip()
    if not key:
        raise SystemExit("no API key given")

    store.mkdir(parents=True, exist_ok=True)
    info = _api("info", key)
    results_dir = info["content"]["data"]["results_dir"]
    manifest = {
        "bean": "qou-zf3a",
        "fetched": _dt.datetime.now(_dt.timezone.utc).isoformat(timespec="seconds"),
        "host": HOST, "api_version": API_VERSION,
        "server_info": {k: v for k, v in info["content"]["data"].items() if k != "results_dir"},
        "citation": "computations/benchmarks/hitran/README.md#citation",
        "files": {},
    }
    for name, isos, lo, hi, _ in plan:
        resp = _api("transitions", key, {
            "iso_ids_list": ",".join(str(i) for i in sorted(isos)),
            "numin": lo, "numax": hi, "head": "False", "fixwidth": 0,
            "request_params": ",".join(PARAMS)})
        fname = resp["content"]["data"]
        body = _get("/".join([HOST, results_dir.strip("/"), fname]), key)
        out = store / f"{name}_{lo}-{hi}.csv"
        out.write_bytes(body)
        manifest["files"][out.name] = {
            "isotopologues": {str(k): v for k, v in isos.items()},
            "numin": lo, "numax": hi, "params": PARAMS,
            "lines": body.count(b"\n"), "sha256": hashlib.sha256(body).hexdigest()}
        print(f"{name}: {manifest['files'][out.name]['lines']} lines -> {out}")
    (store / "MANIFEST.json").write_text(json.dumps(manifest, indent=2) + "\n")
    print(f"manifest: {store / 'MANIFEST.json'} (send this file back; it holds no key and no lines)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
