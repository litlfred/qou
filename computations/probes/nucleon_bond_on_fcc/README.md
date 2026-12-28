# The ruled nucleon bond on FCC contacts

Exploratory probes behind `docs/audits/2026-12-27-ruled-bond-on-fcc-contacts.md`. Nothing here is wired to a scorecard row.

| Step | Predictions | Results | Scripts |
|---|---|---|---|
| 1. Counts for the ruled bond | `PREREGISTRATION_1_counts.md` | `RESULTS_1_counts.md` | `bond_e_on_fcc.py`, `triangle_and_tetrahedron.py` |
| 2. Spin and motion | `PREREGISTRATION_2_spin_motion.md` | `RESULTS_2_spin_motion.md` | `fixed_sites.py`, `run_motion.py`, `run_big.py`, `run_last.py`, `five.py`, `five_b4.py`, `run_five.py`, `run_big5.py` |
| 3. Triangle and tetrahedron terms | `PREREGISTRATION_3_cell_terms.md` | `RESULTS_3_cell_terms.md` | `run_cells.py` |

`motion.c` and `five_b4.c` hold the moving-nucleon operators; `build.py` compiles them (gcc with OpenMP). The scripts were moved into one folder after the runs, and the two C files here are the versions with the step 3 terms, which are 0 unless set. The printed checks were repeated after the move. `five_b4.first-run-wrong.txt` is the output of a faulty first version, kept as a record and not used. The largest runs need about 12 GB of memory.
