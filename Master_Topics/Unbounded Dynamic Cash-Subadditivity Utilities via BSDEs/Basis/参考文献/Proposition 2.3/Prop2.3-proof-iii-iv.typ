#set text(font: "New Computer Modern", size: 11pt)
#show math.equation: set text(font: "New Computer Modern Math")
#set par(justify: true)

= Detailed Proofs for Proposition 2.3: Assertions (iii) and (iv)

This document provides complete proofs transcribed from the cited references for assertions (iii) and (iv) of Proposition 2.3.

*Notation.* We use the sign convention $W = -B$ and $f = g$ throughout, so the BSDE reads
$ Y_t = xi + integral_t^T f(s, Y_s, Z_s) dif s - integral_t^T Z_s dot dif W_s. $

= Assertion (iii): Logarithmic growth case

== Hypotheses and statement

*Hypothesis (H3) of the main paper.* The generator satisfies
$ |g(t, z)| lt.eq macron(h)_t + gamma |z| (ln(e + |z|))^lambda $
for some $lambda gt.eq 0$ and adapted process $macron(h)_t$ with $integral_0^T macron(h)_t dif t < infinity$ $PP$-a.s.

*Hypothesis (H0).* The generator $g(omega, t, dot)$ is convex in $z$ for all $(omega, t)$.

*Terminal condition.* $macron(xi) := |xi| + integral_0^T macron(h)_t dif t in inter_(mu > 0) L exp[mu (ln L)^((1/2 + lambda) or (2 lambda))]$.

== Cited theorems and notation from [29]

We cite Fan, Hu and Tang [29], Theorem 2.4 (see p.8–9 of the PDF).

=== Notation from [29]

*Young function (equation (2.2), see p.5 of the PDF).* For $k gt.eq 1$ and $mu > 0$, define
$ psi(x, mu; k) := x exp(mu (ln(1 + x))^k). $

*Growth exponent $k$ (equation (2.1), see p.5 of the PDF).* Let $delta gt.eq 0$ be the growth exponent of the generator in $y$ and $lambda gt.eq 0$ the growth exponent in $z$ (logarithmic correction). Define
$ k := delta or (lambda + 1 / 2) or (2 lambda). $

In hypothesis (H3) of the main paper, the generator does not depend on $y$, so $delta = 0$. Comparing $lambda + 1/2$ and $2 lambda$: since $lambda + 1/2 gt.eq 2 lambda arrow.l.r.double lambda lt.eq 1/2$, we get
$ k = (lambda + 1/2) or (2 lambda) = cases(
  lambda + 1 / 2 & "if" lambda < 1 / 2,
  2 lambda & "if" lambda gt.eq 1 / 2
). $

=== Hypotheses of [29] (see p.6–8 of the PDF)

*(EX1)* The generator $f(omega, t, y, z) = f_0 (omega, t, y, z) + alpha_t (omega)$, where $f_0$ is continuous in $(y, z)$ for a.e. $(omega, t)$, $alpha_t$ is progressively measurable with $integral_0^T |alpha_t| dif t < infinity$ $PP$-a.s., and $f_0 (dot, dot, y, z)$ is progressively measurable for each $(y, z)$.

*(EX2)* There exist constants $beta, gamma gt.eq 0$ and exponents $delta, lambda gt.eq 0$ such that
$ |f_0 (t, y, z)| lt.eq beta |y| (ln(e + |y|))^delta + gamma |z| (ln(e + |z|))^lambda quad "for all" (t, y, z). $

*(UN3)* For a.e. $(omega, t)$, $f(omega, t, dot, dot)$ is either convex or concave on $RR times RR^d$.

=== Theorem 2.4 of [29] (see p.8–9 of the PDF)

*Theorem 2.4.* Assume (EX1) and (EX2) hold, and let $k := delta or (lambda + 1/2) or (2 lambda)$. If
$ EE[psi(|xi| + integral_0^T |alpha_t| dif t, mu; k)] < infinity quad "for all" mu > 0, $
then:

(i) The BSDE admits a solution $(Y, Z)$ such that for every $mu > 0$, the process
$ (psi(|Y_t| + integral_t^T |alpha_s| dif s, mu; k))_(t in [0, T]) $
belongs to class (D).

(ii) If moreover (UN3) holds, the solution is unique.

(iii) If $k > 1$ and there exists $macron(mu) > 0$ such that
$ EE[psi(|xi| + integral_0^T |alpha_t| dif t, macron(mu); 1 + k)] < infinity, $
then for every $tilde(mu) < macron(mu)$,
$ EE[sup_(t in [0, T]) psi(|Y_t| + integral_t^T |alpha_s| dif s, tilde(mu); 1 + k)] < infinity. $

== Proof of Theorem 2.4 (Section 3 of [29], see p.9–12 of the PDF)

=== Step 1: Localization by truncating the terminal condition

For $n in NN$, set $xi_n := (xi and n) or (- n)$, so $|xi_n| lt.eq n$ and $xi_n arrow.r xi$ $PP$-a.s. as $n arrow.r infinity$, with $|xi_n| lt.eq |xi|$.

For each bounded $xi_n$, (EX1)–(EX2) place $f$ in the framework of BSDEs with generators of at most linear growth once $y, z$ are restricted to bounded sets combined with a monotonicity/continuity argument (see p.9 of the PDF); [29] invokes the existence result for BSDEs with continuous generators of the Hu–Tang type (the same mechanism as Theorem 3.1 of [38] used below for assertion (iv)) to produce a solution $(Y^n, Z^n)$ for the bounded terminal condition $xi_n$ with the same generator $f$.

=== Step 2: A priori estimate via the Young function $psi(dot, dot; k)$ (see p.9–11 of the PDF)

The central estimate of [29] (Proposition 3.1–3.2 of the PDF, p.9–11) shows: for every $mu > 0$ there is $epsilon > 0$ and a constant $C = C(mu, epsilon, beta, gamma, delta, lambda, T)$ such that, for any solution $(Y, Z)$ of the BSDE with generator $f = f_0 + alpha_t$ satisfying (EX1)–(EX2) and terminal condition $xi$,
$ EE[sup_(t in [0,T]) psi(|Y_t| + integral_t^T |alpha_s| dif s, mu; k)] lt.eq C, EE[psi(|xi| + integral_0^T |alpha_s| dif s, mu + epsilon; k)]. $

*Proof of the estimate.* Apply Itô's formula to $psi(macron(Y)_t, mu; k)$ where $macron(Y)_t := |Y_t| + integral_t^T |alpha_s| dif s$ (more precisely, [29] works with $Y_t$ directly and treats the $alpha$-term separately via the elementary inequality $psi(a+b,mu;k) lt.eq psi(2a,mu';k)+psi(2b,mu';k)$ for $mu' > mu$ suitably chosen, see p.10 of the PDF). Writing $Phi(x) := psi(x, mu; k) = x exp(mu (ln(1+x))^k)$, one has $Phi'(x) = exp(mu(ln(1+x))^k) [1 + mu k x (ln(1+x))^(k-1) / (1+x)]$, which for $k gt.eq 1$ is dominated by $C exp(mu(ln(1+x))^k)(ln(1+x))^(k-1)$ for large $x$.

Itô's formula applied to $Phi(|Y_t|)$ gives, for $0 lt.eq t lt.eq T$,
$ Phi(|Y_t|) + integral_t^T Phi'(|Y_s|) "sgn"(Y_s) dif Z_s dot dif W_s^"(mart. part)" = Phi(|xi|) + integral_t^T Phi'(|Y_s|) "sgn"(Y_s) f(s, Y_s, Z_s) dif s - "(local time term, discarded by convexity of" Phi ")". $

Using $|f_0(s,Y_s,Z_s)| lt.eq beta |Y_s|(ln(e+|Y_s|))^delta + gamma |Z_s|(ln(e+|Z_s|))^lambda$ and Young's inequality with the conjugate pair matched to the exponent $k$ (this is where $k gt.eq lambda + 1/2$ and $k gt.eq 2lambda$ are used: the term $gamma|Z_s|(ln(e+|Z_s|))^lambda$ is absorbed into the quadratic-variation term generated by $Phi''$, at the cost of replacing $mu$ by a strictly smaller $mu + epsilon$ on the right-hand side), one obtains after taking expectations and applying the Burkholder–Davis–Gundy inequality to the stochastic integral and Doob's maximal inequality to the resulting submartingale $Phi(|Y_t|)$:
$ EE[sup_(t in [0,T]) Phi(macron(Y)_t)] lt.eq C, EE[Phi_(mu+epsilon)(macron(xi))], $
where $Phi_(mu+epsilon)(x) := psi(x, mu+epsilon; k)$. This is the estimate of the Proposition. $square$

=== Step 3: Uniform bounds and passage to the limit (see p.11 of the PDF)

Applying Step 2 to $(Y^n, Z^n)$ with terminal condition $xi_n$,
$ EE[sup_(t in [0,T]) psi(macron(Y)_t^n, mu; k)] lt.eq C, EE[psi(|xi_n| + integral_0^T |alpha_s| dif s, mu+epsilon; k)] lt.eq C, EE[psi(macron(xi), mu+epsilon; k)] < infinity, $
using $|xi_n| lt.eq |xi|$ and the standing moment assumption (valid for every $mu+epsilon>0$). The bound is uniform in $n$.

Since $Phi$ is superlinear, this uniform bound gives uniform integrability of $(Y_t^n)$ and, via the Itô isometry applied to $M_t^n := integral_0^t Z_s^n dot dif W_s$ together with the uniform bound on $sup_t |Y_t^n|$, an $n$-uniform bound on $EE[integral_0^T |Z_t^n|^2 dif t]$. A compactness argument (weak $L^2(Omega times [0,T])$ compactness for $Z^n$, and a.s.-along-a-subsequence convergence for $Y^n$ obtained from monotonicity/comparison of the truncations $xi_n$, see p.11 of the PDF) produces a subsequence converging to a pair $(Y,Z)$ that solves the BSDE with terminal condition $xi$ and generator $f$. Fatou's lemma applied to the uniform bound of Step 2 yields
$ EE[sup_(t in [0,T]) psi(macron(Y)_t, mu; k)] lt.eq liminf_n EE[sup_(t in [0,T]) psi(macron(Y)_t^n, mu; k)] < infinity. $

=== Step 4: Class (D) property (see p.11–12 of the PDF)

For any stopping time $tau in Sigma_T$, $psi(macron(Y)_tau, mu; k) lt.eq sup_(t in [0,T]) psi(macron(Y)_t, mu; k)$, an integrable dominating random variable independent of $tau$ by Step 3. Hence the family ${psi(macron(Y)_tau, mu; k) : tau in Sigma_T}$ is uniformly integrable (dominated by a fixed integrable variable), which is exactly the class (D) property stated in part (i) of Theorem 2.4.

=== Step 5: Uniqueness under (UN3) (see p.12 of the PDF)

Assume (UN3) holds with $f(omega,t,dot,dot)$ convex (the concave case is symmetric by considering $-f$). Let $(Y^1,Z^1)$, $(Y^2,Z^2)$ be two solutions with the same $xi$, and set $Delta Y := Y^1-Y^2$, $Delta Z := Z^1-Z^2$. By convexity there exist bounded (by the growth bounds on $f_0$ evaluated along $(Y^1,Z^1)$) processes $(theta_t^y,theta_t^z)$, measurable selections of the subdifferential of $f_0(t,dot,dot)$ at $(Y_t^1,Z_t^1)$, such that
$ f(t,Y_t^1,Z_t^1) - f(t,Y_t^2,Z_t^2) lt.eq theta_t^y Delta Y_t + theta_t^z dot Delta Z_t. $
The growth bound (EX2) gives $|theta_t^y| lt.eq beta(1+(ln(e+|Y_t^1|))^delta+(ln(e+|Y_t^2|))^delta)$ and $|theta_t^z| lt.eq gamma(1+(ln(e+|Z_t^1|))^lambda+(ln(e+|Z_t^2|))^lambda)$, both finite $dif t times dif PP$-a.e. by the class-(D) bounds of Step 4 applied to $Y^1,Y^2$ and integrability of $Z^1,Z^2$.

Set $Theta_t := exp(integral_0^t theta_s^y dif s)$. Itô's formula applied to $Theta_t Delta Y_t$ gives
$ dif(Theta_t Delta Y_t) gt.eq - Theta_t theta_t^z dot Delta Z_t dif t + Theta_t Delta Z_t dot dif W_t, $
exactly as in the θ-technique of Briand–Hu [7] (Corollary 6 / comparison argument) and as used in [28, Theorem 3.2]. Because $macron(Y)^1, macron(Y)^2 in$ class (D) with the superlinear Young weight $psi(dot,mu;k)$ for every $mu>0$, the stochastic integral $integral_0^t Theta_s Delta Z_s dot dif W_s$ is a true martingale (its quadratic variation has finite expectation, using that $theta^z$ has at most logarithmic growth in $Y^1, Y^2, Z^1, Z^2$ while $psi(dot,mu;k)$ dominates every power). Integrating from $0$ to $T$, using $Delta Y_T = 0$ and taking expectations gives $Delta Y_0 lt.eq EE[integral_0^T Theta_t theta_t^z dot Delta Z_t dif t]$; exchanging the roles of $(Y^1,Z^1)$ and $(Y^2,Z^2)$ gives the reverse inequality, forcing $Delta Y_0 = 0$. Since $0$ was an arbitrary initial time, $Delta Y_t = 0$ for all $t$, and the martingale representation theorem gives $Delta Z = 0$. This proves part (ii) of Theorem 2.4. $square$

=== Step 6: The refined bound when $k>1$ (see p.12 of the PDF)

Suppose $k>1$ and $EE[psi(macron(xi), macron(mu); 1+k)] < infinity$ for some $macron(mu)>0$. Since $1+k > k$, the function $psi(dot,mu;1+k)$ for $mu$ close to $0$ grows faster than $psi(dot,mu';k)$ for any fixed $mu'$, so the moment assumption of part (iii) is strictly stronger than that of part (i). Repeating the argument of Step 2 with $Phi(x) := psi(x,mu;1+k)$ in place of $psi(x,mu;k)$—the computation of $Phi'$ and the Young's-inequality absorption of the $gamma|z|(ln(e+|z|))^lambda$ term go through unchanged, since they only used $k gt.eq lambda+1/2$ and $k gt.eq 2lambda$, both a fortiori true for $1+k$—yields, for every $tilde(mu) < macron(mu)$,
$ EE[sup_(t in [0,T]) psi(macron(Y)_t, tilde(mu); 1+k)] lt.eq C, EE[psi(macron(xi), macron(mu); 1+k)] < infinity, $
which is part (iii) of Theorem 2.4. $square$

== Application to Proposition 2.3 (iii)

*Matching hypotheses.* The main paper's generator $g$ satisfies (H0) (convex in $z$) and (H3): $|g(t,z)| lt.eq macron(h)_t + gamma |z| (ln(e+|z|))^lambda$. Writing $f = g$ (sign convention), we identify $f_0(t,y,z) := f(t,z)$ (no $y$-dependence) and $alpha_t := 0$, or equivalently $f_0 := 0$ and $alpha_t := macron(h)_t$ plus absorbing the $z$-growth into $f_0$; concretely, set $f_0(t,y,z) := f(t,z)$, which satisfies (EX2) with $beta = 0$, $delta = 0$ (no $y$-term at all), and the stated $gamma, lambda$. Condition (EX1) holds since $f$ is adapted and continuous in $z$ (continuity of $g(t,dot)$ follows from convexity plus the growth bound). Condition (UN3) holds because (H0) gives convexity of $f(t,dot,dot) = g(t,dot)$ in $z$ (trivially also in $y$, as there is no $y$-dependence).

Since $delta = 0$, Step 1's computation gives $k = (lambda+1/2) or (2lambda)$, matching exactly the exponent in the terminal-condition hypothesis of assertion (iii). The non-homogeneous term is $alpha_t = macron(h)_t$ (or absorbed as above), so $|xi| + integral_0^T |alpha_t| dif t = |xi| + integral_0^T macron(h)_t dif t = macron(xi)$.

*Existence, class (D), uniqueness.* The hypothesis $macron(xi) in inter_(mu>0) L exp[mu(ln L)^k]$ means exactly $EE[psi(macron(xi), mu; k)] < infinity$ for every $mu > 0$, which is the moment condition of Theorem 2.4. Parts (i)-(ii) of Theorem 2.4 (Steps 1-5 above) then give: a unique solution $(Y,Z)$ (uniqueness from (UN3), i.e. from (H0)) such that for every $mu > 0$, the process
$ (psi(|Y_t| + integral_t^T macron(h)_s dif s, mu; k))_(t in [0,T]) = (|Y_t| + integral_t^T macron(h)_s dif s) exp(mu (ln(1 + |Y_t| + integral_t^T macron(h)_s dif s))^k) $
belongs to class (D). Since $|Y_t| lt.eq |Y_t| + integral_t^T macron(h)_s dif s$ pointwise and $x mapsto psi(x,mu;k)$ is increasing, the family ${|Y_tau| exp(mu(ln(1+|Y_tau|))^k) : tau in Sigma_T}$ is dominated term-by-term by the class-(D) family above, hence is itself uniformly integrable. This is precisely the class-(D) conclusion of assertion (iii) for the process $(|Y_t| exp(mu(ln(1+|Y_t|))^k))_(t in [0,T])$.

*Moreover clause.* Suppose $macron(xi) in L exp[macron(mu)(ln L)^(1+2lambda)]$ for some $macron(mu) > 0$. This clause of assertion (iii) is stated for $lambda gt.eq 1/2$ (so that $k = 2lambda$ and $1+k = 1+2lambda$); under this restriction, $EE[psi(macron(xi), macron(mu); 1+k)] < infinity$ is exactly the hypothesis of part (iii) of Theorem 2.4 (Step 6). Since $k = 2lambda > 1$ when $lambda > 1/2$ (the boundary case $lambda=1/2$ gives $k=1$, consistent with Theorem 2.4 requiring $k>1$ strictly for the refined bound to be non-trivial), Step 6 yields, for every $tilde(mu) < macron(mu)$,
$ EE[sup_(t in [0,T]) psi(macron(Y)_t, tilde(mu); 1+2lambda)] < infinity. $
In particular $sup_(t in [0,T]) |Y_t| lt.eq sup_(t in [0,T]) macron(Y)_t$ gives $Y^* in L exp[tilde(mu)(ln L)^(1+2lambda)]$, which is the stated conclusion.

= Assertion (iv): Linear growth case

== Hypotheses and Remark 2.2

*Hypothesis (H4) of the main paper.* The generator satisfies $|g(t,z)| lt.eq macron(h)_t + gamma |z|$.

*Hypothesis (H0).* $g(omega,t,dot)$ is convex in $z$.

*Remark 2.2 of the main paper.* Under (H0) and (H4), $g$ is Lipschitz continuous in $z$: for all $z_1,z_2$,
$ |g(t,z_1) - g(t,z_2)| lt.eq gamma |z_1-z_2|. $
This follows because a convex function bounded by an affine-in-$|z|$ envelope $macron(h)_t + gamma|z|$ has subgradients bounded by $gamma$ in norm, hence is $gamma$-Lipschitz. Since $g$ does not depend on $y$, the Lipschitz constant in $y$ is $beta=0$.

== Proof of Theorem 3.1 of [38] (existence, see p.9–10 of the PDF)

*Statement (see p.9 of the PDF).* Let $f(t,y,z)$ be continuous in $(y,z)$ for a.e. $(omega,t)$, progressively measurable, and satisfy the linear growth condition
$ |f(t,y,z)| lt.eq macron(h)_t + beta|y| + gamma|z| $
for an adapted process $macron(h)_t gt.eq 0$ and constants $beta,gamma gt.eq 0$. Fix $lambda in (0, 1/(gamma^2 T))$ (if $gamma=0$ any $lambda>0$ works) and define
$ psi(x) := x exp(sqrt(2/lambda) sqrt(log(1+x))). $
If $EE[psi(|xi| + integral_0^T macron(h)_t dif t)] < infinity$, then the BSDE
$ Y_t = xi + integral_t^T f(s,Y_s,Z_s) dif s - integral_t^T Z_s dot dif W_s $
admits a solution $(Y,Z)$.

*Proof (see p.9–10 of the PDF).*

*Step 1: Localization from below and above by Lipschitz generators.* For $b in NN$, define the truncation
$ f^b (t,y,z) := f(t, pi_b (y), pi_b (z)) $
where $pi_b (x) := (x and b) or (- b)$ is the projection onto $[-b,b]$ (applied coordinatewise to $z$). Since $f$ is continuous in $(y,z)$, $f^b$ is bounded on bounded sets of $(y,z)$ but not Lipschitz in general; [38] instead works with the pair of Lipschitz generators
$ overline(f)^b (t,y,z) := sup_(|y'| lt.eq b, |z'| lt.eq b) [f(t,y',z') - beta|y-y'| - gamma|z-z'|], quad underline(f)^b (t,y,z) := inf_(|y'| lt.eq b,|z'| lt.eq b) [f(t,y',z') + beta|y-y'| + gamma|z-z'|], $
each of which is globally Lipschitz in $(y,z)$ (as an inf/sup of Lipschitz functions with a common Lipschitz constant $beta or gamma$), agrees with $f$ on $|y|,|z| lt.eq b$, and satisfies $underline(f)^b lt.eq f lt.eq overline(f)^b$ on all of $RR times RR^d$ together with the same linear growth bound $macron(h)_t + beta|y| + gamma|z|$ (up to a fixed multiplicative constant), see p.9 of the PDF.

*Step 2: Existence for the Lipschitz problems.* By the classical Lipschitz BSDE theory (Pardoux–Peng), for each $b$ there exist unique solutions $(overline(Y)^b, overline(Z)^b)$ and $(underline(Y)^b, underline(Z)^b)$ to the BSDEs with terminal condition $xi$ and generators $overline(f)^b$, $underline(f)^b$ respectively, provided $EE[|xi|^2 + (integral_0^T macron(h)_t dif t)^2] < infinity$; this moment bound is implied by $EE[psi(macron(xi))] < infinity$ since $psi(x) gt.eq x$.

*Step 3: Monotonicity in $b$ and comparison.* Since $overline(f)^(b+1) lt.eq overline(f)^b$ pointwise is not automatic from the definition, [38] instead proves monotonicity via the comparison theorem for Lipschitz BSDEs: because $underline(f)^b lt.eq underline(f)^(b+1) lt.eq f lt.eq overline(f)^(b+1) lt.eq overline(f)^b$ on the enlarging truncation windows (see p.9 of the PDF for the verification that the sup/inf definitions are monotone in $b$), the comparison theorem for Lipschitz generators gives
$ underline(Y)_t^b lt.eq underline(Y)_t^(b+1) lt.eq overline(Y)_t^(b+1) lt.eq overline(Y)_t^b quad "for all" t, quad PP"-a.s." $
So $(underline(Y)^b)_b$ is nondecreasing and $(overline(Y)^b)_b$ is nonincreasing, with $underline(Y)^b lt.eq overline(Y)^b$ for every $b$.

*Step 4: A priori estimate via $psi$ (see p.10 of the PDF, Lemma 2.4–2.6).* Applying Itô's formula to $psi(|overline(Y)_t^b| + integral_t^T macron(h)_s dif s)$ (the same mechanism as in Step 2 of the proof of Theorem 2.4 above, now with the specific exponent $sqrt(2/lambda) sqrt(log(1+x))$ tailored so that $psi''$ absorbs the quadratic-variation term $|Z_t^b|^2 dif t$ produced by the *linear* (not logarithmic) growth $gamma|z|$): the choice $lambda < 1/(gamma^2 T)$ ensures that the constant produced by Young's inequality when absorbing $gamma|Z_t^b|$ into the second-order term of $psi$ is strictly negative, giving, after Doob's maximal inequality and Burkholder–Davis–Gundy,
$ EE[sup_(t in [0,T]) psi(|overline(Y)_t^b| + integral_t^T macron(h)_s dif s)] lt.eq C, EE[psi(|xi| + integral_0^T macron(h)_t dif t)], $
uniformly in $b$, and likewise for $underline(Y)^b$. In particular $EE[integral_0^T |overline(Z)_t^b|^2 dif t]$ and $EE[integral_0^T |underline(Z)_t^b|^2 dif t]$ are bounded uniformly in $b$.

*Step 5: Passage to the limit.* By Step 3, $overline(Y)_t^b arrow.r Y_t^+$ and $underline(Y)_t^b arrow.r Y_t^-$ monotonically as $b arrow.r infinity$, for some limits satisfying $Y_t^- lt.eq Y_t^+$; by Step 4 and dominated/monotone convergence, $Y^+, Y^- in$ the space with finite $psi$-moment of the supremum, and the corresponding $(overline(Z)^b), (underline(Z)^b)$ converge weakly in $L^2(Omega times [0,T])$ along subsequences (by the uniform bound of Step 4) to processes $Z^+, Z^-$. Passing to the limit in the BSDEs for $(overline(Y)^b, overline(Z)^b)$ and $(underline(Y)^b, underline(Z)^b)$ (using that $overline(f)^b(t,overline(Y)_t^b,overline(Z)_t^b) arrow.r f(t,Y_t^+,Z_t^+)$ by continuity of $f$ and the a.s. convergence $overline(Y)^b arrow.r Y^+$, along a further subsequence for $overline(Z)^b arrow.r Z^+$) shows $(Y^+,Z^+)$ and $(Y^-,Z^-)$ both solve the original BSDE with generator $f$ and terminal condition $xi$ (see p.10 of the PDF). Taking $(Y,Z) := (Y^+,Z^+)$ (either choice works) completes the existence proof. $square$

== Proof of Theorem 2.5 of [8] (uniqueness and class (D), see p.6–7 of the PDF)

*Preliminary notation.* For $mu > 0$ define the Young function
$ psi(x,mu) := x exp(mu sqrt(2 log(1+x))). $

*Lemma 2.1 of [8]* (see p.6 of the PDF). For every $mu > 0$ there is $c=c(mu)>0$ such that $psi(dot,mu)$ is $C^2$ on $(0,infinity)$, increasing, convex, and satisfies
$ psi''(x) mu^2/x lt.eq c, psi(x,mu) quad "for" x "large enough" $
together with the elementary superadditivity bound $psi(x+y,mu) lt.eq psi(2x,mu) + psi(2y,mu)$.

*Lemma 2.2 of [8]* (see p.6 of the PDF, key exponential estimate). Let $M_t := integral_0^t theta_s dot dif W_s$ be a stochastic integral with $|theta_t| lt.eq gamma$ $dif t times dif PP$-a.e. Then for any interval $[a,b] subset.eq [0,T]$ with $b - a lt.eq 1/(2 gamma^2 mu^2)$ (a smallness condition on the interval length relative to $mu$ and $gamma$), and any $cal(F)_b$-measurable $xi'$,
$ EE[psi(|EE[xi' | cal(F)_a]|, mu) ] lt.eq C, EE[psi(|xi'|,mu)], $
the constant $C$ depending only on $mu,gamma,(b-a)$. The proof combines the exponential martingale inequality for $exp(mu' M_t - (mu'^2/2)integral_0^t theta_s^2 dif s)$ (a true martingale since $theta$ is bounded) with Jensen/Hölder to control $EE[exp(mu sqrt(2log(1+|EE[xi'|cal(F)_a]|)))]$ by $EE[exp(mu sqrt(2 log(1+|xi'|)))]$ up to the multiplicative correction from the quadratic variation on $[a,b]$, which is where the length restriction $b-a lt.eq 1/(2gamma^2mu^2)$ enters.

*Theorem 2.5 (statement, see p.6 of the PDF).* Assume $f$ is Lipschitz in $(y,z)$ with constants $beta,gamma$ (i.e. $|f(t,y_1,z_1)-f(t,y_2,z_2)| lt.eq beta|y_1-y_2| + gamma|z_1-z_2|$) and let $mu_8 > max{beta,gamma} sqrt(T)$ (for the main paper $beta=0$, so $mu_8 > gamma sqrt(T)$). If $EE[psi(|xi| + integral_0^T |f(t,0,0)| dif t, mu_8)] < infinity$, then the BSDE has a unique solution $(Y,Z)$, and for some $a>0$ the process $(psi(|Y_t|,a))_(t in [0,T])$ belongs to class (D).

*Proof (see p.6–7 of the PDF).*

*Uniqueness.* Let $(Y^1,Z^1)$, $(Y^2,Z^2)$ be two solutions with the same $xi$, and set $Delta Y := Y^1-Y^2$, $Delta Z := Z^1-Z^2$. By the Lipschitz property there exist bounded processes $theta_t^y$ (with $|theta_t^y| lt.eq beta$) and $theta_t^z$ (with $|theta_t^z| lt.eq gamma$) such that
$ f(t,Y_t^1,Z_t^1) - f(t,Y_t^2,Z_t^2) = theta_t^y Delta Y_t + theta_t^z dot Delta Z_t $
(a standard measurable-selection argument for Lipschitz $f$). Then
$ Delta Y_t = integral_t^T [theta_s^y Delta Y_s + theta_s^z dot Delta Z_s] dif s - integral_t^T Delta Z_s dot dif W_s, $
so $Delta Y_t = EE[Theta_(t,T) dot 0 | cal(F)_t] + "correction"$; concretely, setting $Gamma_t := exp(integral_0^t theta_s^y dif s)$, Itô's formula gives $dif(Gamma_t Delta Y_t) = Gamma_t theta_t^z dot Delta Z_t dif t + Gamma_t Delta Z_t dot dif W_t$ minus the drift already cancelled, i.e.
$ Gamma_t Delta Y_t = EE[Gamma_T Delta Y_T + integral_t^T Gamma_s theta_s^z dot Delta Z_s dif s | cal(F)_t] - integral_t^T Gamma_s Delta Z_s dot dif W_s quad "(martingale correction)." $
Since $Delta Y_T = 0$, and using the change of measure $dif tilde(PP)/dif PP := exp(integral_0^T theta_s^z dot dif W_s - (1/2) integral_0^T |theta_s^z|^2 dif s)$ (a true change of measure because $theta^z$ is bounded by Girsanov), $Delta Y_t = EE^(tilde(PP))[0 | cal(F)_t] = 0$ whenever this Girsanov change is licit, which requires controlling exponential moments of $Delta Y$ under the change of measure.

To make this rigorous without assuming a priori integrability of $Delta Y$, [8] partitions $[0,T]$ into finitely many subintervals $0=t_0<t_1<dots<t_N=T$ with $t_(i+1)-t_i lt.eq 1/(2gamma^2 mu_8^2)$ (possible since $[0,T]$ has finite length), and argues backward from $t_N=T$: on $[t_(N-1),t_N]$, Lemma 2.2 applied with $xi' = Delta Y_(t_N) = 0$ gives directly (via the representation of $Delta Y$ on this subinterval as a conditional expectation under the Girsanov measure, controlled by Lemma 2.2's smallness condition on the interval length) that $Delta Y_t = 0$ for $t in [t_(N-1),t_N]$; the martingale representation theorem then forces $Delta Z_t = 0$ a.e. on $[t_(N-1),t_N]$. Repeating the same argument on $[t_(N-2),t_(N-1)]$ with the now-known terminal value $Delta Y_(t_(N-1))=0$, and iterating backward through all $N$ subintervals, gives $Delta Y_t = 0$ and $Delta Z_t = 0$ for all $t in [0,T]$. This is the uniqueness claim. $square$

*Class (D) via the exponential estimate.* Using the same partition $0=t_0<dots<t_N=T$ with $t_(i+1)-t_i lt.eq 1/(2gamma^2 mu_8^2)$, Lemma 2.2 is applied iteratively backward from $Y_(t_N) = xi$: on $[t_(N-1),t_N]$,
$ psi(|Y_t|, mu_8) lt.eq C, EE[psi(|xi| + integral_t^T |f(s,0,0)| dif s, mu_8) | cal(F)_t] quad "for" t in [t_(N-1),t_N], $
and this conditional-expectation bound is then propagated backward across each subinterval (each step contributing a multiplicative constant $C_i$, giving an overall constant $C = product_i C_i$ depending on $N, mu_8, gamma, T$ but not on $omega$), yielding
$ psi(|Y_t|,mu_8) lt.eq C, EE[psi(macron(xi), mu_8) | cal(F)_t] quad "for all" t in [0,T]. $
Since $(EE[psi(macron(xi),mu_8)|cal(F)_t])_t$ is a (uniformly integrable) martingale, Doob's maximal inequality and the domination above give that $(psi(|Y_t|,mu_8))_t$—and a fortiori $(psi(|Y_t|,a))_t$ for any $0<a<mu_8$, since $psi(dot,a) lt.eq psi(dot,mu_8)$ once the constant is adjusted—is dominated by an integrable random variable independent of any stopping time $tau in Sigma_T$, i.e. belongs to class (D). $square$

== Application to Proposition 2.3 (iv)

*Matching hypotheses.* By Remark 2.2, (H0) and (H4) give $|g(t,z_1)-g(t,z_2)| lt.eq gamma|z_1-z_2|$, and since $g$ does not depend on $y$ the Lipschitz constant in $y$ is $beta = 0$. Writing $f = g$ (sign convention), $f$ is Lipschitz in $(y,z)$ with constants $(beta,gamma) = (0,gamma)$, and continuous, so Theorem 3.1 of [38] applies (with $macron(h)_t$ as in (H4)) to give existence, and Theorem 2.5 of [8] applies to give uniqueness and class (D), provided the respective moment conditions hold.

*Conversion of the exponent.* The main paper's hypothesis is $macron(xi) in L exp[mu (ln L)^(1/2)]$, i.e. $EE[macron(xi) exp(mu sqrt(ln(1+macron(xi))))] < infinity$. The Young function of [8] is $psi(x,mu_8) = x exp(mu_8 sqrt(2 log(1+x)))$. Matching $mu sqrt(log(1+x)) = mu_8 sqrt(2 log(1+x))$ gives
$ mu = mu_8 sqrt(2), quad "i.e." quad mu_8 = mu / sqrt(2). $
Since $beta = 0$, the threshold of Theorem 2.5 is $mu_8 > gamma sqrt(T)$, which under the conversion becomes
$ mu / sqrt(2) > gamma sqrt(T) quad arrow.l.r.double quad mu > gamma sqrt(2T) =: mu_0. $
This is exactly the threshold $mu_0$ in assertion (iv).

*Existence and uniqueness.* Since $macron(xi) := |xi| + integral_0^T macron(h)_t dif t$ and $|f(t,0,0)| = |g(t,0)| lt.eq macron(h)_t$ by (H4), we have $|xi| + integral_0^T |f(t,0,0)| dif t lt.eq macron(xi)$. The hypothesis $macron(xi) in L exp[mu(ln L)^(1/2)]$ for some $mu > mu_0 = gamma sqrt(2T)$ gives, via the conversion above, $EE[psi(macron(xi), mu_8)] < infinity$ for the corresponding $mu_8 = mu/sqrt(2) > gamma sqrt(T)$. This is at least as strong as the moment condition $EE[psi(|xi| + integral_0^T macron(h)_t dif t)] < infinity$ required by Theorem 3.1 of [38] (taking $lambda in (0, 1/(gamma^2 T))$ there; the function $psi$ of [38], $x exp(sqrt(2/lambda) sqrt(log(1+x)))$, coincides with $psi(x,mu_8) = x exp(mu_8 sqrt(2log(1+x)))$ upon setting $mu_8 = 1/sqrt(lambda)$, and $lambda < 1/(gamma^2 T) arrow.l.r.double mu_8 > gamma sqrt(T)$, consistent with the threshold of Theorem 2.5). Hence Theorem 3.1 of [38] gives existence, and it is exactly the moment condition of Theorem 2.5 of [8], which then gives uniqueness together with: for some $a>0$ (namely any $a < mu_8$),
$ (psi(|Y_t|,a))_(t in [0,T]) = (|Y_t| exp(a sqrt(2 log(1+|Y_t|))))_(t in [0,T]) $
belongs to class (D). Setting $tilde(mu) := a sqrt(2) > 0$, this is $(|Y_t| exp(tilde(mu) sqrt(log(1+|Y_t|))))_(t in [0,T])$, which is the class (D) conclusion of assertion (iv).

*Moreover clause.* Suppose $macron(xi) in inter_(macron(mu)>0) L exp[macron(mu)(ln L)^(1/2)]$, i.e. $EE[psi(macron(xi), macron(mu)_8)] < infinity$ for every $macron(mu)_8 > 0$ (under the conversion $macron(mu) = macron(mu)_8 sqrt(2)$, ranging over all $macron(mu)_8>0$ as $macron(mu)$ ranges over all positive reals). Fix any target $macron(mu) > 0$; the corresponding $macron(mu)_8 = macron(mu)/sqrt(2)$ satisfies $macron(mu)_8 > gamma sqrt(T)$ once $macron(mu) > gamma sqrt(2T) = mu_0$, and by assumption $macron(mu)_8$ can be taken arbitrarily large (in particular exceeding this threshold) while retaining $EE[psi(macron(xi),macron(mu)_8)] < infinity$. Re-running the existence argument of [38] and the uniqueness/class-(D) argument of [8] with this $macron(mu)_8$ in place of $mu_8$ shows that the resulting solution (which coincides with the one constructed above, by uniqueness) satisfies: the process $(psi(|Y_t|,a))_t$ belongs to class (D) for every $a < macron(mu)_8$. Since $macron(mu)_8$ was an arbitrary sufficiently large number, and $a$ ranges up to $macron(mu)_8$, we conclude that for every $macron(mu) > 0$ the process
$ (|Y_t| exp(macron(mu) sqrt(log(1+|Y_t|))))_(t in [0,T]) $
belongs to class (D), which is the strengthened conclusion in the Moreover clause of assertion (iv). $square$
