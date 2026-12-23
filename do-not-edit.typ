// ============================================================
//  設定ファイル（このファイルは書き換えない）
//
//  論文を書くファイル（sotsuron.typ）と同じ場所に置いてください。
//
//  ※ 管理者向け：設定はすべてこの1ファイルにまとめています。
//     直すときは、このファイルを直接編集してください。
// ============================================================

// ============================================================
// setting.typ — メインテンプレート（卒論 / レポート共用）
// ============================================================

// ============================================================
// i18n.typ — 翻訳辞書・日付・和暦
// ============================================================

// --- 定理環境の翻訳辞書 ---
#let trans = (
  en: (
    Proposition: "Proposition",
    Theorem:     "Theorem",
    Table:       "Table",
    Figure:      "Figure",
    Assumption:  "Assumption",
    Definition:  "Definition",
    Corollary:   "Corollary",
    Lemma:       "Lemma",
    Remark:      "Remark",
    Example:     "Example",
    Claim:       "Claim",
    Fact:        "Fact",
    Proof:       "Proof",
    Hypothesis:  "Hypothesis",
  ),
  jp: (
    Proposition: "命題",
    Theorem:     "定理",
    Table:       "表",
    Figure:      "図",
    Assumption:  "仮定",
    Definition:  "定義",
    Corollary:   "系",
    Lemma:       "補題",
    Remark:      "注意",
    Example:     "例",
    Claim:       "主張",
    Fact:        "事実",
    Proof:       "証明",
    Hypothesis:  "仮説",

  ),
)

// --- 複数形辞書（英語の相互参照用） ---
#let plurals_dic = (
  "Proposition": "Propositions",
  "Theorem":     "Theorems",
  "Lemma":       "Lemmata",
  "Definition":  "Definitions",
  "Table":       "Tables",
  "Assumption":  "Assumptions",
  "Figure":      "Figures",
  "Example":     "Examples",
  "Fact":        "Facts",
  "Claim":       "Claims",
)

// --- 証明環境の名前 ---
#let proofname(name, lang) = {
  if lang == "en" { return "Proof of " + name + "." }
  if lang == "jp" { return name + "の証明." }
}

// --- QED マーク ---
#let QERmark(lang) = {
  if lang == "en" { return $qed$ }
  if lang == "jp" { return [(証了)] }
}

// --- アブストラクト見出し ---
#let abstract_name = (
  "en": [#smallcaps[Abstract]],
  "jp": "概要",
)

// --- 月名辞書 ---
#let tjk_month_name = (
  "en": (
    "1": "January",   "2": "February", "3": "March",
    "4": "April",      "5": "May",      "6": "June",
    "7": "July",       "8": "August",   "9": "September",
    "10": "October",  "11": "November", "12": "December",
  ),
  "en-abr": (
    "1": "Jan.", "2": "Feb.", "3": "Mar.",
    "4": "Apr.", "5": "May",  "6": "Jun.",
    "7": "Jul.", "8": "Aug.", "9": "Sep.",
    "10": "Oct.", "11": "Nov.", "12": "Dec.",
  ),
  "jp": (
    "1": "睦月",  "2": "如月",  "3": "弥生",
    "4": "卯月",  "5": "皐月",  "6": "水無月",
    "7": "文月",  "8": "葉月",  "9": "長月",
    "10": "神無月", "11": "霜月", "12": "師走",
  ),
)

// --- 和暦変換 ---
#let tjk_wareki(year) = {
  if year >= 2019      { return "令和" + str(year - 2018) }
  else if year >= 1989 { return "平成" + str(year - 1988) }
  else if year >= 1926 { return "昭和" + str(year - 1925) }
  else if year >= 1912 { return "大正" + str(year - 1911) }
  else if year >= 1868 { return "明治" + str(year - 1867) }
  else                 { return str(year) }
}

// --- 今日の日付（複数フォーマット対応） ---
#let Today(style: "mdy-en") = {
  let y = datetime.today().year()
  let m = datetime.today().month()
  let d = datetime.today().day()
  if style == "ymd-en"         { return str(y) + " " + tjk_month_name.en.at(str(m)) + " " + str(d) }
  if style == "mdy-en"         { return tjk_month_name.en.at(str(m)) + " " + str(d) + ", " + str(y) }
  if style == "mdy-en-abr"     { return tjk_month_name.en-abr.at(str(m)) + " " + str(d) + ", " + str(y) }
  if style == "ymd-jp"         { return str(y) + "年" + str(m) + "月" + str(d) + "日" }
  if style == "ymd-jp-nengou"  { return tjk_wareki(y) + "年" + str(m) + "月" + str(d) + "日" }
  if style == "ymd-jp-wareki"  { return tjk_wareki(y) + "年 " + tjk_month_name.jp.at(str(m)) + str(d) + "日" }
}

// ============================================================
// theorems.typ — 定理環境（lemmify 0.1.8）
// 各環境が独立した番号を持つ（定理1, 定義1, 補題1, …）
// ============================================================

#import "@preview/lemmify:0.1.8": *

// --- イタリック体で本文を表示する環境（定理系） ---
#let _italic-kinds = ("定理", "命題", "補題", "系", "主張", "事実", "注意")

// --- スタイル関数 ---
#let _thm-style(thm-type, name, number, body) = {context{
  block(width: 100%, breakable: true, above: par.leading, below: par.leading)[#align(left)[
    *#thm-type #number*#if name != none [ (#name).]#if name == none [.]
    #h(0.3em)
    #if thm-type in _italic-kinds { emph(body) } else { body }
  ]]
}}

// --- 共通スタイル ---
#let _my-styling = (
  thm-styling:   _thm-style,
  thm-numbering: thm-numbering-linear,
)

// --- 環境ごとに独立したグループを定義 ---
#let (theorem, rules: _r1) = new-theorems("grp-theorem", ("theorem": "定理"),  .._my-styling)
#let (prop,    rules: _r2) = new-theorems("grp-prop",    ("prop":    "命題"),  .._my-styling)
#let (lemma,   rules: _r3) = new-theorems("grp-lemma",   ("lemma":   "補題"),  .._my-styling)
#let (rem,     rules: _r4) = new-theorems("grp-rem",     ("rem":     "注意"),  .._my-styling)
#let (cor,     rules: _r5) = new-theorems("grp-cor",     ("cor":     "系"),    .._my-styling)
#let (claim,   rules: _r6) = new-theorems("grp-claim",   ("claim":   "主張"),  .._my-styling)
#let (fact,    rules: _r7) = new-theorems("grp-fact",    ("fact":    "事実"),  .._my-styling)
#let (defi,    rules: _r8) = new-theorems("grp-defi",    ("defi":    "定義"),  .._my-styling)
#let (assump,  rules: _r9) = new-theorems("grp-assump",  ("assump":  "仮定"),  .._my-styling)
#let (ex,      rules: _rA) = new-theorems("grp-ex",      ("ex":      "例"),    .._my-styling)
#let (hypo,    rules: _rB) = new-theorems("grp-hypo",    ("hypo":    "仮説"),    .._my-styling)


// --- 全ルールを合成 ---
#let thm-rules(body) = {
  show: _r1; show: _r2; show: _r3; show: _r4; show: _r5
  show: _r6; show: _r7; show: _r8; show: _r9; show: _rA
  show: _rB
  body
}

// --- 証明環境（番号なし・QED マーク付き） ---
#let proof(name: none, body) = {context{
  block(width: 100%, breakable: true, above: par.leading, below: par.leading)[
    #if name == none [*証明.*]
    #if name != none [*#name の証明.*]
    #body #h(1fr) (証了)
  ]
}}

// ============================================================
// math-utils.typ — 数式の自動番号付け・参照スタイル・演算子
// ============================================================


// --- コンテンツから改行を除去するヘルパー ---
#let content_remove_br(cont) = {
  if cont.has("body") {
    let valuecon = cont.body.at("children")
    let val_num = valuecon.len()
    let value = ""
    for i in range(1, val_num - 1) {
      value = value + valuecon.at(i)
    }
    return value
  } else {
    return cont
  }
}

// --- 自動番号付き数式（aeq） ---
// 参照された数式のみに番号を振る仕組み
#let tjk_numb_style(tag, tlabel, name) = {
  if tag == true {
    if name == none { return it => "(" + str(tlabel) + ")" }
    else { return it => "(" + str(name) + ")" }
  } else {
    return "(1)"
  }
}

#let aeq(tlabel, name: none, tag: false, body) = {
  context[
    #let eql = counter("auto-numbering-eq" + str(tlabel))
    #if eql.final().at(0) == 1 {
      [#math.equation(numbering: tjk_numb_style(tag, tlabel, name), block: true)[#body]
       #label(str(tlabel))]
      if tag == true { counter(math.equation).update(i => i - 1) }
    } else {
      [#math.equation(numbering: none, block: true)[#body]]
    }
  ]
}

// --- 数式の参照スタイル ---
#let eq_refstyle(it, lang: "en") = {
  let lbl = it.target
  let eq = math.equation
  let el = it.element
  let eql = counter("auto-numbering-eq" + str(lbl))
  eql.update(1)
  if el != none and el.func() == eq {
    link(lbl)[
      #numbering(el.numbering, ..counter(eq).at(el.location()))
    ]
  } else { it }
}

// --- 複数参照（refs） ---
#let plurals(single, dict) = {
  if single in dict.keys() { return dict.at(single) }
  else { return single }
}

#let ref_tag(it) = {
  show ref: it => { return it.element.supplement }
  ref(it)
}

#let refs(..sink, dict: plurals_dic, add: " and ", comma: ", ") = {
  let args = sink.pos()
  let numargs = args.len()
  if numargs == 1 {
    link(ref(args.at(0)).target)[#ref(args.at(0))]
  } else {
    show ref: it => plurals(it.element.supplement.text, dict)
    ref(args.at(0)) + " "
    show ref: it => {
      let c_eq = it.element.counter
      numbering(it.element.numbering, ..c_eq.at(it.element.location()))
    }
    if numargs == 2 {
      link(ref(args.at(0)).target)[#ref(args.at(0))] + "" + add + "" + link(ref(args.at(1)).target)[#ref(args.at(1))]
    } else {
      for i in range(numargs) {
        if i < numargs - 1 {
          link(ref(args.at(i)).target)[#ref(args.at(i))] + comma + ""
        } else {
          add + "" + link(ref(args.at(i)).target)[#ref(args.at(i))]
        }
      }
    }
  }
}

// --- よく使う数学演算子 ---
#let Pro(..sink) = {
  let args = sink.pos()
  let event = content_remove_br(args.at(0))
  if args.len() <= 1 {
    $op("Pr")(event)$
  } else {
    let condition = content_remove_br(args.at(1))
    $op("Pr")(event mid(|) condition)$
  }
}

#let argmax = $op("arg max", limits: #true)$
#let argmin = $op("arg min", limits: #true)$
#let cdot   = $dot.c$
#let cdots  = $dots.c$


// --- 段落を切らないブロック数式（ceq） ---
// Typst ではブロック数式が段落境界を生むため、
// first-line-indent: all のとき数式直後の文が字下げされてしまう。
// ceq は数式を box で包んで段落境界を消す。
//
// 使い分け：
//   $ f(x) = x^2 $        ← 通常のブロック数式（直後に新段落＝字下げ）
//   #ceq[$ f(x) = x^2 $]  ← 直後は同じ段落の続き（字下げなし）
//
// ラベルを付ける場合は ceq の外に付ける：
//   #ceq[$ f(x) = x^2 $]<eq:fx>

#let ceq(body) = {
[\
  #box(width: 1fr, body)\
]}

// ============================================================
// layout-utils.typ — レイアウト補助・回帰表・チェッカー
// ============================================================

// --- 均等割り付け ---
// moji 文字分の幅に body の文字を均等に配置する
// 例：#waritsuke(4, "氏名") → 「氏　　名」（4文字幅に均等配置）
#let waritsuke(moji, body) = {
  context {
    let char_width = measure[あ].width
    let total_width = char_width * moji
    let chars = if type(body) == str { body.clusters() } else { (body,) }
    let n = chars.len()
    if n <= 1 {
      box(width: total_width, align(center, body))
    } else {
      let gap = (total_width - char_width * n) / (n - 1)
      for (i, c) in chars.enumerate() {
        c
        if i < n - 1 { h(gap) }
      }
    }
  }
}

// --- インデント制御 ---
#let indent() = { h(1.2em) }

// --- 補論（Appendix） ---
#let Appendix(body, name: [*補論*], numbering: "A.1.", newpage: false) = {
  if newpage == true { pagebreak() }
  counter(heading).update(0)
  set heading(numbering: numbering)
  align(center)[#text(size: 2.0em)[#name]]
  body
}

// --- 図表目次 ---
#let list-of-figures(title: "図一覧") = {
  outline(title: title, target: figure.where(kind: image))
}

#let list-of-tables(title: "表一覧") = {
  outline(title: title, target: figure.where(kind: table))
}

// ============================================================
// ウォーターマーク（透かし）
// ============================================================
// 通常は project.with(draft-watermark: "草稿") で指定する
// （draft: true のときのみ表示される）
// 単独で使う場合：#show: watermark.with(text: "草稿")
#let watermark(
  text: "草稿",
  color: luma(210),
  angle: 45deg,
  size: 72pt,
  body,
) = {
  set page(background:
    rotate(angle,
      std.text(
        size: size,
        fill: color,
        weight: "bold",
        tracking: 0.1em,
        text,
      )
    )
  )
  body
}

// ============================================================
// 回帰表の自動生成
// ============================================================
// 使い方：
//   #reg-table(
//     dep-var: "消費成長率",
//     vars:  ("定数項", "GDP成長率", "投資比率"),
//     coefs: ("0.523",  "0.341",     "0.187"),
//     ses:   ("0.112",  "0.098",     "0.076"),
//     stars: (3, 2, 1),     // 3=***, 2=**, 1=*, 0=なし
//     stats: (obs: "40", r2: "0.612", adj-r2: none, f-stat: none),
//     caption: [OLS推定結果],
//   )

#let _stars(n) = {
  if n == 3      { super[#{[\*] * 3}] }
  else if n == 2 { super[#{[\*] * 2}] }
  else if n == 1 { super[\*] }
  else           { [] }
}

#let reg-table(
  dep-var: "",
  vars:    (),
  coefs:   (),
  ses:     (),
  stars:   (),
  stats:   (obs: none, r2: none, adj-r2: none, f-stat: none),
  caption: [],
  note:    "*** p<0.01、** p<0.05、* p<0.1。括弧内は標準誤差。",
) = {
  let rows = ()
  for i in range(vars.len()) {
    let s = if i < stars.len() { stars.at(i) } else { 0 }
    rows.push(table.cell(align: left)[#vars.at(i)])
    rows.push(table.cell(align: center)[#coefs.at(i)#_stars(s)])
    rows.push(table.cell(align: left)[])
    rows.push(table.cell(align: center, text(fill: luma(90))[(#ses.at(i))]))
  }

  let stat-rows = ()
  if stats.obs     != none { stat-rows.push(table.cell(align: left)[観測数]);          stat-rows.push(table.cell(align: center)[#stats.obs]) }
  if stats.r2      != none { stat-rows.push(table.cell(align: left)[$R^2$]);           stat-rows.push(table.cell(align: center)[#stats.r2]) }
  if stats.adj-r2  != none { stat-rows.push(table.cell(align: left)[調整済み $R^2$]);  stat-rows.push(table.cell(align: center)[#stats.adj-r2]) }
  if stats.f-stat  != none { stat-rows.push(table.cell(align: left)[F統計量]);         stat-rows.push(table.cell(align: center)[#stats.f-stat]) }

  figure(
    {
      table(
        columns: (auto, auto),
        stroke: none,
        table.hline(stroke: 1.5pt),
        table.cell(align: left)[*変数*],
        table.cell(align: center)[*#dep-var*],
        table.hline(stroke: 0.8pt),
        ..rows,
        table.hline(stroke: 0.8pt),
        ..stat-rows,
        table.hline(stroke: 1.5pt),
      )
      if note != none {
        v(0.3em)
        text(size: 0.85em)[#note]
      }
    },
    caption: caption,
    kind: table,
  )
}

// ============================================================
// 卒論チェッカー（draft-mode 時に警告を表示）
// ============================================================
// 通常は project.with(draft: true / false) から自動的に適用される
// （main.typ に #show: thesis-checker... と書く必要はない）
// project を使わずに単独で使う場合：
//   #show: thesis-checker.with(draft-mode: true)
#let thesis-checker(draft-mode: true, body) = {
  // 句読点の統一（常に適用）
  // ※ return body だけだと、上に書いた show が効かないまま返るので、
  //    提出版では show を含めたブロックごと返す
  if not draft-mode {
    return {
      show "，": "、"
      show "．": "。"
      body
    }
  }
  show "，": "、"
  show "．": "。"

  // --- 以下は draft-mode: true の時のみ ---

  // 1. 全角英数字の警告
  show regex("[Ａ-Ｚａ-ｚ０-９]"): it => {
    text(fill: red, weight: "bold")[#it (※半角に直す!)]
  }
  // 2. 「です・ます」調の検知
  show regex("(です|ます|ました|ません|でしょう)[。、．，]"): it => {
    text(fill: red, weight: "bold")[#it (※「だ・である」に統一!)]
  }
  // 3. 話し言葉の検知
  //    「なのである」「なのでは」は書き言葉なので警告しない
  //    「でも」は文頭のときだけ警告する（「日本でも」「それでも」などは対象外）
  show regex("なのであ|なのでは|なので|だけど|すごく|やっぱり|どうしても"): it => {
    if it.text in ("なのであ", "なのでは") { it }
    else { text(fill: red, weight: "bold")[#it (※学術的な表現に修正!)] }
  }
  show regex("[^。、\\s]?でも[、，]"): it => {
    if not it.text.starts-with("でも") { it }
    else { text(fill: red, weight: "bold")[#it (※学術的な表現に修正!)] }
  }
  // 4. 図表番号の手打ち警告
  show regex("(図|表)[0-9０-９]+"): it => {
    text(fill: red, weight: "bold")[#it (※手打ち禁止！ \@ラベル を使う!)]
  }
  // 章・節番号の手打ち警告
  // （見出しや @ラベル で自動生成された番号には、setting.typ が
  //   見えない文字を挟んでいるので反応しない）
  // 「第2.1節」は cjk-spacer が「.」の後で文字列を分割するため、「第2.」で検知する
  show regex("第[0-9０-９]+(章|節|[.])"): it => {
    if it.text.ends-with(".") {
      text(fill: red, weight: "bold")[(※手打ち禁止！ \@ラベル を使う!) #it]
    } else {
      text(fill: red, weight: "bold")[#it (※手打ち禁止！ \@ラベル を使う!)]
    }
  }
  // 5. キャプション忘れ検知
  show figure: it => {
    if it.caption == none and (it.kind == image or it.kind == table) {
      v(1em)
      align(center)[
        #text(fill: red, weight: "bold", size: 1.1em)[
          【警告：図表にキャプション（タイトル）がありません！】
        ]
      ]
      it
    } else { it }
  }

  body
}


// ============================================================
// 複数モデル比較表（reg-table-multi）
// ============================================================
// 使い方：
//   #reg-table-multi(
//     dep-var: "消費成長率",
//     vars: ("定数項", "GDP成長率", "投資比率"),
//     models: (
//       (coefs: ("0.52", "0.34", none),   ses: ("0.11", "0.12", none),   stars: (3, 2, 0), obs: "40", r2: "0.450"),
//       (coefs: ("0.48", "0.28", "0.19"), ses: ("0.10", "0.14", "0.08"), stars: (3, 1, 1), obs: "40", r2: "0.520"),
//     ),
//     caption: [推定結果],
//   )
// models の各要素に label:"(A)" を指定すると列見出しを変更できる
// dep-var は全列共通。モデルごとに異なる場合は各モデルに dep-var を指定

#let reg-table-multi(
  dep-var:  none,
  vars:     (),
  models:   (),
  caption:  [],
  note:     "*** p<0.01、** p<0.05、* p<0.1。括弧内は標準誤差。",
) = {
  let nm = models.len()
  let nv = vars.len()

  // ── ヘッダ行 ──
  let header = (table.cell(align: left)[],)
  for (i, m) in models.enumerate() {
    let lbl = if "label" in m { m.label } else { "(" + str(i + 1) + ")" }
    header.push(table.cell(align: center)[*#lbl*])
  }

  // ── 被説明変数行（任意） ──
  let dep-row = ()
  if dep-var != none {
    dep-row.push(table.cell(align: left)[])
    for m in models {
      let dv = if "dep-var" in m { m.dep-var } else { dep-var }
      dep-row.push(table.cell(align: center)[#dv])
    }
  }

  // ── 係数 + 標準誤差行 ──
  let coef-rows = ()
  for j in range(nv) {
    // 係数行
    coef-rows.push(table.cell(align: left)[#vars.at(j)])
    for m in models {
      let c  = if j < m.coefs.len() { m.coefs.at(j) } else { none }
      let st = if j < m.stars.len() { m.stars.at(j) } else { 0 }
      if c != none {
        coef-rows.push(table.cell(align: center)[#c#_stars(st)])
      } else {
        coef-rows.push(table.cell(align: center)[])
      }
    }
    // 標準誤差行
    coef-rows.push(table.cell(align: left)[])
    for m in models {
      let se = if j < m.ses.len() { m.ses.at(j) } else { none }
      if se != none {
        coef-rows.push(table.cell(align: center, text(fill: luma(90))[(#se)]))
      } else {
        coef-rows.push(table.cell(align: center)[])
      }
    }
  }

  // ── 統計量行 ──
  let stat-keys   = ("obs",    "r2",   "adj-r2",         "f-stat")
  let stat-labels = ([観測数], [$R^2$], [調整済み $R^2$], [F統計量])
  let stat-rows = ()
  for k in range(stat-keys.len()) {
    let key = stat-keys.at(k)
    if models.any(m => key in m) {
      stat-rows.push(table.cell(align: left)[#stat-labels.at(k)])
      for m in models {
        let val = if key in m { m.at(key) } else { none }
        stat-rows.push(table.cell(align: center)[#if val != none { val }])
      }
    }
  }

  figure(
    {
      table(
        columns: (auto,) + (1fr,) * nm,
        stroke: none,
        table.hline(stroke: 1.5pt),
        ..header,
        ..dep-row,
        table.hline(stroke: 0.8pt),
        ..coef-rows,
        table.hline(stroke: 0.8pt),
        ..stat-rows,
        table.hline(stroke: 1.5pt),
      )
      if note != none {
        v(0.3em)
        text(size: 0.85em)[#note]
      }
    },
    caption: caption,
    kind: table,
  )
}


// ============================================================
// 変数定義表（var-table）
// ============================================================
// 使い方：
//   #var-table(
//     vars: (
//       ($Y_(i t)$, [企業 $i$ の売上高（対数）], [〇〇DB]),
//       ($X_(i t)$, [〇〇導入ダミー]),
//     ),
//   )
// 各要素は (変数名, 定義) または (変数名, 定義, 出典) の配列

#let var-table(
  vars:    (),
  caption: [変数の定義],
) = {
  figure(
    table(
      columns: (auto, 1fr, auto),
      align: (left, left, left),
      stroke: none,
      table.hline(stroke: 1.5pt),
      table.header([*変数名*], [*定義*], [*出典*]),
      table.hline(stroke: 0.8pt),
      ..for v in vars {
        let source = if v.len() > 2 { v.at(2) } else { [] }
        (v.at(0), v.at(1), source)
      },
      table.hline(stroke: 1.5pt),
    ),
    caption: caption,
    kind: table,
  )
}


// ============================================================
// 謝辞（acknowledgement）
// ============================================================
// 使い方：
//   #acknowledgement[
//     本論文の執筆にあたり、〇〇先生にご指導いただいた。
//   ]

#let acknowledgement(title: "謝辞", body) = {
  pagebreak()
  heading(level: 1, numbering: none, title)
  body
}

// ============================================================
// draft-tools.typ — 執筆支援ツール
//   TODO管理・文字数カウンター・章ごと進捗・提出前チェックリスト
// ============================================================


// ────────────────────────────────────────────
// ドラフトモードの状態
// ────────────────────────────────────────────
// project.with(draft: true / false) の値がここに保存される。
// このファイルのツールはすべてこの値を見て、
// draft: false のときは自動的に何も出力しなくなる。
//
//   #draft-only[...]   ドラフト時のみ表示される内容
//   #final-only[...]   提出版（draft: false）のみ表示される内容
//   is-draft()         context 内で使う判定関数
//                      例：#context if is-draft() [執筆中]

#let _draft-state = state("tjk-draft", true)

#let is-draft() = _draft-state.get()

#let draft-only(body) = context { if _draft-state.get() { body } }
#let final-only(body) = context { if not _draft-state.get() { body } }


// ────────────────────────────────────────────
// TODO / メモ
// ────────────────────────────────────────────
// 使い方：
//   本文中に #todo[ここにデータを追加] と書く
//   → 黄色いハイライトで表示される
//   末尾に #todo-list() を置くと TODO 一覧が自動生成される
//   draft: false のときはどちらも非表示になる

#let _todo-counter = counter("tjk-todo")

#let todo(body) = draft-only({
  _todo-counter.step()
  [#metadata(body)<tjk-todo-item>]
  box(
    fill: rgb("#FFF3CD"),
    inset: (x: 0.4em, y: 0.2em),
    radius: 2pt,
  )[#text(fill: rgb("#856404"), weight: "bold", size: 0.85em)[TODO:] #body]
})

#let todo-list(title: "TODO一覧") = {
  context {
    if not _draft-state.get() { return }
    let n = _todo-counter.final().at(0)
    if n > 0 {
      heading(level: 1, numbering: none, title)
      let items = query(<tjk-todo-item>)
      for item in items {
        // 表紙を除いた、フッターと同じページ番号
        let pg = counter(page).at(item.location()).first()
        [+ #item.value（p.#pg）\ ]
      }
    }
  }
}


// ────────────────────────────────────────────
// ドラフトフッター（ページ数 + 推定文字数）
// ────────────────────────────────────────────
// 通常は project.with(draft: true, target-chars: 20000) で自動的に有効になる
// （draft: false にするとふつうのページ番号に戻る）
//
// chars-per-page: 1ページあたりの推定文字数（12pt, A4, 余白1inで約800字）
// 正確な文字数ではなくあくまで目安

#let _draft-footer(target-chars: 20000, chars-per-page: 800) = context {
  let current = counter(page).get().at(0)
  let total = counter(page).final().at(0)
  let estimated = total * chars-per-page
  align(center)[
    #text(size: 0.85em)[#current / #total]
    #h(2em)
    #text(size: 0.75em, fill: luma(130))[
      推定 約#estimated 字 / 目標 #target-chars 字
    ]
  ]
}

// project を使わずに単独で使う場合：
//   #show: draft-counter.with(target-chars: 20000)
#let draft-counter(target-chars: 20000, chars-per-page: 800, body) = {
  set page(footer: _draft-footer(
    target-chars: target-chars, chars-per-page: chars-per-page,
  ))
  body
}


// ────────────────────────────────────────────
// 章ごとの進捗表示
// ────────────────────────────────────────────
// 使い方：任意の位置に #chapter-progress() を置く
// 各章のページ数一覧を表示する（文字数の代替指標として有用）
// draft: false のときは非表示になる

#let chapter-progress() = {
  context {
    if not _draft-state.get() { return }
    let h1s = query(heading.where(level: 1))
    let total = counter(page).final().at(0)
    if h1s.len() == 0 { return }

    block(
      width: 100%,
      inset: 1em,
      stroke: 0.5pt + luma(180),
      radius: 4pt,
    )[
      #text(weight: "bold")[章ごとの分量]
      #v(0.3em)
      #table(
        columns: (1fr, auto, auto),
        align: (left, center, center),
        stroke: none,
        table.hline(stroke: 0.8pt),
        [*章タイトル*], [*開始*], [*ページ数*],
        table.hline(stroke: 0.5pt),
        ..for (i, h) in h1s.enumerate() {
          let page-of(x) = counter(page).at(x.location()).first()
          let start = page-of(h)
          let end = if i + 1 < h1s.len() {
            // 同じページで次の章が始まるときは 0 にせず 1 と数える
            calc.max(start, page-of(h1s.at(i + 1)) - 1)
          } else { total }
          let pages = end - start + 1
          ([#h.body], [p.#start], [#pages])
        },
        table.hline(stroke: 0.8pt),
        [*合計*], [], [*#total*],
      )
    ]
  }
}


// ────────────────────────────────────────────
// 提出前チェックリスト
// ────────────────────────────────────────────
// 使い方：文書の末尾に #submission-checklist() を置く
// 提出前に確認すべき項目を自動チェックし、✓ / ✗ で表示する
// draft: false のときは非表示になる

#let submission-checklist(min-pages: 10) = {
  context {
    if not _draft-state.get() { return }
    let ok(condition) = {
      if condition { text(fill: green.darken(20%))[✓] }
      else { text(fill: red, weight: "bold")[✗] }
    }

    let total-pages = counter(page).final().at(0)
    // 番号のない見出し（目次・TODO一覧・謝辞など）は章に数えない
    let h1s = query(heading.where(level: 1)).filter(h => h.numbering != none)
    let figs = query(figure.where(kind: image))
    let tbls = query(figure.where(kind: table))
    let n-todos = _todo-counter.final().at(0)

    let all-fig-caps = figs.len() == 0 or figs.all(f => f.caption != none)
    let all-tbl-caps = tbls.len() == 0 or tbls.all(f => f.caption != none)

    block(
      width: 100%,
      inset: 1.2em,
      stroke: 0.5pt + luma(180),
      radius: 4pt,
    )[
      #text(weight: "bold", size: 1.1em)[提出前チェックリスト]
      #v(0.5em)
      #grid(
        columns: (auto, 1fr),
        row-gutter: 0.5em,
        column-gutter: 0.8em,
        ok(total-pages >= min-pages),
        [ページ数：#total-pages ページ（最低 #min-pages ページ）],
        ok(h1s.len() >= 3),
        [章の数：#h1s.len() 章],
        ok(all-fig-caps),
        [全ての図にキャプションあり（#figs.len() 点）],
        ok(all-tbl-caps),
        [全ての表にキャプションあり（#tbls.len() 点）],
        ok(n-todos == 0),
        [未解決の TODO：#n-todos 件],
      )
    ]
  }
}

// ============================================================
// packages.typ — 外部パッケージの一括インポート
// ============================================================

#import "@preview/showybox:2.0.1": showybox
#import "@preview/physica:0.9.8": *

// ============================================================
// 参考文献の直書き
// ============================================================
// 使い方：
//   @kandori によれば、@smith[p. 10] によれば、
//
//   #bibliography-list(title: "参考文献")[
//     #bib-item(<kandori>, key: "神取 (2014)")[神取道宏 (2014)『…』]
//     #bib-item(<smith>)[Smith, A. (1776) ...]   // key がなければ番号
//   ]
//
// key は本文の引用にだけ使い、リストには出さない。
// リストにも [神取 (2014)] と出すなら #bibliography-list(show-key: true)[...]

#let _bib-count = counter("tjk-bib")

// 書式 "[1]" の数字の位置に、番号または key を入れる
#let _bib-format(pattern, value) = {
  if type(pattern) == function { return pattern(value) }
  let m = pattern.match(regex("[1aAiI]"))
  if m == none { return pattern }
  let shown = if type(value) == int { numbering(m.text, value) } else { value }
  [#pattern.slice(0, m.start)#shown#pattern.slice(m.end)]
}

// 文献1件。表示は bibliography-list がまとめて行う
#let bib-item(..args, key: none) = {
  let args = args.pos()
  assert(args.len() in (1, 2), message: "bib-item は #bib-item(<ラベル>)[文献] の形で書いてください")
  let target = if args.len() == 2 { args.first() }
  assert(target == none or type(target) == label, message: "bib-item のラベルは <名前> の形で書いてください")
  metadata((tjk-bib: true, label: target, key: key, body: args.last()))
}

// リストの中から bib-item だけを順に取り出す
#let _bib-collect(body) = {
  if body.func() == metadata and type(body.value) == dictionary and "tjk-bib" in body.value {
    (body.value,)
  } else if body.has("children") {
    body.children.map(_bib-collect).flatten()
  } else if body.func() == parbreak or body == [ ] {
    ()
  } else {
    panic("bibliography-list の中には bib-item だけを書いてください")
  }
}

#let bibliography-list(
  title: "参考文献",
  heading-level: 1,
  numbering: "[1]",
  show-key: false,
  hanging-indent: 2em, // key を出さないときの、2行目以降の字下げ
  spacing: auto,
  body,
) = {
  if heading-level != none {
    heading(level: heading-level, numbering: none, title)
  }
  let cells = _bib-collect(body).map(item => {
    // 参照の飛び先。見えない図にラベルを付ける
    let anchor = figure(
      kind: "tjk-bib", supplement: none, numbering: "1",
      outlined: false, placement: none, metadata(item.key),
    )
    let mark = box(width: 0pt, height: 0pt, if item.label == none { none } else [#anchor#item.label])
    if item.key != none and not show-key {
      return grid.cell(colspan: 2, par(hanging-indent: hanging-indent, mark + item.body))
    }
    let head = {
      if item.key == none { _bib-count.step() }
      mark
      if item.key != none { _bib-format(numbering, item.key) }
      else { context _bib-format(numbering, _bib-count.get().first()) }
    }
    (head, item.body)
  }).flatten()
  set par(first-line-indent: 0pt)
  context grid(
    columns: (auto, 1fr),
    column-gutter: 0.65em,
    row-gutter: if spacing == auto { par.leading } else { spacing },
    ..cells,
  )
}

// @ラベル で文献を参照できるようにする
#let use-bib-item-ref(numbering: "[1]", body) = {
  show figure.where(kind: "tjk-bib"): it => it.body
  show ref: it => {
    let el = it.element
    if el == none or el.func() != figure or el.kind != "tjk-bib" { return it }
    let key = el.body.value
    let value = if key != none { key } else { _bib-count.at(el.location()).first() }
    let shown = _bib-format(numbering, value)
    link(el.location(), if it.supplement in (auto, none) { shown } else [#shown, #it.supplement])
  }
  body
}

#import "@preview/cjk-spacer:0.2.0": *

// --- フォント定義 ---
#let sans-font = ("Noto Sans", "Harano Aji Gothic")

// ============================================================
// project: メインの show rule
// ============================================================
#let project(
  title:      "",
  abstract:   none,
  author:     "",
  institution: "",
  student-id: "",
  date:       Today(),
  body-font:  ("Noto Serif", "Harano Aji Mincho"),
  sans-font:  ("Noto Sans", "Harano Aji Gothic"),
  math-font:  ("New Computer Modern Math", "Harano Aji Mincho"),
  leading:    1.0em,
  lang:       "jp",
  font-size:  12pt,
  style:      "report",   // "report" または "dissertation"
  seminar:    "",
  // ── ドラフトモード ──
  // true ：執筆中。チェッカーの警告・TODO・文字数カウンター等を表示
  // false：提出版。上記をすべて非表示にする
  draft:           true,
  target-chars:    20000,   // 目標文字数（ドラフト時のフッターに表示）
  chars-per-page:  800,     // 1ページあたりの推定文字数
  draft-watermark: none,    // "草稿" などを指定するとドラフト時のみ透かしを表示
  body,
) = {
  // ── 基本設定 ──────────────────────────────────
  set document(author: author, title: title)
  set page(numbering: "1", number-align: center, margin: 1in)

  // ── ドラフトモード（フッター・透かし） ────────
  set page(footer: _draft-footer(
    target-chars: target-chars, chars-per-page: chars-per-page,
  )) if draft
  set page(background: rotate(45deg, text(
    size: 72pt, fill: luma(210), weight: "bold", tracking: 0.1em,
    draft-watermark,
  ))) if draft and draft-watermark != none

  // ── フォント設定 ──────────────────────────────
  // Typst の言語コードでは日本語は "ja"（このファイル内の辞書のキーは "jp"）
  let text-lang = if lang == "jp" { "ja" } else { lang }
  set text(font: body-font, size: font-size, lang: text-lang, cjk-latin-spacing: auto)
  show heading:  set text(font: sans-font)
  show emph:     set text(font: body-font)
  show strong:   set text(font: sans-font)
  show raw:      set text(font: ("Cascadia Code", "Harano Aji Gothic"))
  show math.equation: set text(font: math-font)

  // CJK 文字をやや小さく表示（和欧混植の視覚調整）
  show regex("[\p{scx:Han}\p{scx:Hira}\p{scx:Kana}]"): set text(size: 0.925em)

  // ── 図表の supplement（日本語化） ─────────────
  show figure.where(kind: image): set figure(supplement: "図")
  show figure.where(kind: table): set figure(supplement: "表")
  set figure(placement: auto)

  // ── タイトルページ ────────────────────────────

  if style == "report" {
    // レポートスタイル：中央寄せのシンプルなヘッダ
    align(center)[
      #_draft-state.update(draft)
      #text(font: sans-font, weight: 700, 1.75em)[#title\ ]
      #text()[#date\ ]
      #text()[#author]
    ]
  }

  if style == "dissertation" {
    // 卒論スタイル：正式な表紙ページ
    page(numbering: none, footer: none)[
      #_draft-state.update(draft)
      #align(right)[
        #text(font: body-font, weight: 500, 1.5em)[提出日：#date]
      ]
      #align(horizon, text(font: sans-font, weight: 700, 2em)[論文題目])
      #align(center + horizon)[
        #text(font: sans-font, weight: 700, 3em)[#title]
      ]
      #v(10cm)
      #align(right)[
        #set text(size: 1.5em)
        #table(
          stroke: 0pt, align: left, columns: 2,
          table.cell(colspan: 2, align: left)[#institution],
          [#strong[#waritsuke(4, "氏名")]],       [#author],
          [#strong[#waritsuke(4, "学籍番号")]],   [#student-id],
        )
      ]
    ]
    counter(page).update(1)
  }

  // ── 見出し番号 ────────────────────────────────
  // ドラフト時のみ、自動生成の番号に見えない文字（U+2060）を挟む。
  // チェッカーが「手打ちの第2章」と区別するための目印
  let mark    = if draft { "\u{2060}" } else { "" }
  let prefix  = if style == "dissertation" { "第" } else { "" }
  let suffix  = if style == "dissertation" { mark + "章" } else { "." }
  let suffix2 = if style == "dissertation" { "節" } else { "." }

  let my-numbering(..num) = {
    let numm = num.pos()
    let number = ()
    for i in range(numm.len()) {
      number.push(str(numm.at(i)))
    }
    if number.len() == 1 { prefix + str(number.at(0)) + suffix }
    else { prefix + number.join(mark + ".") + suffix2 }
  }

  set heading(numbering: my-numbering, supplement: [])

  show heading.where(level: 1): it => {
    if style == "dissertation" { text(size: 1.2em, it); v(1em) }
    else { it }
  }
  show heading.where(level: 2): it => {
    if style == "dissertation" { text(size: 1.0em, it); v(.5em) }
    else { it }
  }

  // ── 段落・ブロック設定 ────────────────────────
  set par(justify: true, first-line-indent: (amount: 1em, all: true), leading: leading)
  set block(spacing: leading)
  show: cjk-spacer

  // ── 参考文献（直書き書式） ────────────────────
  show: use-bib-item-ref.with(numbering: "1")

  // ── 数式設定 ──────────────────────────────────
  // インライン数式の前後に小さなスペースを挿入
  show math.equation.where(block: false): it => [
    #text(font: body-font)[ ]#it#text(font: body-font)[ ]
  ]

  set math.equation(numbering: "(1)")

  // 参照されていないブロック数式の番号を非表示にする
  show math.equation.where(block: true): it => {
    // もともと番号のない数式は、番号を戻す処理の対象外
    if it.numbering == none { return it }
    if it.has("label") {
      let tlabel = it.at("label")
      context {
        let eql = counter("auto-numbering-eq" + str(tlabel))
        if eql.final().at(0) == 1 { block(it) }
        else {
          counter(math.equation).update(n => n - 1)
          block($display(it.body)$, spacing: leading)
        }
      }
    } else {
      counter(math.equation).update(n => n - 1)
      block($display(it.body)$, spacing: leading)
    }
  }

  show ref: it => eq_refstyle(it, lang: lang)

  // ── 脚注・列挙 ───────────────────────────────
  set footnote(numbering: "1")
  counter(footnote).update(0)
  set enum(numbering: "1.a.")

  // ── 定理環境（lemmify） ─────────────────────
  show: thm-rules

  // ── 論文チェッカー ────────────────────────────
  // 句読点の統一は常に適用、赤字の警告は draft: true のときのみ
  show: thesis-checker.with(draft-mode: draft)

  // ── アブストラクト ────────────────────────────
  if abstract != none {
    align(center)[#text(1em, strong[#abstract_name.at(lang)])]
    block(inset: (left: 6%, right: 6%))[
      #text(0.95em)[#par(leading: 0.8 * leading)[#abstract]]
    ]
  }

  // ── 本文 ──────────────────────────────────────
  body
}
