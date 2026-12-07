# Bound-neutron Q_β: weak vertex vs binding gap (³H, ¹⁴C)

Date: 2026-12-03. Probe: `computations/qbeta/qbeta_bound_neutron_error_budget_probe.py`
(exact `Fraction` arithmetic, 3/3 checks), witness `computations/qbeta/qbeta-bound-neutron-error-budget.witness.json`.
Probe only: adopts nothing, changes no row, no Lean, no content block.

## Preregistration (written before the probe ran)

Recorded verbatim in `/mnt/project-files/bound-neutron-qbeta/preregistration.md`. Summary: E1 amplification ~42 on ³H;
E2 the scored −4.23 % row is the free-neutron error ×42 because its Coulomb input is the measured split;
E3 on any derived ΔB the binding side carries >85 % of the error; E4 absolute light-binding failures cancel only
under an assumed charge symmetry; E5 g_A / radiative factors do not enter Q; E6 the EM charge-unit gap is the ΔB gap;
E7 ¹⁴C needs a non-cancelling strong isospin term; E8 per-arm weak-only errors. All eight held; numbers below.

## Frame

For atomic masses (electron binding neglected, eV scale), exactly:

    Q_β(A, Z) = Q_β(n) − ΔB,    ΔB = B(A, Z) − B(A, Z+1).

So δQ = δQ_n − δΔB. The weak vertex enters a nuclear Q_β only through Q_n. g_A, V_ud, the Fermi function and
radiative corrections do not enter Q at all; they enter rates (ft values).

## ³H → ³He

Q(³H) = 18.591 keV against Q_n = 782.347 keV: amplification **42.08**. A 1 % ³H result needs Q_n to **238 ppm** and
ΔB to **186 eV** (0.024 % of 763.756 keV).

| Q_n arm | ΔB arm | Q_pred (keV) | total | weak part | binding part |
|---|---|---:|---:|---:|---:|
| Weyl-sinh (conditional) | AME split (measured) | 17.80 | −4.23 % | −4.23 % | 0 |
| Weyl-sinh | Watson–FCC (conditional) | 23.73 | +27.6 % | −4.23 % | +31.9 % |
| Weyl-sinh | FCC Poisson | 46.35 | +149 % | −4.23 % | +154 % |
| Weyl-sinh | mirror-systematics Coulomb (radius selected) | −166.6 | −996 % | −4.23 % | −992 % |
| Weyl-sinh | derived categorical Coulomb (no selection) | 736.4 | +3861 % | −4.23 % | +3865 % |
| 9-strand KMS (conditional) | AME split | 17.64 | −5.10 % | −5.10 % | 0 |
| T³ split (conditional) | AME split | −438.3 | −2458 % | −2458 % | 0 |

Findings.

1. **The scored −4.23 % row is not a derived ³H result.** Its Coulomb input 0.76375 MeV is the measured
   B(³H) − B(³He), so its binding part is exactly zero and the −4.23 % is the free-neutron −988 ppm times 42.
   The Lean theorem `tritium_qbeta_classical_coulomb_rat` and the docstring of `TritiumMirrorCoulombClosure`
   call that measured split a "mirror Coulomb displacement"; it is the total split. Not edited (owner call).
2. **On every derived or semi-derived ΔB the binding side is 86 %–99.9 % of the absolute error.** The weak vertex
   is the smaller problem for ³H unless the T³ arm is used, which makes ³H stable (Q < 0).
3. **The only fully derived Coulomb** (`charge-coulomb-tn3he-derived`, tanh(ln q₀)·B_pp, 5.9 % of the split, 16.9×
   short) gives +3861 %. This is the EM charge-unit gap seen from Q_β.
4. **The strong cancellation is assumed.** `fifteen_strand_tritium_qbeta_reduction` takes `hcs : χpp = χnn` as a
   hypothesis. With it, the deuteron and Borromean binding failures drop out of Q(³H). Without a derivation of
   charge symmetry (or of its breaking), the model's Coulomb functional must supply the whole 0.764 MeV split.
   Literature (comparison context only) attributes part of that split to non-Coulomb charge-symmetry breaking,
   so even an exact Coulomb derivation may not close it.

## ¹⁴C → ¹⁴N

Q = 156.477 keV. Not a mirror pair: ¹⁴C (T = 1) decays to the T = 0 ground state of ¹⁴N. With the ¹⁴N 0⁺ T = 1
analog at 2312.8 keV (ENSDF, decomposition only):

    ΔB = 625.87 keV = (Coulomb + CSB to the analog, 2938.67 keV) − (T=1/T=0 splitting, 2312.80 keV).

| | amplification on Q |
|---|---:|
| Q_n | **5.0** |
| Coulomb displacement | **18.8** |
| T=1/T=0 splitting (strong, does not cancel) | **14.8** |

Weak-only error on ¹⁴C: Weyl-sinh −0.50 %, 9-strand KMS −0.61 %, T³ −292 %. So ¹⁴C is 8× kinder than ³H on the
weak side and much harsher on the binding side: it needs a derived Coulomb displacement and a derived strong
isospin (symmetry/pairing) term, each to better than ~1 %, for a 15 % Q. No derived route for either exists in the
corpus. The −8.11 % transfer-matrix row is a separate proxy with a chosen scale c (`LogFormUniqueness` leaves c
free); it does not go through Q_n and is not a derivation.

## What a derived nuclear Q_β needs (in order of leverage)

1. ³H: a derived mirror split to ~0.02 %, i.e. the EM charge unit / nuclear length scale (open, 16.9× short), plus a
   derived statement on charge symmetry. Weak vertex second: Q_n to ~240 ppm (currently −988 ppm, conditional).
2. ¹⁴C: a derived T(T+1)/pairing term and Coulomb displacement; Q_n at present precision is already adequate.

Negative results stand as recorded: no derived nuclear Q_β exists today; every scored nuclear row either uses a
measured binding split or a chosen scale.

## Addendum (2026-12-03, 14:10Z): the weak error is absolute, and the live chain's charge symmetry

**The weak vertex contributes the same absolute error to every nucleus.** Since δQ = δQ_n − δΔB in keV, the
weak-vertex part is −0.79 keV (Weyl-sinh) or −0.95 keV (9-strand KMS) on every β⁻ emitter. A nuclear Q_β
can therefore test the weak vertex only where ΔB is derived to better than ~1 keV. Relative figures (×42 on ³H, ×5
on ¹⁴C) only re-express this. The free neutron stays the one clean test of the weak vertex.

**Charge symmetry in the live γγ chain** (preregistered as A1–A3 in the preregistration addendum; all held).
`fifteen_strand_tritium_qbeta_reduction` assumes `χpp = χnn`. The live chain of issue #9039
(`light-nuclei-a2-a3.witness.json`; order not ruled; every A = 3 row unbinds at the keV scale) gives
the strong part of B(³H) − B(³He), for each mirror pair of orders:

| ³H order | ³He order | bonds enter | ΔB_strong, B_log | ΔB_strong, B_diff |
|---|---|---|---:|---:|
| nnp | ppn | n,p / p,n | **0** (exact) | +0.325 keV |
| npn | pnp | p,n / n,p | **0** (exact) | +0.325 keV |
| pnn | npp | n,n / p,p | +3.773 keV | +0.949 keV |

- Under B_log the chain law makes the binding depend only on the multiset of nucleons the bonds enter, so two of the
  three mirror pairs cancel exactly. That is a model-internal reason for `χpp = χnn` on those orders, not a general
  derivation: the third pair breaks it.
- Under B_diff no pair cancels, because the free traces tr(p) and tr(n) differ.
- Sizes: up to 3.77 keV, 0.5 % of the 764 keV split, but **20×** the 186 eV that a 1 % ³H Q_β needs. The unruled
  nucleon order and the unruled binding form (B_log vs B_diff) each move Q(³H) by 1.8 % to 20 %.
- Sign: where nonzero, ³H comes out more bound than ³He, the same sign as the measured split. Magnitude is 200× short.

So before a derived ³H Q_β can be stated at the percent level, the owner-ruled open items "nucleon order must be
derived" (2026-11-21) and "binding form B_log vs B_diff" have to be settled; neither is touched here.
