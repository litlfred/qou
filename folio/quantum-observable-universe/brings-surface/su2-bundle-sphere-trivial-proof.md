The sphere is two discs glued along the equator. The bundle has a section over each disc. The two sections may disagree on the equator, and the disagreement is a loop in $G$. Such a loop bounds a disc, since $G$ is a sphere of dimension at least $2$, and this lets one section be corrected until the two agree.

*A section over each hemisphere.* Map a square onto the closed upper hemisphere: retract the plane radially onto the unit disc and lift the disc to the hemisphere. Cut the square into a grid of cells so small that each one lands where $\pi$ has a local section; this is possible because the square is compact. Now join the cells of a column one at a time. Along the common side of two neighbouring cells the two lifts differ by a continuous function $\gamma$ with values in $G$. Extend $\gamma$ to the second cell by making it constant in the direction across the side, and multiply the second lift by it. The two lifts then agree on the side and form one lift. Joining the columns in the same way gives a lift over the whole square. Restrict it to the unit disc, which maps homeomorphically onto the hemisphere. This is a section $s_+$ over the upper hemisphere. The same argument gives $s_-$ over the lower one.

*The equator.* Over the equator $s_+ = \kappa \cdot s_-$ for a continuous map $\kappa$ from the unit circle to $G$. By hypothesis $\kappa$ is a map from the circle to the unit sphere of a real vector space $F$ with $\dim F > 2$.

*The loop bounds a disc.* Extend $\kappa$ to a continuous map $\tilde\kappa$ of the whole plane into $F$. Its values need not be unit vectors, and it may vanish somewhere. Approximate it within $1/8$ by a smooth map $f$. The plane has dimension $2 < \dim F$, so the image of $f$ contains no ball, and some vector $c$ with $|c| < 1/8$ is not a value of $f$. Then $h = f - c$ never vanishes, and it is within $1/4$ of $\tilde\kappa$. To recover $\kappa$ on the circle, set

$$
  k = h + \min\bigl(1, \tfrac43 |h|\bigr)\,(\tilde\kappa - h).
$$

The added term is shorter than $h$, so $k$ never vanishes. On the circle $|\tilde\kappa| = 1$, so $|h| > \tfrac34$, the minimum is $1$, and $k = \tilde\kappa = \kappa$. Hence $k/|k|$ is a continuous map of the plane into the unit sphere, that is into $G$, and it extends $\kappa$.

*Gluing.* Multiply $s_-$ by this extension, read on the lower hemisphere through its projection to the disc. The new section over the lower hemisphere agrees with $s_+$ on the equator, so the two together are a continuous section $s$ over the sphere.

*Trivialisation.* The map $(x, g) \mapsto g \cdot s(x)$ is continuous. Its inverse sends $p$ to $\pi(p)$ and the group element carrying $s(\pi(p))$ to $p$. That element is unique because the action is free, and it depends continuously on $p$ by the definition of a principal bundle.

*The smooth case.* Let $\pi : P \to M$ be of class $C^n$. It is a principal bundle in the topological sense: near a pair $(p, p')$ of points of one fibre, the element carrying $p$ to $p'$ is $\kappa(p')\,\kappa(p)^{-1}$, which is continuous. By the first part it has a continuous global section. By [the smoothing proposition](#prop:principal-bundle-smooth-section) it then has a $C^n$ section, which gives the $C^n$ trivialisation.

*The group $\mathrm{SU}(2)$.* Let $u \in \mathrm{SU}(2)$ have first row $(a, b)$. The relations $u u^\dagger = 1$ and $\det u = 1$ give $|a|^2 + |b|^2 = 1$ and force the second row to be $(-\bar b, \bar a)$. Conversely, every unit vector $(a, b)$ is the first row of such a matrix. So the first row is a homeomorphism from $\mathrm{SU}(2)$ to the unit sphere of $\mathbb{C}^2$, and $\mathrm{SU}(2)$ takes its smooth structure from that sphere. In these coordinates the product is
$$
(a, b)\,(a', b') = (a a' - b\,\overline{b'},\; a b' + b\,\overline{a'}),
$$
and the inverse of $(a, b)$ is $(\bar a, -b)$. Both are restrictions of real polynomial maps, so they are smooth, and $\mathrm{SU}(2)$ is a Lie group. The real dimension of $\mathbb{C}^2$ is $4 > 2$. $\square$
