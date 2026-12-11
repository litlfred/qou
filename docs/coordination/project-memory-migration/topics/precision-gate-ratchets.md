---
name: precision-gate-ratchets
description: How to clear red precision-gates.sh ratchets in qou (fix patterns, traps)
---
- Run gates with `bash scripts/precision-gates.sh` (not executable). Needs `pip install -e tools/qou-substrate -e tools/pyhecke`. Takes over 10 min; audits rewrite contended witnesses, so `git checkout -- computations/*.json computations/audits/*.json` afterwards. Careful: that checkout also reverts a regenerated top-level witness you have not committed (this lost delta-lambda-magnitude-deficit-profile once).
- Fix patterns (PR 11890): mpf json: `default=_mpf_strict_json_default`. Float64 in witnesses: `qou_substrate.precision.f64_repr_strings(payload)`. Hand-rolled witness writers: `qou_substrate.witness.q0_stamped(payload, "proton")` or `("independent", reason)` at the write site. Literals: take from `qou_substrate.constants` / `codata_constants`; witness-value copies: read the producing witness.
- Never --rebaseline. Never hand-edit witness JSON; an orphan witness needs a producer script.
- q_ilp spectral k120_m96 / k200_m64 take 80-110 min each to regenerate; start them early in background.
- Probes under quartet_junction_weight need PYTHONPATH=computations:computations/substrate.
