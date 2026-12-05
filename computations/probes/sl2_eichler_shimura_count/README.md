# Eichler–Shimura dimension by the free-product count (Dec 4 2026)

PSL₂(ℤ) = ⟨S⟩ * ⟨U⟩ with S² = U³ = 1 (S = [[0,−1],[1,0]], U = [[0,−1],[1,1]]).
For a ℚ-module V, the Mayer–Vietoris sequence of the free product (Serre, *Trees*) and
H¹(finite, V) = 0 give

    0 → V^G → V^S ⊕ V^U → V → H¹(PSL₂(ℤ), V) → 0,

so dim H¹ = dim V − dim V^S − dim V^U + dim V^G. `es_count.py` computes this exactly
(rational Gaussian elimination, no floating point) for V = V_{k−2}, homogeneous polynomials of
degree k−2, and compares with 2·dim S_k + 1. Output (`output.txt`): equal for every even
k = 4..38. Columns: k, count, 2·dim S_k + 1.
