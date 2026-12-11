# Pre-registration: a pole strand as the type-B boundary (mixed braids)

Date: 2026-12-03. Issue #10910 (follow-up to the type-B boundary negative, PR #10923; owner:
"keep searching"). Written and committed **before** `np_pole_strand_kernel_probe.py` exists.

## Why this route

H5 (`computations/probes/bridge_b/h5_result.md`) and PR #10923 show that a boundary matrix on the
first strand solving the reflection equation with the Jimbo Ř is a scalar or the d = 0 family with
free eigenvalues. The type-B braid group has a second, standard realisation: braids in a solid
torus, i.e. ordinary braids on n + 1 strands with strand 0 a fixed pole and T₀ = σ₀² (the first
moving strand winds once round the pole; Lambropoulou's mixed braids). No corpus hit for
"mixed braid", "solid torus" or "pole strand" in docs/audits, folio, computations.

## Set-up

Four strands, V = C², bit 0 = u, Jimbo Ř, K_q = diag(q, q⁻¹)^{⊗4}. Strand 0 is the pole, strands
1–3 the nucleon. T₀ = σ₀², J₁ = T₀, J_{k+1} = σ_k J_k σ_k (k = 1, 2), so J_k is the k-th nucleon
strand's winding round the pole. Kernel 𝒦 = Σ_{a<b} Q_aQ_b (J_aJ_b⁻¹ + J_bJ_a⁻¹) over the nucleon
strands, Q = diag(2/3, −1/3). Readout E_s(X) = Tr(K_q (Π_pole ⊗ Π_s) 𝒦 X) / Tr(K_q (Π_pole ⊗ Π_s) X)
for the six H₃ words and V³ on strands 1–3, with the pole state u, d, or summed. Exact over Q(q).

## Predictions

1. T₀ = σ₀² satisfies the type-B relations with eigenvalues q², q⁻²: the boundary parameter is
   fixed by q, not chosen. (Algebraic identity; a check.)
2. The kernel commutes with K_q and the sector projectors (pole and nucleon), since everything is
   weight-preserving.
3. Classical limit: at q = 1, σ² = 1, every J is 1, and every word gives (E_p, E_n) = (0, −2/3) for
   every pole state.
4. At generic q the kernel is word-dependent.
5. The pole state is an input: n − p on V³ differs between pole = u and pole = d. The summed pole is
   a third arm. None of the three is derived.
6. No energy unit appears; the EM unit gap is untouched.

## What would change the verdict

If n − p on V³ is the same for pole u and pole d (and summed), the pole state would not be an input,
and the pole kernel would give a parameter-free n − p once its shape is accepted. That would be
reported with its value at q = 111/100, labelled as dimensionless.
