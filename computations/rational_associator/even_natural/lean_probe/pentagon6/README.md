# Degree-6 pentagon, split kernel check (bean qou-rat8, step 3)

Scratch harness (not part of the QOU library build). Uses `U4NormalFormFast` (PR 11715).

- `src/P6/Defs.lean`: Lall = 2903040·(1+Φ₂+Φ₄+Φ₆) as integer words, the 5 pentagon substitutions,
  Nat-encoded literals (`decP`, base-4 words, monomial = encW u·65536 + encW v).
- `gen3.lean`: interpreter run (~80 s) that writes the literal modules `src/P6/L_*.lean`.
- `mkchecks.py`: writes the check modules (267 at the current split) `src/P6/C_*.lean`, one `decide +kernel` each (factor i on Lall rows in pieces of csz[i] = 2,3,10,2,10; E0 in 6-row chunks):
  Pin{i}_{k} (factor i on Lall rows 10k..10k+9), Col{i}, M34, MQ{j} (rows 30j.. of E0 times E1), M345, Fin.
- `src/P6/Assemble.lean`: sums the checks into `pentagon_ev` (2903040·Φ₁Φ₂ = Φ₃Φ₄Φ₅ in any ring
  with the U(𝔱₄) commutation rules and degree ≥ 7 products zero).
- `run2.py`: compile literals (3 parallel), then checks one by one; logs rc, maxrss (MB).

Build: `source scripts/lean-direct-env.sh; export LEAN_PATH=$LEAN_PATH:<here>/out`; run from this dir.

Memory (15 GB machine): pieces of 10 degree-6 rows of factor 0 run out of memory; 2-row pieces peak at
8–13.5 GB and take ~7 min each, so checks must run one at a time.
Generated: src/P6/L_*.lean (run gen3.lean), src/P6/C_*.lean and Assemble imports (run mkchecks.py).
