# Preregistration addendum: out-of-sample test of the touching-radius radial ratio on Rn and Ra (N = 126 → 128)

Date 2026-12-11, before code and before looking up any Rn/Ra half-life. Follows the main preregistration in this
directory, where the touching-radius variant closed the Po ratios (+0.07, +0.06 dex). That was the variant, not the
primary, so it is tested here on nuclei it was not built on.

**Structural reason for the touching radius (stated now):** in Mang's zero-range formula the nucleon orbits are evaluated at
the α centre of mass. At the channel radius the α centre sits at R₀(A_d) + R₀(4), the sum of the law-H half-density radii,
which is the touching radius. So the touching radius is the α-centre position and R₀(A_d) is the daughter surface. The
primary choice in the main file put the α centre on the daughter surface, which was the wrong point.

Test pairs (same neutron change: hole pair 3p1/2 at N = 126 → particle pair 2g9/2 at N = 128; protons unchanged within a pair):
* ²¹⁴Rn / ²¹²Rn: protons (1h9/2)⁴, W_p = W(2,5) = 8 in both, so it cancels.
* ²¹⁶Ra / ²¹⁴Ra: protons (1h9/2)⁶, W_p = W(3,5) = 9 in both, so it cancels.
Predicted S ratio = W_n(1,5)/W_n(1,1) · ρ(A_d) = 5·ρ, with ρ = [R_{2g9/2}/R_{3p1/2}]⁴ at the touching radius and b from law H's
ball at each A_d (Po value 1.895 → about 9.5). Empirical ratio = (T_WKB/T_exp)(heavy)/(T_WKB/T_exp)(light), with the same
WKB routine and c_fcc touching radius as Table 3.5a, Q from AME2020, half-lives from NUBASE2020 (comparison only), entered
with their source as data.

* **N1:** both ratios lie within ±0.25 dex of 5ρ.
* **N2:** both ratios lie further from the pure quasi-spin value 5 than from 5ρ.
