[_tb_system_call storage=system/_chapter305.ks]

[call  storage="system/_chapter_init.ks"  target=""  ]
[eval exp="f.ch3_call_done = 0"]

[eval exp="f.ch3_fridge_done = 0"]

[eval exp="f.ch3_chifuyu_call = 0"]

[place_title text="自宅"]

[playbgm  volume="50"  time="1000"  loop="true"  storage="Blend.mp3"  fadein="true"  ]
[place_bg storage="room205.png"]

*Research

[cm  ]
[name_clear]

[tb_start_text mode=1 ]
自宅に帰ってきた。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（さて、調べ物だな。）[p]
[_tb_end_text]

[playbgm  volume="60"  time="1000"  loop="true"  storage="Calm-Cosmos.mp3"  fadein="true"  ]
[place_bg storage="roots_1.png"]

[name_clear]

[tb_start_text mode=1 ]
ROOTSを起動した。[p]
[_tb_end_text]

[tb_start_text mode=1 ]
（この端末、ROOTSで調べ物ができると聞いたことがある。）[p]
（どうやって使うんだ？この上にある検索ボタンを押せばいいのか？）[p]
[_tb_end_text]

*ROOTS

[cm  ]
[skipstop]

[autostop]

[name_clear]

[tb_hide_message_window  ]
[iscript]
(function () {
var markup = [
"<style>",
"#chapter305-deep-sort {",
"  position: absolute; left: 0; top: 0;",
"  box-sizing: border-box; width: 1280px; height: 720px; padding: 36px 56px;",
"  background: #d2ddd6; color: #22382f;",
"  font: 23px/1.75 \"Yu Gothic\", Meiryo, sans-serif;",
"}",
"#chapter305-deep-sort .reader {",
"  height: 100%; display: flex; flex-direction: column; overflow: hidden;",
"  border: 2px solid #6b887b; border-radius: 20px; background: #faf7ef;",
"}",
"#chapter305-deep-sort header {",
"  flex: none; display: flex; align-items: center; justify-content: space-between;",
"  padding: 12px 30px; min-height: 58px; background: #edf0e5; border-bottom: 1px solid #9eafa3;",
"}",
"#chapter305-deep-sort header strong { letter-spacing: .05em; }",
"#chapter305-deep-sort .scroll {",
"  flex: 1; min-height: 0; overflow-y: auto; overscroll-behavior: contain;",
"  touch-action: pan-y; -webkit-overflow-scrolling: touch;",
"  padding: 25px 54px 34px;",
"}",
"#chapter305-deep-sort [hidden] { display: none !important; }",
"#chapter305-deep-sort .scroll-controls { flex: none; display: flex; align-items: center; gap: 9px; padding: 4px 14px; background: #edf0e5; border-top: 1px solid #9eafa3; }",
"#chapter305-deep-sort .scroll-progress { flex: 1; min-width: 0; height: 6px; accent-color: #245545; }",
"#chapter305-deep-sort .scroll-controls button { min-width: 64px; min-height: 44px; padding: 2px 10px; background: #245545; color: white; font-size: 18px; font-weight: bold; }",
"#chapter305-deep-sort .scroll-controls button:disabled { background: #dfe6de; color: #5c6a62; cursor: default; }",
"#chapter305-deep-sort h1 { margin: 0 0 20px; font-size: 39px; line-height: 1.35; }",
"#chapter305-deep-sort h2 { margin: 32px 0 8px; font-size: 27px; }",
"#chapter305-deep-sort p { margin: 0 0 17px; }",
"#chapter305-deep-sort ul { padding-left: 1.3em; margin: 14px 0 24px; }",
"#chapter305-deep-sort button {",
"  font: inherit; color: #193c30; background-color: #e9f2e8;",
"  border: 1px solid #6b887b; border-radius: 8px; padding: 7px 18px; cursor: pointer;",
"}",
"#chapter305-deep-sort button:focus-visible, #chapter305-deep-sort .scroll:focus-visible {",
"  outline: 3px solid #33746a; outline-offset: -4px;",
"}",
"#chapter305-deep-sort .keywords { display: grid; gap: 12px; }",
"#chapter305-deep-sort .keywords button { text-align: left; }",
"#chapter305-deep-sort #chapter305-research-done { display: block; margin: 20px auto 0; min-width: 260px; min-height: 64px; padding: 10px 24px; font-size: 28px; background: #245545; color: white; }",
"#chapter305-deep-sort #chapter305-research-done:disabled { opacity: .55; cursor: default; }",
"#chapter305-deep-sort .result-query {",
"  padding: 10px 18px; margin: 0 0 30px; border: 1px solid #6b887b;",
"  border-radius: 8px; background: #fffdf7;",
"}",
"#chapter305-deep-sort .result-entry { width: 100%; max-width: none; }",
"#chapter305-deep-sort .result-entry .result-path { font-size: 17px; color: #375d47; margin-bottom: 3px; }",
"#chapter305-deep-sort .result-entry button,",
"#chapter305-deep-sort.outer-site button.site-link {",
"  display: inline-block; min-height: 44px; border: 0; border-radius: 0;",
"  padding: 4px 0; color: #173e83; background: transparent; text-decoration: underline; text-align: left;",
"}",
"#chapter305-deep-sort .result-entry button { font-weight: bold; }",
"#chapter305-deep-sort.outer-site .reader { background: #fffdf5; border-color: #354760; }",
"#chapter305-deep-sort.outer-site .scroll { color: #292725; font-family: \"Yu Mincho\", \"Hiragino Mincho ProN\", serif; }",
"#chapter305-deep-sort .site-masthead {",
"  padding: 0 0 12px; margin-bottom: 24px; border-bottom: 3px double #445672;",
"  font: bold 35px/1.25 Georgia, serif; color: #202f47;",
"}",
"#chapter305-deep-sort .site-path {",
"  margin-bottom: 14px; color: #384d69; font: 17px/1.5 \"Yu Gothic\", Meiryo, sans-serif;",
"}",
"#chapter305-deep-sort .site-index { margin: 0 0 22px; padding: 0; list-style: none; border-top: 1px solid #b2b9bf; }",
"#chapter305-deep-sort .site-index li { padding: 6px 10px; border-bottom: 1px solid #b2b9bf; }",
"#chapter305-deep-sort .site-index .site-link { padding: 0; }",
"#chapter305-deep-sort .site-page-count { margin: 16px 0 0; display: flex; justify-content: center; align-items: center; gap: 16px; color: #384d69; font-size: 18px; }",
"#chapter305-deep-sort .site-page-count button:disabled { background: #edf0f1; color: #5a6974; border-color: #a1adb1; cursor: default; }",
"#chapter305-deep-sort .editor-note { margin: 25px 0; padding: 12px 20px; border-left: 3px solid #445672; background: #f0eee4; }",
"#chapter305-deep-sort .editor-note h2 { margin: 0 0 10px; }",
"#chapter305-deep-sort {",
"  padding: 126px 88px 58px;",
"  background: #d2ddd6 url(\"./data/bgimage/roots_3.png\") center / 100% 100% no-repeat;",
"}",
"#chapter305-deep-sort[data-screen=\"home\"] { background-image: url(\"./data/bgimage/roots_1.png\"); }",
"#chapter305-deep-sort[data-screen=\"landing\"] { background-image: url(\"./data/bgimage/roots_3.png\"); }",
"#chapter305-deep-sort .picture-controls { position: absolute; inset: 0; }",
"#chapter305-deep-sort .picture-controls button { position: absolute; padding: 0; border: 0; background: transparent; }",
"#chapter305-deep-sort .home-search { left: 445px; top: 170px; width: 390px; height: 82px; }",
"#chapter305-deep-sort .landing-search { left: 270px; top: 433px; width: 740px; height: 72px; }",
"#chapter305-deep-sort .picture-back {",
"  position: absolute; z-index: 2; left: 68px; top: 49px; width: 70px; height: 60px;",
"  padding: 0; border: 1px solid #789381; background: rgba(225, 239, 229, .24); border-radius: 12px;",
"}",
"#chapter305-deep-sort header button[data-back] {",
"  min-height: 44px; padding-inline: 20px; color: white; background: #245545; border-color: #245545; font-weight: bold;",
"}",
"#chapter305-deep-sort[data-screen=\"search\"] .reader {",
"  position: absolute; top: 397px; left: 268px; width: 744px; height: 253px;",
"}",
"#chapter305-deep-sort[data-screen=\"search\"] .reader header { display: none; }",
"#chapter305-deep-sort[data-screen=\"search\"] .scroll { padding: 10px 16px; }",
"#chapter305-deep-sort[data-screen=\"search\"] h1 { font-size: 23px; line-height: 1.15; margin: 0 0 6px; }",
"#chapter305-deep-sort[data-screen=\"search\"] .keywords { grid-template-columns: minmax(0,1fr); gap: 6px; }",
"#chapter305-deep-sort[data-screen=\"search\"] .keywords button { min-height: 44px; font-size: 20px; }",
"#chapter305-deep-sort .reader header { padding: 7px 24px; min-height: 48px; }",
"#chapter305-deep-sort .scroll { padding: 22px 40px 30px; }",
"#chapter305-deep-sort .page-cover { width: 100%; height: 184px; object-fit: cover; border-radius: 7px; }",
"#chapter305-deep-sort .site-hero { margin: 0 0 18px; padding: 16px 22px; }",
"#chapter305-deep-sort .site-hero h1, #chapter305-deep-sort .site-hero p { margin: 0; }",
"#chapter305-deep-sort .theater .site-hero { color: #fff7ee; background: #572638; font-family: Georgia, \"Yu Mincho\", serif; }",
"#chapter305-deep-sort .shop .site-hero { color: #3e3826; background: #efe5cf; }",
"#chapter305-deep-sort .festival .site-hero { color: #fff; background: #225878; border-bottom: 6px solid #dda146; }",
"#chapter305-deep-sort .stage-list { list-style: none; padding: 0; }",
"#chapter305-deep-sort .stage-list li { padding: 9px 13px; border-bottom: 1px solid #b3c5ce; }",
"#chapter305-deep-sort .stage-list li:nth-child(odd) { background: #edf4f5; }",
"#chapter305-deep-sort .stage-list strong { display: inline-block; min-width: 175px; }",
"#chapter305-deep-sort[data-screen=\"figaro\"] .reader { background: #f7ecec; }",
"#chapter305-deep-sort[data-screen=\"dawns\"] .reader { background: #faf0dd; }",
"#chapter305-deep-sort[data-screen=\"aoharu\"] .reader { background: #e9f4f7; }",
"#chapter305-deep-sort .scroll { font-size: 22px; }",
"#chapter305-deep-sort .scroll h1 { font-size: 39px; }",
"#chapter305-deep-sort .scroll h2 { font-size: 27px; color: #344b40; padding-bottom: 4px; border-bottom: 1px solid #a1ada5; }",
"#chapter305-deep-sort .result-entry button,",
"#chapter305-deep-sort.outer-site .site-index button.site-link {",
"  color: #173e83; font-weight: bold; text-decoration: underline;",
"  text-underline-offset: 4px; padding-inline: 9px; background-color: #e7eef4;",
"}",
"#chapter305-deep-sort .reader-hint {",
"  position: absolute; z-index: 3; left: 50%; bottom: 18px; transform: translateX(-50%);",
"  margin: 0; padding: 3px 16px; max-width: 80%; border-radius: 8px;",
"  background: #244d40; color: white; font-size: 18px; text-align: center; pointer-events: none;",
"}",
"#chapter305-deep-sort[data-screen=\"home\"] .reader-hint { top: 239px; bottom: auto; }",
"#chapter305-deep-sort[data-screen=\"home\"] .home-search::after {",
"  content: \"\"; position: absolute; top: 15px; left: 45px; width: 300px; height: 55px;",
"  border-radius: 26px; box-shadow: 0 0 12px 5px #86cdac; opacity: 0;",
"  pointer-events: none; animation: chapter305-search-cue 1.3s ease-out;",
"}",
"@keyframes chapter305-search-cue { 40% { opacity: .85; } 100% { opacity: 0; } }",
"@media (prefers-reduced-motion: reduce) {",
"  #chapter305-deep-sort .home-search::after { animation: none; }",
"}",
"#chapter305-deep-sort [data-reader-title] { font-size: 30px; }",
"#chapter305-deep-sort .read-done {",
"  display: block; margin: 22px auto 0; min-height: 52px; padding: 7px 26px;",
"  background: #245545; color: white; border-color: #245545; font-weight: bold;",
"}",
"#chapter305-deep-sort[data-screen=\"landing\"] .landing-search::after {",
"  content: \"\"; position: absolute; inset: 3px; border-radius: 35px;",
"  box-shadow: 0 0 12px 5px #86cdac; opacity: 0;",
"  pointer-events: none; animation: chapter305-search-cue 1.3s ease-out;",
"}",
"@media (prefers-reduced-motion: reduce) {",
"  #chapter305-deep-sort .landing-search::after { animation: none; }",
"}",
"#chapter305-deep-sort .result-entry {",
"  box-sizing: border-box; padding: 14px 0 20px; border-bottom: 1px solid #a9b8b2;",
"}",
"#chapter305-deep-sort .result-entry p { max-width: none; overflow-wrap: anywhere; }",
"#chapter305-deep-sort .result-entry button { color: #153d82; font-size: 27px; }",
"#chapter305-deep-sort .festival .stage-list li { color: #1b3540; background: #f8fbfb; }",
"#chapter305-deep-sort .festival .stage-list li:nth-child(even) { background: #edf5f6; }",
"#chapter305-deep-sort .festival .stage-list strong { color: #174a64; font-weight: bold; }",
"#chapter305-deep-sort.outer-site .scroll { font-size: 21px; line-height: 1.65; }",
"#chapter305-deep-sort.outer-site .scroll p { margin-bottom: 11px; }",
"</style>",
"<div id=\"chapter305-deep-sort\" class=\"noSwipe\" role=\"dialog\" aria-modal=\"true\" aria-label=\"ROOTS ディープ・ソート\">",
"<button type=\"button\" class=\"picture-back\" data-back aria-label=\"戻る\"></button>",
"<div class=\"picture-controls\" data-picture=\"home\">",
"<button type=\"button\" class=\"home-search\" data-page=\"landing\" aria-label=\"検索\"></button>",
"</div>",
"<div class=\"picture-controls\" data-picture=\"landing\" hidden>",
"<button type=\"button\" class=\"landing-search\" data-page=\"search\" aria-label=\"検索ワードを選ぶ\"></button>",
"</div>",
"<div class=\"reader\" hidden>",
"<header><strong data-reader-title>DEEP SORT</strong><button type=\"button\" data-page=\"search\" data-back>戻る</button></header>",
"<div class=\"scroll\" tabindex=\"0\" aria-label=\"ページ本文\">",
"<section data-view=\"search\">",
"<h1>検索ワード</h1>",
"<div class=\"keywords\">",
"<button type=\"button\" data-page=\"result-figaro\">Figaro Theater</button>",
"<button type=\"button\" data-page=\"result-dawns\">Dawn’s Side</button>",
"<button type=\"button\" data-page=\"result-aoharu\">ストリートパフォーマー　アオハル</button>",
"<button type=\"button\" data-page=\"asteria-search\">アステリア</button>",
"</div>",
"</section>",
"<section data-view=\"result-figaro\" hidden>",
"<h1>検索結果</h1>",
"<p class=\"result-query\" aria-label=\"検索語\">Figaro Theater</p>",
"<div class=\"result-entry\">",
"<p class=\"result-path\">Figaro Theater ／ 公式サイト</p>",
"<button type=\"button\" data-page=\"figaro\">Figaro Theater（フィガロ・シアター）公式サイト</button>",
"<p>上映スケジュール、事業活動、70年記念式のお知らせ。</p>",
"</div>",
"</section>",
"<section data-view=\"figaro\" class=\"theater\" hidden>",
"<div class=\"site-hero\"><h1>Figaro Theater</h1><p>フィガロ・シアター 公式サイト</p></div>",
"<img class=\"page-cover\" src=\"./data/bgimage/figaro-theater.png\" alt=\"フィガロ・シアターの外観\" loading=\"lazy\">",
"<h2>・上映スケジュール</h2>",
"<p>公演案内には、開演時刻と入場に関する案内を掲載しています。ご来場の前に、観覧予定の公演詳細をご確認ください。</p>",
"<h2>・事業活動のご紹介</h2>",
"<p>舞台公演に加えて、劇場を利用した催しも紹介しています。過去の公演記録では、当時の写真とあわせて上映・上演の記録をご覧いただけます。</p>",
"<h2>・愛されて70年記念式のお知らせ</h2>",
"<p>フィガロ・シアターは開館70年を迎えました。記念式のお知らせにあわせ、開館当時の劇場やこれまでの公演の写真を振り返ります。</p>",
"<h2>・よくあるご質問・お問い合わせ</h2>",
"<p>公演ごとに案内が異なります。開場やチケットに関するお問い合わせの際は、公演名を添えてご連絡ください。</p>",
"<button type=\"button\" class=\"read-done\" data-read-done>読み終える</button>",
"</section>",
"<section data-view=\"result-dawns\" hidden>",
"<h1>検索結果</h1>",
"<p class=\"result-query\" aria-label=\"検索語\">Dawn’s Side</p>",
"<div class=\"result-entry\">",
"<p class=\"result-path\">聖見の隠れたオシャレスポット10選</p>",
"<button type=\"button\" data-page=\"dawns\">＜Dawn’s Side＞</button>",
"<p>商店街にあるティーショップ。お店の雰囲気や、並んでいるグッズをご紹介。</p>",
"</div>",
"</section>",
"<section data-view=\"dawns\" class=\"shop\" hidden>",
"<div class=\"site-hero\"><p>聖見の隠れたオシャレスポット10選</p><h1>Dawn’s Side</h1></div>",
"<img class=\"page-cover\" src=\"./data/bgimage/arcade-chifuyu.png\" alt=\"商店街にあるDawn’s Sideの外観\" loading=\"lazy\">",
"<h2>・どんなお店？</h2>",
"<p>商店街の一角にあるティーショップ。カウンターに座ると、紅茶の香りと、奥の棚に並ぶ小物が目に入ります。買い物の途中に、少し足を止めたいときに立ち寄れる一軒です。</p>",
"<h2>・営業時間は？</h2>",
"<p>詳しくは店頭の案内をご確認ください。</p>",
"<h2>・グッズ販売はある？</h2>",
"<p>店内にはアロマや雑貨も並んでいます。</p>",
"<h2>・オーナーの紹介☆</h2>",
"<p>店の人に、紅茶の香りや棚に並ぶものの話を聞いてみるのも、この店の楽しみ方のひとつです。</p>",
"<button type=\"button\" class=\"read-done\" data-read-done>読み終える</button>",
"</section>",
"<section data-view=\"result-aoharu\" hidden>",
"<h1>検索結果</h1>",
"<p class=\"result-query\" aria-label=\"検索語\">ストリートパフォーマー　アオハル</p>",
"<div class=\"result-entry\">",
"<p class=\"result-path\">聖見サマーフェスティバル ／ 過去の開催案内</p>",
"<button type=\"button\" data-page=\"aoharu\">聖見サマーフェスティバル</button>",
"<p>聖見スペシャルステージの出演者一覧。ジャグリングなど、各種パフォーマンスの案内。</p>",
"</div>",
"</section>",
"<section data-view=\"aoharu\" class=\"festival\" hidden>",
"<div class=\"site-hero\"><h1>聖見サマーフェスティバル</h1><p>開催案内 ／ アーカイブ</p></div>",
"<h2>・花火大会について</h2>",
"<p>海沿いの散歩道を中心に、花火大会とステージイベントを開催します。散歩道に沿って催しの会場が分かれているので、観覧の際は会場案内をご確認ください。</p>",
"<h2>・聖見スペシャルステージについて</h2>",
"<p>豪華ゲストが多数集結！！ 地元のグループから街で活動するパフォーマーまで、さまざまな出演者がステージに登場します。</p>",
"<ul class=\"stage-list\">",
"<li><strong>お笑い</strong>＜ちゅうらん＞ ＜チャカカカーン＞ ＜むさい改＞ ＜ハイパー兜＞</li>",
"<li><strong>バルーンアート</strong>＜バーバーのバルーン工房＞</li>",
"<li><strong>マジック</strong>＜RYO＞</li>",
"<li><strong>ダンス</strong>＜アクセルキック＞ ＜ＨＤＣ＞ ＜ひじりみキッズダンスチーム＞</li>",
"<li><strong>ジャグリング</strong>＜姫野ありす＞ ＜アオハル＞</li>",
"<li><strong>忍者ショー</strong>＜忍者演劇衆：KAGURA＞</li>",
"</ul>",
"<h2>・駐車場について</h2>",
"<p>会場付近は混雑が予想されます。お車でお越しの方は、当日の案内をご確認ください。</p>",
"<button type=\"button\" class=\"read-done\" data-read-done>読み終える</button>",
"</section>",
"<section data-view=\"asteria-search\" hidden>",
"<h1>検索結果</h1>",
"<p class=\"result-query\" aria-label=\"検索語\">アステリア</p>",
"<div class=\"result-entry\">",
"<p class=\"result-path\">The Outer Ones ／ 活動中の人物・思想・団体</p>",
"<button type=\"button\" data-page=\"outer-ones\">The Outer Ones ― 団体調査資料</button>",
"<p>17世紀初頭に発足したとされる学会形式の団体「アステリア」。収集した人物・思想・団体の記録。随時、追記加筆中。</p>",
"</div>",
"</section>",
"<section data-view=\"outer-ones\" hidden>",
"<div class=\"site-masthead\">The Outer Ones</div>",
"<h1>調査資料</h1>",
"<ul class=\"site-index\">",
"<li>このサイトについて</li>",
"<li><button type=\"button\" class=\"site-link\" data-page=\"groups\">活動中の人物・思想・団体</button></li>",
"<li>過去の人物・思想・団体</li>",
"<li>調査報告書</li>",
"<li>書籍一覧</li>",
"<li>管理人について</li>",
"<li>調査依頼</li>",
"</ul>",
"</section>",
"<section data-view=\"groups\" hidden>",
"<div class=\"site-masthead\">The Outer Ones</div>",
"<div class=\"site-path\"><button type=\"button\" class=\"site-link\" data-page=\"outer-ones\">調査資料</button> ／ 団体一覧</div>",
"<h1>活動中の人物・思想・団体</h1>",
"<ul class=\"site-index\">",
"<li>天平会</li><li>ヤヌスの子供たち</li><li>リザレクション・フォーセス</li><li>緑の声</li>",
"<li>水と命の学会</li><li>ユリアン・サディーク（とその弟子）</li><li>東条茂吉</li><li>光明</li>",
"<li><button type=\"button\" class=\"site-link\" data-page=\"asteria\">アステリア</button></li>",
"<li><s>ブラックマーケット</s>（議論中）</li><li>Dr. Jericho（医療国家計画）</li>",
"<li>ドラコニアンから国民を守る会</li><li>マザー・フェイ（呼吸覚醒体験セミナーなど）</li>",
"</ul>",
"<div class=\"site-page-count\"><span aria-label=\"全14ページ中1ページ目\">1 / 14</span><button type=\"button\" disabled>次のページへ ›</button></div>",
"</section>",
"<section data-view=\"asteria\" hidden>",
"<div class=\"site-masthead\">The Outer Ones</div>",
"<div class=\"site-path\"><button type=\"button\" class=\"site-link\" data-page=\"groups\">活動中の人物・思想・団体</button> ／ アステリア</div>",
"<h1>アステリア</h1>",
"<p>17世紀初頭に発足したと思われる、学会形式の団体である。天文学者アダムス・アドラーが提唱した技術体系論と思想に由来しており、彼とその同調者によって結成された共同体である。「古き探求者の集い」と評されており、誰しもが最初に抱く疑問、＜神は存在するか？＞＜真理とは何か＞という問い。そして、それを探し求めている共同体が初期から現在にかけてのアステリアとなっている。</p>",
"<p>発足当初は魔術や霊視などが盛んであったが、現在は多種多様な技術体系や思想を統合している様子。国内にもこの理論に同調する者が集まり、独自のコミュニティを形成している。</p>",
"<p>メンバーは神や真理、宇宙、全ての意味をそれぞれの方法で模索し研究しているようである。伝統的な魔術や占術、数秘術に降霊術。チャネリングや聖書の解読、現代では科学的なアプローチとして、DNA改変などの生命科学、宇宙塵の採集など様々な活動実績がある。</p>",
"<aside class=\"editor-note\">",
"<h2>・所感</h2>",
"<p>理論そのものは危険ではなく、「現代におけるアカシックレコードとは何か？」の再定義など、興味深いことをしている様子。</p>",
"<p>現代のメンバー内全員が当初の理論や思想を理解しているとは言い難く、様々なニューエイジ思想が展開されるサンドボックスとしての利用が中心のようだ。アステリアのメンバーというよりも、アステリアの思想を汲んだ人間が別の団体を立ち上げていることの方が多い印象である。メンバーによる霊感商法や催眠術などによる公的被害もいくつか確認されており、今後も注視していきたい。</p>",
"</aside>",
"<button type=\"button\" id=\"chapter305-research-done\" disabled>調べ物を終える</button>",
"</section>",
"</div>",
"<footer class=\"scroll-controls\" hidden>",
"<progress class=\"scroll-progress\" max=\"100\" value=\"0\" aria-label=\"ページの閲覧位置\"></progress>",
"<button type=\"button\" data-scroll-up aria-label=\"本文を上へスクロール\">↑</button>",
"<button type=\"button\" data-scroll-down aria-label=\"本文を下へスクロール\">↓</button>",
"</footer>",
"</div>",
"<p class=\"reader-hint\" role=\"status\" hidden></p>",
"</div>"
].join("\n");
var layer = TYRANO.kag.layer.getFreeLayer();
layer.css("z-index", 9999999).append(markup).show();
var root = document.getElementById("chapter305-deep-sort");
var reader = root.querySelector(".reader");
var scroll = root.querySelector(".scroll");
var scrollControls = root.querySelector(".scroll-controls");
var progress = root.querySelector(".scroll-progress");
var scrollUp = root.querySelector("[data-scroll-up]");
var scrollDown = root.querySelector("[data-scroll-down]");
var views = root.querySelectorAll("[data-view]");
var pictures = root.querySelectorAll("[data-picture]");
var readerTitle = root.querySelector("[data-reader-title]");
var finish = root.querySelector("#chapter305-research-done");
var hint = root.querySelector(".reader-hint");
var history = ["home"];
var current = "";
var closing = false;
var paused = false;
var landingIntroShown = false;
var hintTimer = 0;
var reactionLabels = {
figaro: "*Figaro",
dawns: "*Dawns",
aoharu: "*Aoharu"
};
var hints = {
home: "上の「検索」をタップ",
landing: "検索欄をタップして、検索ワードを選ぶ",
search: "一覧から調べたい言葉をタップ",
"result-figaro": "青い見出しをタップして、このサイトを開く",
figaro: "ページは上下にスクロール。検索結果に戻るには「戻る」",
"result-dawns": "青い見出しをタップして、このサイトを開く",
dawns: "ページは上下にスクロール。検索結果に戻るには「戻る」",
"result-aoharu": "青い見出しをタップして、このサイトを開く",
aoharu: "出演者一覧はページの下にあります",
"asteria-search": "青い見出しをタップして、このサイトを開く",
"outer-ones": "「活動中の人物・思想・団体」をタップ",
groups: "一覧の中の「アステリア」をタップ",
asteria: "記事の末尾までスクロールできます"
};
function clearHint() {
window.clearTimeout(hintTimer);
hint.hidden = true;
}
function scheduleHint() {
clearHint();
var message = hints[current];
if (!message || closing || paused || (!finish.disabled && current === "asteria")) return;
hintTimer = window.setTimeout(function () {
if (!document.hidden && !closing && !paused) {
hint.textContent = message;
hint.hidden = false;
}
}, 8000);
}
function checkArticleEnd() {
var maxScroll = Math.max(0, scroll.scrollHeight - scroll.clientHeight);
var position = Math.min(maxScroll, Math.max(0, scroll.scrollTop));
var atEnd = position >= maxScroll - 2;
finish.disabled = current !== "asteria" || !atEnd;
scrollUp.disabled = position <= 2;
scrollDown.disabled = atEnd;
progress.value = atEnd ? 100 : 100 * position / maxScroll;
}
function showPage(page) {
current = page;
root.setAttribute("data-screen", page);
var isOuterSite = page === "outer-ones" || page === "groups" || page === "asteria";
root.classList.toggle("outer-site", isOuterSite);
readerTitle.textContent = isOuterSite ? "The Outer Ones" : "DEEP SORT";
reader.hidden = page === "home" || page === "landing";
for (var i = 0; i < pictures.length; i += 1) {
pictures[i].hidden = pictures[i].getAttribute("data-picture") !== page;
}
for (var j = 0; j < views.length; j += 1) {
views[j].hidden = views[j].getAttribute("data-view") !== page;
}
scrollControls.hidden = true;
scrollControls.hidden = reader.hidden || scroll.scrollHeight <= scroll.clientHeight + 2;
scroll.scrollTop = 0;
if (!reader.hidden && !paused) scroll.focus();
checkArticleEnd();
scheduleHint();
}
function jumpTo(target) {
TYRANO.kag.ftag.startTag("jump", {storage: "chapter305.ks", target: target});
}
root.resumeAfterReaction = function (page) {
paused = false;
history = page === "landing" ? ["home", "landing"] : ["home", "landing", "search"];
layer.show();
showPage(history[history.length - 1]);
};
// ティラノの全画面スクロール抑止を、記事の本文内だけに適用しない。
scroll.addEventListener("touchmove", function (event) {
event.stopPropagation();
}, {passive: true});
scroll.addEventListener("scroll", function () {
checkArticleEnd();
scheduleHint();
});
root.addEventListener("wheel", function (event) { event.stopPropagation(); });
root.addEventListener("keydown", function (event) {
event.stopPropagation();
scheduleHint();
});
root.addEventListener("click", function (event) {
event.stopPropagation();
if (closing || paused) return;
var button = event.target.closest("button");
if (!button || !root.contains(button) || button.disabled) return;
if (button === scrollUp || button === scrollDown) {
var step = Math.max(1, Math.floor(scroll.clientHeight * 0.8));
scroll.scrollTop += button === scrollDown ? step : -step;
checkArticleEnd();
scheduleHint();
return;
}
if (button === finish) {
checkArticleEnd();
if (finish.disabled) return;
closing = true;
clearHint();
jumpTo("*Research_end");
return;
}
if (button.hasAttribute("data-back") || button.hasAttribute("data-read-done")) {
if (history.length === 1) {
closing = true;
clearHint();
jumpTo("*Research");
return;
}
var reaction = reactionLabels[current];
history.pop();
if (reaction) {
paused = true;
clearHint();
layer.hide();
jumpTo(reaction);
} else {
showPage(history[history.length - 1]);
}
return;
}
var page = button.getAttribute("data-page");
if (page) {
if (history[history.length - 2] === page) history.pop();
else history.push(page);
if (page === "landing" && !landingIntroShown) {
landingIntroShown = true;
paused = true;
clearHint();
layer.hide();
jumpTo("*DeepSort");
return;
}
showPage(page);
}
});
showPage("home");
})();
[endscript]

[s  ]
*DeepSort

[bg  storage="roots_3.png"  time="0"  method="crossfade"  wait="true"  ]
[tb_show_message_window  ]
[name_you]

[tb_start_text mode=1 ]
（検索エンジン[font color=#FFF100]＜DEEP SORT＞[resetfont]…か。）[p]
（さて、調べたいことは…たしか…）[p]
[_tb_end_text]

[name_system]

[tb_start_text mode=1 ]
キーワード入力欄をクリックして、調べ物ができます。[p]
[_tb_end_text]

[name_clear]

[tb_hide_message_window  ]
[iscript]
(function () {
var root = document.getElementById("chapter305-deep-sort");
if (root && typeof root.resumeAfterReaction === "function") {
root.resumeAfterReaction("landing");
} else {
TYRANO.kag.ftag.startTag("jump", {storage: "chapter305.ks", target: "*ROOTS"});
}
})();
[endscript]

[s  ]
*Figaro

[bg  storage="roots_3.png"  time="0"  method="crossfade"  wait="true"  ]
[tb_show_message_window  ]
[name_you]

[tb_start_text mode=1 ]
（７０年か…開館してから意外と経っているな。）[p]
（活動などを見ると、昔は今と違って明るい雰囲気だったようだ。）[p]
（他に調べることは…）[p]
[_tb_end_text]

[jump  storage="chapter305.ks"  target="*Search"  ]
*Dawns

[bg  storage="roots_3.png"  time="0"  method="crossfade"  wait="true"  ]
[tb_show_message_window  ]
[name_you]

[tb_start_text mode=1 ]
（たしかに個性的でオシャレな場所だったと言える。）[p]
（しかし、このサイトには詳しい情報は無さそうだ。）[p]
（他に調べることは…）[p]
[_tb_end_text]

[jump  storage="chapter305.ks"  target="*Search"  ]
*Aoharu

[bg  storage="roots_3.png"  time="0"  method="crossfade"  wait="true"  ]
[tb_show_message_window  ]
[name_you]

[tb_start_text mode=1 ]
（４年前の街のイベントの広告だ。）[p]
（アオハルさんの名前もあるな。大きなイベントに出演していたようだ。）[p]
（他に調べることは…）[p]
[_tb_end_text]

*Search

[name_clear]

[tb_hide_message_window  ]
[iscript]
(function () {
var root = document.getElementById("chapter305-deep-sort");
if (root && typeof root.resumeAfterReaction === "function") {
root.resumeAfterReaction();
} else {
TYRANO.kag.ftag.startTag("jump", {storage: "chapter305.ks", target: "*ROOTS"});
}
})();
[endscript]

[s  ]
*Research_end

[cm  ]
[tb_show_message_window  ]
[name_you]

[tb_start_text mode=1 ]
（なるほど…こんな団体だったのか。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（チフユさんも、この団体のメンバーだと言っていたな。）[p]
（どうしてこんなところに加入したのだろうか？）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（アステリア…彼らとは今後も関わっていくことになる。そんな気がする。）[p]
（深くのめりこまないように気をつけなくては…。）[p]
[_tb_end_text]

[place_bg storage="room205.png"]

[stopbgm  time="1000"  fadeout="true"  ]
[playbgm  volume="50"  time="1000"  loop="true"  storage="Blend.mp3"  fadein="true"  ]
*Question

[name_you]

[tb_start_text mode=4 ]
（明日はアオハルさんと＜お出かけ＞か。寝る前に何をしようか？）
[_tb_end_text]

[wait  time="1250"  ]
[if exp="f.ch3_call_done === 1"]

[glink  color="gray"  storage="chapter305.ks"  size="25"  text="通話をする"  target="*Question"  name="night_choice_used"  ]
[else]

[glink  color="black"  storage="chapter305.ks"  size="25"  text="通話をする"  target="*Q1"  ]
[endif]

[if exp="f.ch3_fridge_done === 1"]

[glink  color="gray"  storage="chapter305.ks"  size="25"  text="冷蔵庫をチェックする"  target="*Question"  name="night_choice_used"  ]
[else]

[glink  color="black"  storage="chapter305.ks"  size="25"  text="冷蔵庫をチェックする"  target="*Q2"  ]
[endif]

[glink  color="black"  storage="chapter305.ks"  size="25"  text="寝る"  target="*Q3"  ]
[iscript]
TYRANO.kag.layer.getFreeLayer().find(".night_choice_used")
.css("pointer-events", "none").attr({"aria-disabled": "true", "tabindex": "-1"})
.off("click").on("click", function (event) {
event.stopImmediatePropagation();
event.preventDefault();
});
[endscript]

[s  ]
*Q1

[eval exp="f.ch3_call_done = 1"]

[name_you]

[tb_start_text mode=1 ]
（１人で考え込むよりも、誰かと話した方が考えがまとまるかもしれないな。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=4 ]
（今、話したいのは…）
[_tb_end_text]

[wait  time="1250"  ]
[glink  color="black"  storage="chapter305.ks"  size="25"  text="チフユ"  target="*Call_chifuyu"  ]
[glink  color="black"  storage="chapter305.ks"  size="25"  text="コタニ"  target="*Call_kotani"  ]
[glink  color="black"  storage="chapter305.ks"  size="25"  text="やっぱりやめる"  target="*Call_cancel"  ]
[s  ]
*Call_kotani

[name_you]

[tb_start_text mode=1 ]
（やっぱりコタニだな。なんだかんだアイツは相談に乗ってくれる男だ。）[p]
[_tb_end_text]

[tb_image_show  time="1000"  storage="default/item-frame.png"  width="424"  height="424"  x="818"  y="60"  _clickable_img=""  name="img_80"  ]
[tb_image_show  time="1000"  storage="default/phone3.png"  width="218"  height="327"  x="918"  y="119"  _clickable_img=""  name="img_81"  ]
[playse  volume="70"  time="1000"  buf="0"  storage="phone-ring-3.mp3"  ]
[wait  time="5000"  ]
[stopse  time="1000"  buf="0"  ]
[name_kotani]

[tb_start_text mode=1 ]
はいはい、おつかれー。[p]
だいたい、いつも夜中に電話かけてくるよね？元気してる？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
今の所は元気だな。[p]
そっちは…聞かなくても元気そうだな。声でわかるよ。[p]
[_tb_end_text]

[name_kotani]

[tb_start_text mode=1 ]
あ、ホント？すごいね！！それで、最近なんかあった？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
それが…Sabrina109と会いたがっている男から連絡が来て、その人に会ってきたよ。[p]
[_tb_end_text]

[name_kotani]

[tb_start_text mode=1 ]
マジで！？詳しく聞かせてよ。[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
詳しく聞かせた。[p]
[_tb_end_text]

[name_kotani]

[tb_start_text mode=1 ]
はぇ～。アオハルさんね…名前は聞いたことがあるかも。[r]あの人かな…？[p]
それも商店街エリアでやってるなんてね、あそこちょっと雰囲気がアレだからさ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
そうだな。アオハルさんもどこか不安そうな感じだったな。[r]前に見た彼のROOTSの掲示板でもそうだった。[p]
[_tb_end_text]

[name_kotani]

[tb_start_text mode=1 ]
でもさ、彼はSabrina109にはちゃんと会えたんだね。ちょっと形は違うけど。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
いや、彼が会いたがっていたのは、元の持ち主だろ？[r]色々とやっていたその女の人の方だった。[p]
[_tb_end_text]

[name_kotani]

[tb_start_text mode=1 ]
それはそうなんだけどさ、[r]でも結局君に会ってしまったってのも、大きな意味があると思うんだよ。[r]これも神様の計画なのかもね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
神の計画か…アオハルさんはどう思ってることだか。[p]
[_tb_end_text]

[name_kotani]

[tb_start_text mode=1 ]
ハハ、そうだね。でもきっと＜導き＞なんだよ。[r]そっちが端末を受け取ったことも、こうなったことも。[r]人と人との出会いってそういうもんだよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
そう信じたいものだな。[p]
…そういえば１つ質問があるんだが。[p]
家賃とかはどうしたらいいんだ？ここに住まわせてもらってるけど…[p]
[_tb_end_text]

[name_kotani]

[tb_start_text mode=1 ]
あぁ、家賃ね？どうしよっかなぁ…[p]
それじゃあ、今度会った時にさ、ご飯を奢ってよ。それでいいよ。[r]イタリアンが良いかな？最近見つけたけど、良いピザのお店があるんだよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
はぁ？何だそりゃ。[p]
[_tb_end_text]

[name_kotani]

[tb_start_text mode=1 ]
まぁ気にしないでいいよ。こっちでなんとかするからさ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（なんとかなる話なのか？）[p]
[_tb_end_text]

[name_kotani]

[tb_start_text mode=1 ]
まぁ、また何かあったら電話してよ。[r]今度またカフェでも行こうよ。そのピザの店でも良いよ？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
そうだな。またモールでも行こう。また連絡する。[p]
[_tb_end_text]

[name_kotani]

[tb_start_text mode=1 ]
それ良いね！！ちょうど見たい家電があったんだよね。[p]
じゃあ、またね。シャローム！！[p]
[_tb_end_text]

[tb_image_hide  time="1000"  ]
[name_clear]

[tb_start_text mode=1 ]
通話を終了した。[p]
[_tb_end_text]

[tb_eval  exp="f.faith+=1"  name="faith"  cmd="+="  op="t"  val="1"  val_2="undefined"  ]
[tb_start_text mode=1 ]
＜導き＞か…[p]
今はわからなくても、このこともやがて導きだったと感じる。[r]そんな日が来るのだろうか。[p]
[_tb_end_text]

[jump  storage="chapter305.ks"  target="*Question"  ]
*Call_chifuyu

[eval exp="f.ch3_chifuyu_call = 1"]

[name_you]

[tb_start_text mode=1 ]
（会ってその日に通話をかけるなんてな。）[p]
（少し変かもしれないが、聞きたいことがたくさんある。電話してみよう。）[p]
[_tb_end_text]

[tb_image_show  time="1000"  storage="default/item-frame.png"  width="424"  height="424"  x="818"  y="60"  _clickable_img=""  name="img_136"  ]
[tb_image_show  time="1000"  storage="default/phone5.png"  width="221"  height="331"  x="918"  y="115"  _clickable_img=""  name="img_8"  ]
[name_clear]

[tb_start_text mode=1 ]
通話相手のフォンナンバーを入力してください。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（そうか…そういえばＩＤもフォンナンバーも持ってないのか。）[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
彼女は今日会った時に、「あとでメッセージを送る」と言っていたが…[r]まだ何も来ていないようだ。[p]
[_tb_end_text]

[tb_image_hide  time="1000"  ]
[name_you]

[tb_start_text mode=1 ]
（まぁ、今度会った時にでもＩＤを聞こう。）[p]
[_tb_end_text]

[jump  storage="chapter305.ks"  target="*Question"  ]
*Call_cancel

[name_you]

[tb_start_text mode=1 ]
（やっぱりやめとこう。１人で考え込むことでわかることもある。）[p]
[_tb_end_text]

[jump  storage="chapter305.ks"  target="*Question"  ]
*Q2

[eval exp="f.ch3_fridge_done = 1"]

[name_you]

[tb_start_text mode=1 ]
（明日も何が起こるかわからない。準備だけはしておこう。）[p]
[_tb_end_text]

[place_bg storage="refrigerator.png"]

[name_clear]

[tb_start_text mode=1 ]
冷蔵庫を開けた。[p]
飲み物とチョコレート菓子、その他の食料品が少し入っている。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（チョコレートを鞄に補充しておかなくては。これもそろそろ在庫が切れそうだな。）[p]
（またダンボールで注文しておこう。）[p]
（色々試したが、ダイブ中にもしっかり味がわかるような極甘な物がベストだな。）[p]
（きっと精神力も回復するだろう。）[p]
[_tb_end_text]

[place_bg storage="room205.png"]

[jump  storage="chapter305.ks"  target="*Question"  ]
*Q3

[name_clear]

[tb_start_text mode=1 ]
知りたいことは知れた。今日はもう寝よう。[p]
[_tb_end_text]

[stopbgm  time="2000"  fadeout="true"  ]
[tb_hide_message_window  ]
[bg  storage="black-screen.png"  time="1000"  method="crossfade"  wait="true"  ]
[if exp="f.ch3_chifuyu_call === 0"]

[jump  storage="chapter305.ks"  target="*Sleep"  ]
[endif]

[skipstop]

[autostop]

[wait  time="3000"  ]
[playse  volume="100"  time="1000"  buf="0"  storage="button-confirm-53.mp3"  loop="true"  ]
[name_clear]

[tb_start_text mode=1 ]
端末の通知音で俺は目が覚めた。[p]
[_tb_end_text]

[place_bg storage="room205.png"]

[tb_image_show  time="0"  storage="default/item-frame.png"  width="424"  height="424"  x="818"  y="60"  _clickable_img=""  name="img_10"  ]
[tb_image_show  time="1000"  storage="default/phone4.png"  width="220"  height="325"  x="920"  y="120"  _clickable_img=""  ]
[tb_start_text mode=1 ]
端末には誰かからのメッセージが表示されている。[p]
[_tb_end_text]

[stopse  time="1000"  buf="0"  ]
[tb_image_hide  time="1000"  ]
*Message

[cm  ]
[tb_hide_message_window  ]
[iscript]
(function () {
var markup = [
"<style>",
"#chapter305-roots-chat {",
"  position: absolute; left: 0; top: 0; width: 1280px; height: 720px;",
"  box-sizing: border-box; padding: 126px 80px 76px;",
"  background: #e6ebe1 url(\"./data/bgimage/roots_4.png\") center / 100% 100% no-repeat;",
"  color: #283831; font: 23px/1.55 \"Yu Gothic\", Meiryo, sans-serif;",
"}",
"#chapter305-roots-chat .chat-panel { height: 100%; display: flex; flex-direction: column; gap: 12px; }",
"#chapter305-roots-chat .chat-log { flex: 1; min-height: 0; overflow-y: auto; overscroll-behavior: contain; touch-action: pan-y; }",
"#chapter305-roots-chat .received, #chapter305-roots-chat .sent {",
"  box-sizing: border-box; width: max-content; max-width: 100%; margin: 0 0 12px; overflow-wrap: anywhere;",
"  padding: 8px 15px; white-space: pre-line; background: #fffdf7; border: 1px solid #b1bdb1; border-radius: 12px;",
"}",
"#chapter305-roots-chat .sent { margin-left: auto; background: #dfebe0; }",
"#chapter305-roots-chat .chat-name { display: block; font-size: 16px; font-weight: bold; }",
"#chapter305-roots-chat .notice { margin: 0 0 10px; font-size: 19px; text-align: center; }",
"#chapter305-roots-chat { cursor: pointer; }",
"#chapter305-roots-chat .request {",
"  box-sizing: border-box; width: min(94%, 780px); margin: 16px auto;",
"  padding: 14px 23px; border: 2px solid #ad7838; border-radius: 12px;",
"  background: #fff0ce; color: #3b2b16; text-align: center;",
"}",
"#chapter305-roots-chat .request .chat-name { margin-bottom: 4px; font-size: 23px; }",
"</style>",
"<div id=\"chapter305-roots-chat\" class=\"noSwipe\" role=\"dialog\" aria-modal=\"true\" aria-label=\"ROOTS 個別メッセージ\" tabindex=\"0\">",
"<div class=\"chat-panel\">",
"<div class=\"chat-log\" role=\"log\" aria-live=\"polite\" tabindex=\"0\"></div>",
"</div>",
"</div>"
].join("\n");
var messages = [
["notice","","新着メッセージがあります。"],
["received","W1seman-Noir","連絡遅れてごめんなさい。お昼に会ったチフユです。今日はありがとうございました。"],
["reaction","*Message_first"],
["sent","Sabrina109","連絡ありがとうございます。こちらこそ紅茶ごちそうさまでした。\nアステリアに所属しているのですか？"],
["received","W1seman-Noir","そうですね。所属し、交流会などにも顔を出しています。それより通話でも良いですか？\n夜に液晶ずっと見ると目がつらいヨ。"],
["request","親密ユーザー登録申請","W1seman-Noirさんから親密ユーザー登録申請が届きました。"],
["reaction","*Message_call"]
];
var layer = TYRANO.kag.layer.getFreeLayer();
layer.css("z-index", 9999999).append(markup).show();
var root = document.getElementById("chapter305-roots-chat");
var log = root.querySelector(".chat-log");
var index = 0;
var paused = false;
function jumpTo(target) {
TYRANO.kag.ftag.startTag("jump", {storage: "chapter305.ks", target: target});
}
function advanceMessage() {
if (paused || index >= messages.length) return;
var message = messages[index++];
if (message[0] === "reaction") {
paused = true;
layer.hide();
jumpTo(message[1]);
return;
}
var row = document.createElement("div");
row.className = message[0];
if (message[1]) {
var title = document.createElement("span");
title.className = "chat-name";
title.textContent = message[1];
row.appendChild(title);
}
row.appendChild(document.createTextNode(message[2]));
log.appendChild(row);
log.scrollTop = log.scrollHeight;
}
root.resumeAfterThought = function () {
if (!paused) return;
paused = false;
layer.show();
root.focus();
advanceMessage();
};
root.addEventListener("wheel", function (event) { event.stopPropagation(); });
root.addEventListener("keydown", function (event) {
event.stopPropagation();
if (event.target === root && (event.key === "Enter" || event.key === " ")) {
event.preventDefault();
advanceMessage();
}
});
root.addEventListener("click", function (event) {
event.stopPropagation();
advanceMessage();
});
root.focus();
advanceMessage();
})();
[endscript]

[s  ]
*Message_first

[playbgm  volume="60"  time="1000"  loop="true"  storage="Calm-Cosmos.mp3"  fadein="true"  ]
[tb_show_message_window  ]
[name_you]

[tb_start_text mode=1 ]
（来た…！！）[p]
[_tb_end_text]

[jump  storage="chapter305.ks"  target="*Message_resume"  ]
*Message_call

[tb_show_message_window  ]
[name_you]

[tb_start_text mode=1 ]
（俺も端末操作は慣れてないから助かるな。登録して通話にしよう。）[p]
[_tb_end_text]

[jump  storage="chapter305.ks"  target="*Chifuyu_call"  ]
*Message_resume

[tb_hide_message_window  ]
[iscript]
(function () {
var root = document.getElementById("chapter305-roots-chat");
if (root && typeof root.resumeAfterThought === "function") {
root.resumeAfterThought();
} else {
TYRANO.kag.ftag.startTag("jump", {storage: "chapter305.ks", target: "*Message"});
}
})();
[endscript]

[s  ]
*Chifuyu_call

[tb_image_show  time="1000"  storage="default/item-frame.png"  width="424"  height="424"  x="818"  y="60"  _clickable_img=""  name="img_80"  ]
[tb_image_show  time="1000"  storage="default/phone3.png"  width="218"  height="327"  x="918"  y="119"  _clickable_img=""  name="img_81"  ]
[playse  volume="70"  time="1000"  buf="0"  storage="phone-ring-3.mp3"  ]
[wait  time="3000"  ]
[tb_hide_message_window  ]
[stopse  time="1000"  buf="0"  ]
[cm  ]
[tb_show_message_window  ]
[name_chifuyu]

[tb_start_text mode=1 ]
あ、こんばんわ～。チフユです。ごめんね、通話にしちゃってさ。[p]
それで、何の話だっけ？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
アステリアについて少し聞きたいです。[r]そもそも、チフユさんはどうして所属してるんですか？[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
そうね。なんでだろ。[p]
交流会とかで、みんな自分の研究の結果とかをシェアし合ってるのよ。[r]それが楽しいからかな。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
研究の結果？[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
って言っても、サイエンスとかではないかな。みんな自由にやってるよ。[p]
ホロスコープとか、数秘術とか、化石見たりとか…[r]昆虫食をレビューしてる人もいたかな。目の前で袋を開けて咀嚼したりさ、[r]あれは本当にキモかったよね。やめてほしいわ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
なるほど…趣味のサークルみたいな認識なのか。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
まぁ軽いノリの人はそうね。[p]
でもね…私はいつか到達してみたいの。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
どこに？[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
[font color=#FFF100] ＜真理＞[resetfont]よ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
どうして自分が生まれてきたのか、命の後は自分が、どこにどんな形で存在するのか…[r]そういうの、やっぱり知りたくなるのよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（真理と言えば…）[p]
[_tb_end_text]

[name_bible]

[tb_start_text mode=1 ]
新約聖書 ヨハネによる福音書 １４：６[r]イエスは彼に言われた、わたしは道であり、真理であり、命である。[r]だれでもわたしによらないでは、父のみもとに行くことはできない。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
ねぇ、あなたはどう思う？真理はどんなものだと思う？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=4 ]
真理は…
[_tb_end_text]

[wait  time="1250"  ]
[glink  color="black"  storage="chapter305.ks"  size="25"  text="イエスキリスト、神様だ。"  target="*Q4"  ]
[glink  color="black"  storage="chapter305.ks"  size="25"  text="まだわからない。"  target="*Q5"  ]
[s  ]
*Q4

[tb_eval  exp="f.faith+=2"  name="faith"  cmd="+="  op="t"  val="2"  val_2="undefined"  ]
[tb_eval  exp="f.empathy-=2"  name="empathy"  cmd="-="  op="t"  val="2"  val_2="undefined"  ]
[tb_eval  exp="f.occult-=8"  name="occult"  cmd="-="  op="t"  val="8"  val_2="undefined"  ]
[name_you]

[tb_start_text mode=1 ]
真理は…イエスキリストのことだ。[r]それは道であり、真理であり、命である。これは聖書にもそう書いてあることだ。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
ふ～ん、立派な信仰ね。[p]
ってことは…真理は生命あるいは、それをもたらす者と同義？[r]そして、そこに至るまでの道、つまり過程とイコールであるということ？[r]そうだとすると…目的地と過程は同じ位置に存在しているの？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
えっと…そこまで断言できる知識も無いが…[r]そうであると言えなくも…ない…かな？？？[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
なにそれ…[p]
そういうのは、そっちの教会で教えてくれないの？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
あまりそこまで複雑な話をする教会は多くないかな。[p]
そもそも礼拝メッセージと聖書神学は少し違うからな。[r]そういうのが好きな牧師もいるけど。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
そうなんだ。私あんまり教会とか行かないから、イメージつかないかも。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
今度行ってみるといい。そちらの思っているよりも、入りやすいかもしれない。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
ミサっていうの？礼拝？そういうのって日曜日だっけ？[p]
…気が向いたら行ってみるわね。[p]
[_tb_end_text]

[jump  storage="chapter305.ks"  target="*common"  ]
*Q5

[tb_eval  exp="f.faith-=4"  name="faith"  cmd="-="  op="t"  val="4"  val_2="undefined"  ]
[tb_eval  exp="f.empathy+=2"  name="empathy"  cmd="+="  op="t"  val="2"  val_2="undefined"  ]
[name_you]

[tb_start_text mode=1 ]
真理は…俺にもまだわからないな。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
あら、あなたの好きな聖書にはそういうのは書いてないの？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
いや、書いてあるが…本当の意味では理解できていないな。[r]読んでもわからないことの方が多い。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
人智と＜神の領域＞はかけ離れているのよね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
人の見えること、考えられることは、ごくわずかしかない。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
それじゃあ聖書を読む人と、読んでない人の差は何？[r]読んでも理解できないんでしょ？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
何だろうな…＜気づき＞を得るかどうか…とか？[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
ふむ…それも大事な１歩かもね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
言われてみるとそうだな…[p]
救われる前に俺はどんな考えを持っていたっけか。[p]
聖書を読んでいない人間が神をどう見るか…それも少し考えてみないとな。[p]
[_tb_end_text]

[tb_eval  exp="f.occult+=1"  name="occult"  cmd="+="  op="t"  val="1"  val_2="undefined"  ]
*common

[name_chifuyu]

[tb_start_text mode=1 ]
聖書ね…いつかは読んでみたいと思ってるけどね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
悪くはない。そこまで読みにくいものでもないし。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
いつかは触れてみたい領域だと思ってるわ。[p]
あ、やば…明日起きれないかも…もう寝るね。[r]今日も寝る前にストレッチしないと…[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
健康的な生活なんですね。[r]お話、ありがとうございました。おやすみなさい。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
最近、ストレッチしないと起きた時に肩が痛くなってきたのよね…[p]
アオハルさんのこと、よろしくね♪おやすみなさい。[p]
[_tb_end_text]

[tb_image_hide  time="1000"  ]
[name_you]

[tb_start_text mode=1 ]
（チフユさんか…今後も話す機会がありそうだな。）[p]
（アオハルさんのこと、よろしくね…か。）[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
彼をどう対処していくか、どう向き合うかも大事かもしれない。[p]
だが、とりあえず明日は一緒に過ごす時間を楽しもう。今はそれが全てだ。[p]
[_tb_end_text]

[stopbgm  time="1500"  fadeout="true"  ]
[name_clear]

[tb_start_text mode=1 ]
俺は再びベッドに入って眠りについた。[p]
[_tb_end_text]

[tb_hide_message_window  ]
[bg  storage="black-screen.png"  time="1000"  method="crossfade"  wait="true"  ]
[jump  storage="chapter305.ks"  target="*end"  ]
*Sleep

[tb_hide_message_window  ]
[stopbgm  time="1500"  fadeout="true"  ]
[bg  storage="black-screen.png"  time="1000"  method="crossfade"  wait="true"  ]
*end

[jump  storage="chapter306.ks"  target=""  ]
