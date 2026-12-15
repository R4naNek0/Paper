# Unbounded Dynamic Concave Utilities via BSDEs

**Shengjun Fan** $^a$, **Ying Hu** $^b$, **Shanjian Tang** $^c$

$^a$ School of Mathematics, China University of Mining and Technology, Xuzhou 221116, China
$^b$ Univ. Rennes, CNRS, IRMAR-UMR6625, F-35000, Rennes, France
$^c$ Department of Finance and Control Sciences, School of Mathematical Sciences, Fudan University, Shanghai 200433, China

## Abstract

The dynamic concave utility (or the dynamic convex risk measure) of an unbounded endowment is studied and represented as the value process in the unique solution of a backward stochastic differential equation (BSDE) with an unbounded terminal value, with the help of our recent existence and uniqueness results on unbounded solutions of scalar BSDEs whose generators have a linear, super-linear, sub-quadratic or quadratic growth. Moreover, the infimum in the dynamic concave utility is shown to be achieved in a well-chosen admissible set associated with the terminal value and the core function. The Fenchel-Legendre conjugates of convex functions, the de la Vallee-Poussin theorem, and Young's and Gronwall's inequalities constitute the main ingredients of the dual representation.

**Keywords:** Dynamic concave utilities, Dynamic convex risk measure, Dual representation, Backward stochastic differential equation, Unbounded terminal value.

**2010 MSC:** 60H10, 60G44, 91B30

> **Footnote.** This work is supported by National Natural Science Foundation of China (Nos. 12631016, 12171471, 12031009 and 11631004), by Key Laboratory of Mathematics for Nonlinear Sciences (Fudan University), Ministry of Education, Handan Road 220, Shanghai 200433, China, and by Lebesgue Center of Mathematics "Investissements d'avenir" program-ANR-11-LABX-0020-01.
> Email addresses: shengjunfan@cumt.edu.cn (Shengjun Fan), ying.hu@univ-rennes1.fr (Ying Hu), sjtang@fudan.edu.cn (Shanjian Tang)
> Preprint submitted to SIFIN, September 19, 2026

---

## 1. Introduction

Utility or risk measure is defined via axioms to characterize the preference of an economic agent, or the risk of a random endowment (a contingent claim), via phenomenological properties of the preference in economics or the risk in risk management. The reader is referred to [25, 28, 40, 23, 20, 19, 4] for utilities, [1, 17, 18] for coherent risk measures, [38, 36, 37, 14, 15, 55] for convex risk measures, [49, 44] for monetary risk measures, and [10, 48, 57] for star-shaped risk measures. The dynamic version of this theme, that is the dynamic utility or the dynamic risk measure, as a time-parameterized family of operators defined on spaces of random variables, is a popular notion in financial mathematics, and has received an extensive attention for example in [52, 39, 24, 53, 35, 46, 5, 45, 6, 27, 48, 57, 54]. The paper focuses on a dynamic concave utility, or equivalently a dynamic convex risk measure, with an emphasis on the unboundedness of elements (as random variables) of the family of operators' domains.

Fix a nonnegative real number $T>0$ and an integer $d\ge 1$. Assume that $(B_t)_{t\in[0,T]}$ is a standard $d$-dimensional Brownian motion defined on some complete probability space $(\Omega,\mathcal{F},\mathbb{P})$, $(\mathcal{F}_t)_{t\ge 0}$ is its natural and augmented filtration, and $\mathcal{F}_T=\mathcal{F}$. An equality or inequality between random elements is understood to hold true in the $\mathbb{P}$-a.s. sense. For each $t\in[0,T]$, $L^\infty(\mathcal{F}_t)$ is the set of $\mathcal{F}_t$-measurable scalar bounded random variables, and $\mathcal{A}(\mathcal{F}_t)$ is a general linear space of $\mathcal{F}_t$-measurable scalar random variables containing $L^\infty(\mathcal{F}_t)$. Suppose that $\mathcal{A}(\mathcal{F}_s)\subset\mathcal{A}(\mathcal{F}_t)$ for each $0\le s\le t\le T$. By a **dynamic concave utility** on $\mathcal{A}(\mathcal{F}_T)$, we mean a family of time-parameterized operators $\{U_t(\cdot),\,t\in[0,T]\}$ mapping from $\mathcal{A}(\mathcal{F}_T)$ to $\mathcal{A}(\mathcal{F}_t)$ such that the following properties are satisfied for each $t\in[0,T]$:

(i) *Preservation of constants*: $U_t(c)=c$ for each constant $c$;

(ii) *Monotonicity*: $U_t(\xi)\ge U_t(\eta)$ for each $\xi,\eta\in\mathcal{A}(\mathcal{F}_T)$ such that $\xi\ge\eta$;

(iii) *Translation invariance*: $U_t(\xi+\eta)=U_t(\xi)+\eta$ for each $\xi\in\mathcal{A}(\mathcal{F}_T)$ and $\eta\in\mathcal{A}(\mathcal{F}_t)$;

(iv) *Concavity*: $U_t(\theta\xi+(1-\theta)\eta)\ge\theta U_t(\xi)+(1-\theta)U_t(\eta)$ for all $\xi,\eta\in\mathcal{A}(\mathcal{F}_T)$ and $\theta\in(0,1)$;

(v) *Time consistency*: $U_s(\xi)=U_s(U_t(\xi))$ for each $\xi\in\mathcal{A}(\mathcal{F}_T)$ and $s\in[0,t]$.

It is noteworthy that if $\{U_t(\cdot),t\in[0,T]\}$ is a dynamic concave utility on $\mathcal{A}(\mathcal{F}_T)$ and $\rho_t(X):=-U_t(-X)$ for each $t\in[0,T]$ and $\xi\in\mathcal{A}(\mathcal{F}_T)$, then $\{\rho_t(\cdot),t\in[0,T]\}$ defines a dynamic convex risk measure on $\mathcal{A}(\mathcal{F}_T)$. As a result, all assertions obtained in this paper on dynamic concave utilities have counterparts of dynamic convex risk measures.

It is well known that the theory of Backward Stochastic Differential Equation (BSDEs) established by Pardoux and Peng [51] and Kobylanski [47] is a fundamental tool to study time consistent dynamic utilities, risk measures and nonlinear expectations. See for example [28, 16, 52, 40, 56, 53, 45, 41, 2, 23, 20, 27, 30, 43, 57, 34, 48, 54] for details. To understand the essential nature of a dynamic concave utility, we are particularly interested in its mathematical representation as an adapted solution of a BSDE. Most of the literature in this issue focused on bounded endowments. In what follows, let us recall some of them.

Given a lower semi-continuous (LSC) convex function $f:\mathbb{R}^d\to\mathbb{R}_+\cup\{+\infty\}$ such that $f(0)=0$ and $\liminf_{|q|\to+\infty}f(q)/|q|^2>0$, we define for bounded endowment $\xi\in L^\infty(\mathcal{F}_T)$

$$
U_t(\xi):=\underset{q\in Q_1}{\operatorname{ess\,inf}}\ \mathbb{E}^{\mathbb{Q}_q}\Big[\xi+\int_t^T f(q_s)ds\ \Big|\ \mathcal{F}_t\Big],\qquad t\in[0,T], \tag{1.1}
$$

where

$$
Q_1:=\left\{\begin{array}{l}(q_t)_{t\in[0,T]}\ \text{is an }(\mathcal{F}_t)\text{-progressively measurable }\mathbb{R}^d\text{-valued process such that }\displaystyle\int_0^T|q_s|^2ds<+\infty,\ \mathbb{P}\text{-a.s.};\\[2mm] L^q_t:=\exp\Big(\displaystyle\int_0^t q_s\cdot dB_s-\frac12\int_0^t|q_s|^2ds\Big),\ 0\le t\le T,\ \text{is a martingale};\\[2mm] \text{and }\dfrac{d\mathbb{Q}^q}{d\mathbb{P}}:=L^q_T\in L^1(\mathcal{F}_T)\end{array}\right\}, \tag{1.2}
$$

$x\cdot y$ denotes the Euclidean inner product of two vectors $x,y\in\mathbb{R}^d$, and $\mathbb{E}^{\mathbb{Q}_q}[\cdot\,|\mathcal{F}_t]$ is the expectation operator conditioned on the $\sigma$-field $\mathcal{F}_t$ under the probability equivalent measure $\mathbb{Q}^q$.

The operator-valued process $\{U_t(\cdot),t\in[0,T]\}$ defined via (1.1) is easily verified to be a dynamic concave utility on $L^\infty(\mathcal{F}_T)$. Inversely, as observed in Delbaen, Peng and Rosazza Gianin [23], any dynamic concave utility on $L^\infty(\mathcal{F}_T)$ has a representation like (1.1) under some extra mild assumptions. Furthermore, Theorems 2.1-2.2 in Delbaen, Hu and Bao [20] show that there is an $(\mathcal{F}_t)$-progressively measurable square-integrable $\mathbb{R}^d$-valued process $(Z_t)_{t\in[0,T]}$ such that $(U_t(\xi),Z_t)_{t\in[0,T]}$ is the unique bounded solution of the following scalar BSDE:

$$
Y_t=\xi-\int_t^T g(Z_s)ds+\int_t^T Z_s\cdot dB_s,\qquad t\in[0,T], \tag{1.3}
$$

where the function

$$
g(z):=\sup_{q\in\mathbb{R}^d}\big(z\cdot q-f(q)\big)\ge 0,\qquad z\in\mathbb{R}^d \tag{1.4}
$$

is conjugate to $f$ and convex, and has the properties that $g(0)=0$ and $\limsup_{|z|\to+\infty}g(z)/|z|^2<+\infty$. In other words, for a nonnegative, LSC, convex and super-quadratically growing function $f$ with $f(0)=0$, the dynamic concave utility on $L^\infty(\mathcal{F}_T)$ defined via (1.1) has a dual representation as the value process in the unique bounded solution to BSDE (1.3). The reader is referred to Faidi, Matoussi and Mnif [30] for the case of an unbounded endowment $\xi$ of finite exponential moment of arbitrary order, but where no attainability is addressed.

Dual representation of an unbounded dynamic convex risk measure via BSDE was investigated in Drapeau et al. [27]. More specifically, in terms of dynamic concave utilities, Theorem 4.5 in [27] gives the following assertion. Given an LSC convex function $f:\mathbb{R}^d\to\mathbb{R}_+\cup\{+\infty\}$ such that $f(0)=0$ and

$$
A_0(\mathcal{F}_T):=\Big\{\xi\in\mathcal{F}_T\ \Big|\ \sup_{t\in[0,T]}\big|\mathbb{E}[\xi|\mathcal{F}_t]\big|\in L^1\Big\},
$$

we define for $\xi\in A_0(\mathcal{F}_T)$

$$
U_t(\xi):=\underset{q\in Q_2}{\operatorname{ess\,inf}}\ \mathbb{E}^{\mathbb{Q}_q}\Big[\xi+\int_t^T f(q_s)ds\ \Big|\ \mathcal{F}_t\Big],\qquad t\in[0,T], \tag{1.5}
$$

with

$$
Q_2:=\left\{\begin{array}{l}(q_t)_{t\in[0,T]}\ \text{is an }(\mathcal{F}_t)\text{-progressively measurable }\mathbb{R}^d\text{-valued process such that }\displaystyle\int_0^T|q_s|^2ds<+\infty,\ \mathbb{P}\text{-a.s.};\\[2mm] L^q_t:=\exp\Big(\displaystyle\int_0^t q_s\cdot dB_s-\frac12\int_0^t|q_s|^2ds\Big),\ 0\le t\le T,\ \text{is a martingale, and}\\ \dfrac{d\mathbb{Q}^q}{d\mathbb{P}}:=L^q_T\in L^\infty(\mathcal{F}_T)\end{array}\right\}. \tag{1.6}
$$

Then, $Y_t:=U_t(\xi)$ is well-defined and there is an $(\mathcal{F}_t)$-progressively measurable $\mathbb{R}^d$-valued process $(Z_t)_{t\in[0,T]}$ such that $(Y_t,Z_t)_{t\in[0,T]}$ is the unique minimal supersolution of a convex BSDE with the terminal value $-\xi$ and the driver $g$ defined in (1.4) (see Drapeau, Heyne and Kupper [26]): that is, $(Y_t)_{t\in[0,T]}$ is $(\mathcal{F}_t)$-adapted and cadlag, $(Z_t)_{t\in[0,T]}$ is $(\mathcal{F}_t)$-progressively measurable such that $\int_0^T|Z_t|^2dt<+\infty$ and $(\int_0^t Z_s\cdot dB_s)_{t\in[0,T]}$ is a supermartingale, and $(Y_t,Z_t)_{t\in[0,T]}$ fulfils

$$
Y_s\ge Y_t+\int_s^t g(Z_u)du-\int_s^t Z_u\cdot dB_u,\quad \forall\,0\le s\le t\le T,\qquad\text{and}\qquad Y_T\ge-\xi; \tag{1.7}
$$

moreover, if $(\tilde Y_t,\tilde Z_t)_{t\in[0,T]}$ also satisfies the above conditions, then $Y_t\le\tilde Y_t$ for each $t\in[0,T]$. Note that a minimal supersolution $(Y_t,Z_t)_{t\in[0,T]}$ of BSDE (1.7) might not be an adapted solution $(\bar Y_t,\bar Z_t)_{t\in[0,T]}$ of the corresponding BSDE

$$
\bar Y_t=-\xi+\int_t^T g(\bar Z_s)ds-\int_t^T \bar Z_s\cdot dB_s,\qquad t\in[0,T]. \tag{1.8}
$$

However, Theorem 4.6 of Drapeau et al. [27] asserts that if the infimum in $U_0(\xi)$ of (1.5) is achieved at some $q\in Q_2$, the unique minimal supersolution $(-U_t(\xi),Z_t)_{t\in[0,T]}$ of BSDE (1.7) is actually an adapted solution of BSDE (1.8) and equivalently BSDE (1.3), and for each $t\in[0,T]$, $q_t\in\partial g(Z_t)$ and $U_t(\xi)$ is also achieved at $q\in Q_2$. In other words, for a nonnegative, LSC and convex function $f$ with $f(0)=0$, the dynamic concave utility on $A_0(\mathcal{F}_T)$ defined via (1.5) has a dual representation as the value process in the unique adapted solution to BSDE (1.3) provided that the infimum of $U_0(\xi)$ in (1.5) is attained within $Q_2$. However, the infimum in $U_0(\xi)$ of (1.5) is not necessarily achieved within $Q_2$, and it is generally hard to verify the attainability of the infimum since the stochastic exponential process $L^q_t$ of $q\in Q_2$ is required to be essentially bounded.

On the other hand, consider a nonnegative, LSC, convex and super-quadratically growing function $f$ with $f(0)=0$. For any unbounded endowment $\xi$ of a finite exponential moment of arbitrary order, Briand and Hu [7, 8] confirm that BSDE (1.3) still has a unique adapted solution $(Y_t,Z_t)_{t\in[0,T]}$ such that $\sup_{t\in[0,T]}|Y_t|$ has a finite exponential moment of arbitrary order, and the associated comparison theorem and stability theorem on the solutions of preceding BSDEs hold true. Then, the following questions are naturally asked: for an endowment $\xi$ admitting a finite exponential moment of arbitrary order, is there a set $Q(\xi,f)$ of density processes $(q_t)_{t\in[0,T]}$ of probability equivalent measures $\mathbb{Q}^q$ (like $Q_1$ and $Q_2$ in (1.2) and (1.6)) associated with $(\xi,f)$ such that the following operators $U_t$ with

$$
U_t(\xi):=\underset{q\in Q(\xi,f)}{\operatorname{ess\,inf}}\ \mathbb{E}^{\mathbb{Q}_q}\Big[\xi+\int_t^T f(s,q_s)ds\ \Big|\ \mathcal{F}_t\Big],\qquad t\in[0,T], \tag{1.9}
$$

are well-defined and represented as the value process in the unique adapted solution of BSDE (1.3), and moreover, the infimum in (1.9) is attainable at some $q\in Q(\xi,f)$? If the answer is affirmative for some $Q(\xi,f)$, then the operator process $\{U_t(\cdot),t\in[0,T]\}$ is a dynamic concave utility on a space of possibly unbounded endowments admitting a finite exponential moment of arbitrary order. Intuitively, the set $Q(\xi,f)$ is neither too large like $Q_1$ nor too small like $Q_2$ in order to ensure both well-posedness and attainability of (1.9). Furthermore, alternative question arises naturally: are there larger linear spaces of possibly unbounded endowments $\xi$ connected to different features of functions $f$ and sets $Q(\xi,f)$ where the preceding duality representation and attainability of the infimum remain true? In this paper, we shall give some affirmative answers to both questions.

More specifically, we first present recent existence and uniqueness results on unbounded solutions of scalar BSDEs whose generators have a linear, super-linear, sub-quadratic or quadratic growth established in [8, 42, 9, 31, 32, 50, 33, 34], where the possibly unbounded terminal value $\xi$ belongs to various linear space $\mathcal{A}(\mathcal{F}_T)$ containing $L^\infty(\mathcal{F}_T)$. See Proposition 2.3 in Section 2 for details. Then, with the help of these results, under four different scenarios of the endowment and core function $(\xi,f)$ that are respectively linked to the linear, super-linear, sub-quadratic or quadratic growth on the generator $g$ of BSDE (1.3), we prove that for a suitable set $Q(\xi,f)$, the dynamic concave utility of a possibly unbounded endowment $\xi$ is well-defined by (1.9) and it is represented as the value process in the unique adapted solution of BSDE (1.3), and moreover, the infimum in (1.9) is attainable. In particular, we consider the general case of core function $f$, which might be time-varying and random. See Theorem 3.2 in Section 3 for details.

Theorem 3.2 extends the corresponding result of Delbaen, Peng and Rosazza Gianin [23] and Delbaen, Hu and Bao [20] to the case of an unbounded endowment. Some results obtained in Drapeau et al. [27] are also improved. More crucially, Theorem 3.2 enables us to compute the unbounded dynamic concave utilities via numerical solution of BSDEs such as the Monte Carlo method. See Remark 3.4 in Section 3 for more details. In addition, in Example 3.3 of Section 3 we present several examples to illustrate Theorem 3.2.

The proof of Theorem 3.2 is quite involved. It is distinguished from those used in [5, 24, 23, 20, 27] where truncation and approximation arguments, the BMO-martingale theory, Doob-Meyer decomposition of a supermartingale and some supermartingale property are conventionally employed. For our case, with the help of Young's and Gronwall's inequalities, we first propose and prove two useful technical propositions (see Propositions 4.1 and 4.3 in Section 4), where new test functions have to be calculated with Ito's formula. Then, by virtue of both propositions along with Proposition 2.3, using the standard duality arguments such as the Fenchel-Legendre transform of a convex functional and the Fenchel-Moreau theorem as well as the de la Vallee-Poussin theorem, we verify the desired dual representation in Theorem 3.2. We would like to emphasize that the construction of $Q(\xi,f)$, Propositions 4.1 and 4.3, and the attainability argument in Section 4 are the main contributions of this paper.

The rest of the paper is organized as follows. In Section 2, we introduce notations, spaces and preliminary existence and uniqueness results (Proposition 2.3) on adapted solutions to scalar BSDEs whose generators have a linear, super-linear, sub-quadratic or quadratic growth. In Section 3, we state Theorem 3.2 on the dual representation of dynamic concave utilities defined on diverse linear spaces of unbounded endowments via the solutions of BSDEs with unbounded terminal values and attainability of the infimum, and give remarks and examples (Example 3.3 and Remark 3.4) to illustrate the theorem. Finally in Section 4, we prove Theorem 3.2 with two auxiliary propositions (Propositions 4.1 and 4.3).

## 2. Preliminaries

First of all, we introduce some notations and spaces used in this paper. Let $\mathbb{R}_+:=[0,+\infty)$, and for $a,b\in\mathbb{R}$, let $a\wedge b:=\min\{a,b\}$, $a^+:=\max\{a,0\}$ and $a^-:=-\min\{a,0\}$. Let $\mathbf{1}_A(x)$ represent the indicator function of set $A$. For a convex function $f:\mathbb{R}^d\to\mathbb{R}$, denote by $\partial f(z_0)$ its subdifferential at $z_0$, which is the non-empty convex compact set of elements $u\in\mathbb{R}^d$ such that for each $z\in\mathbb{R}^d$, $f(z)-f(z_0)\ge u\cdot(z-z_0)$. Denote by $\Sigma_T$ the set of all $(\mathcal{F}_t)$-stopping times $\tau$ taking values in $[0,T]$. For an $(\mathcal{F}_t)$-adapted scalar process $(X_t)_{t\in[0,T]}$, we say that it belongs to class (D) if the family of random variables $\{X_\tau:\tau\in\Sigma_T\}$ is uniformly integrable. Throughout the whole paper, we will be given an $(\mathcal{F}_t)$-progressively measurable nonnegative scalar process $(h_t)_{t\in[0,T]}$, and four positive constants $\gamma,\lambda,c>0$ and $\alpha\in(1,2)$. Let $\alpha^*>2$ denote the conjugate of $\alpha$, i.e., $1/\alpha+1/\alpha^*=1$.

For $p,\mu>0$ and $t\in[0,T]$, we denote by $L^p(\mathcal{F}_t)$ the set of $\mathcal{F}_t$-measurable scalar random variables $\eta$ such that $\mathbb{E}[|\eta|^p]<+\infty$, and define the following three spaces of $\mathcal{F}_t$-measurable scalar random variables:

$$
L(\ln L)^p(\mathcal{F}_t):=\Big\{\eta\in\mathcal{F}_t\ \Big|\ \mathbb{E}\big[|\eta|(\ln(1+|\eta|))^p\big]<+\infty\Big\},
$$

$$
L\exp[\mu(\ln L)^p](\mathcal{F}_t):=\Big\{\eta\in\mathcal{F}_t\ \Big|\ \mathbb{E}\big[|\eta|\exp\big(\mu(\ln(1+|\eta|))^p\big)\big]<+\infty\Big\}
$$

and

$$
\exp(\mu L^p)(\mathcal{F}_t):=\Big\{\eta\in\mathcal{F}_t\ \Big|\ \mathbb{E}\big[\exp\big(\mu|\eta|^p\big)\big]<+\infty\Big\}.
$$

It is not hard to verify that these spaces become smaller when the parameter $\mu$ or $p$ increases, and for each $\mu,\bar\mu,r>0$ and $0<p<1<q$,

$$
L^\infty(\mathcal{F}_t)\subset\exp(\mu L^r)(\mathcal{F}_t)\subset L\exp[\bar\mu(\ln L)^q](\mathcal{F}_t)\subset L\exp[\mu\ln L](\mathcal{F}_t)=L^{1+\mu}(\mathcal{F}_t)
$$

and

$$
L^q(\mathcal{F}_t)\subset L\exp[\mu(\ln L)^p](\mathcal{F}_t)\subset L(\ln L)^r(\mathcal{F}_t)\subset L^1(\mathcal{F}_t).
$$

For each $p,\mu>0$ and $0<\bar p\le 1<\tilde p$, it is clear that the following spaces

$$
L\exp[\mu(\ln L)^{\bar p}](\mathcal{F}_t),\qquad \bigcap_{\bar\mu>0}L\exp[\bar\mu(\ln L)^{\bar p}](\mathcal{F}_t),\qquad \bigcup_{\bar\mu>0}L\exp[\bar\mu(\ln L)^{\tilde p}](\mathcal{F}_t)\qquad\text{and}\qquad \bigcap_{\bar\mu>0}\exp(\bar\mu L^p)(\mathcal{F}_t)
$$

are all linear spaces containing $L^\infty(\mathcal{F}_t)$. Note that under the conditions without causing confusion, the $\sigma$-algebra $(\mathcal{F}_T)$ is usually omitted in these notations on the spaces of random variables. We would like to introduce the following practical examples of unbounded endowments in a financial market.

**Example 2.1.** Let $(X_t)_{t\in[0,T]}$ be the unique adapted solution of the following SDE:

$$
dX_t=b(t,X_t)dt+\sigma(t,X_t)\cdot dB_t,\quad t\in[0,T];\qquad X_0=x_0,
$$

where $x_0\in\mathbb{R}$ is a constant and both $b(t,x):[0,T]\times\mathbb{R}\to\mathbb{R}$ and $\sigma(t,x):[0,T]\times\mathbb{R}\to\mathbb{R}^d$ are measurable functions such that for each $x_1,x_2\in\mathbb{R}$ and $t\in[0,T]$, we have

$$
|b(t,x_1)-b(t,x_2)|+|\sigma(t,x_1)-\sigma(t,x_2)|\le c|x_1-x_2|\qquad\text{and}\qquad |b(t,0)|+|\sigma(t,0)|\le c.
$$

Consider the endowment $\eta:=X_T$. By the classical theory of SDEs we know that

$$
\eta\in L^2\subset\bigcap_{\mu>0}L\exp[\mu(\ln L)^{\frac12}].
$$

Moreover, if it is also supposed that $|\sigma(t,x)|\le c$ for each $(t,x)\in[0,T]\times\mathbb{R}$, then the argument in Briand and Hu [8, page 563] implies that there exists two positive constants $c_1$ and $c_2$ depending only on $(c,T)$ such that

$$
\mathbb{E}\Big[\exp\Big(c_1\sup_{t\in[0,T]}|X_t|^2\Big)\Big]\le c_2\exp(c_2|x_0|^2),
$$

which yields that for each $\lambda>0$,

$$
\eta:=X_T\in\bigcap_{\mu>0}\exp(\mu L)\subset\bigcap_{\mu>0}\exp(\mu L^{\frac{2}{\alpha^*}})\subset\bigcup_{\mu>0}L\exp[\mu(\ln L)^{1+2\lambda}]\subset L^2.
$$

Finally, if we let $d=1$, $b(t,x):=bx$ and $\sigma(t,x):=\sigma x$ for two positive constants $b$ and $\sigma$, then we have

$$
X_t=x_0\exp\Big(bt-\frac12\sigma^2+\sigma B_t\Big),\qquad t\in[0,T].
$$

Thus, for a typical European call option $\eta:=(X_T-K)^+$ with the strike price $K>0$, we have

$$
\eta:=(X_T-K)^+\in\bigcup_{\mu>0}L\exp[\mu(\ln L)^{1+2\lambda}],\qquad \lambda\in(0,1/2].
$$

Finally, let us recall recent results on scalar BSDEs. Consider the following scalar BSDE

$$
Y_t=\xi-\int_t^T g(s,Z_s)ds+\int_t^T Z_s\cdot dB_s,\qquad t\in[0,T], \tag{2.1}
$$

where $\xi$ is called the **terminal value**, which is an $\mathcal{F}_T$-measurable scalar random variable, the random function $g(\omega,t,z):\Omega\times[0,T]\times\mathbb{R}^d\to\mathbb{R}$, which is $(\mathcal{F}_t)$-progressively measurable for each $z\in\mathbb{R}^d$, is called the **generator** of (2.1), and the pair of $(\mathcal{F}_t)$-progressively measurable processes $(Y_t,Z_t)_{t\in[0,T]}$ taking values in $\mathbb{R}\times\mathbb{R}^d$ is called an **adapted solution** of (2.1) if $\mathbb{P}$-a.s., $t\mapsto Y_t$ is continuous, $t\mapsto|g(t,Z_t)|+|Z_t|^2$ is integrable, and (2.1) holds. Furthermore, we introduce the following assumptions on the generator $g$, recalling that $h_\cdot\ge 0$, $\gamma>0$, $\alpha\in(1,2)$ and $\lambda>0$.

**(H0)** $d\mathbb{P}\times dt$-a.e., $g(\omega,t,\cdot)$ is convex.

**(H1)** $g$ has a quadratic growth in $z$, i.e., $d\mathbb{P}\times dt$-a.e., $\forall z\in\mathbb{R}^d$, $|g(\omega,t,z)|\le h_t(\omega)+\dfrac{\gamma}{2}|z|^2$.

**(H2)** $g$ has a sub-quadratic growth in $z$, i.e., $d\mathbb{P}\times dt$-a.e., $\forall z\in\mathbb{R}^d$, $|g(\omega,t,z)|\le h_t(\omega)+\gamma|z|^\alpha$.

**(H3)** $g$ has a super-linear growth in $z$, i.e., $d\mathbb{P}\times dt$-a.e., $\forall z\in\mathbb{R}^d$, $|g(\omega,t,z)|\le h_t(\omega)+\gamma|z|(\ln(e+|z|))^\lambda$.

**(H4)** $g$ has a linear growth in $z$, i.e., $d\mathbb{P}\times dt$-a.e., $\forall z\in\mathbb{R}^d$, $|g(\omega,t,z)|\le h_t(\omega)+\gamma|z|$.

We remark that (H1)-(H4) are alternative sets of assumptions on the generator $g$.

**Remark 2.2.** Both assumptions (H0) and (H4) yield that $d\mathbb{P}\times dt$-a.e., for each $\theta\in(0,1)$ and each $z_1,z_2\in\mathbb{R}^d$, we have

$$
g(\omega,t,z_1)=g\Big(\omega,t,\theta z_2+(1-\theta)\frac{z_1-\theta z_2}{1-\theta}\Big)\le\theta g(\omega,t,z_2)+(1-\theta)\Big(h_t(\omega)+\gamma\frac{|z_1-\theta z_2|}{1-\theta}\Big)
$$

$$
=\theta g(\omega,t,z_2)+(1-\theta)h_t(\omega)+\gamma|z_1-\theta z_2|,
$$

and then, by letting $\theta\to 1$ in the last inequality, we have $|g(\omega,t,z_1)-g(\omega,t,z_2)|\le\gamma|z_1-z_2|$, i.e., the generator $g$ is Lipschitz with respect to $z$.

**Proposition 2.3.** Set $\bar\xi:=|\xi|+\int_0^T h_tdt$ and $Y^*:=\sup_{t\in[0,T]}|Y_t|$. We have the following four assertions.

(i) Assume that $\bar\xi\in\bigcap_{\mu>0}\exp(\mu L)$ and the generator $g$ satisfies assumptions (H0) and (H1). Then, BSDE (2.1) admits a unique adapted solution $(Y_t,Z_t)_{t\in[0,T]}$ such that $Y^*\in\bigcap_{\mu>0}\exp(\mu L)$.

(ii) Assume that $\bar\xi\in\bigcap_{\mu>0}\exp(\mu L^{\frac{2}{\alpha^*}})$ and the generator $g$ satisfies assumptions (H0) and (H2). Then, BSDE (2.1) admits a unique adapted solution $(Y_t,Z_t)_{t\in[0,T]}$ such that $Y^*\in\bigcap_{\mu>0}\exp(\mu L^{\frac{2}{\alpha^*}})$.

(iii) Assume that $\bar\xi\in\bigcap_{\mu>0}L\exp[\mu(\ln L)^{(\frac12+\lambda)\vee(2\lambda)}]$ and the generator $g$ satisfies (H0) and (H3). Then, BSDE (2.1) admits a unique adapted solution $(Y_t,Z_t)_{t\in[0,T]}$ such that for each $\mu>0$, the process $\big(|Y_t|\exp(\mu(\ln(1+|Y_t|))^{(\frac12+\lambda)\vee(2\lambda)})\big)_{t\in[0,T]}$ belongs to class (D). Moreover, if there exists a $\bar\mu>0$ such that $\bar\xi\in L\exp[\bar\mu(\ln L)^{1+2\lambda}]$, then for any positive constant $\tilde\mu<\bar\mu$, we have $Y^*\in L\exp[\tilde\mu(\ln L)^{1+2\lambda}]$.

(iv) Assume that $\bar\xi\in L\exp[\mu(\ln L)^{\frac12}]$ for $\mu>\mu_0:=\gamma\sqrt{2T}$ and the generator $g$ satisfies (H0) and (H4). Then, BSDE (2.1) admits a unique adapted solution $(Y_t,Z_t)_{t\in[0,T]}$ such that the process $|Y_t|\exp\big(\tilde\mu\sqrt{\ln(1+|Y_t|)}\big)$, $t\in[0,T]$, belongs to class (D) for some $\tilde\mu>0$. Moreover, if $\bar\xi\in\bigcap_{\bar\mu>0}L\exp[\bar\mu(\ln L)^{\frac12}]$, then the process $|Y_t|\exp\big(\bar\mu\sqrt{\ln(1+|Y_t|)}\big)$, $t\in[0,T]$, belongs to class (D) for any $\bar\mu>0$.

*Proof.* Assertion (i) is a direct consequence of Briand and Hu [8, Corollary 6], and assertion (ii) follows immediately from Fan and Hu [32, Theorem 3.1]. Furthermore, according to Fan, Hu and Tang [33, Theorem 2.4] together with Doob's maximal inequality for martingales, we easily derive assertion (iii). Finally, in view of Remark 2.2, assertion (iv) follows from Hu and Tang [42, Theorem 3.1] and Buckdahn, Hu and Tang [9, Theorem 2.5]. The reader is also referred to Fan and Hu [31], O, Kim and Pak [50] and Fan, Hu and Tang [34] for more details. The proof is complete. $\square$

## 3. Main result

### 3.1. Statement of the main result

In the rest of this paper, we always assume that the random core function

$$
f(\omega,t,q):\Omega\times[0,T]\times\mathbb{R}^d\to\mathbb{R}_+\cup\{+\infty\}
$$

is $(\mathcal{F}_t)$-progressively measurable for each $q\in\mathbb{R}^d$, and that $f$ satisfies the following assumption:

**(A0)** $d\mathbb{P}\times dt$-a.e., $f(\omega,t,\cdot)$ is LSC and convex, and there exists an $(\mathcal{F}_t)$-progressively measurable $\mathbb{R}^d$-valued process $(\bar q_t)_{t\in[0,T]}$ such that $d\mathbb{P}\times dt$-a.e., $f(\omega,t,\bar q_t(\omega))=0$.

In particular, if $d\mathbb{P}\times dt$-a.e., $f(\omega,t,\cdot)$ is a convex function taking values in $\mathbb{R}_+$ and $f(\omega,t,0)\equiv 0$, then assumption (A0) is naturally satisfied.

For each endowment $\xi\in\mathcal{A}(\mathcal{F}_T)$ and random core function $f$, we define the following process space:

$$
Q(\xi,f):=\left\{\begin{array}{l}(q_t)_{t\in[0,T]}\ \text{is an }(\mathcal{F}_t)\text{-progressively measurable }\mathbb{R}^d\text{-valued process}:\\[2mm] \displaystyle\int_0^T|q_s|^2ds<+\infty\ \mathbb{P}\text{-a.s.},\quad \mathbb{E}^{\mathbb{Q}_q}\Big[|\xi|+\int_0^T f(s,q_s)ds\Big]<+\infty,\\[2mm] \text{with }L^q_t:=\exp\Big(\displaystyle\int_0^t q_s\cdot dB_s-\frac12\int_0^t|q_s|^2ds\Big),\ t\in[0,T],\\[2mm] \text{being a uniformly integrable martingale, and }\dfrac{d\mathbb{Q}^q}{d\mathbb{P}}:=L^q_T\end{array}\right\}. \tag{3.1}
$$

In the present paper, we aim to study that under what conditions on the endowment $\xi$ and the random core function $f$, the space $Q(\xi,f)$ is nonempty, the following time-parameterized operator

$$
U_t(\xi):=\underset{q\in Q(\xi,f)}{\operatorname{ess\,inf}}\ \mathbb{E}^{\mathbb{Q}_q}\Big[\xi+\int_t^T f(s,q_s)ds\ \Big|\ \mathcal{F}_t\Big],\qquad t\in[0,T], \tag{3.2}
$$

is well-defined and admits a dual representation via the adapted solution of the following BSDE

$$
Y_t=\xi-\int_t^T g(s,Z_s)ds+\int_t^T Z_s\cdot dB_s,\qquad t\in[0,T], \tag{3.3}
$$

where the generator $g$ of BSDE (3.3) is the Fenchel-Legendre transform of $f$, i.e.,

$$
g(\omega,t,z):=\sup_{q\in\mathbb{R}^d}\big(z\cdot q-f(\omega,t,q)\big),\qquad \forall(\omega,t,z)\in\Omega\times[0,T]\times\mathbb{R}^d, \tag{3.4}
$$

the infimum in (3.2) is attainable, and the operator $\{U_t(\cdot),t\in[0,T]\}$ defined via (3.2) constitutes a dynamic concave utility defined on some linear spaces bigger than $L^\infty(\mathcal{F}_T)$. It is clear from (3.4) and (A0) that $d\mathbb{P}\times dt$-a.e., $g(\omega,t,\cdot)$ is a convex function defined on $\mathbb{R}^d$, $g(\omega,t,0)=0$ and

$$
g(\omega,t,z)\ge z\cdot\bar q_t(\omega)-f(\omega,t,\bar q_t(\omega))=z\cdot\bar q_t(\omega),\qquad \forall z\in\mathbb{R}^d. \tag{3.5}
$$

Furthermore, let us introduce the following assumptions on the core function $f$.

**(A1)** $d\mathbb{P}\times dt$-a.e., $\forall q\in\mathbb{R}^d$, we have $f(\omega,t,q)\ge\dfrac{1}{2\gamma}|q|^2$.

**(A2)** $d\mathbb{P}\times dt$-a.e., $\forall q\in\mathbb{R}^d$, we have $f(\omega,t,q)\ge\gamma^{-\frac{1}{\alpha-1}}|q|^{\alpha^*}$.

**(A3)** $d\mathbb{P}\times dt$-a.e., $\forall q\in\mathbb{R}^d$, we have $f(\omega,t,q)\ge c\exp\Big(\dfrac{2\gamma^{-1}}{\lambda}|q|^{\frac{1}{\lambda}}\Big)-c$.

**(A4)** $d\mathbb{P}\times dt$-a.e., $\forall q\in\mathbb{R}^d$, if $|q|>\gamma$, then $f(\omega,t,q)=+\infty$.

**Remark 3.1.** Any of Assumptions (A1)-(A4) yields that the dual function $g$ of $f$ satisfies that $d\mathbb{P}\times dt$-a.e., $g(\omega,t,z)<+\infty$ for each $z\in\mathbb{R}^d$. Furthermore, in light of (3.5), it can be directly verified that if both (A0) and any one of (A1)-(A3) are satisfied, then $d\mathbb{P}\times dt$-a.e., $\bar q_t(\omega)=0$ and thus $g(\omega,t,z)\ge 0$ for $z\in\mathbb{R}^d$, and that if both (A0) and (A4) are satisfied, then $d\mathbb{P}\times dt$-a.e., $|\bar q_t(\omega)|\le\gamma$ and thus $g(\omega,t,z)\ge-\gamma|z|$ for $z\in\mathbb{R}^d$.

The main result of the paper is stated as follows.

**Theorem 3.2.** Denote $Y^*:=\sup_{t\in[0,T]}|Y_t|$. We have the following assertions.

(i) Assume that the core function $f$ satisfies (A0) and (A1). Then, the generator $g$ defined in (3.4) satisfies (H0) and (H1) with $h=0$. Moreover, for each $\xi\in\bigcap_{\mu>0}\exp(\mu L)$, BSDE (3.3) admits a unique adapted solution $(Y_t,Z_t)_{t\in[0,T]}$ such that $Y^*\in\bigcap_{\mu>0}\exp(\mu L)$, $(\bar q_t)_{t\in[0,T]}\in Q(\xi,f)$, the process $(U_t(\xi))_{t\in[0,T]}$ defined via (3.2) is well-defined and can be represented as the preceding value process $(Y_t)_{t\in[0,T]}$, and the infimum in (3.2) is achieved at $q_s\in\partial g(s,Z_s)$, $s\in[0,T]$. Consequently, the operator process $\{U_t(\cdot),t\in[0,T]\}$ is a dynamic concave utility on $\bigcap_{\mu>0}\exp(\mu L)$.

(ii) Assertion (i) remains true when (A1) and (H1) are replaced respectively by (A2) and (H2) with $h=0$, and the space $\bigcap_{\mu>0}\exp(\mu L)$ is replaced by $\bigcap_{\mu>0}\exp(\mu L^{\frac{2}{\alpha^*}})$.

(iii) Assertion (i) remains true when (A1) and (H1) are replaced respectively by (A3) and (H3) with $h=C_{c,\gamma,\lambda}$ being a positive constant depending only on $(c,\gamma,\lambda)$, and the space $\bigcap_{\mu>0}\exp(\mu L)$ is replaced by $\bigcup_{\mu>0}L\exp[\mu(\ln L)^{1+2\lambda}]$.

(iv) Assertion (i) remains true when (A1) and (H1) are replaced respectively by (A4) and (H4) with $h=0$, the space $\bigcap_{\mu>0}\exp(\mu L)$ is replaced by $\bigcap_{\bar\mu>0}L\exp[\bar\mu(\ln L)^{\frac12}]$, and the condition $Y^*\in\bigcap_{\mu>0}\exp(\mu L)$ is replaced by the requirement that for each $\bar\mu>0$, the process $\big(|Y_t|\exp(\bar\mu\sqrt{\ln(1+|Y_t|)})\big)_{t\in[0,T]}$ belongs to class (D).

Barrieu and El Karoui [2] and Klöppel and Schweizer [46] linked the exponential utility indifference pricing of a contingent claim to the exponential utility maximization problem, and Faidi, Matoussi and Mnif [30] and Hu, Imkeller and Müller [40] further connected the exponential utility maximization problem to BSDEs with quadratically growing generators appearing in (i) of Proposition 2.3 and (i) of Theorem 3.2. In the same spirit, it is natural to apply the other assertions of Proposition 2.3 and Theorem 3.2 to the utility indifference pricing of a contingent claim.

For the narrative clarity, we depict some key points of Theorem 3.2 in the following Table 1.

**Table 1: Some key points in Theorem 3.2**

| Case of Th 3.2 | Lower bound of $f$ | Growth condition of $g$ | Space for $\xi$ | Underlying reference in Prop. 2.3 |
|:---:|---|---|:---:|:---:|
| (i) | $f(t,q)\ge\dfrac{1}{2\gamma}\vert q\vert^2$ | $\vert g(t,z)\vert\le h_t+\dfrac{\gamma}{2}\vert z\vert^2$ | $\bigcap_{\mu>0}\exp(\mu L)$ | (i) |
| (ii) | $f(t,q)\ge\gamma^{-\frac{1}{\alpha-1}}\vert q\vert^{\alpha^*}$ | $\vert g(t,z)\vert\le h_t+\gamma\vert z\vert^{\alpha}$ | $\bigcap_{\mu>0}\exp(\mu L^{\frac{2}{\alpha^*}})$ | (ii) |
| (iii) | $f(t,q)\ge c\exp\Big(\dfrac{2\gamma^{-1}}{\lambda}\vert q\vert^{\frac{1}{\lambda}}\Big)-c$ | $\vert g(t,z)\vert\le h_t+\gamma\vert z\vert(\ln(e+\vert z\vert))^{\lambda}$ | $\bigcup_{\mu>0}L\exp[\mu(\ln L)^{1+2\lambda}]$ | (iii) |
| (iv) | $f(t,q)=+\infty$ for $\vert q\vert>\gamma$ | $\vert g(t,z)\vert\le h_t+\gamma\vert z\vert$ | $\bigcap_{\bar\mu>0}L\exp[\bar\mu(\ln L)^{\frac12}]$ | (iv) |

### 3.2. Examples and remarks

In this subsection, we are going to present some examples and remarks to illustrate Theorem 3.2 and its applications.

**Example 3.3.** We present the following several examples to illustrate Theorem 3.2. We note that for simplicity, some of the constants $(\gamma,\lambda,c,\alpha)$ are taken as concrete values in these examples.

(i) Let $(\bar q_t)_{t\in[0,T]}$ be an $(\mathcal{F}_t)$-progressively measurable $\mathbb{R}^d$-valued process such that $|\bar q_t|\le\gamma$, $d\mathbb{P}\times dt$-a.e.. Define the core function $f$ as follows: $\forall(\omega,t,q)\in\Omega\times[0,T]\times\mathbb{R}^d$, $f(\omega,t,q):=0$ for $q=\bar q_t(\omega)$ and $f(\omega,t,q):=+\infty$, otherwise. Then the function $f$ satisfies (A0) and (A4). If

$$
\mathbb{E}^{\mathbb{Q}_{\bar q}}\big[|\xi|\big]<+\infty, \tag{3.6}
$$

then

$$
U_t(\xi):=\underset{q\in Q(\xi,f)}{\operatorname{ess\,inf}}\ \mathbb{E}^{\mathbb{Q}_q}\Big[\xi+\int_t^T f(s,q_s)ds\ \Big|\ \mathcal{F}_t\Big]=\mathbb{E}^{\mathbb{Q}_{\bar q}}\big[\xi|\mathcal{F}_t\big],\qquad t\in[0,T]. \tag{3.7}
$$

On the other hand, the function $f$ has the following convex conjugate:

$$
\forall(\omega,t,z)\in\Omega\times[0,T]\times\mathbb{R}^d,\qquad g(\omega,t,z):=\sup_{q\in\mathbb{R}^d}\big(z\cdot q-f(\omega,t,q)\big)=\bar q_t(\omega)\cdot z.
$$

From Girsanov's theorem, we know that when (3.6) is satisfied, the process $(U_t(\xi))_{t\in[0,T]}$ in (3.7) is just the value process $Y$ in the unique adapted solution $(Y_t,Z_t)_{t\in[0,T]}$ of BSDE (3.3) with this generator $g$ such that $(Y_t)_{t\in[0,T]}$ belongs to class (D) under $\mathbb{Q}_{\bar q}$. From Theorem 3.2 (iv), we see that for $\xi\in\bigcap_{\mu>0}L\exp[\mu(\ln L)^{\frac12}]$, the process $(U_t(\xi))_{t\in[0,T]}$ in (3.7) is just the value process $Y$ in the unique adapted solution $(Y_t,Z_t)_{t\in[0,T]}$ of BSDE (3.3) with this $g$ such that for each $\bar\mu>0$, the process $\big(|Y_t|\exp(\bar\mu\sqrt{\ln(1+|Y_t|)})\big)_{t\in[0,T]}$ belongs to class (D).

(ii) Define the core function $f$ as follows: $\forall(\omega,t,q)\in\Omega\times[0,T]\times\mathbb{R}^d$, $f(\omega,t,q):=0$ when $|q|\le\gamma$; otherwise, $f(\omega,t,q):=+\infty$. Then $f$ satisfies (A0) and (A4) with $\bar q_\cdot=0$. For $\xi\in L^2$, we have

$$
U_t(\xi):=\underset{q\in Q(\xi,f)}{\operatorname{ess\,inf}}\ \mathbb{E}^{\mathbb{Q}_q}\Big[\xi+\int_t^T f(s,q_s)ds\ \Big|\ \mathcal{F}_t\Big]=\underset{q_\cdot\in\mathbb{R}^d:\,|q_\cdot|\le\gamma}{\operatorname{ess\,inf}}\ \mathbb{E}^{\mathbb{Q}_{\bar q}}\big[\xi|\mathcal{F}_t\big],\qquad t\in[0,T]. \tag{3.8}
$$

On the other hand, the function $f$ has the following convex conjugate:

$$
\forall(\omega,t,z)\in\Omega\times[0,T]\times\mathbb{R}^d,\qquad g(\omega,t,z):=\sup_{q\in\mathbb{R}^d}\big(z\cdot q-f(\omega,t,q)\big)=\gamma|z|.
$$

From Lemma 3 of Chen and Peng [13], we see that for each $\xi\in L^2$, the process $(U_t(\xi))_{t\in[0,T]}$ in (3.8) is just the value process $(Y_t)_{t\in[0,T]}$ in the unique adapted solution $(Y_t,Z_t)_{t\in[0,T]}$ of BSDE (3.3) with this generator $g$ such that $\mathbb{E}\big[\sup_{t\in[0,T]}|Y_t|^2+\int_0^T|Z_t|^2dt\big]<+\infty$. From Theorem 3.2 (iv), we see that for each $\xi\in\bigcap_{\mu>0}L\exp[\mu(\ln L)^{\frac12}]$, the process $(U_t(\xi))_{t\in[0,T]}$ in (3.8) is just the value process $Y$ in the unique adapted solution $(Y_t,Z_t)_{t\in[0,T]}$ of BSDE (3.3) with this generator $g$ such that for each $\bar\mu>0$, the process $\big(|Y_t|\exp(\bar\mu\sqrt{\ln(1+|Y_t|)})\big)_{t\in[0,T]}$ belongs to class (D).

(iii) Define the core function $f$ as follows: $\forall(\omega,t,q)\in\Omega\times[0,T]\times\mathbb{R}^d$, $f(\omega,t,q):=\dfrac{1}{2\gamma}|q|^2$. Then $f$ satisfies assumptions (A0) and (A1) with $\bar q_\cdot=0$, and it has the following convex conjugate:

$$
\forall(\omega,t,z)\in\Omega\times[0,T]\times\mathbb{R}^d,\qquad g(\omega,t,z):=\sup_{q\in\mathbb{R}^d}\big(z\cdot q-f(\omega,t,q)\big)=\frac{\gamma}{2}|z|^2.
$$

From Briand and Hu [7], we see that for $\xi\in\exp(\gamma L)$, BSDE (3.3) with the above generator $g$ admits a unique adapted solution $(Y_t,Z_t)_{t\in[0,T]}$ such that $\{\exp(\gamma|Y_t|)\}_{t\in[0,T]}$ belongs to class (D), and the process $-Y$ is the well-known dynamic entropic risk measure of $-\xi$ (see Detlefsen and Scandolo [24]): $Y_t=-\dfrac{1}{\gamma}\ln\mathbb{E}\big[\exp(-\gamma\xi)|\mathcal{F}_t\big]$, $t\in[0,T]$. Thus, from Theorem 3.2 (i), we have

$$
U_t(\xi):=\underset{q\in Q(\xi,f)}{\operatorname{ess\,inf}}\ \mathbb{E}^{\mathbb{Q}_q}\Big[\xi+\frac{1}{2\gamma}\int_t^T|q_s|^2ds\ \Big|\ \mathcal{F}_t\Big]=-\frac{1}{\gamma}\ln\mathbb{E}\big[\exp(-\gamma\xi)|\mathcal{F}_t\big],\qquad t\in[0,T]
$$

for $\xi\in\bigcap_{\mu>0}\exp(\mu L)$.

(iv) Define the core function $f$ as follows: $\forall(\omega,t,q)\in\Omega\times[0,T]\times\mathbb{R}^d$, $f(\omega,t,q):=\dfrac12|q|^2$ for $|q|\le\gamma$; otherwise, $f(\omega,t,q):=+\infty$. Then $f$ satisfies (A0) and (A4) with $\bar q_\cdot=0$, and it has the following convex conjugate: $\forall(\omega,t,z)\in\Omega\times[0,T]\times\mathbb{R}^d$,

$$
g(\omega,t,z):=\sup_{q\in\mathbb{R}^d}\big(z\cdot q-f(\omega,t,q)\big)=\begin{cases}\dfrac12|z|^2, & |z|\le\gamma;\\[2mm] \gamma|z|-\dfrac12\gamma^2, & |z|>\gamma,\end{cases}
$$

which satisfies assumptions (H0) and (H4). Thus, if $\xi\in\bigcap_{\mu>0}L\exp[\mu(\ln L)^{\frac12}]$, the conclusions in Theorem 3.2 (iv) can be applied.

(v) Define the core function $f$ as follows: $\forall(\omega,t,q)\in\Omega\times[0,T]\times\mathbb{R}^d$, $f(\omega,t,q):=e^{|q|}-1$. Then $f$ satisfies assumptions (A0) and (A3) with $\bar q_\cdot=0$ and $(c,\gamma,\lambda)=(1,2,1)$, and it has the following convex conjugate: $\forall(\omega,t,z)\in\Omega\times[0,T]\times\mathbb{R}^d$,

$$
g(\omega,t,z):=\sup_{q\in\mathbb{R}^d}\big(z\cdot q-f(\omega,t,q)\big)=|z|(\ln|z|-1)-1,
$$

which satisfies assumptions (H0) and (H3). Thus, if $\xi\in\bigcup_{\mu>0}L\exp[\mu(\ln L)^3]$, then the conclusions in Theorem 3.2 (iii) can be applied.

(vi) Define the core function $f$ as follows: $\forall(\omega,t,q)\in\Omega\times[0,T]\times\mathbb{R}^d$, $f(\omega,t,q):=\dfrac14|q|^4$. Then $f$ satisfies assumptions (A0) and (A2) with $\bar q_\cdot=0$ and $(\alpha,\alpha^*,\gamma)=(\frac43,4,\sqrt[3]{4})$, and it has the following convex conjugate: $\forall(\omega,t,z)\in\Omega\times[0,T]\times\mathbb{R}^d$,

$$
g(\omega,t,z):=\sup_{q\in\mathbb{R}^d}\big(z\cdot q-f(\omega,t,q)\big)=\frac34|z|^{\frac43},
$$

which satisfies assumptions (H0) and (H2). Thus, if $\xi\in\bigcap_{\mu>0}\exp(\mu L^{\frac12})$, then the conclusions in Theorem 3.2 (ii) can be applied.

(vii) Let $d=1$ and define the core function $f$ as follows: $\forall(\omega,t,q)\in\Omega\times[0,T]\times\mathbb{R}$,

$$
f(\omega,t,q):=\begin{cases}+\infty, & q<0;\\[1mm] \dfrac12 q, & 0\le q\le 2;\\[1mm] \dfrac14 q^2, & q>2.\end{cases}
$$

Then $f$ satisfies assumptions (A0) and (A1) with $\bar q_\cdot=0$ and $\gamma=2$, and it has the following convex conjugate: $\forall(\omega,t,z)\in\Omega\times[0,T]\times\mathbb{R}$,

$$
g(\omega,t,z):=\sup_{q\in\mathbb{R}^d}\big(z\cdot q-f(\omega,t,q)\big)=\begin{cases}0, & z<\dfrac12;\\[1mm] 2z-1, & \dfrac12\le z\le 1;\\[1mm] z^2, & z\ge 1,\end{cases}
$$

which satisfies assumptions (H0) and (H1). Thus, if $\xi\in\bigcap_{\mu>0}\exp(\mu L)$, then the conclusions in Theorem 3.2 (i) can be applied.

**Remark 3.4.** We have the following comments on Theorem 3.2.

(i) As stated in the introduction, for the special case of $\xi\in L^\infty$, Assertions (i) and (iv) of Theorem 3.2 are available, respectively, in Delbaen, Hu and Bao [20] when the core function $f$ does not depend on $(\omega,t)$, and in Delbaen, Peng and Rosazza Gianin [23] when $f(t,0)=0$. They extend the latter to possibly unbounded endowments $\xi$ and more general core functions $f$. On the other hand, Assertions (ii) and (iii) of Theorem 3.2 seem to be completely new.

(ii) As stated in the introduction, when the core function $f$ is independent of $(\omega,t)$ such that $f(0)=0$, Theorems 4.5 and 4.6 in Drapeau et al. [27] indicates that if the infimum of $U_0(\xi)$ in (1.5) is attainable within $Q_2$ for $\xi\in A_0(\mathcal{F}_T)$, the dynamic concave utility on $A_0(\mathcal{F}_T)$ has a dual representation as the value process in the unique adapted solution to BSDE (1.3). However, generally speaking, it is hard to verify the attainability of the infimum in (1.5) since the process $L^q_t$ for $q\in Q_2$ is required to be essentially bounded. In Theorem 3.2, in four different cases on $(\xi,f)$, we use the set $Q(\xi,f)$ instead of $Q_2$ so that the infimum in (3.2) is well-defined and attainable.

(iii) Theorem 3.2 illustrates that the dual representation, as the value process in the unique solution of a BSDE, of several class of dynamic concave utilities holds for unbounded endowments and general random core functions, and that the minimizer of the utility can be achieved in suitable set $Q(\xi,f)$. Obviously, since the admissible set $Q(\xi,f)$ is in general of infinite dimension, it is very difficult to directly compute the dynamic concave utility via the definition (3.2). However, Theorem 3.2 enables us to compute the unbounded dynamic concave utilities via solution of BSDEs by numerical algorithms such as Monte Carlo method; see for example Chassagneux and Richou [11] and Chessari et al. [12] for more details.

(iv) Our proof of Theorem 3.2 is enlightened by Delbaen, Hu and Bao [20], Delbaen, Peng and Rosazza Gianin [23] and in particular by Delbaen, Hu and Richou [21], where the Fenchel-Legendre conjugate transform for convex functions and the de la Vallee-Poussin theorem play a crucial role. Moreover, using both inequalities of Young and Gronwall, we establish two useful technical propositions to overcome some essential difficulties. See the next section for details.

(v) In Theorem 3.2, the integrability requirement on $\xi$ does not depend on both constants $\gamma$ and $c$, which is a convenience to the application of Theorem 3.2. In fact, for a given core function $f$, both constants $\gamma$ and $c$ can be chosen so that one of Assumptions (A1)-(A4) is satisfied for $f$.

(vi) The space $L^p$ ($p>1$) is smaller than $\bigcap_{\mu>0}L\exp[\mu(\ln L)^{\frac12}]$ and larger than $\bigcup_{\mu>0}L\exp[\mu(\ln L)^{1+2\lambda}]$. It would be interesting to give some appropriate growth conditions on the core function $f$, which are weaker than (A4) and stronger than (A3), such that the dual representation in Theorem 3.2 holds for endowment $\xi\in L^2$ or $\xi\in L^p$ for some $p>1$. The existence of such conditions remains an open question.

(vii) If the generator $g$ of BSDE (3.3) also depends on the value process and is decreasing in it, then by (3.3) we can define a cash-subadditive risk measure as in El Karoui and Ravanelli [29]. The dynamic cash-subadditive risk measure was studied in Drapeau et al. [27], Rosazza Gianin and Zullino [54] and Laeven, Rosazza Gianin and Zullino [48]. However, unbounded dynamic convex risk measures (concave utilities) with the cash-subadditivity still remains to be studied.

## 4. Proof of Theorem 3.2

### 4.1. Two auxiliary propositions

We first establish two auxiliary technical propositions, which are interesting in their own right. First of all, let us recall the known Young inequality. Let $f:\mathbb{R}_+\to\mathbb{R}_+$ be a strictly increasing continuous function with $f(0)=0$, and $g$ be the inverse function of $f$. Then, we have

$$
xy\le\int_0^x f(s)ds+\int_0^y g(s)ds\le xf(x)+yg(y),\qquad \forall x,y\ge 0. \tag{4.1}
$$

Based on this elementary inequality, we easily prove the following

**Proposition 4.1.** Let $\mu,\delta>0$ be two arbitrarily given positive constants. Then, we have

$$
xy\le x\exp\Big(\frac{x^\delta}{\mu^\delta}\Big)+\mu y(\ln(1+y))^{\frac{1}{\delta}},\qquad \forall x,y\ge 0 \tag{4.2}
$$

and

$$
xy\le x\exp\Big(\frac{(\ln(1+x))^\delta}{\mu^\delta}\Big)+y\exp\Big(\mu(\ln(1+y))^{\frac{1}{\delta}}\Big),\qquad \forall x,y\ge 0. \tag{4.3}
$$

Furthermore, for each $q>1$ and $\varepsilon>0$, there exists a constant $C_{q,\varepsilon,\mu,\delta}>0$ depending only on $(q,\varepsilon,\mu,\delta)$ such that

$$
xy\le\varepsilon\exp\Big(\frac{qx^\delta}{\mu^\delta}\Big)+\mu y(\ln(1+y))^{\frac{1}{\delta}}+C_{q,\varepsilon,\mu,\delta},\qquad \forall x,y\ge 0 \tag{4.4}
$$

and in the case of $\delta>1$,

$$
xy\le\varepsilon\exp\Big(\frac{q(\ln(1+x))^\delta}{\mu^\delta}\Big)+y\exp\Big(\mu(\ln(1+y))^{\frac{1}{\delta}}\Big)+C_{q,\varepsilon,\mu,\delta},\qquad \forall x,y\ge 0. \tag{4.5}
$$

In particular, we have

$$
xy\le\mu\exp\Big(\frac{x}{\mu}\Big)+\mu y\ln(1+y),\qquad \forall x,y\ge 0, \tag{4.6}
$$

and for each $q>1$, there exists a constant $\bar C_{\mu,q}>0$ depending only on $(\mu,q)$ such that

$$
y\exp(x)\le\bar C_{\mu,q}\exp\Big(\frac{qx^2}{\mu^2}\Big)+y\exp\Big(\mu\sqrt{\ln(1+y)}\Big),\qquad \forall x,y\ge 0. \tag{4.7}
$$

In addition, for $\delta>1$, we have

$$
xy\le\mu x^\delta+\frac{1}{\mu^{\frac{1}{\delta-1}}}y^{\delta^*},\qquad \forall x,y\ge 0, \tag{4.8}
$$

where $\delta^*:=\delta/(\delta-1)$ is the conjugate of $\delta$, i.e., $1/\delta+1/\delta^*=1$.

*Proof.* Inequalities (4.2) and (4.3) follow immediately by picking

$$
f(x)=\exp\Big(\frac{x^\delta}{\mu^\delta}\Big)-1\qquad\text{and}\qquad f(x)=\exp\Big(\frac{(\ln(1+x))^\delta}{\mu^\delta}\Big)-1,
$$

respectively, in (4.1). Observe that for each $q>1$ and $\varepsilon>0$, we have

$$
\lim_{x\to+\infty}\frac{\varepsilon\exp\Big(\frac{(q-1)x^\delta}{\mu^\delta}\Big)}{x}=+\infty,\quad \forall\delta>0
$$

and

$$
\lim_{x\to+\infty}\frac{\varepsilon\exp\Big(\frac{(q-1)(\ln(1+x))^\delta}{\mu^\delta}\Big)}{x}=+\infty,\quad \forall\delta>1.
$$

Then, there exists a constant $k_{q,\varepsilon,\mu,\delta}>0$ depending only on $(q,\mu,\delta,\varepsilon)$ such that for each $x\ge k_{q,\varepsilon,\mu,\delta}$,

$$
x\le\varepsilon\exp\Big(\frac{(q-1)x^\delta}{\mu^\delta}\Big),\quad \forall\delta>0
$$

and

$$
x\le\varepsilon\exp\Big(\frac{(q-1)(\ln(1+x))^\delta}{\mu^\delta}\Big),\quad \forall\delta>1.
$$

Thus, the desired inequalities (4.4) and (4.5) follow immediately from (4.2) and (4.3) together with the last two inequalities. By picking $f(x)=\exp(\frac{x}{\mu})-1$ in (4.1), we have (4.6). Furthermore, note that for each $q>1$ and $x\ge 0$, we have $0\le\ln(1+\exp(x))-\ln(\exp(x))=\ln(1+\exp(-x))\le\ln 2$,

$$
(\ln(1+\exp(x)))^2\le(\ln 2+x)^2\le\Big(1+\frac{2}{q-1}\Big)(\ln 2)^2+\frac{q+1}{2}x^2
$$

and

$$
\exp(x)\le\exp\Big(\frac{q-1}{2\mu^2}x^2+\frac{\mu^2}{2(q-1)}\Big).
$$

By letting $\exp(x)$ instead of $x$ and $\delta=2$ in (4.3), inequality (4.7) follows immediately by picking

$$
\bar C_{\mu,q}:=\exp\Big(\frac{\mu^2}{2(q-1)}+\frac{(q+1)(\ln 2)^2}{(q-1)\mu^2}\Big).
$$

Finally, by picking $f(x)=\mu x^{\delta-1}$ in (4.1), we get (4.8). The proof is then complete. $\square$

**Remark 4.2.** We make the following remarks regarding several inequalities in Proposition 4.1.

(i) Inequality (4.6) can be compared to the well-known Fenchel inequality:

$$
xy\le\exp(x)+y(\ln y-1),\qquad \forall x\in\mathbb{R},\ \forall y>0. \tag{4.9}
$$

It is easy to check that the inequality (4.6) plays the same role as (4.9) in [21] and [22].

(ii) Inequality (4.7) can be compared to the following one

$$
y\exp(x)\le\exp\Big(\frac{x^2}{\mu^2}\Big)+\exp(\mu^2)y\exp\Big(\mu\sqrt{\ln(1+y)}\Big),\qquad \forall x\in\mathbb{R},\ \forall y\ge 0,\ \forall\mu>0, \tag{4.10}
$$

which comes from Lemma 2.4 in Hu and Tang [42]. Note that the claim of $\mu>\gamma\sqrt{2T}$ for some certain positive constant $\gamma>0$ is equivalent to that of $\mu>q\gamma\sqrt{2T}$ for some suitable constant $q>1$. It is not hard to verify that (4.7) plays the same role as (4.10) in [42], [9], [31], [50] and [33].

(iii) Inequality (4.8) can be compared to the classical Young inequality

$$
xy\le\frac{1}{\delta}x^\delta+\frac{1}{\delta^*}y^{\delta^*},\qquad \forall x,y\ge 0,\ \forall\delta>1. \tag{4.11}
$$

It seems to be more convenient to use (4.8) than (4.11).

By Gronwall's inequality, we have

**Proposition 4.3.** Let $(q_t)_{t\in[0,T]}$ be an $(\mathcal{F}_t)$-progressively measurable $\mathbb{R}^d$-valued process such that $\mathbb{P}$-a.s., $\int_0^T|q_s|^2ds<+\infty$. Define its stochastic exponential by $L^q_t:=\exp\big(\int_0^t q_s\cdot dB_s-\frac12\int_0^t|q_s|^2ds\big)$, $t\in[0,T]$. Then, we have

$$
\mathbb{E}\big[L^q_T\ln(1+L^q_T)\big]\le\frac12\mathbb{E}\Big[\int_0^T L^q_t|q_t|^2dt\Big]+\ln 2 \tag{4.12}
$$

and

$$
\mathbb{E}\Big[L^q_T\big[\ln(1+L^q_T)\big]^{\frac{\alpha^*}{2}}\Big]\le C_{\alpha,T}\,\mathbb{E}\Big[\int_0^T L^q_t|q_t|^{\alpha^*}dt\Big]+C_{\alpha,T}, \tag{4.13}
$$

where $C_{\alpha,T}$ is a positive constant depending only on $(\alpha,T)$, and $\alpha^*$ is the conjugate of $\alpha$. Furthermore, for each $\mu,\varepsilon>0$, there exists a positive constant $\tilde C_{\mu,\varepsilon,\gamma,\lambda,T}>0$ depending only on $(\mu,\varepsilon,\gamma,\lambda,T)$ such that

$$
\mathbb{E}\Big[L^q_T\exp\Big(\mu\big[\ln(1+L^q_T)\big]^{\frac{1}{1+2\lambda}}\Big)\Big]\le\varepsilon\,\mathbb{E}\Big[\int_0^T L^q_t\exp\Big(\frac{2\gamma^{-1}}{\lambda}|q_t|^{\frac{1}{\lambda}}\Big)dt\Big]+\tilde C_{\mu,\varepsilon,\gamma,\lambda,T}. \tag{4.14}
$$

*Proof.* It suffices to consider the case that those terms in the right hand side of (4.12)-(4.14) are finite. Note that

$$
dL^q_t=L^q_tq_t\cdot dB_t,\qquad t\in[0,T]. \tag{4.15}
$$

We first verify (4.12). Define the test function $l(x)=x\ln(1+x)$, $x>0$. Then, for $x>0$, we have

$$
l'(x)=\ln(1+x)+\frac{x}{1+x}>0\qquad\text{and}\qquad 0<l''(x)=\frac{1}{1+x}+\frac{1}{(1+x)^2}<\frac{1}{x}.
$$

It then follows from Ito's formula that, in light of (4.15),

$$
dl(L^q_t)=l'(L^q_t)L^q_tq_t\cdot dB_t+\frac12l''(L^q_t)(L^q_t)^2|q_t|^2dt\le l'(L^q_t)L^q_tq_t\cdot dB_t+\frac12L^q_t|q_t|^2dt,\quad t\in[0,T]. \tag{4.16}
$$

For each $n\ge 1$, define the following $(\mathcal{F}_t)$-stopping time:

$$
\tau_n:=\inf\Big\{t\ge 0:\ \int_0^t\big(l'(L^q_s)L^q_s\big)^2|q_s|^2ds\ge n\Big\}\wedge T.
$$

Since

$$
\int_0^T\big(l'(L^q_s)L^q_s\big)^2|q_s|^2ds\le\sup_{t\in[0,T]}\big(l'(L^q_t)L^q_t\big)^2\int_0^T|q_s|^2ds<+\infty\quad \mathbb{P}\text{-a.s.},
$$

it follows that $\tau_n\to T$ as $n$ tends to infinity. By (4.16) we deduce that for each $n\ge 1$,

$$
\mathbb{E}\big[l(L^q_{\tau_n})\big]-\ln 2\le\frac12\mathbb{E}\Big[\int_0^{\tau_n}L^q_t|q_t|^2dt\Big].
$$

By sending $n$ to infinity in the last inequality and using Fatou's lemma, we can easily obtain (4.12).

We now prove (4.13). Define the test function $\bar l(x)=(e+x)[\ln(e+x)]^{\frac{\alpha^*}{2}}$, $x\in\mathbb{R}_+$. Then, for $x\in\mathbb{R}_+$, we have

$$
\bar l'(x)=[\ln(e+x)]^{\frac{\alpha^*}{2}}+\frac{\alpha^*}{2}[\ln(e+x)]^{\frac{\alpha^*}{2}-1}>0
$$

and

$$
0<\bar l''(x)=\frac{\alpha^*}{2}[\ln(e+x)]^{\frac{\alpha^*}{2}-1}\frac{1}{e+x}+\frac{\alpha^*(\alpha^*-2)}{4}[\ln(e+x)]^{\frac{\alpha^*}{2}-2}\frac{1}{e+x}<\frac{(\alpha^*)^2}{4}\frac{[\ln(e+x)]^{\frac{\alpha^*}{2}-1}}{x}.
$$

Furthermore, for $x,y\in\mathbb{R}_+$, by Young's inequality we get

$$
[\ln(e+x)]^{\frac{\alpha^*}{2}-1}y^2=\Big([\ln(e+x)]^{\frac{\alpha^*}{2}}\Big)^{\frac{\alpha^*-2}{\alpha^*}}\big(y^{\alpha^*}\big)^{\frac{2}{\alpha^*}}\le\frac{\alpha^*-2}{\alpha^*}[\ln(e+x)]^{\frac{\alpha^*}{2}}+\frac{2}{\alpha^*}y^{\alpha^*}.
$$

It then follows from Ito's formula that for each $t\in[0,T]$,

$$
\begin{aligned}
d\bar l(L^q_t)&=\bar l'(L^q_t)L^q_tq_t\cdot dB_t+\frac12\bar l''(L^q_t)(L^q_t)^2|q_t|^2dt\\
&\le\bar l'(L^q_t)L^q_tq_t\cdot dB_t+L^q_t\Big(\frac18\alpha^*(\alpha^*-2)[\ln(e+L^q_t)]^{\frac{\alpha^*}{2}}+\frac{\alpha^*}{4}|q_t|^{\alpha^*}\Big)dt\\
&\le\bar l'(L^q_t)L^q_tq_t\cdot dB_t+\Big(\frac18\alpha^*(\alpha^*-2)\bar l(L^q_t)+\frac{\alpha^*}{4}L^q_t|q_t|^{\alpha^*}\Big)dt.
\end{aligned} \tag{4.17}
$$

For each $n\ge 1$, define the following $(\mathcal{F}_t)$-stopping time:

$$
\tau_n:=\inf\Big\{t\ge 0:\ \int_0^t\big(\bar l'(L^q_s)L^q_s\big)^2|q_s|^2ds\ge n\Big\}\wedge T.
$$

Since

$$
\int_0^T\big(\bar l'(L^q_s)L^q_s\big)^2|q_s|^2ds\le\sup_{t\in[0,T]}\big(\bar l'(L^q_t)L^q_t\big)^2\int_0^T|q_s|^2ds<+\infty\quad \mathbb{P}\text{-a.s.},
$$

it follows that $\tau_n\to T$ as $n$ tends to infinity. By (4.17), we deduce that for each $n\ge 1$ and $t\in[0,T]$,

$$
\begin{aligned}
\mathbb{E}\big[\bar l(L^q_{t\wedge\tau_n})\big]-e&\le\frac18\alpha^*(\alpha^*-2)\mathbb{E}\Big[\int_0^{t\wedge\tau_n}\bar l(L^q_s)ds\Big]+\frac{\alpha^*}{4}\mathbb{E}\Big[\int_0^{t\wedge\tau_n}L^q_s|q_s|^{\alpha^*}ds\Big]\\
&\le\frac18\alpha^*(\alpha^*-2)\int_0^t\mathbb{E}\big[\bar l(L^q_{s\wedge\tau_n})\big]ds+\frac{\alpha^*}{4}\mathbb{E}\Big[\int_0^T L^q_s|q_s|^{\alpha^*}ds\Big].
\end{aligned}
$$

Applying Gronwall's inequality to the last inequality yields that for each $n\ge 1$,

$$
\mathbb{E}\big[\bar l(L^q_{t\wedge\tau_n})\big]\le\Big(\frac{\alpha^*}{4}\mathbb{E}\Big[\int_0^T L^q_s|q_s|^{\alpha^*}ds\Big]+e\Big)\exp\Big(\frac18\alpha^*(\alpha^*-2)t\Big),\qquad t\in[0,T].
$$

By letting $t=T$ and sending $n$ to infinity in the last inequality, and then by using Fatou's lemma, we can obtain the desired inequality (4.13).

Finally, we verify (4.14). Given $\mu>0$ and define the test function $\tilde l(x)=(\tilde k+x)\exp\big(\mu[\ln(\tilde k+x)]^{\frac{1}{1+2\lambda}}\big)$, $x\in\mathbb{R}_+$, where $\tilde k$ is a fixed positive constant large enough such that for $x\in\mathbb{R}_+$,

$$
\tilde l'(x)=\tilde l(x)\frac{\frac{\mu}{1+2\lambda}+[\ln(\tilde k+x)]^{\frac{2\lambda}{1+2\lambda}}}{(\tilde k+x)[\ln(\tilde k+x)]^{\frac{2\lambda}{1+2\lambda}}}>0
$$

and

$$
\begin{aligned}
0<\tilde l''(x)&=\tilde l(x)\frac{\frac{\mu}{1+2\lambda}\big[\ln(\tilde k+x)+\frac{\mu}{1+2\lambda}[\ln(\tilde k+x)]^{\frac{1}{1+2\lambda}}-\frac{2\lambda}{1+2\lambda}\big]}{(\tilde k+x)^2[\ln(\tilde k+x)]^{\frac{1+4\lambda}{1+2\lambda}}}\\
&<\frac{2\mu}{1+2\lambda}\frac{\exp\big(\mu[\ln(\tilde k+x)]^{\frac{1}{1+2\lambda}}\big)}{x[\ln(\tilde k+x)]^{\frac{2\lambda}{1+2\lambda}}}.
\end{aligned} \tag{4.18}
$$

Furthermore, it follows from (4.2) with $(\mu,\delta)=(\gamma^2,\frac{1}{2\lambda})$ that there exists a positive constant $\bar k_{\lambda,\gamma}$ depending only on $\lambda$ such that for $x>1$ and $y\ge 0$,

$$
xy\le y\exp\Big(\gamma^{-\frac{1}{\lambda}}y^{\frac{1}{2\lambda}}\Big)+\gamma^2x[\ln(1+x)]^{2\lambda}\le 2\gamma^2x(\ln x)^{2\lambda}+y\exp\Big(\gamma^{-\frac{1}{\lambda}}y^{\frac{1}{2\lambda}}\Big)+\bar k_{\lambda,\gamma},
$$

and then for $x,y\in\mathbb{R}_+$ we have, in light of $\tilde k$ being large enough,

$$
\begin{aligned}
&\exp\Big(\mu[\ln(\tilde k+x)]^{\frac{1}{1+2\lambda}}\Big)[\ln(\tilde k+x)]^{\frac{2\lambda}{1+2\lambda}}y^2\\
&\le 2\gamma^2\exp\Big(\mu[\ln(\tilde k+x)]^{\frac{1}{1+2\lambda}}\Big)[\ln(\tilde k+x)]^{\frac{2\lambda}{1+2\lambda}}\Big(\mu[\ln(\tilde k+x)]^{\frac{1}{1+2\lambda}}\Big)^{2\lambda}+y^2\exp\Big(\gamma^{-\frac{1}{\lambda}}y^{\frac{1}{\lambda}}\Big)+\bar k_{\lambda,\gamma}\\
&=2\gamma^2\mu^{2\lambda}\exp\Big(\mu[\ln(\tilde k+x)]^{\frac{1}{1+2\lambda}}\Big)+y^2\exp\Big(\gamma^{-\frac{1}{\lambda}}y^{\frac{1}{\lambda}}\Big)+\bar k_{\lambda,\gamma}.
\end{aligned} \tag{4.19}
$$

It then follows from Ito's formula together with (4.18) and (4.19) that for each $t\in[0,T]$,

$$
\begin{aligned}
d\tilde l(L^q_t)&=\tilde l'(L^q_t)L^q_tq_t\cdot dB_t+\frac12\tilde l''(L^q_t)(L^q_t)^2|q_t|^2dt\le\tilde l'(L^q_t)L^q_tq_t\cdot dB_t\\
&\quad+\frac{\mu L^q_t}{1+2\lambda}\Big(2\gamma^2\mu^{2\lambda}\exp\Big(\mu[\ln(k+L^q_t)]^{\frac{1}{1+2\lambda}}\Big)+|q_t|^2\exp\Big(\gamma^{-\frac{1}{\lambda}}|q_t|^{\frac{1}{\lambda}}\Big)+\bar k_{\lambda,\gamma}\Big)dt\\
&\le\tilde l'(L^q_t)L^q_tq_t\cdot dB_t+\frac{\mu}{1+2\lambda}\Big(2\gamma^2\mu^{2\lambda}\tilde l(L^q_t)+L^q_t|q_t|^2\exp\Big(\gamma^{-\frac{1}{\lambda}}|q_t|^{\frac{1}{\lambda}}\Big)+L^q_t\bar k_{\lambda,\gamma}\Big)dt.
\end{aligned} \tag{4.20}
$$

For $n\ge 1$, define the following $(\mathcal{F}_t)$-stopping time

$$
\tau_n:=\inf\Big\{t\ge 0:\ \int_0^t\big(\tilde l'(L^q_s)L^q_s\big)^2|q_s|^2ds\ge n\Big\}\wedge T.
$$

Since

$$
\int_0^T\big(\tilde l'(L^q_s)L^q_s\big)^2|q_s|^2ds\le\sup_{t\in[0,T]}\big(\tilde l'(L^q_t)L^q_t\big)^2\int_0^T|q_s|^2ds<+\infty\quad \mathbb{P}\text{-a.s.},
$$

it follows that $\tau_n\to T$ as $n$ tends to infinity. We deduce from (4.20) that for $n\ge 1$ and $t\in[0,T]$,

$$
\begin{aligned}
\mathbb{E}\big[\tilde l(L^q_{t\wedge\tau_n})\big]&-\tilde k\exp\big(\mu(\ln\tilde k)^{\frac{1}{1+2\lambda}}\big)\\
&\le\frac{2\gamma^2\mu^{2\lambda+1}}{1+2\lambda}\mathbb{E}\Big[\int_0^{t\wedge\tau_n}\tilde l(L^q_s)ds\Big]+\frac{\mu}{1+2\lambda}\mathbb{E}\Big[\int_0^{t\wedge\tau_n}L^q_s|q_s|^2\exp\Big(\gamma^{-\frac{1}{\lambda}}|q_s|^{\frac{1}{\lambda}}\Big)ds\Big]\\
&\quad+\frac{\mu\bar k_{\lambda,\gamma}T}{1+2\lambda}\\
&\le\frac{2\gamma^2\mu^{2\lambda+1}}{1+2\lambda}\int_0^t\mathbb{E}\big[\tilde l(L^q_{s\wedge\tau_n})\big]ds+\frac{\mu}{1+2\lambda}\mathbb{E}\Big[\int_0^T L^q_s|q_s|^2\exp\Big(\gamma^{-\frac{1}{\lambda}}|q_s|^{\frac{1}{\lambda}}\Big)ds\Big]+\frac{\mu\bar k_{\lambda,\gamma}T}{1+2\lambda}.
\end{aligned}
$$

Applying Gronwall's inequality to the last inequality, we have for each $n\ge 1$,

$$
\mathbb{E}\big[\tilde l(L^q_{t\wedge\tau_n})\big]\le\Big(\frac{\mu}{1+2\lambda}\mathbb{E}\Big[\int_0^T L^q_s|q_s|^2\exp\Big(\gamma^{-\frac{1}{\lambda}}|q_s|^{\frac{1}{\lambda}}\Big)ds\Big]+\frac{\mu\bar k_{\lambda,\gamma}T}{1+2\lambda}+\tilde k\exp\big(\mu(\ln\tilde k)^{\frac{1}{1+2\lambda}}\big)\Big)\exp\Big(\frac{2\gamma^2\mu^{2\lambda+1}}{1+2\lambda}t\Big),
$$

$t\in[0,T]$. Letting $t=T$ and sending $n$ to infinity in the last inequality, and then using Fatou's lemma, we obtain that there exists a positive constant $C_{\mu,\gamma,\lambda,T}>0$ depending only on $(\mu,\gamma,\lambda,T)$ such that

$$
\mathbb{E}\Big[L^q_T\exp\Big(\mu\big[\ln(1+L^q_T)\big]^{\frac{1}{1+2\lambda}}\Big)\Big]\le C_{\mu,\gamma,\lambda,T}\,\mathbb{E}\Big[\int_0^T L^q_s|q_s|^2\exp\Big(\gamma^{-\frac{1}{\lambda}}|q_s|^{\frac{1}{\lambda}}\Big)ds\Big]+C_{\mu,\gamma,\lambda,T}. \tag{4.21}
$$

Since for $\varepsilon>0$,

$$
\lim_{x\to+\infty}\frac{\varepsilon\exp\big(\gamma^{-\frac{1}{\lambda}}|x|^{\frac{1}{\lambda}}\big)}{C_{\mu,\gamma,\lambda,T}x^2}=+\infty,
$$

there exists a positive constant $\bar C_{\varepsilon,\mu,\gamma,\lambda,T}>0$ depending only on $(\varepsilon,\mu,\gamma,\lambda,T)$ such that for $x\in\mathbb{R}_+$,

$$
C_{\mu,\gamma,\lambda,T}x^2\exp\Big(\gamma^{-\frac{1}{\lambda}}|x|^{\frac{1}{\lambda}}\Big)\le\varepsilon\exp\Big(\frac{2\gamma^{-1}}{\lambda}|x|^{\frac{1}{\lambda}}\Big)+\bar C_{\varepsilon,\mu,\gamma,\lambda,T}. \tag{4.22}
$$

The inequality (4.14) follows immediately by combining (4.21) and (4.22). The proof is complete. $\square$

### 4.2. Proof of Assertion (i) of Theorem 3.2

Assume that the core function $f$ satisfies (A0) and (A1), and that

$$
|\xi|\in\bigcap_{\mu>0}\exp(\mu L). \tag{4.23}
$$

First of all, it follows from (A0), (A1) and Remark 3.1 that $d\mathbb{P}\times dt$-a.e., $f(t,\bar q_t)=0$ and $\bar q_t=0$. Then, by (4.23) we have

$$
\mathbb{E}^{\mathbb{Q}_{\bar q}}\Big[|\xi|+\int_0^T f(s,\bar q_s)ds\Big]=\mathbb{E}\big[|\xi|\big]<+\infty, \tag{4.24}
$$

which means that $(\bar q_t)_{t\in[0,T]}\in Q(\xi,f)$, and then the space $Q(\xi,f)$ is nonempty.

Furthermore, we deduce from (A0), (A1) and Remark 3.1 that $d\mathbb{P}\times dt$-a.e., for each $z\in\mathbb{R}^d$,

$$
0\le g(\omega,t,z)=\sup_{q\in\mathbb{R}^d}\big\{z\cdot q-f(\omega,t,q)\big\}\le\sup_{q\in\mathbb{R}^d}\Big\{z\cdot q-\frac{1}{2\gamma}|q|^2\Big\}\le\frac{\gamma}{2}|z|^2,
$$

which yields that the generator $g$ defined in (3.4) satisfies assumptions (H0) and (H1) with $h_\cdot\equiv 0$. Then we see from (i) of Proposition 2.3 and (4.23) that BSDE (3.3) admits a unique adapted solution $(Y_t,Z_t)_{t\in[0,T]}$ such that

$$
\sup_{t\in[0,T]}|Y_t|\in\bigcap_{\mu>0}\exp(\mu L). \tag{4.25}
$$

To show the dual representation, we need to further verify that $U_t(\xi)=Y_t$ for each $t\in[0,T]$, where $U_t(\xi)$ is defined in (3.2). We first prove that for each $(q_t)_{t\in[0,T]}\in Q(\xi,f)$, it holds that

$$
\mathbb{E}^{\mathbb{Q}_q}\Big[\xi+\int_t^T f(s,q_s)ds\ \Big|\ \mathcal{F}_t\Big]\ge Y_t,\qquad t\in[0,T]. \tag{4.26}
$$

According to (A0) and (3.4), by the dual representation of a convex function, we know that

$$
f(\omega,t,q)=\sup_{z\in\mathbb{R}^d}\big(z\cdot q-g(\omega,t,z)\big),\qquad \forall(\omega,t,q)\in\Omega\times[0,T]\times\mathbb{R}^d. \tag{4.27}
$$

For each $n\ge 1$ and $t\in[0,T]$, define the following stopping time:

$$
\tau^t_n:=\inf\Big\{s\ge t:\ \int_t^s|Z_u|^2du\ge n\Big\}\wedge T. \tag{4.28}
$$

It follows from (3.3) and (4.27) that for each $n\ge 1$,

$$
\begin{aligned}
Y_t&=Y_{\tau^t_n}-\int_t^{\tau^t_n}g(s,Z_s)ds+\int_t^{\tau^t_n}Z_s\cdot dB_s\\
&=Y_{\tau^t_n}+\int_t^{\tau^t_n}\big(Z_s\cdot q_s-g(s,Z_s)\big)ds+\int_t^{\tau^t_n}Z_s\cdot dB^q_s\\
&\le Y_{\tau^t_n}+\int_t^{\tau^t_n}f(s,q_s)ds+\int_t^{\tau^t_n}Z_s\cdot dB^q_s,\qquad t\in[0,T],
\end{aligned} \tag{4.29}
$$

where the shifted Brownian motion $B^q_t:=B_t-\int_0^t q_sds$, $t\in[0,T]$ is a standard $d$-dimensional Brownian motion under the new probability measure $\mathbb{Q}^q$ in light of Girsanov's theorem. Taking the mathematical expectation conditioned on $\mathcal{F}_t$ with respect to $\mathbb{Q}^q$ in the last inequality, we obtain that for each $n\ge 1$,

$$
Y_t\le\mathbb{E}^{\mathbb{Q}_q}\Big[Y_{\tau^t_n}+\int_t^{\tau^t_n}f(s,q_s)ds\ \Big|\ \mathcal{F}_t\Big],\qquad t\in[0,T]. \tag{4.30}
$$

On the other hand, by (A1) and (3.1) we have

$$
\frac{1}{2\gamma}\mathbb{E}\Big[\int_0^T L^q_t|q_t|^2dt\Big]=\frac{1}{2\gamma}\mathbb{E}^{\mathbb{Q}_q}\Big[\int_0^T|q_t|^2dt\Big]\le\mathbb{E}^{\mathbb{Q}_q}\Big[\int_0^T f(t,q_t)dt\Big]<+\infty,
$$

which together with (4.12) yields that $\mathbb{E}\big[L^q_T\ln(1+L^q_T)\big]<+\infty$, and then, in light of (4.6) with $\mu=1$ and (4.25), we have

$$
\mathbb{E}^{\mathbb{Q}_q}\Big[\sup_{t\in[0,T]}|Y_t|\Big]=\mathbb{E}\Big[\Big(\sup_{t\in[0,T]}|Y_t|\Big)L^q_T\Big]\le\mathbb{E}\Big[\exp\Big(\sup_{t\in[0,T]}|Y_t|\Big)\Big]+\mathbb{E}\big[L^q_T\ln(1+L^q_T)\big]<+\infty.
$$

Thus, the desired assertion (4.26) follows by sending $n$ to infinity in (4.30) and applying Lebesgue's dominated convergence theorem.

Next, we set $\tilde q_s\in\partial g(s,Z_s)$ for each $s\in[0,T]$ and prove that $(\tilde q_t)_{t\in[0,T]}\in Q(\xi,f)$ and

$$
Y_t=\mathbb{E}^{\mathbb{Q}_{\tilde q}}\Big[\xi+\int_t^T f(s,\tilde q_s)ds\ \Big|\ \mathcal{F}_t\Big],\qquad t\in[0,T]. \tag{4.31}
$$

Since $f(s,\tilde q_s)=Z_s\cdot\tilde q_s-g(s,Z_s)$, by (A1) we have for each $s\in[0,T]$,

$$
g(s,Z_s)\le Z_s\cdot\tilde q_s-\frac{1}{2\gamma}|\tilde q_s|^2\le\gamma|Z_s|^2+\frac{1}{4\gamma}|\tilde q_s|^2-\frac{1}{2\gamma}|\tilde q_s|^2=\gamma|Z_s|^2-\frac{1}{4\gamma}|\tilde q_s|^2,
$$

and then

$$
\int_0^T|\tilde q_s|^2ds\le 4\gamma\int_0^T\big(\gamma|Z_s|^2-g(s,Z_s)\big)ds<+\infty.
$$

Moreover, for each $n\ge 1$, define the following stopping time:

$$
\sigma_n:=\inf\Big\{t\ge 0:\ \int_0^t\big(|Z_s|^2+|\tilde q_s|^2\big)ds\ge n\Big\}\wedge T \tag{4.32}
$$

and define

$$
L^{\tilde q}_t:=\exp\Big(\int_0^t\tilde q_s\cdot dB_s-\frac12\int_0^t|\tilde q_s|^2ds\Big),\quad t\in[0,T]\qquad\text{and}\qquad \frac{d\mathbb{Q}^{\tilde q}_n}{d\mathbb{P}}:=L^{\tilde q}_{\sigma_n}.
$$

Then, $\mathbb{Q}^{\tilde q}_n$ is a probability measure on $(\Omega,\mathcal{F}_T)$ equivalent to $\mathbb{P}$ for each $n\ge 1$. Letting $q_s=\tilde q_s\mathbf{1}_{[0,\sigma_n]}(s)$ in (4.12) of Proposition 4.3, we obtain that for each $n\ge 1$,

$$
\mathbb{E}\big[L^{\tilde q}_{\sigma_n}\ln(1+L^{\tilde q}_{\sigma_n})\big]\le\frac12\mathbb{E}\Big[\int_0^{\sigma_n}L^{\tilde q}_t|\tilde q_t|^2dt\Big]+\ln 2. \tag{4.33}
$$

Note that $f(s,\tilde q_s)=Z_s\cdot\tilde q_s-g(s,Z_s)$. By using a similar argument to (4.29) and (4.30), we can obtain that for each $n\ge 1$,

$$
Y_0=\mathbb{E}^{\mathbb{Q}^{\tilde q}_n}\Big[Y_{\sigma_n}+\int_0^{\sigma_n}f(s,\tilde q_s)ds\Big]. \tag{4.34}
$$

On the other hand, by (A1), (4.6) with $\mu=\frac{1}{2\gamma}$ and (4.33), we deduce that

$$
\begin{aligned}
\mathbb{E}^{\mathbb{Q}^{\tilde q}_n}\Big[Y_{\sigma_n}+\int_0^{\sigma_n}f(s,\tilde q_s)ds\Big]&\ge-\mathbb{E}\big[|Y_{\sigma_n}|L^{\tilde q}_{\sigma_n}\big]+\frac{1}{2\gamma}\mathbb{E}\Big[\Big(\int_0^{\sigma_n}|\tilde q_s|^2ds\Big)L^{\tilde q}_{\sigma_n}\Big]\\
&\ge-\frac{1}{2\gamma}\mathbb{E}\big[\exp\big(2\gamma|Y_{\sigma_n}|\big)\big]-\frac{1}{2\gamma}\mathbb{E}\Big[L^{\tilde q}_{\sigma_n}\ln\big(1+L^{\tilde q}_{\sigma_n}\big)\Big]+\frac{1}{2\gamma}\mathbb{E}\Big[\int_0^{\sigma_n}L^{\tilde q}_s|\tilde q_s|^2ds\Big]\\
&\ge-\frac{1}{2\gamma}\mathbb{E}\Big[\exp\Big(2\gamma\sup_{t\in[0,T]}|Y_t|\Big)\Big]+\frac{1}{4\gamma}\mathbb{E}\Big[\int_0^{\sigma_n}L^{\tilde q}_s|\tilde q_s|^2ds\Big]-\frac{\ln 2}{2\gamma}.
\end{aligned} \tag{4.35}
$$

In light of (4.25), (4.34) and (4.35), there exists a positive constant $C>0$ independent of $n$ such that $\sup_{n\ge 1}\mathbb{E}\big[\int_0^{\sigma_n}L^{\tilde q}_s|\tilde q_s|^2ds\big]\le C$ and then, in light of (4.33),

$$
\sup_{n\ge 1}\mathbb{E}\Big[L^{\tilde q}_{\sigma_n}\ln(1+L^{\tilde q}_{\sigma_n})\Big]\le\frac{C}{2}+\ln 2<+\infty. \tag{4.36}
$$

According to the de la Vallee-Poussin lemma and the last inequality, we deduce that the random variable sequence $(L^{\tilde q}_{\sigma_n})_{n=1}^\infty$ is uniformly integrable, and then $\mathbb{E}[L^{\tilde q}_T]=1$, so $(L^{\tilde q}_t)_{t\in[0,T]}$ is a uniformly integrable martingale. Furthermore, by applying Fatou's lemma and (4.36), we obtain

$$
\mathbb{E}\Big[L^{\tilde q}_T\ln(1+L^{\tilde q}_T)\Big]\le\liminf_{n\to\infty}\mathbb{E}\Big[L^{\tilde q}_{\sigma_n}\ln(1+L^{\tilde q}_{\sigma_n})\Big]<+\infty. \tag{4.37}
$$

To show that $(\tilde q_t)_{t\in[0,T]}\in Q(\xi,f)$, we have to prove that

$$
\mathbb{E}^{\mathbb{Q}_{\tilde q}}\Big[|\xi|+\int_0^T f(s,\tilde q_s)ds\Big]<+\infty. \tag{4.38}
$$

Indeed, by (4.6) with $\mu=1$, (4.23) and (4.37) we have

$$
\mathbb{E}^{\mathbb{Q}_{\tilde q}}\big[|\xi|\big]\le\mathbb{E}\big[\exp(|\xi|)\big]+\mathbb{E}\Big[L^{\tilde q}_T\ln(1+L^{\tilde q}_T)\Big]<+\infty. \tag{4.39}
$$

By a similar computation to (4.29) and (4.30), we deduce that for each $n\ge 1$,

$$
Y_t=\mathbb{E}^{\mathbb{Q}_{\tilde q}}\Big[Y_{\tau^t_n}+\int_t^{\tau^t_n} f(s,\tilde q_s)ds\ \Big|\ \mathcal{F}_t\Big],\qquad t\in[0,T]. \tag{4.40}
$$

Then, in light of (4.40) with $t=0$, (4.6) with $\mu=1$, (4.25) and (4.37), we have

$$
\sup_{n\ge 1}\mathbb{E}^{\mathbb{Q}_{\tilde q}}\Big[\int_0^{\tau^0_n}f(s,\tilde q_s)ds\Big]\le|Y_0|+\mathbb{E}^{\mathbb{Q}_{\tilde q}}\Big[\sup_{t\in[0,T]}|Y_t|\Big]<+\infty,
$$

which together with Fatou's lemma and (4.39) yields (4.38). Sending $n$ to infinity in (4.40) and applying Lebesgue's dominated convergence theorem, we get (4.31).

Finally, note that $U_t(\xi)=Y_t$ for each $t\in[0,T]$. The existence and uniqueness of the adapted solution of BSDE (3.3) satisfying the prescribed integrability along with the related comparison theorem, yield that the operator process $\{U_t(\cdot),t\in[0,T]\}$ defined via (3.2) satisfies (i)-(v) in the introduction and is therefore a dynamic concave utility defined on $\bigcap_{\mu>0}\exp(\mu L)$.

In fact, for a constant $c$, $(Y_t,Z_t)_{t\in[0,T]}:=(c,0)$ is obviously the unique adapted solution of BSDE (3.3) with $\xi=c$ such that $\sup_{t\in[0,T]}|Y_t|\in\bigcap_{\mu>0}\exp(\mu L)$, and thus $U_t(c)\equiv c$. Consequently, we have the preservation of constants.

Second, for $i=1,2$, let $\xi_i\in\bigcap_{\mu>0}\exp(\mu L)$ and $(Y^i_s,Z^i_s)_{s\in[0,T]}$ be the unique solution of BSDE (3.3) with $\xi=\xi_i$ such that $\sup_{s\in[0,T]}|Y^i_s|\in\bigcap_{\mu>0}\exp(\mu L)$. From Briand and Hu [8, Theorem 5], we see that $Y^1_t\ge Y^2_t$ and thus $U_t(\xi_1)\ge U_t(\xi_2)$ for $t\in[0,T]$, if $\xi_1\ge\xi_2$. Therefore, we have the monotonicity.

Third, for $\bar t\in[0,T]$, $\xi\in\bigcap_{\mu>0}\exp(\mu L)$ and $\eta\in\bigcap_{\mu>0}\exp(\mu L)(\mathcal{F}_{\bar t})$, let $(Y_s,Z_s)_{s\in[0,T]}$ be the unique solution of BSDE (3.3) such that $\sup_{s\in[0,T]}|Y_s|\in\bigcap_{\mu>0}\exp(\mu L)$, and $(\bar Y_s,\bar Z_s)_{s\in[0,\bar t]}$ the unique solution of BSDE (3.3) with $(T,\xi)$ being replaced with $(\bar t,\eta)$ such that $\sup_{s\in[0,\bar t]}|\bar Y_s|\in\bigcap_{\mu>0}\exp(\mu L)(\mathcal{F}_{\bar t})$. It is not difficult to verify that

$$
\big(\tilde Y_s,\tilde Z_s\big):=\Big(\bar Y_s\mathbf{1}_{s\in[0,\bar t)}+(Y_s+\eta)\mathbf{1}_{s\in[\bar t,T]},\ \bar Z_s\mathbf{1}_{s\in[0,\bar t)}+Z_s\mathbf{1}_{s\in[\bar t,T]}\Big),\qquad s\in[0,T]
$$

is the unique solution of BSDE (3.3) with $\xi$ being replaced with $\xi+\eta$ such that $\sup_{s\in[0,T]}|\tilde Y_s|\in\bigcap_{\mu>0}\exp(\mu L)$, and therefore, $U_{\bar t}(\xi+\eta)=\tilde Y_{\bar t}=Y_{\bar t}+\eta=U_{\bar t}(\xi)+\eta$. Then, we have the translation invariance.

Fourth, for the notations introduced in the second last paragraph, we have $U_t(\xi_i)=Y^i_t$ for $i=1,2$ and $t\in[0,T]$. Furthermore, for $\theta\in[0,1]$, the pair

$$
(Y_t,Z_t):=\big(\theta Y^1_t+(1-\theta)Y^2_t,\ \theta Z^1_t+(1-\theta)Z^2_t\big),\qquad t\in[0,T]
$$

solves the following BSDE

$$
Y_t=\theta\xi_1+(1-\theta)\xi_2-\int_t^T g(s)ds+\int_t^T Z_s\cdot dB_s,\qquad t\in[0,T], \tag{4.41}
$$

where $g(t):=\theta g(t,Z^1_t)+(1-\theta)g(t,Z^2_t)$ for $t\in[0,T]$. In what follows, let $(\hat Y_t,\hat Z_t)_{t\in[0,T]}$ be the unique solution of BSDE (3.3) with $\xi$ being replaced with $\theta\xi_1+(1-\theta)\xi_2$ such that $\sup_{s\in[0,T]}|\hat Y_s|\in\bigcap_{\mu>0}\exp(\mu L)$, that is

$$
\hat Y_t=\theta\xi_1+(1-\theta)\xi_2-\int_t^T g(s,\hat Z_s)ds+\int_t^T\hat Z_s\cdot dB_s,\qquad t\in[0,T]. \tag{4.42}
$$

Then, $U_t(\theta\xi_1+(1-\theta)\xi_2)=\hat Y_t$ for each $t\in[0,T]$. Since $g$ satisfies assumptions (H0) and (H1), we have

$$
-g(t,Z_t)=-g(t,\theta Z^1_t+(1-\theta)Z^2_t)\ge-\theta g(t,Z^1_t)-(1-\theta)g(t,Z^2_t)=-g(t),\qquad t\in[0,T].
$$

In light of BSDEs (4.41) and (4.42), we have from Briand and Hu [8, Theorem 5] that $\hat Y_t\ge Y_t$ for $t\in[0,T]$, and thus

$$
U_t(\theta\xi_1+(1-\theta)\xi_2)\ge\theta U_t(\xi_1)+(1-\theta)U_t(\xi_2).
$$

Then, we have the concavity.

At last, for each $\bar t\in[0,T]$ and $\xi\in\bigcap_{\mu>0}\exp(\mu L)$, let $(Y_s,Z_s)_{s\in[0,T]}$ be the unique solution of BSDE (3.3) such that $\sup_{s\in[0,T]}|Y_s|\in\bigcap_{\mu>0}\exp(\mu L)$, and $(\bar Y_s,\bar Z_s)_{s\in[0,T]}$ the unique solution of BSDE (3.3) with $\xi$ being replaced with $Y_{\bar t}$ such that $\sup_{s\in[0,T]}|\bar Y_s|\in\bigcap_{\mu>0}\exp(\mu L)$. Then, we have

$$
U_s(\xi)=Y_s\qquad\text{and}\qquad U_s(U_{\bar t}(\xi))=U_s(Y_{\bar t})=\bar Y_s,\qquad s\in[0,\bar t].
$$

Furthermore, let $(\tilde Y_s,\tilde Z_s)_{s\in[0,\bar t]}$ be the unique solution of BSDE (3.3) with $(T,\xi)$ being replaced with $(\bar t,Y_{\bar t})$ such that $\sup_{s\in[0,\bar t]}|\tilde Y_s|\in\bigcap_{\mu>0}\exp(\mu L)(\mathcal{F}_{\bar t})$. Since $g(t,0)=0$ due to (A0) and (3.4), we see from (i) of Proposition 2.3 that

$$
(Y_s,Z_s)=(\tilde Y_s\mathbf{1}_{s\in[0,\bar t]}+Y_s\mathbf{1}_{s\in(\bar t,T]},\ \tilde Z_s\mathbf{1}_{s\in[0,\bar t]}+Z_s\mathbf{1}_{s\in(\bar t,T]}),\qquad s\in[0,T]
$$

and

$$
(\bar Y_s,\bar Z_s)=(\tilde Y_s\mathbf{1}_{s\in[0,\bar t]}+Y_{\bar t}\mathbf{1}_{s\in(\bar t,T]},\ \tilde Z_s\mathbf{1}_{s\in[0,\bar t]}),\qquad s\in[0,T].
$$

Hence, $Y_s=\tilde Y_s=\bar Y_s$ for $s\in[0,\bar t]$. That is to say, $U_s(\xi)=U_s(U_{\bar t}(\xi))$ for each $0\le s\le\bar t\le T$. Then, we have the time consistency. The proof of Assertion (i) of Theorem 3.2 is complete. $\square$

### 4.3. Proof of Assertion (ii) of Theorem 3.2

Assume that the core function $f$ satisfies (A0) and (A2), and that

$$
|\xi|\in\bigcap_{\mu>0}\exp(\mu L^{\frac{2}{\alpha^*}}). \tag{4.43}
$$

First of all, it follows from (A0), (A2) and Remark 3.1 that $d\mathbb{P}\times dt$-a.e., $f(t,\bar q_t)=0$ and $\bar q_t=0$. Moreover, by (4.24) and (4.43) we have $(\bar q_t)_{t\in[0,T]}\in Q(\xi,f)$, and then the space $Q(\xi,f)$ is nonempty.

Furthermore, by virtue of (A0), (A2), Remark 3.1, (3.4) and (4.8) with $\mu=\gamma$ and $\delta=\alpha$ we can deduce that $d\mathbb{P}\times dt$-a.e., for each $z\in\mathbb{R}^d$,

$$
0\le g(\omega,t,z)=\sup_{q\in\mathbb{R}^d}\big\{z\cdot q-f(\omega,t,q)\big\}\le\sup_{q\in\mathbb{R}^d}\Big\{z\cdot q-\gamma^{-\frac{1}{\alpha-1}}|q|^{\alpha^*}\Big\}\le\gamma|z|^\alpha,
$$

which yields that the generator $g$ defined in (3.4) satisfies assumptions (H0) and (H2) with $h_\cdot\equiv 0$. It then follows from (ii) of Proposition 2.3 and (4.43) that BSDE (3.3) admits a unique adapted solution $(Y_t,Z_t)_{t\in[0,T]}$ such that

$$
\sup_{t\in[0,T]}|Y_t|\in\bigcap_{\mu>0}\exp(\mu L^{\frac{2}{\alpha^*}}). \tag{4.44}
$$

To show the dual representation, we need to further verify that $U_t(\xi)=Y_t$ for each $t\in[0,T]$, where $U_t(\xi)$ is defined in (3.2). We first prove that for each $(q_t)_{t\in[0,T]}\in Q(\xi,f)$, it holds that

$$
\mathbb{E}^{\mathbb{Q}_q}\Big[\xi+\int_t^T f(s,q_s)ds\ \Big|\ \mathcal{F}_t\Big]\ge Y_t,\qquad t\in[0,T]. \tag{4.45}
$$

In light of (A0), (3.3) and (3.4), a same computation to those among (4.27)-(4.30) yields that for each $n\ge 1$,

$$
Y_t\le\mathbb{E}^{\mathbb{Q}_q}\Big[Y_{\tau^t_n}+\int_t^{\tau^t_n} f(s,q_s)ds\ \Big|\ \mathcal{F}_t\Big],\qquad t\in[0,T], \tag{4.46}
$$

where the stopping time $\tau^t_n$ is defined in (4.28). On the other hand, by (A2) and (3.1) we have

$$
\gamma^{-\frac{1}{\alpha-1}}\mathbb{E}\Big[\int_0^T L^q_t|q_t|^{\alpha^*}dt\Big]=\gamma^{-\frac{1}{\alpha-1}}\mathbb{E}^{\mathbb{Q}_q}\Big[\int_0^T|q_t|^{\alpha^*}dt\Big]\le\mathbb{E}^{\mathbb{Q}_q}\Big[\int_0^T f(t,q_t)dt\Big]<+\infty,
$$

which together with (4.13) yields that $\mathbb{E}\big[L^q_T[\ln(1+L^q_T)]^{\frac{\alpha^*}{2}}\big]<+\infty$, and then, in light of (4.44) and (4.4) with $(\varepsilon,q,\mu,\delta)=(1,2,1,\frac{2}{\alpha^*})$, we have

$$
\mathbb{E}^{\mathbb{Q}_q}\Big[\sup_{t\in[0,T]}|Y_t|\Big]=\mathbb{E}\Big[\Big(\sup_{t\in[0,T]}|Y_t|\Big)L^q_T\Big]\le\mathbb{E}\Big[\exp\Big\{2\Big(\sup_{t\in[0,T]}|Y_t|\Big)^{\frac{2}{\alpha^*}}\Big\}\Big]+\mathbb{E}\Big[L^q_T\big[\ln(1+L^q_T)\big]^{\frac{\alpha^*}{2}}\Big]+\tilde C_\alpha<+\infty,
$$

where $\tilde C_\alpha$ is a positive constant depending only on $\alpha$. Thus, the desired assertion (4.45) follows by sending $n$ to infinity in (4.46) and applying Lebesgue's dominated convergence theorem.

Next, we set $\tilde q_s\in\partial g(s,Z_s)$ for each $s\in[0,T]$ and prove that $(\tilde q_t)_{t\in[0,T]}\in Q(\xi,f)$ and

$$
Y_t=\mathbb{E}^{\mathbb{Q}_{\tilde q}}\Big[\xi+\int_t^T f(s,\tilde q_s)ds\ \Big|\ \mathcal{F}_t\Big],\qquad t\in[0,T]. \tag{4.47}
$$

Since $f(s,\tilde q_s)=Z_s\cdot\tilde q_s-g(s,Z_s)$, by (A2) and (4.8) with $\mu=2^{\alpha-1}\gamma$ and $\delta=\alpha$ we have for each $s\in[0,T]$,

$$
g(s,Z_s)\le Z_s\cdot\tilde q_s-\gamma^{-\frac{1}{\alpha-1}}|\tilde q_s|^{\alpha^*}\le 2^{\alpha-1}\gamma|Z_s|^\alpha+\frac{1}{2}\gamma^{-\frac{1}{\alpha-1}}|\tilde q_s|^{\alpha^*}-\gamma^{-\frac{1}{\alpha-1}}|\tilde q_s|^{\alpha^*},
$$

and then, in light of the basic assumption of $1<\alpha<2<\alpha^*$,

$$
\int_0^T|\tilde q_s|^2ds\le\int_0^T\big(1+|\tilde q_s|^{\alpha^*}\big)ds\le T+2\gamma^{\frac{1}{\alpha-1}}\int_0^T\Big[2^{\alpha-1}\gamma\big(1+|Z_s|^2\big)-g(s,Z_s)\Big]ds<+\infty.
$$

Moreover, by letting $q_s=\tilde q_s\mathbf{1}_{[0,\sigma_n]}(s)$ in (4.13) of Proposition 4.3, we can conclude that there exists a positive constant $C_{\alpha,T}$ depending only on $(\alpha,T)$ such that for each $n\ge 1$,

$$
\mathbb{E}\Big[L^{\tilde q}_{\sigma_n}\big[\ln(1+L^{\tilde q}_{\sigma_n})\big]^{\frac{\alpha^*}{2}}\Big]\le C_{\alpha,T}\,\mathbb{E}\Big[\int_0^{\sigma_n}L^{\tilde q}_t|\tilde q_t|^{\alpha^*}dt\Big]+C_{\alpha,T}, \tag{4.48}
$$

where the stopping time $\sigma_n$ is defined in (4.32). In light of (3.3) together with the fact that $f(s,\tilde q_s)=Z_s\cdot\tilde q_s-g(s,Z_s)$, by an identical analysis to (4.34) we obtain that for each $n\ge 1$,

$$
Y_0=\mathbb{E}^{\mathbb{Q}^{\tilde q}_n}\Big[Y_{\sigma_n}+\int_0^{\sigma_n}f(s,\tilde q_s)ds\Big]. \tag{4.49}
$$

On the other hand, applying assumption (A2), inequality (4.4) with $(\varepsilon,q,\delta,\mu)=(1,2,\frac{2}{\alpha^*},\frac12 C_{\alpha,T}^{-1}\gamma^{-\frac{1}{\alpha-1}})$ and inequality (4.48), we obtain that there exists a $\bar C_{\alpha,\gamma,T}>0$ depending only on $(\alpha,\gamma,T)$ such that

$$
\begin{aligned}
\mathbb{E}^{\mathbb{Q}^{\tilde q}_n}\Big[Y_{\sigma_n}+\int_0^{\sigma_n}f(s,\tilde q_s)ds\Big]&\ge-\mathbb{E}\big[|Y_{\sigma_n}|L^{\tilde q}_{\sigma_n}\big]+\gamma^{-\frac{1}{\alpha-1}}\mathbb{E}\Big[\Big(\int_0^{\sigma_n}|\tilde q_s|^{\alpha^*}ds\Big)L^{\tilde q}_{\sigma_n}\Big]\\
&\ge-\mathbb{E}\Big[\exp\Big(2\big(2\gamma^{\frac{1}{\alpha-1}}C_{\alpha,T}\big)^{\frac{2}{\alpha^*}}|Y_{\sigma_n}|^{\frac{2}{\alpha^*}}\Big)\Big]-\bar C_{\alpha,\gamma,T}\\
&\quad-\frac12\gamma^{-\frac{1}{\alpha-1}}C_{\alpha,T}^{-1}\mathbb{E}\Big[L^{\tilde q}_{\sigma_n}\big[\ln\big(1+L^{\tilde q}_{\sigma_n}\big)\big]^{\frac{\alpha^*}{2}}\Big]+\gamma^{-\frac{1}{\alpha-1}}\mathbb{E}\Big[\int_0^{\sigma_n}L^{\tilde q}_s|q_s|^{\alpha^*}ds\Big]\\
&\ge-\mathbb{E}\Big[\exp\Big(2\big(2\gamma^{\frac{1}{\alpha-1}}C_{\alpha,T}\big)^{\frac{2}{\alpha^*}}\sup_{t\in[0,T]}|Y_t|^{\frac{2}{\alpha^*}}\Big)\Big]-\bar C_{\alpha,\gamma,T}\\
&\quad+\frac12\gamma^{-\frac{1}{\alpha-1}}\mathbb{E}\Big[\int_0^{\sigma_n}L^{\tilde q}_s|q_s|^{\alpha^*}ds\Big]-\frac12\gamma^{-\frac{1}{\alpha-1}}.
\end{aligned} \tag{4.50}
$$

In light of (4.44) and (4.48)-(4.50), by an identical analysis to (4.37) we can conclude that the process $(L^{\tilde q}_t)_{t\in[0,T]}$ is a uniformly integrable martingale, and

$$
\mathbb{E}\Big[L^{\tilde q}_T\big[\ln(1+L^{\tilde q}_T)\big]^{\frac{\alpha^*}{2}}\Big]\le\liminf_{n\to\infty}\mathbb{E}\Big[L^{\tilde q}_{\sigma_n}\big[\ln(1+L^{\tilde q}_{\sigma_n})\big]^{\frac{\alpha^*}{2}}\Big]<+\infty. \tag{4.51}
$$

To show that $(\tilde q_t)_{t\in[0,T]}\in Q(\xi,f)$, we have to prove that

$$
\mathbb{E}^{\mathbb{Q}_{\tilde q}}\Big[|\xi|+\int_0^T f(s,\tilde q_s)ds\Big]<+\infty. \tag{4.52}
$$

Indeed, by (4.4) with $(\varepsilon,q,\mu,\delta)=(1,2,1,\frac{2}{\alpha^*})$, (4.43) and (4.51), we have

$$
\mathbb{E}^{\mathbb{Q}_{\tilde q}}\big[|\xi|\big]=\mathbb{E}\big[|\xi|L^{\tilde q}_T\big]\le\mathbb{E}\Big[\exp\Big(2|\xi|^{\frac{2}{\alpha^*}}\Big)\Big]+\mathbb{E}\Big[L^{\tilde q}_T\big(\ln(1+L^{\tilde q}_T)\big)^{\frac{\alpha^*}{2}}\Big]+\tilde C_\alpha<+\infty, \tag{4.53}
$$

where $\tilde C_\alpha$ is a positive constant depending only on $\alpha$. By an identical computation to (4.40), we deduce that for each $n\ge 1$,

$$
Y_t=\mathbb{E}^{\mathbb{Q}_{\tilde q}}\Big[Y_{\tau^t_n}+\int_t^{\tau^t_n} f(s,\tilde q_s)ds\ \Big|\ \mathcal{F}_t\Big],\qquad t\in[0,T]. \tag{4.54}
$$

Then, in light of (4.54) with $t=0$, (4.4) with $(\varepsilon,q,\mu,\delta)=(1,2,1,\frac{2}{\alpha^*})$, (4.44) and (4.51), we have

$$
\sup_{n\ge 1}\mathbb{E}^{\mathbb{Q}_{\tilde q}}\Big[\int_0^{\tau^0_n}f(s,\tilde q_s)ds\Big]\le|Y_0|+\mathbb{E}^{\mathbb{Q}_{\tilde q}}\Big[\sup_{t\in[0,T]}|Y_t|\Big]<+\infty,
$$

which together with Fatou's lemma and (4.53) yields (4.52). Sending $n\to\infty$ in (4.54) and applying Lebesgue's dominated convergence theorem, we get (4.47). The rest proof runs as (i) of Theorem 3.2. $\square$

### 4.4. Proof of Assertion (iii) of Theorem 3.2

Assume that the core function $f$ satisfies (A0) and (A3), and that there exists a positive constant $\bar\mu>0$ such that

$$
|\xi|\in L\exp[\bar\mu(\ln L)^{1+2\lambda}]. \tag{4.55}
$$

First of all, it follows from (A0), (A3) and Remark 3.1 that $d\mathbb{P}\times dt$-a.e., $f(t,\bar q_t)=0$ and $\bar q_t=0$. Moreover, by (4.24) and (4.55) we have $(\bar q_t)_{t\in[0,T]}\in Q(\xi,f)$, and then the space $Q(\xi,f)$ is nonempty.

Furthermore, by (A0), (A3), Remark 3.1, (3.4) and (4.4) with $(\varepsilon,q,\mu,\delta)=(c,2,\gamma,\frac{1}{\lambda})$ we can deduce that there exists a constant $C_{c,\gamma,\lambda}>0$ depending only on $(c,\gamma,\lambda)$ such that $d\mathbb{P}\times dt$-a.e., $\forall z\in\mathbb{R}^d$,

$$
\begin{aligned}
0\le g(\omega,t,z)&=\sup_{q\in\mathbb{R}^d}\big\{z\cdot q-f(\omega,t,q)\big\}\le\sup_{q\in\mathbb{R}^d}\Big\{z\cdot q-c\exp\Big(\frac{2\gamma^{-1}}{\lambda}|q|^{\frac{1}{\lambda}}\Big)+c\Big\}\\
&\le\gamma|z|\big(\ln(1+|z|)\big)^{\lambda}+C_{c,\gamma,\lambda},
\end{aligned}
$$

which yields that the generator $g$ defined in (3.4) satisfies assumptions (H0) and (H3) with $h_\cdot\equiv C_{c,\gamma,\lambda}$. It then follows from (iii) of Proposition 2.3 and (4.55) that BSDE (3.3) admits a unique adapted solution $(Y_t,Z_t)_{t\in[0,T]}$ such that for some positive constant $\tilde\mu<\bar\mu$,

$$
\sup_{t\in[0,T]}|Y_t|\in L\exp[\tilde\mu(\ln L)^{1+2\lambda}]. \tag{4.56}
$$

To show the dual representation, we need to further verify that $U_t(\xi)=Y_t$ for each $t\in[0,T]$, where $U_t(\xi)$ is defined in (3.2). We first prove that for each $(q_t)_{t\in[0,T]}\in Q(\xi,f)$, it holds that

$$
\mathbb{E}^{\mathbb{Q}_q}\Big[\xi+\int_t^T f(s,q_s)ds\ \Big|\ \mathcal{F}_t\Big]\ge Y_t,\qquad t\in[0,T]. \tag{4.57}
$$

In light of (A0), (3.3) and (3.4), a same computation as that from (4.27)-(4.30) yields that for each $n\ge 1$,

$$
Y_t\le\mathbb{E}^{\mathbb{Q}_q}\Big[Y_{\tau^t_n}+\int_t^{\tau^t_n} f(s,q_s)ds\ \Big|\ \mathcal{F}_t\Big],\qquad t\in[0,T], \tag{4.58}
$$

where the stopping time $\tau^t_n$ is defined in (4.28). On the other hand, by (A3) and (3.1), we have

$$
c\,\mathbb{E}\Big[\int_0^T L^q_t\exp\Big(\frac{2\gamma^{-1}}{\lambda}|q_t|^{\frac{1}{\lambda}}\Big)dt\Big]=c\,\mathbb{E}^{\mathbb{Q}_q}\Big[\int_0^T\exp\Big(\frac{2\gamma^{-1}}{\lambda}|q_t|^{\frac{1}{\lambda}}\Big)dt\Big]\le\mathbb{E}^{\mathbb{Q}_q}\Big[\int_0^T f(t,q_t)dt\Big]+cT<+\infty,
$$

which and (4.14) with $\mu=\tilde\mu^{-\frac{1}{1+2\lambda}}$ yield that

$$
\mathbb{E}\Big[L^q_T\exp\big\{\tilde\mu^{-\frac{1}{1+2\lambda}}\big[\ln(1+L^q_T)\big]^{\frac{1}{1+2\lambda}}\big\}\Big]<+\infty,
$$

and then, in light of (4.56) and (4.3) with $\mu=\tilde\mu$ and $\delta=\frac{1}{1+2\lambda}$, we have

$$
\begin{aligned}
\mathbb{E}^{\mathbb{Q}_q}\Big[\sup_{t\in[0,T]}|Y_t|\Big]&=\mathbb{E}\Big[\Big(\sup_{t\in[0,T]}|Y_t|\Big)L^q_T\Big]\\
&\le\mathbb{E}\Big[L^q_T\exp\big\{\tilde\mu^{-\frac{1}{1+2\lambda}}\big[\ln\big(1+L^q_T\big)\big]^{\frac{1}{1+2\lambda}}\big\}\Big]\\
&\quad+\mathbb{E}\Big[\Big(\sup_{t\in[0,T]}|Y_t|\Big)\exp\big\{\tilde\mu\Big[\ln\Big(1+\sup_{t\in[0,T]}|Y_t|\Big)\Big]^{1+2\lambda}\big\}\Big]<+\infty.
\end{aligned}
$$

Thus, the desired assertion (4.57) follows by sending $n$ to infinity in (4.58) and applying Lebesgue's dominated convergence theorem.

Next, we set $\tilde q_s\in\partial g(s,Z_s)$ for each $s\in[0,T]$ and prove that $(\tilde q_t)_{t\in[0,T]}\in Q(\xi,f)$ and

$$
Y_t=\mathbb{E}^{\mathbb{Q}_{\tilde q}}\Big[\xi+\int_t^T f(s,\tilde q_s)ds\ \Big|\ \mathcal{F}_t\Big],\qquad t\in[0,T]. \tag{4.59}
$$

Since $f(s,\tilde q_s)=Z_s\cdot\tilde q_s-g(s,Z_s)$, by (A3) and (4.4) with $(\varepsilon,q,\mu,\delta)=(\frac{c}{2},2,\gamma,\frac{1}{\lambda})$ we deduce that there exists a constant $\bar C_{c,\gamma,\lambda}>0$ depending only on $(c,\gamma,\lambda)$ such that for each $s\in[0,T]$,

$$
g(s,Z_s)\le Z_s\cdot\tilde q_s-c\exp\Big(\frac{2\gamma^{-1}}{\lambda}|\tilde q_s|^{\frac{1}{\lambda}}\Big)+c\le\gamma|Z_s|\big(\ln(1+|Z_s|)\big)^{\lambda}-\frac{c}{2}\exp\Big(\frac{2\gamma^{-1}}{\lambda}|\tilde q_s|^{\frac{1}{\lambda}}\Big)+\bar C_{c,\gamma,\lambda},
$$

and then, in light of the fact that $x^2\le\frac{c}{2}\exp(\frac{2\gamma^{-1}}{\lambda}x^{\frac{1}{\lambda}})+\tilde C_{c,\gamma,\lambda}$ for each $x\in\mathbb{R}_+$ and some constant $\tilde C_{c,\gamma,\lambda}>0$ depending only on $(c,\gamma,\lambda)$, and the fact that $x(\ln(1+x))^{\lambda}\le K_\lambda+x^2$ for each $x\in\mathbb{R}_+$ and some constant $K_\lambda>0$ depending only on $\lambda$,

$$
\begin{aligned}
\int_0^T|\tilde q_s|^2ds&\le\frac{c}{2}\int_0^T\exp\Big(\frac{2\gamma^{-1}}{\lambda}|\tilde q_s|^{\frac{1}{\lambda}}\Big)ds+T\tilde C_{c,\gamma,\lambda}\\
&\le\int_0^T\Big[\gamma\big(K_\lambda+|Z_s|^2\big)-g(s,Z_s)\Big]ds+T\tilde C_{c,\gamma,\lambda}<+\infty.
\end{aligned}
$$

Moreover, letting $q_s=\tilde q_s\mathbf{1}_{[0,\sigma_n]}(s)$ in (4.14) of Proposition 4.3, we conclude that for each $\varepsilon>0$, there exists a positive constant $C_{\varepsilon,\bar\mu,\gamma,\lambda,T}$ depending only on $(\varepsilon,\bar\mu,\gamma,\lambda,T)$ such that for each $n\ge 1$,

$$
\mathbb{E}\Big[L^{\tilde q}_{\sigma_n}\exp\Big(\bar\mu^{-\frac{1}{1+2\lambda}}\big[\ln(1+L^{\tilde q}_{\sigma_n})\big]^{\frac{1}{1+2\lambda}}\Big)\Big]\le\varepsilon\,\mathbb{E}\Big[\int_0^{\sigma_n}L^{\tilde q}_s\exp\Big(\frac{2\gamma^{-1}}{\lambda}|\tilde q_s|^{\frac{1}{\lambda}}\Big)ds\Big]+C_{\varepsilon,\bar\mu,\gamma,\lambda,T}, \tag{4.60}
$$

where the stopping time $\sigma_n$ is defined in (4.32). In light of (3.3) together with the fact that $f(s,\tilde q_s)=Z_s\cdot\tilde q_s-g(s,Z_s)$, by an identical analysis to (4.34) we obtain that for each $n\ge 1$,

$$
Y_0=\mathbb{E}^{\mathbb{Q}^{\tilde q}_n}\Big[Y_{\sigma_n}+\int_0^{\sigma_n}f(s,\tilde q_s)ds\Big]. \tag{4.61}
$$

On the other hand, by applying assumption (A3), inequality (4.3) with $\mu=\bar\mu$ and $\delta=\frac{1}{1+2\lambda}$, and inequality (4.60) with $\varepsilon=\frac{c}{2}$, we can conclude that

$$
\begin{aligned}
\mathbb{E}^{\mathbb{Q}^{\tilde q}_n}\Big[Y_{\sigma_n}+\int_0^{\sigma_n}f(s,\tilde q_s)ds\Big]&\ge-\mathbb{E}\big[|Y_{\sigma_n}|L^{\tilde q}_{\sigma_n}\big]+c\,\mathbb{E}\Big[\Big(\int_0^{\sigma_n}\exp\Big(\frac{2\gamma^{-1}}{\lambda}|\tilde q_s|^{\frac{1}{\lambda}}\Big)ds\Big)L^{\tilde q}_{\sigma_n}\Big]-cT\\
&\ge-\mathbb{E}\Big[|Y_{\sigma_n}|\exp\big\{\bar\mu\big[\ln\big(1+|Y_{\sigma_n}|\big)\big]^{1+2\lambda}\big\}\Big]\\
&\quad-\mathbb{E}\Big[L^{\tilde q}_{\sigma_n}\exp\big\{\big[\bar\mu^{-\frac{1}{1+2\lambda}}\ln\big(1+L^{\tilde q}_{\sigma_n}\big)\big]^{\frac{1}{1+2\lambda}}\big\}\Big]\\
&\quad+c\,\mathbb{E}\Big[\int_0^{\sigma_n}L^{\tilde q}_s\exp\Big(\frac{2\gamma^{-1}}{\lambda}|\tilde q_s|^{\frac{1}{\lambda}}\Big)ds\Big]-cT\\
&\ge-\mathbb{E}\Big[\Big(\sup_{t\in[0,T]}|Y_t|\Big)\exp\big\{\bar\mu\Big[\ln\Big(1+\sup_{t\in[0,T]}|Y_t|\Big)\Big]^{1+2\lambda}\big\}\Big]-C_{\frac{c}{2},\bar\mu,\gamma,\lambda,T}\\
&\quad+\frac{c}{2}\mathbb{E}\Big[\int_0^{\sigma_n}L^{\tilde q}_s\exp\Big(\frac{2\gamma^{-1}}{\lambda}|\tilde q_s|^{\frac{1}{\lambda}}\Big)ds\Big]-cT.
\end{aligned} \tag{4.62}
$$

In light of (4.56) and (4.60)-(4.62), by an identical analysis to (4.37) we can conclude that the process $(L^{\tilde q}_t)_{t\in[0,T]}$ is a uniformly integrable martingale, and

$$
\mathbb{E}\Big[L^{\tilde q}_T\exp\Big(\bar\mu^{-\frac{1}{1+2\lambda}}\big[\ln(1+L^{\tilde q}_T)\big]^{\frac{1}{1+2\lambda}}\Big)\Big]<+\infty. \tag{4.63}
$$

To show that $(\tilde q_t)_{t\in[0,T]}\in Q(\xi,f)$, we have to prove that

$$
\mathbb{E}^{\mathbb{Q}_{\tilde q}}\Big[|\xi|+\int_0^T f(s,\tilde q_s)ds\Big]<+\infty. \tag{4.64}
$$

Indeed, by (4.3) with $\mu=\bar\mu$ and $\delta=\frac{1}{1+2\lambda}$, (4.55) and (4.63), we have

$$
\mathbb{E}^{\mathbb{Q}_{\tilde q}}\big[|\xi|\big]=\mathbb{E}\big[|\xi|L^{\tilde q}_T\big]\le\mathbb{E}\Big[L^{\tilde q}_T\exp\Big(\bar\mu^{-\frac{1}{1+2\lambda}}\big[\ln(1+L^{\tilde q}_T)\big]^{\frac{1}{1+2\lambda}}\Big)\Big]+\mathbb{E}\Big[|\xi|\exp\Big(\bar\mu\big[\ln(1+|\xi|)\big]^{1+2\lambda}\Big)\Big]<+\infty. \tag{4.65}
$$

By an identical computation to (4.40), we deduce that for each $n\ge 1$,

$$
Y_t=\mathbb{E}^{\mathbb{Q}_{\tilde q}}\Big[Y_{\tau^t_n}+\int_t^{\tau^t_n} f(s,\tilde q_s)ds\ \Big|\ \mathcal{F}_t\Big],\qquad t\in[0,T]. \tag{4.66}
$$

Then, in light of (4.66) with $t=0$, (4.3) with $\mu=\tilde\mu$ and $\delta=\frac{1}{1+2\lambda}$, (4.56) and (4.63), we have

$$
\sup_{n\ge 1}\mathbb{E}^{\mathbb{Q}_{\tilde q}}\Big[\int_0^{\tau^0_n}f(s,\tilde q_s)ds\Big]\le|Y_0|+\mathbb{E}^{\mathbb{Q}_{\tilde q}}\Big[\sup_{t\in[0,T]}|Y_t|\Big]<+\infty,
$$

which together with Fatou's lemma and (4.65) yields (4.64). Sending $n$ to infinity in (4.66) and applying Lebesgue's dominated convergence theorem, we get (4.59). The rest proof runs as (i) of Theorem 3.2. $\square$

### 4.5. Proof of Assertion (iv) of Theorem 3.2

Assume that the core function $f$ satisfies (A0) and (A4), and that

$$
|\xi|\in\bigcap_{\bar\mu>0}L\exp(\bar\mu(\ln L)^{\frac12}). \tag{4.67}
$$

Consider a constant $\mu>\mu_0:=\gamma\sqrt{2T}$. First of all, in light of (A4), we have from (3.2) that

$$
U_t(\xi):=\underset{q\in\bar Q(\xi,f)}{\operatorname{ess\,inf}}\ \mathbb{E}^{\mathbb{Q}_q}\Big[\xi+\int_t^T f(s,q_s)ds\ \Big|\ \mathcal{F}_t\Big],\qquad t\in[0,T], \tag{4.68}
$$

where

$$
\bar Q(\xi,f):=\left\{\begin{array}{l}(\mathcal{F}_t)\text{-progressively measurable }\mathbb{R}^d\text{-valued process }(q_t)_{t\in[0,T]}:\\[2mm] d\mathbb{P}\times dt\text{-a.e.},\ |q_t|\le\gamma\ \text{and}\ \mathbb{E}^{\mathbb{Q}_q}\Big[|\xi|+\displaystyle\int_0^T f(s,q_s)ds\Big]<+\infty\\[3mm] \text{with }d\mathbb{Q}^q:=\exp\Big(\displaystyle\int_0^T q_s\cdot dB_s-\frac12\int_0^T|q_s|^2ds\Big)d\mathbb{P}\end{array}\right\}.
$$

Moreover, we see from [42, Lemma 2.6] that for any $(\mathcal{F}_t)$-progressively measurable $\mathbb{R}^d$-valued process $(q_t)_{t\in[0,T]}$ such that $d\mathbb{P}\times dt$-a.e., $|q_t|\le\gamma$, and for each $\bar\mu>\mu_0$, we have

$$
\mathbb{E}\Big[\exp\Big(\frac{1}{\bar\mu^2}\Big|\int_t^T q_s\cdot dB_s\Big|^2\Big)\ \Big|\ \mathcal{F}_t\Big]\le\frac{1}{\sqrt{1-\frac{2\gamma^2}{\bar\mu^2}(T-t)}}<+\infty,\qquad t\in[0,T]. \tag{4.69}
$$

Next, we show that $(\bar q_t)_{t\in[0,T]}\in\bar Q(\xi,f)$, and then the space $\bar Q(\xi,f)$ is nonempty. Indeed, it follows from (A0), (A4) and Remark 3.1 that $d\mathbb{P}\times dt$-a.e., $f(t,\bar q_t)=0$ and $|\bar q_t|\le\gamma$, and then according to (4.7) with some constant $q:=p\in(1,\frac{\mu}{\mu_0})$ and (4.69) with $\bar\mu=\frac{\mu}{\sqrt p}>\mu_0$ and $t=0$ together with (4.67), we can deduce that there exists a constant $C_{\mu,p}>0$ depending only on $(\mu,p)$ such that

$$
\begin{aligned}
\mathbb{E}^{\mathbb{Q}_{\bar q}}\Big[|\xi|+\int_0^T f(s,\bar q_s)ds\Big]&\le 2\mathbb{E}\big[|\xi|L^{\bar q}_T\big]\le 2\mathbb{E}\Big[|\xi|\exp\Big(\int_0^T\bar q_s\cdot dB_s\Big)\Big]\\
&\le 2C_{\mu,p}\mathbb{E}\Big[\exp\Big(\frac{p}{\mu^2}\Big|\int_0^T\bar q_s\cdot dB_s\Big|^2\Big)\Big]+2\mathbb{E}\Big[|\xi|\exp\Big(\mu\sqrt{\ln(1+|\xi|)}\Big)\Big]<+\infty.
\end{aligned} \tag{4.70}
$$

Hence, $(\bar q_t)_{t\in[0,T]}\in\bar Q(\xi,f)$.

Furthermore, by (3.4) and (A4) we can deduce that $d\mathbb{P}\times dt$-a.e., for each $z\in\mathbb{R}^d$,

$$
g(\omega,t,z)=\sup_{q\in\mathbb{R}^d}\big\{z\cdot q-f(\omega,t,q)\big\}\le\sup_{q\in\mathbb{R}^d,\,|q|\le\gamma}\big\{z\cdot q\big\}=\gamma|z|,
$$

which together with Remark 3.1 yields that the generator $g$ defined in (3.4) satisfies assumptions (H0) and (H4) with $h_\cdot\equiv 0$. It then follows from (iv) of Proposition 2.3 and (4.67) that BSDE (3.3) admits a unique adapted solution $(Y_t,Z_t)_{t\in[0,T]}$ such that

$$
\text{for each }\bar\mu>0,\ \text{the process }\big(|Y_t|\exp(\bar\mu\sqrt{\ln(1+|Y_t|)})\big)_{t\in[0,T]}\text{ belongs to class (D)}. \tag{4.71}
$$

To show the dual representation, we need to further verify that $U_t(\xi)=Y_t$ for each $t\in[0,T]$, where $U_t(\xi)$ is defined in (4.68). We first prove that for each $(q_t)_{t\in[0,T]}\in\bar Q(\xi,f)$, it holds that

$$
\mathbb{E}^{\mathbb{Q}_q}\Big[\xi+\int_t^T f(s,q_s)ds\ \Big|\ \mathcal{F}_t\Big]\ge Y_t,\qquad t\in[0,T]. \tag{4.72}
$$

In light of (A0), (3.3) and (3.4), a same computation as that from (4.27)-(4.30) yields that for each $n\ge 1$,

$$
Y_t\le\mathbb{E}^{\mathbb{Q}_q}\Big[Y_{\tau^t_n}+\int_t^{\tau^t_n} f(s,q_s)ds\ \Big|\ \mathcal{F}_t\Big]=\mathbb{E}\Big[Y_{\tau^t_n}\frac{L^q_{\tau^t_n}}{L^q_t}\ \Big|\ \mathcal{F}_t\Big]+\mathbb{E}^{\mathbb{Q}_q}\Big[\int_t^{\tau^t_n} f(s,q_s)ds\ \Big|\ \mathcal{F}_t\Big],\qquad t\in[0,T], \tag{4.73}
$$

where the stopping time $\tau^t_n$ is defined in (4.28). According to (4.7) with some constant $q:=p\in(1,\frac{\mu}{\mu_0})$ and (4.69) with $\bar\mu=\frac{\mu}{p}>\mu_0$, we can deduce that there exists a constant $C_{\mu,p}>0$ depending only on $(\mu,p)$ such that for each $n\ge 1$ and $t\in[0,T]$,

$$
Y_{\tau^t_n}\frac{L^q_{\tau^t_n}}{L^q_t}\le|Y_{\tau^t_n}|\exp\Big(\int_t^{\tau^t_n} q_s\cdot dB_s\Big)\le C_{\mu,p}\exp\Big(\frac{p}{\mu^2}\Big|\int_t^{\tau^t_n} q_s\cdot dB_s\Big|^2\Big)+|Y_{\tau^t_n}|\exp\big\{\mu\sqrt{\ln\big(1+|Y_{\tau^t_n}|\big)}\big\}
$$

and

$$
\mathbb{E}\Big[\Big(\exp\Big(\frac{p}{\mu^2}\Big|\int_t^{\tau^t_n} q_s\cdot dB_s\Big|^2\Big)\Big)^p\Big]=\mathbb{E}\Big[\exp\Big(\frac{p^2}{\mu^2}\Big|\int_t^{\tau^t_n} q_s\cdot dB_s\Big|^2\Big)\Big]\le\frac{1}{\sqrt{1-\frac{2p^2\gamma^2}{\mu^2}(T-t)}}<+\infty,
$$

which together with (4.71) yield that for each $t\in[0,T]$, the sequence of random variables $Y_{\tau^t_n}\frac{L^q_{\tau^t_n}}{L^q_t}$ are uniformly integrable. On the other hand, since $(q_t)_{t\in[0,T]}\in\bar Q(\xi,f)$, we have

$$
\mathbb{E}^{\mathbb{Q}_q}\Big[\int_0^T f(s,q_s)ds\Big]<+\infty.
$$

Thus, the desired assertion (4.72) follows immediately by sending $n$ to infinity in (4.73).

Next, we set $\tilde q_s\in\partial g(s,Z_s)$ for each $s\in[0,T]$ and prove that $(\tilde q_t)_{t\in[0,T]}\in\bar Q(\xi,f)$ and

$$
Y_t=\mathbb{E}^{\mathbb{Q}_{\tilde q}}\Big[\xi+\int_t^T f(s,\tilde q_s)ds\ \Big|\ \mathcal{F}_t\Big],\qquad t\in[0,T]. \tag{4.74}
$$

Since $f(s,\tilde q_s)=Z_s\cdot\tilde q_s-g(s,Z_s)$, by (A4) we deduce that $d\mathbb{P}\times dt$-a.e., $|\tilde q_t|\le\gamma$, and by (4.69) we obtain that for some constant $p\in(1,\frac{\mu}{\mu_0})$,

$$
\mathbb{E}\Big[\exp\Big(\frac{p}{\mu^2}\Big|\int_0^T\tilde q_s\cdot dB_s\Big|^2\Big)\Big]\le\mathbb{E}\Big[\exp\Big(\frac{p^2}{\mu^2}\Big|\int_0^T\tilde q_s\cdot dB_s\Big|^2\Big)\Big]\le\frac{1}{\sqrt{1-\frac{2p^2\gamma^2}{\mu^2}(T-t)}}<+\infty. \tag{4.75}
$$

To show that $(\tilde q_t)_{t\in[0,T]}\in\bar Q(\xi,f)$, we have to prove that

$$
\mathbb{E}^{\mathbb{Q}_{\tilde q}}\Big[|\xi|+\int_0^T f(s,\tilde q_s)ds\Big]<+\infty. \tag{4.76}
$$

Indeed, by (4.7) with $q:=p$, (4.75) and (4.67) we deduce that there exists a constant $\bar C_{\mu,p}>0$ depending only on $(\mu,p)$ such that

$$
\mathbb{E}^{\mathbb{Q}_{\tilde q}}\big[|\xi|\big]\le\mathbb{E}\big[|\xi|L^{\tilde q}_T\big]\le\mathbb{E}\Big[|\xi|\exp\Big(\int_0^T\tilde q_s\cdot dB_s\Big)\Big]\le\bar C_{\mu,p}\mathbb{E}\Big[\exp\Big(\frac{p}{\mu^2}\Big|\int_0^T\tilde q_s\cdot dB_s\Big|^2\Big)\Big]+\mathbb{E}\Big[|\xi|\exp\Big(\mu\sqrt{\ln(1+|\xi|)}\Big)\Big]<+\infty. \tag{4.77}
$$

By an identical computation to (4.40), we obtain that for each $n\ge 1$,

$$
Y_t=\mathbb{E}^{\mathbb{Q}_{\tilde q}}\Big[Y_{\tau^t_n}+\int_t^{\tau^t_n} f(s,\tilde q_s)ds\ \Big|\ \mathcal{F}_t\Big]=\mathbb{E}\Big[Y_{\tau^t_n}\frac{L^{\tilde q}_{\tau^t_n}}{L^{\tilde q}_t}\ \Big|\ \mathcal{F}_t\Big]+\mathbb{E}^{\mathbb{Q}_{\tilde q}}\Big[\int_t^{\tau^t_n} f(s,\tilde q_s)ds\ \Big|\ \mathcal{F}_t\Big],\qquad t\in[0,T]. \tag{4.78}
$$

On the other hand, by applying (4.7), (4.71) and (4.75) we deduce that the sequence of random variables $|Y_{\tau^t_n}|L^{\tilde q}_{\tau^t_n}/L^{\tilde q}_t$ is uniformly integrable for each $t\in[0,T]$. Then, in light of (4.78) with $t=0$, we have

$$
\sup_{n\ge 1}\mathbb{E}^{\mathbb{Q}_{\tilde q}}\Big[\int_0^{\tau^0_n}f(s,\tilde q_s)ds\Big]\le|Y_0|+\sup_{n\ge 1}\mathbb{E}\big[|Y_{\tau^0_n}|L^{\tilde q}_{\tau^0_n}\big]<+\infty,
$$

which together with Fatou's lemma and (4.77) yields (4.76). By letting $n\to\infty$ in (4.78), we get (4.74). The rest proof runs as (i) of Theorem 3.2. $\square$

## Acknowledgment

The authors would like to thank two anonymous referees and AE for their careful reading and valuable suggestions.

## References

[1] Artzner P., Delbaen F., Eber J.-M. and Heath D., 1999. Coherent measures of risk. Math. Finance 9 (3), 203-228.

[2] Barrieu P. and N. El Karoui, 2009. Pricing, hedging and optimally designing derivatives via minimization of risk measures, in Indifference Pricing: Theory and Applications, R. Carmona (ed.), Princeton University Press, 77-146.

[3] Barrieu P. and El Karoui N., 2013. Monotone stability of quadratic semimartingales with applications to unbounded general quadratic BSDEs. Ann. Probab. 41 (3B), 1831-1863.

[4] Beissner P., Lin Q., Riedel F. 2020. Dynamically consistent alpha-maxmin expected utility. Math. Finance 30 (3), 1073-1102.

[5] Bion-Nadal J., 2008. Dynamic risk measures: Time consistency and risk measures from BMO martingales. Finance Stoch. 12, 219-244.

[6] Bion-Nadal J., 2009. Time consistent dynamic risk processes. Stochastic Process. Appl. 119, 633-654.

[7] Briand P. and Hu Y., 2006. BSDE with quadratic growth and unbounded terminal value. Probab. Theory Related Fields 136 (4), 604-618.

[8] Briand P. and Hu Y., 2008. Quadratic BSDEs with convex generators and unbounded terminal conditions. Probab. Theory Related Fields 141 (3), 543-567.

[9] Buckdahn R., Hu Y. and Tang S., 2018. Uniqueness of solution to scalar BSDEs with $L\exp\big(\mu\sqrt{2\log(1+L)}\big)$-integrable terminal values. Electron. Commun. Probab. 23, Paper No. 59, 8pp.

[10] Castagnoli E., Cattelan G., Maccheroni F., Tebaldi C. and Wang R., 2022. Star-shaped risk measures. Oper. Res. 70(5), 2637-2654.

[11] Chassagneux, J. and Richou, A., 2016. Numerical simulation of quadratic BSDEs. Ann. Appl. Probab. 26(1), 262-304.

[12] Chessari, J., Kawai, R., Shinozaki, Y. and Yamada, T., 2023. Numerical methods for backward stochastic differential equations: a survey. Probab. Surv. 20, 486-567.

[13] Chen Z. and Peng S., 2000. A general downcrossing inequality for g-martingales. Stat. Proba. Lett. 46, 169-175.

[14] Cheridito P., Delbaen F. and Kupper M., 2004. Coherent and convex monetary risk measures for bounded càdlàg processes. Stochastic Process. Appl. 112, 1-22.

[15] Cheridito P., Delbaen F. and Kupper M., 2005. Coherent and convex monetary risk measures for unbounded càdlàg processes. Finance Stoch. 9, 369-387 and 10, 427-448.

[16] Coquet F., Hu Y., Memin J. and Peng S., 2002. Filtration consistent nonlinear expectations and related g-expectation, Probab. Theory Related Fields 123, 1-27.

[17] Delbaen F., 2000. Coherent Risk Measures. Lecture Notes, Scuola Normale Superiore, Pisa, Italy.

[18] Delbaen F., 2002. Coherent risk measures on general probability spaces. In: Sandmann, K., Schönbucher, P.J. (eds.), Advances in Finance and Stochastics, pp. 1-37. Springer, Berlin.

[19] Delbaen F., 2012. Monetary Utility Functions. Osaka University CSFI Lecture Notes Series, Osaka University Press, Osaka, Japan.

[20] Delbaen F., Hu Y. and Bao X., 2011. Backward SDEs with superquadratic growth. Probab. Theory Related Fields 150 (24), 145-192.

[21] Delbaen F., Hu Y. and Richou A., 2011. On the uniqueness of solutions to quadratic BSDEs with convex generators and unbounded terminal conditions. Ann. Inst. Henri Poincaré Probab. Stat. 47, 559-574.

[22] Delbaen F., Hu Y. and Richou A., 2015. On the uniqueness of solutions to quadratic BSDEs with convex generators and unbounded terminal conditions: the critical case. Discrete Contin. Dyn. Syst. 35 (11), 5273-5283.

[23] Delbaen F., Peng S. and Rosazza Gianin E., 2010. Representation of the penalty term of dynamic concave utilities. Finance Stoch. 14 (3), 449-472.

[24] Detlefsen K. and Scandolo G., 2005. Conditional and dynamic convex risk measures. Finance Stoch. 9, 539-561.

[25] Duffie D. and Epstein L.-G., 1992. Stochastic differential utility. Econometrica 60, 353-394.

[26] Drapeau S., Heyne G. and Kupper M., 2013. Minimal supersolutions of convex BSDEs. Ann. Probab. 41 (6), 3973-4001.

[27] Drapeau S., Kupper M., Rosazza Gianin E. and Tangpi L., 2016. Dual representation of minimal supersolutions of convex BSDEs. Ann. Inst. Henri Poincaré Probab. Stat. 52 (2), 868-887.

[28] El Karoui N., Peng S. and Quenez M.-C., 1997. Backward stochastic differential equations in finance. Math. Finance 7 (1), 1-71.

[29] El Karoui N. and Ravanelli C., 2009. Cash sub-additive risk measures and interest rate ambiguity. Math. Finance 19, 561-590.

[30] Faidi W., Matoussi A. and Mnif M., 2017. Robust utility maximization with a general penalty term. Int. J. Theor. Appl. Finance 20 (3), 1750015.

[31] Fan S. and Hu Y., 2019. Existence and uniqueness of solution to scalar BSDEs with $L\exp\big(\mu\sqrt{2\log(1+L)}\big)$-integrable terminal values: the critical case. Electron. Commun. Probab. 24, Paper No. 49, 10pp.

[32] Fan S. and Hu Y., 2021. Well-posedness of scalar BSDEs with sub-quadratic generators and related PDEs. Stochastic Process. Appl., 131, 21-50.

[33] Fan S., Hu Y. and Tang S., 2023. Existence, uniqueness and comparison theorem on unbounded solutions of scalar super-linear BSDEs. Stochastic Process. Appl. 157, 335-375.

[34] Fan S., Hu Y. and Tang S., 2026. One-dimensional nonlinear backward stochastic differential equations: A unified theory and applications. Math. Finance, forthecoming, https://doi.org/10.1111/mafi.70046.

[35] Föllmer H. and Penner I., 2006. Convex risk measures and the dynamics of their penalty functions. Stat. Decis. 24, 61-96.

[36] Föllmer H. and Schied A., 2002. Convex measures of risk and trading constraints. Finance Stoch. 6, 429-447.

[37] Föllmer H. and Schied A., 2002. Robust preferences and convex measures of risk. In: Sandmann, K., Schönbucher, P.J. (eds.), Advances in Finance and Stochastics, pp. 39-56. Springer, Berlin.

[38] Frittelli M. and Rosazza Gianin E., 2002. Putting order in risk measures. Journal of Banking and Finance 26 (7), 1473-1486.

[39] Frittelli M. and Rosazza Gianin E., 2004. Dynamic convex risk measures. In: Szegö, G. (ed.), Risk Measures for the 21st Century, pp. 227-248. Wiley, New York.

[40] Hu Y., Imkeller P. and Müller M., 2005. Utility maximization in incomplete markets. Ann. Appl. Probab. 15, 1691-1712.

[41] Hu Y., Ma J., Peng S. and Yao, S., 2008. Representation theorems for quadratic $\mathcal{F}$-consistent nonlinear expectations. Stochastic Process. Appl. 118 (9), 1518-1551.

[42] Hu Y. and Tang S., 2018. Existence of solution to scalar BSDEs with $L\exp\big(\sqrt{\tfrac{2}{\lambda}\log(1+L)}\big)$-integrable terminal values. Electron. Commun. Probab. 23, Paper No. 27, 11pp.

[43] Ji R., Shi X., Wang S. and Zhou J., 2019. Dynamic risk measures for processes via backward stochastic differential equations. Insur. Math. Econ. 86, 43-50.

[44] Jia G., Xia J. and Zhao R. 2020. Monetary risk measures. arXiv:2012.06751.

[45] Jiang L., 2008. Convexity, translation invariance and subadditivity for g-expectations and related risk measures. Ann. Appl. Probab. 18 (1), 245-258.

[46] Klöppel S. and Schweizer M., 2007. Dynamic utility indifference valuation via convex risk measures. Math. Finance 17, 599-627.

[47] Kobylanski M., 2000. Backward stochastic differential equations and partial differential equations with quadratic growth. Ann. Probab. 28 (2), 558-602.

[48] Laeven R.J.-A., Rosazza Gianin E. and Zullino M., 2023. Dynamic return and star-shaped risk measures via BSDEs. arXiv:2307.03447v2 [q-fin.RM].

[49] Mao T. and Wang R. 2020. Risk aversion in regulatory capital principles. SIAM J. Financial Math. 11 (1), 169-200.

[50] O H., Kim M.-C. and Pak C.-G., 2021. Uniqueness of solution to scalar BSDEs with $L\exp\big(\mu_0\sqrt{2\log(1+L)}\big)$-integrable terminal values: an $L^1$-solution approach. C. R. Math. Acad. Sci. Paris 359 (9), 1085-1095.

[51] Pardoux E. and Peng S., 1990. Adapted solution of a backward stochastic differential equation. Syst. Control Lett. 14 (1), 55-61.

[52] Peng S., 2004. Nonlinear expectations, nonlinear evaluations and risk measures. In: Frittelli, M., Runggaldier, W. (Eds.), Stochastic Methods in Finance. Lecture Notes in Mathematics, vol. 1856. Springer, Berlin, pp. 165-253.

[53] Rosazza Gianin E., 2006. Risk measures via g-expectations. Insur. Math. Econ. 39, 19-34.

[54] Rosazza Gianin E. and Zullino M., 2024. Capital allocation for cash-subadditive risk measures: From BSDEs to BSVIEs. Probab. Uncertain. Quant. Risk 9 (3), 339-370.

[55] Smith Z. and Bickel J., 2022. Weighted scoring rules and convex risk measures. Oper. Res. 70 (6), 3371-3385.

[56] Tang S., 2006. Dual representation as stochastic differential games of backward stochastic differential equations and dynamic evaluations. C. R. Math. Acad. Sci. Paris 342, 773-778.

[57] Tian D. and Wang X., 2023. Dynamic star-shaped risk measures and g-expectations. arXiv:2305.02481v1 [q-fin.RM].
