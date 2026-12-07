**Proof.** The proposition makes two negative claims, and each follows from a
property of the invariant involved rather than from a computation. The volume
normalisation gives nothing on the meson because the Hopf link is not
hyperbolic. The Hecke characters give nothing absolute because they enter only
as ratios, and a ratio does not change when every mass is multiplied by the
same factor.

*Volume.* The baryon mass scale is normalised by
$\mathrm{Vol}(\mathcal{B}_3)/\hbar_q^2$, where $\mathrm{Vol}(\mathcal{B}_3) = 8G > 0$
is the hyperbolic volume of the Borromean complement ($G$ is Catalan's
constant). The meson's binding topology is the Hopf link $L_+$. Its complement
is $T^2 \times I$: each component is a core circle of one of the two solid
tori that make up $S^3$, so removing both leaves a thickened torus. This
manifold is Seifert fibred and carries no hyperbolic structure, so its
simplicial volume, and with it the hyperbolic volume in the sense used by the
normalisation, is $0$. The normalisation is therefore zero on the meson, and it
assigns no meson scale.

*Character ratios.* Adding crossings to the meson word changes the Hecke
character values $\chi^\lambda$ by factors that depend on $q$ alone. These
factors fix ratios such as $m_K/m_\pi$. If every meson mass is multiplied by a
common constant $c > 0$, every such ratio is unchanged, so no set of ratios can
determine $m_\pi$ itself.

The proposition does not claim that no invariant fixes $m_\pi$ from
$(m_\mathfrak{e}, q_0)$, and the proof does not show it. The volume statement
uses the standard fact that a Seifert-fibred complement has zero simplicial
volume; it is not formalised in Lean. $\square$
