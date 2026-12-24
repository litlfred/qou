"""lean-external-input-inventory finds cited theorems assumed as hypotheses."""
from __future__ import annotations

import importlib.util
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
spec = importlib.util.spec_from_file_location("lean_external_input_inventory", ROOT / "scripts/lean-external-input-inventory.py")
inv = importlib.util.module_from_spec(spec)
spec.loader.exec_module(inv)

A = "folio/p/lean/P/A.lean"
CARRIERS = """
namespace P
/-- Wenzl. Cited result: wenzl1988#theorem:2.2 -/
class Weights (n : Nat) : Prop where
  eq : n = n
/-- Cited result: other2000#lemma:1 -/
def Other : Prop := 1 = 1
-- Ref: [wenzl1988] Thm 1
structure Unlinked : Prop where
  h : True
/-- Ref: [leitner2026] x.md -/
class Own : Prop where
  h : True
end P
"""


def run(**files: str) -> dict:
    src = {A: CARRIERS} | {f"folio/p/lean/P/{k}.lean": v for k, v in files.items()}
    return {c["name"]: c for c in inv.build(files=src, ts={"b.ts": 'label: "thm:b", lean: { ref: "p:P.uses" }'})["inputs"]}


def users(c: dict) -> list[str]:
    return [u["name"] for u in c["used_by"]]


def test_markers_and_own_paper():
    r = run()
    assert {k: v["marker"] for k, v in r.items()} == {"P.Weights": "linked", "P.Other": "linked", "P.Unlinked": "unlinked"}


def test_instance_explicit_and_antecedent_hypotheses_count():
    r = run(B="import P.A\nnamespace P\ntheorem uses [Weights 3] : 1 = 1 := rfl\n"
              "theorem e (h : Weights 3) : 1 = 1 := rfl\ntheorem a : Weights 3 → 1 = 1 := fun _ => rfl\n"
              "theorem free : 1 = 1 := rfl\nend P\n")
    assert users(r["P.Weights"]) == ["P.uses", "P.e", "P.a"]
    assert r["P.Weights"]["blocks"] == ["thm:b"]
    assert r["P.Weights"]["state"] == "open"


def test_section_variable_and_bundled_structure_carry_the_input():
    r = run(B="import P.A\nnamespace P\nsection\nvariable [Weights 3]\ntheorem s : 1 = 1 := rfl\nend\n"
              "structure Data where\n  w : Weights 3\ntheorem t (d : Data) : 1 = 1 := rfl\ntheorem u : 1 = 1 := rfl\nend P\n")
    assert users(r["P.Weights"]) == ["P.s", "P.Data", "P.t"]


def test_states():
    r = run(B="import P.A\nnamespace P\ntheorem other : Other := rfl\ntheorem w [Fact Other] : Weights 3 := ⟨rfl⟩\nend P\n")
    assert r["P.Other"]["state"] == "concluded"
    assert r["P.Weights"]["state"] == "reduced"


def test_a_name_counts_only_when_it_is_the_carrier():
    r = run(B="namespace P\ntheorem no_import [Weights 3] : 1 = 1 := rfl\nend P\n",
            C="import P.A\nnamespace Q\nclass Weights : Prop where\n  h : True\ntheorem own [Weights] : 1 = 1 := rfl\n"
              "-- theorem comment [P.Weights 3] : 1 = 1\nend Q\n",
            D="import P.A\nopen P\ntheorem opened [Weights 3] : 1 = 1 := rfl\n")
    assert users(r["P.Weights"]) == ["opened"]
