# Photon eigenlines as polarization points: preregistration (2026-12-22)

Written and committed before `probe.py` is run. Beans qou-qs2u (open item 2: no map from the photon
coefficients to a polarization point), qou-tvrx (the dictionary λ in [φ₁ : λφ₀] is not fixed),
qou-8ava (what a "polarization generator" is). Scope: exact algebra only; no measured value enters.

## Literature first

- The two-dimensional irreducible representation of H₃(q) is the reduced Burau representation of B₃
  (Jones 1987, §§3–4). Squier (Proc. AMS 1984, "The Burau representation is unitary") shows it
  preserves a Hermitian form. For |t| = 1 the form is definite; for real t ≠ 1 it is indefinite, so
  B₃ acts through SU(1,1) ≅ SL(2,ℝ), not SU(2).
- So conjugation by B₃ preserves det and trace of any element's 2×2 image. The traceless part X of
  a 2×2 matrix has the invariant −det X = ½ tr X². On sl₂(ℝ) that form has signature (2,1), which
  matches the trace-form signature (2,1) on W recorded in qou-yidh (2026-11-25).
- Corpus: `ChiralityPolarizationHopf.lean` proves the Hopf picture on the cone. It notes that no map
  (φ₀, φ₁, φ₀₁) ↦ p exists. `PolarizationActionHecke.lean` proves (σ₀, σ₁) is not an orthogonal pair
  under any H₃ automorphism.

## Construction tested

Take ρ: H₃(q) → M₂(ℚ(q)), the (2,1) block with σ² = (q − q⁻¹)σ + 1. Take the photon representative
P = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹ (owner ruling 2026-12-15). Its polarization points are the two
eigenlines of ρ(P) in ℙ¹. They are canonical: no basis or dictionary is chosen, and conjugating P by
g ∈ B₃ moves them by ρ(g).

## Hypotheses (exact, symbolic in q, φ₀, φ₁, φ₀₁)

- H1. The braid relation and σ² = (q − q⁻¹)σ + 1 hold for the 2×2 matrices used. This is a sanity check.
- H2. The discriminant Δ(φ) = tr ρ(P)² − 4 det ρ(P) is a polynomial in (φ₀, φ₁, φ₀₁) with coefficients
  in ℚ(q), and it is invariant under P ↦ gPg⁻¹ for g = σ₀, σ₁. This is expected by construction and
  checked symbolically.
- H3. At q₀-type real q > 1 and real φ, the sign of Δ splits the photons into "linear" (Δ > 0: two
  real eigenlines, a real pair of polarization points) and "circular" (Δ < 0: a complex-conjugate
  pair). Predicted: both signs occur on real φ. The φ₀₁ = 0 slice is predicted to be entirely Δ ≥ 0,
  because a real combination of two real symmetric matrices in the orthogonal form is symmetric.
- H4. The two polarization points of one photon are Hermitian-orthogonal (antipodal on S²) only
  when the Squier form is definite. So for real q > 1 they are predicted NOT orthogonal in the
  standard Hermitian form at generic φ, and the Breit–Wheeler "perpendicular" reading (qou-qs2u,
  open item 1) cannot be Hermitian orthogonality at real q.
- H5. At |q| = 1 (q = e^{iθ}, tested at q = i and at a rational point of the unit circle), the Squier
  form is definite, and the eigenlines of ρ(P) for a photon with Squier-Hermitian ρ(P) are orthogonal
  for it.

Each hypothesis is reported as pass or fail. A failure is reported, not repaired. Nothing here
changes a block; any change to the paper comes back to the owner on a card.
