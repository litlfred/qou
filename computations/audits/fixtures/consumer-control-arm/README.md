# Fixture: the consumer-control-arm audit's known positive

`computations/audits/consumer_control_arm_audit.py --selftest` must find the
case it was built from: `computations/h4_markov_weights_closed_form.py`
transcribing convention-C weights out of
`computations/alpha-k-jones-markov-h4.witness.json`.

That case no longer exists on main. The witness was regenerated in convention D
on 2026-12-16 (commit 3c538b5944a3) and the consumer re-transcribed from it on
2026-12-19 (commit 7915735ae11a). From then on the self-test failed, because it
read the live files.

These are both files verbatim at commit 615b5553363a, when both were
convention C; neither file changed again until the migration. The self-test lays them over the live tree in memory and
scans; nothing on disk changes. The `.txt` suffix keeps them out of every scan
that globs `*.py` or `*.witness.json`, including this audit's own corpus scan.
