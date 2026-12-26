# Can the muon's volume rule be derived from the lepton classes? (2026-12-26)

The rule is m_μ/m_e = Vol(4₁)/ħ², with ħ = 1 − 1/q. This note asks which steps from the lepton words to the rule are proved, and what the same steps give for the
tau. Nothing is fitted and no term is added.

**Answer. The rule does not follow from the lepton classes. The named choice N5 gives a lepton as a conjugacy class of braids, but the connector μe⁻¹ needs one word for
each lepton. Two words of the electron itself already have the muon's connector. A connector rule that depends on classes only sees the exponent sum, and then the muon and the
electron get the same value.** The rule therefore contains a choice of words that was not on the earlier lists of assumptions.

Lean: `QOU/MassTheory/LeptonRuleOnClasses.lean`, sorry-free.

## The steps

| Step | Status |
|---|---|
| lepton = conjugacy class (N5) | named choice |
| **class → one word for each lepton, so that μe⁻¹ is defined** | **a choice; the result depends on it (this note)** |
| μe⁻¹ is conjugate to V = σ₀σ₁⁻¹ for the chosen words | proved (`g_conj_V`) |
| V maps to the cat map, whose bundle has volume Vol(4₁) | shapes proved, two facts cited |
| mass proportional to the volume | assumed (`2026-12-26-muon-law-summary.md`) |
| factor 1/ħ² | proved for a freely dressed singlet; that the dressing is free is assumed |
| unit = m_e | assumed, same note |

## The new point

**Two words of the electron.** The words e = σ₀σ₁σ₀ and σ₀eσ₀⁻¹ are the same class. Their connector is

  (σ₀ e σ₀⁻¹) e⁻¹ = V   (`electron_reframed`),

which is the braid whose bundle gives the muon its volume. So V does not mark the step from electron to muon.

**Two words of the muon.** For the word μ = σ₀⁴σ₁⁻¹ the connector is conjugate to V, with a hyperbolic monodromy of trace 3. For σ₀μσ₀⁻¹, the same class, it is

  (σ₀ μ σ₀⁻¹) e⁻¹ = σ₀⁶ e⁻²   (`muon_reframed`),

a power of one generator times the inverse full twist. The full twist maps to −1, so the monodromy is −R⁶, of trace −2 (by hand). It is parabolic, and its bundle has no hyperbolic
volume. The tau behaves the same way: trace 5 for σ₀⁶σ₁⁻¹, and σ₀⁸e⁻² for its conjugate (`tau_reframed`; `reframed_connector` for every power).

**Everything a class rule can see.** Let f be any quantity that conjugate braids share, and suppose f(x e⁻¹) depends only on the class of x. Then f depends only on the exponent sum
(`class_rule_expSum`). Conversely every function of the exponent sum works (`expSum_class_rule`).

*Why.* Replace x by σ₀xσ₀⁻¹. The connector changes by a factor σ₀eσ₀⁻¹e⁻¹ = V = σ₀σ₁⁻¹, and f must not notice. Since f is also unchanged by conjugation, it does not notice V in any
position, so it cannot tell σ₁ from σ₀. A braid with its two generators identified is just its exponent sum.

The connectors of the electron and the muon both have exponent sum 0, so such a rule gives them the same value (`class_rule_muon_eq_electron`). The volume separates V from the trivial
braid, so it is not a class rule (`not_onClasses_of_ne`).

## What would repair it

The volume is well defined for a *pair* of words up to conjugating both by the same braid. So the rule needs a common frame for the two leptons.

One rule picks the paper's words without looking at a mass: **take the shortest connector between the two classes.** (Written argument, not Lean.)

- Electron: the empty word.
- Muon: the exponent sum is 0. The empty word would make the muon the electron, so the length is at least 2. The cyclic words with one letter of each sign that do not cancel are V and
  σ₁σ₀⁻¹ = V⁻¹, which are conjugate. The result is V.
- Tau: the exponent sum is 2. Two positive letters give a word x·e conjugate to σ₀⁴σ₁, of linking number 2, or a conjugate of it, so length 2 fails. In length 4 the only words that do not
  cancel are σ₀³σ₁⁻¹ and its image under the half twist. The result is σ₀³σ₁⁻¹.

This is a further choice, not a derivation. It is also of the kind litlfred ruled out on 2026-12-13 for other quantities: "should not depend on using shortest weught words... means computing
in wrong place" (`2026-12-13-n26-conjugacy-class-restatement.md`). It is recorded and not adopted.

## The tau

With the paper's words, or equally with the shortest connector, the tau connector is σ₀³σ₁⁻¹. The same steps then give m_τ/m_μ = Vol(R³L)/Vol(RL) = 2.98912/2.02988 = 1.473, for every q
(volumes from the SnapPy census, recorded on 2026-12-15). Without a choice of words the same steps give no value.

## Comparison with measurement, kept apart from the above

The steps give m_τ/m_μ = 1.473; the measured ratio is 16.82. No choice of q changes this. This failure was found before (`2026-12-15-tau-connector-bound.md`,
`2026-12-26-muon-versus-tau.md`) and is not new here.

## What follows

- The volume rule stays a premise with a good number behind it. Its list of assumptions gains one: a common frame for the electron word and the muon word.
- A derivation has to say what fixes that frame, or replace the connector by a quantity of the class or the link.
- The Koide premise for the tau is untouched. This route does not give it.

## Literature and corpus

- The abelianisation of B₃ is ℤ, given by the exponent sum: J. Birman, *Braids, Links, and Mapping Class Groups* (1974).
- Trace of the monodromy and hyperbolicity of a punctured-torus bundle: Thurston; Guéritaud and Futer (2006), as cited in `rem:vol41-from-connector`.
- Corpus: `tau-candidates-braid-closure-figure.md` already says that the connector of one tau word is parabolic and that the connector depends on the word. That the same holds for the muon
  and the electron, and the general statement, were not found in the corpus.
