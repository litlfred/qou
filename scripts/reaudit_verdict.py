#!/usr/bin/env python3
"""
Append a fresh agent QA verdict to the block's attestation store file
(`test/attestations/block-qa/<block>.attestations.json`, latest-wins; story C4
moved judgements out of the in-tree `<block>.qa.json` sidecar),
used by the proof-QA judgment/rater **re-audit** fleet (PR follow-up to #2775).

Each re-audit sub-agent reads a block's `.md` claim + resolved Lean and calls
this once per (criterion) to record its considered verdict, superseding the
`n/a "pending canonical re-sweep"` placeholder left by the #2775 invalidation.

Usage:
  python3 scripts/reaudit_verdict.py <block .md/.ts/.qa.json path> <criterion> <result> \
      --notes "<evidence-based one-liner>" [--score 0.85]

  result ∈ {pass, fail, warn, n/a}
  --score (0..1) only for proof-rater-* criteria.

Concurrency: re-audit batches are disjoint sets of files, so parallel agents
never write the same sidecar — safe without locking.
"""
from __future__ import annotations
import argparse, datetime, hashlib, json, os, subprocess, sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent / "lib"))
import block_qa_store  # noqa: E402

VALID_RESULTS = {"pass", "fail", "warn", "n/a"}
VALID_CRITERIA = {
    "proof-statement-integrity", "proof-no-self-assuming-projection",
    "proof-no-unused-hypotheses", "proof-no-false-premise",
    "proof-rater-goal-plausibility", "proof-rater-strategy-clarity",
    "proof-rater-novelty",
}


def file_hash(path: str) -> str | None:
    if not os.path.exists(path):
        return None
    with open(path, "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()[:12]


def field_hash(base: str) -> dict:
    out = {}
    for ext in ("md", "ts", "lean"):
        h = file_hash(f"{base}.{ext}")
        if h:
            out[ext] = h
    return out


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("qa")
    ap.add_argument("criterion")
    ap.add_argument("result")
    ap.add_argument("--notes", required=True)
    ap.add_argument("--score", type=float, default=None)
    args = ap.parse_args()

    if args.result not in VALID_RESULTS:
        print(f"bad result {args.result!r}; want one of {sorted(VALID_RESULTS)}", file=sys.stderr)
        return 2
    if args.criterion not in VALID_CRITERIA:
        print(f"bad criterion {args.criterion!r}; want one of {sorted(VALID_CRITERIA)}", file=sys.stderr)
        return 2
    block_root = block_qa_store.block_root_of(os.path.abspath(args.qa))
    base = str(block_qa_store.ROOT / block_root)
    if not any(os.path.exists(f"{base}.{ext}") for ext in ("md", "ts")):
        print(f"no such block: {block_root}", file=sys.stderr)
        return 2

    head = subprocess.check_output(["git", "rev-parse", "HEAD"]).decode().strip()
    now = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%S.000Z")
    today = now[:10]

    entry = {
        "field_hash": field_hash(base),
        "result": args.result,
        "notes": args.notes,
        "reviewed_at": now,
        "reviewed_sha": head,
        "reviewer": {
            "kind": "agent",
            "id": "local/qa-agent-drain",
            "agent_skill": "local/qa-agent-drain",
            "agent_model": "claude-opus-4-8",
            "agent_date": today,
        },
    }
    if args.score is not None:
        entry["score"] = {"max": 1, "value": args.score}
    store = block_qa_store.append_judgement(block_root, args.criterion, entry)
    print(f"{args.criterion} <- {args.result}"
          + (f" ({args.score})" if args.score is not None else "")
          + f"  [{os.path.relpath(store, block_qa_store.ROOT)}]")
    return 0


if __name__ == "__main__":
    sys.exit(main())
