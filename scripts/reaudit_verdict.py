#!/usr/bin/env python3
"""
Append a fresh agent QA verdict to a `<block>.qa.json` sidecar (latest-wins),
used by the proof-QA judgment/rater **re-audit** fleet (PR follow-up to #2775).

Each re-audit sub-agent reads a block's `.md` claim + resolved Lean and calls
this once per (criterion) to record its considered verdict, superseding the
`n/a "pending canonical re-sweep"` placeholder left by the #2775 invalidation.

Usage:
  python3 scripts/reaudit_verdict.py <qa_path> <criterion> <result> \
      --notes "<evidence-based one-liner>" [--score 0.85]

  result ∈ {pass, fail, warn, n/a}
  --score (0..1) only for proof-rater-* criteria.

Concurrency: re-audit batches are disjoint sets of files, so parallel agents
never write the same sidecar — safe without locking.
"""
from __future__ import annotations
import argparse, datetime, hashlib, json, os, subprocess, sys

VALID_RESULTS = {"pass", "fail", "warn", "n/a"}
VALID_CRITERIA = {
    "proof-statement-integrity", "proof-no-self-assuming-projection",
    "proof-no-unused-hypotheses", "proof-no-false-premise",
    "proof-rater-goal-plausibility", "proof-rater-strategy-clarity",
    "proof-rater-novelty",
    "proof-narrative-lean-equiv", "da-lean-narrative-divergence",
}


def file_hash(path: str) -> str | None:
    if not os.path.exists(path):
        return None
    with open(path, "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()[:12]


def field_hash(qa: str, lean_file: str | None = None) -> dict:
    """sha256[:12] of the block's .md/.ts/.lean. When the block has no sibling
    .lean, `lean_file` (the library file its lean.ref resolves to) is hashed as
    `lean`, so an edit to the Lean the verdict judged makes it stale."""
    base = qa[: -len(".qa.json")]
    out = {}
    for ext in ("md", "ts", "lean"):
        h = file_hash(f"{base}.{ext}")
        if h:
            out[ext] = h
    if lean_file and os.path.abspath(lean_file) != os.path.abspath(f"{base}.lean"):
        h = file_hash(lean_file)
        if h:
            # the library file the lean.ref names; with a sibling .lean present
            # it is recorded beside it, so an edit to either expires the verdict
            out["lean_ref" if "lean" in out else "lean"] = h
            out["lean_path"] = os.path.relpath(lean_file)
    return out


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("qa")
    ap.add_argument("criterion")
    ap.add_argument("result")
    ap.add_argument("--notes", required=True)
    ap.add_argument("--score", type=float, default=None)
    ap.add_argument("--evidence", default=None,
                    help="the reasoning behind the verdict (quote the block and the Lean)")
    ap.add_argument("--reviewer-id", default="local/qa-agent-drain")
    ap.add_argument("--lean-file", default=None,
                    help="library .lean the block's lean.ref resolves to (no sibling .lean)")
    ap.add_argument("--create", action="store_true",
                    help="create the sidecar when the block has none")
    args = ap.parse_args()

    if args.result not in VALID_RESULTS:
        print(f"bad result {args.result!r}; want one of {sorted(VALID_RESULTS)}", file=sys.stderr)
        return 2
    if args.criterion not in VALID_CRITERIA:
        print(f"bad criterion {args.criterion!r}; want one of {sorted(VALID_CRITERIA)}", file=sys.stderr)
        return 2
    if not os.path.exists(args.qa) and args.create and os.path.exists(args.qa[: -len(".qa.json")] + ".md"):
        with open(args.qa, "w", encoding="utf-8") as f:
            f.write('{\n  "$schema": "block-qa/v1",\n  "criteria": {}\n}\n')
    if not os.path.exists(args.qa):
        print(f"no such sidecar: {args.qa}", file=sys.stderr)
        return 2

    head = subprocess.check_output(["git", "rev-parse", "HEAD"]).decode().strip()
    now = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%S.000Z")
    today = now[:10]

    with open(args.qa, encoding="utf-8") as f:
        d = json.load(f)
    crit = d.setdefault("criteria", {})
    entry = {
        "field_hash": field_hash(args.qa, args.lean_file),
        "result": args.result,
        "notes": args.notes,
        "reviewed_at": now,
        "reviewed_sha": head,
        "reviewer": {
            "kind": "agent",
            "id": args.reviewer_id,
            "agent_skill": "local/qa-agent-drain",
            "agent_model": os.environ.get("QA_AGENT_MODEL", "claude-opus-5-5"),
            "agent_date": today,
        },
    }
    if args.evidence:
        entry["evidence"] = args.evidence
    if args.score is not None:
        entry["score"] = {"max": 1, "value": args.score}
    crit.setdefault(args.criterion, []).append(entry)

    with open(args.qa, "w", encoding="utf-8") as f:
        json.dump(d, f, indent=2, ensure_ascii=False)
        f.write("\n")
    print(f"{args.criterion} <- {args.result}"
          + (f" ({args.score})" if args.score is not None else "")
          + f"  [{os.path.basename(args.qa)}]")
    return 0


if __name__ == "__main__":
    sys.exit(main())
