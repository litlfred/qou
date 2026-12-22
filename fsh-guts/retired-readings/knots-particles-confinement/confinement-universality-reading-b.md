# Reading (b) of `prop:confinement-universality` (retired 2026-12-22)

**Retired to the Recycle Bin** on the owner's decision card of 2026-12-22 ("Retire (b) to
fsh-guts"), work item `qou-33tf`. The block keeps reading (a), the definitional reading
(owner E1 = (a), 2026-11-15), which holds by construction.

**Why retired.** Reading (b) cannot be stated as an open proof. It needs a flavour
extraction map `F` from the γγ pair normal form to quark flavours, and no corpus block
defines one (`qou-usxh` closed by PR 15227 without defining `F`). Once `F` exists and
`N = G ∘ F`, constancy of `N` on `Φ_N = F⁻¹(nucleon flavours)` is automatic, so all of
(b)'s content is the choice of `F`: a new named choice, not a theorem left to prove.

**The reading, as written in the 2026-11-15 audit** (§1(b) of
`docs/audits/2026-11-15-confinement-universality-readings-and-polarization-real-structure.md`):

### (b) Substantive reading

- **What it asserts.** Let `F(φ)` be the flavour assignment the chain produces from
  three γγ collisions, and let `Φ_N = F⁻¹(nucleon flavours)`. Universality is the claim
  that `N` is constant on `Φ_N`.
- **The structural observation.** Once `F` exists and `N = G ∘ F`, constancy on a fibre
  of `F` is automatic. So reading (b)'s content is **not** the independence claim; it is
  the **existence, non-emptiness and geometry of `Φ_N`**, i.e. that the chain can
  produce a nucleon at all, and for which photon states.
- **Is `Φ_N` non-empty, open, or a variety?** This cannot be decided yet, because `F` is
  not defined (bean `qou-usxh`, now owned by sibling 6a). Under the extraction rule
  "an up quark iff the `σ₀` channel is nonzero", the up-producing set is the complement
  of the hypersurface `φ₀ + ψ₀ + hφ₀ψ₀ + φ₀₁ψ₁ = 0`. That set is Zariski-open, and dense
  because the polynomial is not identically zero. The down quark is extracted as the
  typed crossing `σ₀ − ½h_A`, which is **not** one of the six NF channels, so the
  down-producing set is undefined until `F` is. If every condition in `F` is a
  non-vanishing condition, `Φ_N` is Zariski-open, and non-empty iff those polynomials
  have a common non-zero. If `F` also imposes vanishing conditions (for example "no
  electron channel"), `Φ_N` is constructible, and it can be a proper subvariety or empty.
- **What a proof needs.** Three things:
  1. the extraction map `F` (6a);
  2. a computation of `Φ_N` as a constructible set (a finite polynomial problem once `F`
     is fixed);
  3. the factorisation `N = G ∘ F`, which holds by the chain's construction.

