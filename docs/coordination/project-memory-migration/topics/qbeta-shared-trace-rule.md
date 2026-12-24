---
name: qbeta-shared-trace-rule
description: 2026-12-04 joint test of y₃ (ε) and C9-Λ gaps: one shared positive trace on H₃ excluded; PR #11185, issue #11183
metadata:
  type: project
  modified: 2026-12-04T01:46:36.546Z
---
- Both Q_β gaps read one trace on H₃: τ(J)=y₃−y₁₁₁ (ε route), τ_e=q³y₃−q⁻³y₁₁₁ (electron anchor, χ₍₂,₁₎(σ₁σ₂σ₁)=0). So τ_e − q³τ(J) = (q³−q⁻³)y₁₁₁; positive trace ⇒ τ_e ≥ q³τ(J), equality = convention D.
- All four targets (R1/R2 × order-0/tower E₀) violate it: y₁₁₁ from −0.52 to −1.35. Each gap alone has a positive solution (y₃ 0.889 ε; 0.638 R1; 0.261 R2).
- h[2]/2 = sinh(2 ln q): ε route and R1 differ by sinh(x)/x = 1.0073 at one temperature.
- Missing rule therefore lies in energy scale, release form, or two functionals (two rules).
- Lean QOU/Confinement/QBetaSharedTraceRule.lean sorry-free; probe computations/qbeta/qbeta_shared_trace_rule_probe.py 8/8. Branch claude/project-thread-kg17q2. Beans not mounted that session, so qou-8t9i/qou-99qc not appended.
- See [[y3-markov-positivity-gap]], [[c9-lambda-scale]].
