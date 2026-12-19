# Preregistration: the radial part of α preformation (bean qou-q0gw), the −0.21 dex of PR #11341

Date 2026-12-11, before code. Owner (relayed 2026-12-04 23:26Z): derive the radial overlap κ that absolute preformation needs.

## Literature first
Mang, Phys. Rev. 119 (1960) 1069: the α formation amplitude at radius r is, in the zero-range limit, a product of the two
J = 0 pair amplitudes at one point, each ∝ √((2j+1)/4π)·R_{n l}(r)² for a single-j pair; the decay width is ∝ |F(r_s)|² at the
matching radius. Lovas, Liotta, Insolia, Varga, Delion, Phys. Rep. 294 (1998) 265: single-shell amplitudes give the right
**relative** trends but underestimate absolute widths by about one to two orders of magnitude; configuration mixing into
high-lying shells (clustering) supplies the rest. So an absolute κ from a single-shell model is expected to fail; only the
radial **ratio** is tested here.

## Construction (fixed now)
* PR #11341 found S(X)/S(²¹⁰Po) = (quasi-spin W ratio) × 10^{0.21}: both ²¹²Po and ²¹⁴Po sit −0.21 dex below data.
  Proton side is the same (1h9/2) in all three. Neutron side: ²¹⁰Po removes a hole pair from 3p1/2 (HO n_r = 2, l = 1),
  ²¹²Po/²¹⁴Po a particle pair from 2g9/2 (n_r = 1, l = 4).
* Radial factor: S ∝ W_p W_n · R_p(r_s)⁴ · R_n(r_s)⁴, so the κ-free ratio gains ρ = [R_{1,4}(r_s)/R_{2,1}(r_s)]⁴.
* R_{n_r l}: 3D harmonic-oscillator radial functions (normalised), length b = √(ħ/(m_N ω)), with ħω from the standard
  equal-⟨r²⟩ condition for a uniform ball of radius R = c_fcc·λ̄_π·A^{1/3} (Bohr–Mottelson I, eq. 2-154):
  ħω = (5/4)(3/2)^{1/3}(ħc)²/(m_N c² r₀²)·A^{−1/3}, r₀ = c_fcc·λ̄_π, A = 208.
* Matching radius r_s = R₀ = c_fcc·λ̄_π·A_d^{1/3} (law H half-density radius), A_d = 208. Variant r_s = touching radius
  c_fcc·λ̄_π·(208^{1/3} + 4^{1/3}), reported.

## Predictions
* **K1:** ρ at r_s = R₀ lies in [1.2, 3.0].
* **K2:** with ρ applied, both ²¹²Po and ²¹⁴Po ratios to ²¹⁰Po land within ±0.15 dex of data.
* **K3:** the touching-radius variant gives a larger ρ than r_s = R₀ (the g9/2 orbit reaches further out).
Nothing is wired. NUBASE2020 half-lives enter only the empirical comparison ratio.
