# Certificate generators for `RankTwoProductForm.lean`

Exact sympy scripts that produced the 18 `linear_combination` certificates. They are kept for
reproducibility. They use the scratch directory `/tmp/ijqk` as written.

1. `build_yb4.py` (first part): builds the 16 entries of the braid relation on the
   `(2,1) ⊗ (2,1)` block in eigen-coordinates and pickles them to `/tmp/ijqk/yb4.pkl`.
2. `cert.py <c0> <c1> <c2>`: for one non-product pattern, finds one or two entries whose
   combination is a product of genericity factors.
3. `gen.py`, then `gen2.py`: substitute the case equations and emit the certificates
   (`gen2.py` writes `lean_certs2.json`).
4. `mklean2.py`: prints the Lean case lemmas and the main theorem.

The certificates are checked by Lean, not trusted from these scripts.
