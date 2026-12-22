# V1 report: lepton words and the magnetic vertex in the vacuum algebra Vac(V) = T(V)/(η)

2026-12-18. Owner direction (Carl, g−2 thread): "work on vacuum ring..". Preregistration: `PREREGISTRATION.md`
(about 20:29Z, before any V1 script or Lean file; its §3 lists the facts h1–h4 I had worked out by hand).
Probe: `vac_probe.py` → `vac_probe_output.txt` (reuses `../attackA1/g_factor_probe.py` unchanged).
Post hoc, explanatory only and **not preregistered**: `posthoc_t3.py` → `posthoc_t3_output.txt`.
Lean: `VacuumMagneticVertex.lean`.

All arithmetic is exact sympy over ℚ(q), and over ℚ(a, b) for generic rank (d = −(a²+b²)/(ab), which is the
braid relation a² + abd + b² = 0; n enters only through d). α and λ are symbolic. q₀ values are orientation
only. No measured value enters any statement, nothing was fitted, and no variant was chosen by its miss.
Every variant tried is reported below.

Leptons: `e = σ₀σ₁σ₀`, `μ = σ₀⁴σ₁⁻¹` (= σ₀³L), `τ_ℓ = σ₀⁶σ₁⁻¹`; exponent sums 3, 3, 5. Magnetic vertex
`V = σ₀σ₁⁻¹`. Braiding `σ = a + b e`; corpus a = q, b = 1, d = −[2], so `σ^{±1} = q^{±1} + e`.

## 1. Verdicts

| test | verdict |
|---|---|
| **T1** tree level in Vac₃ | **PASS, with a decisive caveat.** ρ₃(ℓ,V) ≡ 1 for e, μ, τ_ℓ, every q, generic n, and for all five conjugates of V (A1's representative problem disappears). σ₀, σ₁ give q⁻¹ (framed) or a (unframed), so the vertex test is non-vacuous. But the response is **lepton-blind**: ρ₃(ℓ, X) = a^{exp X} for every ℓ and X. And Vac₃ does not see the muon: m₃(μ) = m₃(e). |
| **T2-B** (2,1)-block (cup-ideal) weight κ | **FAIL.** C_B(e) ≡ 0; C_B(μ), C_B(τ) ≠ 0 and vanish at q = 1. Not universal and no constant term. |
| **T2-W** weight ε on each cup term | **Universality PASS, non-vanishing PASS, coefficient FAIL.** C_W(ℓ) = −1 for all three leptons, every q, generic n (Lean). With the cup weight read as αλ, a = −αλ → −α/(4π) at q = 1. That is the wrong sign and half the size of α/(2π). |
| **T3** lk-preserving vertex in the full H₃ | **FAIL as preregistered.** Class P (pure, pairwise winding 0): 0/5 pass for all three. Class K (30 reduced words, length ≤ 6): 20/30 pass. The 20 that pass are exactly those with ℓX conjugate to ℓ for all three leptons. The 10 that fail have ρ − 1 = O((q−1)³). |

**Does "g = 2 is forced by the vacuum quotient" hold?**
- **Yes, as a theorem.** Lean `vac_response_eq`: every exponent-balanced vertex acts as 1 on the cup quotient, for every trace.
- **Is it non-vacuous?**
  - With respect to the vertex: yes, since electric directions give a ≠ 1.
  - With respect to the lepton: no. Vac₃ is a one-dimensional character of B₃, so this is exactly A1′'s scalar case.
  - What changes is the source of the scalar. It is no longer a chosen vertex; it is a consequence of killing (η). And because the character is a class function, it is independent of the representative.

The price is that Vac₃ forgets the lepton beyond its exponent sum (e and μ are degenerate there). All lepton structure, and therefore any anomaly, lives in the cup ideal. There:
- the block expansion gives A1's non-universal answer;
- the cup-count expansion gives a universal constant, −1, which does not have the Schwinger value.

## 2. Status of each statement

| item | content | status |
|---|---|---|
| Vac₃ action | each eᵢ maps V^{⊗3} into J₃ = im e₀ + im e₁, so σᵢ ≡ a mod J₃ and a word acts by a^{#pos}a'^{#neg} | **theorem** (Lean `vac_word`, `vac_balanced`, for any ring map killing both cups) |
| tree g = 2 in Vac₃ | t(f(ℓX)) = t(f(ℓ)) for every balanced X and every additive trace t | **theorem** (Lean `vac_response_eq`; `V_balanced`) |
| non-vacuity (vertex) | f(ℓσ₀) = f(ℓ)·f(a) | **theorem** (Lean `vac_electric`); exact: ρ₃(ℓ,σᵢ) = q⁻¹ (framed), a (unframed) |
| Vac₃ masses | m₃(w) = [2]³y₃q^{−wr(w)}: m₃(e) = m₃(μ) = [4]/q³ = m_e; m₃(τ) = [4]/q⁵ | **exact computation** (m₃(e) = m_e is h2: χ₍₂,₁₎(e) = 0) |
| generic trace = corpus τ | TL₃ cell-module trace with y₃ = (d²−2)/d², y₂₁ = 1/d² reproduces A1's τ on all 341 words of length ≤ 4 | **exact check** |
| one-cup additivity (scheme W) | first order of the cup-weighted product: F(uv) = Z(u)F(v) + F(u)Z(v); hence the first-order response coefficient is t(F X)/t(1) for every lepton | **theorem** (Lean `TLW.F_append`, `cupWeighted_response_universal`) |
| C_W(V) = −1 | (αβ' + βα')τₑ = −1 under the braid relation, the inverse relation and d·τₑ = 1 | **theorem** (Lean `firstOrder_V_trace`, `cupCoeff_V`, `cupCoeff_V_corpus`); exact sympy agrees, corpus and generic |
| C_B values; ε² coefficients; T3 tables | §4–§5 | **exact computation** (not formalised) |
| "the one-cup term is the QED vertex correction" | — | **not supported** |

## 3. T1 in detail

The table below holds both at the corpus point and at generic n.

| X | ρ₃(e,X) | ρ₃(μ,X) | ρ₃(τ,X) |
|---|---|---|---|
| V, σ₀^{±}Vσ₀^{∓}, σ₁^{±}Vσ₁^{∓}, V⁻¹ | 1 | 1 | 1 |
| σ₀, σ₁ | q⁻¹ (unframed q; generic a) | same | same |

- The value depends only on X, so the photon class acts on Vac₃ through the abelianisation B₃ → ℤ:
  γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁V ↦ 1 + (φ₀+φ₁)a + φ₀₁.
- The magnetic and electric directions are separated by exponent sum alone, with no grading needed.
- Caveat (lepton-blindness), proved in Lean: the Vac₃ response cannot distinguish e from μ, because their exponent sums agree (3 = 3). Only τ differs, through a^{5} in its mass.
- So T1 holds, but Vac₃ is not where lepton physics lives. Concretely:
  - m(μ) − m₃(μ) is the entire muon/electron mass difference;
  - that difference sits in the cup ideal.

## 4. T2: the cup ideal (η)

**T2-B, the (2,1) block (J₃ sector) with weight κ.** At κ = 1 this reproduces A1 exactly (checked).
- C_B(e) = 0, since χ₍₂,₁₎(e) = χ₍₂,₁₎(eV) = 0.
- C_B(μ) = (q⁶−1)(q⁸−q⁶+q⁴−q²+1)/(q⁸(q⁴+1)): 0 at q = 1, 0.258 at q₀.
- C_B(τ) = (q⁶−1)(q¹²−q¹⁰+⋯+1)/(q¹²(q⁴+1)): 0 at q = 1.
- Generic n: the same with (a, b), including the factor (a² − b²)(a⁴+a²b²+b⁴) = a⁶ − b⁶.

This is the lead's suspicion, confirmed. The cup-ideal sector reproduces A1's non-universality and contains no constant term. A Schwinger coefficient cannot come from it for any λ.

**T2-W, weight ε on each cup term** (σᵢ^{±1} ↦ a^{±1} + ε b_± eᵢ).

| ℓ | ε¹ (C_W) | ε² | value at ε = 1 |
|---|---|---|---|
| e | −1 | (q⁶+4q⁴+3q²+2)/(q²(q²+1)²) → 5/2 at q=1 | 1 (= A1) |
| μ | −1 | (q⁸+q⁶+6q⁴+4q²+4)/(q²(q²+1)²) → 4 | 1.338 at q₀ (= A1) |
| τ_ℓ | −1 | (q⁸+q⁶+8q⁴+6q²+6)/(q²(q²+1)²) → 11/2 | 1.322 at q₀ |

- **Universality.** The first-order coefficient is −1 for every lepton. The reason is structural (Lean): first order is additive over letters, so it measures the vertex alone.
- **Physical analogy (not a claim).** The QED Schwinger term is also mass-independent at O(α).
- **Size.** −1 = b²/(a(a+bd)) under the braid relation, at every rank.
- **Controls.** For σ₀ and σ₁ the tree value is a and the first order is −ab²/(a²+b²). Both differ from V's.
- **Coefficient.** With w = αλ and λ = [2]/(8π): a_ℓ = −αλ = −α[2]/(8π) → −α/(4π) at q = 1. The criterion C(1) = 2 fails (C = −1).
- **Caveat 1: the deformation is not Ward-preserving.** σ_ε = a + εbe satisfies the braid relation only if (1−ε)(a² − εb²) = 0 (exact). So it holds at ε = 0 and ε = 1 and fails in between. Conjugation invariance (eV ~ e) is lost at intermediate ε, which is why first order is −1 even for the electron whose exact response is 1.
- **Caveat 2: the series sums back to A1.** At ε = 1 the series resums to A1 (ρ(e) = 1 exactly, ρ(μ) = 1.338). So reading ε as a small coupling αλ is an interpretation, not a derivation. It would change the braiding itself.
- **Lepton structure enters only at ε²,** with coefficients 5/2, 4, 11/2 at q = 1.

Variants not tried: weighting only the vertex's cups, or only the lepton's. These were not preregistered.

## 5. T3: linking-number-preserving vertices in the full H₃

Linking data (components, lk):

| word | components, lk |
|---|---|
| e | (2, 1) |
| eV | (2, 1) |
| μ | (2, 2) |
| μV | (2, 1) |
| τ | (2, 3) |
| τV | (2, 2) |

This confirms the G2 root cause.

**Class P** (pure braids with pairwise winding 0, so lk-preserving for every ℓ):

| X | e | μ | τ |
|---|---|---|---|
| [A₀₁,A₁₂] | 1 | ρ−1 = O((q−1)³) | O((q−1)³) |
| [A₀₁,A₀₂] | 1 | O((q−1)³) | O((q−1)³) |
| [A₁₂,A₀₂] | O((q−1)³) | O((q−1)³) | O((q−1)³) |
| [A₀₁,[A₀₁,A₁₂]] | O((q−1)³) | O((q−1)³) | O((q−1)³) |
| [A₁₂,A₀₁] | 1 | O((q−1)³) | O((q−1)³) |

So 0 of 5 pass for all three leptons. At q₀ the values of ρ lie between 0.95 and 1.05.

**Class K** (all 30 reduced words of length ≤ 6 with exp 0 that preserve the components and lk of e, μ and τ):
- ρ(e) = 1 for all 30.
- ρ(μ) = ρ(τ) = 1 for 20 of them.
- In the 20 failures, ρ − 1 vanishes to exactly third order at q = 1. I predicted O(h²) as an upper bound; the true order is cubic.

**Post hoc (not preregistered; `posthoc_t3.py`).** B₃ conjugacy is decided by (SL(2,ℤ) image, exponent sum), which is injective on B₃.
- **Which words pass.** The 20 class-K words with ρ ≡ 1 are exactly those for which ℓX is conjugate to ℓ for all three leptons; a conjugator was found every time. They pass for every trace, not because of a property of H₃.
- **lk preservation is necessary but not sufficient.** The 10 failures preserve lk and are not conjugate.
- **8 of the 20 are in the photon's magnetic B₃ class** (V ~ V⁻¹ in B₃). For the other 12, no conjugator of length ≤ 6 to V was found; that is a search bound, not a proof.
- **The shortest is X′ = σ₀⁻¹σ₁ = (σ₀σ₁)V(σ₀σ₁)⁻¹.**
  - For leptons of the form σ₀ᵏσ₁⁻¹: ℓX′ = σ₀ᵏσ₁⁻¹σ₀⁻¹σ₁ = σ₀^{k+1}σ₁⁻¹σ₀⁻¹, which is conjugate to ℓ.
  - So X′ is a representative of the magnetic class that preserves lk and gives ρ ≡ 1 for e, μ and τ in the full H₃. Every block agrees, so C_B = 0 as well.
- **Conjugates gVg⁻¹ with |g| ≤ 4** (48 distinct elements):
  - exactly one preserves lk for all three leptons, and it gives ρ ≡ 1 for all three;
  - 17 others preserve lk for some leptons, and only 4 of those give ρ = 1 for those leptons.
- **Choosing X′ is selection.** It is not proposed as the definition. Vac₃ gives the same tree answer with no choice, and that is the content of T1.

## 6. Lean

`VacuumMagneticVertex.lean`, namespace `QOU.StandardModel.VacuumMagneticVertex`.
- **Ring-first:** `[CommRing R]`, `[Ring A]`, `[Ring B]`. No ℝ, no division, no Matrix, no LinearMap or Module. Traces are `A →+ R`. Scalars enter through a central `ι : R →+* A`.
- **Contents:** `npos_append`, `nneg_append`, `TL.word_append`, `vac_word`, `vac_balanced`, `vac_response_eq`, `V_balanced`, `vac_electric`, `TLW.Z_append`, `TLW.F_append`, `Z_balanced`, `cupWeighted_response_universal`, `firstOrder_V_trace`, `cupCoeff_V`, `cupCoeff_V_corpus`.
- **Verification:** `cd /home/claude/qou && PATH=/root/.elan/bin:$PATH LEAN_VERIFY_NO_SORRY=1 bash scripts/lean-verify.sh <file>` gave **exit 0, sorry-free**. `lake` was not run.
- **Not formalised:**
  - the identification of the ring map f with the action on Vac₃ = V^{⊗3}/J₃ (it is a hypothesis: f kills e₀ and e₁);
  - the T2-B and T3 computations.

## 7. Preregistered predictions vs outcome

- P1 held, including the lepton-blindness and NV-b.
- P2-B held.
- P2-W held exactly, including the ε-factorisation of the braid relation and the resummation to A1.
- P3 held as a FAIL. Order of ρ − 1: I predicted O(h²), and it is exactly cubic.

Not predicted:
- m₃(μ) = m₃(e);
- ρ(e) = 1 for every class-K word;
- the existence of lk-preserving representatives of V's own class with ρ ≡ 1 (post hoc).

## 8. What this means (owner decisions)

1. **The vacuum quotient does force tree-level g = 2, class-invariantly.** It is the A1′ scalar case, now derived from (η) instead of chosen. Whether the corpus may say "g = 2 at tree level is the statement that the magnetic vertex is exponent-balanced and Vac₃ is the B₃-abelian character" is an owner call. It is honest only with the caveat that Vac₃ cannot tell e from μ.
2. **Any anomaly must live in (η).** The two natural one-cup expansions give:
   - (B): non-universal, and 0 at q = 1;
   - (W): universal −αλ, of the wrong sign and size.

   A Schwinger 1/2 is not produced. Rescaling λ to turn −1 into +2 would be a fit, and is not proposed.
3. **The photon representative question.** σ₀⁻¹σ₁, a conjugate of V, preserves every lepton's lk and gives ρ ≡ 1 exactly in H₃. If the owner wants a full-H₃ vertex rather than the Vac₃ statement, deriving why this representative is canonical (e.g. from the photon's φ-structure) is the open step. Picking it because it passes would be selection.
