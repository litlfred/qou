# V1 preregistration: lepton words and the magnetic vertex in the vacuum algebra Vac(V) = T(V)/(η)

Written 2026-12-18, about 20:30Z, **before any V1 script or Lean file existed**. Owner direction (Carl, g−2
thread): "work on vacuum ring..". Coordinator reading: restate the lepton words and the magnetic vertex in
Vac(V) = T(V)/(η) (the quantum plane at n = 2), and test a vertex that preserves linking number there.

Exact arithmetic only: sympy over ℚ(q) (and ℚ(a, b) for generic rank). α and λ symbolic. No measured value
enters any criterion. q₀ values, if printed, are orientation only. Nothing is fitted. Every variant tried is
reported. No variant is chosen by its distance to a measured value.

## 0. Setting and definitions

- Braiding on V⊗V: σ = a + b·e, e = η∘ε (cup∘cap), e² = d·e. On V^{⊗3}: σᵢ = a + b eᵢ, eᵢ the TL
  generators, σᵢ⁻¹ = a⁻¹ + b' eᵢ with b' = −b/(a(a + bd)). Braid relation ⇔ a² + abd + b² = 0.
  Corpus normalisation (H₃(q), A1's `g_factor_probe.py`): a = q, b = 1, d = −[2], so σ = q + e, σ⁻¹ = q⁻¹ + e,
  (3) block σ ↦ q.
- Vac₃ := V^{⊗3}/J₃, J₃ = im e₀ + im e₁ (degree-3 part of the two-sided ideal (η)). At n = 2 it is the
  (3) block (rank 4; Hilbert series 1/(1−nt+t²) gives n³ − 2n in general).
- Leptons e = σ₀σ₁σ₀, μ = σ₀⁴σ₁⁻¹ (= σ₀³L, L = σ₀σ₁⁻¹), τ_ℓ = σ₀⁶σ₁⁻¹. Exponent sums 3, 3, 5.
  Magnetic vertex V = σ₀σ₁⁻¹ (exponent sum 0). Electric directions σ₀, σ₁.
- Mass functional m(w) = [2]³ q^{−2wr(w)} τ(w) (A1, D1), τ the two-row Markov trace
  = y₃χ₍₃₎ + y₂₁χ₍₂,₁₎, y₃ = (q²+q⁻²)/[2]², y₂₁ = 1/[2]². Its Vac₃ part: m₃(w) = [2]³q^{−2wr}y₃χ₍₃₎(w).
- Response ρ_S(ℓ, X) = m_S(ℓX)/m_S(ℓ) in scheme S; g = 2ρ (A1 D3 convention; the 2 is not derived).

## 1. Tests

**T1 (tree level in Vac₃).** ρ₃(ℓ, V) := m₃(ℓV)/m₃(ℓ) = 1 for ℓ = e, μ, τ_ℓ, every q, and with the generic
TL trace (a, b free subject to the braid relation, generic d ↔ generic n).
Non-vacuity checks: NV-a ρ₃(ℓ, σ₀) ≠ 1 and ρ₃(ℓ, σ₁) ≠ 1; NV-b representative independence: the five
conjugates gVg⁻¹ (g ∈ {σ₀^{±1}, σ₁^{±1}}) give the same ρ₃ (R0, which A1 failed).
Also record: ρ₃ is independent of ℓ for **every** X ("lepton-blind").
PASS iff ρ₃(ℓ,V) ≡ 1 for all three leptons and NV-a holds. Lepton-blindness is reported as the caveat that
places T1 in A1′'s scalar case, not as a fail.

**T2 (one-cup correction, the cup ideal).** Two preregistered schemes for "one cup", both of which return the
corpus value (= A1) at weight 1:
- **T2-B (block / ideal scheme, primary as the lead posed it):** m_κ = m₃ + κ·m₂₁ (m₂₁ = the (2,1) block, i.e.
  the J₃ = cup-ideal sector). C_B(ℓ) = ∂_κ ρ_κ(ℓ,V) at κ = 0.
- **T2-W (word / cup-count scheme):** weight ε on each cup term: σᵢ^{±1} ↦ a^{±1} + ε b_{±} eᵢ, full Markov
  trace. C_W(ℓ) = ∂_ε ρ_ε(ℓ,V) at ε = 0. Also report the ε² coefficient and the value at ε = 1.
Leading-order anomaly a(ℓ) = w·C(ℓ) with the cup weight w identified with αλ (corpus loop measure
λ = [2]_q/(8π), as in A1). α, λ symbolic.
PASS iff C(e) = C(μ) = C(τ_ℓ) ≠ 0 and the α/(2π) structure holds: λ(1)·C(1) = 1/(2π), i.e. C(1) = 2.
Report universality, non-vanishing and the coefficient separately.

**T3 (lk-preserving vertex in the full H₃).** Class P: pure braids X with exponent sum 0 in every pair of
strands (pairwise winding zero; then for any ℓ the closure of ℓX has the same components and the same
pairwise linking as ℓ̂). Class K: all freely reduced words X of length ≤ 6 with exponent sum 0 such that, for
each of e, μ, τ_ℓ, the closure of ℓX has the same number of components and the same multiset of pairwise
linking numbers as ℓ̂. For each X compute ρ(ℓ,X) = m(ℓX)/m(ℓ) in the full H₃ (A1 machinery).
PASS ("reproduces the Vac result outside the quotient") iff ρ(ℓ,X) ≡ 1 for all three leptons for every X in
the class; report the count of X that pass for all three, and the order in h = q − q⁻¹ of ρ − 1.

## 2. Predictions (made before computing)

- **P1 (T1): PASS.** Each eᵢ maps V^{⊗3} into J₃, so σᵢ acts on Vac₃ as a, and a word as a^{exp(w)}. V has
  exp 0. NV-a holds (ρ₃(ℓ,σᵢ) = q·q⁻² = q⁻¹ with framing, a = q without). NV-b holds trivially (Vac₃ action
  is a character of B₃, so a class function). Lepton-blind: ρ₃(ℓ, X) = q^{−exp X} for every ℓ, X.
- **P2-B: FAIL.** C_B(e) = 0 (χ₍₂,₁₎(e) = χ₍₂,₁₎(eV) = 0), C_B(μ), C_B(τ) ≠ 0 and vanish at q = 1.
- **P2-W: universality PASS, non-vanishing PASS, coefficient FAIL.** First order in ε is additive over letters,
  so C_W(ℓ) = (b/a + a b')·τ(e) for every ℓ = b²/(a(a+bd)) = −1 under the braid relation (generic n),
  giving a = −αλ → −α/(4π) at q = 1: wrong sign and half the Schwinger size. ε² coefficient lepton-dependent.
  Value at ε = 1 equals A1 (ρ(e) = 1, ρ(μ) = 1.338 at q₀). The ε-deformation violates the braid relation at
  ε ∉ {0, 1} ((1−ε)(a² − εb²) ≠ 0), so the expansion is not a Ward-preserving coupling.
- **P3: FAIL** for μ and τ_ℓ (ρ ≢ 1); ρ − 1 = O(h²) for every X in P and K (G2: first-order odd part is
  −(3/2)·lk; at q = 1 m counts components). Electron passes only for those X with eX conjugate to e.

## 3. Disclosure (worked out by hand before writing this)

h1: σᵢ ≡ a mod J₃ (one-line argument above). h2: m₃(e) = m_e = [4]/q³, since χ₍₂,₁₎(e) = 0 (A1′ Lean
`tr_electron_21`) and [2]³y₃ = [2](q²+q⁻²) = [4]. h3: τ(e₀) = −1/[2] = 1/d, and C_W = −1 (P2-W derivation).
h4: the braid-relation factorisation in P2-W. Nothing else was computed.

## 4. Lean (planned)

Ring-first ([CommRing R], [Ring A], no ℝ, no division, no Matrix/LinearMap/Module; traces as `A →+ R`):
(i) for any ring hom f : A →+* B killing e₀, e₁, f(word) = f(a)^{#pos} f(a')^{#neg}, hence f(ℓX) = f(ℓ) when
exp X = 0, and t(f(ℓX)) = t(f(ℓ)) for every additive t; (ii) the first-order (dual-number) part of the
cup-weighted word is additive, so the first-order response is ℓ-independent, and equals −t(1) for V under
d·τ(e) = 1, d = −(q + q⁻¹).
