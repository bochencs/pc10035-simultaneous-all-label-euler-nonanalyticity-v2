# Arbitrary wall traces and perturbations of one sign

This note removes the constant wall value restriction on generic continuous data in the [vessel argument](VESSELS.md). It also gives one-sign compactly supported examples. It changes only the old-source chart of the [finite-stage proof](PROOF.md).

Let $\Omega$ be a bounded connected planar vessel with real analytic boundary, and prescribe arbitrary circulations on its inner walls. Use the same conventions for $X_f$ and $P_n$ as in the two notes.

**Theorem.**

1. Fix any countable set $\mathcal T\subset\mathbb R$ and any positive sequence $b_n=o(n)$. In the full space $C(\overline\Omega;\mathbb R)$ with the uniform norm, the following property holds on a dense $G_\delta$. For **every** label $x\in\overline\Omega$ and every $t\in\mathcal T$,
$$
       \limsup_{n\to\infty}
       \frac{|\partial_t^n X_f(t,x)/n!|^{1/n}}{b_n}=\infty .            \tag{1}
$$
The same assertion holds in the relative uniform topology on the closed cone of nonnegative curls. With all rational times and $b_n=n/\log(n+1)$ every particle path fails every Gevrey order below two on every open interval.
2. Prescribe a ball $B$ compactly contained in $\Omega$ and a constant $c$. A bounded perturbation $g$ supported in $B$ may be chosen **nonnegative** with
$$
       \inf_{x\in\overline\Omega}\limsup_n
                   |P_n(c+g;x)|^{1/n}/n>0 .                          \tag{2}
$$
One may instead prescribe the nonpositive sign. The sup norm of $g$ may be taken arbitrarily small. The positive constant in (2) can depend on this choice.

## 1. An old field with sources meeting the wall

Take the old curl to be $c'+f_0$, with $c'$ constant and $f_0$ smooth on the **closed** vessel, vanishing on a ball about the perturbation center $p$. We no longer suppose $f_0$ compactly supported in the interior. Use the fixed field of curl $c'$ and the prescribed circulations as in the vessel argument. Each other source contribution is reconstructed with zero inner circulations.

Take a smaller closed ball centered at $p$ inside the zero region and remove it to form the old chart $U$. We use $H^6(U)$ for the map $X$ of the old labels, near the identity. Let
$$
                  Y=I+\mathcal E(X-I)
$$
where $\mathcal E$ is a bounded linear extension from $H^6(U)$ to $H^6(\Omega)$. Only the old field uses $Y$ in the removed ball. The motions of the new sources in that ball remain separate variables. We show that the velocity of the old excess at its current labels is a bounded analytic function of $X$ near identity in this Sobolev space. This avoids using a separated analytic wall kernel at coincident source and observer points on the wall.

### A linear reconstruction with analytic coefficients

Fix a real analytic signed distance $\rho$ in a collar of the walls, positive outside. Such a collar follows from the analytic inverse function theorem for the normal coordinates and compactness of the disjoint curves. For a two-component unknown $P$ and scalar $q$ put
$$
 A=DP(DY)^{-1},\qquad
 \mathcal L_Y(P,q)=
 \left(
      \operatorname{tr} A+q,\ 
      A_{21}-A_{12},\
      \nabla\rho(Y)\cdot P\big|_{\partial\Omega},\
      \left(\int_{\Gamma_i}P\cdot dY\right)_{i=1}^h
 \right).
$$
Here $h$ is the number of inner walls $\Gamma_i$ with fixed orientations. The operator maps $H^6(\Omega;\mathbb C^2)\times\mathbb C$ into
$$
          H^5(\Omega)^2\times H^{11/2}(\partial\Omega)
                       \times\mathbb C^h
$$
over the complex field. It depends analytically in operator norm on $Y$ near identity. Indeed inversion of the derivative matrix is analytic in the $H^5$ algebra. For the boundary term the signed-distance derivatives have a common radius of analyticity on a smaller compact collar. Their Taylor series in the displacement converge in the trace algebra by the product estimate and uniform Cauchy bounds also on any fixed finite number of derivatives in the base point. The last terms are bilinear on the traces, using one tangential derivative.

At $Y=I$ this is a bounded isomorphism. For given divergence datum $d$ and normal datum $g$ the divergence theorem uniquely fixes $q=(\int_\Omega d-\int_{\partial\Omega}g)/|\Omega|$. The Neumann potential with Laplacian $d-q$ and normal derivative $g$ accounts for the divergence and normal component. The rotated gradient of a Dirichlet potential with the given curl as Laplacian then accounts for the curl. The remaining periods are supplied by the rotated gradients of the harmonic measures, whose period matrix is invertible by the energy identity. For uniqueness, a remaining curl-free field with zero periods is a gradient, and zero divergence and normal component make its potential constant. The bounded inverse follows from the ordinary elliptic estimates through order seven or the bounded inverse theorem.

Thus $\mathcal L_Y$ remains invertible near identity with analytic inverse by the Neumann series for operators. Solve
$$
                  \mathcal L_Y(P,q)=(0,f_0/\det DY,0,0).             \tag{3}
$$
The map $X\mapsto P|_U$ has the claimed bounded analyticity on a sufficiently small neighborhood. In particular its local Lipschitz and fixed finite derivative bounds are independent of all new inner layers.


### Agreement with real Euler motion

If $Y$ is a real near-identity diffeomorphism onto the vessel, (3) gives exactly the velocity of the pushed-forward signed measure $Y_\#(f_0\,dx)$ evaluated at $Y$. Indeed $A$ is the derivative of $P\circ Y^{-1}$ pulled back by $Y$, and $q=0$ by divergence and zero normal flux in physical space. The second equation gives the correct curl density after the change of variables. The last terms impose zero normal trace and zero periods. Since $f_0=0$ on the removed ball, this measure uses only the actual label map $X$ and is independent of the extension chosen there. It need not be the case that the arbitrary extension preserves area.

For clarity this agreement can be used in the real germ of the ODE without imposing a non-open constraint on the complex maps. On an old boundary label the contribution from (3) has zero dot product with $\nabla\rho(X)$ even for a real extended map not yet known to preserve the wall. All other contributions there are smooth spatial evaluations near the wall and tangent on the wall for real source positions. Their normal components are bounded by a constant times $|\rho(X)|$ in a collar. Gronwall gives $\rho(X)=0$ on each boundary for small real times. A near-identity $C^1$ map with this property is a diffeomorphism of the vessel. For instance extend the small displacement once more to the plane with compact support and derivative norm below one. The resulting diffeomorphism maps each wall onto itself and preserves the interior component. This proves that the real-germ equations use precisely the old velocity. The transported old labels and new source motions therefore have the same identification with Euler as in the disk proof.

At inner evaluation points close to $p$ use the separated kernel integral of the source $f_0(y)\,dy$ at $X(y)$. This has uniform spatial analytic neighborhoods for the required compact sets even when the source reaches the wall. Indeed symmetry of the Dirichlet Green function and the analytic reflection in §1 of the vessel note apply with the interior point as pole and the wall as the evaluation chart, followed by differentiation in the pole. The circulation correction is analytic in the wall collar as well. At real near-identity maps preserving the walls these two ways of evaluating the old velocity agree with the same physical field. They need not be identified off that real locus.


### Use in the estimates

The local old equation, multiplied by its rescaled time factor, now has the needed analytic $H^6$ bound by (3). Every old evaluation near the inner group uses the preceding separated integral. Its spatial derivatives and their variations in $X$ have the same uniform estimates as before. Every new source near the center still has the previous direct and regular kernel decomposition at the entire old chart. Thus neither the affine comparison on the layers nor the moment argument changes. In particular the old-chart part of the transfer has the same bound on the scale of the fourth power of the last radius. The nonvanishing test uses only the response to sources strictly inside the small ball. The required approximation of finite jets applies on the whole closed vessel by §1 of the vessel note. This proves the same finite stage as there whenever the old curl is **constant near the selected center**, with no restriction on its wall values.

## 2. Density and sign

For (1) first work at time zero. Given any continuous curl and any accuracy, approximate uniformly by a smooth curl constant on some small interior ball. To do so, take a smooth approximation and interpolate with its value at the ball center by a smooth cutoff there. For the nonnegative cone first add a sufficiently small positive constant and keep a strictly positive margin in these approximations. Use the finite observation cover of §2 of the vessel note with centers in this ball. Disjoint small neighborhoods of the centers allow one finite sweep of the finite stages, with perturbation sizes below the desired accuracy and, in the cone case, below the positive margin. The orders can be chosen arbitrarily large because $b_n=o(n)$. After each step later changes can be confined to sufficiently small area to preserve the earlier finitely many strict tests. This proves density of the requirement that each closure label beat $M b_n$ at some $n\ge N$, for any fixed positive integers $M,N$. Openness follows by compactness of the label space and uniform continuity of the fixed jets in the data at each fixed datum. Intersection over $M,N$ proves the zero-time assertion.

The Euler time map of the curl at fixed circulations is a homeomorphism on the whole continuous space. Indeed under uniform approximation of the initial curls the velocity and particle maps converge uniformly on bounded time intervals by the compactness and uniqueness argument in §1 of the two earlier notes. The inverse spatial maps converge uniformly at each time by compactness and the homeomorphism property. Transport of the initial curl gives continuity of the time map, whose inverse is evolution backward in time. Both preserve the nonnegative cone. Thus inverse images of the countably many zero-time conditions again give dense open sets. Upon restarting at a given time, the label there is the transported particle position. Since every position is covered, (1) follows.


For (2) choose a smooth $0\le\psi\le1$ compactly supported in $B$ and equal to one on a smaller ball. Start with $c+\delta\psi$, $\delta>0$. For the old equations use $c'=c+\delta$ and $f_0=\delta(\psi-1)$. Use the finite observation cover with all centers in the smaller ball and confine the new supports to that ball. Apply the finite stages cyclically with a fixed amplitude small enough that each added curl has sup norm at most $\delta/2$. All added supports are disjoint throughout the construction, as in §4 of the vessel proof. The old excess over $c'$ continues to vanish in a neighborhood of every center at every finite step. The same finite-jet preservation and limiting argument gives (2) with a common positive constant. The total perturbation above $c$ takes values in $[0,3\delta/2]$ and is supported in $B$. Replacing the starting increment by $-\delta\psi$ gives the other sign.

Exactly the same old-chart replacement applies to a smooth-layer finite stage using time scale $u=\varepsilon F t$ instead of $u=m\varepsilon t$. The old operator then carries the multiplier $(\varepsilon F)^{-1}$ and the inner estimates and first-moment argument use the same separated bounds. If the individual perturbations have modulus bounded by $C\varepsilon\omega$ for a subadditive modulus, the one-sign assembly retains that modulus up to a fixed constant. At most two distinct summands can change in a difference. The fixed smooth plateau has finite modulus norm too, because subadditivity and positivity give $\omega(r)\ge c_\omega r$ on any bounded interval. Choosing $\delta$ small first and then $\varepsilon$ sufficiently small controls the norm and the sign simultaneously.
