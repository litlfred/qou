# Findings: q-momentum x q-velocity, vertex operators, q-Laplace (scope a, nothing wired)

Probe: `probe.py` (exact rationals and exact sympy expressions, proton-pin q0 as data-free input); witness `q-momentum-laplace.witness.json`. Preregistration unchanged.

1. **Decomposition holds, and is exact (P1).** On the tower x^k the Jackson q-derivative gives momentum p_k = [k]_q (units hbar/L). The tower energy V(k) = (q^k - q^-k)^2 = h^2 [k]^2 factors as E = p·v with v = h^2 p, h = q - 1/q: a free-particle form with inverse mass 2h^2. This is an identity (the probe confirms it exactly, error 0 in rational arithmetic at q = q0), so it is a rewriting of the spring/heat family, not new content.
2. **No length from the algebra or the vertex operators (P2).** D_q x - q x D_q = 1 and the vertex exchange function R(z/w) = (z - q^2 w)/(w - q^2 z) are invariant under x -> lam x, D_q -> D_q/lam (checked). The relation fixes only the product (length x momentum).
3. **What the q-Laplace picture fixes is ratios (P3).** The pole lattice of the q-exponential has consecutive ratio exactly q; the vertex exchange pole is at z/w = q^(+-2) = 1.23205245. These are dimensionless length ratios, the same "ratio route" PR 13879 found negative against data.
4. **Restoring the dimension reintroduces the open datum (P4).** E = hbar^2 h^2 [k]^2/(m L^2): L is fixed only after m and the unit eps (U-1, bean qou-ln7q) are given. "Length from eps" becomes "length from (m, eps)".
5. **Relativistic/pole variant adds nothing (P5).** A resolvent pole at p^2 = -(mc)^2 needs imaginary k = i kappa with [i kappa]_q = i sin(kappa ln q)/sinh(ln q); kappa stays free, and the natural zero kappa = pi/ln q = 30.109 is the Reeb half-wavelength already shown not to be the period factor (PR 13868).
6. **Control (P6).** ln(m_pi/m_e)/ln q0 = 53.766, distance 0.234 from an integer: not within 0.05, at chance. mu (51.098) and p (72.028) are the calibrations defining q0 (circular, not scored); p's 0.028 is noted only as a selection hazard.

**Answer to the question:** quantum momentum does not force a length through vertex operators in the Laplace view. It forces a geometric length lattice with ratio q (poles at q^n), and homogeneity leaves the overall scale free. The scale needs a sector calibration (m, eps), consistent with PR 13879.

**Open / next (not done):** a Lean statement of P1 and P2 (Conditional only; no toolchain used here), and the backups: a Hahn-Exton (a = -q, PR 11065) version of the transform, where the Bessel zeros j_n replace the pole lattice and could give non-geometric ratios; untested.

## Hahn-Exton backup (a = -q; PREREGISTRATION_HAHN_EXTON.md, probe_hahn_exton.py)
H1 held: zero ratios t_{n+1}/t_n (t = x^2, q = 1/q0) are non-geometric and drift toward q0 slowly: nu=0: 2.449, 1.848, 1.593, ... 1.257 at n=7 (13.2% above q0); nu=1/2: 2.242 ... 1.247; nu=1: 2.094 ... 1.238. H2 held: t2/t1 depends on nu (2.449, 2.242, 2.094), so each ratio needs an index input and x -> lam x relabels all zeros: ratios, not a length. H3 held: none is within 0.5% of q0^2..q0^4 (1.232, 1.368, 1.518). Selection hazard noted, not scored: nu=1 t2/t1 = 2.0942 is 0.7% from q0^7 = 2.0795. Disposition: non-geometric ratios exist, no length; negative on "forces a length".
