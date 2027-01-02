#!/usr/bin/env python3
"""Coordinates in the paper's definitions, statements, and proofs: audit and drain-only ratchet.

Owner directive 2026-12-28 (epic qou-x2v3, bean qou-jv66): definitions and statements stay
coordinate-free as far as possible, and charts are kept for computation after transcription.

Scans every `.ts`/`.md` content-block page across all paper roots (`scripts/lib/paper_roots.py`:
the five MEQOU volumes `folio/meqou-*` plus `folio/quantum-observable-universe`) in strict tier
priority order:

  1. definitions   `def:*`
  2. statements    `thm:*`, `prop:*`, `lem:*`, `cor:*`, `conj:*`, `ident:*`
  3. proofs        `prf:*`

Counts coordinate-dependence words across five classes:

  basis        `basis`, `bases`
  matrix       `matrix`, `matrices`, `determinant(s)`, `adjugate`, `\\det`
  normal-form  `normal form(s)`, `normal-form(s)`
  order        `ordering(s)`, `lexicographic(ally)`, `shortlex`
  chart        `chart(s)`, `coordinate(s)`, `ground(ed|ing) vertex/vertices/the network/at`

Explicit coordinate-free negations (`basis-free`, `coordinate-independent`, `without a basis`,
`no ground vertex`, `independent of the choice of ordering`, `on the basis of`), markdown link
targets, and ordinary HTML comments are ignored.

Declared-chart skips (written reason required):
  1. Inline declaration on the page itself:
     - in `.md`: `<!-- chart-declaration: <written reason> -->`
     - in `.ts`: `chartReason: "<written reason>"`
     A non-empty written reason skips the page cleanly; a blank declaration fails `--check`.
  2. Reviewed verdict in `docs/audits/chart-in-definition-verdicts.json`:
     `{"<label>": {"verdict": "chart"|"sound"|"restate"|"depends", "reason": "<text>", "counts": {...}}}`
     - `chart`: the page defines/states a chart, basis, or post-transcription algorithm and says so.
     - `sound`: the object does not go through the coordinates mentioned on the page.
     - `restate`: coordinate-independent object currently stated through coordinates (debt).
     - `depends`: another choice of coordinates gives another object (debt).
     `chart` and `sound` allow up to their reviewed `counts`; further growth still fails.
     `restate` and `depends` are debt and never excuse growth above baseline.

Modes:
  --summary          Per-tier & per-kind census and heaviest pages (default)
  --list             Every page with hits in tier order (`definitions` -> `statements` -> `proofs`)
  --check            Drain-only ratchet check; fails on NEW/GREW hits, bad verdicts, or blank chart
                     declarations. New pages start at 0.
  --shrink           Lower baseline counts monotonically to current counts (never raises or adds)
  --write-baseline   Write initial baseline (refuses if baseline already exists)
  --tier TIER        Restrict `--check` / `--list` / `--summary` to `definitions`, `statements`,
                     `proofs`, or `all` (default: `all`)
  --selftest         Run built-in unit tests (known positives, negatives, tiers, chart skip, ratchet)
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts" / "lib"))
from paper_roots import paper_roots  # noqa: E402

BASELINE = ROOT / "docs" / "audits" / "chart-in-definition-baseline.json"
VERDICTS = ROOT / "docs" / "audits" / "chart-in-definition-verdicts.json"
SCHEMA_VERSION = "chart-in-definition/v1"

ALLOWED = ("chart", "sound")
DEBT = ("restate", "depends")

TIER_ORDER = ("definitions", "statements", "proofs")
TIER_KINDS = {
    "definitions": ("def",),
    "statements": ("thm", "prop", "lem", "cor", "conj", "ident"),
    "proofs": ("prf",),
}
KIND_TO_TIER = {kind: tier for tier, kinds in TIER_KINDS.items() for kind in kinds}
ALL_KINDS = tuple(KIND_TO_TIER.keys())

LABEL_RE = re.compile(
    r"""^\s*label:\s*["'](""" + "|".join(ALL_KINDS) + r"""):([^"']+)["']""",
    re.M,
)
TS_CHART_REASON_RE = re.compile(r"""^\s*chartReason\s*:\s*["']([^"']*)["']""", re.M)
MD_CHART_DECL_RE = re.compile(r"<!--\s*chart-declaration\s*:(.*?)-->", re.I | re.S)

# Phrases that explicitly assert coordinate-independence, link targets, and HTML comments are not hits.
IGNORED = re.compile(
    r"\]\([^)]*\)|<!--.*?-->"
    r"|\b(?:basis|coordinate|chart|matrix|order)[- ](?:free|independent)\b"
    r"|\b(?:no|without(?: an?| any)?|independent of(?: the(?: choice of)?)?)\s+"
    r"(?:basis|bases|coordinates?|charts?|matrix|matrices|determinants?|orderings?|normal[- ]forms?|ground\s+vert(?:ex|ices))\b"
    r"|\bon the basis of\b",
    re.I | re.S,
)

CLASSES = {
    "basis": re.compile(r"\bbas[ie]s\b", re.I),
    "matrix": re.compile(r"\bmatri(?:x|ces)\b|\bdeterminants?\b|\badjugate\b|\\det\b", re.I),
    "normal-form": re.compile(r"\bnormal[- ]forms?\b", re.I),
    "order": re.compile(r"\borderings?\b|\blexicographic(?:ally)?\b|\bshortlex\b", re.I),
    "chart": re.compile(
        r"\bcharts?\b|\bcoordinates?\b|\bground(?:ed|ing)?\s+(?:vert(?:ex|ices)|the\s+network|at)\b",
        re.I,
    ),
}
CLASS_NAMES = tuple(CLASSES.keys())


def tier_of(label: str) -> str:
    kind = label.split(":", 1)[0]
    return KIND_TO_TIER.get(kind, "statements")


def tier_sort_key(label: str) -> tuple[int, str]:
    t = tier_of(label)
    return (TIER_ORDER.index(t) if t in TIER_ORDER else len(TIER_ORDER), label)


def declared_chart_reason(ts_text: str, md_text: str) -> tuple[bool, str]:
    """Return `(is_declared, reason)` if the page declares itself a chart in `.ts` or `.md`."""
    m_ts = TS_CHART_REASON_RE.search(ts_text)
    if m_ts is not None:
        return True, m_ts.group(1).strip()
    m_md = MD_CHART_DECL_RE.search(md_text)
    if m_md is not None:
        return True, m_md.group(1).strip()
    return False, ""


def hits(text: str) -> dict[str, int]:
    cleaned = IGNORED.sub(" ", text)
    found = {name: len(rx.findall(cleaned)) for name, rx in CLASSES.items()}
    return {name: n for name, n in found.items() if n}


def scan(root: Path = ROOT) -> tuple[dict[str, dict], list[str]]:
    """Scan all paper roots in priority order (definitions, statements, proofs).

    Returns `(pages, bad_declarations)` where each entry in `pages` maps `label` to:
      {"tier": str, "kind": str, "path": Path, "rel": str, "counts": dict[str, int],
       "declared_chart": bool, "chart_reason": str}
    """
    pages: dict[str, dict] = {}
    bad_decls: list[str] = []
    for base in paper_roots(root):
        if not base.exists():
            continue
        for ts in sorted(base.rglob("*.ts")):
            if ".lake" in ts.parts:
                continue
            md = ts.with_suffix(".md")
            if not md.exists():
                continue
            ts_text = ts.read_text(encoding="utf-8", errors="replace")
            m = LABEL_RE.search(ts_text)
            if not m:
                continue
            kind, slug = m.group(1), m.group(2)
            label = f"{kind}:{slug}"
            md_text = md.read_text(encoding="utf-8", errors="replace")
            is_decl, reason = declared_chart_reason(ts_text, md_text)
            if is_decl and len(reason) < 5:
                bad_decls.append(
                    f"{label}: chart declaration requires a written reason (>= 5 chars) "
                    f"({md.relative_to(root).as_posix()})"
                )
            counts = {} if (is_decl and len(reason) >= 5) else hits(md_text)
            pages[label] = {
                "tier": KIND_TO_TIER[kind],
                "kind": kind,
                "path": md,
                "rel": md.relative_to(root).as_posix(),
                "counts": counts,
                "declared_chart": is_decl and len(reason) >= 5,
                "chart_reason": reason,
            }
    ordered = {k: pages[k] for k in sorted(pages, key=tier_sort_key)}
    return ordered, sorted(bad_decls, key=lambda line: tier_sort_key(line.split(":", 1)[0]))


def load_baseline(path: Path = BASELINE) -> dict[str, dict[str, int]]:
    if not path.exists():
        return {}
    raw = json.loads(path.read_text(encoding="utf-8"))
    if isinstance(raw, dict) and isinstance(raw.get("files"), dict):
        return raw["files"]
    return raw if isinstance(raw, dict) else {}


def load_verdicts(path: Path = VERDICTS) -> dict[str, dict]:
    if not path.exists():
        return {}
    return json.loads(path.read_text(encoding="utf-8"))


def write_baseline(counts: dict[str, dict[str, int]], path: Path = BASELINE) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    ordered = {k: dict(sorted(counts[k].items())) for k in sorted(counts, key=tier_sort_key) if counts[k]}
    totals: dict[str, dict[str, int]] = {}
    for tier in TIER_ORDER:
        tier_items = {k: v for k, v in ordered.items() if tier_of(k) == tier}
        totals[tier] = {
            "pages": len(tier_items),
            "hits": sum(sum(v.values()) for v in tier_items.values()),
            **{cls: sum(v.get(cls, 0) for v in tier_items.values()) for cls in CLASS_NAMES},
        }
    payload = {
        "schema": SCHEMA_VERSION,
        "owner": "2026-12-28 coordinate-free definitions and statements (qou-jv66)",
        "note": "drain-only; never raise. Lower with --shrink. New pages start at 0.",
        "totals": totals,
        "files": ordered,
    }
    path.write_text(json.dumps(payload, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")


def shrink_baseline_dict(
    baseline: dict[str, dict[str, int]], now: dict[str, dict[str, int]]
) -> dict[str, dict[str, int]]:
    """Monotonically lower baseline counts to `min(baseline, now)`; never raises or adds."""
    lower: dict[str, dict[str, int]] = {}
    for label, counts in sorted(baseline.items(), key=lambda kv: tier_sort_key(kv[0])):
        cur = now.get(label, {})
        kept = {k: min(n, cur.get(k, 0)) for k, n in counts.items() if min(n, cur.get(k, 0)) > 0}
        if kept:
            lower[label] = kept
    return lower


def bad_verdicts(verdicts: dict[str, dict]) -> list[str]:
    problems: list[str] = []
    for label, entry in sorted(verdicts.items(), key=lambda kv: tier_sort_key(kv[0])):
        if not isinstance(entry, dict):
            problems.append(f"{label}: verdict entry must be an object")
            continue
        verdict = entry.get("verdict")
        reason = entry.get("reason")
        counts = entry.get("counts")
        valid_counts = (
            isinstance(counts, dict)
            and bool(counts)
            and all(k in CLASSES and isinstance(v, int) and v > 0 for k, v in counts.items())
        )
        if (
            verdict not in ALLOWED + DEBT
            or not isinstance(reason, str)
            or len(reason.strip()) < 3
            or not valid_counts
        ):
            problems.append(
                f"{label}: verdict entry needs verdict in ({', '.join(ALLOWED + DEBT)}), "
                f"non-empty written reason, and positive class counts"
            )
    return problems


def growth(
    now: dict[str, dict[str, int]],
    baseline: dict[str, dict[str, int]],
    verdicts: dict[str, dict],
) -> list[str]:
    """Return findings in tier order (`definitions` -> `statements` -> `proofs`) where current count
    exceeds `max(baseline, reviewed_allowed)`. New pages start at 0."""
    out: list[str] = []
    for label in sorted(now, key=tier_sort_key):
        counts = now[label]
        entry = verdicts.get(label, {})
        read = entry.get("counts", {}) if entry.get("verdict") in ALLOWED else {}
        tier = tier_of(label)
        for cls in sorted(counts):
            n = counts[cls]
            allowed = max(baseline.get(label, {}).get(cls, 0), read.get(cls, 0))
            if n > allowed:
                tag = "NEW " if allowed == 0 else "GREW"
                out.append(f"{tag} [{tier}] {label}: {cls} {allowed} -> {n}")
    return out


def selftest() -> int:
    # 1. Word-matcher known positives & known negatives
    text_cases = [
        ("Choose a basis of $V$; the matrix of $f$ has determinant one.", {"basis": 1, "matrix": 2}),
        ("Its adjugate satisfies $\\det(M) = 1$ in two bases.", {"basis": 1, "matrix": 2}),
        ("The normal form in the shortlex ordering is lexicographically minimal.", {"normal-form": 1, "order": 3}),
        ("Grounding the network at $r$ with ground vertex $v_0$ in this chart and coordinate.", {"chart": 4}),
        ("Normal-forms depend on the orderings of matrices.", {"matrix": 1, "normal-form": 1, "order": 1}),
        ("It uses no basis, no ordering, no normal form, no matrix and no ground vertex.", {}),
        ("A basis-free, coordinate-free, matrix-free, chart-independent definition over an ordered field.", {}),
        ("Defined without a basis, without coordinates, and independent of the choice of ordering.", {}),
        ("Concluded on the basis of [the page](#def:matrix-basis) and the ground state.", {}),
        ("<!-- basis matrix determinant chart coordinate --> Purely intrinsic.", {}),
    ]
    failed_text = [(t, hits(t), want) for t, want in text_cases if hits(t) != want]

    # 2. Declared-chart skip & blank-reason rejection
    decl_ok_md = declared_chart_reason("", "<!-- chart-declaration: canonical coordinate chart -->\nChoose a basis.")
    decl_ok_ts = declared_chart_reason('chartReason: "explicit affine chart"', "Choose a basis and matrix.")
    decl_blank_md = declared_chart_reason("", "<!-- chart-declaration:   -->\nChoose a basis.")
    decl_blank_ts = declared_chart_reason('chartReason: ""', "Choose a basis.")
    decl_none = declared_chart_reason('label: "def:x"', "Choose a basis.")

    # 3. Tier priority ordering: definitions -> statements -> proofs
    unordered_labels = ["prf:a", "thm:b", "def:z", "prop:a", "lem:c", "cor:d", "conj:e", "ident:f"]
    ordered_labels = sorted(unordered_labels, key=tier_sort_key)
    tier_order_ok = (
        ordered_labels[0] == "def:z"
        and ordered_labels[-1] == "prf:a"
        and [tier_of(x) for x in ordered_labels]
        == ["definitions", "statements", "statements", "statements", "statements", "statements", "statements", "proofs"]
    )

    # 4. Drain-only ratchet, verdict checks, new pages start at 0, shrink never raises
    judged_chart = {"def:x": {"verdict": "chart", "reason": "explicit chart object", "counts": {"basis": 3}}}
    judged_sound = {"prop:s": {"verdict": "sound", "reason": "passing mention only", "counts": {"matrix": 2}}}
    debt_depends = {"def:d": {"verdict": "depends", "reason": "depends on chosen basis", "counts": {"basis": 3}}}
    debt_restate = {"prf:p": {"verdict": "restate", "reason": "proof uses coordinates", "counts": {"chart": 2}}}
    bad_v_missing_reason = {"def:b": {"verdict": "chart", "reason": "", "counts": {"chart": 1}}}
    bad_v_unknown_class = {"def:b": {"verdict": "chart", "reason": "ok reason", "counts": {"bogus": 1}}}
    bad_v_zero_count = {"def:b": {"verdict": "chart", "reason": "ok reason", "counts": {"chart": 0}}}

    growth_mixed = growth(
        {"prf:p": {"chart": 1}, "prop:s": {"matrix": 1}, "def:new": {"basis": 1}},
        {},
        {},
    )
    shrunk = shrink_baseline_dict(
        {"def:a": {"basis": 4, "matrix": 1}, "prop:b": {"chart": 2}},
        {"def:a": {"basis": 2, "matrix": 5}, "prop:b": {}, "def:brandnew": {"basis": 9}},
    )

    checks = {
        "decl_ok_md": decl_ok_md == (True, "canonical coordinate chart"),
        "decl_ok_ts": decl_ok_ts == (True, "explicit affine chart"),
        "decl_blank_md": decl_blank_md == (True, ""),
        "decl_blank_ts": decl_blank_ts == (True, ""),
        "decl_none": decl_none == (False, ""),
        "tier_order_defs_stmts_proofs": tier_order_ok,
        "at_baseline_passes": growth({"def:x": {"basis": 2}}, {"def:x": {"basis": 2}}, {}) == [],
        "above_baseline_fails": len(growth({"def:x": {"basis": 3}}, {"def:x": {"basis": 2}}, {})) == 1,
        "new_page_starts_at_zero": len(growth({"def:new": {"matrix": 1}}, {}, {})) == 1,
        "new_stmt_starts_at_zero": len(growth({"prop:new": {"chart": 1}}, {}, {})) == 1,
        "new_proof_starts_at_zero": len(growth({"prf:new": {"order": 1}}, {}, {})) == 1,
        "growth_reported_in_tier_order": (
            len(growth_mixed) == 3
            and "[definitions]" in growth_mixed[0]
            and "[statements]" in growth_mixed[1]
            and "[proofs]" in growth_mixed[2]
        ),
        "chart_verdict_allows_reviewed": growth({"def:x": {"basis": 3}}, {}, judged_chart) == [],
        "chart_verdict_blocks_above_reviewed": len(growth({"def:x": {"basis": 4}}, {}, judged_chart)) == 1,
        "sound_verdict_allows_reviewed": growth({"prop:s": {"matrix": 2}}, {}, judged_sound) == [],
        "depends_debt_does_not_allow_growth": len(growth({"def:d": {"basis": 3}}, {}, debt_depends)) == 1,
        "restate_debt_does_not_allow_growth": len(growth({"prf:p": {"chart": 2}}, {}, debt_restate)) == 1,
        "verdict_validation_valid": bad_verdicts(judged_chart) == [] and bad_verdicts(judged_sound) == [],
        "verdict_validation_rejects_bad": (
            len(bad_verdicts(bad_v_missing_reason)) == 1
            and len(bad_verdicts(bad_v_unknown_class)) == 1
            and len(bad_verdicts(bad_v_zero_count)) == 1
        ),
        "shrink_monotonic_never_raises_or_adds": shrunk == {"def:a": {"basis": 2, "matrix": 1}},
    }

    for text, got, want in failed_text:
        print(f"FAIL text {text!r}: got {got}, want {want}")
    failed_checks = [k for k, ok in checks.items() if not ok]
    for k in failed_checks:
        print(f"FAIL check: {k}")
    if failed_text or failed_checks:
        return 1
    print(f"selftest: {len(text_cases) + len(checks)}/{len(text_cases) + len(checks)} cases passed")
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawTextHelpFormatter)
    mode = parser.add_mutually_exclusive_group()
    for flag in ("summary", "list", "check", "shrink", "write-baseline", "selftest"):
        mode.add_argument(f"--{flag}", action="store_true")
    parser.add_argument("--tier", choices=("all",) + TIER_ORDER, default="all")
    args = parser.parse_args()
    if args.selftest:
        return selftest()

    pages, bad_decls = scan()
    active_tiers = TIER_ORDER if args.tier == "all" else (args.tier,)
    filtered_pages = {lbl: info for lbl, info in pages.items() if info["tier"] in active_tiers}
    now_all = {lbl: info["counts"] for lbl, info in pages.items() if info["counts"]}
    now = {lbl: info["counts"] for lbl, info in filtered_pages.items() if info["counts"]}
    baseline = load_baseline()
    verdicts = load_verdicts()

    if args.write_baseline:
        if BASELINE.exists():
            print(f"{BASELINE.relative_to(ROOT)} exists; use --shrink (the baseline never grows)", file=sys.stderr)
            return 1
        write_baseline(now_all)
        by_t = Counter(tier_of(lbl) for lbl in now_all)
        print(
            f"wrote {BASELINE.relative_to(ROOT)}: {len(now_all)} pages "
            f"(definitions={by_t['definitions']}, statements={by_t['statements']}, proofs={by_t['proofs']})"
        )
        return 0

    if args.shrink:
        if not BASELINE.exists():
            print(f"missing {BASELINE.relative_to(ROOT)}", file=sys.stderr)
            return 1
        lower = shrink_baseline_dict(baseline, now_all)
        write_baseline(lower)
        print(f"baseline: {len(baseline)} -> {len(lower)} pages")
        return 0

    if args.check:
        if not BASELINE.exists():
            print(f"missing {BASELINE.relative_to(ROOT)}", file=sys.stderr)
            return 1
        scoped_verdicts = {k: v for k, v in verdicts.items() if tier_of(k) in active_tiers}
        scoped_baseline = {k: v for k, v in baseline.items() if tier_of(k) in active_tiers}
        scoped_bad_decls = [d for d in bad_decls if tier_of(d.split(":", 1)[0]) in active_tiers]
        problems = bad_verdicts(scoped_verdicts) + scoped_bad_decls + growth(now, scoped_baseline, scoped_verdicts)
        for line in problems:
            print(line)
        shrank = 0
        for lbl, counts in scoped_baseline.items():
            cur = now.get(lbl, {})
            for cls, b_val in counts.items():
                if cur.get(cls, 0) < b_val:
                    shrank += 1
        tier_stats = []
        for tier in active_tiers:
            t_now = {k: v for k, v in now.items() if tier_of(k) == tier}
            t_hits = sum(sum(v.values()) for v in t_now.values())
            t_decl = sum(1 for info in filtered_pages.values() if info["tier"] == tier and info["declared_chart"])
            tier_stats.append(f"{tier}={len(t_now)}p/{t_hits}h(decl:{t_decl})")
        unread_defs = sum(1 for lbl in now if tier_of(lbl) == "definitions" and lbl not in verdicts)
        debt_defs = Counter(
            verdicts[lbl]["verdict"]
            for lbl in now
            if tier_of(lbl) == "definitions" and lbl in verdicts
        )
        print(
            f"chart-in-definition: {', '.join(tier_stats)}; "
            f"defs_unread={unread_defs}, defs_restate={debt_defs['restate']}, defs_depends={debt_defs['depends']}, "
            f"shrank={shrank}, problems={len(problems)}"
        )
        return 1 if problems else 0

    if args.list:
        for lbl, info in filtered_pages.items():
            if not info["counts"]:
                continue
            verdict = verdicts.get(lbl, {}).get("verdict", "unread")
            print(f"{info['tier']}\t{lbl}\t{verdict}\t{info['counts']}\t{info['rel']}")
        return 0

    # Default: --summary (definitions first, statements second, proofs last)
    print("Tier summary (definitions -> statements -> proofs):")
    for tier in active_tiers:
        t_pages = [info for info in filtered_pages.values() if info["tier"] == tier]
        t_hit_pages = [info for info in t_pages if info["counts"]]
        t_decl = sum(1 for info in t_pages if info["declared_chart"])
        t_hits = sum(sum(info["counts"].values()) for info in t_hit_pages)
        print(f"  {tier:12s} {len(t_hit_pages):4d} of {len(t_pages):4d} pages have a hit "
              f"({t_hits:5d} hits, {t_decl} declared charts skipped)")
        for kind in TIER_KINDS[tier]:
            k_pages = [info for info in t_pages if info["kind"] == kind]
            k_hit = sum(1 for info in k_pages if info["counts"])
            print(f"    {kind:7s}    {k_hit:4d} of {len(k_pages):4d} pages")
    for tier in active_tiers:
        t_items = [(lbl, info["counts"]) for lbl, info in filtered_pages.items() if info["tier"] == tier and info["counts"]]
        if not t_items:
            continue
        print(f"\nTop 10 {tier} by coordinate hits:")
        for lbl, counts in sorted(t_items, key=lambda kv: (-sum(kv[1].values()), kv[0]))[:10]:
            verdict = verdicts.get(lbl, {}).get("verdict", "unread")
            print(f"  {sum(counts.values()):3d}  {lbl:48s} [{verdict:7s}] {counts}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
