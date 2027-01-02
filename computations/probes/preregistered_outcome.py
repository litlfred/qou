"""Record a probe's preregistered predictions as a verdict, not as failed assertions.

A refuted preregistered prediction is a successful probe: it answered the
question it was registered to answer. Written as ``add_assertion(..., 1)`` it
turns the witness red, and a red witness reads as a defect to every audit
(``computations/witness_failed_assertion_audit.py``, category 3). So the outcome
goes in ``data["preregistered_outcome"]``, the corpus convention (for example
``nuclear/c1-qalpha-b2b4gamma-energy-min.witness.json``), and the one assertion
checks what can actually go wrong: that every prediction id was named in the
preregistration file, i.e. registered before the run rather than added after.

Bean qou-ad4t.
"""
from __future__ import annotations

import re
from pathlib import Path


def record_predictions(w, preds: dict, prereg: Path, source: str) -> None:
    """Write ``preds`` (id -> held?) as a verdict and check each id is registered."""
    w.add_data("preregistered_outcome", {f"prediction_{k}": bool(v) for k, v in preds.items()})
    text = Path(prereg).read_text(encoding="utf-8")
    named = sum(1 for k in preds if re.search(rf"\b{re.escape(str(k))}\b", text))
    w.add_assertion("predictions_named_in_preregistration", named, len(preds),
                    tolerance=0, source=source)


def record_outcomes(w, outcomes: dict, prereg: Path, ids, source: str) -> None:
    """Write ``outcomes`` (name -> held?) as a verdict; check the registered ``ids`` are named.

    For probes whose outcome names are per arm (``B1_beats_control``) while the
    preregistration names the criterion once (``P1``): the verdict keeps the arm
    names, and the assertion checks that each criterion id in ``ids`` is in the
    preregistration file.
    """
    w.add_data("preregistered_outcome", {str(k): bool(v) for k, v in outcomes.items()})
    text = Path(prereg).read_text(encoding="utf-8")
    ids = list(ids)
    named = sum(1 for k in ids if re.search(rf"\b{re.escape(str(k))}\b", text))
    w.add_assertion("criteria_named_in_preregistration", named, len(ids),
                    tolerance=0, source=source)
