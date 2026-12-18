# Patches applied to Quantum ESPRESSO 7.4.1 (source build) for the sodium EPW run

Source: gitlab.com/QEF/q-e tag qe-7.4.1; Wannier90 and FoX from their GitHub
repositories. Toolchain: gfortran 16, OpenMPI, FFTW3, OpenBLAS (conda-forge).
Build flags: `-O2 -g -fbacktrace -fallow-argument-mismatch`, `-D__FFTW3`.

Three changes. The first and third are real defects; the second is defensive.

## 1. PW/src/io_rho_xml.f90, line 171 (out-of-bounds read for nspin = 1)

    - IF ( gstart == 2 ) magtot = rho%of_g(1, 2) * omega
    + IF ( gstart == 2 .AND. nspin == 2 ) magtot = rho%of_g(1, 2) * omega

`rho%of_g` has one spin column when nspin = 1, so the original line reads past
the array. Found with `-fcheck=bounds`.

## 2. EPW/src/utilities/symmetry.f90, gmap_sym (map size)

The local map `mapg(-i:i, -j:j, -k:k)` is sized from `dffts%nr1`. It was enlarged to
`MAX((dffts%nr1 - 1) / 2, 3 * MAXVAL(ABS(mill(:, 1:ngxxf))))` so that every
rotated Miller index fits. This did not fix the crash; it is kept because it is harmless.

## 3. EPW/src/ep_coarse_unfolding.f90 (the crash)

`gmapsym(ngxxf, nsym)` and `eigv(ngxxf, nsym)` are allocated while `nsym` still
holds the value from the nscf run. That run uses `nosym = .true.`, as EPW requires,
so `nsym = 1`. EPW then rebuilds the crystal symmetry (it prints
"Symmetries of crystal: 48") and calls `gmap_sym(nsym = 48, ...)`, which writes
48 columns into arrays that have 1. That corrupts the heap, and the run dies in
`gmap_sym` or in the next `malloc`/`free`. This happened with ultrasoft, PAW and
norm-conserving potentials alike, and in the conda builds of 7.4 and 7.6.

Inserted immediately before `CALL gmap_sym(nsym, s, ft, gmapsym, eigv)`:

    IF (SIZE(gmapsym, 2) /= nsym) THEN
      DEALLOCATE(gmapsym, eigv)
      ALLOCATE(gmapsym(ngxxf, nsym), eigv(ngxxf, nsym))
      gmapsym = 0
      eigv = czero
    ENDIF

Diagnostic line printed by the patched run: `nsym at gmap_sym = 48  alloc = 1`.
