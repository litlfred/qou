#!/usr/bin/env python3
"""Step parity between /prepare-merge and its BPMN model.

The procedure's text lives in `.claude/commands/prepare-merge.md`; its
executable shape is `processes/tools/prepare-merge.bpmn` (story SKILLS2 S14,
work item qou-9iab). Each BPMN activity's documentation opens with the
command section it models ("Command §4b. ..." or "Command Failure
handling. ..."). This check fails when the two lists stop matching:

- a numbered section of the command (`## 4b.`, `### 1·a`) that no activity
  models, or
- an activity whose section the command no longer has.

Every activity must also bind a skill (`<bootstrap.processes:skill ref>`)
that exists under `skills/`.

Usage: python3 scripts/check-prepare-merge-bpmn.py   (exit 1 on a mismatch)
"""
from __future__ import annotations

import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CMD = ROOT / ".claude/commands/prepare-merge.md"
BPMN = ROOT / "processes/tools/prepare-merge.bpmn"
NS = {"bpmn": "http://www.omg.org/spec/BPMN/20100524/MODEL",
      "bp": "https://litlfred.github.io/bootstrap/0.1.0/processes/ns#"}
ACTIVITY = ("task", "serviceTask", "userTask", "manualTask", "scriptTask", "callActivity")


def command_sections(text: str) -> set[str]:
    out: set[str] = set()
    fence = False
    for line in text.splitlines():
        if line.startswith("```"):
            fence = not fence
            continue
        if fence:
            continue
        m = re.match(r"^#{2,3} (\d+[a-z]?|\d+·[a-z])\.? ", line)
        if m:
            out.add(m.group(1))
        elif re.match(r"^## Failure handling\b", line):
            out.add("Failure handling")
    return out


def model_sections(root: ET.Element) -> tuple[dict[str, list[str]], list[str]]:
    secs: dict[str, list[str]] = {}
    problems: list[str] = []
    skills = {p.stem for p in (ROOT / "skills").rglob("*.md")}
    for kind in ACTIVITY:
        for el in root.iter(f"{{{NS['bpmn']}}}{kind}"):
            aid = el.get("id")
            doc = el.find("bpmn:documentation", NS)
            m = re.match(r"Command (?:§(\S+?)|(Failure handling))\.", (doc.text or "") if doc is not None else "")
            if not m:
                problems.append(f"{aid}: documentation does not open with 'Command §N.'")
                continue
            secs.setdefault(m.group(1) or m.group(2), []).append(aid)
            refs = [s.get("ref") for s in el.iter(f"{{{NS['bp']}}}skill")]
            if not refs:
                problems.append(f"{aid}: binds no skill")
            for r in refs:
                if r not in skills:
                    problems.append(f"{aid}: skill '{r}' not found under skills/")
    return secs, problems


def main() -> int:
    want = command_sections(CMD.read_text(encoding="utf-8"))
    have, problems = model_sections(ET.parse(BPMN).getroot())
    for s in sorted(want - set(have)):
        problems.append(f"command section {s} has no activity in the model")
    for s in sorted(set(have) - want):
        problems.append(f"activities {have[s]} model section {s}, which the command no longer has")
    print(f"prepare-merge parity: {len(want)} command sections, "
          f"{sum(len(v) for v in have.values())} activities, {len(problems)} problem(s)")
    for p in problems:
        print("  " + p)
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
