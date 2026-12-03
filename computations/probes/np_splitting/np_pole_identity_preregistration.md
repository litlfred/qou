# Pre-registration: which ruled corpus object is the pole strand?

Date: 2026-12-03. Issue #10910. Follow-up to audit `2026-12-03-typeb-boundary-pair-kernel.md` §6.
Written and committed **before** `np_pole_identity_probe.py` exists.

## Question

The pole-strand boundary (T₀ = σ₀², mixed braids) fixes the type-B parameter but leaves the pole's
flavour state (u, d or summed) as an input; on V³ it moves n − p by about ±10 %. Does a ruled corpus
object play the pole and so fix that state?

## Candidates (read from the corpus before the probe)

1. **The siblings' four-strand hydrogen element** (audit `2026-11-21-neutron-heavier-sign.md`,
   §"ruled flavour split on the siblings' four-strand hydrogen element"). The electron strand winds
   round the nucleon strands through the capture σ₂σ₁σ₀σ₀σ₁σ₂, which is exactly a pole winding, and
   the ruled functional **traces** the electron strand (`np_hydrogen_flavour_split_preregistration.md`:
   "The electron strand is traced, not restricted"). So this candidate fixes the state to **summed**.
   It does **not** fix the placement: with the proton on strands 0–2 the electron is a pole at the
   RIGHT end (strand 3); the mirror placement puts it on the LEFT. That audit labels placement as not
   derived.
2. **The γγ lepton-pair extra loop** (owner ruling 2026-11-21, 6 strands, e⁻ ⊔ ν̄ ⊔ unknot). Its
   preregistration (`qbeta_gg_lepton_pair/PREREGISTRATION.md`) says nothing about the loop winding
   round a nucleon strand, so the corpus gives it no pole role. No computation.
3. **The electron σ₀σ₁σ₀ as a 3-strand pole.** A multi-strand pole: 6 strands, 64×64 matrices.
   Tested only if cheap (exact at q = 111/100, rational); otherwise stated as untested.

## Set-up

Same readout as the pole probe: Jimbo Ř, K_q = diag(q, q⁻¹)^{⊗4}, E_s(X) = Tr(K_q Π_s 𝒦 X)/Tr(K_q Π_s X),
s ∈ {p, n} on the nucleon strands, pole state u / d / summed. Kernel
𝒦 = Σ Q_aQ_b (J_aJ_b⁻¹ + J_bJ_a⁻¹). Right pole: nucleon strands 0–2, pole strand 3,
J′₃ = σ₂², J′₂ = σ₁J′₃σ₁, J′₁ = σ₀J′₂σ₀. Exact over Q(q).

## Predictions

1. The right-pole J′ satisfy the type-B relations with the boundary at the right; q → 1 gives the
   static (0, −2/3) for every word and pole state.
2. **Right-summed ≠ left-summed** on V³ (the K_q weight breaks the left–right mirror; the bit-flip
   u ↔ d and q ↔ q⁻¹ do not compose to the identity on the readout). So placement stays an input,
   as in the hydrogen audit.
3. Candidate 1 therefore removes the state choice (summed) but replaces it by the placement choice,
   a two-element set. Not a parameter-free n − p.
4. No candidate supplies an energy unit; n − p stays dimensionless.

## What would change the verdict

Right-summed = left-summed identically in q: then candidate 1 fixes the pole completely and gives a
parameter-free (dimensionless) V³ n − p, to be reported with its value. Any match to a measured
number is post-hoc.
