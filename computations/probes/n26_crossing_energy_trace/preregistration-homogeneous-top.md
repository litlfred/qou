# Preregistration: top z-coefficient of homogeneous braid words (bean qou-7lyl, step 3b)

Written 2026-12-13 before `homogeneous_top_coefficient_probe.py` is run.

**Disclosure.** A scratch check of 120 random homogeneous words (seed 1, n ≤ 4, k ≤ 7) was run
before this file was written, with 0 mismatches. That run suggested the prediction below. This
probe uses a fresh, larger sample (seed 2, n ≤ 5, k ≤ 8), so the scratch run is not counted.

**Object.** F = Ocneanu trace on H_n with T² = zT + 1, F(1_n) = δ^{n−1}, δ = (a − a⁻¹)/z,
closing rule a (exact sympy over ℤ[a, a⁻¹, z, z⁻¹]; no floats, no measured input). For a word of
length k on n strands, `top` = coefficient of z^{k−(n−1)} in F (the MFW bound degree).

**Literature.** Cromwell 1989 (*Homogeneous links*): for homogeneous braids the Morton bound is
sharp, and the top coefficient of a Murasugi sum is the product of the top coefficients. A
homogeneous braid closure is the Murasugi sum of its columns, each a (2, c_i) torus link.

**H1 (product formula).** For every homogeneous word, top = ∏_{i=0}^{n−2} t_i, where
t_i = a if generator i occurs only positively, t_i = (−1)^{c_i−1} a⁻¹ if it occurs c_i ≥ 1 times
only negatively, and t_i = a − a⁻¹ if it does not occur. In particular top ≠ 0 (MFW sharp).

**H2 (control).** Among 60 random non-homogeneous words (same seed stream), the product formula
fails for at least one.

Pass: H1 holds on all 150 homogeneous words and H2 holds. Any H1 mismatch refutes the formula as
stated (scope (a)).
