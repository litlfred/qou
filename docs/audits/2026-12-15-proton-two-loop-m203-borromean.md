# Proton law: 2-loop invariants of m203 and the Borromean rings give no 12 (plan item C, owner card 2026-12-15)

Preregistration: `computations/probes/proton_two_loop_m203_borromean/PREREGISTRATION.md` (78dd0dfc6, before the m203 /
L6a4 run). Probe: `probe.py` (exact sympy on SnapPy gluing data); result: `result.json`. 6 declared trials.

## Literature first
Dimofte–Garoufalidis, *The quantum content of the gluing equations*, Geom. Topol. 17 (2013): S₂ from Neumann–Zagier
data, eqs (1-19), (1-20); "We expect S_{T,2} to be well-defined modulo Z/24"; 4₁: S₂ = 11i/(72√3), S₃ = −1/54. Their
§1.10 calls the multi-cusp case straightforward but does not write it out. No published S₂ for m203 (= 6²₂ = L6a2) or
the Borromean rings (L6a4) was found.

## Validation
- The sign choice lost in the paper's OCR was fixed by the paper's own 4₁ data: exact 11i/(72√3), rational part 0.
- The SnapPy NZ data of m004, in three different labelings, give the same 11√3·i/216 with rational parts −1/8, −1/24,
  −1/24, all ≡ 0 mod 1/24. The other sign choice (`HS1` in result.json) fails this gate (it gives 119/216) and is
  recorded only as the rejected branch.
- Multi-cusp extension (keep N − r edges and the r meridians): for m203 and L6a4 the value is the same in three labelings
  and the rational part is ≡ 0 mod 1/24 every time, as DG predict for a well-defined S₂. This is internal consistency,
  not comparison with a published value.

## Result (negative)
| manifold | cusps | S₂ (validated branch) | coefficient c | 6c |
|---|---|---|---|---|
| 4₁ = m004 (gate) | 1 | 11i/(72√3) | 11/216 (of √3·i) | 11/36 |
| m203 = 6²₂ | 2 | 19i/(72√3) | 19/216 (of √3·i) | 19/36 |
| L6a4 = Borromean | 3 | 25i/96 | 25/96 (of i) | 25/16 |

No candidate is ±12. The rational part of S₂ is fixed only modulo (1/24)ℤ, and 12 lies in (1/24)ℤ, so S₂ cannot carry
an integer 12 at all. m203 is not a double cover of 4₁ (SnapPy: the only double covers of m003 and m004 are 1-cusped), and
indeed S₂(m203) ≠ 2·S₂(4₁).

## What remains
S₃ (a genuine rational invariant for 4₁: −1/54) is the only loop invariant left that could hold a weight-0 rational of
the proton's own manifolds; it needs the 34 further diagrams of DG Figs 2–3.
