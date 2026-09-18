#set document(
  title: [Fan–Hu–Tang《Unbounded Dynamic Concave Utilities via BSDEs》Introduction 笔记],
  author: "阅读笔记",
)

#set page(
  paper: "a4",
  margin: (top: 2.4cm, bottom: 2.4cm, left: 2.2cm, right: 2.2cm),
  numbering: "1",
  header: context {
    if counter(page).get().first() > 1 {
      set text(size: 8.5pt, fill: luma(90))
      grid(
        columns: (1fr, auto),
        align: (left + horizon, right + horizon),
        [Fan–Hu–Tang (2026)],
        [Introduction 阅读笔记],
      )
      v(-0.25em)
      line(length: 100%, stroke: 0.4pt + luma(180))
    }
  },
)

#set text(
  font: ("New Computer Modern", "Source Han Serif SC"),
  size: 11pt,
  lang: "zh",
  region: "CN",
)
#set par(
  justify: true,
  leading: 0.85em,
  spacing: 0.9em,
  first-line-indent: (amount: 2em, all: true),
)
#set heading(numbering: "1.1")
#show heading: set text(font: ("New Computer Modern", "Source Han Serif SC"), weight: "bold")
#show heading: set par(first-line-indent: 0em, spacing: 1.1em)
#show heading.where(level: 1): set text(size: 14pt)
#show heading.where(level: 2): set text(size: 12pt)
#show heading.where(level: 3): set text(size: 11pt)
#set math.equation(numbering: none)
#show math.equation: set text(font: "New Computer Modern Math")
#show figure.where(kind: table): set block(breakable: true)
#show figure.caption: set text(size: 9.5pt)
#show figure.caption: set par(first-line-indent: 0em, justify: true)
#set figure(placement: none)

#let ink = rgb("#1f2d3d")
#let accent = rgb("#243b55")
#let pale = rgb("#f3f5f7")
#set text(fill: ink)

#let noblock(body) = {
  set par(first-line-indent: 0em, hanging-indent: 0em)
  body
}

#let reftable(cols: (1.15cm, 2.35fr, 2.55fr), ..cells) = {
  set text(size: 8.6pt)
  set par(justify: false, first-line-indent: 0em, leading: 0.62em, spacing: 0.4em)
  table(
    columns: cols,
    inset: (x: 5.5pt, y: 6pt),
    align: (center + horizon, left + horizon, left + horizon),
    fill: (_, y) => {
      if y == 0 { accent } else if calc.odd(y) { pale } else { white }
    },
    stroke: (_, y) => {
      if y == 0 {
        (bottom: 0.7pt + accent)
      } else {
        (bottom: 0.35pt + luma(210))
      }
    },
    table.header(
      text(fill: white, weight: "bold")[编号],
      text(fill: white, weight: "bold")[文献],
      text(fill: white, weight: "bold")[Introduction 中的具体角色],
    ),
    ..cells.pos(),
  )
}

#let cite-item(num, biblio, role) = (
  text(weight: "bold")[[#num]],
  biblio,
  role,
)

#align(center)[
  #set par(first-line-indent: 0em)
  #text(size: 16.5pt, weight: "bold")[
    无界动态凹效用的 BSDE 对偶表示
  ]
  #v(0.25em)
  #text(size: 13pt, weight: "bold")[
    Introduction 阅读笔记
  ]
  #v(0.7em)
  #text(size: 10.5pt, fill: luma(55))[
    Shengjun Fan, Ying Hu, Shanjian Tang\
    _Unbounded Dynamic Concave Utilities via BSDEs_\
    preprint submitted to _Annals of Applied Probability_, 4 September 2026
  ]
]

#v(0.9em)
#noblock[
  #outline(indent: 1.2em, depth: 2)
]

= Introduction 在做什么

这篇 preprint 的核心对象是无界初始配置 (endowment) 上的动态凹效用 $U_t (xi)$，也就是动态凸风险测度 $rho_t (X) = -U_t (-X)$。Introduction 并不重新发明一套公理，而是把已经用本性下确界写出来的动态凹效用，接到一条标量倒向随机微分方程（BSDE）上。作者要同时做成两件事：

+ $U_t (xi)$ 等于某条标量 BSDE 的 $Y$-过程，而且是真正的适应解（adapted solution），不是极小超解。
+ 对偶公式里的本性下确界可以被某个密度过程 $q$ 取到。

技术关键因此不是效用本身，而是给对偶公式选一个“不太大也不太小”的测度集合 $Q(xi, f)$：既保证算子有定义，又保证最优 $q$ 存在，并且这个 $q$ 能通过次微分接到 BSDE 解上。

= 对象：四条公理

在 $d$ 维 Brownian 运动生成的完备增广过滤 $(cal(F)_t)_(t >= 0)$ 上，取一族线性空间 $A(cal(F)_t) supset L^infinity (cal(F)_t)$，且当 $s <= t$ 时 $A(cal(F)_s) subset A(cal(F)_t)$。动态凹效用是一族算子
$ U_t : A(cal(F)_T) -> A(cal(F)_t), quad t in [0, T], $
满足下列四条性质。

#figure(
  noblock[
    #set text(size: 10pt)
    #set par(first-line-indent: 0em, leading: 0.7em)
    #table(
      columns: (1.6cm, 2.2cm, 1fr),
      inset: (x: 7pt, y: 7pt),
      align: (center + horizon, left + horizon, left + horizon),
      fill: (_, y) => if y == 0 { accent } else if calc.odd(y) { pale } else { white },
      stroke: (_, y) => if y == 0 { (bottom: 0.7pt + accent) } else { (bottom: 0.35pt + luma(210)) },
      table.header(
        text(fill: white, weight: "bold")[编号],
        text(fill: white, weight: "bold")[公理],
        text(fill: white, weight: "bold")[含义],
      ),
      [(i)], [单调性], [$xi >= eta => U_t (xi) >= U_t (eta)$],
      [(ii)], [平移不变], [$eta in A(cal(F)_t) => U_t (xi + eta) = U_t (xi) + eta$],
      [(iii)], [凹性], [$U_t (theta xi + (1-theta) eta) >= theta U_t (xi) + (1-theta) U_t (eta)$],
      [(iv)], [时间一致], [$U_s (xi) = U_s (U_t (xi))$，对 $s in [0, t]$],
    )
  ],
  caption: [动态凹效用的四条公理。平移不变与时间一致合在一起，给出货币型动态偏好；凹性对应风险厌恶。],
) <tab-axioms>

若 ${U_t}$ 是动态凹效用，则 $rho_t (X) := -U_t (-X)$ 是动态凸风险测度。后文所有结论对 $rho_t$ 都有对偶版本。符号上要注意：效用侧 BSDE 写
$ Y_t = xi - integral_t^T g(Z_s) dif s + integral_t^T Z_s dot.c dif B_s; $
风险测度侧往往把终端改成 $-xi$，漂移符号反过来。读后文时应固定一边，不要混用。

引言把文献按静态与动态、效用与风险测度分了几堆，真正要跟的主线只有两条：对偶表示，以及 BSDE 表示。

= 有界情形：已经走通的路

给定下半连续凸函数 $f : RR^d -> [0, +infinity]$，$f(0) = 0$，且
$ liminf_(abs(q) -> +infinity) f(q) / abs(q)^2 > 0 $
（超二次增长）。对有界 endowment $xi in L^infinity (cal(F)_T)$，定义
$
U_t (xi)
:= op("ess inf")_(q in Q_1)
bb(E)_(Q^q)
[xi + integral_t^T f(q_s) dif s | cal(F)_t].
wide (1.1)
$
这里 $Q_1$ 由使 Doléans–Dade 指数 $L^q$ 为鞅、且 $dif Q^q \/ dif P = L_T^q in L^1$ 的密度过程组成。这是标准的惩罚型对偶表示：换测度看 $xi$，再用 $integral f(q)$ 惩罚偏离。

引言给出的已知事实有三条。

+ (1.1) 本身就是 $L^infinity$ 上的动态凹效用。
+ 反过来，Delbaen–Peng–Rosazza Gianin [20]：在温和条件下，$L^infinity$ 上任意动态凹效用都长成 (1.1) 这种形状。
+ Delbaen–Hu–Bao [17, Theorems 2.1–2.2]：存在平方可积过程 $Z$，使得 $(U_t (xi), Z_t)$ 是 BSDE
  $
  Y_t = xi - integral_t^T g(Z_s) dif s + integral_t^T Z_s dot.c dif B_s,
  wide (1.3)
  $
  的唯一有界解，其中
  $
  g(z) := sup_(q in RR^d) (z dot.c q - f(q))
  wide (1.4)
  $
  是 $f$ 的 Fenchel–Legendre 共轭。因为 $f$ 超二次，$g$ 至多二次增长，正好落在二次 BSDE 的经典范围里。

这一段的逻辑是：对偶公式 $arrow.l.r$ 凸生成元 BSDE。后面无界情形要复制的，就是这条链。

= 无界情形：Drapeau et al. 停在哪里

Drapeau, Kupper, Rosazza Gianin and Tangpi [24] 把 endowment 放到
$
A_0 (cal(F)_T)
= {xi in cal(F)_T : sup_(t in [0, T]) abs(bb(E)[xi | cal(F)_t]) in L^1 }.
$
这个空间比 $L^infinity$ 大，但仍不是指数矩空间。对偶里改用更小的集合 $Q_2$：要求 $L_T^q in L^infinity$。得到的结论是：

+ $Y_t = U_t (xi)$ 是凸 BSDE 的唯一极小超解（càdlàg，随机积分是上鞅，$Y_T >= -xi$），见文中 (1.7)；极小超解的定义援引 Drapeau–Heyne–Kupper [23]。
+ 极小超解不必是对应方程 (1.8) 或 (1.3) 的适应解。
+ 只有当 (1.5) 的下确界在某个 $q in Q_2$ 上达到时，超解才变成真正的适应解，且最优密度满足 $q_t in partial g(Z_t)$（[24, Theorem 4.6]）。

作者点出的技术瓶颈很具体：$Q_2$ 太小（密度本质有界），下确界一般达不到，也很难验证可达。所以 [24] 给了“若 inf 可达则有 BSDE 表示”，但没有把可达性本身证明出来。

= 本文真正要回答的两个问题

另一条线索是 Briand–Hu [6, 7]：$g$ 二次增长、终端值有任意阶指数矩时，(1.3) 仍有唯一适应解，且 $sup_t abs(Y_t)$ 也有任意阶指数矩。比较定理与稳定性定理仍然成立。于是自然问下面两个问题。

*问题 A.* 对有任意阶指数矩的 $xi$，能否找到一个集合 $Q(xi, f)$，使得
$
U_t (xi)
:= op("ess inf")_(q in Q(xi, f))
bb(E)_(Q^q)
[xi + integral_t^T f(s, q_s) dif s | cal(F)_t]
wide (1.9)
$
有定义，等于 BSDE (1.3) 的 $Y$-过程，并且下确界可达？

直觉上，$Q_1$ 太大（适定性可能坏），$Q_2$ 太小（inf 达不到）。$Q(xi, f)$ 必须同时依赖 endowment 和惩罚函数。

*问题 B.* 能不能把 $xi$ 放到更大的线性空间上，并按 $f$（从而按 $g$）的增长分类，使对偶表示和下确界可达仍然成立？

引言明确说：本文对这两个问题给出肯定答案。

= 贡献怎么铺：四档增长与 Theorem 3.1

作者先把近年无界标量 BSDE 的存在唯一性收成 Proposition 2.3，覆盖生成元的线性、超线性、次二次、二次增长；终端值 $xi$ 落在不同的 Orlicz 型空间 $A(cal(F)_T) supset L^infinity$ 里。然后按 $(xi, f)$ 的四档情形（对应 $g$ 的四档增长）证明：选对 $Q(xi, f)$ 之后，

+ (1.9) 有定义；
+ $U(xi)$ 就是 (1.3) 的唯一适应解的 $Y$-过程；
+ 下确界可达。

额外加强：$f$ 可以时变、随机，不只是确定性凸函数。这是 Theorem 3.1。

相对文献的定位可以写成三句话。

+ 把 [20]、[17] 从有界 endowment 推到无界。
+ 在一定程度上改进 [24]：从极小超解升到适应解，并且证明 inf 可达，而不只是假设。
+ 计算上的卖点见 Remark 3.3：一旦是真正的 BSDE 解，就可以用 Monte Carlo 等方法计算无界动态凹效用。Example 3.2 用若干例子说明 Theorem 3.1。

增长对偶是贯穿全文的对照表：$f$ 增长快 $arrow.l.r$ $g = f^*$ 增长慢。有界情形里 $f$ 超二次，因而 $g$ 至多二次。无界情形要按 $g$ 的线性、超线性、次二次、二次，分别匹配 $xi$ 的可积性：二次生成元需要指数矩，线性生成元只需要更弱的 $L exp[mu (ln L)^(1/2)]$ 一类空间。Introduction 已经把这张对照表预告出来；精确陈述在 Theorem 3.1，$Q(xi, f)$ 的显式定义在 (3.1)。

= 证明路线

作者强调不走 [4, 21, 20, 17, 24] 那一套：截断逼近、BMO、Doob–Meyer 分解、上鞅性质。无界时这些工具不好用。

本文的路径是：

+ 用 Young 不等式和 Gronwall 不等式，先证两个技术命题（Propositions 4.1 与 4.3），里面要用新的检验函数做 Itô 计算。
+ 结合 Proposition 2.3（无界 BSDE 适定性）。
+ 再用标准凸分析：Fenchel–Legendre 变换、Fenchel–Moreau 定理、de la Vallée-Poussin 定理，得到对偶表示和下确界可达。

这解释了摘要里那句：对偶表示的主要原料是共轭、de la Vallée-Poussin、Young 与 Gronwall。de la Vallée-Poussin 用来从一致可积或矩条件里抽出更好的可积性，从而保证密度过程落在 $Q(xi, f)$ 里并取到下确界。

= 后文结构

#figure(
  noblock[
    #set text(size: 10pt)
    #set par(first-line-indent: 0em, leading: 0.7em)
    #table(
      columns: (2.4cm, 1fr),
      inset: (x: 7pt, y: 7pt),
      align: (left + horizon, left + horizon),
      fill: (_, y) => if y == 0 { accent } else if calc.odd(y) { pale } else { white },
      stroke: (_, y) => if y == 0 { (bottom: 0.7pt + accent) } else { (bottom: 0.35pt + luma(210)) },
      table.header(
        text(fill: white, weight: "bold")[章节],
        text(fill: white, weight: "bold")[内容],
      ),
      [§2 前言],
      [记号与空间（$L(ln L)^p$、$L exp[mu (ln L)^p]$、$exp(mu L^p)$ 等），以及 Proposition 2.3。Example 2.1 用几何 Brownian 运动上的欧式看涨期权说明这些空间不是空的。],
      [§3 主定理],
      [Theorem 3.1：无界 endowment 上动态凹效用的 BSDE 对偶表示，以及 inf 可达。辅以 Example 3.2 与 Remark 3.3。],
      [§4 证明],
      [Propositions 4.1、4.3，以及 Theorem 3.1 的证明。],
    )
  ],
  caption: [全文结构。Introduction 约占前 5 页，其后几乎全是定理陈述与证明。],
) <tab-structure>

Introduction 写得清楚的是问题史：有界对偶 $->$ 无界超解 $->$ inf 不可达 $->$ 用无界 BSDE 理论补洞。读者读完就知道 Theorem 3.1 要输出什么。它没有给出 $Q(xi, f)$ 的显式定义、四档空间的精确对应，也几乎不谈金融例子。若关心“这套效用在市场里对应什么惩罚、什么风险厌恶”，需要直接看 §3。

= 读 Introduction 时值得抓住的几条线

*增长对偶。* $f$ 增长快当且仅当 $g = f^*$ 增长慢。空间选择必须跟着这张表走，不能只把 $L^infinity$ 换成 $L^p$。

*$Q$ 的尺寸是真正的设计问题。* 全文技术核心不是再发明一个效用公理，而是给 (1.9) 选对 $Q(xi, f)$：要让本质下确界有限、最优 $q$ 存在，并且这个 $q$ 能通过 $q_t in partial g(Z_t)$ 接到 BSDE 解上。

*超解与适应解。* 这是相对 [24] 的关键差别。超解只给出不等式
$ Y_s >= Y_t + integral_s^t g(Z_u) dif u - integral_s^t Z_u dot.c dif B_u, $
不能直接当定价或对冲方程用，也不方便数值计算。本文坚持要适应解，所以必须证明 inf 可达。

*时间一致从哪里来。* 一旦 $U_t (xi) = Y_t$ 是 BSDE 的 $Y$-过程，时间一致几乎是自动的：$Y_s = Y_s (Y_t)$。所以“公理化动态效用 $arrow.l.r$ BSDE”这条路在无界时仍然成立，只是解的空间变了。

后续最划算的阅读顺序是：Proposition 2.3（四档适定性）$->$ (3.1) 里 $Q(xi, f)$ 的定义 $->$ Theorem 3.1 的四条陈述。

#pagebreak()

= Introduction 参考文献分类

文末 References 共 53 条。下面只整理 *Introduction 实际点到的编号*，并按文中提及的具体内容分组。同一篇文献若在引言里承担了几种角色，会在相应各组中重复出现；文末给出交叉索引。未在 Introduction 中出现的编号为 [2]、[10]、[18]、[19]、[25]、[43]、[50]，此处不列入。

== 分类总览

#figure(
  noblock[
    #set text(size: 9pt)
    #set par(first-line-indent: 0em, leading: 0.65em)
    #table(
      columns: (1.1cm, 4.1cm, 1fr, 4.3cm),
      inset: (x: 5.5pt, y: 6.5pt),
      align: (center + horizon, left + horizon, left + horizon, left + horizon),
      fill: (_, y) => if y == 0 { accent } else if calc.odd(y) { pale } else { white },
      stroke: (_, y) => if y == 0 { (bottom: 0.7pt + accent) } else { (bottom: 0.35pt + luma(210)) },
      table.header(
        text(fill: white, weight: "bold")[组别],
        text(fill: white, weight: "bold")[文中内容],
        text(fill: white, weight: "bold")[引言中的功能],
        text(fill: white, weight: "bold")[编号],
      ),
      [A], [效用], [静态/动态效用的公理化背景], [[22, 26, 36, 20, 17, 16, 3]],
      [B], [一致性风险测度], [Artzner–Delbaen 一脉], [[1, 14, 15]],
      [C], [凸风险测度], [Föllmer–Schied / Frittelli 一脉], [[34, 32, 33, 11, 12, 51]],
      [D], [货币风险测度], [monetary 这一支], [[45, 40]],
      [E], [星形风险测度], [star-shaped 这一支], [[9, 44, 53]],
      [F], [动态效用 / 动态风险测度], [时间参数化算子族], [[48, 35, 21, 49, 31, 42, 4, 41, 5, 24, 44, 53]],
      [G], [BSDE 作为分析框架], [时间一致效用、风险测度与非线性期望], [[26, 13, 48, 36, 52, 49, 41, 37, 20, 17, 24, 39, 53, 30, 44]],
      [H], [有界对偶与 BSDE 表示], [直接对照 (1.1)–(1.4)], [[47, 20, 17]],
      [I], [无界超解与 inf 可达], [直接对照 (1.5)–(1.8)], [[24, 23]],
      [J], [无界二次 BSDE], [Briand–Hu 适定性，引出问题 A], [[6, 7]],
      [K], [无界标量 BSDE 四档增长], [Proposition 2.3 的来源], [[7, 38, 8, 27, 28, 46, 29, 30]],
      [L], [证明方法对照], [本文不采用的截断 / BMO / 上鞅路线], [[4, 21, 20, 17, 24]],
    )
  ],
  caption: [Introduction 文献的十二组分类。A–G 是背景铺垫，H–K 是直接对照与技术来源，L 是证明策略上的对照。],
) <tab-overview>

== A. 效用

引言第一段：Utility or risk measure is defined via axioms ... The reader is referred to [22, 26, 36, 20, 17, 16, 3] for utilities.

#figure(
  reftable(
    ..cite-item([22], [Duffie D., Epstein L.-G., 1992. Stochastic differential utility. _Econometrica_ 60, 353–394.], [随机微分效用，连续时间递归效用的经典来源。]),
    ..cite-item([26], [El Karoui N., Peng S., Quenez M.-C., 1997. Backward stochastic differential equations in finance. _Math. Finance_ 7(1), 1–71.], [金融中的 BSDE；既作效用文献，后文又作 BSDE 框架文献。]),
    ..cite-item([36], [Hu Y., Imkeller P., Müller M., 2005. Utility maximization in incomplete markets. _Ann. Appl. Probab._ 15, 1691–1712.], [不完全市场中的效用最大化，二次 BSDE 进入最优投资。]),
    ..cite-item([20], [Delbaen F., Peng S., Rosazza Gianin E., 2010. Representation of the penalty term of dynamic concave utilities. _Finance Stoch._ 14(3), 449–472.], [动态凹效用惩罚项的表示；后文是 (1.1) 型对偶的直接来源。]),
    ..cite-item([17], [Delbaen F., Hu Y., Bao X., 2011. Backward SDEs with superquadratic growth. _Probab. Theory Related Fields_ 150, 145–192.], [超二次增长 BSDE；后文 Theorems 2.1–2.2 给出有界情形的 BSDE 表示。]),
    ..cite-item([16], [Delbaen F., 2012. _Monetary Utility Functions_. Osaka University CSFI Lecture Notes, Osaka University Press.], [货币效用函数的系统论述。]),
    ..cite-item([3], [Beissner P., Lin Q., Riedel F., 2020. Dynamically consistent alpha-maxmin expected utility. _Math. Finance_ 30(3), 1073–1102.], [动态一致的 $alpha$-maxmin 期望效用。]),
  ),
  caption: [组别 A：效用（Utility）的参考文献。],
) <tab-A>

== B. 一致风险测度

引言：... [1, 14, 15] for coherent risk measures.

#figure(
  reftable(
    ..cite-item([1], [Artzner P., Delbaen F., Eber J.-M., Heath D., 1999. Coherent measures of risk. _Math. Finance_ 9(3), 203–228.], [一致性风险测度四公理的原始文献。]),
    ..cite-item([14], [Delbaen F., 2000. _Coherent Risk Measures_. Lecture Notes, Scuola Normale Superiore, Pisa.], [一致性风险测度讲义。]),
    ..cite-item([15], [Delbaen F., 2002. Coherent risk measures on general probability spaces. In: Sandmann, Schönbucher (eds.), _Advances in Finance and Stochastics_, Springer, 1–37.], [一般概率空间上的一致性风险测度。]),
  ),
  caption: [组别 B：一致性风险测度。],
) <tab-B>

== C. 凸风险测度

引言：... [34, 32, 33, 11, 12, 51] for convex risk measures.

#figure(
  reftable(
    ..cite-item([34], [Frittelli M., Rosazza Gianin E., 2002. Putting order in risk measures. _J. Banking Finance_ 26(7), 1473–1486.], [把风险测度写成凸的、有序的公理体系。]),
    ..cite-item([32], [Föllmer H., Schied A., 2002. Convex measures of risk and trading constraints. _Finance Stoch._ 6, 429–447.], [凸风险测度与交易约束。]),
    ..cite-item([33], [Föllmer H., Schied A., 2002. Robust preferences and convex measures of risk. In: Sandmann, Schönbucher (eds.), _Advances in Finance and Stochastics_, Springer, 39–56.], [稳健偏好与凸风险测度。]),
    ..cite-item([11], [Cheridito P., Delbaen F., Kupper M., 2004. Coherent and convex monetary risk measures for bounded càdlàg processes. _Stochastic Process. Appl._ 112, 1–22.], [有界 càdlàg 过程上的一致性/凸货币风险测度。]),
    ..cite-item([12], [Cheridito P., Delbaen F., Kupper M., 2005. Coherent and convex monetary risk measures for unbounded càdlàg processes. _Finance Stoch._ 9, 369–387.], [无界 càdlàg 过程上的相应结果；与本文“无界 endowment”主题相邻，但对象是过程而非终端随机变量。]),
    ..cite-item([51], [Smith Z., Bickel J., 2022. Weighted scoring rules and convex risk measures. _Oper. Res._ 70(6), 3371–3385.], [加权评分规则与凸风险测度。]),
  ),
  caption: [组别 C：凸风险测度。本文的 $rho_t = -U_t (-X)$ 落在这一支的动态版本上。],
) <tab-C>

== D. 货币风险测度

引言：... [45, 40] for monetary risk measures.

#figure(
  reftable(
    ..cite-item([45], [Mao T., Wang R., 2020. Risk aversion in regulatory capital principles. _SIAM J. Financial Math._ 11(1), 169–200.], [监管资本原则中的风险厌恶；货币型风险测度的应用背景。]),
    ..cite-item([40], [Jia G., Xia J., Zhao R., 2020. Monetary risk measures. arXiv:2012.06751.], [货币风险测度的综述性讨论。]),
  ),
  caption: [组别 D：货币风险测度。对应公理 (ii) 的平移不变。],
) <tab-D>

== E. 星形风险测度

引言：... [9, 44, 53] for star-shaped risk measures.

#figure(
  reftable(
    ..cite-item([9], [Castagnoli E., Cattelan G., Maccheroni F., Tebaldi C., Wang R., 2022. Star-shaped risk measures. _Oper. Res._ 70(5), 2637–2654.], [星形风险测度的静态理论。]),
    ..cite-item([44], [Laeven R. J. A., Rosazza Gianin E., Zullino M., 2023. Dynamic return and star-shaped risk measures via BSDEs. arXiv:2307.03447v2.], [经由 BSDE 的动态收益与星形风险测度；后文又列入动态版本与 BSDE 框架。]),
    ..cite-item([53], [Tian D., Wang X., 2023. Dynamic star-shaped risk measures and $g$-expectations. arXiv:2305.02481v1.], [动态星形风险测度与 $g$-期望。]),
  ),
  caption: [组别 E：星形风险测度。引言把它与一致性、凸、货币并列，作为风险测度公理化的晚近一支。],
) <tab-E>

== F. 动态效用 / 动态风险测度

引言：The dynamic version of this theme ... has received an extensive attention for example in [48, 35, 21, 49, 31, 42, 4, 41, 5, 24, 44, 53].

#figure(
  reftable(
    ..cite-item([48], [Peng S., 2004. Nonlinear expectations, nonlinear evaluations and risk measures. In: Frittelli, Runggaldier (eds.), _Stochastic Methods in Finance_, LNM 1856, Springer, 165–253.], [非线性期望、非线性评价与风险测度；$g$-期望路线的系统阐述。]),
    ..cite-item([35], [Frittelli M., Rosazza Gianin E., 2004. Dynamic convex risk measures. In: Szegö (ed.), _Risk Measures for the 21st Century_, Wiley, 227–248.], [动态凸风险测度。]),
    ..cite-item([21], [Detlefsen K., Scandolo G., 2005. Conditional and dynamic convex risk measures. _Finance Stoch._ 9, 539–561.], [条件与动态凸风险测度；后文列入“截断/BMO/上鞅”证明路线。]),
    ..cite-item([49], [Rosazza Gianin E., 2006. Risk measures via $g$-expectations. _Insur. Math. Econ._ 39, 19–34.], [用 $g$-期望构造风险测度。]),
    ..cite-item([31], [Föllmer H., Penner I., 2006. Convex risk measures and the dynamics of their penalty functions. _Stat. Decis._ 24, 61–96.], [凸风险测度惩罚函数的动态。]),
    ..cite-item([42], [Klöppel S., Schweizer M., 2007. Dynamic utility indifference valuation via convex risk measures. _Math. Finance_ 17, 599–627.], [经由凸风险测度的动态效用无差异定价。]),
    ..cite-item([4], [Bion-Nadal J., 2008. Dynamic risk measures: Time consistency and risk measures from BMO martingales. _Finance Stoch._ 12, 219–244.], [时间一致与 BMO 鞅；后文明确作为本文*不采用*的证明工具来源。]),
    ..cite-item([41], [Jiang L., 2008. Convexity, translation invariance and subadditivity for $g$-expectations and related risk measures. _Ann. Appl. Probab._ 18(1), 245–258.], [$g$-期望的凸性、平移不变与次可加性，对应公理 (ii)(iii)。]),
    ..cite-item([5], [Bion-Nadal J., 2009. Time consistent dynamic risk processes. _Stochastic Process. Appl._ 119, 633–654.], [时间一致的动态风险过程。]),
    ..cite-item([24], [Drapeau S., Kupper M., Rosazza Gianin E., Tangpi L., 2016. Dual representation of minimal supersolutions of convex BSDEs. _Ann. Inst. Henri Poincaré Probab. Stat._ 52(2), 868–887.], [无界情形的直接对照文献，见组别 I。]),
    ..cite-item([44], [Laeven, Rosazza Gianin, Zullino, 2023. 同上。], [动态星形风险测度，同时属于组别 E、G。]),
    ..cite-item([53], [Tian, Wang, 2023. 同上。], [动态星形风险测度与 $g$-期望，同时属于组别 E、G。]),
  ),
  caption: [组别 F：动态效用或动态风险测度。这是本文对象所属的时间参数化算子文献。],
) <tab-F>

== G. BSDE 作为时间一致动态效用、风险测度与非线性期望的框架

引言：BSDEs introduced by Pardoux and Peng [47] offer a significant framework ... See for example [26, 13, 48, 36, 52, 49, 41, 37, 20, 17, 24, 39, 53, 30, 44].

#figure(
  reftable(
    ..cite-item([26], [El Karoui, Peng, Quenez, 1997. 同上。], [金融 BSDE 的奠基综述，把倒向方程接到定价与对冲。]),
    ..cite-item([13], [Coquet F., Hu Y., Mémin J., Peng S., 2002. Filtration consistent nonlinear expectations and related $g$-expectation. _Probab. Theory Related Fields_ 123, 1–27.], [过滤一致非线性期望与 $g$-期望的等价。]),
    ..cite-item([48], [Peng, 2004. 同上。], [非线性期望讲义，BSDE 与风险测度的接口。]),
    ..cite-item([36], [Hu, Imkeller, Müller, 2005. 同上。], [二次 BSDE 用于不完全市场效用最大化。]),
    ..cite-item([52], [Tang S., 2006. Dual representation as stochastic differential games of BSDEs and dynamic evaluations. _C. R. Math. Acad. Sci. Paris_ 342, 773–778.], [BSDE 与动态评价的随机微分对策对偶表示。]),
    ..cite-item([49], [Rosazza Gianin, 2006. 同上。], [风险测度经由 $g$-期望。]),
    ..cite-item([41], [Jiang, 2008. 同上。], [$g$-期望上的凸性、平移不变、次可加。]),
    ..cite-item([37], [Hu Y., Ma J., Peng S., Yao S., 2008. Representation theorems for quadratic $cal(F)$-consistent nonlinear expectations. _Stochastic Process. Appl._ 118(9), 1518–1551.], [二次、$cal(F)$-一致非线性期望的表示定理。]),
    ..cite-item([20], [Delbaen, Peng, Rosazza Gianin, 2010. 同上。], [动态凹效用惩罚项的对偶表示。]),
    ..cite-item([17], [Delbaen, Hu, Bao, 2011. 同上。], [超二次 BSDE 与有界动态凹效用的表示。]),
    ..cite-item([24], [Drapeau et al., 2016. 同上。], [凸 BSDE 极小超解的对偶表示。]),
    ..cite-item([39], [Ji R., Shi X., Wang S., Zhou J., 2019. Dynamic risk measures for processes via BSDEs. _Insur. Math. Econ._ 86, 43–50.], [过程上的动态风险测度，经由 BSDE。]),
    ..cite-item([53], [Tian, Wang, 2023. 同上。], [动态星形风险测度与 $g$-期望。]),
    ..cite-item([30], [Fan S., Hu Y., Tang S., 2023. A user's guide to 1D nonlinear BSDEs with applications and open problems. arXiv:2309.06233v1.], [一维非线性 BSDE 指南；同时是 Proposition 2.3 的来源之一。]),
    ..cite-item([44], [Laeven, Rosazza Gianin, Zullino, 2023. 同上。], [动态星形风险测度经由 BSDE。]),
  ),
  caption: [组别 G：把 BSDE 当作时间一致动态偏好与非线性期望的分析框架。Pardoux–Peng [47] 在下一组单独列出。],
) <tab-G>

== H. 有界情形的对偶与 BSDE 表示

引言在写出 (1.1)–(1.4) 之后，点名三篇文献：Pardoux–Peng 引入方程，[20] 给出 $L^infinity$ 上任意动态凹效用的 (1.1) 型表示，[17, Theorems 2.1–2.2] 把它实现为唯一有界 BSDE 解。

#figure(
  reftable(
    ..cite-item([47], [Pardoux E., Peng S., 1990. Adapted solution of a backward stochastic differential equation. _Syst. Control Lett._ 14(1), 55–61.], [BSDE 适应解的原始文献。引言用来锚定整个分析框架。]),
    ..cite-item([20], [Delbaen, Peng, Rosazza Gianin, 2010. 同上。], [在额外温和条件下，$L^infinity$ 上任意动态凹效用都有 (1.1) 型表示。Theorem 3.1 要把这一方向推到无界 endowment。]),
    ..cite-item([17], [Delbaen, Hu, Bao, 2011. 同上。], [Theorems 2.1–2.2：$(U_t (xi), Z_t)$ 是 (1.3) 的唯一有界解，$g = f^*$ 至多二次增长。Theorem 3.1 的有界对照物。]),
  ),
  caption: [组别 H：有界 endowment 上已经走通的“对偶公式 $arrow.l.r$ 凸生成元 BSDE”。],
) <tab-H>

== I. 无界情形的极小超解与 inf 可达性

引言用两段写 Drapeau et al. [24] 的 Theorem 4.5 与 Theorem 4.6，并引用 [23] 作为极小超解的定义来源。这是本文最直接的对照。

#figure(
  reftable(
    ..cite-item([23], [Drapeau S., Heyne G., Kupper M., 2013. Minimal supersolutions of convex BSDEs. _Ann. Probab._ 41(6), 3973–4001.], [凸 BSDE 极小超解的定义与基本理论。引言用它解释 (1.7)：$Y$ càdlàg，随机积分是上鞅，$Y_T >= -xi$。]),
    ..cite-item([24], [Drapeau, Kupper, Rosazza Gianin, Tangpi, 2016. 同上。], [Theorem 4.5：在 $A_0 (cal(F)_T)$ 上，(1.5) 的 $Y$ 是唯一极小超解，未必是适应解。Theorem 4.6：若 inf 在 $Q_2$ 中达到，则超解变成 (1.3) 的适应解，且 $q_t in partial g(Z_t)$。引言指出 $Q_2$ 中 $L_T^q$ 本质有界，inf 一般达不到。Theorem 3.1 在一定程度上改进此文。]),
  ),
  caption: [组别 I：无界动态凸风险测度 / 动态凹效用经由极小超解的对偶表示。本文要把超解升为适应解，并证明 inf 可达。],
) <tab-I>

== J. Briand–Hu：无界二次 BSDE

引言在指出 [24] 的缺口之后，转而引用 Briand–Hu：对超二次 $f$（因而二次 $g$）以及有任意阶指数矩的无界 $xi$，(1.3) 仍有唯一适应解。由此提出问题 A 与问题 B。

#figure(
  reftable(
    ..cite-item([6], [Briand P., Hu Y., 2006. BSDE with quadratic growth and unbounded terminal value. _Probab. Theory Related Fields_ 136(4), 604–618.], [二次增长、无界终端值的存在性。]),
    ..cite-item([7], [Briand P., Hu Y., 2008. Quadratic BSDEs with convex generators and unbounded terminal conditions. _Probab. Theory Related Fields_ 141(3), 543–567.], [凸生成元、无界终端；引言强调 $sup_t abs(Y_t)$ 仍有任意阶指数矩，且比较定理与稳定性定理成立。Proposition 2.3(i) 直接引用此文 Corollary 6。]),
  ),
  caption: [组别 J：无界二次 BSDE 的适定性，用来把问题从“方程有没有解”转到“对偶 inf 能不能取到”。],
) <tab-J>

== K. 无界标量 BSDE 的四档增长：Proposition 2.3 的来源

引言：we first present recent existence and uniqueness results ... established in [7, 38, 8, 27, 28, 46, 29, 30] ... See Proposition 2.3.

#figure(
  reftable(
    ..cite-item([7], [Briand, Hu, 2008. 同上。], [二次增长 + 任意阶指数矩。Prop. 2.3(i) 来自该文 Corollary 6。]),
    ..cite-item([38], [Hu Y., Tang S., 2018. Existence of solution to scalar BSDEs with $L exp[sqrt(2 / lambda) log(1+L)]$-integrable terminal values. _Electron. Commun. Probab._ 23, Paper No. 27.], [线性增长生成元、对数指数可积终端值的存在性。Prop. 2.3(iv) 引用该文 Theorem 3.1。]),
    ..cite-item([8], [Buckdahn R., Hu Y., Tang S., 2018. Uniqueness of solution to scalar BSDEs with $L exp[mu sqrt(2 log(1+L))]$-integrable terminal values. _Electron. Commun. Probab._ 23, Paper No. 59.], [上述空间中的唯一性。Prop. 2.3(iv) 引用该文 Theorem 2.5。]),
    ..cite-item([27], [Fan S., Hu Y., 2019. Existence and uniqueness of solution to scalar BSDEs with $L exp[mu sqrt(2 log(1+L))]$-integrable terminal values: the critical case. _Electron. Commun. Probab._ 24, Paper No. 49.], [临界情形的存在唯一性；Prop. 2.3 的补充来源。]),
    ..cite-item([28], [Fan S., Hu Y., 2021. Well-posedness of scalar BSDEs with sub-quadratic generators and related PDEs. _Stochastic Process. Appl._ 131, 21–50.], [次二次生成元。Prop. 2.3(ii) 来自该文 Theorem 3.1。]),
    ..cite-item([46], [O H., Kim M.-C., Pak C.-G., 2021. Uniqueness of solution to scalar BSDEs with $L exp[mu_0 sqrt(2 log(1+L))]$-integrable terminal values: an $L^1$-solution approach. _C. R. Math._ 359(9), 1085–1095.], [$L^1$ 解观点下的唯一性；Prop. 2.3 的补充来源。]),
    ..cite-item([29], [Fan S., Hu Y., Tang S., 2023. Existence, uniqueness and comparison theorem on unbounded solutions of scalar super-linear BSDEs. _Stochastic Process. Appl._ 157, 335–375.], [超线性生成元。Prop. 2.3(iii) 来自该文 Theorem 2.4。]),
    ..cite-item([30], [Fan, Hu, Tang, 2023. User's guide. 同上。], [一维非线性 BSDE 的综述与未解决问题；Prop. 2.3 的总览来源。]),
  ),
  caption: [组别 K：Proposition 2.3 所汇总的无界标量 BSDE 适定性。四档增长分别对应 Theorem 3.1 的四种 $(xi, f)$ 情形。],
) <tab-K>

#figure(
  noblock[
    #set text(size: 9.2pt)
    #set par(first-line-indent: 0em, leading: 0.7em)
    #table(
      columns: (2.1cm, 2.4cm, 1fr, 3.3cm),
      inset: (x: 6pt, y: 6.5pt),
      align: (center + horizon, left + horizon, left + horizon, left + horizon),
      fill: (_, y) => if y == 0 { accent } else if calc.odd(y) { pale } else { white },
      stroke: (_, y) => if y == 0 { (bottom: 0.7pt + accent) } else { (bottom: 0.35pt + luma(210)) },
      table.header(
        text(fill: white, weight: "bold")[Prop. 2.3],
        text(fill: white, weight: "bold")[生成元增长],
        text(fill: white, weight: "bold")[终端值所属空间（示意）],
        text(fill: white, weight: "bold")[主要来源],
      ),
      [(i)], [二次 (H1)], [$inter.big_(mu > 0) exp(mu L)$], [[7] Corollary 6],
      [(ii)], [次二次 (H2)], [$inter.big_(mu > 0) exp(mu L^(2 / alpha^*))$], [[28] Theorem 3.1],
      [(iii)], [超线性 (H3)], [$L exp[mu (ln L)^((1/2 + lambda) and (2 lambda))]$], [[29] Theorem 2.4],
      [(iv)], [线性 (H4)], [$L exp[mu (ln L)^(1/2)]$，需 $mu > gamma sqrt(2 T)$], [[38] Thm 3.1，[8] Thm 2.5],
    )
  ],
  caption: [Proposition 2.3 四档与文献来源的对照。增长假设 (H1)–(H4) 在 §2 中给出；它们分别对应 $g = f^*$ 的四种增长，因而也对应 $f$ 的四种对偶增长。],
) <tab-prop23>

== L. 证明方法对照：本文不走的路线

引言：The whole idea is distinguished from those used in [4, 21, 20, 17, 24] where some truncation and approximation arguments, the BMO-martingale theory, Doob–Meyer decomposition of a supermartingale and some supermartingale property are usually employed.

#figure(
  reftable(
    ..cite-item([4], [Bion-Nadal, 2008. 同上。], [时间一致动态风险测度；BMO 鞅是主要工具。]),
    ..cite-item([21], [Detlefsen, Scandolo, 2005. 同上。], [条件与动态凸风险测度；惩罚函数与动态相容的经典处理。]),
    ..cite-item([20], [Delbaen, Peng, Rosazza Gianin, 2010. 同上。], [有界动态凹效用的惩罚项表示；引言把它同时放在“结果对照”和“方法对照”两处。]),
    ..cite-item([17], [Delbaen, Hu, Bao, 2011. 同上。], [超二次 BSDE；有界解常用截断与 BMO。]),
    ..cite-item([24], [Drapeau et al., 2016. 同上。], [极小超解路线本身就依赖上鞅性质与 Doob–Meyer 型分解。]),
  ),
  caption: [组别 L：引言点名的旧证明路线。本文改用 Young、Gronwall、新检验函数的 Itô 计算，再加上 Fenchel–Moreau 与 de la Vallée-Poussin。],
) <tab-L>

== 交叉出现：同一文献在引言里的不同角色

#figure(
  noblock[
    #set text(size: 8.7pt)
    #set par(first-line-indent: 0em, leading: 0.62em)
    #table(
      columns: (1.2cm, 3.6cm, 1fr),
      inset: (x: 5.5pt, y: 6pt),
      align: (center + horizon, left + horizon, left + horizon),
      fill: (_, y) => if y == 0 { accent } else if calc.odd(y) { pale } else { white },
      stroke: (_, y) => if y == 0 { (bottom: 0.7pt + accent) } else { (bottom: 0.35pt + luma(210)) },
      table.header(
        text(fill: white, weight: "bold")[编号],
        text(fill: white, weight: "bold")[出现组别],
        text(fill: white, weight: "bold")[角色如何切换],
      ),
      [[20]], [A, G, H, L], [先作效用文献，再作 BSDE 框架，再作 (1.1) 的直接来源，最后作为本文不采用的证明路线。],
      [[17]], [A, G, H, L], [先作效用文献，再作超二次 BSDE 框架，再作有界唯一解 Theorems 2.1–2.2，最后列入旧证明方法。],
      [[24]], [F, G, I, L], [动态风险测度、BSDE 框架、无界超解的直接对照，以及上鞅/Doob–Meyer 路线。],
      [[26]], [A, G], [既是效用文献，也是金融 BSDE 框架。],
      [[36]], [A, G], [既是效用最大化，也是二次 BSDE 应用。],
      [[48]], [F, G], [动态非线性期望 / 风险测度，同时是 BSDE 框架。],
      [[49]], [F, G], [$g$-期望风险测度，两处都点到。],
      [[41]], [F, G], [$g$-期望的凸性与平移不变。],
      [[4]], [F, L], [动态风险测度文献，同时是 BMO 方法的代表。],
      [[21]], [F, L], [动态凸风险测度，同时列入旧证明方法。],
      [[7]], [J, K], [既引出问题 A，也是 Prop. 2.3(i) 的来源。],
      [[30]], [G, K], [既作 BSDE 应用指南，也是 Prop. 2.3 的来源。],
      [[44]], [E, F, G], [星形、动态、BSDE 三条线在同一篇里汇合。],
      [[53]], [E, F, G], [同上，动态星形风险测度与 $g$-期望。],
    )
  ],
  caption: [Introduction 中多次出现的文献。编号复用并不表示引言在重复堆砌，而是同一篇论文在背景、对照、方法三个层次上都被用到。],
) <tab-cross>

== 按功能分层看这张文献网

把上面十二组再压成三层，引言的写法就清楚了。

#figure(
  noblock[
    #set text(size: 9.2pt)
    #set par(first-line-indent: 0em, leading: 0.7em)
    #table(
      columns: (2.3cm, 1fr, 3.8cm),
      inset: (x: 6.5pt, y: 7pt),
      align: (left + horizon, left + horizon, left + horizon),
      fill: (_, y) => if y == 0 { accent } else if calc.odd(y) { pale } else { white },
      stroke: (_, y) => if y == 0 { (bottom: 0.7pt + accent) } else { (bottom: 0.35pt + luma(210)) },
      table.header(
        text(fill: white, weight: "bold")[层次],
        text(fill: white, weight: "bold")[引言中的任务],
        text(fill: white, weight: "bold")[对应组别],
      ),
      [背景铺垫],
      [先把效用、一致性/凸/货币/星形风险测度、以及它们的动态版本放到地图上，说明本文对象是动态凹效用（等价于动态凸风险测度），重点是定义域里的无界随机变量。],
      [A–G],
      [直接对照],
      [有界情形 [20, 17] 已经把对偶接到有界 BSDE 解；无界情形 [24, 23] 只得到极小超解，且 inf 在 $Q_2$ 中未必可达；[6, 7] 说明方程侧其实已经有无界适应解。于是问题变成选对 $Q(xi, f)$。],
      [H–J],
      [技术来源],
      [四档无界 BSDE 适定性收成 Prop. 2.3，支撑 Theorem 3.1；证明改走 Young–Gronwall–Itô 与凸分析，明确区别于 [4, 21, 20, 17, 24] 的截断、BMO 与上鞅分解。],
      [K–L],
    )
  ],
  caption: [Introduction 文献的三层功能。读引言时，背景层可以快翻，对照层与技术层需要对着 (1.1)–(1.9) 看。],
) <tab-layers>

#v(1.2em)
#noblock[
  #set text(size: 9.5pt, fill: luma(70))
  #line(length: 100%, stroke: 0.4pt + luma(180))
  #v(0.4em)
  文献信息据论文文末 References 逐条核对。引言中的编号、定理号与公式号均按 Fan–Hu–Tang (2026) preprint 原文。
]
