# Preregistration: L6a4 classes 2-13 msolve sweep (bean qou-0y6l), 2026-12-13

Scope (a). Nothing is wired. Written before any run.

Literature first: Garoufalidis-Thurston-Zickert 1207.6711 (the variety), Fuchs-Kashiwara-Reyes 1307.6697 s6.1 (the elimination), msolve (Berthomieu-Eder-Safey El Din). Bean qou-0y6l records classes 2-4 exceeding 900 s and class 2 GB-only exceeding 2700 s.

Plan: `ptolemy_class_sweep.py L6a4 <c> <degree-cap> 1200 3` for c = 1 (control, expected dim 0 degree 4 in ~373 s), then 2..13, sequential, one 1200 s timeout per class, 3 threads, `ulimit -v 10 GB`, `ulimit -f 1 GB`.

Predictions: class 1 reproduces dim 0 degree 4. Classes 2..13 mostly time out at 1200 s (the bean's measured prior: the GB is the wall). A timeout is reported as "no verdict", never as empty or non-empty. A verdict from a completed class is PROVISIONAL until the round trip (`ptolemy_exact_character.py`); the driver's NON-EMPTY is an upper bound only, EMPTY is conclusive.

Failure of the control (not dim 0 degree 4) voids the sweep and is reported.
No snappy-dependent claim is made unless snappy imports.
