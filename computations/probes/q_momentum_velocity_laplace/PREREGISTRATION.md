# Preregistration: E = p·v with q-momentum and q-velocity; does the vertex-operator / q-Laplace view force a length?

Committed before the probe runs. Scope (a). Nothing wired. No measured value enters any computed quantity except the single labelled control P6.

## Literature first (comparison text only)
- Jackson q-derivative D_q x^k = [k]_q x^(k-1); D_q x - q x D_q = 1 (q-Heisenberg-Weyl); Hahn-Exton / Jackson q-exponentials e_q, E_q with pole lattice x = q^(-n)/(1-q) (Gasper-Rahman ch. 1; Koekoek-Swarttouw 0.2).
- q-Laplace transforms (Hahn 1949; Abdi 1960; Ernst): a q-dilation x -> q x acts as s -> s/q; transforms of x^k give Gamma_q(k+1)/s^(k+1).
- Vertex operators for U_q(sl2-hat) (Frenkel-Jing, Jimbo-Miwa, Foda et al.): exchange relation V(z)V(w) = R(z/w) V(w)V(z), R a function of the ratio z/w only.
- Corpus: spring-restoring-forces V(c) = (q^c - q^-c)^2; heat-kernel rate; PR 11065 (Hahn-Exton at a = -q); PR 13879 (length needs a sector calibration; 18,828 formulas negative); PR 13868 (Reeb half-wavelength pi/ln q is not the period factor).

## Claims tested
- P1 (decomposition, exact): with p_k = [k]_q (momentum on the tower x^k) and v_k := E_k/p_k, E_k = V(k) = (q^k - q^-k)^2 gives v_k = h^2 p_k exactly (h = q - 1/q), so E = p·v = h^2 p^2: a free-particle form with inverse mass 2h^2. Checked k = 1..12 to the working precision.
- P2 (dilation covariance): the q-Heisenberg relation and the vertex exchange function R(z/w) are invariant under x -> lam x, D_q -> D_q/lam. Hence nothing in the algebra, the transform or the vertex operators fixes a length scale. Checked on the relation and on R.
- P3 (what the Laplace picture does fix): the pole set of e_q(-s x) is a geometric lattice with consecutive ratio exactly q, and the vertex R has its pole at z/w = q^(+-2). So it fixes dimensionless length RATIOS (q, q^2), never a length. Checked numerically.
- P4 (restoring a dimension): E = hbar^2 h^2 [k]^2/(m L^2) needs both a mass m and L; one relation between (m, L, eps). Giving L requires m and the unit eps (= the sector calibration, U-1). So the decomposition replaces "length from eps" by "length from (m, eps)": same open datum.
- P5 (relativistic variant): a pole of the resolvent at p^2 = -(mc)^2 needs p_k = [k]_q imaginary, i.e. k = i kappa with [i kappa]_q = i sin(kappa ln q)/sinh(ln q); the pole decay length is then set by kappa, with kappa free; the first zero of that sine at kappa = pi/ln q is the Reeb half-wavelength already shown not to be the period factor (PR 13868). Expected: no new length.
- P6 (control, selection-hazard): ln(m_pi/m_e)/ln q0 is within 0.05 of an integer. Expected at chance (about 10 %). The mu and p ratios are the calibrations that define q0, hence circular, and are reported but not scored.

## Disposition
If P1-P5 hold: report that the decomposition is exact but is a rewriting; the Laplace/vertex view yields length ratios (q, q^2), not a length; scope (a) negative for "forces a length". Conditional, nothing wired, no Lean in this pass.
