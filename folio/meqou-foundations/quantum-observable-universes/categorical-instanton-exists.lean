import QOU.Core.QuaternionInstanton

/-!
# Existence of categorical instantons

The proofs are in the library.

* `QOU.CategoricalInstanton.ofFlat`: a flat connection is an instanton for every Hodge star.
* `QOU.CategoricalInstanton.exists`: for all one-forms, two-forms and Hodge stars there is an
  instanton, with zero curvature.
* `QOU.QuaternionInstanton.instanton` and `QOU.QuaternionInstanton.curvature_ne_zero`: an instanton
  with non-zero curvature on a group algebra, over every commutative ring in which `8 ≠ 0`.

## References

- [atiyah1978] https://doi.org/10.1098/rspa.1978.0143
-/
