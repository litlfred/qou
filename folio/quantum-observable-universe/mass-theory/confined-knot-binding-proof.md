**Proof.** The cancellation is a symmetry statement. The two one-dimensional channels of $H_3(R,q)$ carry equal Wedderburn weight, and a crossing whose constant term sits exactly halfway between the two eigenvalues of $\sigma$ evaluates to opposite numbers in them. The weighted sum of the extremal channels therefore vanishes, and only the standard channel is left.

*Equal weights.* The Wedderburn weight is $w_\lambda = d_q(\lambda)^2/[3]_q!$. The symmetric and alternating representations are one-dimensional, so $d_q((3)) = d_q((1,1,1)) = 1$ and $W_{\mathrm{sym}} = W_{\mathrm{alt}} = 1/[3]_q!$. This is where the choice of weights matters: for the Markov weights $y_\lambda$ at $z = q^3/(q^2+1)$ the two differ, since $y_{(1,1,1)} = 0 \neq y_{(3)}$. In general the two extremal channels at the crossing $(1, -h_{\mathrm{A}}/2)$ combine to $W_{\mathrm{sym}}\chi_{\mathrm{sym}} + W_{\mathrm{alt}}\chi_{\mathrm{alt}} = (W_{\mathrm{sym}} - W_{\mathrm{alt}})\,(q^2+1)/(2q)$, because $\chi_{\mathrm{alt}} = -\chi_{\mathrm{sym}} = -(q^2+1)/(2q)$ there. Where $(q^2+1)/(2q)$ is invertible this vanishes exactly when the weights are equal, so for the Markov weights the cancellation fails.

*Opposite channel values.* A crossing operator $X = c\,\sigma + d$ evaluates in the one-dimensional channels through the eigenvalues $q$ and $-q^{-1}$ of $\sigma$: $\chi_{\mathrm{sym}}(c,d) = cq + d$ and $\chi_{\mathrm{alt}}(c,d) = -cq^{-1} + d$. Their sum is $c(q - q^{-1}) + 2d = c\,h_{\mathrm{A}} + 2d$, which vanishes exactly when $d = -c\,h_{\mathrm{A}}/2$, that is, when $d$ is the midpoint of $-cq$ and $cq^{-1}$. The proton–neutron crossing $(c,d) = (1, -h_{\mathrm{A}}/2)$ is of this form, so

$$
  W_{\mathrm{sym}}\,\chi_{\mathrm{sym}} + W_{\mathrm{alt}}\,\chi_{\mathrm{alt}}
  = W_{\mathrm{sym}}\bigl(\chi_{\mathrm{sym}} + \chi_{\mathrm{alt}}\bigr) = 0 .
$$

*The standard channel.* In the decomposition the standard channel is read, as in the [transfer matrix](#def:transfer-matrix-operator), by the Markov-weighted value of the crossing element, $\chi_{\mathrm{std}}(c,d) = \mathrm{tr}_M(c\,\sigma + d) = c\,z + d$; this is not the ordinary character of $V_{(2,1)}$, which on $\sigma - h_{\mathrm{A}}/2$ is $(q - q^{-1}) - h_{\mathrm{A}} = 0$. For the $pn$ crossing it gives $\chi_{\mathrm{std}}(1, -h_{\mathrm{A}}/2) = z - h_{\mathrm{A}}/2$, and with the extremal channels cancelled,

$$
  \hat{V}_{\mathrm{pn}} = W_{\mathrm{std}}\Bigl(z - \frac{h_{\mathrm{A}}}{2}\Bigr). \qquad \square
$$
