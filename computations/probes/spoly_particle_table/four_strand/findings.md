# Four-strand S-polynomial table — findings

Pre-registration: [PREREGISTRATION.md](PREREGISTRATION.md) (committed before the compute).
Producer: `spoly_four_strand_probe.py` → `result.json`. Generic H₄ over ℤ[h], exact arithmetic.

## What was computed

- The 3-strand ruled words (V, 4₁, β_Bor, e, μ, τ, …) placed in slot 0 (σ₀,σ₁) and slot 1 (σ₁,σ₂),
  and the torus bosons π⁺ = σ², W = σ⁴, Z = σ⁶, H = σ⁸ in slots 0, 1, 2.
- **144 cross-slot compositions** (overlap and inclusion). **None reduce to zero.**
- All linear relations among at most three words: **26**, listed in `result.json["relations"]`.

## Results

1. **Every relation of ≤ 3 words lies inside one slot.** They are copies of the lepton ladder
   `(1+h²)τ = (1+3h²+h⁴)μ + hV` and the torus ladder
   `σ^{n+4} − (h²+2)σ^{n+2} + σⁿ = 0` (step h²+2 = q²+q⁻²), i.e. `π⁺ − (h²+2)W + Z = 0`,
   `W − (h²+2)Z + H = 0`.
2. **Compositions that are a multiple of a single word:** the positron in slot k against a torus
   boson in slot k+1 gives `−F_n·π⁺@k` (Fibonacci polynomial F_n in h); μ with W and τ with Z
   in the same slot. In Lean this is `electron_torus_composition`.
3. **268 four-term cross-slot dependencies** exist, all explained by σ₁⁻¹ = σ₁ − h lying in both
   slot spans (σ₁ is the shared generator). They carry no new physics.

## Honest conclusion

Going from 3 to 4 strands adds **no new cross-slot relation between particles** at this word
size: scope-(a) negative, for these words and this size only. The new usable structure is the
torus ladder and the electron–torus composition, both now proved in Lean
(`QOU.ParticleSPolyRelations.torus_ladder`, `b_pow`, `electron_torus_composition`).

Particle–word assignments are an ansatz (owner, 2026-11-18); nothing here is a derived selection.
